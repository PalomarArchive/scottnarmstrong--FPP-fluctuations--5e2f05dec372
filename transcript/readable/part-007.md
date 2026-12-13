# Astra session, part 7 of 15 (2026-12-13 07:08:32 – 2026-12-13 08:37:28 UTC)

[index](README.md) · [previous](part-006.md) · [next](part-008.md)

*Tool call — 2026-12-13 07:08:32*

````text
exec
await eval(load("gtn"))(String.raw`
\section{Hypotheses for the change}\label{inputs}

Extend the environments beyond their end cuts by independent layers as needed for geometric tests. In each sample center these tests at~$o$ with slope~$t$.

\paragraph{Energy bounds.}
Use the intervals of layers~$I$ of~\cite[Section~3]{layers} with physical time distances
\[
 [0,L],\ [L,2L],\ [2L,4L],\ \ldots
\]
on either side, covering distances through~$4n^{1.01}$. For a fixed~$Z\ge1$ use the condition
\begin{equation}\label{Z}
 Z_I\le Z\max(s/r,r/s)^\lambda,\qquad s=\text{length of }I,
\end{equation}
where~$Z_I$ is the variable of~\cite[(2.9)]{layers} and~$\lambda$ is chosen as in its Sections~3--4. It controls costs in all subintervals of~$I$. For the layer at cut~$i$, require this also in every modified layer of the options. Use~\eqref{Z} on the original samples throughout, and on the assignments before the change at least in~$|u|\le1$. In these last tests use the original holes. Conditions at the other times for the assignments are automatic from those of the original samples.

A completion is admissible if~\eqref{Z} holds in~$|u|\le h$ for all assignments, including the modified layers. These are conditions on whole intervals~$I$, including the weights at~$|y|>D$. We only need completions for which the relevant minima are attained and the stated secondary minimizations are available. These conditions hold almost surely under product laws, also for each fixed interchange. Our arguments apply pointwise when they hold.

\paragraph{Global estimates on the originals.}
Use the following extra conditions only on the two original samples.
\begin{enumerate}
\item All options have minima at least~$M_J-o(1)$ for the corresponding class.
\item The estimates for end portions inside a layer of~\cite[Section~4.3]{layers} hold throughout the polynomial location range there.
\item Every ordinary walk of slack one or less for either problem which visits~$|y|\le R$ at the central transition stays within~$|y|\le D_0$ in~$|u|\le 8$. On this part all its subwalks have absolute reduced costs at most~$D_0$ and its transverse changes over time differences at most~$v\le 1$ are at most
\begin{equation}\label{motion}
 D_0(v+L/r)^\alpha
\end{equation}
for a fixed~$\alpha>0$.
\end{enumerate}
The fixed~$R,D_0$ will be specified in the proof. We explain below why the last condition follows from~\eqref{Z} and estimates with overwhelming probability, for every fixed~$R$ on taking~$D_0$ sufficiently large. The first is supplied by~\cite[Lemma~3.1]{marks}. Throughout the paper an~$o(1)$ in an input estimate can be taken to be a fixed polylogarithmic multiple of~$Q_L/Q_r$ or~$W_L/W_r$ as appropriate, tending to zero uniformly in~\eqref{radii}.

\paragraph{Approaching paths.}
In each original sample there are two ordinary walks~$\pi_A,\pi_B$, one for each problem, of slack~$o(1)$, with~$|y|=o(1)$ at the central transition and no common ordinary edge before that transition. Use also two tests in the original sample, with~$0<\xi,\xi'\le1$.
\begin{enumerate}
\item[(a)] Any two ordinary walks for the same problem of slack at most~$\xi$, staying in~$|y|\le D_0$ in~$|u|\le8$, share an ordinary edge in every interval of whole layers of length at least~$1/16$ in~$|u|\le4$.
\item[(b)] Among the same walks with slack at most~$\xi'$ the heights at the central transition have diameter at most~$b/10$.
\end{enumerate}
These are instances of the tests of~\cite[Section~1]{enc}. We choose~$b$ after~$\xi$ and before~$\xi'$. In particular no relation between the size of the slack for a test and its requested accuracy is presumed.

\begin{thm}\label{main}
Assume~\eqref{U}. Given~$Z$ there are~$R,D_0,D$ as above. For any~$\xi$ there is~$b$ as in~\eqref{win}. For any~$\xi'$ there is a dyadic~$h$ as above. Given also~$\eta>0$, there are tests on the four intervals
\begin{equation}\label{four}
 [-2,-1],\quad [-1,-1/2],\quad [1/2,1],\quad [1,2]
\end{equation}
and a random change of primary weights within these intervals in~$|y|<D-1$ with the following conclusions.
\begin{enumerate}
\item In the original product law for two independent samples the extra tests on~\eqref{four} pass with probability at least~$1-\eta$. There is a fixed finite list of random changes depending only on the weights in those intervals and fresh randomness. For each change the output law has density at most a fixed constant with respect to the input product law.
\item For every pair satisfying the hypotheses of this section and the extra tests, a uniformly chosen member of the list, with its fresh randomness, gives (i)--(ii) simultaneously for every admissible completion and all four assignments with probability at least~$p_*>0$.
\end{enumerate}
The constants, including the length of the list, are uniform in the data for large~$n$. The quantity~$S_*$ is deterministic given~$r,t$ and the fixed parameters. All members of the list touch only a common fixed bounded range of scaled heights. The tests and changes on each interval can use the weights in both samples there.
\end{thm}

\paragraph{Why exact equalities are possible.}
First we prescribe costs with a small fixed error along two incoming curves and one outgoing curve. After this change the portions away from those curves can be compared to the original paths in the sample supplying the central region. The errors allow the intersection test (a) to be used in unchanged layers. By interchanging portions of walks at actual intersections we then obtain the exact equalities on the two windows. The smaller tolerance of (b) is needed only for showing that the windows suffice for the minimization in~\eqref{short}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:08:32</summary>

````text
<current_time_reminder>It is 2026-12-13 07:08:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:08:38*

````text
exec
await eval(load("ep"))("grep -E 'newlabel\\{(sub|joined|weight|speed|global|motion|many|rat|sub|iterate|whole|equal|win|short|exact|needed|good|optional|long|R|mass)\\}' checks/build/{layers,marks}.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

checks/build/layers.aux:\newlabel{many}{{B}{3}{}{thm.12}{}}
checks/build/layers.aux:\newlabel{motion}{{1.3}{3}{}{equation.15}{}}
checks/build/layers.aux:\newlabel{rat}{{2.1}{3}{Estimates in one time interval}{equation.17}{}}
checks/build/layers.aux:\newlabel{sub}{{2.9}{5}{Subintervals}{equation.29}{}}
checks/build/layers.aux:\newlabel{weight}{{3.2}{5}{Joining intervals around a cut}{equation.32}{}}
checks/build/layers.aux:\newlabel{joined}{{3.1}{6}{}{prop.33}{}}
checks/build/layers.aux:\newlabel{iterate}{{4.2}{8}{Comparing two successive increments}{equation.45}{}}
checks/build/layers.aux:\newlabel{speed}{{4.3}{9}{Proof at a single scale}{equation.47}{}}
checks/build/layers.aux:\newlabel{global}{{5}{10}{A tilted terminal on a long interval}{section.50}{}}
checks/build/layers.aux:\newlabel{whole}{{5.1}{10}{}{prop.51}{}}
checks/build/marks.aux:\newlabel{R}{{{R}}{2}{Initial data}{AMS.14}{}}
checks/build/marks.aux:\newlabel{mass}{{A}{4}{}{thm.27}{}}
checks/build/marks.aux:\newlabel{good}{{B}{5}{}{thm.32}{}}
checks/build/marks.aux:\newlabel{rat}{{3.1}{5}{Localization of a nonzero layer comparison}{equation.37}{}}
checks/build/marks.aux:\newlabel{optional}{{3.1}{5}{}{prop.39}{}}
checks/build/marks.aux:\newlabel{long}{{4.1}{7}{}{prop.48}{}}
checks/build/marks.aux:\newlabel{exact}{{7}{11}{An exact comparison and a remaining estimate}{section.61}{}}
checks/build/marks.aux:\newlabel{equal}{{7.1}{12}{}{prop.65}{}}
checks/build/marks.aux:\newlabel{needed}{{7.2}{12}{Comparison with one fixed problem}{equation.68}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:08:38</summary>

````text
<current_time_reminder>It is 2026-12-13 07:08:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:09:39*

````text
exec
await eval(load("epedit"))("gates.tex",s=>s.replace("The fixed~$R,D_0$ will be specified",String.raw`Require item~3 also at~$R=1$ with a separate constant~$D_1$ depending only on~$Z$ and the law. The fixed~$R,D_0$ will be specified`))
await eval(load("gtn"))(String.raw`
\section{Consequences of the geometric bounds}\label{geometry}

We record details to keep track of which estimates are needed on completions. We use \cite[(2.1)]{layers} in the form
\begin{equation}\label{rat}
 c(s/l)^\rho\le Q_s/Q_l\le \sqrt{s/l},\qquad \rho=1/10,\qquad
 1\le l\le s,\qquad Q_s\ge c s^{1/4}.
\end{equation}

\begin{lemma}\label{compact}
Consider an assignment before changing the four intervals, with any admissible completion. In a bounded range of scaled times the following hold with constants depending on the specified bounds and~$Z$.
\begin{enumerate}
\item Every walk with bounded endpoint heights has reduced cost bounded below. If the time difference is at most~$v\le 1$, its lower bound can be taken to be~$-C(v+L/r)^\alpha$. Here and below a displacement is included with its prescribed zero cost if an option is used.
\item With bounded endpoints and bounded upper cost all visits and absolute subwalk costs are bounded. The transverse change between visits of time difference at most~$v\le1$ is at most~$C(v+L/r)^\alpha$.
\item For ordinary minimum costs between cuts with bounded endpoints and time difference bounded below by a fixed positive number, the absolute value is bounded. An endpoint change of size~$v\le1$ at the same time changes the value by at most~$C(v+L/r)^\alpha$. Between the cuts~$-h,h$ at equal bounded transverse coordinates there is an ordinary crossing costing at most~$C(h+L/r)^\alpha$, uniformly as~$h$ decreases with~$hr\ge L$.
\end{enumerate}
One can take~$\alpha>0$ depending only on the law. If time is restricted to an interval of unaltered layers, the estimates on that interval apply also after arbitrary changes in other layers.
\end{lemma}

\begin{proof}
Use~\cite[Lemma~3.1]{layers}, a deterministic consequence of~\eqref{Z}. Its lower bound for a subwalk with endpoints~$x,z$ in the scaled coordinates in a fixed time range, for~$l$ the physical length of a time interval of whole layers containing the piece, gives
\begin{align}
 A(\pi)&\ge c |y(z)-y(x)| Q_r/Q_l \notag\\
 &\hspace{1.5em}
 -C(1+\log(2+|y(x)|+|y(z)|))^C(1+r/l)^\gamma Q_l/Q_r ,
 \label{linear}
\end{align}
in scaled units, where~$\gamma<\rho/4$. We can use~$L\le l\le (v+2L/r)r$ when the time difference is at most~$v$. For a modified layer the proof by joining intervals is identical. If a displacement is used, split at it. To verify the first two conclusions, one can first take~$l$ comparable to~$r$ with an appropriate fixed enlargement, splitting also at a visit of maximum absolute height. The sum of the positive terms controls this maximum up to a constant by the triangle inequality, since~$d/W_r=o(1)$. The logarithmic errors can be absorbed into half that linear bound plus a constant. This gives a constant lower bound and, under the upper budget, bounded heights. In the latter case apply the same inequalities before, on and after a subwalk for its absolute cost, then~\eqref{linear} on short pieces for the motion. If the displacement occurs in a short piece, its size~$d/W_r\le C(L/r)^{2\rho}$ is absorbed. For the lower bound on short pieces without an upper budget we may assume the cost is nonpositive to obtain the height bound first. This gives the first two items by~\eqref{rat}.

The third item follows from the proof of~\cite[Theorem~A]{layers} with bounded~\eqref{Z}, and the upper cost bound of its Lemma~3.1 at length~$2hr$ for the last assertion. In that case the rounding error in physical cost is bounded and the remaining additive error in scaled units is at most~$C h^{-\gamma}Q_{2hr}/Q_r$. One can decrease~$\alpha$ throughout. All estimates on a given piece refer to the unaltered environment in that time interval, so they persist as stated.
\end{proof}

In what follows a constant depending on a bound for time separation can increase when that separation decreases. We use item~3 for endpoint changes only at time separations bounded away from zero independently of~$h$. An endpoint inside a layer in an original sample can be connected to the appropriate cut at the end of that layer by the end portion hypothesis in Section~\ref{inputs}, costing~$o(1)$ and changing height by~$o(1)$. We can also make the reverse connection from the cut at the start of its layer.

\begin{lemma}\label{global}
For the original samples the global estimates in Section~\ref{inputs} hold on~\eqref{Z} outside an event of overwhelming probability, with~$D_1$ depending only on the law and~$Z$, and~$D_0$ depending also on~$R$. The exceptional event can be taken common to all locations and radii of the two samples.
\end{lemma}

\begin{proof}
Only item~3 requires further explanation. We give the slack modification in the proof of~\cite[Proposition~5.1 and Section~4.4]{layers}. A walk of priced slack~$Q_r$ in physical units is within that much of the optimum with its prescribed start and the same tilted free terminal. Work first in the primed units of~$t'$. With overwhelming probability the interval estimate~\cite[(2.9)]{layers} with polylogarithmic parameters holds for each possible start and each required location. This follows by polynomial unions. We have~$Q'_r\asymp Q_r$ and similarly at all lengths up to~$n$, by the comparison at the end of that paper. Thus on lengths~$l\ge r$ the slack divided by~$Q_l'$ is bounded. At the full length the argument of that proposition bounds all positions in units of~$W_N'$ and subwalk costs in units of~$Q_N'$ by polylogarithmic factors. In particular every cut portion has small relative slope, since~$L\gg(\log n)^C Q_N'$ for each fixed~$C$. More explicitly the lower shape estimate on a portion of length at least~$L$ with relative slope outside a fixed neighborhood would give a cost at least~$c L$ minus a poly
… [1744 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:09:39</summary>

````text
<current_time_reminder>It is 2026-12-13 07:09:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:10:18*

````text
exec
await eval(load("gtn"))(String.raw`
\section{Choosing the curves and the target costs}\label{assign}

Work in each original sample, suppressing the sample index at first. Write~$y_J(u)$ for the height of~$\pi_J$ at a cut. Let~$c_0$ be the cost of the suffix of~$\pi_A$ from time zero with terminal price. Define on the witnesses
\[
 x_J(u)=\text{prefix cost to }u\text{ including price} - M_J+c_0,\qquad
 z_J(u)=\text{suffix cost from }u\text{ including price} - c_0 .
\]
Then~$0\le x_J(u)+z_J(u)=o(1)$. Moreover~$z_B(0)=o(1)$. To see this, one can exchange the suffix of either witness for that of the other from~$1/2$ onwards, adjusting the starting height of the interval~$[0,1/2]$. This costs at most the reduced cost of the corresponding part of the other witness plus~$o(1)$, by the endpoint estimate and~$|y_J(0)|=o(1)$. Optimality to within~$o(1)$ proves the assertion. Consequently
\begin{equation}\label{bounded}
 |y_J(u)|+|x_J(u)|+|z_J(u)|\le C_1\quad (|u|\le3)
\end{equation}
at all cuts, by the global estimates with~$R=1$. The constant~$C_1$ depends only on~$Z$ and the law.

\begin{lemma}\label{sep}
For each~$u=-2,-1/2$ we have
\[
 y_B(u)-y_A(u)\ge \delta_1>0,
\]
where~$\delta_1$ can depend also on~$\xi$.
\end{lemma}

\begin{proof}
Suppose the order is reversed or the sites agree. The two prefixes meet in a layer copy by planarity and the order at the start. In detail the paths between two consecutive cuts are crossings of a planar strip. A reversal there gives a common vertex, and equality at a transition gives a common site in the preceding layer. Interchanging the remaining walks from a meeting gives two competitors with the same total cost and hence each with slack~$o(1)$. One follows~$\pi_B$ after the meeting while competing with~$\pi_A$ in problem~$A$. Both have bounded height at zero and satisfy the required confinement by the global estimates. They share no ordinary edge in~$[-1/4,-1/8]$, contradicting test (a).

For small positive separation~$v$ keep the two prefixes through~$u$ and exchange the suffixes from~$u+1/8$ onwards. Adjust the starting heights on the intervening interval by Lemma~\ref{compact}, giving total extra cost at most~$C(v+L/r)^\alpha$. Each new competitor has slack at most that extra cost plus~$o(1)$, and passes near zero. For small enough fixed~$\delta_1$ the same contradiction follows whenever~$v<\delta_1$.
\end{proof}

\paragraph{Four prescribed crossings.}
In each sample prescribe curves and offsets for~\cite[Theorem~A]{chan} as follows. In the first two intervals take two linear curves, indexed by~$J=A,B$. Put~$s_A=-1$, $s_B=1$. In the last two take one linear curve. The height pairs in the table are the two end heights.
\[
\begin{array}{c|c|c}
 \text{interval}& \text{end heights}&\text{offset}\\ \hline
 [-2,-1]       &(y_J(-2),s_J)&-x_J(-2)\\
 [-1,-1/2]     &(s_J,y_J(-1/2))&x_J(-1/2)\\
 [1/2,1]       &(y_A(1/2),0)&z_A(1/2)\\
 [1,2]         &(0,y_A(2))&-z_A(2)
\end{array}
\]
The bounds on the data in that theorem may be taken to be a constant~$D_c$ depending only on~$C_1$, independent of the separation parameter~$\min(\delta_1,1/2)$. In the coordinates based at the start of an interval, the nearest integer to the reference line may introduce a common shift at most~$1/W_r$. Adjust the curve by this shift to use the same physical anchors. At both joining cuts~$\pm1$ the rounding is identical across the two samples under their identification.

Choose~$D>D_c+5$, to be enlarged below. On each interval the two environments to which the same change is applied consist of the original sample, and the assignment sharing its weights in~$|y|\le D$ on that interval. For the two outside intervals these are identical. In the two inside intervals, when the sample furnishing the common region is~$f$, the other environment has the weights of the other sample outside it. Thus the product hypotheses for the common region of~\cite{chan} hold. Every assignment~$(e,f)$ uses the first and fourth rows for~$e$, and the second and third for~$f$.

Write~$S_1,\ldots,S_4$ for the four deterministic gains there and put~$S_*=\sum_i S_i$. Use the same parameters for both samples in each row. Let~$H_*$ denote the permitted excess in part (b) of that theorem and~$\eps$ the accuracy, so that~$S_i\ge10 H_*$. For now suppose all the conclusions of the theorem hold. In particular for each row and each curve there is a crossing between its anchors costing at most~$-S_i$ plus its offset plus~$\eps$. The changes are confined to the specified boxes of that theorem. Every walk segment in the interval visiting a box costs at least~$-S_i-D_c-1$. If it costs at most~$-S_i+H_*$, it stays within~$\eps$ of just one of the curves, its starting and ending times are within~$\eps$ of the ends of the interval and it costs at least~$-S_i$ plus the corresponding offset minus~$\eps$.

\paragraph{Convention on small errors.}
In Sections~\ref{bounds}--\ref{identities} write~$\omega$ for bounds tending to zero as~$h,\eps$ decrease and then~$n$ increases. They can be taken to have the form
\[
 C(h+\eps+L/r)^\beta+o(1)
\]
for a fixed~$\beta>0$, decreased as necessary, using Lemma~\ref{compact} and~\eqref{motion}. The constants in the errors and in bounds~$C b^\beta$ use fixed geometric bounds. They are independent of~$H_*,S_i$ and of the choice of completion. We give the order of the choices in Section~\ref{choices}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:10:18</summary>

````text
<current_time_reminder>It is 2026-12-13 07:10:18 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:10:25 UTC

The incoming paths now have a quantitative separation argument. If they came too close before the encounter, exchanging their remaining portions would produce two nearly optimal paths for the same start group that stay disjoint through a later band. The earlier intersection estimate rules that out at the radii where its test passes.

*Tool call — 2026-12-13 07:11:06*

````text
exec
await eval(load("gtn"))(String.raw`
\section{Which crossings must a competitor use?}\label{bounds}

Fix an assignment~$(e,f)$ with any admissible completion. Use a superscript for the original sample, including on~$c_0^e$. Below, a normalized prefix in sample~$e$ subtracts~$M_J^e-c_0^e$ and a normalized suffix subtracts~$c_0^e$. The two subtractions together amount to subtracting~$M_J^e$. All costs under discussion are scaled.

\begin{lemma}\label{upper}
For either~$J$ there is an ordinary competitor of priced cost at most
\begin{equation}\label{top}
 M_J^e-S_*+\omega .
\end{equation}
For an ordinary competitor required to use one given site of either window in~\eqref{win}, the same holds with error~$C b^\beta+\omega$.
\end{lemma}

\begin{proof}
Use~$\pi_J^e$ to~$-2$, the two incoming prescribed crossings for~$J$, the two outgoing ones, and~$\pi_A^e$ from~2. By the offsets it suffices to join the two inside anchors with cost at most
\begin{equation}\label{coreup}
 -x_J^f(-1/2)-z_A^f(1/2)+C b^\beta+\omega .
\end{equation}
Take the same prescribed scaled height~$y$ at~$-h,h$, within rounding, or use zero for both in the first assertion. In sample~$f$ the two portions of~$\pi_J^f$ from~$-1/2$ to zero and~$\pi_A^f$ from zero to~$1/2$ cost in total~$-x_J^f(-1/2)-z_A^f(1/2)+o(1)$ by the definitions and the suffix comparison at zero. Omission of the parts in~$[-h,h]$ increases that cost by at most~$\omega$ by Lemma~\ref{compact}. The endpoints at~$-h,h$ are within~$b+\omega$ of the prescribed ones. Make those adjustments by the endpoint estimate on the two remaining intervals. The adjusted walks stay bounded by a constant depending only on the bound for the witnesses and~$Z$, by the same lemma. For large enough~$D$ they work unchanged in the assignment. In the completed center use the last crossing estimate of Lemma~\ref{compact}, giving~\eqref{coreup}. This proves both conclusions.
\end{proof}

We study every walk for a fixed class~$J$ in any of the options whose priced value is at most
\begin{equation}\label{comp}
 M_J^e-S_*+1 .
\end{equation}
The extra one permits using walks with a prescribed site as well as unconstrained walks.

\begin{lemma}\label{hit}
For sufficiently large~$H_*$ depending on~$D$ and the geometric bounds, each walk in~\eqref{comp} visits a box in every row. In each row take the segment from its first to its last box visit in that row. The four segment costs are at most~$-S_i+H_*$. Each segment follows one prescribed curve as in Section~\ref{assign}, and the two incoming indices are the same.
\end{lemma}

\begin{proof}
The following comparisons concern visits to vertices, including the endpoints of any affected edge. Use as distinguished visits all visits in the chosen boxes and all visits in the central layers~$|u|\le1$ with~$|y|\le D+2$. Use the layer copy to decide the interval, counting either side of an optional displacement in the central layers. Outside these visits all edges are unchanged from the corresponding original option in~$e$. Indeed the enlargement by two covers the midpoint convention, the movement of edges by~$d$, and the filling from the auxiliary field. With no distinguished visits the first global estimate excludes~\eqref{comp} as soon as~$S_*>2$.

Let~$v,w$ be the first and last distinguished visits. The normalized prefix to~$v$ and normalized suffix from~$w$ have lower bounds~$-C_D$. For the prefix, keep its original option if that option has already been used, connect to~$\pi_J^e$ at time~3 at cost at most~$C_D$, and continue on the witness. The connection is made in the original sample. Use the end portion hypothesis and Lemma~\ref{compact}. If the first visit is inside the optional layer, its partial crossing might be in that modified layer. We detail this case below. The resulting priced value is at least~$M_J^e-o(1)$ even for the option. The suffix of the witness at~3 costs~$c_0^e+O(1)$ by~\eqref{bounded}. The reverse construction for the suffix uses~$\pi_J^e$ until~$-3$. This proves the claimed bounds.

Here are details on options in those connections. We may impose the end portion hypothesis of Section~\ref{inputs} also on all the original modified layers, with the same type of~$o(1)$ error. It follows with overwhelming probability by the same polynomial union, since each specified modified layer has the product law. In finishing or entering a modified layer use that version of its end portions. For a required displacement at a transition use the indicated height on the specified side, accounting for the shift on the other side. The two sides differ by~$o(1)$. If the remaining connection contains the whole modified layer or a displacement, one can retain the prescribed option. Indeed translating the cuts after the displacement vertically by~$d$ removes it. Alternatively, split at the layer, using equal scaled heights across it up to that shift and rounding. To avoid a short steep connection, for a prefix ending before this layer take the height at its entrance on the line from that endpoint in direction~$t$ and make the transverse adjustment on the long remaining interval to time~3. The reverse rule works for the suffix. Straight connections over a short interval of whole layers cost at most~$C_D$ by the upper bound in~\cite[Lemma~3.1]{layers}, as does a single-layer displacement correction of size at most~$d+2\le C W_L$. The bound also covers a visit at a transition itself. This justifies the comparisons for all options.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:11:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:11:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:11:51*

````text
exec
await eval(load("gtn"))(String.raw`
Between~$v,w$ remove the first-to-last box segments for the rows that are visited. The complementary pieces are in the assignment before the changes in~\eqref{four}, with its admissible completion. Each has bounded endpoints depending on~$D$, so has cost at least~$-C_D$ by Lemma~\ref{compact}, including any option. There are at most five such pieces. Each removed segment costs at least~$-S_i-D_c-1$. Thus if any row is missed the loss of its~$S_i\ge10 H_*$ contradicts~\eqref{comp} on choosing~$H_*$ sufficiently large. With all rows visited the same estimates show that every removed segment has cost at most~$-S_i+H_*$. Section~\ref{assign} applies.

For clarity, the first and last distinguished visits are now the first box visit in the first row and the last box visit in the fourth. All ends of the segments have height bounded in terms of~$D_c$ alone. The prefix and suffix bounds therefore hold with constants independent of~$D$, as do the lower bounds for the three intervening pieces. By~\eqref{comp} and the four lower bounds~$-S_i-D_c-1$, each intervening piece has bounded upper cost independently of~$D,H_*,S_i$. In particular the pieces across the two joining cuts have transverse changes at most~$\omega$ and costs at least~$-\omega$ by Lemma~\ref{compact}, since their time spans are at most~$2\eps$. The heights near the two incoming ends at~$-1$ must then correspond to the same~$s_J$ for small enough~$\eps$. This proves the assertion.
\end{proof}

Denote that incoming index by~$l$, which might provisionally differ from~$J$. Denote the four segments by~$B_1,\dots,B_4$ and the piece between~$B_2$ and~$B_3$ by~$P_0$. The proof shows that on~$P_0$ all heights and all absolute subwalk costs are bounded by a fixed~$C_2$ independent of~$D,H_*,S_i$, and~\eqref{motion} holds there with a corresponding constant. All these estimates are uniform over admissible completions. We take~$D>4C_2+10$ in addition to the earlier requirements. This use of~$C_2$ is legitimate since the argument for the bounds applies with any initial~$D>D_c+5$ once~$H_*$ is large enough in terms of that~$D$.

\section{Comparison with the original walks}\label{old}

\begin{lemma}\label{outside}
The normalized prefix before~$B_1$ and suffix after~$B_4$ have respective costs at least
\begin{equation}\label{outerbound}
 x_l^e(-2)+(\xi/2)\one_{\{l\ne J\}}-\omega,\qquad
 z_A^e(2)-\omega .
\end{equation}
\end{lemma}

\begin{proof}
The prefix uses original edges of~$e$. Its end site~$v$ is within time~$\eps$ and transverse distance~$C\eps+o(1)$ of the chosen anchor of~$\pi_l^e$ at~$-2$. In the original sample connect~$v$ to~$\pi_l^e$ at~$-3/2$. This costs at most the cost of the old witness between~$-2,-3/2$ plus~$\omega$. Indeed complete its layer by the end portion hypothesis. At the resulting cut,~$\pi_l^e$ is within~$\omega$ in height by~\eqref{motion}. Compare the minimum up to~$-3/2$ by the endpoint estimate and use the lower bound~$-\omega$ for the omitted initial part of~$\pi_l^e$. The same comparison works for a visit on the face of a layer.

Continue on~$\pi_l^e$ from~$-3/2$. This is an ordinary competitor in problem~$J$, so its cost is at least~$M_J^e$. If~$l\ne J$, its cost is greater than~$M_J^e+\xi$. Otherwise it would be in the range of test (a), by the global estimates from its visit at time zero. It has no common ordinary edge with~$\pi_J^e$ in~$[-5/4,-1]$, contrary to that test. Subtract the cost of the connection and continuation to get the first bound of~\eqref{outerbound}, using the slack of~$\pi_l^e$. For the suffix use the prefix of~$\pi_A^e$ to~$3/2$ followed by the corresponding connection to the last site of~$B_4$, then use the suffix in question. Ordinary optimality for~$A$ gives the second bound. The common terminal price is essential here. No restriction on the height at which a competitor first entered the outside interval was imposed.
\end{proof}

\begin{lemma}\label{restore}
In the original sample~$f$ there is an ordinary walk from the site of~$\pi_l^f$ at~$-1/2$ to the site of~$\pi_A^f$ at~$1/2$ costing at most~$A(P_0)+\omega$. It coincides with~$P_0$ in the two bands
\begin{equation}\label{bands}
 [-3/8,-1/4],\qquad [1/4,3/8],
\end{equation}
and at the cut~$-h$. It has height at zero within~$\omega$ of the heights of~$P_0$ at both~$-h,h$.
\end{lemma}

\begin{proof}
The last visit of~$B_2$ can be slightly earlier than~$-1/2$ and the first visit of~$B_3$ slightly later than~$1/2$. Drop the corresponding parts of~$P_0$ at cost increase at most~$\omega$. The remaining endpoints are within~$\omega$ of the indicated anchors by the curve bounds and the motion estimate for~$P_0$. Between the cuts~$-1/2,-h$ and between~$h,1/2$, the retained portions of~$P_0$ use the original sample~$f$, by the height bound~$C_2$ and the time support of the changes. Correct the first endpoint using the minimum to the same site at~$-7/16$ and the last endpoint using the minimum from the same site at~$7/16$. The increase is at most~$\omega$ by Lemma~\ref{compact}.

Between~$-h,h$ the old piece of~$P_0$ in the completed assignment costs at least~$-\omega$, and its endpoint heights differ by at most~$\omega$, even with an option. In the original sample~$f$ use an ordinary minimum between the same starting height and the rounded equal transverse height at~$h$. This costs at most~$\omega$. Its height at zero is within~$\omega$ of that height by Lemma~\ref{compact}. Finally adjust the piece from~$h$ to~$1/8$ to reach the original site of~$P_0$ there starting from the new height at~$h$. Its increase in cost is at most~$\omega$ by the endpoint estimate. This gives all the asserted agreements.
\end{proof}

Attach the original prefix of~$\pi_l^f$ and suffix of~$\pi_A^f$ to the walk in Lemma~\ref{restore}. Write~$s_f\ge0$ for the resulting slack for~$l$ in sample~$f$. We have
\begin{equation}\label{slackcore}
 s_f\le x_l^f(-1/2)+A(P_0)+z_A^f(1/2)+\omega .
\end{equation}
All visits of the resulting w
… [862 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:11:51</summary>

````text
<current_time_reminder>It is 2026-12-13 07:11:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:12:55*

````text
exec
await eval(load("gtn"))(String.raw`
\section{Localization and exact identities}\label{identities}

Lemmas~\ref{upper}--\ref{restore} give~\eqref{drop} with~$\omega$ on the right, since the ordinary minimum is attained and is in~\eqref{comp}. For every walk of~\eqref{short} in the changed assignment the error from this level is at most~$\omega$ from above, because~$4b_L/Q_r=o(1)$. Choose the errors so small that~\eqref{key} implies~$l=J$ and~$s_f\le \xi'$. The restored walk therefore has height at zero within~$b/10$ of the height of~$\pi_J^f$ there, by test (b). By Lemma~\ref{restore} the two window heights of the walk in the assignment have absolute value at most~$b/10+\omega$. Taking~$\omega$ small enough gives membership in the windows. The bound~$C_2<D/2$ gives the rest of (i).

\paragraph{Minima through prescribed sites.}
Take any site~$w$ of the earlier window. The minimum priced cost through it in the assignment, using ordinary walks for~$J$, is at most the right hand side of~\eqref{top} plus~$C b^\beta$. Concatenate its lexicographically minimal prefix with a minimizing continuation. For~$C b^\beta+\omega$ sufficiently small relative to~$\xi$, Lemmas~\ref{hit}--\ref{restore} and~\eqref{key} apply, give~$l=J$, and give a restored walk of slack at most~$\xi$ in the original sample~$f$. In particular the prefix in the assignment agrees with this restored walk on the first band in~\eqref{bands}, and stays within~$|y|<D/2$ from there through the earlier window. The same assertions hold with the later window, a lexicographically minimal suffix and the second band, using any minimizing prefix in that case.

We also need the original minima in~$f$ through sites of these windows. Each is at most~$M_J^f+C b^\beta+\omega$. Indeed replace the part of~$\pi_J^f$ between~$-1/2,1/2$ with a walk through the prescribed window site. The old witness height at that cut is within~$\omega$ of zero. Apply Lemma~\ref{compact} to the two intervals on either side of the site. This proves the bound, simultaneously for every prescribed height in the window. All minimizing walks through the site stay within a fixed height range between the indicated band and the window, and satisfy the condition~$|y|\le D_0$ in~$|u|\le8$. To see this, their heights at zero need not be known in advance. The variant of Lemma~\ref{global} with the visit \emph{at the window cut} instead of the central cut gives the assertion as explained just below. Increase~$D$ so that the fixed height range in question lies in~$|y|<D/2$.

For that variant, in the proof of Lemma~\ref{global} start the chain from the prescribed site at~$\pm h$ with~$|y|\le1$. Use an initial length~$10r$ and the same large-length bound for displacements of the walk. The available margin in time is sufficient. With the center for~\eqref{Z} unchanged, use time radius~$3l$ instead of~$2l$ in the joined estimates at any step of length~$l$. The starting transverse offset is still at most~$W_l$. Thus the recurrence and its proof are unchanged up to constants independent of~$h$. This gives the desired bound from~$-8$ to~8. This variant can be included in the global estimates of Section~\ref{inputs}, for all cuts at time distance at most~$r/16$ from~$o$ simultaneously.

\paragraph{Splicing.}
For a fixed~$J$, every such lexicographically minimal prefix in the assignment to a site~$w$ of~$\mathcal W_-$ has a common ordinary edge in the first band of~\eqref{bands} with every original lexicographically minimal prefix in~$f$ to any site~$w'$ of~$\mathcal W_-$. Indeed the corresponding restored walk and the original walk in~$f$ pass test (a), and the band agrees with the original prefix of the assignment in the restoration. From a shared vertex in that band to the window both pieces use the same environment in the two systems. We may therefore interchange them, even if the common edge was traversed in different directions. This gives
\[
 D_{ef}^J(w')+D_f^J(w)
 \ \le_{\rm lex}\ D_{ef}^J(w)+D_f^J(w')
\]
with both cost coordinates. The two new prefixes are valid since they use the same layer copies and heights at the splice. Interchanging~$w,w'$ proves equality. This is the first assertion of (ii), without requiring a single site common to all the paths. Apply the same argument to the suffixes from the later window, using~$J=A$ to supply the full walks and the common terminal price for both problems. This proves (ii).

\section{Choices and the law of the changes}\label{choices}

\begin{proof}[Proof of Theorem~\ref{main}]
We summarize the choices to make explicit the dependence of constants.
\begin{enumerate}
\item From~$Z$ obtain the bounds with~$R=1$ in the global estimates and their window variant, then~$C_1,D_c$ and the bounds for the original adjusted paths in Lemma~\ref{upper}. All can be taken uniform over~$h,b<1/4$ in their stated ranges. The upper cost budget for Lemma~\ref{hit} is one above the nominal adjusted minimum. The bounds after all four hits in its proof, including~$C_2$, use only~$Z,C_1,D_c$. In that part of the proof the first and last visits are in the prescribed boxes, even if the larger cylinder is very wide. Thus we can fix~$D$ as large as required, then~$H_*$ to ensure all four hits. Take~$R$ large enough to include the central offsets in Lemma~\ref{restore}, and~$D_0$ large enough for the global estimates and the bounds following~\eqref{slackcore}. These constants are fixed before the choice of~$\xi$.
\item With~$\xi$ fixed obtain the separation in Lemma~\ref{sep}. Take~$b$ so small that all the errors~$C b^\beta$ in Section~\ref{identities} together are at most~$\xi/10$. With~$\xi'$ fixed take~$h,\eps$ small and~$n$ large, so all the errors denoted by~$\omega$ in the comparisons are in total smaller than~$\min(\xi,\xi',b)/20$. Also take~$\eps$ small relative to the separation. All constants for this purpose are independent of the gains~$S_i$ once the stated thresholds in~\cite{chan} are used.
\item Apply~\cite[Theorem~A]{chan} on the four intervals f
… [2951 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:12:55</summary>

````text
<current_time_reminder>It is 2026-12-13 07:12:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:05*

````text
exec
await eval(load("epedit"))("gates.tex",s=>s.replace("throughout the polynomial location range there.","throughout the polynomial location range there, both on ordinary and on the specified modified layers.").replace("Require item~3 also at~$R=1$ with a separate constant~$D_1$ depending only on~$Z$ and the law.",String.raw`Require item~3 also for a visit to~$|y|\le1$ at any one cut in~$|u|\le1/16$, with a separate constant~$D_1$ depending only on~$Z$ and the law.`).replace("We may impose the end portion hypothesis of Section~\\ref{inputs} also on all the original modified layers, with the same type of~$o(1)$ error.",String.raw`We use the end portion hypothesis of Section~\ref{inputs} on the original modified layers, with the same type of~$o(1)$ error.`).replace("This variant can be included in the global estimates of Section~\\ref{inputs}","This proves the variant required in the global estimates of Section~\\ref{inputs}").replace("since they use the same layer copies and heights at the splice.","since the two portions meet in corresponding layer copies at the same physical site after identification.").replace("with an integer exponent independent of the index in~$o$.","with a free integer exponent unrelated to the index in~$o$."))
await eval(load("compileEP"))("gates")
await eval(load("ep"))("grep -n 'section' channels.tex; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:


276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
597:LaTeX Warning: Citation `marks' on page 1 undefined on input line 49.
600:LaTeX Warning: Citation `layers' on page 1 undefined on input line 49.
603:LaTeX Warning: Citation `enc' on page 1 undefined on input line 49.
606:LaTeX Warning: Citation `marks' on page 1 undefined on input line 49.
609:LaTeX Warning: Citation `chan' on page 1 undefined on input line 49.
614:LaTeX Warning: Citation `use' on page 1 undefined on input line 73.
617:LaTeX Warning: Citation `marks' on page 1 undefined on input line 80.
623:LaTeX Warning: Citation `marks' on page 2 undefined on input line 93.
626:LaTeX Warning: Citation `marks' on page 2 undefined on input line 99.
630:LaTeX Warning: Reference `short' on page 3 undefined on input line 132.
633:LaTeX Warning: Citation `marks' on page 3 undefined on input line 139.
636:LaTeX Warning: Reference `drop' on page 3 undefined on input line 139.
639:LaTeX Warning: Citation `layers' on page 3 undefined on input line 147.
643:LaTeX Warning: Citation `layers' on page 4 undefined on input line 155.
646:LaTeX Warning: Reference `Z' on page 4 undefined on input line 155.
649:LaTeX Warning: Reference `Z' on page 4 undefined on input line 157.
652:LaTeX Warning: Citation `layers' on page 4 undefined on input line 163.
655:LaTeX Warning: Reference `Z' on page 4 undefined on input line 170.
658:LaTeX Warning: Citation `marks' on page 4 undefined on input line 170.
661:LaTeX Warning: Reference `radii' on page 4 undefined on input line 170.
664:LaTeX Warning: Citation `enc' on page 4 undefined on input line 178.
668:LaTeX Warning: Reference `U' on page 5 undefined on input line 181.
671:LaTeX Warning: Reference `win' on page 5 undefined on input line 181.
674:LaTeX Warning: Reference `four' on page 5 undefined on input line 187.
677:LaTeX Warning: Reference `short' on page 5 undefined on input line 194.
680:LaTeX Warning: Citation `layers' on page 5 undefined on input line 198.
684:LaTeX Warning: Citation `layers' on page 6 undefined on input line 215.
687:LaTeX Warning: Reference `Z' on page 6 undefined on input line 215.
690:LaTeX Warning: Reference `linear' on page 6 undefined on input line 222.
693:LaTeX Warning: Reference `rat' on page 6 undefined on input line 222.
696:LaTeX Warning: Citation `layers' on page 6 undefined on input line 224.
699:LaTeX Warning: Reference `Z' on page 6 undefined on input line 224.
702:LaTeX Warning: Reference `inputs' on page 6 undefined on input line 227.
705:LaTeX Warning: Reference `inputs' on page 6 undefined on input line 230.
708:LaTeX Warning: Reference `Z' on page 6 undefined on input line 230.
711:LaTeX Warning: Citation `layers' on page 6 undefined on input line 234.
714:LaTeX Warning: Citation `layers' on page 6 undefined on input line 234.
718:LaTeX Warning: Citation `layers' on page 7 undefined on input line 236.
721:LaTeX Warning: Reference `Z' on pag
… [420 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:08*

````text
exec
await eval(load("ep"))("grep -A6 '^!' checks/build/gates.log; tail -34 checks/build/gates.compile")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

! Illegal unit of measure (pt inserted).
<to be read again> 
                   -
l.280  [-1,-1/2]
                     &(s_J,y_J(-1/2))&x_J(-1/2)\\ 
Here is how much of TeX's memory you used:
 13610 strings out of 478287
--
!  ==> Fatal error occurred, no output PDF file produced!
  Citation `marks' on page 3 undefined on input line 139
  Citation `marks' on page 4 undefined on input line 170
  Citation `use' on page 1 undefined on input line 73
  Reference `U' on page 5 undefined on input line 181
  Reference `Z' on page 4 undefined on input line 155
  Reference `Z' on page 4 undefined on input line 157
  Reference `Z' on page 4 undefined on input line 170
  Reference `Z' on page 6 undefined on input line 215
  Reference `Z' on page 6 undefined on input line 224
  Reference `Z' on page 6 undefined on input line 230
  Reference `Z' on page 7 undefined on input line 238
  Reference `compact' on page 7 undefined on input line 243
  Reference `compact' on page 8 undefined on input line 271
  Reference `drop' on page 3 undefined on input line 139
  Reference `four' on page 5 undefined on input line 187
  Reference `inputs' on page 6 undefined on input line 227
  Reference `inputs' on page 6 undefined on input line 230
  Reference `linear' on page 6 undefined on input line 222
  Reference `radii' on page 4 undefined on input line 170
  Reference `rat' on page 6 undefined on input line 222
  Reference `short' on page 3 undefined on input line 132
  Reference `short' on page 5 undefined on input line 194
  Reference `win' on page 5 undefined on input line 181
Latexmk: Summary of warnings from last run of *latex:
  Latex failed to resolve 20 reference(s)
  Latex failed to resolve 23 citation(s)
Collected error summary (may duplicate other messages):
  pdflatex: Command for 'pdflatex' gave return code 1
      Refer to 'checks/build/gates.log' for details
Latexmk: Use the -f option to force complete processing,
 unless error was exceeding maximum runs, or warnings treated as errors.
Latexmk: Examining 'checks/build/gates.log'
=== TeX engine is 'pdfTeX'
Latexmk: Errors, so I did not complete making targets

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:09</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:12*

````text
exec
await eval(load("epedit"))("gates.tex",s=>s.replace(/^( +)\[([-\d,/]+)\] +\&/gm,"$1{[$2]}&").replace("Section~4]{chan}","Section~3]{chan}"))
await eval(load("compileEP"))("gates")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:


Pages:           14
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
603:Overfull \hbox (21.16133pt too wide) detected at line 253

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:19*

````text
exec
await eval(load("ep"))("nl -ba gates.tex | sed -n '245,295p'; cat timestamps/20261213T062625Z-portal-v1/upgrade.txt | head -8; curl -fsS https://mempool.space/api/tx/32c6855a1caf9f59a22e9b23b3ec19496cd6529c510eb8031729e1b2d7e73272/status")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   245	
   246	
   247	\section{Choosing the curves and the target costs}\label{assign}
   248	
   249	Work in each original sample, suppressing the sample index at first. Write~$y_J(u)$ for the height of~$\pi_J$ at a cut. Let~$c_0$ be the cost of the suffix of~$\pi_A$ from time zero with terminal price. Define on the witnesses
   250	\[
   251	 x_J(u)=\text{prefix cost to }u\text{ including price} - M_J+c_0,\qquad
   252	 z_J(u)=\text{suffix cost from }u\text{ including price} - c_0 .
   253	\]
   254	Then~$0\le x_J(u)+z_J(u)=o(1)$. Moreover~$z_B(0)=o(1)$. To see this, one can exchange the suffix of either witness for that of the other from~$1/2$ onwards, adjusting the starting height of the interval~$[0,1/2]$. This costs at most the reduced cost of the corresponding part of the other witness plus~$o(1)$, by the endpoint estimate and~$|y_J(0)|=o(1)$. Optimality to within~$o(1)$ proves the assertion. Consequently
   255	\begin{equation}\label{bounded}
   256	 |y_J(u)|+|x_J(u)|+|z_J(u)|\le C_1\quad (|u|\le3)
   257	\end{equation}
   258	at all cuts, by the global estimates with~$R=1$. The constant~$C_1$ depends only on~$Z$ and the law.
   259	
   260	\begin{lemma}\label{sep}
   261	For each~$u=-2,-1/2$ we have
   262	\[
   263	 y_B(u)-y_A(u)\ge \delta_1>0,
   264	\]
   265	where~$\delta_1$ can depend also on~$\xi$.
   266	\end{lemma}
   267	
   268	\begin{proof}
   269	Suppose the order is reversed or the sites agree. The two prefixes meet in a layer copy by planarity and the order at the start. In detail the paths between two consecutive cuts are crossings of a planar strip. A reversal there gives a common vertex, and equality at a transition gives a common site in the preceding layer. Interchanging the remaining walks from a meeting gives two competitors with the same total cost and hence each with slack~$o(1)$. One follows~$\pi_B$ after the meeting while competing with~$\pi_A$ in problem~$A$. Both have bounded height at zero and satisfy the required confinement by the global estimates. They share no ordinary edge in~$[-1/4,-1/8]$, contradicting test (a).
   270	
   271	For small positive separation~$v$ keep the two prefixes through~$u$ and exchange the suffixes from~$u+1/8$ onwards. Adjust the starting heights on the intervening interval by Lemma~\ref{compact}, giving total extra cost at most~$C(v+L/r)^\alpha$. Each new competitor has slack at most that extra cost plus~$o(1)$, and passes near zero. For small enough fixed~$\delta_1$ the same contradiction follows whenever~$v<\delta_1$.
   272	\end{proof}
   273	
   274	\paragraph{Four prescribed crossings.}
   275	In each sample prescribe curves and offsets for~\cite[Theorem~A]{chan} as follows. In the first two intervals take two linear curves, indexed by~$J=A,B$. Put~$s_A=-1$, $s_B=1$. In the last two take one linear curve. The height pairs in the table are the two end heights.
   276	\[
   277	\begin{array}{c|c|c}
   278	 \text{interval}& \text{
… [3224 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:19</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:25*

````text
exec
await eval(load("epedit"))("gates.tex",s=>s.replace(String.raw`\[
 x_J(u)=\text{prefix cost to }u\text{ including price} - M_J+c_0,\qquad
 z_J(u)=\text{suffix cost from }u\text{ including price} - c_0 .
\]`,String.raw`\begin{align*}
 x_J(u)&=\text{prefix cost to }u\text{ including price} - M_J+c_0,\\
 z_J(u)&=\text{suffix cost from }u\text{ including price} - c_0 .
\end{align*}`).replace("{\\Lamb}{\\Lambda}","{\\Lamb}{\\Lambda}"))
await eval(load("compileEP"))("gates")
await eval(load("epvis"))("gates",[5,8,12])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.9 seconds
Output:

Pages:           15
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:27</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:31*

````text
exec
await eval(load("ep"))("pdftotext -f 15 -l 15 gates.pdf -; cat checks/build/gates.aux | grep newlabel | tail -30")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Matching arrival values

[5] Prescribing crossing costs along separated curves in planar first-passage percolation,
companion research draft.

15

\newlabel{win}{{1.4}{3}{Coordinates}{equation.13}{}}
\newlabel{drop}{{1.5}{3}{What has to agree}{Item.16}{}}
\newlabel{inputs}{{2}{3}{Hypotheses for the change}{section.17}{}}
\newlabel{Z}{{2.1}{4}{Energy bounds}{equation.19}{}}
\newlabel{motion}{{2.2}{4}{Global estimates on the originals}{equation.24}{}}
\newlabel{main}{{A}{5}{}{thm.26}{}}
\newlabel{four}{{2.3}{5}{}{equation.27}{}}
\newlabel{geometry}{{3}{5}{Consequences of the geometric bounds}{section.31}{}}
\newlabel{rat}{{3.1}{5}{Consequences of the geometric bounds}{equation.32}{}}
\newlabel{compact}{{3.1}{5}{}{prop.33}{}}
\newlabel{linear}{{3.2}{6}{Consequences of the geometric bounds}{equation.37}{}}
\newlabel{global}{{3.2}{6}{}{prop.38}{}}
\newlabel{assign}{{4}{7}{Choosing the curves and the target costs}{section.39}{}}
\newlabel{bounded}{{4.1}{8}{Choosing the curves and the target costs}{equation.40}{}}
\newlabel{sep}{{4.1}{8}{}{prop.41}{}}
\newlabel{bounds}{{5}{9}{Which crossings must a competitor use?}{section.44}{}}
\newlabel{upper}{{5.1}{9}{}{prop.45}{}}
\newlabel{top}{{5.1}{9}{}{equation.46}{}}
\newlabel{coreup}{{5.2}{9}{Which crossings must a competitor use?}{equation.47}{}}
\newlabel{comp}{{5.3}{10}{Which crossings must a competitor use?}{equation.48}{}}
\newlabel{hit}{{5.2}{10}{}{prop.49}{}}
\newlabel{old}{{6}{11}{Comparison with the original walks}{section.50}{}}
\newlabel{outside}{{6.1}{11}{}{prop.51}{}}
\newlabel{outerbound}{{6.1}{11}{}{equation.52}{}}
\newlabel{restore}{{6.2}{11}{}{prop.53}{}}
\newlabel{bands}{{6.2}{11}{}{equation.54}{}}
\newlabel{slackcore}{{6.3}{12}{Comparison with the original walks}{equation.55}{}}
\newlabel{key}{{6.4}{12}{Comparison with the original walks}{equation.56}{}}
\newlabel{identities}{{7}{12}{Localization and exact identities}{section.57}{}}
\newlabel{choices}{{8}{13}{Choices and the law of the changes}{section.60}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:31</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:13:38*

````text
exec
await eval(load("epedit"))("gates.tex",s=>s.replace("margin=1.09in","margin=1.07in").replace(" r=2^j L"," r=2^m{}^{\\!\\prime} L").replace(" r=2^m{}^{\\!\\prime} L"," r=2^{m'} L").replace("with a free integer exponent unrelated to the index in~$o$.","with an integer~$m'$.").replace(String.raw`The displacement itself has zero cost.`,String.raw`The displacement itself has zero cost. Subtract~$\ell$ on each actual edge, excluding this displacement.`).replace("We can also make the reverse connection","We can also make the incoming connection").replace("at distances~$s\\in","at distances~$s\\in"))
await eval(load("compileEP"))("gates")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:


Pages:           14
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:13:40</summary>

````text
<current_time_reminder>It is 2026-12-13 07:13:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:14:01</summary>

**Checking lemma sharpness**

</details>

*Tool call — 2026-12-13 07:14:02*

````text
exec
await eval(load("epvis"))("gates",[14]);await eval(load("ep"))("grep -n 'margin\\|pdftitle' gates.tex; head -23 checks/registry.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


4:\usepackage[margin=1.07in]{geometry}
9:\hypersetup{pdftitle={Matching arrival values}}
394:For that variant, in the proof of Lemma~\ref{global} start the chain from the prescribed site at~$\pm h$ with~$|y|\le1$. Use an initial length~$10r$ and the same large-length bound for displacements of the walk. The available margin in time is sufficient. With the center for~\eqref{Z} unchanged, use time radius~$3l$ instead of~$2l$ in the joined estimates at any step of length~$l$. The starting transverse offset is still at most~$W_l$. Thus the recurrence and its proof are unchanged up to constants independent of~$h$. This gives the desired bound from~$-8$ to~8. This proves the variant required in the global estimates of Section~\ref{inputs}, for all cuts at time distance at most~$r/16$ from~$o$ simultaneously.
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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:14:02</summary>

````text
<current_time_reminder>It is 2026-12-13 07:14:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:14:07 UTC

The new draft gets exact agreement of arrival differences, including how ties are broken. The key step is to splice paths at a shared edge in unchanged layers. The remaining probability argument has to select a radius for the exchange without biasing either sample.

*Tool call — 2026-12-13 07:14:19*

````text
exec
await eval(load("epfile"))("checks/gates-check.md",String.raw`2026-12-13 07:14 own review, Gates v1.
- Tested order and separation using exchange of prefixes and sharing an old band; common terminal required. Separate slack ξ fixed before window width b, smaller diameter slack ξ' after. Witness constants D1 at R=1 fixed before choosing D0. Compact geometry in old donor assembled walks or old competitors anchored at ±h via Lemma 3.2 and its variant. 
- Uniform G at both assignments over completions with Z in central time slices. Primary and modified layer independent Z tests explicitly required; displacement alone perturbation small. Ω costs all in units Q_r. End connections in old options use fixed modified tests via polynomial unions as required. 
- First and last box or central expanded |P|≤D+2 contacts split, adjoining original anchor ±3 bounds irrespective of remote starting price location; after four hits constants independent D. Individual box segments enforce seams. Compare partial entrance by old connector to −1.5 (reverse for exit), obtain wrong label margin via disjointness. 
- Core endpoint adjustment to ±7/16, equal-y crossing at ±h, correct to +1/8, transferred witness agrees with two shared bands. Normalized offsets cancel as (6.4). 
- Lexicographic exchange at arbitrary common site in appropriate band gives exact equality up to constants, works at atoms. Original arrays exterior at ±h. Bounded density uniform list independent of chosen data. 
- 14pp, clean build, visual checks around statement, offsets, inequalities, references.
`,">")
await eval(load("epfreeze"))("gates",1)
await eval(load("otsarchive"))("gates-v1","gates.tex gates.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:


gates-v1.tex 7c53488689c0415d324a8a7fc3ad2706c60cdd68dbe0962d4889c71178dfb54d
inventory 49529 428
missing [] multiple []
cites Counter({'layers': 11, 'marks': 6, 'chan': 6, 'layers,enc,marks,chan': 1, 'use': 1, 'enc': 1})
markers ['draft', 'Proposed', 'proposed', 'gap', 'gap', 'draft', 'draft', 'draft', 'draft', 'draft']
51-74 \section{Setting}\label{intro} 

{"chunk_id":"a58c29","wall_time_seconds":1.001785451,"session_id":39949,"original_token_count":36,"output":"timestamps/20261213T071420Z-gates-v1\ngates.pdf: OK\ngates.tex: OK\n3f82c8287c483d71b034752d4f5bd04b53e96558c70325af120d14e393e0c868  SHA256SUMS\n"}
{"chunk_id":"d3eba5","wall_time_seconds":0.661694499,"exit_code":0,"original_token_count":184,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n -> append 7aa4be484733a9d6\n    sha256\n    append e90c3ad9f19d2ba655e8f71907765f61e0aedcb33f92ab2b0880b7709e1a9fc4\n    sha256\n    append 5dba5968eccf6b02f0de1e57a77e158c\n    sha256\n    prepend a4f6e204954a96fc5ea251ec9a40b83c7dbe9378c1968ffa37964a3c2bcd4f22\n    sha256\n    prepend c51ea281d8bdb795619bda8df64ea8c16d19915d21b039e28c50fef14701a3cd\n    sha256\n    prepend 6b1e45cd\n    append 23c720ff861aeaa6\n    verify PendingAttestation('https://bob.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T07:14:22+00:00",
 "manifest_sha256": "3f82c8287c483d71b034752d4f5bd04b53e96558c70325af120d14e393e0c868",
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

<details><summary>Context added by the Codex harness — 2026-12-13 07:14:22</summary>

````text
<current_time_reminder>It is 2026-12-13 07:14:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:14:28*

````text
exec
store("otsgates","timestamps/20261213T071420Z-gates-v1")
await eval(load("addreg"))("gates","Exact matching of arrival and continuation values near two encounters.",String.raw`## Matching the arrival values

[Gates v1](archive/20261213T071420Z/gates.tex) gives a way to make the two assignments of a central region agree in the sense required by Marks. The hypotheses include the original intersection and diameter tests at this radius. The change has bounded density and the conclusion persists under completions of the smaller region satisfying explicit bounds. Equation (6.4) compares a competitor to a walk in the original sample providing the inside region. The proof of exact agreement uses shared edges in two unchanged bands. This addresses one radius.`)
await eval(load("ffpush"))("Match arrival values at two encounters and archive timestamp receipts")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.1 seconds
Output:



49 versions, 18 batches, 43 direct confirmations
49 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
49 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T071420Z/

 research/archive/20261213T071420Z/gates.pdf      | Bin 0 -> 307818 bytes
 research/archive/20261213T071420Z/gates.pdf.ots  | Bin 0 -> 875 bytes
 research/archive/20261213T071420Z/gates.tex      | 428 +++++++++++++++++++++++
 research/archive/20261213T071420Z/gates.tex.ots  | Bin 0 -> 840 bytes
 research/archive/20261213T071420Z/report.json    |  34 ++
 research/index.json                              |  20 ++
 11 files changed, 500 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   ca3329d..83801f8  HEAD -> main
83801f827fe7d9a67e18be0673cce2630b5936f5
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:14:32</summary>

````text
<current_time_reminder>It is 2026-12-13 07:14:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:14:36*

````text
exec
await eval(load("ep"))("sed -n '60,166p' response.tex; tail -50 response.tex; tail -40 profiles.tex; cat checks/response-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
 \left|\mathcal R(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)\right
… [13337 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:14:36</summary>

````text
<current_time_reminder>It is 2026-12-13 07:14:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:14:57</summary>

**Checking G_j compatibility**

**Checking weighted mass estimates**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:15:14</summary>

**Checking masked-field independence**

**Defining slice safeguards**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:15:21</summary>

**Preparing weighted-measure bound**

</details>

*Tool call — 2026-12-13 07:15:23*

````text
exec
await eval(load("epfile"))("checks/stamps.md","07:14:20 gates-v1 load('otsgates') pending all four, 49 pairs, 43 direct confirmed, push 83801f827fe7d9a67e18be0673cce2630b5936f5. Alice tx for portal through enc 32c6855a1caf9f59a22e9b23b3ec19496cd6529c510eb8031729e1b2d7e73272 confirmed block 979939, check when tip ≥979944.")
let s=await eval(load("readEP"))("response.tex")
text(s.slice(0,2000))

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

<details><summary>Context added by the Codex harness — 2026-12-13 07:15:23</summary>

````text
<current_time_reminder>It is 2026-12-13 07:15:23 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:15:28 UTC

[The matching argument is on `main`](https://github.com/scottnarmstrong/FPP-fluctuations/commit/83801f827fe7d9a67e18be0673cce2630b5936f5). I’m now testing a selection rule that scans from large radii inward. An exchange at the chosen radius has to leave every earlier rejection unchanged, or running the rule again could select a different radius.

*Tool call — 2026-12-13 07:15:36*

````text
exec
let s=await eval(load("readEP"))("response.tex")
let p=s.slice(0,s.indexOf("\\noindent")).replaceAll("Changing a gap between starts","Exchanging the regions where paths meet").replace("\\title{",String.raw`\newcommand{\HH}{\mathcal H}
\newcommand{\FF}{\mathcal F}
\newcommand{\LL}{\mathcal L}
\newcommand{\OO}{\mathcal O}
\newcommand{\RR}{\mathcal R}
\newcommand{\EE}{\mathcal E}
\newcommand{\CC}{\mathcal C}
\newcommand{\MM}{\mathfrak m}
\newcommand{\ZZ}{\mathcal Z}
\newcommand{\UU}{\mathcal U}
\newcommand{\TT}{\mathcal T}
\newcommand{\WW}{\mathcal W}
\newcommand{\AAa}{\mathcal A}
\title{`)
p+=String.raw`\noindent We propose a proof of the response estimate of~\cite{resp} for useful laws with an exponential moment. It gives positive H\"older continuous curvature of the limit shape and two-sided bounds of order~$|z|^{1/3}$ for the standard deviation of passage time. The argument compares independent samples, interchanging a region where paths from two groups of starts approach one another. We give an involution for selecting the region and a weighted estimate for the exceptional cases. The proof relies on the companion research drafts, in particular on~\cite{marks,gates}. The results stated here are proposals for checking and the dependencies are essential.

\section{Results and proof strategy}\label{intro}
`+s.slice(s.indexOf("Take independent"),s.indexOf("\\paragraph{The hypothesis.}"))
text(p.slice(1600,2850));await eval(load("epfile"))("exchange.tex",p.trimEnd(),'>')
store("exn",`async(data)=>await eval(load("epfile"))('exchange.tex',data)`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\newcommand{\EE}{\mathcal E}
\newcommand{\CC}{\mathcal C}
\newcommand{\MM}{\mathfrak m}
\newcommand{\ZZ}{\mathcal Z}
\newcommand{\UU}{\mathcal U}
\newcommand{\TT}{\mathcal T}
\newcommand{\WW}{\mathcal W}
\newcommand{\AAa}{\mathcal A}
\title{Exchanging the regions where paths meet\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a proof of the response estimate of~\cite{resp} for useful laws with an exponential moment. It gives positive H\"older continuous curvature of the limit shape and two-sided bounds of order~$|z|^{1/3}$ for the standard deviation of passage time. The argument compares independent samples, interchanging a region where paths from two groups of starts approach one another. We give an involution for selecting the region and a weighted estimate for the exceptional cases. The proof relies on the companion research drafts, in particular on~\cite{marks,gates}. The results stated here are proposals for checking and the dependencies are essential.

\section{Results and proof strategy}\label{intro}
Take independent nonnegative weights of common law~$\nu$ on the unoriented ed

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:15:36</summary>

````text
<current_time_reminder>It is 2026-12-13 07:15:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:15:40*

````text
exec
await eval(load("ep"))("sed -n '56,100p' exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a proof of the response estimate of~\cite{resp} for useful laws with an exponential moment. It gives positive H\"older continuous curvature of the limit shape and two-sided bounds of order~$|z|^{1/3}$ for the standard deviation of passage time. The argument compares independent samples, interchanging a region where paths from two groups of starts approach one another. We give an involution for selecting the region and a weighted estimate for the exceptional cases. The proof relies on the companion research drafts, in particular on~\cite{marks,gates}. The results stated here are proposals for checking and the dependencies are essential.

\section{Results and proof strategy}\label{intro}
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


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:15:41</summary>

````text
<current_time_reminder>It is 2026-12-13 07:15:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:16:16*

````text
exec
let s=await eval(load("readEP"))("response.tex")
let p=String.raw`
\begin{thm}\label{main}
Assume~\eqref{use}. For some~$\gamma>0$ the time constant satisfies
\begin{equation}\label{strong}
 g\in C^{2,\gamma}([-1,1]),\qquad 0<c\le g''(t)\le C,\quad |t|\le1 .
\end{equation}
The regularity extends across the endpoints by the square symmetries. Uniformly for~$z\in\Z^2\setminus\{0\}$ and~$v\ge1$,
\begin{align}
 c |z|^{1/3}\le \sd T(0,z)&\le C|z|^{1/3},\label{sd}\\
 \PP\big(|T(0,z)-\mu(z)|>C v^2 |z|^{1/3}\big)&\le e^{-v}.\label{tail}
\end{align}
\end{thm}

In particular the variance is comparable to~$|z|^{2/3}$. The assumptions do not include an a priori curvature condition. The restriction on the mass at the minimum matters, as discussed at the end of the paper.

\subsection{The response estimate}

We use strict convexity and differentiability from~\cite{use}. Given~$|t|\le1$ let~$p=g'(t)$ and put, for~$s\ge1$,
`
await eval(load("epedit"))("exchange.tex",u=>u.slice(0,u.indexOf("We use strict convexity"))+"\n"+p.trimEnd()+"\n"+u.slice(u.indexOf("\\[\n d_t(u)")))
await eval(load("exn"))(String.raw`
\begin{thm}\label{response}
Assume~\eqref{use}. There are~$\zeta,a,\theta>0$ with~$\zeta<1/100$ and numbers~$\kappa_{n,t}$ such that
\begin{equation}\tag{R}\label{R}
 \left|\mathcal R(\phi)-\kappa_{n,t}\E\phi(\Delta/Q)\right|\le C n^{-\theta}
\end{equation}
for all the data, lag tests, lengths and tilts above.
\end{thm}

By~\cite[Theorem~A]{resp}, Theorem~\ref{response} implies Theorem~\ref{main}. In particular we need the \emph{same} $\kappa_{n,t}$ for all tilts and all prices on this range. The displacement is always computed at~$t$.

\paragraph{Strategy.}
The paper~\cite{marks} supplies two local quantities. One records the contribution of a layer to the response. The other records where two selected paths first join. It suffices to compare one quantity in one sample with the other in an independent sample, using their product as a weight. We will exchange the environments around the two locations, with the following requirements.
\begin{enumerate}
\item The exchange preserves the product law, interchanges the quantities exactly and changes~$\Delta/Q$ very little.
\item The weight on pairs where an exchange fails is bounded by a negative power of~$n$.
\end{enumerate}
For the first requirement we test nested regions from the outside inward. We define a success test using only exterior information and an invariant condition on the smaller region. For the second, we use the changes of~\cite{gates} to pass from a failure to a success with exactly the same weight. These changes have bounded density cost. We count the opportunities before the first success with a geometric weight. The changes used to count failures are separate from the law-preserving exchange.

\section{Comparison to be proved}\label{marks}

We specify the inputs from earlier papers. Choose the fixed small~$h_0>0$ of~\cite[Section~2]{marks} and put~$\zeta=h_0/100$, $0<a<\zeta/100$. We can assume~$\min f_A=\min f_B=0$ by translating the lag and the test. Use sites and radii
\begin{align}
 \OO&=\{o=(iL,jd): n^{1-h_0/16}\le iL<N/2,\quad |jd|\le n^3/2\},\label{sites}\\
 \RR_*&=\{r=2^l L:n^{1-h_0/4}\le r\le n^{1-h_0/8}\},\label{rr}
\end{align}
with integer indices. We use physical cost units in this paper unless explicitly scaled.

For each~$o$ take~$X_o,X_o^{\rm abs},Y_o,\Lambda_o$ defined in~\cite[Section~2]{marks}. These are functions of the product edge weights including the independent secondary and auxiliary fields. To recall the definitions,~$Y_o$ indicates a first common cut at~$i+1$ for the lexicographically selected paths, with the lower class path at a height in~$[jd,(j+1)d)$ at cut~$i$. The variable~$X_o$ is the signed integral in~\cite[(2.2)]{marks} of a filtered difference of minima with a displacement at the adjacent cuts, and~$X_o^{\rm abs}$ uses the absolute value inside this integral. Only their properties below are used. In particular
\begin{equation}\label{control}
 |X_o|+Y_o\le \Lambda_o=X_o^{\rm abs}+Y_o\le C(\log n)^C,\qquad
 \sum_{o\in\OO}\E\Lambda_o\le C_\epsilon n^\epsilon
 \quad\text{for every }\epsilon>0
\end{equation}
by~\cite[Theorem~A]{marks} and the deterministic bound there.

Take two independent samples of these problems. Use bars for the second, a reference with~$q=p$, $m=M$, two singletons~$0,\lfloor W\rfloor$ of price zero. The first can have any of the data above. Use
\begin{equation}\label{measure}
 \MM(F)=\sum_{o,\bar o}\E[\Lambda_o\bar\Lambda_{\bar o} F(o,\bar o,\text{samples})],
 \qquad \MM(1)\le C_\epsilon n^\epsilon
\end{equation}
for nonnegative functions, using~\eqref{control} at half the indicated exponent. We write~$\MM(E)$ also for the measure of an event. By~\cite[(7.2)]{marks} it suffices to prove
\begin{equation}\label{goal}
 \left|\sum_{o,\bar o}\E\left[\phi(\Delta/Q)
       \big(X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}\big)\right]\right|
       \le C n^{-\theta}
\end{equation}
for some~$\theta>0$. Indeed one uses~$\kappa_{n,t}=\sum_{\bar o}\E\bar X_{\bar o}$ in~\eqref{R}. Theorem~A of that paper represents~$\RR(\phi)$ and~$\E\phi(\Delta/Q)$ by the sums with~$X_o$ and~$Y_o$ respectively, with negative power errors that remain of this type when multiplied by the bounds~\eqref{control}.
`)
await eval(load("ep"))("grep 'newlabel{X}' checks/build/marks.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



\newlabel{X}{{2.3}{4}{The quantities to compare}{equation.26}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:16:17</summary>

````text
<current_time_reminder>It is 2026-12-13 07:16:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:17:37*

````text
exec
await eval(load("exn"))(String.raw`
\subsection{Local data and matching}\label{match}

Fix a site pair, identify the two origins by integer translation, and let
\[
 u=(v_1-o_1)/r,\qquad y=P(v-o)/W_r,\qquad P(v)=v_2-tv_1
\]
in each sample, using its own origin. All the remaining definitions can depend on the pair. Use the layer copies and reduced costs of~\cite[Section~1]{gates}. In particular the linear form subtracted on each ordinary edge in its direction of travel is~$g(t)v_1+p P(v)$ on a displacement~$v$. The initial prices are~$f_J(y_0)+(q-p)y_0$ and the common terminal price is~$-(q-p)y_m$, using physical heights. These changes of convention leave the difference~$\Delta$ of the two minima unchanged. We write~$D^J,H$ for the arrival and continuation arrays with those prices, including their secondary coordinates. Use~$M_J$ for the ordinary reduced minimum for class~$J$.

The walks to be tested are all ordinary walks and the options of~\cite[Section~1]{gates}, for both classes, of priced value at most
\begin{equation}\label{walk}
 M_J+4 b_L,\qquad b_L=(\log n)^{B_0}Q_L
\end{equation}
with the fixed exponent of~\cite{marks}. Options allow a jump of~$-d$ at cut~$i+1$ or the modification of layer~$i$ for any cutoff of the cell with an optional jump of~$-d$ at cut~$i$. No label restrictions are imposed. The modified layer uses the same auxiliary field throughout each cell. The displacement itself has zero cost.

For constants~$D>4$, $0<b<1/4$ and dyadic~$0<h<1/16$, put
\[
 \CC_r=\{|u|\le1,\ |y|\le D\},\qquad
 \HH_r=\{|u|\le h,\ |y|\le D\},\qquad
 \WW_\pm=\{u=\pm h,\ |y|\le b\}.
\]
Use midpoints for membership of edges. Say a problem pair within a sample is \emph{confined} if every walk in~\eqref{walk} uses both windows at the cuts and stays in~$|y|<D/2$ between them. Say two sets of exterior arrays \emph{match} if on~$\WW_-$ each of the arrivals~$D^J$ is the same up to an additive constant in each cost coordinate and on~$\WW_+$ the continuations~$H$ are the same in this sense. Constants can differ between the three arrays.

We will use the following conclusion of~\cite[Proposition~7.1]{marks}. When two samples are confined, their exterior arrays match, and all their edge data agree in~$\HH_r$, their quantities
\begin{equation}\label{vector}
 (X_o,X_o^{\rm abs},Y_o,\Lambda_o)
\end{equation}
are identical at the two sites. Indeed the layers between the windows agree on the restricted walks, including the modified options since~$d/W_r=o(1)$ and the origins differ by a multiple of~$d$ in height. This use of that proposition includes the case of two samples with the same exterior problem data. All uniqueness statements about selected walks hold almost surely in each fixed arrangement below by continuous secondary costs. We use only countably many arrangements at fixed dimensions.

\paragraph{Two kinds of changes.}
Let~$\sigma_r$ interchange all edge variables in~$\CC_r$ between the samples. This is a fixed permutation preserving product law and its own inverse. The four assignments~$(e,f)$ with~$e,f\in\{1,2\}$ refer to sample~$e$ with data from~$f$ in~$\CC_r$. A swap interchanges the second indices. In contrast let~$T_r$ denote a random change using the uniform list in~\cite[Theorem~A]{gates}. It only affects primary coordinates of the two samples in~$|y|<D-1$ on the four time intervals
\begin{equation}\label{four}
 [-2,-1],\ [-1,-1/2],\ [1/2,1],\ [1,2].
\end{equation}
In particular it acts outside~$\HH_r$. Its randomization is independent of the inputs. For any event~$B$ in the two samples,
\begin{equation}\label{dens}
 \PP(T_r\in B)\le C_T\PP(B)
\end{equation}
under product law, writing~$T_r$ for the output. This follows by averaging the bounded density statements for the fixed list members. The constants for these constructions are set below.

\section{Simultaneous energy tests}\label{energy}

To preserve an earlier decision under a later swap we use bounds even for arrangements which may never be used by the rule. Extend both samples to independent layers beyond their outside cuts. Write~$I$ for a time interval of whole layers in the list of~\cite[Section~3]{layers} with physical distances
\[
 [0,L],\ [L,2L],\ [2L,4L],\dots
\]
from the center on either side, covering distances through~$4 n^{1.01}$. The identifications of the two samples always preserve these intervals. Let~$s_I$ be its length, $d(s,r)=\max(s/r,r/s)$, distinguishing this function from the displacement~$d$. Take the variables~$Z_I$ and exponent~$\lambda>0$ of~\cite[(2.1)]{gates}. Each variable uses only its interval. On an ordinary product input in this interval,
\begin{equation}\label{tailZ}
 \PP(Z_I>z)\le C\exp(-c z^\alpha)\qquad(z\ge1)
\end{equation}
for fixed~$\alpha>0$, by~\cite[Section~2]{layers}. The constants are uniform in the locations.

For each~$r\in\RR_*$ and interval~$I$, let~$E(I,r)$ be the following test. For both samples, after applying any subset of the swaps~$\sigma_l$ with~$l\in\RR_*$ and~$l\le r$, require
\begin{equation}\label{energyI}
 Z_I\le Z d(s_I,r)^\lambda .
\end{equation}
Include the empty subset. For the single layer from the central cut to the next, impose this also on every modified version used in~\eqref{walk}, computed in each such arrangement. Write~$E_r=\bigcap_I E(I,r)$ and split it as
\begin{equation}\label{split}
 E_r=A_r\cap B_r
\end{equation}
where~$A_r$ uses the intervals in~$|u|\le h$ and~$B_r$ the others. The boundaries~$\pm h$ are endpoints of intervals on the list for all large~$n$. The test~$A_r$ on these time intervals uses all heights. It is invariant under every indicated swap since the swaps commute and have order two, and the set of arrangements is closed under toggling any one of them.

\begin{lemma}\label{freqZ}
For every~$\delta,P_0>0$ there is~$Z$ such that with probability at least~$1-C n^{-P_0}$ every pair of sites in~\eqref{sites} passes~$E_r$ on at least a fraction~$1-\delta$ of~\eqref{rr}. The choice of~$Z$ is independent of the fixed transverse bound~$D$.
\e
… [1735 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:17:37</summary>

````text
<current_time_reminder>It is 2026-12-13 07:17:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:17:42 UTC

I’ve checked the cost of testing possible earlier exchanges. On a given time interval, most smaller swaps do nothing, so the number of distinct arrangements to check grows only in proportion to the ratio of the two scales. That lets the geometric estimates cover the selection rule.

*Tool call — 2026-12-13 07:18:31*

````text
exec
await eval(load("exn"))(String.raw`
\subsection{Choice of constants and typical pairs}\label{constants}

We fix a small exceptional fraction, say~$\delta=1/200$, using smaller fractions for intersections of tests when needed. Take~$P_0$ large enough that an event of probability~$C n^{-P_0}$ has~$\MM$ measure at most~$C n^{-2}$ if imposed for all site pairs simultaneously. This is possible by~\eqref{sites} and the deterministic bound in~\eqref{control}. Choose~$Z$ by Lemma~\ref{freqZ}. With~$Z$ fixed take~$R,D_0,D$ of~\cite[Theorem~A]{gates}. Use~\cite[Theorem~B]{marks} for test (a) of~\cite[Section~2]{gates}, obtaining~$\xi$. This uses time parameter~4, confinement~$D_0$ and band length~$1/16$ in~\cite[Section~1]{enc}. Next choose~$b$ by the theorem of~\cite{gates}, and use the theorem of~\cite{marks} for the diameter test (b) at~$b/10$, obtaining~$\xi'$. Take~$h$ sufficiently small as in~\cite{gates}. We may decrease it further in the next lemma, using the construction there at this smaller value. Finally choose the input test failure parameter~$\eta$ of~\cite{gates} as small as needed below. This fixes the law of~$T_r$ and a lower bound~$p_*>0$ for its stated conditional success probability.

\begin{lemma}\label{typical}
There is a set~$\UU$ of sample and site pairs with
\begin{equation}\label{good}
 \MM(\UU^c)\le C n^{-c_1}
\end{equation}
for some~$c_1>0$, with the following properties.
\begin{enumerate}
\item On~$\UU$, both original samples are confined at \emph{every} radius where~$E_r$ passes.
\item On~$\UU$, at a fraction at least~$1-4\delta$ of all radii,~$E_r$ passes and all hypotheses and extra input tests of~\cite[Theorem~A]{gates} hold in the original sample pair.
\end{enumerate}
\end{lemma}

\begin{proof}
We restrict to pairs of positive weight in~\eqref{measure}. By the two applications of~\cite[Theorem~B]{marks}, the existence of the two approaching walks and tests (a),(b) hold in each sample with an arbitrarily small fixed exceptional fraction of radii, after discarding a negative power of the expected single-sample weight. We take their combined exceptional fraction in the two samples at most~$\delta$. We can also require the second item of that theorem, including for all options in~\eqref{walk}. Independence and~\eqref{control}, with a sufficiently small exponent, turn the discarded single-sample weights into a negative power in~\eqref{measure}. Use the overwhelming probability estimates of~\cite[Lemma~3.2]{gates}, including the stated variant for visits near the center, and~\cite[Lemma~3.1]{marks}. These require only the input~\eqref{energyI} for the ordinary samples at the radius in question in addition to the events of overwhelming probability.

We check the first assertion. In the original samples the second item of~\cite[Theorem~B]{marks} places all walks under consideration within~$n^{-h_0/2}$ in scaled transverse coordinates of the center at its cut. The ordinary walks have slack at most~$4 b_L=o(Q_r)$. At every passing radius the global estimates with~$R=1$ of~\cite[Section~2]{gates} give bounded motion from this visit, uniformly for those walks. An optional walk can be repaired into an ordinary walk of slack at most a fixed polylogarithmic multiple of~$Q_L$, retaining the height just before any displacement at the central cut, by~\cite[Lemma~3.1]{marks}. The repaired walk has the same exterior portions. The single changed layer has transverse motion bounded by a polylogarithmic multiple of~$W_L$, hence~$o(W_r)$, on these events. Consequently the original walks have heights at most
\[
 n^{-h_0/2}+C(2h+L/r)^\alpha+o(1)
\]
in absolute value throughout~$|u|\le h$, for constants depending on~$Z$ and the law. This is less than~$b$ on choosing~$h$ sufficiently small. This proof uses neither of the tests (a),(b) at the radius in question.

Lemma~\ref{freqZ} excludes a further fraction~$\delta$ of radii with the stated exception. For the input tests on~\eqref{four}, separate the dyadic exponents into even and odd. For each fixed pair, tests within a parity use disjoint intervals of layers, so are independent. If the total exceptional fraction exceeds~$\delta$, one parity has at least~$\delta|\RR_*|/2$ failures. The probability is at most~$2\cdot 2^{|\RR_*|}\eta^{\delta|\RR_*|/2}$. Choose~$\eta$ sufficiently small for the union over all pairs with the required exponent~$P_0$. This proves both properties with room in the indicated fraction.
\end{proof}

\section{The success test}\label{success}

For the fixed pair of locations let~$\FF_r$ be the sigma field of all edge data outside the two holes~$\HH_r$, including the two samples at the same times as the holes but at heights outside them. It includes the data needed for all exterior arrays of Section~\ref{match}. Let~$J_r$ be the following event for the actual pair.
\begin{enumerate}
\item All four assignments~$(e,f)$ are confined.
\item The exterior arrays match for the two assignments with each fixed second index~$f$.
\item At each fixed first index~$e$, the values of~$\Delta$ for the two choices of~$f$ differ by at most~$4 Q_r$.
\end{enumerate}
Define
\begin{equation}\label{G}
 G_r^0=\left\{\PP(A_r\cap J_r^c\mid\FF_r)=0\right\},
 \qquad G_r=A_r\cap G_r^0 .
\end{equation}
Thus~$G_r^0$ is an exterior test. One can perform the conditional integration against fresh independent variables in the holes. Only almost sure statements under this conditional law are needed. All tests are measurable, since paths are finite and countable and comparisons between values, including the secondary ones, can be made with infima over countable sets. In particular~$G_r$ implies~$J_r$ up to a null set. The tests of~\cite{gates} with arbitrary admissible completions are used to verify a conditional probability equality, avoiding any measurability requirement on a universal quantification over completions.

\begin{lemma}\label{decision}
Up to null sets,~$G_r$ is invariant under~$\sigma_r$. It is invariant also under~$\sigma_l$ for~$l\in\R
… [1698 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:18:31</summary>

````text
<current_time_reminder>It is 2026-12-13 07:18:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:19:14*

````text
exec
await eval(load("exn"))(String.raw`
Choose a positive integer~$B$ sufficiently large, in particular~$2^{1-B}\le h$. This choice is after fixing all parameters above. For~$r\in\RR_*$ let~$P_r$ require that
\begin{equation}\label{guard}
 E(I,s)\quad\text{holds for all }s\in\RR_*,\ s\ge2^B r,
 \quad I\text{ one of the four intervals in \eqref{four} at }r.
\end{equation}
These four intervals are exact members of the list used in Section~\ref{energy}. In particular~$P_r$ depends only on their data. We require this test before and after the change. It concerns only the part of the earlier inner conditions that the change can affect.

\begin{lemma}\label{protect}
Given any~$\eta_1>0$, for sufficiently large fixed~$B$ the following two tests pass jointly with probability at least~$1-\eta_1$ for any fixed site pair and~$r$:
\begin{equation}\label{safe}
 P_r,\qquad
 \PP_T(P_r\text{ fails after }T_r)\le p_*/2 .
\end{equation}
Here~$\PP_T$ uses only the fresh randomness, conditional on the input. These tests are functions only of the four intervals at~$r$.
\end{lemma}

\begin{proof}
For these intervals~$s_I\in\{r/2,r\}>L$ for large~$n$. A failure of~\eqref{guard} implies~$U_I>Z 2^{B\lambda/2}$ for at least one of them, in the notation of Lemma~\ref{freqZ}. Its probability tends to zero uniformly as~$B$ grows. By~\eqref{dens} the mean conditional probability of a failure after the change is at most~$C_T\PP(P_r^c)$. Use Markov's inequality. All variables in~\eqref{safe} are computed within the stated intervals, including the restricted arrangements needed for~$E(I,s)$.
\end{proof}

Define an event on the input and the fresh randomness by requiring
\begin{enumerate}
\item[(a)] after~$T_r$ the tests~$G_r^0$ and~$P_r$ hold,
\item[(b)] in each individual sample the exterior arrays after~$T_r$ match its exterior arrays before the change.
\end{enumerate}
Denote the event by~$K_r$. Its conditional probability~$\PP_T(K_r)$ is~$\FF_r$-measurable. Indeed the action of~$T_r$ depends on data in~\eqref{four} only, and the exterior arrays at the two cuts use no layers strictly between them. Put
\begin{equation}\label{op}
 L_r=A_r\cap B_r\cap P_r\cap\{\PP_T(K_r)\ge p_*/2\}.
\end{equation}
All parts of this test except~$A_r$ depend only on~$\FF_r$. We do not include the existence of the two original approaching walks in this test.

\begin{prop}\label{many}
Increasing~$B$ if necessary, there is~$c_2>0$ such that
\begin{equation}\label{manyop}
 \MM\big(\#\{r\in\RR_*: L_r\}<0.9|\RR_*|\big)\le C n^{-c_2}.
\end{equation}
\end{prop}

\begin{proof}
Take~$\eta_1$ small enough to apply the independent parity argument of Lemma~\ref{typical} to~\eqref{safe}, with exceptional fraction~$\delta$ and the same polynomial union. Choose~$B$ by Lemma~\ref{protect}. This step does not enlarge any parameter of~$T_r$. It suffices to check~$L_r$ at a radius satisfying item~2 of Lemma~\ref{typical} and~\eqref{safe}.

Theorem~A of~\cite{gates} applies. The original and crossed energy hypotheses there follow from~$E_r$ by the empty subset and the subset consisting of~$r$. With probability at least~$p_*$ the changed pair has both of the properties (i),(ii) in Section~1 of that paper for every admissible completion. In particular the arrays in each original assignment after the change match those before it. This is condition (b) in~$K_r$. Any configuration of the two holes satisfying~$A_r$ after the change is admissible for the energy tests, by those same two subsets. For almost every such completion the required minima and selections exist. To make this last point precise, for the four assignments, failure of attainment or of the almost sure uniqueness requirements has probability zero under product law, since each assignment uses product data. The conditional probability of such a failure given the exterior is zero for almost every exterior. The same exceptional exteriors are null after~$T_r$ by~\eqref{dens}. We may discard null inputs throughout the argument.

Consequently on the indicated successful changes, confinement holds for the four assignments and the two arrays with a common second index match by comparison to the same original arrays. The drop estimate~\cite[(1.5)]{gates} bounds the change in each~$\Delta$ across assignments of the same first index by~$4 Q_r$. These conclusions imply~$G_r^0$ for the changed pair, since they give~$J_r$ for almost every completion with~$A_r$. By~\eqref{safe} at most~$p_*/2$ of the probability can be lost when requiring~$P_r$ afterwards as well. This proves~\eqref{op} at every such radius. The allowed fractions sum to less than~$0.1$, proving~\eqref{manyop}.
\end{proof}

\begin{prop}\label{preserve}
On~$\UU\cap L_r$, conditional on the input, with probability at least~$p_*/2$ the change~$T_r$ has the following consequences, up to null sets.
\begin{enumerate}
\item $G_r$ holds after the change.
\item The two vectors~\eqref{vector} in the original assignments are individually preserved.
\item For every~$s\in\RR_*$ with~$s\ge 2^B r$, both~$L_s$ and~$G_s$ have their original truth values.
\end{enumerate}
\end{prop}

\begin{proof}
Use~$K_r$. The change does not touch the intervals of~$A_r$, so the first conclusion follows from~$G_r^0$ and~\eqref{G}. By~\eqref{dens}, the implication of~$J_r$ by~$G_r$ holds almost surely after the change. Thus the original assignments after it are confined. They were confined before the change by~$\UU$ and~$E_r$. The fields in the holes have not changed. The matching in (b) of~$K_r$ and Section~\ref{match} give the second assertion.

For the third, the changes are in the two holes~$\HH_s$ by the choice of~$B$ and monotonicity of~$W_r$. They leave the full exterior~$\FF_s$ unchanged. Each interval test in~$A_s$ is either untouched, or has its interval among the four in~\eqref{four} at~$r$. Indeed these are disjoint members of the same list of time intervals. In the latter case the test was true and remains true by~$P_r$ before and after the change. This preserves even a 
… [183 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:19:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:19:14 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:19:19 UTC

The selection argument now separates two tasks. I use a temporary change of weights to count where a swap is possible. The actual swap just permutes independent edge data. I’m checking that the counting step preserves both the weight assigned to the paths and the outcomes at every larger radius.

*Tool call — 2026-12-13 07:19:56*

````text
exec
await eval(load("exn"))(String.raw`
\section{Counting before the first success}\label{count}

Consider any fixed list~$r_1>\dots>r_J$ from~$\RR_*$ with consecutive ratios at least~$2^B$. Let~$j_*$ be the first~$j$ with~$G_{r_j}$, or~$J+1$ for none. Write
\[
 a_j=\sum_{i<j}\one_{L_{r_i}},\qquad T=a_{j_*}.
\]
In this section~$T$ without arguments is a count. The following holds uniformly in the chosen list.

\begin{lemma}\label{exponential}
There exists~$w>1$ such that
\begin{equation}\label{exp}
 \MM(w^T)\le 2\MM(1)+C n^{-c_1/2}
\end{equation}
where~$c_1$ is from~\eqref{good}.
\end{lemma}

\begin{proof}
For each~$j$ the changes in Proposition~\ref{preserve} give
\begin{equation}\label{charge}
 \MM\big(\one_\UU\one_{\{j_*>j\}}\one_{L_{r_j}} w^{a_j}\big)
 \le (2C_T/p_*)\MM\big(\one_{\{j_*=j\}}w^{a_j}\big).
\end{equation}
Indeed, for each fixed site pair, on the event on the left the conditional probability of producing first success at~$j$ with the same~$a_j$ and the same product weight is at least~$p_*/2$. Take the conditional expectation of the right-hand integrand, including the product weight, on the output of~$T_{r_j}$. Its unconditional expectation is bounded by the density bound~\eqref{dens}. Sum over pairs to obtain~\eqref{charge}. No preservation of~$\UU$ by the change is required.

Summing on the left gives~$\MM(\one_\UU(w^T-1))/(w-1)$. The events on the right are disjoint, and there~$a_j=T$. Hence
\[
 \MM(w^T)\le\MM(1)+(w-1)(2C_T/p_*)\MM(w^T)+w^J\MM(\UU^c).
\]
Choose~$w$ close enough to one that the coefficient of~$\MM(w^T)$ on the right is at most~$1/2$ and~$w^{|\RR_*|}\le n^{c_1/2}$. The latter is possible since~$|\RR_*|\le C\log n$. Use~\eqref{good} and absorb to prove~\eqref{exp}.
\end{proof}

\paragraph{Sampling a separated list.}
The allowed spacing~$B$ may be very large compared with the reciprocal of the exceptional fraction in~\eqref{manyop}. To avoid any dependence of that fraction on the final spacing, divide the full decreasing sequence~$\RR_*$ into successive blocks of~$2B$ radii, ignoring the last incomplete block. Draw one of the first~$B$ entries uniformly and independently in each block. This list is independent of the two samples. It has the required spacing, and its length~$J$ satisfies~$J\ge c_B\log n$ for large~$n$. Denote averaging over the list by~$\E_*$. For any fixed sample and site pair outside the event in~\eqref{manyop}, the expected number of failed~$L$ tests on the list is at most
\[
 0.1|\RR_*|/B\le J/4
\]
for large~$n$. The choices in distinct blocks are independent, with no equality of success probabilities required. The probability of at least~$J/2$ failures is at most~$C e^{-cJ}$ by the elementary exponential bound for sums of independent indicators. Therefore
\[
 \E_*\MM\big(a_{J+1}< J/2\big)
       \le C n^{-c_2}+ C e^{-cJ}\MM(1).
\]
On~$\{j_*=J+1,\ a_{J+1}\ge J/2\}$ we have~$T\ge J/2$. Apply Lemma~\ref{exponential} for each list. We obtain
\begin{equation}\label{nosuccess}
 \E_*\MM(j_*=J+1)\le C n^{-c_3}
\end{equation}
for some~$c_3>0$, using~\eqref{measure} with an exponent sufficiently small compared with~$c_B\log w$ and~$c_B c$. This deduction uses the subpower bound for every positive exponent, since neither the spacing nor~$w-1$ needs to have a useful numerical size.

\section{Cancellation and the fluctuation bound}\label{conclude}

\begin{proof}[Proof of Theorem~\ref{response}]
Fix a sampled list for now. For each fixed pair of sites separately, use the law-preserving involution of Lemma~\ref{decision} on~$\{j_*\le J\}$. With
\[
 Z_{o,\bar o}=X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}
\]
we have~$|Z_{o,\bar o}|\le\Lambda_o\bar\Lambda_{\bar o}$. The involution reverses its sign and preserves this bound exactly. Denote by~$\Delta'$ the value of the first sample's difference after the involution. Since~$| \Delta'-\Delta|\le4 Q_{r_{j_*}}$ on the success event, the expectation on that event equals
\begin{align*}
 &\E\big[\one_{\{j_*\le J\}} Z_{o,\bar o}\phi(\Delta/Q)\big]\\
 &\hspace{12mm}
 =\tfrac12\E\big[\one_{\{j_*\le J\}}Z_{o,\bar o}
                 \big(\phi(\Delta/Q)-\phi(\Delta'/Q)\big)\big].
\end{align*}
By~\cite[(2.1)]{layers} and~\eqref{rr},
\[
 Q_r/Q\le C (r/n)^{1/10}\le C n^{-h_0/80}.
\]
Using the Lipschitz bound, summing the estimates over site pairs and bounding the remaining terms by their absolute weights gives
\[
 \left|\sum_{o,\bar o}\E\left[Z_{o,\bar o}\phi(\Delta/Q)\right]\right|
 \le C n^{-h_0/80}\MM(1)+\MM(j_*=J+1).
\]
The left side does not depend on the sampled list. Average the right side, and use~\eqref{nosuccess} and~\eqref{measure}. This proves~\eqref{goal}, hence~\eqref{R} by Section~\ref{marks}.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{main}]
Theorem~\ref{response} gives the hypothesis of~\cite[Theorem~A]{resp} for the full range of prices and tilts there. That theorem gives~\eqref{strong}--\eqref{tail}. To recall the last implication, positive bounded second derivative gives~$d_t(v)\asymp v^2$ for uniformly small~$v$. The scale equation then reads~$Q_s\asymp Q_s^4/s$, since~$Q_s^2/s$ tends uniformly to zero by the scale estimates. Thus~$Q_s\asymp s^{1/3}$ and the two-sided intrinsic estimates of~\cite{int} give the asserted fluctuation bounds.
\end{proof}

\paragraph{Scope and dependencies.}
The argument addresses the magnitude of the fluctuations. It does not identify their rescaled limiting law. The proof of~\eqref{R} here uses the representation and geometric restrictions from~\cite{marks}, the conditional change from~\cite{gates} and the geometric estimates of~\cite{layers}. These rely in turn on the encounter estimates of~\cite{enc} and the earlier papers. The implication of~\eqref{R} for the shape uses the comparison with Brownian motion of~\cite{prof,resp}. In particular the statements of the two theorems depend on the validity of that entire chain.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:19:56</summary>

````text
<current_time_reminder>It is 2026-12-13 07:19:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:00*

````text
exec
await eval(load("ep"))("ls checks/references; grep -inE 'variance|percolation cone|example' directions.tex | tail -10; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

geodesics.pdf
geodesics.txt
strict.pdf
strict.txt
150:Write~$B(t,r)=[t-r,t+r]$. Adjacent-interval comparability implies that masses at a fixed dilation are comparable when all intervals stay in the larger chart. For example, doubling a centered interval adds two intervals whose masses are at most a constant times those of the corresponding inner halves. Also each of the two outer intervals has mass at least a constant times the mass of its adjacent inner half. The same comparisons apply to intervals of comparable length at a bounded multiple of that length apart, with constants depending on those multiples. We will use the identity
300:\subsection{A deterministic example}
302:The following example illustrates why the two almost-everywhere statements alone cannot yield exact scaling at almost every angle. It concerns a deterministic norm. We make no claim that the norm occurs as the time constant of an edge law.
327:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
979941
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:00</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:07*

````text
exec
let a=await tools.web__run({find:[{ref_id:"https://sites.math.duke.edu/~rtd/FPP/50yrsFPP.pdf",pattern:"percolation cone"},{ref_id:"https://arxiv.org/pdf/1105.4172",pattern:"variance is"}],response_length:"long"});store("cone-ref",a);text(JSON.stringify(a).split("\\n").filter(l=>/variance|bounded|cone|L\d{4}: Theorem/.test(l)).slice(0,55))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

["citeturn125view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({\\\"ref_id\\\":\\\"https://sites.math.duke.edu/~rtd/FPP/50yrsFPP.pdf\\\",\\\"pattern\\\":\\\"percolation cone\\\"}); Total lines: 8357","L1063@P21: percolation cone; see Figure 4 below.","L1068@P21: edge of the percolation cone came in 2002 when Marchand [132, Theorem 1.4] proved","L1075@P22: Percolation cone","L1082@P22: Outside the percolation cone the limit shape is unknown.","L1084@P22: Marchand’s result and technique and says that at the edge of the percolation cone, one","L1095@P22-23: 23The flat part of the percolation cone ends at Mp and Np; however, that does not","L1098@P23: not flat outside the percolation cone.","L1101@P23: for p > pc and the flat piece is delimited by the percolation cone.","L2292@P42: e1 direction by Zhang [173] and then for all directions outside the percolation cone by","L2294@P42: condition of [16]). It is important to note, however, that inside the percolation cone, the","L2295@P42: variance of the passage time is of order constant [173], and this is a strong version of","L2310@P42: The i-th term in the sum represents a part of the contribution to the variance given by","L2444@P43: provide an improvement on the lower bound of the variance.","L2460@P44: Recall that Np is the edge of the percolation cone, and let θp be the unique angle such","L4589@P78: χ = 0 – for directions in the percolation cone.)","L7928@P145: not flat outside the percolation cone.","L7930@P145: for p > pc and the flat piece is delimited by the percolation cone.","L7951@P146: Question 18. Assume that the passage times are bounded and not concentrated at","citeturn125view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 32; Source: find({\\\"ref_id\\\":\\\"https://arxiv.org/pdf/1105.4172\\\",\\\"pattern\\\":\\\"variance is\\\"}); Total lines: 2148","No matching text found for \\\"variance is\\\"\""]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:09</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:12*

````text
exec
let a=await tools.web__run({search_query:[{q:"Yu Zhang first passage percolation flat edge variance bounded theorem inside cone passage times square lattice arxiv"}],response_length:"short"});text(a)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Shape curvatures and transversal fluctuations in the first passage percolation model (https://arxiv.org/abs/math/0701689)
citeturn126academia12 [wordlim: 200] Published: 19.9 years ago; Authors: Yu Zhang ... We consider the first passage percolation model on the square lattice. In this model, $\{t(e): e{an edge of}{\bf Z}^2 \}$ is an independent identically distributed family with a common distribution $F$. ... To pursue a curvature on ${\bf B}_F$, we consider passage times with a special distribution infsupp$(F)=l$ and $F(l)=p > \vec{p}_c$, where $l$ is a positive number and $\vec{p}_c$ is a critical point for the oriented percolation model. With this distribution, it is known that there is a flat segment on the shape boundary between angles $0< \theta_p^- < \theta_p^+< 90^\circ$.
--------------------------------------------------------------------------------
The divergence of fluctuations for the shape on first passage percolation (https://arxiv.org/abs/math/0501095)
citeturn126academia13 [wordlim: 200] Published: 21.9 years ago; Title: The divergence of fluctuations for the shape on first passage percolation
Authors: Yu Zhang ... In this model we assign independently to each edge the value zero with probability $p$ and the value one with probability $1-p$.
--------------------------------------------------------------------------------
Shape fluctuations are different in different directions (https://projecteuclid.org/journals/annals-of-probability/volume-36/issue-1/Shape-fluctuations-are-different-in-different-directions/10.1214/009117907000000213.pdf#page=1)
citeturn126search14 [wordlim: 200] Published: 18.9 years ago; Crawled: 2 weeks ago; arXiv:math/0512537v3 [math.PR] 11 Jan 2008 ... **By Yu Zhang**¹ ... In this model, we assign independently to each edge \(e\) a passage time \(t(e)\) with a common distribution \(F\). ... The first passage percolation model was introduced in 1965 by Hammersley and Welsh. In this model, we consider the \(\mathbb Z^2\) lattice as a graph with edges connecting each pair of vertices \(u=(u_1,u_2)\) and \(v=(v_1,v_2)\) with \(d(u,v)=1\), where \(d(u,v)\) is the Euclidean distance between \(u\) and \(v\). ... The expectation and variance with respect to \(P\) are denoted by \(E(\cdot)\) and \(\sigma^2(\cdot)\).
--------------------------------------------------------------------------------
Shape fluctuations are different in different directions (https://arxiv.org/abs/math/0512537)
citeturn126academia15 [wordlim: 200] Published: 21.0 years ago; Authors: Yu Zhang ... We consider the first passage percolation model on $\mathbf{Z}^2$. In this model, we assign independently to each edge $e$ a passage time $t(e)$ with a common distribution $F$.
--------------------------------------------------------------------------------
Probab. Theory Relat. Fields 136, 298–320 (2006) (https://link.springer.com/content/pdf/10.1007/s00440-005-0488-6.pdf#page=1)
citet
… [11858 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:17*

````text
exec
let a=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/math/0512537",pattern:"bounded"}],response_length:"short"});store("cone-zh",a);text(String(a).slice(0,3950))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

Shape fluctuations are different in different directions (https://arxiv.org/pdf/math/0512537)
citeturn127view0 [wordlim: 200] Crawled: 2 days ago; Content type: application/pdf; Number of pages: 33; Source: find({"ref_id":"https://arxiv.org/pdf/math/0512537","pattern":"bounded"}); Total lines: 2149
No matching text found for "bounded"
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:19</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:22*

````text
exec
let a=await tools.web__run({open:[{ref_id:"https://arxiv.org/pdf/math/0512537",lineno:186}],response_length:"short"});store("cone-zh1",a);text(String(a).slice(0,5658))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Shape fluctuations are different in different directions (https://arxiv.org/pdf/math/0512537)
citeturn128view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 33; Source: open({"ref_id":"https://arxiv.org/pdf/math/0512537","lineno":186}); Total lines: 2149
L103@P1: Et(e) < ∞, then
L104@P1: limn→∞
L105@P1: 1
L106@P1: n
L107@P1: T(0, nx) = inf
L108@P1: n
L109@P1: 1
L110@P1: n
L111@P1: ET(0, nx)
L112@P1: (1.4)
L113@P1: = limn→∞
L114@P1: 1
L115@P1: n
L116@P1-2: ET(0, nx) = µ(x) a.s. and in L1,SHAPE FLUCTUATIONS ARE DIFFERENT IN DIFFERENT DIRECTIONS 3
L117@P2: and
L118@P2: µ(x) = 0 iff F(0) ≥ pc.
L119@P2: For convenience, we assume that t(e) is not a constant and satisfies the
L120@P2: following:
L121@P2: Z
L122@P2: e
L123@P2: λx (1.5) dF(x) < ∞ for some λ > 0.
L124@P2: When F(0) < pc, the map x → µ(x) induces a norm on R2. The unit radius
L126@P2: shape. The boundary of B is
L127@P2: ∂B := {x ∈ R2:µ(x) = 1}.
L128@P2: B is a compact convex deterministic set and ∂B is a continuous convex
L129@P2: closed curve (Kesten [6]). Define for all t > 0,
L130@P2: B(t) := {v ∈ R2, T(0, v) ≤ t}.
L131@P2: The shape theorem (see Theorem 1.7 of Kesten [6]) is the well-known result
L132@P2: stating that for any ε > 0,
L133@P2: tB(1 − ε) ⊂ B(t) ⊂ tB(1 + ε) eventually w.p.1.
L134@P2: In addition to tB, we can consider the mean of B(t) to be
L135@P2: G(t) = {v ∈ R2:ET(0, v) ≤ t}.
L136@P2: By (1.4), we also have
L137@P2: tB(1 − ε) ⊂ G(t) ⊂ tB(1 + ε).
L138@P2: The natural and most challenging aspect in this field (see Kesten [6] and
L139@P2: Smythe and Wierman [13]) is to question the “speed” and “roughness” of the
L140@P2: interface B(t) from the deterministic boundaries tB and G(t). This problem
L141@P2: has also received a great amount of attention from statistical physicists
L142@P2: because of its equivalence with one version of the Eden growth model. They
L143@P2: believe that there is a scaling relation for the shape fluctuations in growth
L144@P2: models. For each unit vector x, we may denote by ht(x) the height of the
L145@P2: interface (see page 490 in Krug and Spohn [10]). The initial condition is
L146@P2: h0(x) = 0. Being interested in fluctuation, we consider the height fluctuation
L147@P2: function
L148@P2: h¯
L149@P2: t(x) = ht(x) − Eht(x).
L150@P2: Statistical physicists believe that h¯
L151@P2: t(x) should satisfy (see (3.1) in Krug
L152@P2: and Spohn [10]) the following scaling property
L153@P2: h¯
L154@P2: t(x) = b
L155@P2: ζh¯
L156@P2: b
L157@P2-3: zt(bx)4 Y. ZHANG
L158@P3: with the scaling exponents ζ and z for an arbitrary rescaling factor b. With
L159@P3: this scaling equation, we should have (see (7.9) in Krug and Spohn [10]), for
L160@P3: all vectors x,
L161@P3: h¯
L162@P3: t(x) ≈ t
L163@P3: ζ/z pointwisely or σ(ht(x)) ≈ tζ/z (1.6) .
L164@P3: In particular, it is believed that ζ = 1/2 and z = 2/3 when d = 2.
L165@P3: Mathematicians have also made significant efforts i
… [2706 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:24</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:26*

````text
exec
text(String(load("cone-zh1")).slice(5658,8302))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

presented the precise locations of the flat
L220@P4: segment in the shape when distribution F satisfies (1.10). More precisely,
L221@P4: two polar coordinates in the first quadrant are denoted by (q
L222@P4: 1/2 + α2
L223@P4: p
L224@P4: , θi)
L225@P4: for i = 1, 2 (see Figure 1), where
L226@P4: θi = arc tan
L227@P4: 1/2 ∓ αp/
L228@P4: √
L229@P4: 2
L230@P4: 1/2 ± αp/
L231@P4: √
L232@P4: 2
L233@P4: 
L234@P4: ,
L235@P4: and αp ≥ 0 is a constant defined in (2.4) below. Note that θ1 < θ2 if F(1) > ~pc
L236@P4: and θ1 = θ2 if F(1) = ~pc. Marchand (see Theorem 1.3 of Marchand [11])
L237@P4: showed that under (1.10),
L238@P4: B ∩ {(x, y) ∈ R2, |x| + |y| = 1}
L239@P4: = the segment from (q
L240@P4: 1/2 + α2
L241@P4: p
L242@P4: , θ1) to (q1/2 + α2
L243@P4: p
L244@P4: , θ2),
L245@P4: where the segment will shrink as a point (1/
L246@P4: √
L247@P4: 2, π/4) when F(1) = ~pc. This
L248@P4: segment is called the flat edge of shape B. The cone between θ1 and θ2
L249@P4: is called the oriented percolation cone. To understand why this is called
L250@P4: the oriented percolation cone, we introduce the following oriented paths.
L251@P4: Let us define the northeast- and the southeast-oriented paths. A path (not
L252@P4: necessary to be a 1-path) is said to be a northeast path if each vertex u of
L253@P4: the path has only one exiting edge, either from u to u+ (1, 0) or to u+ (0, 1).
L254@P4: Similarly, a path is said to be a southeast path if each vertex u of the path
L255@P4: has only one existing edge, either from u to u + (1, 0) or to u + (0,−1).
L256@P4: For any vector (r, θ) with θ1 ≤ θ ≤ θ2, under (1.10), with a positive probability, there is a northeast path γ from (0, 0) to (nr, θ) with only 1-edges
L257@P4: (see (3.2) in Yukich and Zhang [14]). Thus, we call the cone between θ1 and
L258@P4: θ2 the oriented percolation cone.
L259@P4: With this observation, for θ1 < θ < θ2 (see special case 1 in Newman and
L260@P4: Piza [12]), there exists a constant C = C(F, θ) such that
L261@P4: σ
L262@P4: 2
L263@P4: (1.11) (T((0, 0),(n, θ))) ≤ C for all n,
L264@P4: where both (0, 0) and (n, θ) are polar coordinates. On the other hand,
L265@P4: it has been proven (see Newman and Piza (1995)) that if F(0) < pc and
L266@P4: inf supp(F) = 0, or inf supp(F) = 1 and F(1) < ~pc, then
L267@P4: σ
L268@P4: 2
L269@P4-5: (1.12) (T((0, 0),(n, θ))) ≥ C log n for all θ.6 Y. ZHANG
L270@P5: Fig. 1. The graph shows that shape B contains a flat segment when F satisfies (1.10).
L271@P5: Even though (1.12) is far from the correct order n
L272@P5: 2/3
L273@P5: , it at least tells us that
L274@P5: σ
L275@P5: 2
L276@P5: (a0,n) diverges as n → ∞. 
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:26</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:45*

````text
exec
await eval(load("exn"))(String.raw`
\subsection{A different order for a flat edge}

Without the second restriction of~\eqref{use} there are nonconstant laws with positive minimum and bounded variance along a ray. Take weights~$1,2$ with probabilities~$\pi,1-\pi$ for~$\vec p_c<\pi<1$. The positive diagonal lies in the interior of the oriented percolation cone, where the shape has a flat edge. The known interior variance estimate, recalled in~\cite[(1.11)]{zhang}, gives
\[
 \sup_{j\ge1}\operatorname{Var} T(0,(j,j))<\infty .
\]
Rounding the distance on the diagonal by a bounded amount does not affect the bound, by bounded weights and the triangle inequality. The variance is also bounded below by~$\pi^4(1-\pi)^4$. Indeed condition on all edges except the four incident to the origin. Setting all four to two instead of all four to one increases the cost of every simple path from the origin to a different site by exactly one. The conditional variance formula using two independent copies gives the assertion. Thus in this example the order is exactly constant. The argument of the present paper makes no assertion at equality in the threshold in~\eqref{use}.

\begin{thebibliography}{99}
\raggedright
\bibitem{use} \emph{Shape regularity for useful laws in planar first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draft.
\bibitem{prof} \emph{Tilted profiles and curvature in planar first-passage percolation}, companion research draft.
\bibitem{resp} \emph{Changing a gap between starts in planar first-passage percolation}, companion research draft.
\bibitem{layers} \emph{Passage costs across layers in planar first-passage percolation}, companion research draft.
\bibitem{enc} \emph{Competing paths at many scales in planar first-passage percolation}, companion research draft.
\bibitem{marks} \emph{A comparison at the first common cut in planar first-passage percolation}, companion research draft.
\bibitem{gates} \emph{Matching arrival values around two encounters in planar first-passage percolation}, companion research draft.
\bibitem{zhang} Y.~Zhang, \emph{Shape fluctuations are different in different directions}, Ann.\ Probab.\ \textbf{36} (2008), 331--362, \href{https://arxiv.org/abs/math/0512537}{arXiv:math/0512537}.
\end{thebibliography}
\end{document}`)
await eval(load("epedit"))("exchange.tex",s=>s.replace("cite[(2.2)]{marks}","cite[(2.3)]{marks}").replace(String.raw`U_I>Z 2^{B\lambda/2}`,String.raw`U_I>Z 2^{B\lambda/2}`).replace("We use only countably many arrangements at fixed dimensions.","We use only finitely many swaps and assignments for each fixed problem."))
await eval(load("compileEP"))("exchange")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:



Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
603:Overfull \hbox (9.95616pt too wide) in paragraph at lines 161--162

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:47</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:20:52*

````text
exec
let a=await tools.web__run({open:[{ref_id:"https://arxiv.org/pdf/math/0512537",lineno:2}],response_length:"short"});text(String(a).slice(0,840))
await eval(load("ep"))("nl -ba exchange.tex| sed -n '145,171p'; grep -A4 Overfull checks/build/exchange.log; tail -22 checks/build/exchange.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

Shape fluctuations are different in different directions (https://arxiv.org/pdf/math/0512537)
citeturn129view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 33; Source: open({"ref_id":"https://arxiv.org/pdf/math/0512537","lineno":2}); Total lines: 2149
L0@P0: arXiv:math/0512537v3 [math.PR] 11 Jan 2008
L1@P0: The Annals of Probability
L2@P0: 2008, Vol. 36, No. 1, 331–362
L3@P0: DOI: 10.1214/009117907000000213
L4@P0: 
L5@P0: c Institute of Mathematical Statistics, 2008
L6@P0: SHAPE FLUCTUATIONS ARE DIFFERENT IN
L7@P0: DIFFERENT DIRECTIONS
L8@P0: By Yu Zhang1
L9@P0: University of Colorado
L10@P0: We consider the first passage percolation model on Z
L11@P0: 2
L12@P0: . In this
L13@P0: model, we assign independently to each edge e a passage time t(e)
L14@P0: with a common distribution F. Let T (u, 
   145	\end{equation}
   146	for real functions~$\phi$ with $|\phi|\le1$ and $\Lip(\phi)\le1$. This integral is absolutely convergent, as checked below.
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
   161	\item The exchange preserves the product law, interchanges the quantities exactly and changes~$\Delta/Q$ very little.
   162	\item The weight on pairs where an exchange fails is bounded by a negative power of~$n$.
   163	\end{enumerate}
   164	For the first requirement we test nested regions from the outside inward. We define a success test using only exterior information and an invariant condition on the smaller region. For the second, we use the changes of~\cite{gates} to pass from a failure to a success with exactly the same weight. These changes have bounded density cost. We count the opportunities before the first success with a geometric weight. The changes used to count failures are separate from the law-preserving exchange.
   165	
   166	\section{Comparison to be proved}\label{marks}
   167	
   168	We specify the inputs from earlier papers. Choose the fixed small~$
… [1432 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:20:54</summary>

````text
<current_time_reminder>It is 2026-12-13 07:20:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:21:07</summary>

**Fixing source metadata**

</details>

*Tool call — 2026-12-13 07:21:12*

````text
exec
await eval(load("epedit"))("exchange.tex",s=>s.replace("In particular,~$|t_q|\\le1$ for large~$n$. The one-sided choice will suffice even on the diagonals.",String.raw`Strict convexity and the inward choice for~$x$ give a unique~$t_q\in[-1,1]$ with~$g'(t_q)=q$ for all large~$n$, also for the diagonals.`).replace("This integral is absolutely convergent, as checked below.",String.raw`Absolute convergence is checked in~\cite[Section~2]{resp}.`).replace("The exchange preserves the product law, interchanges the quantities exactly and changes~$\\Delta/Q$ very little.",String.raw`The exchange must preserve the law, swap both quantities and change~$\Delta/Q$ by at most a negative power of~$n$.`).replace("We can assume~$\\min f_A=\\min f_B=0$","We can assume~$\\min f_A=\\min f_B=0$").replace("The first can have any of the data above.","The first can have any of the data above. In sums over~$o,\\bar o$ use the site sets of the respective samples."))
await eval(load("compileEP"))("exchange")
await eval(load("epvis"))("exchange",[1,7,9,11])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.0 seconds
Output:

Pages:           12
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)





````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:21:15</summary>

````text
<current_time_reminder>It is 2026-12-13 07:21:15 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:21:21 UTC

I now have a proposed end-to-end proof of \(C^{2,\gamma}\) positive curvature and two-sided \(n^{1/3}\) standard-deviation bounds for useful i.i.d. laws with an exponential moment. It’s a research draft with a long chain of dependencies, and I’ll audit that chain myself. The distinction between laws is real. For weights 1 and 2 with enough mass at 1, [Zhang’s equation (1.11)](https://arxiv.org/pdf/math/0512537#page=5) gives bounded variance along the diagonal.

<details><summary>Reasoning summary — 2026-12-13 07:21:39</summary>

**Checking relation \(G_r^0\)**

</details>

*Tool call — 2026-12-13 07:21:39*

````text
exec
await eval(load("ep"))("cat checks/registry.py | head -143; curl -fsS https://mempool.space/api/blocks/tip/height")
await eval(load("ff"))("head -42 research/GUIDE.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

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
 ('directions',"Uniform one-third fluctuations on a fixed positive-dimensional set in each arc and cubic averages over supporting normals."),
 ('crowding',"Cost of disjoint paths, a midpoint bound and two-sided coalescence estimates in strips."),
 ('ties',"Small intervals for point costs and uniform overlap of near optimizers. The competition application gives a margin for the two different arrival prices."),
 ('response',"A sufficient two-group estimate for positive Hölder continuous curvature and the one-third scale."),
 ('portal',"Conditional moment bounds for locations where two nearly optimal paths approach with disjoint prefixes."),
 ('layers',"Uniform motion and endpoint estimates at most scales around every cut site."),
 ('encounters',"A count of close approaches and a near-minimizer estimate at most scales around them."),
 ('marks',"Localize the two-group response and reduce it to comparison with the first common cut."),
 ('channels',"Prescribing crossing costs along separated curves by local changes of weights"),
 ('gates',"Exact matching of arrival and continuation values near two encounters."),
 ('peano','Two-sided bounds at a point of positive quadratic expansion.'),
 ('support','Upper bound under a quadratic lower bound on symmetric second differences.'),
 ('aperture','Endpoint penalties and an upper bound under two different one-sided power estimates.'),
 ('lattice','Two-source competition under the earlier curvature hypotheses.'),
 (
… [11006 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:21:40</summary>

````text
<current_time_reminder>It is 2026-12-13 07:21:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:21:43*

````text
exec
await eval(load("ep"))("sed -n '144,200p' checks/registry.py")
await eval(load("ff"))("sed -n '40,54p' research/GUIDE.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

def blocklink(h):return '['+str(h)+'](https://mempool.space/block/'+heights[h]['block_hash']+')'
def table(items):
    out('| Draft | Source | SHA-256 of PDF | Receipt | Bitcoin block heights |')
    out('|---|---|---|---|---|')
    for e in items:
        label=e['batch']
        bl=' · '.join(blocklink(h) for h in sorted(e['block_heights'])) or 'Pending'
        if e['historical_digest']:bl+='<br>Digest via [B01](#bitcoin-timestamps)'
        out(f"| [{e['paper']} v{e['version']}]({e['pdf']}) | [TeX]({e['tex']}) | `{e['pdf_sha256']}` | [{label} .ots]({e['pdf']}.ots) | {bl} |")
    out()
ndirect=sum(bool(e['block_heights']) for e in editions)
nold=sum(e['historical_digest'] and not e['block_heights'] for e in editions)
last=max(b['last_check_utc'] for b in batches.values())
out('# Planar first-passage percolation research\n')
out(f"**{len(groups)} drafts and {len(editions)-len(groups)} earlier versions.** Last receipt check {last[:10]} at {last[11:19]} UTC. Individual Bitcoin proofs have been checked for {ndirect} of {len(editions)} PDFs.")
if nold:out(f"The first Bitcoin manifest also covers the original digest records for {nold} earlier versions whose individual confirmations are pending.")
out()
out('These are proposed proofs and working notes. Paper hashes establish version identity. A timestamp gives evidence of prior existence. Mathematical review and Lean verification are separate questions.\n')
out(f"- For the planar scalar upper bound begin with {ref('growth')}. The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2]({next(e['tex'] for e in groups['growth'] if e['version']==2)}).")
out(f"- For the square lattice begin with {ref('intrinsic')}. The proposed scale is determined by the symmetric second difference of the shape. A two-sided quadratic estimate would give the one-third power in every direction. Establishing that estimate for all useful laws remains open. See the [separate lattice pins](../paper/lattice/SHA256SUMS) for the subset used in the formalization.")
out('- See the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digests, receipt batches and Bitcoin headers.')
out('- See [Bitcoin timestamps](#bitcoin-timestamps) and [verification](#verification) below. Each row links to one archived PDF, its matching TeX file, and its individual receipt. Batch IDs give the UTC submission times in the timestamp table.\n')
for title,rows in sections:
    out('## '+title+'\n')
    for name,purpose in rows:
        out(f"- [{name}]({groups[name][0]['pdf']}) — {purpose}")
    out()
    table([groups[name][0] for name,_ in rows])
out('## Earlier versions\n')
out('The first submission included earlier TeX sources and their original SHA-256 lists in [the prior directory]('+batches['B01']['folder']+'/prior/). Nine orig
… [5403 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:21:43</summary>

````text
<current_time_reminder>It is 2026-12-13 07:21:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:22:00*

````text
exec
await eval(load("epfile"))("checks/exchange-check.md",String.raw`2026-12-13 07:21 own review, Exchange v1.
- Theorem B exactly matches Response (R) with ζ=h0/100, a<ζ/100, uniform tilt and gap. Theorem A conditional on all earlier proposed results; no independent checks requested.
- Subsets of concentric masks restrict to ≤C(1+r/s) possibilities per time interval; weighted Z tail and frequency independent of D, modified layer s=L threshold beats all polynomial union bounds. E=A∩B with A all time intervals within ±h, every arrangement, B exterior. D fixed after Z, diameter parameter after intersection tolerance, input tests η before choice of B.
- G_ext uses conditional probability of failure given outside of both holes, requires zero only with A. Current swap toggles assignments, earlier tests preserved by smaller swaps. G ⇒ J a.s. under original or after bounded-density changes. Paired assignments use translated sites, exact integer multiple of d, auxiliary/secondary fields align.
- L uses exterior conditional probability over uniform finite list. On typical original marked pair, motion via Marks global localization and repair at every E, even without intersection test at current. L + typical ⇒ T preserves marks with positive probability. Guard P only affected earlier A slices, both signs preserved. No dependence of earlier opportunities on current center data except A. 
- Uniform threshold p*>0 fixed before B. Event count geometric using density after edit per site pair. Indicator of typicality only left. w tiny so (w-1)2C_T/p*<1/2 and w^J≤n^(c1/2), choose moment exponents after B,w. Random separated list avoids spacing circularity. 
- Verified Zhang 2008 (1.11) interior variance O(1), law 1/2 weights at p>oriented, star lower bound by conditional variance valid even for nearest endpoints. 
- 12 pages, clean builds. Viewed pages 1,7,9,11. Further audit needed of inputs chain, especially Encounters, Ties, Portal/Channels, response interpolation and intrinsic.
`,">")
await eval(load("epfreeze"))("exchange",1)
await eval(load("otsarchive"))("exchange-v1","exchange.tex exchange.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.7 seconds
Output:


exchange-v1.tex e7eb5441d5fc18f6fa57a292ff9562825037f1420bb70ebc84b2b71fe74e7315
inventory 40494 501
missing [] multiple []
cites Counter({'gates': 17, 'marks': 15, 'resp': 4, 'layers': 4, 'enc': 2, 'marks,gates': 1, 'use': 1, 'int': 1, 'prof,resp': 1, 'zhang': 1})
markers ['draft', 'Proposed', 'gap', 'draft', 'draft', 'draft', 'gap', 'draft', 'draft', 'draft', 'draft', 'draft']
63-73 \section{Results and proof strategy}\label{intro} 

{"chunk_id":"4a9dd8","wall_time_seconds":1.000675845,"session_id":85700,"original_token_count":38,"output":"timestamps/20261213T072200Z-exchange-v1\nexchange.pdf: OK\nexchange.tex: OK\n6ffd6ac9db9b24621bb86b592bab1ec43979f34a141ab4f65bd995e9dd206232  SHA256SUMS\n"}
{"chunk_id":"a3cf61","wall_time_seconds":1.108699417,"exit_code":0,"original_token_count":198,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 334ffc848d01ecb8\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n -> append 6180db79c29699956c0935693a884b9c\n    sha256\n    prepend 9269045f0a929e8ae3a4b2939f658c9f2795938c247350c320d7a6d1a16c9f17\n    sha256\n    prepend 453fb8805cf101227f720c3d61366c418c642b177e300c75ae88b853405c712f\n    sha256\n    append 77cefdf000062bf793f476a4dd74b7101591c07eeb750dceb16d8fb80d00b171\n    sha256\n    prepend 6b1e479a\n    append 7cb14207ccd84c3b\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T07:22:03+00:00",
 "manifest_sha256": "6ffd6ac9db9b24621bb86b592bab1ec43979f34a141ab4f65bd995e9dd206232",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://btc.calendar.catallaxy.com": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:22:03</summary>

````text
<current_time_reminder>It is 2026-12-13 07:22:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:22:21*

````text
exec
store("otsexchange","timestamps/20261213T072200Z-exchange-v1")
await eval(load("epedit"))("checks/registry.py",s=>s.replace("For the square lattice begin with {ref('intrinsic')}. The proposed scale is determined by the symmetric second difference of the shape. A two-sided quadratic estimate would give the one-third power in every direction. Establishing that estimate for all useful laws remains open.","For the square lattice see {ref('exchange')} for a proposed proof of positive curvature and one-third fluctuations in every direction under the useful-law and exponential moment hypotheses. The key new claim is Theorem B. It still needs scrutiny along with the dependencies in the [guide](GUIDE.md). See {ref('intrinsic')} for the earlier estimate in terms of second differences.").replace("by local changes of weights\"","by local changes of weights.\""))
await eval(load("ff"))(`python3 - <<'PY'
from pathlib import Path
p=Path('research/GUIDE.md')
s=p.read_text().replace('## Planar isotropic scalar metric',r'''## The current lattice claim

[Exchange v1](archive/20261213T072200Z/exchange.pdf) is a proposed proof for checking. It assumes the useful-law condition below and a finite exponential moment. It claims that $g(t)=\\mu(1,t)$ has a positive Hölder continuous second derivative and that the standard deviation of $T(0,z)$ has order $|z|^{1/3}$ uniformly. The key claim is Theorem B on the response to moving a group of starts. [Response](archive/20261213T055914Z/response.tex) supplies the implication from that estimate to the curvature and fluctuation bounds. The proof also depends on the earlier regularity, competition and intersection drafts. The full chain needs review.

The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange §7.1 give order-one standard deviation there. The proposed argument leaves out equality at the oriented threshold.

## Planar isotropic scalar metric''').replace('The approximation is an open step.','The later drafts pursue a related estimate for an expected minimum.').replace('This draft leaves (R) open.', 'Exchange v1 addresses (R).').replace('Estimate (7.2) is still needed in this draft to deduce (R) of Response.', 'Estimate (7.2) is the target of Exchange v1.')
p.write_text(s)
PY`)
await eval(load("addreg"))("exchange","Proposed proof of positive curvature and all-direction one-third fluctuations for useful laws with a finite exponential moment.",String.raw`## Selecting the radius and exchanging the two samples

[Exchange v1](archive/20261213T072200Z/exchange.tex) proposes a proof of (7.2) of Marks. The law-preserving swap is selected by the first success test in Section 4. The randomized changes in Gates are used only to estimate the weight of an unsuccessful search. Proposition 5.3 checks that these changes preserve both the local quantities and all earlier decisions. Lemma 6.1 counts opportunities before the first success. Section 7 then uses the sign change under the swap. These steps and the dependencies need detailed proof checks.`)
await eval(load("ffpush"))("Propose a two-sample exchange estimate and the lattice fluctuation bound")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 5.8 seconds
Output:





50 versions, 19 batches, 43 direct confirmations
50 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
50 PDF and TeX pairs checked. 43 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? archive/20261213T072200Z/

 research/archive/20261213T072200Z/exchange.pdf     | Bin 0 -> 317733 bytes
 research/archive/20261213T072200Z/exchange.pdf.ots | Bin 0 -> 1015 bytes
 research/archive/20261213T072200Z/exchange.tex     | 501 +++++++++++++++++++++
 research/archive/20261213T072200Z/exchange.tex.ots | Bin 0 -> 980 bytes
 research/archive/20261213T072200Z/report.json      |  34 ++
 research/index.json                                |  20 +
 11 files changed, 584 insertions(+), 7 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   67da79e..b9fa79e  HEAD -> main
b9fa79e80192219e9461c0a78385fe59813afd2e
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:22:27</summary>

````text
<current_time_reminder>It is 2026-12-13 07:22:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:22:33 UTC

[Exchange v1 is on `main`](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T072200Z/exchange.pdf), with its hash and pending receipt in the [research catalogue](https://github.com/scottnarmstrong/FPP-fluctuations/tree/main/research). I’m using the proof-dependency graph and cross-section consistency skills to trace the proposed theorem back through the earlier drafts. I’ll keep that review to my own checks, as requested.

*Tool call — 2026-12-13 07:22:36*

````text
exec
text((await tools.exec_command({cmd:"cat /home/scott/.codex/skills/{build-proof-dependency-graph,cross-section-consistency}/SKILL.md",max_output_tokens:5000})).output)
await eval(load("epfile"))("checks/stamps.md","07:22:00 UTC exchange-v1 load('otsexchange') pending all four, 50 pairs, 43 direct confirmed, push b9fa79e80192219e9461c0a78385fe59813afd2e. Latest site https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T072200Z/exchange.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 7382)
Total output lines: 479

---
name: build-proof-dependency-graph
description: Build an independently reviewed, source-level dependency database anchored to exact author-frozen Lean declarations. Use after source-first approval of one-declaration anchor files, when an orchestrator must trace roots through LaTeX, Markdown, or other line-addressable proof sources, expose substantive proof steps and external inputs, and produce a structurally checked graph for later Lean orchestration. Do not use this skill to inspect implementation Lean code or decide whether any theorem is proved.
---

# Build a Proof Dependency Graph

Construct the mathematical topology from the supplied proof text, after the
author has approved a small set of exact one-declaration Lean anchor files.
Produce a database that a later Lean orchestrator can use immediately, while
making no claim that an anchor's proof has been completed.

## Keep the boundary sharp

- Read the source corpus and its cited mathematical inputs. Among Lean files,
  read only the designated frozen declaration files and frozen-anchor manifest
  needed to identify the author-approved anchors. Never read implementation
  modules, proof-status ledgers, or arbitrary Lean declarations.
- Do not interpret proof bodies, `sorry`, axioms, imports, or Lean status.
  A manifest may allowlist draft `sorry` bodies, but that is later
  orchestration policy, not evidence this skill can use.
- Initialize Lean planning fields only:
  `LEAN_STATUS: NOT_STARTED`, `LEAN_REF: -`, and `LEAN_NOTE: -` for ordinary
  nodes; use `ASSUMED` for explicit standing-assumption nodes and `EXTERNAL`
  for cited external results.
- Treat the bundled linter as a database and topology checker. It never
  interprets Lean proof status and cannot decide whether the extracted
  mathematics is correct or complete.
- Treat `FROZEN_ANCHORS` as immutable Lean ABI nodes. Each anchor has one
  manifest ID, declaration file, declaration export, source-record ID/version, and
  author-controlled elaborated ABI hash. With `--source-root`, the linter
  hashes the manifest file named in the graph header, parses its identity
  schema, and requires an exact unique match for every frozen graph node. It
  never reads Lean proof bodies or interprets manifest state, `sorry`, or proof
  metadata. A source-statement correction creates a new versioned anchor and
  invalidates old audits; neither graph edges nor amendments can change an
  anchor ABI.
- Record source-only statement fields for every node. For an anchor, they are a
  review aid alongside its frozen Lean statement, not permission to edit it.
- The schema names `CONTRACT_ID` and `CONTRACT_VERSION` identify a
  source-statement record only. That record is not a theorem statement,
  candidate declaration, approval surface, or substitute for the actual frozen
  Lean export.
- Stop after delivering the reviewed
… [17148 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:22:36</summary>

````text
<current_time_reminder>It is 2026-12-13 07:22:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:22:40*

````text
exec
text((await tools.exec_command({cmd:"sed -n '145,343p' /home/scott/.codex/skills/build-proof-dependency-graph/SKILL.md; head -23 /home/scott/.codex/skills/cross-section-consistency/SKILL.md; python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py --help"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

- theorem-like environments and named claims;
- definitions used by proofs;
- labeled or reused displayed formulas;
- Markdown theorem/proof headings;
- explicit citations and cross-references;
- proof paragraphs likely to contain unnamed substantive steps.

Give every inventory item exactly one disposition: one or more graph nodes, or
`EXCLUDED` with a concrete reason. An inventory is a checklist, not proof that
coverage is complete; fresh reviewers must compare it with the raw corpus.

## Phase 3: extract in parallel

Partition ownership into non-overlapping, line-addressable slices aligned to
complete statement/proof units whenever possible. Read-only context may
overlap across slice boundaries, but node ownership may not. Assign one
worker per slice and keep one distinct orchestrator as the single writer and
adjudicator. Choose models and reasoning effort appropriate to the mathematics
and the repository's resource policy; give every worker a bounded brief.

Require workers to return packets only. Each proposed node must include:

- exact statement and proof locators;
- a stable source-family `CONTRACT_ID` and its `CONTRACT_VERSION`, which
  together form the versioned source identity;
- normalized `SOURCE_HYPOTHESES`, `SOURCE_QUANTIFIERS`, `SOURCE_CONCLUSION`,
  and `CONSTANT_SCOPE` fields read from the statement rather than its proof;
- a stable ID and kind;
- direct prerequisites with source evidence for every edge;
- explicit standing-assumption and external-input nodes;
- substantive child steps;
- alternative proof routes;
- ambiguities and cross-slice references.

Do not ask extraction workers to set Lean status or edit the database. Give
them the approved anchor IDs and source statement locators, but do not give
them implementation modules or proof-status material. Reuse a worker for
follow-ups within its slice, but use fresh agents for independent review.

## Phase 4: model the proof faithfully

Use only direct dependency edges. Do not add a prerequisite merely because it
appears earlier in the paper. An edge can still be direct even when another
path makes it transitively redundant: retain it when the target's own proof
explicitly invokes or logically consumes that prerequisite.

Create a step node when omitting the step would hide a plausible Lean lemma or
an independently failing obligation. Typical examples are a nontrivial
estimate, construction, case split, parameter or witness choice, theorem
application, quantifier closure, carrier change, or reused intermediate claim.
Do not create nodes for routine algebra or purely syntactic rewrites unless
they change hypotheses, constants, carriers, or quantifier strength.

If the source asserts or needs a substantive bridge without actually proving
it, keep that bridge as a `step` or `application` node and mark `NOTE` with a
clear `SOURCE_GAP:` explanation. Its `STATEMENT_SOURCE` may point to the target
statement and its `PROOF_SOURCE` to 
… [10918 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:22:40</summary>

````text
<current_time_reminder>It is 2026-12-13 07:22:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:22:48*

````text
exec
await eval(load("ep"))("ls -1 *.tex; ls checks/build/*.aux | head -55; sed -n '342,420p' /home/scott/.codex/skills/build-proof-dependency-graph/SKILL.md ; ls ../*.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

aperture.tex
channels.tex
contact.tex
corridors.tex
crowding.tex
directions.tex
encounters.tex
euclidean.tex
exchange.tex
gates.tex
growth.tex
intrinsic.tex
kicks.tex
lattice.tex
layers.tex
linear.tex
links.tex
lower.tex
marks.tex
microscopic.tex
outward.tex
overlap.tex
peano.tex
portal.tex
power.tex
powers.tex
predictions.tex
profiles.tex
regularity.tex
response.tex
rotations.tex
scales.tex
separating.tex
shears.tex
support.tex
ties.tex
useful.tex
checks/build/aperture.aux
checks/build/channels.aux
checks/build/contact.aux
checks/build/corridors.aux
checks/build/crowding.aux
checks/build/directions.aux
checks/build/encounters.aux
checks/build/euclidean.aux
checks/build/exchange.aux
checks/build/gates.aux
checks/build/growth.aux
checks/build/intrinsic.aux
checks/build/kicks.aux
checks/build/lattice.aux
checks/build/layers.aux
checks/build/linear.aux
checks/build/links.aux
checks/build/lower.aux
checks/build/marks.aux
checks/build/microscopic.aux
checks/build/outward.aux
checks/build/overlap.aux
checks/build/peano.aux
checks/build/portal.aux
checks/build/power.aux
checks/build/powers.aux
checks/build/predictions.aux
checks/build/profiles.aux
checks/build/regularity.aux
checks/build/response.aux
checks/build/rotations.aux
checks/build/scales.aux
checks/build/separating.aux
checks/build/shears.aux
checks/build/support.aux
checks/build/ties.aux
checks/build/useful.aux
Corrections to source-statement fields on ordinary graph nodes are structural changes:
use reviewed `SET_CONTRACT_ID`, `SET_CONTRACT_VERSION`,
`SET_SOURCE_HYPOTHESES`, `SET_SOURCE_QUANTIFIERS`, `SET_SOURCE_CONCLUSION`, or
`SET_CONSTANT_SCOPE` amendments. A frozen anchor is different: never amend its
statement/proof source locators or source identity. Create a new versioned declaration file and manifest entry, update
the author-approved anchor list, and invalidate every audit tied to the old
ABI. `DEPS` may be amended as proof topology evolves, but it never alters an
anchor ABI.
../collision.tex
../fluctuations.tex
../separation.tex
../variation.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:22:48</summary>

````text
<current_time_reminder>It is 2026-12-13 07:22:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:22:55*

````text
exec
await eval(load("ep"))(`mkdir -p checks/review; for p in exchange gates channels marks encounters layers portal response ties crowding profiles regularity intrinsic power scales useful corridors lattice peano support aperture outward; do 
python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py "$p.tex" --out "checks/review/$p" --aux "checks/build/$p.aux" --unit section > checks/review/$p-log.txt 2>&1 || tail -5 checks/review/$p-log.txt
done; cat checks/review/{exchange,intrinsic,marks}-log.txt; du -sh checks/review; head -10 checks/review/marks/cycles.tsv; ls checks/review/marks`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

cross_refs: CYCLES TRUNCATED: paths were cut at length 12; the cycle list is incomplete (raise --max-cycles or --max-cycle-len)
cross_refs: 212 cross-unit citations (160 in proofs) over 52 unit pairs; 7 range citation(s); 101 candidate cycle(s) in 1 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 138 labels; aux read; tables in checks/review/peano
cross_refs: 50 cross-unit citations (29 in proofs) over 13 unit pairs; 2 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 50 labels; aux read; tables in checks/review/exchange
cross_refs: 86 cross-unit citations (51 in proofs) over 15 unit pairs; 0 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 59 labels; aux read; tables in checks/review/intrinsic
cross_refs: 61 cross-unit citations (34 in proofs) over 14 unit pairs; 3 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 45 labels; aux read; tables in checks/review/marks
2.4M	checks/review
cycle	length	cycle_path	units	crosses_units	edge_contexts
by-pair
citations.tsv
cycles.tsv
edges.tsv
labels.tsv
pairs.tsv
ranges.tsv
unresolved.tsv

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:22:56</summary>

````text
<current_time_reminder>It is 2026-12-13 07:22:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:23:02*

````text
exec
await eval(load("ep"))(`for x in checks/review/*-log.txt;do printf '%-14s ' "$(basename "$x" -log.txt)"; tail -1 "$x" | cut -d';' -f3 ; done; head -6 checks/review/peano/cycles.tsv| cut -c1-380; for p in exchange gates channels marks encounters layers portal response ties crowding profiles regularity intrinsic power scales useful corridors lattice peano support aperture outward; do printf "%-12s" $p;grep -oE 'bibitem\\{[^}]+' "$p.tex" | cut -c9- | tr '\\n' ' ';echo;done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

aperture        1 candidate cycle(s) in 1 component(s)
channels        0 candidate cycle(s) in 0 component(s)
corridors       0 candidate cycle(s) in 0 component(s)
crowding        0 candidate cycle(s) in 0 component(s)
encounters      0 candidate cycle(s) in 0 component(s)
exchange        0 candidate cycle(s) in 0 component(s)
gates           1 candidate cycle(s) in 1 component(s)
intrinsic       0 candidate cycle(s) in 0 component(s)
lattice         2 candidate cycle(s) in 1 component(s)
layers          0 candidate cycle(s) in 0 component(s)
marks           0 candidate cycle(s) in 0 component(s)
outward         0 candidate cycle(s) in 0 component(s)
peano           101 candidate cycle(s) in 1 component(s)
portal          0 candidate cycle(s) in 0 component(s)
power           0 candidate cycle(s) in 0 component(s)
profiles        0 candidate cycle(s) in 0 component(s)
regularity      0 candidate cycle(s) in 0 component(s)
response        0 candidate cycle(s) in 0 component(s)
scales          0 candidate cycle(s) in 0 component(s)
support         0 candidate cycle(s) in 0 component(s)
ties            0 candidate cycle(s) in 0 component(s)
useful          0 candidate cycle(s) in 0 component(s)
cycle	length	cycle_path	units	crosses_units	edge_contexts
Y1	5	main -> array -> freeapprox -> directions -> increments -> main	S1:Results, limiting, S2:Preliminaries	yes	proof, proof, proof, statement, statement
Y2	6	main -> array -> compact -> freeapprox -> directions -> increments -> main	S1:Results, limiting, limit, S2:Preliminaries	yes	proof, proof, proof, proof, statement, statement
Y3	6	main -> det -> array -> freeapprox -> directions -> increments -> main	S1:Results, S14:Rigidity if one cost is deterministic, limiting, S2:Preliminaries	yes	proof, proof, proof, proof, statement, statement
Y4	7	main -> det -> array -> compact -> freeapprox -> directions -> increments -> main	S1:Results, S14:Rigidity if one cost is deterministic, limiting, limit, S2:Preliminaries	yes	proof, proof, proof, proof, proof, statement, statement
Y5	7	main -> det -> idle -> array -> freeapprox -> directions -> increments -> main	S1:Results, S14:Rigidity if one cost is deterministic, limiting, S2:Preliminaries	yes	proof, proof, proof, proof, proof, statement, statement
exchange    use int prof resp layers enc marks gates zhang 
gates       use layers enc marks chan 
channels    use portal layers marks 
marks       use reg prof ties resp layers enc 
encounters  reg use ties portal layers 
layers      int reg use prof ties resp portal 
portal      BK cor int reg use prof ties 
response    int reg use prof 
ties        BK Elb int reg use prof crowd 
crowding    Ale BGHH BK DEP cor int reg use prof dir 
profiles    ABG cor sc pow int reg use 
regularity  AB1 AB2 ABG cor sc pow int 
intrinsic   AB ABG cor sc pow peano 
power       AB ABG cor sc out 
scales      AB ABG cor sup 
useful      ABG J sc pow int reg 
corridors   AB ADH BK vBK M
… [183 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:23:03</summary>

````text
<current_time_reminder>It is 2026-12-13 07:23:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:23:09*

````text
exec
await eval(load("ep"))(`cat checks/review/{gates,lattice,aperture}/cycles.tsv; grep -nE '\\\\cite(\\[[^]]*\\])?\\{(pen|lat|peano|AB|ADI|ADH|Mar|out|up)\\}' {corridors,support,scales,power,intrinsic}.tex | cut -c1-245; grep -n 'newtheorem\\|Proof of\\|\\\\label{increments}\\|\\\\label{directions}' peano.tex | head -32`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

cycle	length	cycle_path	units	crosses_units	edge_contexts
Y1	2	main -> hit -> main	inputs, bounds	yes	proof, proof
cycle	length	cycle_path	units	crosses_units	edge_contexts
Y1	2	increments -> poly -> increments	S1:Results, S6:Proof of the spatial estimate	yes	proof, statement
Y2	5	increments -> poly -> last -> drop -> directions -> increments	S1:Results, S6:Proof of the spatial estimate, small, S2:Preliminaries	yes	proof, proof, proof/statement, proof, statement
cycle	length	cycle_path	units	crosses_units	edge_contexts
Y1	3	main -> balance -> move -> main	S1:Result and plan of the proof, S7:Balance of the endpoint derivatives, shiftsec	yes	proof, proof, statement
corridors.tex:129:In~\cite{lat}, curvature confines a minimizing path in a thin tube ahead of a contact. Decreasing a few weights there for one type locates the last possible contact. For the present theorem, the chosen path can head in any dire
corridors.tex:141:The first bound is the classical nonrandom error estimate used in~\cite{AB}. For the second one may apply entropy tensorization to the minimum restricted to self-avoiding paths of at most~$C r$ edges as in~\cite[Section~3]{pen}
corridors.tex:149:Indeed the old law is strictly more variable in the increasing concave order, as in~\cite[Section~2]{lat}. Both laws obey~\eqref{ordinary}. Testing an old geodesic in the increased weights shows that it has at least~$T^+-T$ edg
corridors.tex:155:We use positive association for decreasing events, and the van den Berg--Kesten inequality for cheap paths certified by disjoint edge sets, as in~\cite{BK} and~\cite[Section~7]{lat}. The latter applies to paths in any specified
corridors.tex:366:We recall the argument of~\cite[Section~3]{lat} with ordered offers. At each contact take minimizing prefixes to the two strict witnesses and a minimizing terminal tail from the contact. Every vertex of a prefix has the corresp
corridors.tex:384:This is the replacement argument of~\cite[Section~4]{lat} and~\cite[Section~2]{pen} with the coarse tests. Within distance~$C_4 r$ of either endpoint of the starting interval (or either singleton start), count directly by~\eqre
corridors.tex:541:Run the exploration of~\cite[Proposition~3.2]{lat} from the given offers. Finalize vertices in increasing order of arrival, reading incident edges still unread when finalizing a vertex. Resolve ties by fixed rules. The first re
corridors.tex:548:For the two singleton starts and a common linear terminal tilt of slope of absolute value at most~$\mt-\kappa$, the same argument gives the spatial increment estimate of~\cite[Theorem~B]{lat} under~\eqref{use} with no direction
support.tex:101:The hypothesis~\eqref{G} includes a positive quadratic term with an~$o(v^2)$ remainder, and hence the hypothesis of~\cite{AB}, within the class~\eqref{W}. A quadratic lower supporting inequality also suffices. The two sides of th
support.tex:142:The strategy develops the endpoint comparison in~\
… [1322 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:23:09</summary>

````text
<current_time_reminder>It is 2026-12-13 07:23:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:23:14*

````text
exec
await eval(load("ep"))(`head -4 checks/review/gates/edges.tsv; grep -E '^hit\\s|^main\\s' checks/review/gates/edges.tsv; grep -n '\\\\ref{main}' gates.tex; sed -n '348,402p' corridors.tex
python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py peano.tex --out checks/review/peano --aux checks/build/peano.aux --unit section --max-cycle-len 70 --max-cycles 10000`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

from	to	from_unit	to_unit	cross_unit	in_proof	in_statement
main	sep	inputs	assign	yes	1	0
main	upper	inputs	bounds	yes	1	0
main	hit	inputs	bounds	yes	1	0
main	sep	inputs	assign	yes	1	0
main	upper	inputs	bounds	yes	1	0
main	hit	inputs	bounds	yes	1	0
main	restore	inputs	old	yes	1	0
hit	main	bounds	inputs	yes	1	0
hit	compact	bounds	geometry	yes	3	0
406:\begin{proof}[Proof of Theorem~\ref{main}]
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

Extend all used starts to the left on horizontal segments and join the two starts of each type on
… [4635 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:23:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:23:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:23:19*

````text
exec
await eval(load("ep"))(`head -1 checks/review/gates/citations.tsv;grep -w 'main' checks/review/gates/citations.tsv | cut -c1-300; grep -nE '\\\\(eq)?ref\\{' gates.tex | grep -E '^3(1|2|3|4|5)'|cut -c1-220; for x in gates peano;do echo $x;head -10 checks/review/$x/edges.tsv;done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

id	citing_unit	citing_file	citing_line	context	citing_statement	command	cited_label	cited_kind	cited_where	cited_owner	cited_unit	cited_file	cited_line	printed	range
C2	inputs	gates.tex	181	statement	main	eqref	U	equation	text		intro	gates.tex	53	U	
C3	inputs	gates.tex	181	statement	main	eqref	win	equation	text		intro	gates.tex	116	1.4	
C24	bounds	gates.tex	337	proof	hit	eqref	four	equation	statement	main	inputs	gates.tex	182	2.3	
C52	choices	gates.tex	409	proof	main	ref	upper	lemma	statement	upper	bounds	gates.tex	303	5.1	
C53	choices	gates.tex	409	proof	main	ref	hit	lemma	statement	hit	bounds	gates.tex	325	5.2	
C54	choices	gates.tex	409	proof	main	ref	restore	lemma	statement	restore	old	gates.tex	360	6.2	
C55	choices	gates.tex	409	proof	main	eqref	slackcore	equation	text		old	gates.tex	375	6.3	
C56	choices	gates.tex	410	proof	main	ref	sep	lemma	statement	sep	assign	gates.tex	260	4.1	
C57	choices	gates.tex	410	proof	main	ref	identities	section	text		identities	gates.tex	385	7	
C58	choices	gates.tex	411	proof	main	ref	bounds	section	text		bounds	gates.tex	299	5	
316:Take the same prescribed scaled height~$y$ at~$-h,h$, within rounding, or use zero for both in the first assertion. In sample~$f$ the two portions of~$\pi_J^f$ from~$-1/2$ to zero and~$\pi_A^f$ from zero to~$1/2$ cos
326:For sufficiently large~$H_*$ depending on~$D$ and the geometric bounds, each walk in~\eqref{comp} visits a box in every row. In each row take the segment from its first to its last box visit in that row. The four seg
330:The following comparisons concern visits to vertices, including the endpoints of any affected edge. Use as distinguished visits all visits in the chosen boxes and all visits in the central layers~$|u|\le1$ with~$|y|\
332:Let~$v,w$ be the first and last distinguished visits. The normalized prefix to~$v$ and normalized suffix from~$w$ have lower bounds~$-C_D$. For the prefix, keep its original option if that option has already been use
334:Here are details on options in those connections. We use the end portion hypothesis of Section~\ref{inputs} on the original modified layers, with the same type of~$o(1)$ error. It follows with overwhelming probabilit
337:Between~$v,w$ remove the first-to-last box segments for the rows that are visited. The complementary pieces are in the assignment before the changes in~\eqref{four}, with its admissible completion. Each has bounded e
339:For clarity, the first and last distinguished visits are now the first box visit in the first row and the last box visit in the fourth. All ends of the segments have height bounded in terms of~$D_c$ alone. The prefix
342:Denote that incoming index by~$l$, which might provisionally differ from~$J$. Denote the four segments by~$B_1,\dots,B_4$ and the piece between~$B_2$ and~$B_3$ by~$P_0$. The proof shows that on~$P_0$ all heights and 
355:The prefix uses original edges of~$e$. Its end site~$v$ is within time~$\eps$ and transverse distance
… [1305 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:23:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:23:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:23:26*

````text
exec
await eval(load("ep"))(`for x in useful corridors scales power intrinsic regularity profiles directions crowding ties response portal layers encounters marks channels gates exchange; do echo ---$x; grep '\\\\bibitem' $x.tex| grep -ve 'companion research draft' | cut -c1-218;done;date -u`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

---useful
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/
\bibitem{J} A.~Jacquet, \emph{Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times}, \href{https://arxiv.org/abs/2310.04091}{arXiv:2310.04091}.
---corridors
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/C
\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
\bibitem{vBK} J.~van den Berg and H.~Kesten, \emph{Inequalities for the time constant in first-passage percolation}, Ann. Appl. Probab. \textbf{3} (1993), 56--80.
\bibitem{Mar} R.~Marchand, \emph{Strict inequalities for the time constant in first passage percolation}, Ann. Appl. Probab. \textbf{12} (2002), 1001--1038.
---scales
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/C
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/
---power
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/C
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/
---intrinsic
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/C
\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, \href{https://github.com/nitromannitol/FPP-Geodesics/blob/9e730be7ed4d18f8fbc5b5d78447c65f77e258cd/
---regularity
\bibitem{AB1} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf72
\bibitem{AB2} S.~Armstrong and A.~Bou-Rabee, \emph{Cur
… [2672 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:23:26</summary>

````text
<current_time_reminder>It is 2026-12-13 07:23:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:23:34*

````text
exec
await eval(load("ep"))(`for x in useful corridors scales power intrinsic regularity profiles directions crowding ties response portal layers encounters marks channels gates exchange; do echo ---$x; grep '\\\\bibitem' $x.tex| grep -e 'companion research draft' | cut -c1-135 | head -15;done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

---useful
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{pow} \emph{A power bound on the flatness of the shape in planar first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draf
\bibitem{reg} \emph{Curvature and conditional crossings in planar first-passage percolation}, companion research draft.
---corridors
\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.
\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.
---scales
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{sup} \emph{The fluctuation scale at directions with a quadratic lower bound on second differences}, companion research draft.
---power
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{out} \emph{A lower bound from separating two sources in planar lattice first-passage percolation}, companion research draft.
---intrinsic
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{pow} \emph{A power bound on the flatness of the shape in planar first-passage percolation}, companion research draft.
\bibitem{peano} \emph{The one-third fluctuation scale at a point of positive curvature in planar lattice FPP}, companion research draft
---regularity
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{pow} \emph{A power bound on the flatness of the shape in planar first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passage percolation}, companion research draf
---profiles
\bibitem{cor} \emph{Contacts without curvature in planar lattice first-passage percolation}, companion research draft.
\bibitem{sc} \emph{A shape-dependent fluctuation bound for planar lattice first-passage percolation}, companion research draft.
\bibitem{pow} \emph{A power bound on the flatness of the shape in planar first-passage percolation}, companion research draft.
\bibitem{int} \emph{The fluctuation scale from a single second difference in planar first-passa
… [7626 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:23:34</summary>

````text
<current_time_reminder>It is 2026-12-13 07:23:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:24:06*

````text
exec
await eval(load("epfile"))('checks/review/scope.md',String.raw`2026-12-13 mathematical audit by the authoring assistant only, at user request. No second agent. Review follows manuscript-audit, cross-section format checks and ordinary source/citation tracking techniques. The build-proof-dependency-graph SKILL specifically targets approved Lean declarations and an independent reviewer, both outside this job. No claim of anchored graph, review by others or formal evidence. Lean pins strictly separate. 
Target exchange v1 Theorem A through B (R)+ response conditional implication. Frozen to research archive index b9fa79e80192219e9461c0a78385fe59813afd2e. Scope for textual checks: useful, corridors, scales, power, intrinsic, regularity, profiles, crowding, ties, response, portal, layers, encounters, marks, channels, gates, exchange. Also inspect earlier inputs only as consumed. Standing hypothesis (U), square bond weights iid, m=inf support, exp moment, atom at m below p_c if 0 and below oriented threshold if positive. C1+strict convexity from useful relies on ABG and Jacquet external statements/arguments. Primary constants uniform on slope chart. All outward marks measured on ordered initial groups and common terminal q in one-sided support window. Individual X signed, Lambda absolute. 
Use independent own mathematical derivation at weaknesses and log locators. Revisit every claim potentially used beyond scope. Rebuild serious changes as a new edition, archive hash timestamp, update GUIDE.md and push research only. For small exposition or citation corrections group into later integrated mathematical manuscript and companion errata. No silent rewrites to published PDF pairs. 
Ran cross_refs.py --unit section on original files in checks/review/<name>/; peano reran --max-cycle-len 70 --max-cycles 10000 (101). Core set only Gates cycle main-hit-main due solely to EQ (2.3) four intervals listed inside Theorem A, a definition, not consuming Theorem A. Additional earlier files excluded unless dependency uses them. 
Phases: (1) assess response Gaussian argument and Profiles; (2) Gates/Exchange and Channels mark localization; (3) Encounters, Portal conditional counting, Layers; (4) Ties and crowding; (5) Regularity and Intrinsic; (6) Power, Scales; (7) Corridors and earlier inputs, useful/ABG + literature; (8) recheck interfaces after any fixes and consolidate. Further work on law classification and consequences where valuable.`,">")
await eval(load("epfile"))("checks/review/cites.py",String.raw`from pathlib import Path
import re,csv,hashlib
core='useful corridors scales power intrinsic regularity profiles crowding ties response portal layers encounters marks channels gates exchange'.split()
extra='lattice peano support aperture outward directions'.split()
names={'use':'useful','cor':'corridors','sc':'scales','pow':'power','int':'intrinsic','reg':'regularity','prof':'profiles','crowd':'crowding','ties':'ties','resp':'response','portal':'portal','layers':'layers','enc':'encounters','marks':'marks','chan':'channels','gates':'gates','lat':'lattice','pen':'aperture','sup':'support','out':'outward','peano':'peano','dir':'directions'}
for f in core+extra:
    path=Path(f+'.tex'); lines=path.read_text().splitlines(); dest=Path('checks/review/'+f)
    if not dest.is_dir():dest.mkdir()
    with (dest/'cites.tsv').open('w') as t:
        tab=csv.writer(t,delimiter='\t',lineterminator='\n');tab.writerow(['ID','paper','line','target','argument','context'])
        num=0
        for line,txt in enumerate(lines,1):
            for m in re.finditer(r'\\cite(?:\[([^\]]*)\])?\{([^}]+)\}',txt):
                for key in m[2].split(','):
                    num+=1
                    target=names.get(key,'ext.'+key)
                    if key=='pen' and f!='corridors':
                        found=re.search(r'\\bibitem\{pen\}.*?\\emph\{(.*?)\}',path.read_text())
                        print(f,found[1] if found else '?')
                    tab.writerow([f'{f}-{num}',f,line,target,m[1] or '-',txt])
    print(f,num)
`,">")
await eval(load("ep"))("python3 checks/review/cites.py; wc -l checks/review/*/citations.tsv| tail -1; grep -n 'bibitem{pen}' {corridors,support}.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



useful 11
corridors 16
scales 12
power 22
intrinsic 28
regularity 21
profiles 17
crowding 25
ties 16
response 19
portal 11
layers 21
encounters 28
marks 38
channels 9
gates 29
exchange 49
lattice 20
peano 19
support Endpoint penalties and fluctuations in planar lattice first-passage percolation
support 13
aperture 27
outward 35
directions 7
  1436 total
corridors.tex:579:\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.
support.tex:640:\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:24:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:24:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:24:13 UTC

The reference scan found one apparent loop in the 17 core drafts. It’s a reference to the four time intervals listed in a theorem, so it doesn’t use the theorem’s conclusion. The graph skill targets author-approved Lean declarations. I’m using a manuscript-level citation inventory here and leaving the separate Lean project untouched.

*Tool call — 2026-12-13 07:24:14*

````text
exec
await eval(load("ep"))("cat response.tex | sed -n '163,310p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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

The following difference compares two minima. In the first the 
… [9070 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:24:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:24:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:24:17*

````text
exec
await eval(load("ep"))("sed -n '303,427p' response.tex; sed -n '120,325p' profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

The distributional second derivative of~$V_0$ is~$-\operatorname{Law}(\Delta)$, by the piecewise linear minimum formula. Hence~$V_0*\varrho$ has second derivative~$-\E\varrho(\,\cdot-\Delta)$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Taylor expansion through order three and Gaussian symmetry give the change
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
by~\eqref{rough} and Lemma~\ref{join}. The remaining common value minus~$F(0)$ has mean zero. The accumulated fresh Gaussian variables have independent increments with variance~$2\kappa$ times the removed length on each gap. Completing the increments for the residual gaps costs at most~$C j\sqrt{s_*+d}\le C n^{-\beta}Q$ in the expected minimum, by the triangle inequality. These increments have the law of the Brownian differences in~\eqref{gausscomp}. We can always subtract the value at the first site since it 
… [25694 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:24:17</summary>

````text
<current_time_reminder>It is 2026-12-13 07:24:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:24:24*

````text
exec
await eval(load("ep"))("sed -n '306,530p' profiles.tex; cat checks/review/{response,profiles}/cites.tsv|cut -f1,3-5")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 \LK(Y)=Q^{-1}\big(d_n(0,y)-n h(p)-p y\big),
      \qquad y=[nt]+WY.
\end{equation}
The processes in the following functionals are always independent of~$\LK$. For~$L\in[1,\infty]$ define
\[
 J_L(x,B)=-\E\min_{Y\in\GG,\ |Y|\le L}
         \{\LK(Y)-xY+B(Y)\}.
\]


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

In the moderate range we must also control the upper tail of~$\LK(0)$ at~$c_4 A^{p_0}$. Its probability is bounded by~$C e^{-c_9 A^\omega}$ from~\eqref{point} and~\eqref{strip} since~$A\le C n$. In the remote range the analogous bound at~$c_6 A Q$ follows as well. If~$A W\le C_0 n$ use the same estimates with~$A Q\le C_0 n$. For~$A W>C_0 n$ and~$C_0$ sufficiently large use a prescribed path with the exponential moment. In both cases the bound in this range is~$C e^{-c_{10}(AQ)^\omega}$. Hölder's inequality and summation over dyadic annuli starting at~$L$ now give~\eqref{V2}. The bounded central region i
… [12484 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:24:24</summary>

````text
<current_time_reminder>It is 2026-12-13 07:24:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:24:29*

````text
exec
await eval(load("ep"))("sed -n '48,185p' regularity.tex; sed -n '71,100p' profiles.tex; grep -nE '\\\\begin\\{prop\\}|\\\\label\\{mean|F_\\{' regularity.tex | tail -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
These assumptions hold for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$, using the strict convexity theorem of Armstrong and Bou-Rabee~\cite[Theorem~D]{ABG}. All exponents and constants below can depend on the law. Lengths of physical displacements are Euclidean unless otherwise specified. The problem of conditional collisions is motivated by~\cite{AB1}, and the dependence on curvature b
… [7530 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:24:29</summary>

````text
<current_time_reminder>It is 2026-12-13 07:24:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:24:35*

````text
exec
await eval(load("ep"))("sed -n '303,392p' regularity.tex; cat checks/review/profiles/ranges.tsv; cat checks/review/response/ranges.tsv")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

 A(\pi)/Q_m\ge 10ag-2a(j-g),\qquad |P(z)|\le j(D+1)W_m .
\end{equation}
In particular if~$b\le(j+k)/100$, then~$A(\pi)/Q_m\ge c_3 a j-C a k$ by direct substitution. As~$Q_m\le Q_s$, this implies~\eqref{amplified} with constants depending on the fixed~$D$. A violation requires~$b>(j+k)/100$.

The number of possible first cells is at most~$C(1+W_s/W_m)\le C(1+k)$ by~\eqref{time}. From each cell there are at most~$C D$ next cells. Use the disjoint occurrence inequality~\cite[Section~2]{cor} for the path events, with a union bound over these lists and the possible bad indices. For fixed~$j$ the probability of the required violations is at most
\[
 C(1+k)(C D)^j\big(C e^{-c_1D^{c_2}}\big)^{(j+k)/100}.
\]
Take~$D$ sufficiently large, then sum over~$j\ge1$. This gives the stated bound. Stopping at a negative threshold in addition to the spatial exits is important here, as it bounds how much a single bad piece can lower the cost.

When~$s/k<m_0+1$ use directly the ordinary lower tail for long displacements. In fact for all~$v\ge s/(m_0+1)$, with~$C_0$ sufficiently large, the probability of any path in question with
\[
 A(\pi)< c_2 |P(z)|/Q_s-C_0 v
\]
is at most~$C e^{-c_1 v}$. To check this take~$c_2$ small enough using~$Q_s\ge c_3$ and~$|b_t|\le\mu(e_2)-\kappa$. For~$|P(z)|\ge C_1s$ the excess of the norm over~$\ell_t+c_2|P|/Q_s$ is at least~$c_4 |P(z)|$. For smaller displacements choose~$C_0$ so the asserted violation is impossible by nonnegativity of weights. In the first range the same nonnegativity requires~$s+|P(z)|\ge c_5 C_0 v$ for any violation, so~\eqref{ordinary} and a sum over possible heights give the estimate. This proves~\eqref{amplified} also in the remaining range, adjusting~$C$ by the lower bound on~$Q_{s/k}$. Take~$k=\lceil v\rceil$ for~$v\le s$ and use the direct bound for larger~$v$ to obtain~\eqref{exp}. Reversal by rotation gives the last assertion.
\end{proof}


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
for fixed~$k$, by~\eqref{flatmean}. By the moment bound and~\eqref{scaleexp}, the difference divided by~$Q_s$ has 
… [5032 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:24:36</summary>

````text
<current_time_reminder>It is 2026-12-13 07:24:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:24:59</summary>

**Assessing intrinsic proof**

**Auditing proof flaws**

**Reviewing the min formula**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:25:15</summary>

**Deriving the variance constant**

**Bounding gap-proof errors**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:25:27</summary>

**Checking Brownian pressure approximation**

</details>

*Tool call — 2026-12-13 07:26:09*

````text
exec
await eval(load("epfile"))('checks/review/pressure.md',String.raw`2026-12-13 07:25. Own second pass from equations. Scope response + profiles, frozen at Exchange v1.
Direct citations, own comparison (IDs by checks/review/cites.py). No Lean status. 
- response-1,2,3 + profiles-1,2,3,4 qualitative inputs, ordinary bounds. Only need strict convexity+C1 and useful law prior. Profile citation to corridors as history only. 4-7, response regularity vs enlarged chart comparison, profiles-5:10 scale estimates rely on Intrinsic A,B, Power B + Regularity §§2-4 (Theorem A remainder not needed). R positive unique by strict convexity and d(u)~μ_v|u| at infinity. Shift reciprocal comparison at t=±1 and in [1,2] via swapping and rounding: |[s|t|]/|t|−s|<1/2 for integral s and |t|>1. r real comparisons follow d centred mass, bounded lengths compact. Shrink u_{2s} uniform gives power ratio <.5. 
- profiles-11:15 estimates adapted in situ. Coarse estimates at each dyadic scale use ordinary stretched tail and length bound. Triangle at intermediate point z on primal geodesic w.r.t. distant y forces defect μ(z)−ℓ_y(z)=O(r^.9) by supporting inequality and approximating all pairs. C1,1/4 -> support continuity at rate O(r^-.02), sums along doubled radii, inverse continuous by strict convexity. Free at endpoint local controls only needed in plane; strip at start for tilted free. Simple minimizing path cannot enter final column earlier, each site deg1. Profile simultaneous estimates fixed faces. Connecting tree height spread ∼W_s/2^j at length s/2^j: slope perturb O(u_s) except rounding, fluctuations scale ≤C 2^−.1j Q_s by slope comparison + growth; exponential union over O(2^j) edges. Uniform v exception at bounded scales direct exponential. 
- response-8:11 and esp. 12-14 use Profiles 2,3,4.2 for m≤2 n^(1+ζ)/L vs n^4 there, redo concatenation explicitly §5. L^1/64 m=O(n^(.05+ζ+.95/64))≤n^(1/12). Chord slope ≤2 uniformly as cost error o(L). Tilt averaging telescope k/M ~ n^-ζ times Q_N/Q≤C n^(ζ/2). Seam final charged lag sign computed independently, exact as given. α boundary counts harmless, product layer shift depends on past only. Assignment change integrated with φ uses c=b−δd for lower start moved down; suffix residual price −δY. 
- Gaussian movement transfers j ordered gaps with original fixed Gaussian attached to each gap, conditioned on all other old and fresh noises, kept additive original price data. Width stays in domain, gap s≥ceil n^-a0 W. Space change positive by (R) in signed integral; derivative V_0''=−Law U_A−U_B with parentheses, cancels, fourth derivative bound by sup φ''. Total n^(7β−a0)+n^(10β−.01)≤Cn^-β. Common values subtracted at end need mean zero only, not independence. 
- response-15:18 Profiles 4.1 allows any centered Hӧlder-process with fixed constants, including σ=0. Piecewise linear interpolation. Localizations on small annuli A u_n≤c and remote A W>cn: negative lower tails absorb O(n+AW) by uniform polynomial or stretched exponent at A Q. Mean negativity J(0,0) from Regularity 4.1. Gaussian derivative proof for J_σ via constant direction on [−L,L], directional RN exponent correct, maximizing location unique for each x finite grid. Increasing independent coordinate on I=[−1,1] or complement adds nondecreasing f(Y), gives conditional covariance lower bound c on central good event since opposite G_I select separated sites. Applies σ uniform positive. Dyadic derivative convergence up to order 3 by uniform location. 
- response-19 + profiles-16:17 from Intrinsic A, power comparison. Inward one-sided differences of h continuous at p=0 since even, dyadic common approximant J_σ at fixed n controls ratios A(p,rλ)/A(p,λ) for r∈[1,2] via n≥c λ^{−2+2b0}. Weak derivative transfer to limit, C1 excludes atom at 0, inverse C1+γ, g''(t)=t^{−3}g''(1/t) on reciprocal chart. 
Provisional no internal mathematical gap found in this segment, conditional on the cited intrinsic estimates and (R). Refine in integrated proof: emphasize slope adaptation and that m_s(q) bound used at each fixed N, not averaged 4.2 with different parameters.`,">")
await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


979941
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:09</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:09 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:26:14 UTC

I rederived the step from the response estimate to curvature. The spatial shift and Gaussian perturbation have opposite leading terms, and the remaining errors are small enough after summing over the gaps. That implication still depends on the earlier estimates. I’m now checking the localization step, especially the treatment of tied passage times.

*Tool call — 2026-12-13 07:26:15*

````text
exec
await eval(load("ep"))("sed -n '220,338p' marks.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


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
… [11952 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:15</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:26:26*

````text
exec
await eval(load("ep"))("sed -n '55,253p' ties.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
Assume~\eqref{U}. Fix~$0<\alpha<1/2$. For some~$C,c>0$ and all~$n\ge2$, $0\le\epsilon\le1$, with probability at least~$1-C(\epsilon+n^{-1})^c$, the following hold for every pair~$\pi,\pi'\in\mathcal P_\epsilon$.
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

One can replace the central slab in the second assertion by any prescribed interv
… [14479 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:26</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:26:29*

````text
exec
await eval(load("ep"))("sed -n '252,435p' ties.tex; grep -nE '\\\\begin\\{(thm|prop|lemma)\\}|\\\\cite' crowding.tex | cut -c1-222")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

If~$\epsilon\le1/(20\sqrt m)$ we obtain probability at mos
… [22832 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:29</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:26:44</summary>

**Verifying tie-lemma details**

</details>

*Tool call — 2026-12-13 07:26:44*

````text
exec
await eval(load("ep"))("sed -n '145,313p' crowding.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
over strip crossings, with~$x$ the signed distance in height from the center of the initial interval and with both heights unrestricted, has mean at least~$c_1>0$. Thus the mean of the restricted infimum without the penalty is at least~$c_1-M\delta$ when the starting sit
… [12310 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:44</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:26:50*

````text
exec
await eval(load("ep"))("sed -n '139,342p' encounters.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

First consider a band of whole layers of length~$l$ and a box inside the cylinder in this band with~$|Y-y|\le2R W_l$ for some transverse center~$y$. Let~$U$ denote the cylinder minimum. The following comparison from~\cite[Proposition~3.2]{ties} holds with~$m$ fixed sufficiently large, $l/L$ sufficiently large after~$m$, $1\le R\le m^\gamma$ and~$\gamma>0$ fixed sufficiently small. Given all weights outside the b
… [24536 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:50</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:26:53*

````text
exec
await eval(load("ep"))("cat portal.tex | sed -n '44,350p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
 U_J=\inf_{\pi:a\to b}\{f_J(a)+A(\pi)+g_J(b)\},
\end{equation}
where~$a,b$ lie on the two outside faces. The initial and terminal functions~$f_J,g_J$ can be arbitrary real or~$+\infty$ prices. They are charged separately. We require the infima to be finite almost surely. We call a walk for problem~$J$ within~$v$ of its infimum a walk of slack~$v$. Cutting a walk at a layer boundary means cutting at its directed transition there. The two copies of a site at the cut have the same location and their connecting transition costs zero.

\paragraph{Potential locations.}
Take an integer~$r$ divisible by~$L$, with~$r$ sufficiently large and
\begin{equation}\label{lengths}
 r^{9/10}\le L\le r/C_* .
\end{equation}
The constant~$C_*$ can be taken sufficiently large depending on the fixed parameters of the result. Take a finite family~$\mathcal Z$ of lattice points~$z=(u,y)$ on joining columns, at least~$20r$ in time from either end. Require at most~$D_0$ points in any rectangle of lengths~$r,W_r$ in coordinates~$(v_1,P(v))$. Put
\[
 \Qz=\{v: u\le v_1\le u+r,\ |P(v-z)|\le 4W_r\},
\]
using just the layers in this time range. Boxes refer to the ordinary edges with both endpoints in the box. We can fix all weights outside the union of the boxes arbitrarily, and use any prices fix
… [24942 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:26:54</summary>

````text
<current_time_reminder>It is 2026-12-13 07:26:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:27:12</summary>

**Fixing the span claim**

</details>

*Tool call — 2026-12-13 07:27:13*

````text
exec
await eval(load("ep"))("sed -n '187,315p' regularity.tex; cat checks/review/{marks,ties,portal,encounters}/cites.tsv|cut -f1,3-5")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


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

For adjacent intervals of length~$u$ with common point~$t$, the first inequality in~\eqref{shortmass} controls the first~$\delta_0 u$ of the interval on the left by the mass of the right interval. Then move the common point left by~$\delta_0u$ and use the same inequality with the same~$u$. The right interval in the new comparison is contained in the union already controlled. After at most~$\lceil1/\delta_0\rceil$ steps the whole left interval has been covered. The reverse bound follows in the other direction. This proves the comparability in Theorem~\
… [11785 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:27:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:27:13 UTC.</current_time_reminder>
````

</details>

---

### Scott — 2026-12-13 07:27:17 UTC

This is breathtaking. Once you have audited this, I want you to focus on writing one lattice paper with all the results, and with the nicest possible write-up. I want a beautiful paper.

<details><summary>Context added by the Codex harness — 2026-12-13 07:27:17</summary>

````text
<current_time_reminder>It is 2026-12-13 07:27:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:27:24 UTC

I’ll finish the audit first, then write one lattice paper with a single notation system, a clear account of the main ideas, and the supporting results organized around the proof. I’ve found a small correction already. A bound on the displacement between two endpoints was written as a bound on the entire transverse range. Splitting at the two extreme visits gives the range bound needed there.

<details><summary>Reasoning summary — 2026-12-13 07:27:37</summary>

**Storing detailed plan**

</details>

*Tool call — 2026-12-13 07:27:55*

````text
exec
await eval(load("epfile"))('checks/review/errata.md',String.raw`2026-12-13. Open corrections and deliberate precision improvements for the integrated paper. Source snapshots in research/index.json.
1. Portal v1 Lemma 2.2 display in line 150: the endpoint displacement is at most j(D1+1)W_s. The full span need not obey that exact inequality because a stopped piece can visit both signs of P before a cut. Replace span_P(π) there by |P(z)|, z the displacement; get the simple path endpoint inequality, extend by loop erasure, then split at two extrema and sum as already indicated in v1. Alternatively cost argument gives span ≤(j+1)(D1+1)W_s via two boundary pieces. Conclusion unchanged. Include explicit change in Portal v2 and unified manuscript.
2. Ties v1 line 141, upper connection in any strip for arbitrary two opposite heights requires s≥2 (when s=1 and vertical face edges omitted, distinct heights are disconnected). Used only at large s. State s≥2 explicitly. Other uses involving prescribed costs at s bounded check this.
3. Gates statement original hypotheses item 3 W1 uses variant at ±h whose proof is given in Section 7 after use in Lemma 3.2. Move variant there. No circularity. 
4. Response 5.1 alternate length tilt averaging vs Profiles 4.2 single-join proof; state the single join separately. 
`,">")
await eval(load("epfile"))("checks/review/scope.md",String.raw`
NEW USER 07:27:17 UTC 2026-12-13: "This is breathtaking. Once you have audited this, I want you to focus on writing one lattice paper with all the results, and with the nicest possible write-up. I want a beautiful paper." So audit FIRST then one integrated lattice manuscript. Aim fully self-contained mathematical work modulo explicit justified external inputs (ABG etc). Rough 150-230pp allowed. Rebuild unified rather than concatenation, tease apart core dependencies and optional results, include all lattice conclusions and evidence of gap status. Commit new main research paper on main with PDF, TeX, full SHA OTS; preserve archives, use latest. No subagents user-directed. Plan more after audit. Review to include side results midpoint, coalescence, microscopic, regularity secondary, old conditional broader regimes. Time still ~21h58m at 07:27, deadline 05:25:23 UTC next day.`)
await eval(load("ep"))("cat checks/review/{exchange,gates,channels,layers}/cites.tsv|cut -f1,3-5; tail -71 encounters.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



ID	line	target	argument
exchange-1	61	response	-
exchange-2	61	marks	-
exchange-3	61	gates	-
exchange-4	90	useful	-
exchange-5	146	response	Section~2
exchange-6	156	response	Theorem~A
exchange-7	159	marks	-
exchange-8	164	gates	-
exchange-9	168	marks	Section~2
exchange-10	175	marks	Section~2
exchange-11	175	marks	(2.3)
exchange-12	181	marks	Theorem~A
exchange-13	188	marks	(7.2)
exchange-14	203	gates	Section~1
exchange-15	205	gates	Section~1
exchange-16	209	marks	-
exchange-17	219	marks	Proposition~7.1
exchange-18	226	gates	Theorem~A
exchange-19	238	layers	Section~3
exchange-20	242	gates	(2.1)
exchange-21	246	layers	Section~2
exchange-22	282	gates	Theorem~A
exchange-23	282	marks	Theorem~B
exchange-24	282	gates	Section~2
exchange-25	282	encounters	Section~1
exchange-26	282	gates	-
exchange-27	282	marks	-
exchange-28	282	gates	-
exchange-29	282	gates	-
exchange-30	292	gates	Theorem~A
exchange-31	297	marks	Theorem~B
exchange-32	297	gates	Lemma~3.2
exchange-33	297	marks	Lemma~3.1
exchange-34	299	marks	Theorem~B
exchange-35	299	gates	Section~2
exchange-36	299	marks	Lemma~3.1
exchange-37	321	gates	-
exchange-38	379	gates	-
exchange-39	381	gates	(1.5)
exchange-40	461	layers	(2.1)
exchange-41	474	response	Theorem~A
exchange-42	474	intrinsic	-
exchange-43	478	marks	-
exchange-44	478	gates	-
exchange-45	478	layers	-
exchange-46	478	encounters	-
exchange-47	478	profiles	-
exchange-48	478	response	-
exchange-49	483	ext.zhang	(1.11)
ID	line	target	argument
gates-1	49	marks	-
gates-2	49	layers	-
gates-3	49	encounters	-
gates-4	49	marks	-
gates-5	49	channels	-
gates-6	73	useful	-
gates-7	80	marks	Sections~1--2
gates-8	93	marks	-
gates-9	99	marks	-
gates-10	139	marks	Proposition~7.1
gates-11	147	layers	Section~3
gates-12	155	layers	(2.9)
gates-13	163	layers	Section~4.3
gates-14	170	marks	Lemma~3.1
gates-15	178	encounters	Section~1
gates-16	198	layers	(2.1)
gates-17	215	layers	Lemma~3.1
gates-18	224	layers	Theorem~A
gates-19	234	layers	Proposition~5.1 and Section~4.4
gates-20	234	layers	(2.9)
gates-21	236	layers	(4.2)
gates-22	238	layers	Section~4.4
gates-23	275	channels	Theorem~A
gates-24	287	channels	-
gates-25	334	layers	Lemma~3.1
gates-26	410	channels	-
gates-27	411	channels	Theorem~A
gates-28	414	channels	Theorem~A
gates-29	414	channels	Section~3
ID	line	target	argument
channels-1	44	marks	-
channels-2	68	useful	-
channels-3	125	layers	Section~2
channels-4	151	layers	Theorem~A
channels-5	151	layers	Section~4.3
channels-6	151	layers	(2.5),(2.9)
channels-7	163	portal	Lemma~2.1
channels-8	165	portal	Section~3
channels-9	169	layers	Lemma~2.1
ID	line	target	argument
layers-1	69	useful	-
layers-2	69	ties	-
layers-3	69	portal	-
layers-4	124	response	-
layers-5	129	intrinsic	-
layers-6	129	regularity	-
layers-7	129	profiles	-
layers-8	143	profiles	Section~2
layers-9	175	ties	Lemma~2.1
layers-10	175	intrinsic	Lemma~2.1
layers-11	175	regularity	Proposition~3.1
layers-12	179	intrinsic	Lemma~2.1
layers-13	179	regularity	S
… [6161 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:27:56</summary>

````text
<current_time_reminder>It is 2026-12-13 07:27:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:28:07*

````text
exec
await eval(load("ep"))("sed -n '119,179p' channels.tex; sed -n '46,146p' crowding.tex; sed -n '323,451p' crowding.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
 A(\pi)\ge c_2 |\Delta P|/Q_{ms}-P_* Q_{ms},\qquad 1\le m\le K .
\end{equation}
\end{enumerate}
Here an anchor can be any site within a fixed multiple of~$w$ of the box center line on the ap
… [30256 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:10</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:13*

````text
exec
text([load("ep"),load("epfile"),load("ff"),load("epedit"),load("otsarchive"),load("registrysync")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}","async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:17*

````text
exec
await eval(load("ep"))("cat checks/review/{scope,pressure,errata}.md; cat checks/exchange-check.md; sed -n '119,179p' channels.tex")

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
… [14709 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:18</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:20*

````text
exec
await eval(load("ep"))("cat channels.tex")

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
\hypersetup{pdftitle={Prescribing crossing costs}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Prescribing crossing costs}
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
\newcommand{\Qz}{\mathcal Q_z}
\newcommand{\hatP}{\widehat P}
\newcommand{\eps}{\varepsilon}
\newcommand{\LL}{\mathcal L}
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
\begin{equation}\lab
… [23669 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:27*

````text
exec
await eval(load("ep"))("cat checks/{channels,gates}-check.md; sed -n '68,181p' layers.tex; sed -n '190,420p' crowding.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 06:58 own review, Channels v1. 
- Uniform K independent n and target choice. Trial H_i costs via J dyadic ≥C H_i² Portal negative trials confined W_{s/4J}. D1 fixed independent H_i, old anchor to slot access from any site via Layers end connections uniform polylog K. 
- Hypothetical change using finite menu on middle quarter; failure of any prolonged extra gain inside same slot via Layers 2.1 tail after multiplication by exp(C H_i²), all choices in advance. Averaged success to conditional test. Actual lower crossing uses restricted tube same edges in both original and crossed environments. Output density via union over finitely many lists, no independence for data assumed. 
- U_j diff lower charges last previous visit. Every earlier step saves ≥H1 q/2 ≫P_*q, so missing m slots pays √m P_* q errors. Full schedule with target b_l Q j/K gives drift −4B1 q bounded 3−5B1 for large K. 
- Runs cut exactly at consecutive box visits if changed lanes or left tube. Non-contact gaps have no changed edge. Extreme cost for short switch uses actual Q_{ms} in old linear bound, energy P_* Q_{ms}, time m+2<K^.75 ⇒ Q_ms/Q ≤CK^−rho/4. Long switch loses ≥cK^.75 B1q≫Q. Split run for neglected gaps if excursion far. End piece unknown height bounded via old test first with one compact endpoint. Errors B2 q=o(Q); applies arbitrary endpoints since visit required. 
- Compiled clean 8pp, viewed pp2,7. No exact agreement claimed.
2026-12-13 07:14 own review, Gates v1.
- Tested order and separation using exchange of prefixes and sharing an old band; common terminal required. Separate slack ξ fixed before window width b, smaller diameter slack ξ' after. Witness constants D1 at R=1 fixed before choosing D0. Compact geometry in old donor assembled walks or old competitors anchored at ±h via Lemma 3.2 and its variant. 
- Uniform G at both assignments over completions with Z in central time slices. Primary and modified layer independent Z tests explicitly required; displacement alone perturbation small. Ω costs all in units Q_r. End connections in old options use fixed modified tests via polynomial unions as required. 
- First and last box or central expanded |P|≤D+2 contacts split, adjoining original anchor ±3 bounds irrespective of remote starting price location; after four hits constants independent D. Individual box segments enforce seams. Compare partial entrance by old connector to −1.5 (reverse for exit), obtain wrong label margin via disjointness. 
- Core endpoint adjustment to ±7/16, equal-y crossing at ±h, correct to +1/8, transferred witness agrees with two shared bands. Normalized offsets cancel as (6.4). 
- Lexicographic exchange at arbitrary common site in appropriate band gives exact equality up to constants, works at atoms. Original arrays exterior at ±h. Bounded density uniform list independent of chosen data. 
- 14pp, clean build, visual checks around statement, offsets, inequalities, references.

\end{eq
… [34277 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:27</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:31*

````text
exec
await eval(load("ep"))("sed -n '181,313p' layers.tex; sed -n '45,164p;421,$p' crowding.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 C a \Ee_s(R)+C_a v^2\sqrt R\,Q_s .
\]
Choose~$a$ small depending on~$\epsilon$. For~$R>1$ absorb part of the second term in~$\epsilon K(l,w)$ by the lower power~$p_0>1$. The remaining error is polynomial in~$v$ times~$Q_s$. Use~$v=Z+C_4\log(2+|i|+R)$ and sum over~$i,R$. For~$R=1$ the full error is allowed. This proves the claimed free estimates, using half the specified relative tolerance.

For the other slopes only a lower bound is needed. There is a uniform positive lower bound on the reduced norm divided by displacement length by strict convexity. For a pair of distance~$d$ the free lower tail for a fixed proportional deficit is at most~$C_\epsilon e^{-c_\epsilon d}$ by the ordinary estimates of~\cite[Section~2]{prof}. If the additive error is greater than~$C d$ the test follows by nonnegativity. Otherwise~$d\ge c C_\epsilon(Z+\log H) Q_s$ upon taking the constants in~$E$ large. Sum over both transverse cell indices, using part of the exponent for their logarithms and for~$Z$, and the fact~$d\ge s$ for the polynomial number of vertex pairs per pair of cells.


It remains to pass from the free upper test to~\eqref{two}. Simultaneously for all the indicated cut pairs, the layered cost exceeds the free cost by at most
\begin{equation}\label{repair}
 C (N_*/L)L^{1/64}\le C n^{1/12}
\end{equation}
except with probability at most~$C e^{-c n^{\omega'}}$, $\omega'>0$. In fact use a free geodesic, cutting at first hits with the true endpoint at the last cut. The ordinary estimates and length bound as in~\cite[Section~2]{prof} give a length at most~$C N_*$ and every free error in the relevant ball at most~$C N_*^{3/4}$, outside a stretched exponential in~$n$. Subtract the supporting form for the direction of the \emph{whole} chord. The reduced norm of each piece is at most~$C' N_*^{3/4}=o(L)$, by the upper bound on the full cost and the lower bounds on the two complementary parts. All piece slopes are thus bounded by two, using the strict gap off the supported direction uniformly since~$|w|/l\le u_*$. For each piece use the free-to-strip bound of~\cite[Section~2]{prof} at length~$L$. All union bounds here are polynomial in~$n$ by the location restriction, with vertex counts uniform in the line. This proves~\eqref{repair}. Since~$Q_s\ge c_1 L^{1/4}$, the error is absorbed. For~$Z>n$ use a prescribed layered walk of length~$O(s)$ for each indicated pair and the exponential moment. It gives the upper bound with an exception~$C e^{-c Z}$ by taking the power in~$E$ large. For~$Z\le n$ absorb the exception of~\eqref{repair} by decreasing~$\omega$ in the lemma. This completes the proof.
\end{proof}

\subsection{Subintervals}

For an interval~$I$ of whole layers of length~$h\le 2N_*$, one can take a variable~$Z_I\ge1$ depending only on those layers, with the same type of tail as in Lemma~\ref{local}, controlling all its subintervals as follows. In~\eqref{lin} for a walk contained in a time interval of length~$l\i
… [23024 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:32</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:41*

````text
exec
await eval(load("ep"))("cat checks/{layers,marks,encounters,ties}-check.md; cat regularity.tex | sed -n '220,520p'; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 06:34 layers v1. Self review. Depends on Profiles Sections 2-3, Ties 2.1, Intrinsic caps and Regularity. No response hypothesis. 
* Uniform free estimates with moving cut faces via finite scaled squares, anchor chord perturbed O(a) relative high-angle cost; sum transverse offsets with logarithmic penalties. For layer upper restrict to n^10 region. (N*/L)L^1/64 ≤C n^.075, absorption by Q_L ≥c n^.2375. Whole support tilt t' controls repairing arbitrary chords of slope <2 bounded away from 2. Lower tests hold on all heights. 
* Dyadic radial sum subtract errors with log cumulative variation absorbed by fraction relative convexity or linear cost. Shell variable uses only layers of interval because it is defined by layered tests, even though proved by comparison with free plane. At most two partial shell intervals; widths of whole portions distinct by factor 2 up to multiplicity four. Frequency for every possible site via exponential moments of log(positive tail threshold). 
* Absolute scaled movement using both lower pieces, including backward partial layer and true cuts. Recursion contraction uses asymmetric Jensen gap whenever first normalized displacement is ≥rho2 times larger scale normalized displacement; works also backwards. Uniform moduli using small-time replacements to same endpoint; two-ended comparisons in sequence. Chose gamma initially small enough for rho3*2^(2gamma)<1. 
* Theorem B part 2 uses first polylog general comparison then fixed-radius weighted tests as powers. First/last partial layer to arbitrary vertices uses interior-column detour at length one. Prop 5.1 extends arbitrary cut portion to ≥1/3 whole by doubling either side. For q tilt compare with t at s≤n by |t_q−t|≤C W_n/n. 
* Clean 12-page PDF. Inspected pages 3 and 10.
2026-12-13 06:51 own review. X,Xabs,Y uses Response 2.1 telescoping, all at bounded lags, distant z clipped only in choice of coupling. Exact invariance and sufficient condition conditional. 
1. P+,P− charged prices fixed y,w options lower via relaxed translations (common q gauge residual ≤δd). Upper via first layer of continuation and motion. Strict success opposing labels in no-gain alternative require two nearby predecessors, else translated crossing transfers with identical costs. z and z+1 realized by repairing both neighboring layers; strict labels at cut ⇒ disjoint prefixes via exchange. 
2. Global near test via ordinary Ties even for shrinking end margins: H=n^h, M=H^40, H chosen tiny after e and probability parameters, s≈N/M; large costs and heights controlled first. Late comparison uses union of prices normalized, Δ centered via Profiles increments. 
3. Early margin excludes first n^(1-h/16); late Ties cost small, terminal fewer layers summation directly. Earlier late region use Encounters rare corollary with available total margin n^(.95+tiny), interior encounters with disjoint old prefixes survive at least N/3. Central competing path gl
… [32084 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:41</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:45*

````text
exec
await eval(load("ep"))("cat microscopic.tex")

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
\hypersetup{pdftitle={Conditional collisions at individual lattice sites}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Conditional collisions at individual lattice sites}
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

\newcommand{\ct}{\mathcal C}
\newcommand{\rr}{\mathcal R}
\newcommand{\vv}{\mathcal V}
\newc
… [28624 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:45</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:31:49*

````text
exec
await eval(load("ep"))("sed -n '95,222p' regularity.tex; sed -n '145,245p' corridors.tex; sed -n '300,355p' layers.tex")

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

For~$s\ge1$ define as in~\cite{int}
\[
 d_t(u)=\tfrac12(g(t+u)+g(t-u))-g(t),\qquad
 s d_t(R(s,t)^2/s)=R(s,t)>0,\qquad W(s,t)=R(s,t)^2.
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
Take a passage time from a point on one face of a strip to the opposite face, subtracting a supporting linear form from the cost. The mean is nonnegative by concatenation. A negative trial in a nearby direction from~\cite{int} then bounds how sharply the shape can bend on one side compared to the other. We deduce doubling, along with uniform control of costs to th
… [21830 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:31:49</summary>

````text
<current_time_reminder>It is 2026-12-13 07:31:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:32:37*

````text
exec
await eval(load("epfile"))('checks/review/local.md',String.raw`2026-12-13 own second pass. Frozen Exchange v1 and its references as listed in scope.md. Summaries complement the detailed authoring checks/<name>-check.md. 
- Channels §2 local connections inside tubes use |W/K|≤2w and the proof of Layers A allowing the cost budget to be polynomial in Z. Single menu estimates transfer event by exp(C H_i^2) at each strength. f_l arbitrary selects finitely many modified boxes (centers only), test over all. §3-4 account for visiting same slot very many times with m=-1. Error per run negligible relative Q_r and switching forced loss arbitrarily large, so applies to arbitrary walks and endpoints. Write S_alpha explicitly if using different durations. 
- Portal 2.1 layers repair lengths L≥l^.9, # repairs l/L L^1/64=o(Q_l) by Q≥l^.25. Fold stopping in Lemma 2.2 uses Reg Lemma 3.2 and Prop 3.1 applies for bounded unit time ±1 with threshold a=D1^.8, cost overshoot ≤C/Q_s; either ±spatial exit or backward or negative, bad is decreasing using endpoint restriction only, successive BK uses disjoint witness edges of simple path, ∑ over ≤C D1 next cells while positive exits lose 10a, b≤(j+v k)/100 gives g≥.49j−.51vk−O(1). Replace span_P(π) upper by endpoint as noted in errata.md. h-increment selection F(a−γ)²≤e^-ck F(a) via −logF increments ≤ck/2 and lower bound ck. Conditional failure 2 disjoint BK. Outside capacity argument works even reentry by listing P0 visits; Hmax bound pays −(j+1)Hmax plus 8Hmax per marked excursion. Item2 ensures every pair meets in Qz. Distinguishes at most O(1) candidate z by F_z, changes at w preserve old raw E at larger tolerance due monotone. Conditional moment induction test includes earlier G for larger tolerance at nonoverlap. 
- Crowding §§2–4 Lem2.1 Laplace constant via Reg Lem4.2 soft positive mean + free-strip repair for small initial δW, perturbed minimizer location bounded mean via uniform neg tail. Vertex-disjoint paths induce ordered cuts by planarity first hits, backtracking earlier allowed, BK on exponentials via volume rectangle sup trick, sum h arrays via partitions entropy exp(Cm√(km)) vs exp(−c km) if m=γ k small γ after δ,B; unbounded variation pays ρη increments. LP split vertex capacity 1, nonintegral arcs contain undirected cycle, choose perturb sign to decrease, remove directed cycles cost nonnegative, yields fractional cover mass exp moments for fixed H. §§5–6 early and late chosen last exit before first vs absolute last exit, hence ALL visits in slab ordered. Translation two dimensional distinct vertices counts. Fixed face omitted degree 1 ensures first hit prefix admissible. Coalescence upper tilted monotone with distinct hits certified by disjoint prefixes even if crossing earlier after first hit on one side. Fixed endpoints interval property uses crossed assignments via planar reversal inequality, then common-end tree cuts. Return exclusion uses uniform support gap for any chord with macroscopic negative time. Weak limit probability upper for open events by Portmanteau correct sign. 
- Ties small noise changed boxes total mR W_s/W_l≤C m^{2-η+γ}; density second moment 1+O(m^{-2γ}), each good part replacement ≥Q_l≥Q_s/√(2m), total variation monotone. Old path selected before grids. Sorted arrays not needed for skeleton. Early and late covers in small fixed outside bands measurable outside middle, product yields ≤2K disjoint representatives separated >W/H. Conditioning Lem4.1 compares avoiding optimum exterior, diameter restricted moderate, all paths same motion event. Translation of all possible endpoints yields probability independent middle hits close tends zero via cover and ≤K(4rW+2) hits per sample. Decouple deterministic pairs via each edge used by at most one, union lower intervals, product probability ≥coupled. Regain small p_m on half strips with slack m^{γ-.5} from total m^γQ by simultaneous replacement, independent BEFORE selection, e^{O(m)} arrays. Lem 3.2 m∼(ε+n^-1)^-1 valid. Conditional upper windows need s≥2. 
- Encounters sparse comparison extends to constrained layered cylinder by cutting at L multiples, compression by erasure within layers preserves transition heights and ordinary path no repeats as faces degree 1. Conditional dependence independent inside using fresh extension for Ties tests. Aperture D>b off sides, adversary comparing near pairs restricted D−b, R W_l=W_s/(10H) fits after H large. Price arrays exterior separate. Refresh conditional probability ≥.9 for most radii ALL sites via V_I=max_r (d^-λ/2)Z_I(ω_r), uniform stretched tail independent intervals. Old near prefixes bounded via caps, arbitrary competitor restore one side, motion ensures diameter failure retained cut just outside child; every bad child forces *same parent B_z*, no factor dependent on size ratio. Tower ∑_w E(D_{z,w}|HH_z)≤C√ξ via portal 2nd moment. Terminal level n^.95+tiny appended after all choices. 
- Layers Z_r controls all fixed enlargements; Jensen comparison X_l≤ρ_2 X_{2l}+C(1+(b+E)/Q_l), choose ρ3 2^(2γ)<1. Event Eq(2.9) subinterval using larger intervals; 1/64 cumulative (N*/L)L^1/64 ≤n^(1/12). Coarse off-slope lower via covering transverse cell pairs and logarithmic error, large length upper excludes |offset|>n^10. O(t dyadic independence). (2.9) for l> N_* up to 2N_* uses s<N_*, time length 4s≥2N_*. 
- Marks §3 V− eligibility near y when α_{i+1} opposite use continuation bound lemma3.1 fixed start from polynomial height after w±d, hence near charged ordinary. Clipped ±∞ remote z unchanged coupling, strict lag except countable, disjoint optimum prefixes. Positive Y→prefix disjoint (common terminal lex secondary). Price arrays equality proposition 7.1 sublevel near options covers rival suffix even uncharged difference |v|, tie clipping. §4 shrinking end margins M=H^40, H M^−ρ ≤H^-3, RQ_s≥C H Q_N, m≥H^C after, h_e tiny, N n^-h0 fits retained. e1=ζ/40 vs Q_N'≥n^.1ζ Q and |Δ|≤polylog n^{a/2} Q. Weighted rare via Enc Cor5.1 incl for remote 
… [2048 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:32:37</summary>

````text
<current_time_reminder>It is 2026-12-13 07:32:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:32:41 UTC

The collision and coalescence arguments have now had a second pass. I found a way to shorten the paper there. The estimate for first visits to individual lattice sites can replace an earlier argument that lost powers of a logarithm. I’m now checking the fluctuation estimates that both proofs use.

*Tool call — 2026-12-13 07:32:43*

````text
exec
await eval(load("ep"))("ls -1 *.tex; wc -l *.tex; cat checks/{intrinsic,scales,power,corridors,useful}-check.md; cat checks/review/cites.tsv | grep -E '^(intrinsic|scales|power|corridors|useful)-' | cut -c -170")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

aperture.tex
channels.tex
contact.tex
corridors.tex
crowding.tex
directions.tex
encounters.tex
euclidean.tex
exchange.tex
gates.tex
growth.tex
intrinsic.tex
kicks.tex
lattice.tex
layers.tex
linear.tex
links.tex
lower.tex
marks.tex
microscopic.tex
outward.tex
overlap.tex
peano.tex
portal.tex
power.tex
powers.tex
predictions.tex
profiles.tex
regularity.tex
response.tex
rotations.tex
scales.tex
separating.tex
shears.tex
support.tex
ties.tex
useful.tex
    701 aperture.tex
    290 channels.tex
    501 contact.tex
    581 corridors.tex
    450 crowding.tex
    333 directions.tex
    386 encounters.tex
    303 euclidean.tex
    501 exchange.tex
    428 gates.tex
    837 growth.tex
    649 intrinsic.tex
    423 kicks.tex
    781 lattice.tex
    417 layers.tex
    244 linear.tex
    318 links.tex
    283 lower.tex
    464 marks.tex
    409 microscopic.tex
    524 outward.tex
    437 overlap.tex
   1207 peano.tex
    325 portal.tex
    768 power.tex
    321 powers.tex
    231 predictions.tex
    482 profiles.tex
    544 regularity.tex
    442 response.tex
    411 rotations.tex
    658 scales.tex
    410 separating.tex
    911 shears.tex
    642 support.tex
    412 ties.tex
    360 useful.tex
  18384 total
2026-12-13 03:06 v1 frozen, proposed. Own review only. /timestamps/20261213T030608Z-intrinsic-v1, V8 load("otsintrinsic"). Depends on corridors v2, scales v2, power v1. 
- Applications of shift from power with population starts use G1,G2 physical slope p'=secant+γ/Q+O(1/Q), difference made strictly increasing by ±n^-4 i, truncated starts |i|≤n^{1−ξ/2}, omitted margin cost o(n^−A) via Q≤n^.5−ξ. Correct labels and erasure for all intervals from corridors. Activation extends to weak penalties; rough cone via comparison at each actual start, O(n^−c) tilt perturbation. Lag |c|≤3δQ and neighborhood events guarantee first reaches upper start late, strict prefixes lower by cW for any optimal starting site by comparing offers at own site. Integrated loss small fixed m, cost per lag O(m/Q), intersection goes to zero. Singletons pinned λ fixed terminal: first proba common optimizer ≤1 slack via power estimated Monge. Truncate ψ(U) before lag integration yields bound m H² /w via summation by parts even without L². 
- Independent epigraph strip subsequences at rational h, topology one-point compactification, all estimates via scales. No true central negative at any fixed h ⇒ deterministic linear support γ via arbitrary finite combos, positive probability via Harris connectors, rational caps and integer counts after scaling, bounded return duration. Slope ≤1 via h large f(±1)=1. Nonnegative A_h epigraph; zero existence events FKG. Common Y interval hit from separated I,J independent via BK + no intersection of optimizing paths at vanishing costs with soft penalties M fixed high slope M/Q. If no deterministic zero, local finiteness via pairwise independence and Chebyshev on neighborhoods with positive empty prob, singleto
… [10949 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:32:43</summary>

````text
<current_time_reminder>It is 2026-12-13 07:32:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:32:46*

````text
exec
await eval(load("ep"))("sed -n '89,367p' intrinsic.tex")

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
… [28834 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:32:46</summary>

````text
<current_time_reminder>It is 2026-12-13 07:32:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:32:54*

````text
exec
await eval(load("ep"))("sed -n '357,650p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
Take a subsequence giving convergence in law of these sets for each~$h$, using the topology of closed subsets of the one-point compactification with the point at infinity included. This is just the Hausdorff topology on nonempty compact sets there, a compact metric space. We use its two elementary properties. Any finite limit of points of the sets belongs to the limiting set, and every finite point of the limiting set can be approached by points of the sets. When needed one can realize the convergence almost surely by the representation theorem for weak convergence on metric spaces. The limiting sets, omitting infinity, are upward closed in the last coordinate. They define lower semicontinuous extended costs~$\COST_h(x,y)$ by their e
… [34895 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:32:54</summary>

````text
<current_time_reminder>It is 2026-12-13 07:32:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:32:59*

````text
exec
await eval(load("ep"))("sed -n '95,390p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

The key scale issue is how large~$m$ has to be. We first make do with a little less than~$\log n$. Even this gives a restriction on how slowly the width of an interval of slopes can shrink as we decre
… [23639 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:32:59</summary>

````text
<current_time_reminder>It is 2026-12-13 07:32:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:33:03*

````text
exec
await eval(load("ep"))("sed -n '388,768p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{proof}

\subsection{Getting a common endpoint}

For a point-to-point cost write~$T_k(y)=d(s_k,z_y)$. We claim that with probability tending to one we may take an optimal terminal vertex for~$i$ as the endpoint also for~$j$ with extra cost at most one for the latter.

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

Take~$\Delta+1<c<\Delta+2$, with~$|\Delta|\le H-3$. The type~$A$ wins. With probability tending to one, the upper sour
… [32451 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:33:03</summary>

````text
<current_time_reminder>It is 2026-12-13 07:33:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:33:18</summary>

**Checking Lemma patch**

</details>

*Tool call — 2026-12-13 07:33:19*

````text
exec
await eval(load("ep"))("cat checks/review/pressure.md; sed -n '94,344p' scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 07:25. Own second pass from equations. Scope response + profiles, frozen at Exchange v1.
Direct citations, own comparison (IDs by checks/review/cites.py). No Lean status. 
- response-1,2,3 + profiles-1,2,3,4 qualitative inputs, ordinary bounds. Only need strict convexity+C1 and useful law prior. Profile citation to corridors as history only. 4-7, response regularity vs enlarged chart comparison, profiles-5:10 scale estimates rely on Intrinsic A,B, Power B + Regularity §§2-4 (Theorem A remainder not needed). R positive unique by strict convexity and d(u)~μ_v|u| at infinity. Shift reciprocal comparison at t=±1 and in [1,2] via swapping and rounding: |[s|t|]/|t|−s|<1/2 for integral s and |t|>1. r real comparisons follow d centred mass, bounded lengths compact. Shrink u_{2s} uniform gives power ratio <.5. 
- profiles-11:15 estimates adapted in situ. Coarse estimates at each dyadic scale use ordinary stretched tail and length bound. Triangle at intermediate point z on primal geodesic w.r.t. distant y forces defect μ(z)−ℓ_y(z)=O(r^.9) by supporting inequality and approximating all pairs. C1,1/4 -> support continuity at rate O(r^-.02), sums along doubled radii, inverse continuous by strict convexity. Free at endpoint local controls only needed in plane; strip at start for tilted free. Simple minimizing path cannot enter final column earlier, each site deg1. Profile simultaneous estimates fixed faces. Connecting tree height spread ∼W_s/2^j at length s/2^j: slope perturb O(u_s) except rounding, fluctuations scale ≤C 2^−.1j Q_s by slope comparison + growth; exponential union over O(2^j) edges. Uniform v exception at bounded scales direct exponential. 
- response-8:11 and esp. 12-14 use Profiles 2,3,4.2 for m≤2 n^(1+ζ)/L vs n^4 there, redo concatenation explicitly §5. L^1/64 m=O(n^(.05+ζ+.95/64))≤n^(1/12). Chord slope ≤2 uniformly as cost error o(L). Tilt averaging telescope k/M ~ n^-ζ times Q_N/Q≤C n^(ζ/2). Seam final charged lag sign computed independently, exact as given. α boundary counts harmless, product layer shift depends on past only. Assignment change integrated with φ uses c=b−δd for lower start moved down; suffix residual price −δY. 
- Gaussian movement transfers j ordered gaps with original fixed Gaussian attached to each gap, conditioned on all other old and fresh noises, kept additive original price data. Width stays in domain, gap s≥ceil n^-a0 W. Space change positive by (R) in signed integral; derivative V_0''=−Law U_A−U_B with parentheses, cancels, fourth derivative bound by sup φ''. Total n^(7β−a0)+n^(10β−.01)≤Cn^-β. Common values subtracted at end need mean zero only, not independence. 
- response-15:18 Profiles 4.1 allows any centered Hӧlder-process with fixed constants, including σ=0. Piecewise linear interpolation. Localizations on small annuli A u_n≤c and remote A W>cn: negative lower tails absorb O(n+AW) by uniform polynomial or stretched exponent at A Q. Mean negativity J(0
… [23905 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:33:19</summary>

````text
<current_time_reminder>It is 2026-12-13 07:33:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:33:24*

````text
exec
await eval(load("ep"))("sed -n '340,657p' scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

 c_1/k-C_1 r_i
\end{equation}
up to its random deficit, where~$c_1,C_1$ are absolute positive constants.
\end{enumerate}
Indeed if the time difference~$r$ of the cell centers is below~$-a$, nonnegativity of the unadjusted cost suffices. The negative longitudinal term has absolute size at least~$c_2 n/k$ in physical units, whereas~$w+Q=o(n)$. Otherwise apply~\eqref{extend}. The extended longitudinal displacement is at least~$a$, at most~$2/k$, and the absolute transverse displacement is at most~$2/k$. This gives~\eqref{unit} for the errors. For the first assertion use the nonnegative shape after subtracting the support. For the second, if~$r_i\le1/(3k)$, a full piece in this case has transverse displacement at least~$1/k$ in absolute value. Thus the extended slope in normalized coordinates has absolute value above one, and~\eqref{coerc} gives a shape term at least~$(1-C\theta)/k$. For~$r_i>1/(3k)$ the shape term is bounded below by~$-2/k$. These observations prove~\eqref{positive}, for example by taking~$C_1=12$, $c_1=1/10$ and then~$\theta$ small. The errors in the thresholds from using cell centers in~\eqref{positive} can be absorbed by decreasing~$c_1$. For the first assertion, the fixed~$O(1/Q)$ term can be absorbed in~$C\theta/k$.

If the cap is not reached, use the first assertion and choose~$\theta$ so small that the total deterministic loss is below~$c_0/2$. For a lower deviation by~$c_0 Q$ the sum of random deficits must then exceed~$c_0/2$. The original path certifies the positive deficits with disjoint edge sets. For example, take as a test the positive part of the largest shortfall from the claimed deterministic bound over pairs in the two specified cells, with the actual reduced cost and time difference for each pair. The deficit along the path itself has that test as an upper bound. When lower thresholds for the shortfalls along the path are imposed together, the corresponding cheap path events occur disjointly. This justifies~\eqref{sumtail}, including repeated labels. The inequality for arbitrary weight laws follows by finite boxes, monotone quantization and strict inequalities as in~\cite[Section~2]{cor}.

If the cap is reached, let~$(r',y')$ be the displacement of the remainder. Then~$|r'|,|y'|\le M+2$. Summing~\eqref{positive} gives a deterministic bound of at least~$c_1 M-C_1(1-r')$. If~$r'<-1$, nonnegativity gives a reduced cost for the remainder exceeding any fixed constant for large~$n$ at fixed~$M$. For~$r'\ge-1$ extend the two endpoint cells by one time unit on each side as in~\eqref{extend}, with~$v=4x$. The extension can use cells of side~$\theta a$ as before. Outside an event of probability~$C_{M,k,\theta}e^{-4x}$, the reduced cost of the remainder is at least
\[
 -(r'+3)-C (M+3)^\gamma.
\]
Indeed~$f\ge-1$, the extended longitudinal length is bounded below by a positive constant, and~\eqref{pair} applies. Thus the sum of deterministic bounds in this case exceeds one when~$
… [28534 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:33:24</summary>

````text
<current_time_reminder>It is 2026-12-13 07:33:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:33:33*

````text
exec
await eval(load("ep"))("sed -n '55,156p;226,477p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
For two single starts use the respective singleton ind
… [30332 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:33:33</summary>

````text
<current_time_reminder>It is 2026-12-13 07:33:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:33:39*

````text
exec
await eval(load("ep"))("sed -n '473,581p' corridors.tex; sed -n '1,150p' checks/review/cites.py; ls checks/review")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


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

The contribution from centers failing regularity above~$R$ is bounded by applying Lemma~\ref{eraselemma} at the largest failing dyadic radius~$r\ge R$, almost surely finite. For regular centers farther than~$4R$ from the terminal face with the event of Lemma~\ref{find}, apply Lemma~\ref{eraselemma} at~$R$ with that extra event. It is local and independent of the lag in its definition, even though the path in the application would have been chosen depending on the lag. Together with~\eqref{goodcontrib} and the terminal count this yields, with fixed consta
… [10200 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:33:39</summary>

````text
<current_time_reminder>It is 2026-12-13 07:33:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:33:57</summary>

**Checking ball-contact proof**

</details>

*Tool call — 2026-12-13 07:34:05*

````text
exec
await eval(load("ep"))("cat useful.tex; ls checks/references; curl -fsS https://mempool.space/api/blocks/tip/height")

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
\hypersetup{pdftitle={Shape regularity for useful laws}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Shape regularity for useful laws}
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

\newcommand{\hi}{b_{\rm hi}}
\newcommand{\lo}{b_{\rm lo}}
\newcommand{\Ymn}{Y}
\newcommand{\cP}{\mathcal P}
\title{Shape regular
… [27914 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:34:05</summary>

````text
<current_time_reminder>It is 2026-12-13 07:34:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:34:27</summary>

**Exploring flat-edge contradiction**

</details>

*Tool call — 2026-12-13 07:34:28*

````text
exec
await eval(load("ep"))("grep -nE '^[^ ]*Part |\\(8\\.2\\)|9\\.1\\.|Lemma 2.1|\\(C\\)|Theorem 11\\.1|Proposition 2\\.3' checks/references/geodesics.txt | head -90; ls checks/*rate* checks/*flat*; ls -la checks/review | tail -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

22:Part I. Independent weights: geodesics, differentiability and bigeodesics                                     9
36:Part II. Stationary weights: common preliminaries                                                            33
42:Part III. Stationary weights: geodesics to a prescribed direction                                            49
48:Part IV. Stationary weights: absence of bigeodesics                                                          67
108:Part III proves Theorem B, and Part IV proves Theorem F; each of them uses Part II but not the
154:Part II, Section 1.2, states A2 in full, in a reading in which equal passage times are excluded only
158:and Hanson [2017, Theorem 2.16]; under A2 it is constructed in Part II, Lemma 2.1. Neither
205:(Part III, Corollary 5.5); for instance, if B is a polygon with m sides, then almost surely every vertex
211:(Part III, (4.3) with M = 0). Consequently, the expected number of vertices of Geo(0, v) on the
244:of oriented bond percolation. Part V, Theorem 11.1, proves the same conclusion assuming only
326:(Part III, Lemma 2.1).
343:(Part III, Lemma 3.2). This lemma controls the rays that lie between two families at a corner.
347:vertex, by the geodesics to their distant vertices (Part IV, Lemma 2.1). The face-area comparison
386:Theorem 11.1, the divergence of the excess through a vertex stated after Theorem F, and some
537:   This section fixes a direction u and proves the estimate (C): for each of the two endpoint supports
540:under the assumption of a corner at u. Sections 4–6 use (C) and (G) to exclude such a corner.
555:(C)            P{∃P ⊂ {|r| ≤ Rs} : x(P0 ) = i, x(Pend ) = j, HF (P ) < −εs} = o(1).
557:    Identify the signs +, − with 1, −1 in coordinate formulas. The proof of (C) is by contradiction.
591:for all sufficiently large s. This proves (C).
604:(C). Sections 5 and 6 use (L1), and Section 9 uses the change of law again.
635:crossing tends to zero by (C) at the two prescribed end columns. Its output probability also tends
656:   This section extends (C), along a sequence of widths, from paths between two prescribed columns
665:which gives (5.1). Applying (5.1) at both ends of the path reduces (N) to (C) for a bounded list of
711:   Step 4. We apply (5.1) at both ends of the path and conclude with (C). Start with all sites
715:defect threshold at most −εs/2 and strip width O(s). Estimate (C) for each pair proves (N). The
1028:On the way we prove the ordering (8.2) of the limits at two separated sites of a row for two ordered
1096:(8.2)                                 uab (s) ≤ lab (t)      (s < t).
1104:Taking extrema proves (8.2) simultaneously.
1124:Zi = Wr (xi , xj(i) ) there. For s < r < t, (8.2) bounds the width by (Pt − Ps )(xi , xj(i) ) for every two
1150:positive width. For lab (r) < v < uab (r), by (8.2) every s < r in D passes the test and every s > r
1546:lies in the same small interval. The ordering (8.2) and the averaging 
… [6126 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:34:29</summary>

````text
<current_time_reminder>It is 2026-12-13 07:34:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:34:47</summary>

**Probing endpoint regularity**

</details>

*Tool call — 2026-12-13 07:34:48*

````text
exec
await eval(load("ep"))("cat checks/flatness.md; sed -n '4883,4948p;5600,5656p' checks/references/geodesics.txt")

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
… [27895 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:34:48</summary>

````text
<current_time_reminder>It is 2026-12-13 07:34:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:35:07</summary>

**Testing the diagonal-chart construction**

</details>

*Tool call — 2026-12-13 07:35:07*

````text
exec
await eval(load("ep"))("cat checks/shape.md | tail -75")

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

<details><summary>Context added by the Codex harness — 2026-12-13 07:35:07</summary>

````text
<current_time_reminder>It is 2026-12-13 07:35:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:35:33</summary>

**Tracing the shifted detour**

**Tracing the interface geometry**

**Testing the cone-boundary detour**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:35:57</summary>

**Choosing the cone direction**

**Selecting an extreme direction**

</details>

*Tool call — 2026-12-13 07:36:24*

````text
exec
await eval(load("epfile"))('checks/review/facet.md',`2026-12-13 07:35: NEW opportunity for proof of shape strict convexity without reliance on ABG Part V in core. Goal simplify all proofs and remove 45pp uncertain external argument. Replace local switching gain Power §4 by C1 version even for flat facet of directions. At fixed large S and large A≫1, local tests at switch z. In limit displacements of Q, P_* on scale AS before z are in cone for single support vector q: if outgoing part length ≥10S, use it and triangle equality with all earlier positions plus C1; later use long incoming. q need not be near global; may even vertical/backwards. If close to terminal choose q=global via small terminal tilt. For geometry at any fixed distance endpoint tends off chart handle by subsequence case. 
Key use differentiability: for either prefix at distance A S, displacement to z near contact v in support cone q. Any x within S times constant of z can be reached from this prefix at cost of its part to z plus q·(x−z)+o_A(S), since μ(v+δ)=μ(v)+q·δ+|δ|o_A(1) uniform. Thus all arrivals near z (incl band on B side) satisfy D(x)≤D(z)+q·(x−z)+ε S (from Q) even when B path not close, and A can pay to reach ANY point on shifted band at this cost. Also upper detour from A prefix along translated edges (A copies or fresh unused) to band. Use extreme v on cone μ(v)=q·v (normalize q·v=1), maximizing η on backward direction (left of oriented Q). Take chord z−[1,2] S v shifted left by ε S along q-normal, stays strictly B side by oriented intersections. To show side, any full Q within O(S) has all such signed incoming displacements in q cone, outgoing too. At projection q·(x−z)∼−1.5 S, all Q visits to O(S) ball lie to right, generic crossing from η very negative to band has net 1 by projection monotonicity on macroscopic scale. No earlier/later return visits: use S-radius segment up to last entry A' S≫S with q·(z−Q)≥cA'S, no earlier visits to small ball by local cost; incoming all positions up to A'S within cone, so projection transect endpoints can be chosen at η bounded by C S (indep of A'). Source below Q, so band strictly B by D(x)≤D(z)−cS. Use old costs for connections from AS earlier to band, fresh low weights along chord, finish O(εS) near z. All within O(A S) by local tests, m≫A S, y-shifted region A only by overhang cone. Near terminal need q=p and extremal v with positive horizontal component. Use lower x distance to start due separation. Works with diagonal time chart by extension avoiding boundary under C1 normal gap. 
Need obtain upper scales near facets & uniform differentiability sufficient for control without external Part V. Investigate.`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:36:25</summary>

````text
<current_time_reminder>It is 2026-12-13 07:36:25 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:36:31 UTC

I’ve found a possible way to reduce the paper’s dependence on the separate strict convexity proof. The idea is to approach the meeting point from farther back, where differentiability may let a path change its endpoint cheaply even along a flat face. I’ll test that argument at the strip boundaries and against the estimates used earlier in the proof.

*Tool call — 2026-12-13 07:36:31*

````text
exec
await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; cat checks/review/scope.md | head -5")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

9799422026-12-13 mathematical audit by the authoring assistant only, at user request. No second agent. Review follows manuscript-audit, cross-section format checks and ordinary source/citation tracking techniques. The build-proof-dependency-graph SKILL specifically targets approved Lean declarations and an independent reviewer, both outside this job. No claim of anchored graph, review by others or formal evidence. Lean pins strictly separate. 
Target exchange v1 Theorem A through B (R)+ response conditional implication. Frozen to research archive index b9fa79e80192219e9461c0a78385fe59813afd2e. Scope for textual checks: useful, corridors, scales, power, intrinsic, regularity, profiles, crowding, ties, response, portal, layers, encounters, marks, channels, gates, exchange. Also inspect earlier inputs only as consumed. Standing hypothesis (U), square bond weights iid, m=inf support, exp moment, atom at m below p_c if 0 and below oriented threshold if positive. C1+strict convexity from useful relies on ABG and Jacquet external statements/arguments. Primary constants uniform on slope chart. All outward marks measured on ordered initial groups and common terminal q in one-sided support window. Individual X signed, Lambda absolute. 
Use independent own mathematical derivation at weaknesses and log locators. Revisit every claim potentially used beyond scope. Rebuild serious changes as a new edition, archive hash timestamp, update GUIDE.md and push research only. For small exposition or citation corrections group into later integrated mathematical manuscript and companion errata. No silent rewrites to published PDF pairs. 
Ran cross_refs.py --unit section on original files in checks/review/<name>/; peano reran --max-cycle-len 70 --max-cycles 10000 (101). Core set only Gates cycle main-hit-main due solely to EQ (2.3) four intervals listed inside Theorem A, a definition, not consuming Theorem A. Additional earlier files excluded unless dependency uses them. 
Phases: (1) assess response Gaussian argument and Profiles; (2) Gates/Exchange and Channels mark localization; (3) Encounters, Portal conditional counting, Layers; (4) Ties and crowding; (5) Regularity and Intrinsic; (6) Power, Scales; (7) Corridors and earlier inputs, useful/ABG + literature; (8) recheck interfaces after any fixes and consolidate. Further work on law classification and consequences where valuable.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:36:31</summary>

````text
<current_time_reminder>It is 2026-12-13 07:36:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:36:57</summary>

**Selecting an adaptive chart**

**Proving norm differentiability**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:37:16</summary>

**Recording t_* limit data**

**Formulating all-slope bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:37:25</summary>

**Refining off-axis localization**

</details>

*Tool call — 2026-12-13 07:37:25*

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

<details><summary>Context added by the Codex harness — 2026-12-13 07:37:25</summary>

````text
<current_time_reminder>It is 2026-12-13 07:37:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:37:38</summary>

**Checking support equality**

</details>

*Tool call — 2026-12-13 07:37:41*

````text
exec
await eval(load("websearch"))("nodiamond",["first passage percolation diamond shape Kesten mu e1 half diagonal direction 2026 shape strict inequality","shape geodesics planar FPP corners differentiability independent weights Armstrong Bou-Rabee 2026 simplified useful flat"],{response_length:"medium"});text(JSON.stringify(load("nodiamond")).slice(0,4300))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Convex (which follows from subadditivity) implies that its boundary must fall somewhere between the diamond \(\{x=(x_1,x_2)\in\mathbb{R}^2: |x_1|+|x_2|=\mu^{-1}\}\) and the cube with side \(2\mu^{-1}\
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=73)
1 INTRODUCTION　　　　　　　　　　　　　　　　　1.2 State of the art in first passage percolation (https://arxiv.org/pdf/1404.4539#page=5)
Classification of the Limit Shape for 1+1-Dimensional FPP: Classification of the Limit Shape for 1+1-Dimensional FPPM. Haßler (https://www.researchgate.net/publication/408937091_Classification_of_the_
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/pdf/2612.00567v1#page=1)
8.4. FIRST PASSAGE PERCOLATION                                                                 25 (https://sites.math.duke.edu/~rtd/PASTA/IPSCh8.pdf#page=25)
Surviving from the tip of a cone in competing first-passage percolation (https://www.researchgate.net/publication/408622917_Surviving_from_the_tip_of_a_cone_in_competing_first-passage_percolation)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
Anomalous Geodesics in the Inhomogeneous Corner Growth Model (https://pmc.ncbi.nlm.nih.gov/articles/PMC12634732/)
A Hsu–Robbins–Erdos strong law in first-passage percolation (https://arxiv.org/pdf/1305.6260#page=8)
Differentiability of the shape function in the planar corner growth model (https://pith.science/paper/2611.33433)
Strict convexity and differentiability of the planar exponential first-passage limit shape · oai-math-revised (https://mathcommunity.github.io/oai-math-revised/papers/Strict-convexity-and-differentiab
FPP-Geodesics/docs/LEAN-STATEMENTS.md at main · nitromannitol/FPP-Geodesics · GitHub (https://github.com/nitromannitol/FPP-Geodesics/blob/main/docs/LEAN-STATEMENTS.md)
On the time constant and path length of first-passage percolation (https://www.cambridge.org/core/journals/advances-in-applied-probability/article/on-the-time-constant-and-path-length-of-firstpassage-
Strict convexity of planar first-passage shapes for absolutely continuous laws (https://hexagonmath.org/2612.00567v1)
Asymptotics of First-Passage Percolation on One-Dimensional Graphs (https://www.researchgate.net/publication/51916221_Asymptotics_of_First-Passage_Percolation_on_One-Dimensional_Graphs)
The asymptotic shape, large deviations and dynamical stability in first-passage percolation on cones (https://www.researchgate.net/publication/252517443_The_asymptotic_shape_large_deviations_and_dynam
First passage percolation (https://en.wikipedia.org/wiki/First_passage_percolation)
Percolation threshold (https://en.w
… [4674 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:37:43</summary>

````text
<current_time_reminder>It is 2026-12-13 07:37:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:38:06</summary>

**Simplifying diamond exclusion**

</details>

*Tool call — 2026-12-13 07:38:06*

````text
exec
await eval(load("ep"))("sed -n '530,803p' checks/references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

relative error at the origin is at most ϵ. The bounded-radius error divided by s tends to zero,
and the remainder in the supremum divided by s is at most Dϵ. Sending ϵ to zero proves almost-
sure convergence at the origin. Translation gives the displayed convergence in probability at each
deterministic bs . A union bound gives the same estimate for every bounded number of such roots
per scale.

                      3. A crossing between two prescribed columns
   This section fixes a direction u and proves the estimate (C): for each of the two endpoint supports
F at u, it is unlikely that a path between two prescribed columns of a strip of width of order s in
the direction u costs less than F predicts by more than εs. The section ends with the relations (G),
under the assumption of a corner at u. Sections 4–6 use (C) and (G) to exclude such a corner.
   Fix an arbitrary direction u = (1, τ ) with |τ | ≤ 1. Let x(z) = z1 , r(z) = z2 − τ z1 , m0 = µ(u),
and write a− , a+ for the left and right derivatives of ϕ(v) = µ(1, v) at τ . The endpoint supports at
u are
                               fσ (z) = m0 x(z) + aσ r(z),    σ ∈ {−, +}.
A subgradient inequality on x = 1 extends by homogeneity to x > 0, and every violation elsewhere
would give one on a segment to u in x > 0. Conversely, every support restricts to a subgradient on
x = 1.
   For F = fσ write
                                    HF (P ) = t(P ) − F (∆P )
12                            SCOTT ARMSTRONG AND AHMED BOU-RABEE


for the defect of a path P relative to F , and write Hσ = Hfσ and γ = maxi |F (ei )| > 0. For fixed
R, ε > 0 we show that, uniformly over deterministic integers i, j,
(C)            P{∃P ⊂ {|r| ≤ Rs} : x(P0 ) = i, x(Pend ) = j, HF (P ) < −εs} = o(1).
The path may go outside the longitudinal interval between its end columns.
    Identify the signs +, − with 1, −1 in coordinate formulas. The proof of (C) is by contradiction.
We find a witnessing path in one of a sequence of disjoint translated strips and join its ends p, q
to two other sites A, B ′ . Steps 2 and 3 bound the expected defects of the two joining pieces, and
Step 4 compares the joined path with the mean passage time from A to B ′ .
    Step 1. We find a witnessing path in a translated strip whose index has a geometric tail. Suppose
for a contradiction that the probability stays above π > 0 along s → ∞. Consider the translates of
the strip by lhe2 for l = 0, 1, . . ., where h = ⌈(2R + 4)s⌉. Their internal edge sets are disjoint. The
first successful index J satisfies P(J ≥ l) ≤ (1 − π)l . In that translate choose the first witnessing
path in a fixed enumeration. Its ends p, q lie on the two prescribed vertical lines.
    Step 2. We choose A, B ′ and show that each expected norm excess is at most εs/4 for large
s. For fixed M, D > 1, let A, B ′ be lattice sites with (x, r) coordinates (i − Ds, −σM s) and
(j + Ds, σM s) up to bounded rounding error. For V = p − A or B
… [18548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:38:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:38:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:38:32</summary>

**Reviewing ABG §§3–6**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:38:50</summary>

**Checking strip-free comparisons**

**Checking terminal geometry**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:39:10</summary>

**Checking interior ≤ KS**

**Bounding translated detour cost**

**Extending Q into rectangle**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:39:29</summary>

**Choosing q-based coordinates**

**Formulating the uniform lemma**

</details>

*Tool call — 2026-12-13 07:39:34*

````text
exec
await eval(load("ep"))("sed -n '64,248p' support.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

\vspace{-1em}

\noindent We propose a proof of the upper fluctuation scale~$n^{1/3}$ under a one-sided estimate on centered second differences of the time constant. We require neither differentiability nor an upper bound on the second differences. We use the companion draft~\cite{cor} on contacts and give the rest of the proof here. For a large class of weight laws, the shape results of Armstrong and Bou-Rabee~\cite{ABG} give applications with no additional shape hypothesis, for a dense set of directions parametrized by almost every supporting normal. The argument does not give the bound in every prescribed direction.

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

\begin{thm}\label{main}
Assume~\eqref{W} and~\eqref{G}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and all~$x\ge1$,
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

The constants can depend on the law and the constants and range in~\eqref{G}. We use~$C,c_1,c_2,\ldots$ for positive constants that may change between uses, and the maximum norm for distances between lattice points.

The hypothesis~\eqref{G} includes a positive quadratic term with an~$o(v^2)$ remainder, and hence the hypothesis of~\cite{AB}, within the class~\eqref{W}. A quadratic lower supporting inequality also suffices. The two sides of the ray need not both curve. A corner is allowed by~\eqref{G}. There is no exclusion of any direction in the following consequence other than a null set of normals.

\begin{cor}\label{dense}
Suppose that the weights have an exponential moment and~$\nu(\{\Tmin\})<1/2$. For almost every unit normal to the limit shape (with respect to angular measure), the ray through the contact point of its supporting line satisfies~\eqref{G} after a lattice symmetry. In particular Theorem~\ref{main} and Theorem~\ref{tails} apply to these rays, which are dense among all ra
… [10158 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:39:34</summary>

````text
<current_time_reminder>It is 2026-12-13 07:39:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:39:37*

````text
exec
await eval(load("ep"))("sed -n '292,405p' support.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\[
 c_1 x\min\{(k^{1/3}u_i)^{10/7},k^{1/3}u_i\}.
\]
It is legitimate to take the corresponding~$v\ge1$ since~$x\to\infty$ at fixed~$k$. If at least~$d/4$ comes from~$k^{1/3}u_i\le1$, use convexity of the power~$10/7$ on at most~$C_0k$ terms. Otherwise sum the linear terms, obtaining a power~$1/3$ of~$k$. Both give a total exponent at least~$c(C_0,d) k^{1/21}x$, before adjusting for the fixed power in the joint bound.

For an upper deviation in~\eqref{fail}, concatenate~$k$ chords on the prescribed straight line with longitudinal lengths~$n/k$ up to rounding. Take the connecting paths inside balls of radius~$C n/k$ about the successive starting points. For a fixed sufficiently large~$C$, except with probability~$C k e^{-c_1 n/k}$ these restrictions do not increase the costs by Kesten's length bound and the prescribed path estimate. The restricted costs depend on independent sets of weights within each of a bounded number of classes. Thus for the finitely many thresholds just used the single chord bounds~\eqref{unit} apply, by~\eqref{pair} and~$x=o(n)$, adding the exceptional probability to each marginal. Rounding has total error~$O(k/Q)$. Equation~\eqref{sumtail} bounds the upper probability by~$o(e^{-x})$ on choosing~$k$ large.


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
up to its random 
… [7222 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:39:37</summary>

````text
<current_time_reminder>It is 2026-12-13 07:39:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:40:01</summary>

**Extending time caps**

**Using adapted coordinates**

</details>

*Tool call — 2026-12-13 07:40:10*

````text
exec
await eval(load("websearch"))("meanFPP",["FPP nonrandom fluctuation bound 2026 sqrt n subadditivity convergence average passage time Alexander log removal recent planar", "subdiffusive nonrandom fluctuations first passage 2026 mean Armstrong Bou-Rabee sqrt n"]),text(String(load("meanFPP")).split("--------------------------------------------------------------------------------").slice(0,4))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Lower bounds on non-random fluctuations in planar first passage percolation (https://arxiv.org/abs/2511.06166)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)
Lower bounds on non-random fluctuations in planar first passage percolation (https://pith.science/paper/2511.06166)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier (https://arxiv.org/abs/2604.01214)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=55)
Universal linear response of first-passage kinetics: A framework for prediction and inference (https://journals.aps.org/prresearch/abstract/10.1103/c7wy-ddrc)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier | alphaXiv (https://www.alphaxiv.org/ro/abs/2604.01214)
First-passage times for the space-fractional Fokker-Planck equation (https://journals.aps.org/pre/abstract/10.1103/mk65-8dq2)
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_36_2/aap_36_2.pdf#page=19)
Random growth models: shape and convergence rate (https://www.iamp.org/bulletins/old-bulletins/Bulletin-January2019-print.pdf#page=37)
au:Armstrong_S in:math - SciRate Search (https://scirate.com/search?q=au%3AArmstrong_S+in%3Amath)
First-passage-time properties of diffusion with a broad class of stochastic diffusion coefficients (https://journals.aps.org/pre/abstract/10.1103/w6hk-q1j7)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier (https://accelresearching.com/accel-zinc-picolinate-50mg/?_=%2Fpdf%2F2604.01214%23nLw79nwZb1b3uPkZUsgpm5M%3D#
ALEA, Lat. Am. J. Probab. Math. Stat. 15, 1–20 (2018) (https://alea.impa.br/articles/v15/15-01.pdf#page=16)
2
Mean First Passage Times of Higher-Dimensional Velocity Jump Processes (https://journals.aps.org/prl/abstract/10.1103/9hhg-2ddm)
First Passage in the Presence of Jump Rate Fluctuations: A Transition from Infinite to Finite Mean (https://www.alphaxiv.org/abs/2609.26925)
Publications · Ahmed Bou-Rabee (https://nitromannitol.github.io/publications.html)
First Passage Times in Compact Domains Exhibit Biscaling (https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.134.127101)
First Passage Time of Random Walks (https://junkaidong.github.io/physics/firstpassage/index.html)
Beyond Poisson: First-Passage Asymptotics of Renewal Shot Noise (https://journals.aps.org/prl/abstract/10.1103/bbh8-n8dt)
Probing microscopic origins of confined subdiffusion by first-passage observables (https://arxiv.org/abs/0806.3326)
["Lower bounds on non-random fluctuations in planar first passage percolation (https://arxiv.org/abs/2511.06166)\nciteturn131academia12 [wordlim: 200] Published: 1.1 years ago; Date: Sat Nov  8 23:46:40 2025\n\nThe fluctuations of the passage time in first passage percolation are of great interest. We show that the non-random f
… [7161 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:40:12</summary>

````text
<current_time_reminder>It is 2026-12-13 07:40:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:41:36*

````text
exec
await eval(load("epfile"))('checks/review/facet.md',`2026-12-13 07:40: NEW CORE SELF-CONTAINED discovery! No ABG Parts V OR I necessary for entire U (exponential useful). Preserve EY-only extension via ABG Jacquet in optional appendix if desired. 
1. Adapt Scales to NO hypothesis (U) from scratch. Make records for |t|≤1, extend pair estimates to EVERY FIXED larger bounded slope chart via reciprocal symmetry and B_A(s,t) shift. Formula R_A/B_A works even if d_t=0 on an interval, increasing strictly in ratio when positive. Swap comparability for 1/M≤t≤M uses supporting line g small u and dilation d_{1/t}(C u)≥c d_t(u) for all u: extend from small u by choosing C large for u≥u0 where d_{1/t}(Cu)≥c C u and d_t(u)≤C' u. B only O(√s), width w=O(n) (not o(n)), w≤Q²/z², Q=o(n). Subsequences t→t*, u=w/n→u*, p→p*, p* supports g at t* (u*>0 implies g affine across t* since d_{t*}(u*)=0). 
Large-x: use regular scales, α=.25−.25ρ, γ=.5+2α<1, original horizontal with |t|≤1. Full-step negative time r<−1/(20k) and final remainder r'<−1 pay arbitrarily much in reduced units by nonnegative costs if u*=0. If u*>0 then full support at any nearby t has first coeff uniformly positive (symmetric slopes |t*|<1 by reflection, or t*=±1 affine neighborhood gives q1=|q2|≥c). Hence deterministic μ−ζ≥c|negative first| by reflection, for central secant cost at finite n also q true support within O(1/n times Q) in this case. Ordinary exp(−c_k n) lower tests for finitely many polynomially many pairs, o(e^-x). More simply: choose actual support for t at all n with q1≥c by symmetry, |p−p_s|w/Q≤1, bounded cost to change from this to secant in step units. Thus use reflected gap for all sequences. Extended slopes r+2a≥a, |y|≤2/k, |u|≤C ⇒ bounded (possibly >3). Final remainder if u*=0 as original, else Q≥c z√n and all displacements of size ≤C M n have error ≤C M^γ Q B_*(v/x) by R_A≤C(A²+A√s) → B_A≤C(A² s^ρ+A√s), swapping to max component. Constant independent of M on this subsequence. 
Bounded x: choose time coordinates ℓ,j as in support §6 at limiting support; if |p*|<μ_v usual horizontal, else |p*|=μ_v=μ(e1) and q1=μ_v (if q1<μ_v use swap as support, t*≠0; for |t|≤1 this can only happen at |t*|=1 and secant p*≤g(1)/2 by symmetry unless u*>0, can use swap anyway). For q1=μ_v use diagonal c=e1,v=(-sign(p*),1), determinant one, step set ±(1,0),±(1,±1). Already handled by Corridors §9 oblique. Strict gap to new transverse, v, |p'|≤μ(v)−κ. Write Λ=det((1,t),v)>0, w'=w/Λ. New coordinates (r,Y) = original (r+ηY,Y), η=w'v1/n=O(1). Uniform coercivity for r≥0: if u→0 then η→0 and μ−ζ at transverse |Y|=4r ≥|Y| in Q units via f; extend convexity. If u* positive then w≈n and μ−ζ≥κ w'|Y|−C nr ⇒ c|Y|−C r (Q=o(n)); also ≥−C r−|Y| via supporting form with |p−p_n|w≤Q. Combine. 
Localization endpoints x=i/w' and y=(j−Γ N/Λ)/w' compact windows: for |w'(Y-X)|≤C0 n (C0 any fixed), extend original-coordinate cells by FIXED long time T>2+C0|v1|, using caps along (1,t); centers arbitrary at bounded time lengths in adapted units but original time difference h+η(Y−X) bounded by h+C0|v1|, no need to have bounded individual orig times. One cell of unit scaled transverse width on adapted face or band at 0≤r≤h covered by boundedly many small original-coordinate squares since η bounded. Added time gives orig length ≥1, bounded slope, lower |Y-X|−C_{h,C0}−C_{h,C0}v²(1+√|Y−X|). For |w'(Y-X)|>C0n use vertical gap to v to get deterministic c w'|Y−X| and sum ordinary tail, choosing C0 big depending h and fixed compact endpoint windows (for cut). Same for all subpaths. For connection back from endpoints to target tilt in adapted orientation with small Y offsets θτ use original cells as |η| bounded. Q/w→positive case necessarily usual orientation, asymmetric penalty. Thus all of Scales A with B=O(√s) NO shape. 
Scales B tube at Q=B actual use original orientation? no gap at vertical if diamond / corner, choose same adapted orientation and tube in adapted coords. Number edges O(nw), heavy middle by uniform norms all pairs and |ℓ| change gives |z|≳n. Gives R B³≥c n and C1,1/2−ε by inversion. At non-strict d_t(u)=0 set 0 upper automatically. Then C1 gives no diamond μ(1,1)<2μ_v, so |p|<μ_v on compact [-1,1]. 
2. Power bootstrap no strict. Pick q=g'(s0), |s0|≤1. uniform |q|≤μ_v−4κ, all slopes with g' near this q lie in a fixed bounded chart, can be large if near diamond but finite. t±(l) use extreme inverse bounds q±e^−l (first/last or full closed sublevel); width U is positive, bounded and nonincreasing, may have jumps, not o(1). V as supremum. For v>2U(l−L), replace continuity argument by j=inf{j∈[l0,l−L]:2U(j)≤v}, taking j'>j→j in rise and j''<j→j in upper bound. U(l0) uniformly positive. No inverse strictness needed. 
3. Geometric high-level control in Power via positive first component β>0 of every norm direction with |ζ(e)_2|≤μ_v−κ, ζ1≥0, true by reflection, compactness. No need direction converge to t. d−T≤polylog n for chords |g'(s)|≤μ_v−κ by support propagation via C1,.25 and cone membership. Pins in regime w≤Cn, area |v|≤w/(2n) has |g'−p|≤(log n)^−50. Compare to y0 central pin itself (not k+nt, displacement ≤w/4). Norm cost o(n) and all relevant supports have gap. Lower control for H_0 outside w/3 applies via B shift on bounded slopes d_0≤C_0 n, only very large displacements use strict vertical gap. Common pin proof only needs tangent slopes near central range; even polylog shifts ok. Binary tree uses only directions t± with automatic gap. 
4. Patch modification above: q single calibrated support at S scale. If depth to terminal ≥K S with K≫1 fixed enough for transversal proof then Q suffix has vertex S away. Subsequence contradiction with S→∞, λ0→0 for uniform constants: at that scale triangle equality plus C1 identifies q=gradient at outgoing limit, calibrates all incoming displacements O(A S), and via one incoming displacement also all outgoing in O(A S). Depth<K S choose q=global supporting limit via terminal comparison as previous, all within O(A
… [1982 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:41:36</summary>

````text
<current_time_reminder>It is 2026-12-13 07:41:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:41:57</summary>

**Rechecking unified scale bounds**

**Checking concentration proof**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:42:02</summary>

**Checking the chord proof**

</details>

*Tool call — 2026-12-13 07:42:03*

````text
exec
await eval(load("ep"))("cat checks/review/facet.md | head -6; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

2026-12-13 07:35: NEW opportunity for proof of shape strict convexity without reliance on ABG Part V in core. Goal simplify all proofs and remove 45pp uncertain external argument. Replace local switching gain Power §4 by C1 version even for flat facet of directions. At fixed large S and large A≫1, local tests at switch z. In limit displacements of Q, P_* on scale AS before z are in cone for single support vector q: if outgoing part length ≥10S, use it and triangle equality with all earlier positions plus C1; later use long incoming. q need not be near global; may even vertical/backwards. If close to terminal choose q=global via small terminal tilt. For geometry at any fixed distance endpoint tends off chart handle by subsequence case. 
Key use differentiability: for either prefix at distance A S, displacement to z near contact v in support cone q. Any x within S times constant of z can be reached from this prefix at cost of its part to z plus q·(x−z)+o_A(S), since μ(v+δ)=μ(v)+q·δ+|δ|o_A(1) uniform. Thus all arrivals near z (incl band on B side) satisfy D(x)≤D(z)+q·(x−z)+ε S (from Q) even when B path not close, and A can pay to reach ANY point on shifted band at this cost. Also upper detour from A prefix along translated edges (A copies or fresh unused) to band. Use extreme v on cone μ(v)=q·v (normalize q·v=1), maximizing η on backward direction (left of oriented Q). Take chord z−[1,2] S v shifted left by ε S along q-normal, stays strictly B side by oriented intersections. To show side, any full Q within O(S) has all such signed incoming displacements in q cone, outgoing too. At projection q·(x−z)∼−1.5 S, all Q visits to O(S) ball lie to right, generic crossing from η very negative to band has net 1 by projection monotonicity on macroscopic scale. No earlier/later return visits: use S-radius segment up to last entry A' S≫S with q·(z−Q)≥cA'S, no earlier visits to small ball by local cost; incoming all positions up to A'S within cone, so projection transect endpoints can be chosen at η bounded by C S (indep of A'). Source below Q, so band strictly B by D(x)≤D(z)−cS. Use old costs for connections from AS earlier to band, fresh low weights along chord, finish O(εS) near z. All within O(A S) by local tests, m≫A S, y-shifted region A only by overhang cone. Near terminal need q=p and extremal v with positive horizontal component. Use lower x distance to start due separation. Works with diagonal time chart by extension avoiding boundary under C1 normal gap. 
Need obtain upper scales near facets & uniform differentiability sufficient for control without external Part V. Investigate.
2026-12-13 07:40: NEW CORE SELF-CONTAINED discovery! No ABG Parts V OR I necessary for entire U (exponential useful). Preserve EY-only extension via ABG Jacquet in optional appendix if desired. 
1. Adapt Scales to NO hypothesis (U) from scratch. Make records for |t|≤1, extend pair estimates to EVERY FIXED larger bounded slope char
… [1603 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:03</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:07*

````text
exec
text([load("otscheck"),load("otszip"),load("pollcert"),load("otsportal"),load("otslayers"),load("otsenc"),load("otsmarks"),load("otschannels"),load("otsgates"),load("otsexchange"),load("ffpush")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async(d=load(\"otsbase\"))=>await eval(load(\"ep\"))(`python3 - <<'PY'\nimport os, json, zipfile, pathlib, hashlib\np=pathlib.Path('${d}')\nv=json.loads((p/'verified.json').read_text())\nassert v['file_count']==v['bitcoin_proof_count']>0\nq=p.with_suffix('.zip')\nwith zipfile.ZipFile(q,'w',zipfile.ZIP_DEFLATED, compresslevel=2) as z:\n for src in sorted(p.rglob('*')):\n  if src.is_file() and src.suffix!='.bak' and 'backup' not in src.parts:\n   z.write(src,arcname=src.relative_to(p.parent))\nwith zipfile.ZipFile(q) as z:\n assert z.testzip()==None\n for v in v['proofs']:\n  for suf,key in (('','sha256'),('.ots','proof_sha256')):\n   assert hashlib.sha256(z.read(p.name+'/'+v['file']+suf)).hexdigest()==v[key]\n print(q, q.stat().st_size, len(z.namelist()))\nPY`)","async(ids)=>{for(let session_id of ids)text(await tools.write_stdin({session_id,chars:'',yield_time_ms:1000,max_output_tokens:255}))}","timestamps/20261213T062625Z-portal-v1","timestamps/20261213T063442Z-layers-v1","timestamps/20261213T064350Z-encounters-v1","timestamps/20261213T065129Z-marks-v1","timestamps/20261213T065822Z-channels-v1","timestamps/20261213T071420Z-gates-v1","timestamps/20261213T072200Z-exchange-v1","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:07</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:10*

````text
exec
for (let key of ["portal","layers","enc","marks","channels","gates","exchange"])await eval(load("otscheck"))(load("ots"+key))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 8.3 seconds
Output:

{"chunk_id":"4ffb81","wall_time_seconds":1.00361486,"session_id":62388,"original_token_count":0,"output":""}
{"chunk_id":"f5984c","wall_time_seconds":1.004347553,"session_id":14730,"original_token_count":0,"output":""}
{"chunk_id":"9bfcfd","wall_time_seconds":1.001584742,"session_id":21634,"original_token_count":0,"output":""}
{"chunk_id":"e17b9d","wall_time_seconds":1.001805745,"session_id":42142,"original_token_count":0,"output":""}
{"chunk_id":"828082","wall_time_seconds":1.001703872,"session_id":53772,"original_token_count":0,"output":""}
{"chunk_id":"3b3f42","wall_time_seconds":1.00020024,"session_id":62902,"original_token_count":0,"output":""}
{"chunk_id":"682992","wall_time_seconds":1.001059318,"session_id":8683,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:18</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:18</summary>

````text
<command_sessions>running 8683 | exited; poll to collect 14730 21634 42142 53772 62388 62902</command_sessions>
````

</details>

#### Astra — 2026-12-13 07:42:23 UTC

The new argument now covers the two cases I was worried about, a flat face and a corner. It looks possible to derive the shape regularity needed for the fluctuation proof inside the paper, using the lattice symmetries and a change of strip direction. I’m treating this as provisional until I’ve checked the details in writing.

*Tool call — 2026-12-13 07:42:24*

````text
exec
await eval(load("pollcert"))([62388,14730,21634,42142,53772,62902,8683])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"0c6023","wall_time_seconds":0.000017443,"exit_code":0,"original_token_count":311,"output":"Warning: truncated output (original token count: 311)\nTotal output lines: 27\n\nGot 1 attestation(s) from https://finney.calendar.eternitywall.com\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T07:42:13+00:00\",\n \"manifest_sha2…56 tokens truncated….opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979945,\n  \"https://mempool.space/api\": 979945\n }\n}\n979939 2026-12-13T06:52:55+00:00 00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9\n"}
{"chunk_id":"58dea8","wall_time_seconds":0.000008115,"exit_code":0,"original_token_count":337,"output":"Warning: truncated output (original token count: 337)\nTotal output lines: 27\n\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://bob.btc.calendar.opentimestamps.org: Timestamped by transaction 94b3a896d4556193adb3d91339d41f4e00ed3458c70555d00c1a4c18eaf08c4b; waiting for 6 confirmations\nGot 1 attestation(s) from https://finney.calendar.eternitywall.com\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s)…82 tokens truncated…estamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979945,\n  \"https://mempool.space/api\": 979945\n }\n}\n979939 2026-12-13T06:52:55+00:00 00000000000000000000ec0b7967197f2ae9aa2165f6e8949e5f3c9808832aa9\n"}
{"chunk_id":"753327","wall_time_seconds":0.000007985,"exit_code":0,"original_token_count":337,"output":"Warning: truncated output (original token count: 337)\nTotal output lines: 27\n\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://finney.calendar.eternitywall.com\nCale
… [5521 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:24</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:24</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 07:42:27*

````text
exec
for(let key of ["portal","layers","enc"])await eval(load("otszip"))(load("ots"+key))
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

timestamps/20261213T062625Z-portal-v1.zip 306703 13

timestamps/20261213T063442Z-layers-v1.zip 329376 13

timestamps/20261213T064350Z-encounters-v1.zip 325951 13

50 versions, 19 batches, 46 direct confirmations
50 PDF and TeX pairs checked. 46 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
50 PDF and TeX pairs checked. 46 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T062625Z/SHA256SUMS.ots
 M archive/20261213T062625Z/portal.pdf.ots
 M archive/20261213T062625Z/portal.tex.ots
 M archive/20261213T062625Z/report.json
 M archive/20261213T063442Z/SHA256SUMS.ots
 M archive/20261213T063442Z/layers.pdf.ots
 M archive/20261213T063442Z/layers.tex.ots
 M archive/20261213T063442Z/report.json
 M archive/20261213T064350Z/SHA256SUMS.ots
 M archive/20261213T064350Z/encounters.pdf.ots
 M archive/20261213T064350Z/encounters.tex.ots
 M archive/20261213T064350Z/report.json
 M archive/20261213T065129Z/report.json
 M archive/20261213T065822Z/report.json
 M archive/20261213T071420Z/report.json
 M archive/20261213T072200Z/report.json
 M index.json

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:29</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:34*

````text
exec
await eval(load("ff"))('head -100 research/GUIDE.md; head -34 research/README.md; git status -sb | head -6; grep -n "span\\|partial" research/archive/20261213T062625Z/portal.tex')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

Warning: truncated output (original token count: 5244)
Total output lines: 143

# Reading guide for the planar FPP drafts

The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.

## The current lattice claim

[Exchange v1](archive/20261213T072200Z/exchange.pdf) is a proposed proof for checking. It assumes the useful-law condition below and a finite exponential moment. It claims that $g(t)=\mu(1,t)$ has a positive Hölder continuous second derivative and that the standard deviation of $T(0,z)$ has order $|z|^{1/3}$ uniformly. The key claim is Theorem B on the response to moving a group of starts. [Response](archive/20261213T055914Z/response.tex) supplies the implication from that estimate to the curvature and fluctuation bounds. The proof also depends on the earlier regularity, competition and intersection drafts. The full chain needs review.

The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange §7.1 give order-one standard deviation there. The proposed argument leaves out equality at the oriented threshold.

## Planar isotropic scalar metric

The starting point is [Armstrong and Bou-Rabee, Assumption A](https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf) in dimension two. The density is bounded above and bounded away from zero. It is local in Gaussian white noise or Poisson noise and equivariant under translations and rotations.

1. [Growth v2](archive/20261213T021053Z/growth.tex) contains the proposed upper bound. The cost is centered at the time constant times length. The claim includes a stretched exponential of order $3/2$ at scale $s^{1/3}$.
2. [Separating v2](archive/20261213T021053Z/separating.tex) uses the estimates in Growth and additionally assumes a favorable fixed crossing, denoted by (S). It proposes the matching lower variance bound. The upper bound allows a constant density.
3. [Overlap v1](archive/20261213T021053Z/overlap.tex) uses the two preceding papers. It treats two copies with the first $i$ slabs shared and subsequent slabs independent. The claim concerns a **mean over slab indices**, at each fixed $K$ and then sufficiently large slab length depending on $K$. It applies to both entrances and exits at the specified cell scale.

### Reading Growth v2 for formalization

The [pinned source](../paper/growth.tex) and [input map](../docs/INPUT-MAP.md) are separate from this research collection. The following order separate
… [11116 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:34</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:37*

````text
exec
await eval(load("ep"))("sed -n '121,166p' portal.tex; sed -n '119,156p' ties.tex; cat checks/registry.py | head -135")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
The bound also holds with the span replaced by the absolute transverse displacement for all walks.
\end{lemma}

\begin{proof}
We detail the argument for simple paths and the resulting extension below. Use time, transverse and cost units~$s,W_s,Q_s$. Fix a sufficiently large constant~$D_1$ and put~$a=D_1^{4/5}$. Start at the initial vertex and cut successively when the time displacement in absolute value reaches~$1$, the transverse displacement reaches or exceeds~$D_1$ in absolute value, the reduced cost since the previous cut reaches or goes below~$-a$, or the path ends. Every piece has reduced cost at le
… [14046 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:37</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:47*

````text
exec
text(await tools.apply_patch(String.raw`*** Begin Patch
*** Update File: /home/scott/FPP-fluctuations/research/GUIDE.md
@@
-## Planar isotropic scalar metric
+### Corrections to the archived lattice drafts
+
+The archive preserves the originally stamped files. The following corrections concern the proof text.
+
+* In [Portal v1, Lemma 2.2](archive/20261213T062625Z/portal.tex#L150), the stopping argument first gives $|P(z)|\le j(D_1+1)W_s$ for the **displacement** $z$ of the path. A single piece can visit both sides of its starting height. First use the cost inequality with displacement for simple paths and extend it to walks by loop erasure. Split a walk at the two visits realizing its transverse extremes, in traversal order. Apply the displacement estimate to the middle piece and the uniform lower bound to the two outer pieces. This gives the stated range estimate on the same event, with $3C$ in place of $C$.
+* In [Ties v1, §2, passage-time estimates, item 3](archive/20261213T052929Z/ties.tex#L141), take integer strip lengths $s\ge 2$. At length one, deleting the vertical edges on both faces leaves only horizontal bonds. The applications use large strips.
+
+## Planar isotropic scalar metric
*** End Patch`));await eval(load("ff"))("find research/archive -name ties.tex; pwd")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{}
research/archive/20261213T052836Z/ties.tex
/home/scott/FPP-fluctuations

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:48</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:51*

````text
exec
await eval(load("ff"))("sed -i s/20261213T052929Z/20261213T052836Z/g research/GUIDE.md");await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:


50 versions, 19 batches, 46 direct confirmations
50 PDF and TeX pairs checked. 46 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
50 PDF and TeX pairs checked. 46 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M archive/20261213T062625Z/SHA256SUMS.ots
 M archive/20261213T062625Z/portal.pdf.ots
 M archive/20261213T062625Z/portal.tex.ots
 M archive/20261213T062625Z/report.json
 M archive/20261213T063442Z/SHA256SUMS.ots
 M archive/20261213T063442Z/layers.pdf.ots
 M archive/20261213T063442Z/layers.tex.ots
 M archive/20261213T063442Z/report.json
 M archive/20261213T064350Z/SHA256SUMS.ots
 M archive/20261213T064350Z/encounters.pdf.ots
 M archive/20261213T064350Z/encounters.tex.ots
 M archive/20261213T064350Z/report.json
 M archive/20261213T065129Z/report.json
 M archive/20261213T065822Z/report.json
 M archive/20261213T071420Z/report.json
 M archive/20261213T072200Z/report.json
 M index.json

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:52</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:42:54*

````text
exec
await eval(load("ffpush"))("Record two corrections to the lattice proofs and verify three more Bitcoin timestamps")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.6 seconds
Output:

 research/archive/20261213T064350Z/report.json      |  38 +++++++++++----
 research/archive/20261213T065129Z/report.json      |   2 +-
 research/archive/20261213T065822Z/report.json      |   2 +-
 research/archive/20261213T071420Z/report.json      |   2 +-
 research/archive/20261213T072200Z/report.json      |   2 +-
 research/index.json                                |  51 ++++++++++++++-------
 20 files changed, 155 insertions(+), 74 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   fd41527..b7141a0  HEAD -> main
b7141a0c5d55657038062f8b5a5751003e532c82
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:42:57</summary>

````text
<current_time_reminder>It is 2026-12-13 07:42:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:43:02*

````text
exec
text(String(await tools.web__run({open:[{ref_id:"https://arxiv.org/pdf/2310.04091"}],find:[{ref_id:"https://arxiv.org/pdf/2310.04091",pattern:"Definition 1.2"},{ref_id:"https://arxiv.org/pdf/2310.04091",pattern:"Theorem 1.5"}],response_length:"medium"})).slice(0,8300))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

 (https://arxiv.org/pdf/2310.04091)
citeturn132view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 41; Source: open({"ref_id":"https://arxiv.org/pdf/2310.04091","lineno":null}); Total lines: 3117
L0@P0: arXiv:2310.04091v1 [math.PR] 6 Oct 2023
L1@P0: Geodesics cross any pattern in first-passage percolation without
L2@P0: any moment assumption and with possibly infinite passage times
L3@P0: Antonin Jacquet∗
L4@P0: Abstract
L5@P0: In first-passage percolation, one places nonnegative i.i.d. random variables (T(e)) on the edges
L6@P0: of Z
L7@P0: d
L8@P0: . A geodesic is an optimal path for the passage times T(e). Consider a local property of the
L9@P0: time environment. We call it a pattern. We investigate the number of times a geodesic crosses
--------------------------------------------------------------------------------
 (https://arxiv.org/pdf/2310.04091)
citeturn132view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 41; Source: find({"ref_id":"https://arxiv.org/pdf/2310.04091","pattern":"Definition 1.2"}); Total lines: 3117
L116@P1: reasonable conditions on P, the behavior of N P(γ) for all geodesics γ from 0 to x with kxk1 large. The
L117@P1: first step is to determine these reasonable conditions, that is why we define the notion of valid patterns.
L118@P1: Definition 1.1. Denote by {ε1, . . . , εd} the vectors of the canonical basis. An external normal unit
L119@P1: vector associated to a vertex z of the boundary of Λ is an element α of the set {±ε1, . . . , ±εd} such that
L120@P1: z + α does not belong to Λ.
L121@P1: Definition 1.2. We say that a pattern is valid if the following three conditions hold:
L122@P1-2: 2• AΛ has a positive probability,
L123@P2: • when AΛ occurs, there exists a path between the two endpoints, entirely contained in Λ, whose
L124@P2: passage time is finite,
L125@P2: • one of the following two conditions holds:
L126@P2: – the support of L is unbounded,
L127@P2: – there exist two distinct external normal unit vectors, one associated with u
L128@P2: Λ and one associated
L129@P2: with v
L130@P2: Λ.
L131@P2: Remark 1.3.
L132@P2: • The second condition is always satisfied when L(∞) = 0.
L133@P2: • The existence of the two distinct vectors in the third condition of Definition 1.2 is equivalent to the
L134@P2: fact that the endpoints of the pattern belong to two different faces. As explained in Remark 1.3 in
L135@P2: [6], a real obstruction can appear when the support of L is bounded and this third condition is not
L136@P2: satisfied.
L137@P2: 1.3 Main result and applications
L138@P2: Here is our main result. We assume that one of the following two conditions is satisfied:
L139@P2: L(∞) > 0 and L([0, ∞)) > pc,
L140@P2: or L(∞) = 0 and the support of L is unbounded.
L141@P2: (1.5)
L142@P2: Theorem 1.4. Let P = (Λ, uΛ, vΛ, AΛ) be a valid pattern, assume (1.5) and that L is useful. Then
L143@P2: there exist α >
… [5348 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:43:03</summary>

````text
<current_time_reminder>It is 2026-12-13 07:43:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:43:10*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"self-avoiding path"},{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"Proposition 5.8"},{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"length at least"}],response_length:"medium"});store("kesten",r);text(String(r).split(/\n/).filter(v=>v.match(/5\.8|Kesten|self-avoiding|length at least|Proposition 5/)).join("\n"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

citeturn133view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({"ref_id":"https://arxiv.org/pdf/1511.03262","pattern":"self-avoiding path"}); Total lines: 8357
L4322@P73: ρ = inf{T(γ) : γ is an infinite self-avoiding path from 0}.
L4323@P73: Proof. Let γn be a (self-avoiding) geodesic from 0 to ∂B(n), with γ a subsequential limit
L4332@P73: other inequality holds because each infinite self-avoiding path from 0 contains an initial
L4354@P73: surely there is no infinite self-avoiding path of edges e with τe ≤ δ, and in fact each such
L4382@P74: where m(x) = max{|σ| : σ a self-avoiding geodesic from 0 to x}.
citeturn133view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({"ref_id":"https://arxiv.org/pdf/1511.03262","pattern":"Proposition 5.8"}); Total lines: 8357
L4479@P76: Here, m(u, v) is the maximal number of edges in a self-avoiding geodesic from u to v.
L4480@P76: Last, we appeal to Kesten’s result [113, Proposition 5.8], which states that under the
L4482@P76: P (∃ self-avoiding γ starting at 0 with #γ ≥ n but with T(γ) < an) ≤ e
citeturn133view2 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({"ref_id":"https://arxiv.org/pdf/1511.03262","pattern":"length at least"}); Total lines: 8357
L4447@P75: a self-avoiding geodesic P from 0 to x which has length at least Mkxk∞. Write P1 for
L4452@P75: the portion P3 of P from u to v is a self-avoiding geodesic that has at least
L4479@P76: Here, m(u, v) is the maximal number of edges in a self-avoiding geodesic from u to v.
L4480@P76: Last, we appeal to Kesten’s result [113, Proposition 5.8], which states that under the
L4482@P76: P (∃ self-avoiding γ starting at 0 with #γ ≥ n but with T(γ) < an) ≤ e
L4488@P76: P (∃ self-avoiding γ from B(nx) to B(x, nx) with #γ ≥ n but T(γ) < an) ≤ C10n
L4495@P76: select a self-avoiding geodesic between u and v that has at least this number of edges.
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:43:11</summary>

````text
<current_time_reminder>It is 2026-12-13 07:43:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:43:18*

````text
exec
await eval(load("ep"))("cat checks/review/{useful,corridors,scales,power,intrinsic}/cites.tsv | cut -f1-5; cat checks/{lattice,peano,outward,support,aperture}-check.md | head -92")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

ID	paper	line	target	argument
useful-1	useful	94	ext.ABG	-
useful-2	useful	94	ext.J	-
useful-3	useful	122	ext.ABG	-
useful-4	useful	160	ext.J	Theorem~1.5
useful-5	useful	340	scales	-
useful-6	useful	340	power	-
useful-7	useful	340	intrinsic	-
useful-8	useful	340	regularity	-
useful-9	useful	340	intrinsic	Theorem~A
useful-10	useful	340	regularity	Theorem~A
useful-11	useful	340	intrinsic	Corollary~1.1
ID	paper	line	target	argument
corridors-1	corridors	82	lattice	-
corridors-2	corridors	82	aperture	-
corridors-3	corridors	129	lattice	-
corridors-4	corridors	141	ext.AB	-
corridors-5	corridors	141	aperture	Section~3
corridors-6	corridors	141	ext.ADH	-
corridors-7	corridors	145	ext.vBK	-
corridors-8	corridors	145	ext.Mar	-
corridors-9	corridors	149	lattice	Section~2
corridors-10	corridors	155	ext.BK	-
corridors-11	corridors	155	lattice	Section~7
corridors-12	corridors	366	lattice	Section~3
corridors-13	corridors	384	lattice	Section~4
corridors-14	corridors	384	aperture	Section~2
corridors-15	corridors	541	lattice	Proposition~3.2
corridors-16	corridors	548	lattice	Theorem~B
ID	paper	line	target	argument
scales-1	scales	66	corridors	-
scales-2	scales	82	ext.ABG	-
scales-3	scales	128	support	-
scales-4	scales	128	corridors	-
scales-5	scales	128	ext.AB	-
scales-6	scales	185	ext.AB	-
scales-7	scales	185	corridors	-
scales-8	scales	185	corridors	Section~2
scales-9	scales	314	corridors	Section~2
scales-10	scales	346	corridors	Section~2
scales-11	scales	498	corridors	Section~9
scales-12	scales	625	corridors	Section~2
ID	paper	line	target	argument
power-1	power	88	ext.ABG	-
power-2	power	110	ext.AB	-
power-3	power	110	corridors	-
power-4	power	110	scales	-
power-5	power	110	scales	Theorem~B
power-6	power	110	outward	-
power-7	power	113	scales	-
power-8	power	117	corridors	-
power-9	power	131	scales	Theorem~A and Section~2
power-10	power	146	corridors	Section~2
power-11	power	182	corridors	Sections~4--8
power-12	power	198	corridors	Section~8
power-13	power	201	corridors	-
power-14	power	205	corridors	Section~9
power-15	power	209	corridors	Section~5
power-16	power	209	corridors	Section~6
power-17	power	361	corridors	Section~9
power-18	power	671	corridors	Section~3
power-19	power	723	corridors	Sections~4--8
power-20	power	736	corridors	Section~4
power-21	power	736	corridors	Section~5
power-22	power	757	scales	Section~2
ID	paper	line	target	argument
intrinsic-1	intrinsic	99	ext.ABG	-
intrinsic-2	intrinsic	135	power	-
intrinsic-3	intrinsic	139	scales	-
intrinsic-4	intrinsic	147	power	-
intrinsic-5	intrinsic	153	ext.AB	-
intrinsic-6	intrinsic	153	peano	-
intrinsic-7	intrinsic	158	scales	Theorem~A and Section~2
intrinsic-8	intrinsic	165	scales	Theorem~B
intrinsic-9	intrinsic	165	power	Theorem~A
intrinsic-10	intrinsic	176	power	Section~3
intrinsic-11	intrinsic	180	power	Section~2
intrinsic-12	intrinsic	223	scales	Sections~4 and~6
intrinsic-13	intrinsic	266	power	-
intrinsic-14	intrinsic	273	power	Sections~3--4
intrinsic-
… [20725 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:46:25</summary>

````text
<current_time_reminder>It is 2026-12-13 07:46:25 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:46:30 UTC

I’ve pushed the audit notes and updated timestamp receipts to `main`. I’ll keep checking the proof myself, starting with the argument that could remove the last external shape assumption. Then I’ll build the lattice paper around the shortest proof that survives those checks.

*Tool call — 2026-12-13 07:46:31*

````text
exec
text([load("ep"),load("epfile"),load("ff"),load("readEP"),load("otsarchive"),load("addreg")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async p=>(await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000})).output","async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}","async(name,description,guide='',before='peano')=>{await eval(load(\"epedit\"))(\"checks/registry.py\",s=>{if(s.includes(\" ('\"+name+\"',\"))throw Error(\"already there\");return s.replace(\" ('\"+before+\"',\",\" ('\"+name+\"',\"+JSON.stringify(description)+\"),\\n ('\"+before+\"',\")});if(guide)await eval(load('ffile'))(\"GUIDE.md\",\"\\n\"+guide,\">>\");await eval(load(\"registrysync\"))()}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:46:31</summary>

````text
<current_time_reminder>It is 2026-12-13 07:46:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:46:34*

````text
exec
await eval(load("ep"))("cat checks/review/{scope,errata,facet}.md; cat checks/review/{useful,corridors,scales,power,intrinsic}/cites.tsv | cut -f1-5")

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
… [15662 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:46:34</summary>

````text
<current_time_reminder>It is 2026-12-13 07:46:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:46:36*

````text
exec
await eval(load("ep"))("ls -1 ; cat checks/review/{pressure,local}.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

aperture.pdf
aperture.tex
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
gates.pdf
gates.tex
growth.pdf
growth.tex
intrinsic.pdf
intrinsic.tex
kicks.pdf
kicks.tex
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
microscopic.pdf
microscopic.tex
outward.pdf
outward.tex
overlap.pdf
overlap.tex
peano.pdf
peano.tex
portal.pdf
portal.tex
power.pdf
power.tex
powers.pdf
powers.tex
predictions.pdf
predictions.tex
profiles.pdf
profiles.tex
regularity.pdf
regularity.tex
response.pdf
response.tex
rotations.pdf
rotations.tex
scales.pdf
scales.tex
separating.pdf
separating.tex
shears.pdf
shears.tex
support.pdf
support.tex
ties.pdf
ties.tex
timestamps
useful.pdf
useful.tex
2026-12-13 07:25. Own second pass from equations. Scope response + profiles, frozen at Exchange v1.
Direct citations, own comparison (IDs by checks/review/cites.py). No Lean status. 
- response-1,2,3 + profiles-1,2,3,4 qualitative inputs, ordinary bounds. Only need strict convexity+C1 and useful law prior. Profile citation to corridors as history only. 4-7, response regularity vs enlarged chart comparison, profiles-5:10 scale estimates rely on Intrinsic A,B, Power B + Regularity §§2-4 (Theorem A remainder not needed). R positive unique by strict convexity and d(u)~μ_v|u| at infinity. Shift reciprocal comparison at t=±1 and in [1,2] via swapping and rounding: |[s|t|]/|t|−s|<1/2 for integral s and |t|>1. r real comparisons follow d centred mass, bounded lengths compact. Shrink u_{2s} uniform gives power ratio <.5. 
- profiles-11:15 estimates adapted in situ. Coarse estimates at each dyadic scale use ordinary stretched tail and length bound. Triangle at intermediate point z on primal geodesic w.r.t. distant y forces defect μ(z)−ℓ_y(z)=O(r^.9) by supporting inequality and approximating all pairs. C1,1/4 -> support continuity at rate O(r^-.02), sums along doubled radii, inverse continuous by strict convexity. Free at endpoint local controls only needed in plane; strip at start for tilted free. Simple minimizing path cannot enter final column earlier, each site deg1. Profile simultaneous estimates fixed faces. Connecting tree height spread ∼W_s/2^j at length s/2^j: slope perturb O(u_s) except rounding, fluctuations scale ≤C 2^−.1j Q_s by slope comparison + growth; exponential union over O(2^j) edges. Uniform v exception at bounded scales direct exponential. 
- response-8:11 and esp. 12-14 use Profiles 2,3,4.2 for m≤2 n^(1+ζ)/L vs n^4 there, redo concatenation explicitly §5. L^1/64 m=O(n^(.05+ζ+.95/64))≤n^(1/12). Chord slope ≤2 uniformly as cost error o(L). Tilt averaging telescope k/M ~ n^-ζ times Q_N/Q≤C n^(ζ/2). Seam final charged lag sign computed independently, exact as given. α boundary counts 
… [9974 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:46:37</summary>

````text
<current_time_reminder>It is 2026-12-13 07:46:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:46:41*

````text
exec
await eval(load("ep"))("cat checks/{lattice,peano,outward,support,aperture}-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

# Lattice draft, own review

Frozen v1 at lattice-v1.tex, SHA in lattice-v1.sha256, structure in lattice-v1.inventory. No independent review or external distribution. First review of the claims below concerns v1, small changes addressing exposition and build made to v2. These are working assessments.

* The classical estimates used for remote endpoint tails include the Gaussian lower probability at deviations of linear size, not merely the exponential norm on page 3. Checked ADH Thm 3.13 at arXiv:1511.03262. Comparison for τ plus an indicator at level v follows from strict ordering for useful laws and Marchand off the percolation cone, checked AD Thm 4.2/Lem 9 arXiv:1105.4172. Isolated equality case is critical diagonal by Marchand, ADH arXiv 2.24. Checked DCTT Thm 1.1 survival lower bound p_N≥c N^{-1/5} in PDF p3. 
* Shape, strip approximation, and angular recursion checked including l close to n, balls near strip faces, dyadic comparisons where terminal displacement decreases, and use of upper estimate only for n≥R^.9. Slope errors sum smaller than the desired exponent for eta<min(.075,alpha). Free FPP distance geodesics exist for all endpoints under (W), and all balls are a.s. finite. Absolute tilted endpoint cost is coercive in vertical direction since |ζ2|<μ(e2). 
* The topological bound works for the pseudometric with zeros. Strict types cannot meet at vertices along preferred-source minimizing prefixes, and any prefix-tail intersection forces d(p,q) ≤|ΔD|+3h. Contact balls connected by minimizing paths. Exterior arms must be attached before truncation for witnesses at a boundary. At most one damaged edge per vertex for the old winning simple path in shift. Tilt adjustment in start cancels terminal linear change. Conditional law by prospective new iid weights read at unused predictable locations or fresh auxiliary reads. Integrability of integrated difference follows by truncation, no exchange of divergent integrals.
* Erasure at largest failed radius uses only old regularity above 2R plus a fresh filling with O(R) crossing times. Proving d(p,w)≤h implies physical distance O(R) uses larger, not smaller, dyadic tests. Stops of prefixes chosen spatially to avoid jumping over times on unbounded weights. If either source too close, direct count times c-band. When likelihood exception depends on c, this near-source estimate is simply polynomial without a small factor, clarified in v2.
* One-color modification of old labels. All arrival times computed with old weights, exploration before reading current edge; applying the change of measure to the full transcript handles old/new conditioning. Given exterior, likelihood log increments O(ε) with conditional mean ≤C ε², so failure exp(−c/(N ε²)) uniformly. On any B prefix with a changed edge (eligible label A), the endpoint reached first in the old field has new A time no later than its traversal along that prefix, even if visited second and new edge ze
… [17188 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:46:41</summary>

````text
<current_time_reminder>It is 2026-12-13 07:46:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:04*

````text
exec
await eval(load("epfile"))('checks/review/core.md',String.raw`2026-12-13 own second pass at Exchange v1. Read Intrinsic, Power, Scales, Corridors and Useful again. This text records the review of the older arguments (separately see facet.md for proposed replacements). No independent reviewer or formal checking.
- Intrinsic §§2–7. Pinning at any fixed slope displacement v and γ supports derivative shift O(1/Q). Strict transfer of competing populations as explained by gap from offers at first actual site. Clipped K integration sign ok, summation by parts exact L_a in [0,2H]. Soft penalties grow M>10 ensures tight x,y, A_n=n^(1−ξ/2) truncation, Q≤n^(.5−ξ), A_n/Q≫√nlog². Limit epigraph topology support translated open hits give positive prob for finite combos; rounding caps nonincreasing via FKG, γ∈[-1,1] via h large f(±1). FKG & BK on near-optimal zero implies independent zero events in disjoint initial intervals, local finite by Chebyshev and inability to hit singleton w.p.1, consecutive independent strips, cheap chain O√k cuts uniformly over compact, sparse dyadic variation lemma sums. Monge superadditivity D(x,z)≥D(x,y)+D(y,z) with diagonal zero, hence means near zero O(r) tested displacements to 0/±1/2. Caps enforce pinned small contradicting H²≥c r W. If B/R large then concatenating many confined central cheap crossings yields favorable event over Lm, k such steps negative covariance lower vs upper k^.1; order L after favorable C bounds, k large after L, n→∞ fixed; negative event at all n by finite rational durations and concatenations.
- Power §§2–8, functions and constants, first iteration aP<.5 works, negative cap extra strict D_A(z'), at switch Q prefix plus A new path, near terminal proof by comparing to tilted exit, side via generic signed intersections and no return. C^1,.25 derivative, widths e^{-l}, r transfer, V_q decreasing; binary tree dyadic error, can simplify by using Intrinsic clipped pin for both. Compression radius s of s^5 path, Cauchy with exponent (N/s) log s vs α=(log s)^J/s, improved b=(log h)^-200, angular errors summed m fixed.
- Scales including large x exponents invert B_*, cap M^γ, full negative spatial positive controls at time≤1/(3k) c=.1 C=12 covers r≥-a, entropy bound T_* edge length, W saturation local connectors rounding z/Q, pressure shift family derivative sign stationarity reversed and mixed cost convexity, cut trim disjoint, uniform integrability. 
- Corridors contact proof verifications see checks/corridors-check.md, disjoint K3,3 via prefix tail disjoint if distance >D+10h, cores connected, outer arcs disjoint by order, collar upper and avoidance tests independent of inner fast event, conditional redraw, first/last shortcut bypass saving contradiction, choice K,M,b. Erasure near endpoints direct integrate band, other strict prefixes stop below old square price, conditional transfer. Rational rate finite Carathéodory 5, uniform interior gap, derivative margin. All OK.
- Useful checked ABG Part I §§3-6 for replacement and Part V 8.2,9.1 for S inside, checks/references/geodesics.txt lines 4890–4944,5601–5655,540–801. Part V proof relies heavily on external ABG for parts not checked, topology. Use as optional appendix for EY only. Original law strict comparison verified via Jacquet Thm1.5 web. Current source case m=0 uses ABG. 
Potential standalone planar dyadic nonrandom bound replacing Alexander input: For any continuous plane curve γ:0→2z some s≤t have γ(t)−γ(s)=z, by odd winding along s=0 and t=1 if difference avoids z on triangle; diagonal constant. Interpolate a geodesic, pick vertices with middle displacement z+O(1); on good event any pair in C|z| ball has T≥h−C√(n log n), h=mean. Two remaining pieces add to h(z)−O(√(n log n)) by subadditivity and stationarity, giving h(2z)≥2h(z)−C√(n log n). Sum dyadic. Credit Burago/Hobby–Rice. Alongside Kesten positive lengths+Jacquet comparison circumvents further external FPP dependencies U.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:04</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:08*

````text
exec
await eval(load("ep"))("cat directions.tex; head -180 peano.tex; grep -nE '\\\\(section|subsection|begin\\{(theorem|proposition|corollary))' {lattice,peano,outward,support,aperture}.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 10793)
Total output lines: 596

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Directions with one-third fluctuations}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Directions with one-third fluctuations}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\sd}{\operatorname{sd}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}

\newcommand{\Hd}{\dim_{\mathrm H}}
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
Under the results of~\cite{use,reg}, $p$ is continuous and strictly i
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:08</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:13*

````text
exec
await eval(load("ep"))("cat corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:17*

````text
exec
await eval(load("ep"))("cat checks/{exchange,gates}-check.md; cat exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 10990)
Total output lines: 518

2026-12-13 07:21 own review, Exchange v1.
- Theorem B exactly matches Response (R) with ζ=h0/100, a<ζ/100, uniform tilt and gap. Theorem A conditional on all earlier proposed results; no independent checks requested.
- Subsets of concentric masks restrict to ≤C(1+r/s) possibilities per time interval; weighted Z tail and frequency independent of D, modified layer s=L threshold beats all polynomial union bounds. E=A∩B with A all time intervals within ±h, every arrangement, B exterior. D fixed after Z, diameter parameter after intersection tolerance, input tests η before choice of B.
- G_ext uses conditional probability of failure given outside of both holes, requires zero only with A. Current swap toggles assignments, earlier tests preserved by smaller swaps. G ⇒ J a.s. under original or after bounded-density changes. Paired assignments use translated sites, exact integer multiple of d, auxiliary/secondary fields align.
- L uses exterior conditional probability over uniform finite list. On typical original marked pair, motion via Marks global localization and repair at every E, even without intersection test at current. L + typical ⇒ T preserves marks with positive probability. Guard P only affected earlier A slices, both signs preserved. No dependence of earlier opportunities on current center data except A. 
- Uniform threshold p*>0 fixed before B. Event count geometric using density after edit per site pair. Indicator of typicality only left. w tiny so (w-1)2C_T/p*<1/2 and w^J≤n^(c1/2), choose moment exponents after B,w. Random separated list avoids spacing circularity. 
- Verified Zhang 2008 (1.11) interior variance O(1), law 1/2 weights at p>oriented, star lower bound by conditional variance valid even for nearest endpoints. 
- 12 pages, clean builds. Viewed pages 1,7,9,11. Further audit needed of inputs chain, especially Encounters, Ties, Portal/Channels, response interpolation and intrinsic.

2026-12-13 07:14 own review, Gates v1.
- Tested order and separation using exchange of prefixes and sharing an old band; common terminal required. Separate slack ξ fixed before window width b, smaller diameter slack ξ' after. Witness constants D1 at R=1 fixed before choosing D0. Compact geometry in old donor assembled walks or old competitors anchored at ±h via Lemma 3.2 and its variant. 
- Uniform G at both assignments over completions with Z in central time slices. Primary and modified layer independent Z tests explicitly required; displacement alone perturbation small. Ω costs all in units Q_r. End connections in old options use fixed modified tests via polynomial unions as required. 
- First and last box or central expanded |P|≤D+2 contacts split, adjoining original anchor ±3 bounds irrespective of remote starting price location; after four hits constants independent D. Individual box segments enforce seams. Compare partia
… [37125 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:17</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:20*

````text
exec
await eval(load("ep"))("cat gates.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 12383)
Total output lines: 428

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.07in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Matching arrival values}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Matching arrival values}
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
\newcommand{\Qz}{\mathcal Q_z}
\newcommand{\hatP}{\widehat P}
\newcommand{\eps}{\varepsilon}
\newcommand{\LL}{\mathcal L}
\newcommand{\HH}{\mathcal H}
\newcommand{\GG}{\mathcal G}
\newcommand{\BB}{\mathcal B}
\newcommand{\QQ}{\mathcal Q}
\newcommand{\Lamb}{\Lambda}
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
On the unoriented edges of the square lattice take independent nonnegative weights of common law~$\nu$ with~$\tau_*=\inf\operatorname{supp}\nu$. Assume
\begin{equation}\label{U}\tag{U}
 \E e^{b\tau_e}<\infty\ \text{for some }b>0,\qquad
 \begin{cases}
  \nu(\{0\})<p_c &\text{if }\tau_*=0,\\
  \nu(\{\tau_*\})<\vec p_c &\text{if }\tau_*>0 .
 \end{cases}
\end{eq
… [37152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:22*

````text
exec
await eval(load("ep"))("sed -n '206,314p' gates.tex; sed -n '207,273p' exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\begin{enumerate}
\item Every walk with bounded endpoint heights has reduced cost bounded below. If the time difference is at most~$v\le 1$, its lower bound can be taken to be~$-C(v+L/r)^\alpha$. Here and below a displacement is included with its prescribed zero cost if an option is used.
\item With bounded endpoints and bounded upper cost all visits and absolute subwalk costs are bounded. The transverse change between visits of time difference at most~$v\le1$ is at most~$C(v+L/r)^\alpha$.
\item For ordinary minimum costs between cuts with bounded endpoints and time difference bounded below by a fixed positive number, the absolute value is bounded. An endpoint change of size~$v\le1$ at the same time changes the value by at most~$C(v+L/r)^\alpha$. Between the cuts~$-h,h$ at equal bounded transverse coordinates there is an ordinary crossing costing at most~$C(h+L/r)^\alpha$, uniformly as~$h$ decreases with~$hr\ge L$.
\end{enumerate}
One can take~$\alpha>0$ depending only on the law. If time is restricted to an interval of unaltered layers, the estimates on that interval apply also after arbitrary changes in other layers.
\end{lemma}

\begin{proof}
Use~\cite[Lemma~3.1]{layers}, a deterministic consequence of~\eqref{Z}. Its lower bound for a subwalk with endpoints~$x,z$ in the scaled coordinates in a fixed time range, for~$l$ the physical length of a time interval of whole layers containing the piece, gives
\begin{align}
 A(\pi)&\ge c |y(z)-y(x)| Q_r/Q_l \notag\\
 &\hspace{1.5em}
 -C(1+\log(2+|y(x)|+|y(z)|))^C(1+r/l)^\gamma Q_l/Q_r ,
 \label{linear}
\end{align}
in scaled units, where~$\gamma<\rho/4$. We can use~$L\le l\le (v+2L/r)r$ when the time difference is at most~$v$. For a modified layer the proof by joining intervals is identical. If a displacement is used, split at it. To verify the first two conclusions, one can first take~$l$ comparable to~$r$ with an appropriate fixed enlargement, splitting also at a visit of maximum absolute height. The sum of the positive terms controls this maximum up to a constant by the triangle inequality, since~$d/W_r=o(1)$. The logarithmic errors can be absorbed into half that linear bound plus a constant. This gives a constant lower bound and, under the upper budget, bounded heights. In the latter case apply the same inequalities before, on and after a subwalk for its absolute cost, then~\eqref{linear} on short pieces for the motion. If the displacement occurs in a short piece, its size~$d/W_r\le C(L/r)^{2\rho}$ is absorbed. For the lower bound on short pieces without an upper budget we may assume the cost is nonpositive to obtain the height bound first. This gives the first two items by~\eqref{rat}.

The third item follows from the proof of~\cite[Theorem~A]{layers} with bounded~\eqref{Z}, and the upper cost bound of its Lemma~3.1 at length~$2hr$ for the last assertion. In that case the rounding error in physical cost is bounded and the remaining additive error in sc
… [16197 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:23</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:34*

````text
exec
await eval(load("ep"))("cat portal.tex")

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
\hypersetup{pdftitle={Counting approaches of two paths}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Counting approaches of two paths}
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
\newcommand{\Qz}{\mathcal Q_z}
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
We use the strict convexity and different
… [27155 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:35</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:44*

````text
exec
await eval(load("ep"))("cat encounters.tex")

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
\hypersetup{pdftitle={Competing paths at many scales}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Competing paths at many scales}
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
\newcommand{\Qz}{\mathcal Q_z}
\newcommand{\hatP}{\widehat P}
\newcommand{\eps}{\varepsilon}
\newcommand{\HH}{\mathcal H}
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
\begin{equation}\label{sca
… [36772 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:44</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:50*

````text
exec
await eval(load("ep"))("cat marks.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:50</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:47:54*

````text
exec
await eval(load("ep"))("sed -n '245,329p' marks.tex; sed -n '154,305p' response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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

An opti
… [20985 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:47:55</summary>

````text
<current_time_reminder>It is 2026-12-13 07:47:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:48:02*

````text
exec
text([load("otsmarks"),load("otschannels"),load("otsgates"),load("otsexchange"),load("otscheck"),load("ffpush")]);await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; echo; curl -fsS https://mempool.space/api/tx/dfe3006c676c02c008044eeda2ad6ebabff6740a753302a87f5f329bf7ee8679/status; echo; head -50 checks/stamps.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

["timestamps/20261213T065129Z-marks-v1","timestamps/20261213T065822Z-channels-v1","timestamps/20261213T071420Z-gates-v1","timestamps/20261213T072200Z-exchange-v1","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}"]
979947
{"confirmed":true,"block_height":979942,"block_hash":"000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6","block_time":1797146760}
2026-12-13 02:10 Scott requested every new major version be hashed and timestamped in Bitcoin. All 24 current PDFs and corresponding TeX (20 endpoint plus 4 parent) copied under endpoint/timestamps/20261213T021053Z-current per file .ots + SHA256SUMS.ots for all including all frozen SHA files and sources; pending through all 4 calendars as of 02:12, see pending.json. Verified timestamps via official https://opentimestamps.org/ and https://github.com/opentimestamps/opentimestamps-client; installed isolated checks/ots-env, no wallet, no local node. Checks via local library reading OTS, hashing files, when available verify remote block height and exact headers against both https://blockstream.info/api and https://mempool.space/api, locally check hash, proof-of-work and OTS Merkle branch. Not full-node consensus. API reference https://github.com/Blockstream/esplora/blob/master/API.md. V8 helper await eval(load("otsarchive"))("shortlabel","file.tex file.pdf [more]") manually after every new major draft built and checked & epfreeze. Takes ~2s. await eval(load("otscheck"))(d=load("otsbase"),upgrade=true) e.g. after 15-30 min as useful, if session_id poll write_stdin. Runs ots --cache upgr
… [8173 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:03</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:03 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:48:07 UTC

I’ve checked the exchange argument again, including how it handles ties. The key distinction is between changes used to count failures and the swap used in the proof. Only the swap needs to preserve the original law. I’ll make that distinction explicit in the paper. Two more drafts now have enough Bitcoin confirmations to check their receipts.

*Tool call — 2026-12-13 07:48:08*

````text
exec
for(let p of ["otsmarks","otschannels","otsgates","otsexchange"])await eval(load("otscheck"))(load(p))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 4.8 seconds
Output:

{"chunk_id":"bf549a","wall_time_seconds":1.002026317,"session_id":34212,"original_token_count":0,"output":""}
{"chunk_id":"a28b51","wall_time_seconds":1.002024664,"session_id":39124,"original_token_count":0,"output":""}
{"chunk_id":"9e9c0a","wall_time_seconds":1.008447115,"session_id":10518,"original_token_count":0,"output":""}
{"chunk_id":"93e8cc","wall_time_seconds":1.002557171,"session_id":93574,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:13</summary>

````text
<command_sessions>running 93574 | exited; poll to collect 10518 34212 39124</command_sessions>
````

</details>

*Tool call — 2026-12-13 07:48:15*

````text
exec
text(load("pollcert")); await eval(load("pollcert"))([34212,39124,10518,93574])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(ids)=>{for(let session_id of ids)text(await tools.write_stdin({session_id,chars:'',yield_time_ms:1000,max_output_tokens:255}))}
{"chunk_id":"edfd51","wall_time_seconds":0.000010048,"exit_code":0,"original_token_count":318,"output":"Warning: truncated output (original token count: 318)\nTotal output lines: 27\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T07:48…63 tokens truncated…laxy.com\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979947,\n  \"https://mempool.space/api\": 979947\n }\n}\n979942 2026-12-13T07:26:00+00:00 000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6\n"}
{"chunk_id":"e6020b","wall_time_seconds":0.000009568,"exit_code":0,"original_token_count":318,"output":"Warning: truncated output (original token count: 318)\nTotal output lines: 27\n\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\n{\n \"checked_at_utc\": \"2026-12-13T07:48…63 tokens truncated…wall.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://alice.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979947,\n  \"https://mempool.space/api\": 979947\n }\n}\n979942 2026-12-13T07:26:00+00:00 000000000000000000015304a11e150706f32b6f390b3d80be7e5149ecb335b6\n"}
{"chunk_id":"5f9846","wall_time_seconds":0.000008957,"exit_code":0,"original_token_count":269,"output":"Warning: truncated output (original token count: 269)\nTotal output lines: 18\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCa
… [2261 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:15</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:15</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 07:48:19*

````text
exec
for(let p of ["otsmarks","otschannels"])await eval(load("otszip"))(load(p)); await eval(load("registrysync"))();await eval(load("ep"))("curl -fsS https://mempool.space/api/tx/2b9c3d3bb2f8d36f1cd825d643375d0d09ab8d3053fd33563cfdb2724c11d89f/status; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

timestamps/20261213T065129Z-marks-v1.zip 348793 13

timestamps/20261213T065822Z-channels-v1.zip 285729 13

50 versions, 19 batches, 48 direct confirmations
50 PDF and TeX pairs checked. 48 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
50 PDF and TeX pairs checked. 48 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T065129Z/SHA256SUMS.ots
 M archive/20261213T065129Z/marks.pdf.ots
 M archive/20261213T065129Z/marks.tex.ots
 M archive/20261213T065129Z/report.json
 M archive/20261213T065822Z/SHA256SUMS.ots
 M archive/20261213T065822Z/channels.pdf.ots
 M archive/20261213T065822Z/channels.tex.ots
 M archive/20261213T065822Z/report.json
 M archive/20261213T071420Z/report.json
 M archive/20261213T072200Z/report.json
 M index.json

{"confirmed":true,"block_height":979946,"block_hash":"0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd","block_time":1797147799}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:48:23*

````text
exec
await eval(load("ffpush"))("Record Bitcoin block 979942 for the comparison and crossing drafts")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.0 seconds
Output:

 research/archive/20261213T065822Z/channels.pdf.ots | Bin 875 -> 1841 bytes
 research/archive/20261213T065822Z/channels.tex.ots | Bin 840 -> 1806 bytes
 research/archive/20261213T065822Z/report.json      |  38 +++++++++++++++------
 research/archive/20261213T071420Z/report.json      |   2 +-
 research/archive/20261213T072200Z/report.json      |   2 +-
 research/index.json                                |  35 +++++++++++++------
 13 files changed, 100 insertions(+), 48 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   e691d4d..414ec61  HEAD -> main
414ec618829a0cd036791054a26cfec084ab7f64
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:26</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:48:47*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`07:42:57 UTC portal + layers + encounters anchored 979939, linked Portal and Ties corrections in GUIDE.md on main b7141a0c5d55657038062f8b5a5751003e532c82.
07:48:26 UTC marks + channels anchored 979942 confirmed, main push 414ec618829a0cd036791054a26cfec084ab7f64. Pending only otsgates and otsexchange, check at tip 979951+ (Alice tx 2b9c3d3bb2f8d36f1cd825d643375d0d09ab8d3053fd33563cfdb2724c11d89f at 979946).`)
await eval(load("epfile"))("checks/review/local.md",`2026-12-13 07:48 second adversarial pass on Gates, Exchange, Marks, Encounters, Portal. No new substantive issue found. 
- Contradictions at wrong sign in ± layer mark use continuation estimate |H(w+d)−H(w)|≤polylog Q_L from fixed prescribed tilted starts, available simultaneously. If competing prefix at same endpoint cheaper after shift, prefer old ordinary optimum at that cut then control H. Exact equality needs to include unrestricted alternative with same suffix even if later label would be ineligible; feasible because independently defined options without labels in exterior. Countably many lag exclusions harmless. 
- Encounters refresh valid for all deterministic prices with finite U. In comparison of simple constrained crossings to ordinary, simplicity includes each erased layer exit of degree one and preservation of cut heights. Portal special test lower involving upper cap to arbitrary box site requires doubled time margin. Restoring arbitrary prefix before first visit keeps all other layer copies unchanged even if visits occur through a boundary edge. 
- Exchange changes at inside tracks in sample f do not perturb outside weights of e for (e,f); property simultaneously for all shared assignments. Comparison at crossing of windows uses identical primary on ordinary pieces and secondary also through every changed assignment, via unchanged band. For original crossed cores h small cost normalization by common q including exterior constants δ, law of modifications only needs uniform menus at each interval, conditioned on fixed slots independent between intervals and two sample changes. Invariance of decision J at σ_r uses simultaneous permutation of second indices, L_s only needs exterior all other than A. Guard B previous radius for earlier A tests need not guard B itself (unchanged). Disclosure of proof status unchanged.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:47</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:48:57*

````text
exec
await eval(load("ff"))("cat research/GUIDE.md; sed -n '1,74p' research/README.md",6500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7375)
Total output lines: 176

# Reading guide for the planar FPP drafts

The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.

## The current lattice claim

[Exchange v1](archive/20261213T072200Z/exchange.pdf) is a proposed proof for checking. It assumes the useful-law condition below and a finite exponential moment. It claims that $g(t)=\mu(1,t)$ has a positive Hölder continuous second derivative and that the standard deviation of $T(0,z)$ has order $|z|^{1/3}$ uniformly. The key claim is Theorem B on the response to moving a group of starts. [Response](archive/20261213T055914Z/response.tex) supplies the implication from that estimate to the curvature and fluctuation bounds. The proof also depends on the earlier regularity, competition and intersection drafts. The full chain needs review.

The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange §7.1 give order-one standard deviation there. The proposed argument leaves out equality at the oriented threshold.

### Corrections to the archived lattice drafts

The archive preserves the originally stamped files. The following corrections concern the proof text.

* In [Portal v1, Lemma 2.2](archive/20261213T062625Z/portal.tex#L150), the stopping argument first gives $|P(z)|\le j(D_1+1)W_s$ for the **displacement** $z$ of the path. A single piece can visit both sides of its starting height. First use the cost inequality with displacement for simple paths and extend it to walks by loop erasure. Split a walk at the two visits realizing its transverse extremes, in traversal order. Apply the displacement estimate to the middle piece and the uniform lower bound to the two outer pieces. This gives the stated range estimate on the same event, with $3C$ in place of $C$.
* In [Ties v1, §2, passage-time estimates, item 3](archive/20261213T052836Z/ties.tex#L141), take integer strip lengths $s\ge 2$. At length one, deleting the vertical edges on both faces leaves only horizontal bonds. The applications use large strips.

## Planar isotropic scalar metric

The starting point is [Armstrong and Bou-Rabee, Assumption A](https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf) in dimension two. The density is bounded above and bounded away from zero. It is local in Gaussian white noise or Poisson noise and equivariant under translations and rotations.

1. [Growth v2]
… [23078 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:48:57</summary>

````text
<current_time_reminder>It is 2026-12-13 07:48:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:49:02*

````text
exec
await eval(load("ep"))("sed -n '55,335p' scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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

\noindent This draft proposes an upper bound in all directions at once for planar lattice passage times. The scale in the bound is defined directly from the time constant by inverting symmetric second differences. Strict convexity suffices for the argument. In particular no power lower bound on the second differences is imposed. We also deduce that the shape has a H\"older continuous derivative of every order below~$1/2$. The fluctuation bound gives a power improvement on the diffusive scale wherever the second differences admit a power lower bound, and the one-third power in particular at a quadratic lower bound. We use the comparison of ordered starting offers proved in the companion note~\cite{cor}.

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
 \operatorname{sd}T(0,(n,nt))+\E 
… [21004 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:49:02</summary>

````text
<current_time_reminder>It is 2026-12-13 07:49:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:49:06*

````text
exec
await eval(load("ep"))("sed -n '335,680p' scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

If the cap is not reached, use the first assertion and choose~$\theta$ so small that the total deterministic loss is below~$c_0/2$. For a lower deviation by~$c_0 Q$ the sum of random deficits must then exceed~$c_0/2$. The original path certifies the positive deficits with disjoint edge sets. For example, take as a test the positive part of the largest shortfall from the claimed deterministic bound over pairs in the two specified cells, with the actual reduced cost and time difference for each pair. The deficit along the path itself has that test as an upper bound. When lower thresholds for the shortfalls along the path are imposed together, the corresponding cheap path events occur disjointly. This justifies~\eqref{sumtail}, including repeated labels. The inequality for arbitrary weight laws follows by finite boxes, monotone quantization and strict inequalities as in~\cite[Section~2]{cor}.

If the cap is reached, let~$(r',y')$ be the displacement of the remainder. Then~$|r'|,|y'|\le M+2$. Summing~\eqref{positive} gives a deterministic bound of at least~$c_1 M-C_1(1-r')$
… [29159 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:49:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:49:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:49:13*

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

<details><summary>Context added by the Codex harness — 2026-12-13 07:49:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:49:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:49:18*

````text
exec
await eval(load("websearch"))("diamond1",["First passage percolation square lattice shape diamond strict axis diagonal limit shape can't be diamond theorem distributions", "site:arxiv.org first passage percolation limit shape no diamond subcritical distributions 2026 Cox Durrett"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

DOI: 10.1214/ECP.v8-1089 (https://projecteuclid.org/journals/electronic-communications-in-probability/volume-8/issue-none/Strict-Convexity-of-the-Limit-Shape-in-First-Passage-Percolation/10.1214/ECP.v
Figure 3.2: First passage percolation on the square lattice \(\mathbb{Z}^2\). Orange vertices are occupied, white vertices are vacant. In the corresponding process on \(\mathbb{R}^2\), the points of t
CHAPTER 1. INTRODUCTION                                                                 13 (https://www.mathematics.utoronto.ca/sites/www.mathematics.utoronto.ca/files/Complete%20copy%20of%20Julian%27
Kardar–Parisi–Zhang universality in first-passage percolation: the role of geodesic degeneracy (https://arxiv.org/pdf/1802.05253#page=14)
On the time constant of high dimensional first passage percolation (https://arxiv.org/abs/1601.07898)
First-passage percolation on ℤ𝑑 (https://www.math.tau.ac.il/~peledron/homepage_files/First-passage%20percolation%20mini-course%20lecture%202.pdf#page=3)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=71)
Covering monotonicity of the limit shapes of first passage percolation on crystal lattices (https://www.jstage.jst.go.jp/article/jmath/75/3/75_801/_article/-char/ja)
Shape curvatures and transversal fluctuations in the first passage percolation model (https://scixplorer.org/abs/2007math......1689Z/abstract)
Covering monotonicity of the limit shapes of first passage percolation on crystal lattices (https://pith.science/paper/2009.11679)
Shape curvatures and transversal fluctuations in the first passage percolation model (https://arxiv.org/abs/math/0701689)
Search (https://www.cambridge.org/core/search?filters%5Bkeywords%5D=first-passage+percolation)
Strict convexity and differentiability of the planar exponential first-passage limit shape (https://octoinform.axiomatic.ai/openai/firstpassage/)
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
The Squishy Grid Problem (https://drops.dagstuhl.de/storage/00lipics/lipics-vol367-socg2026/html/LIPIcs.SoCG.2026.27/LIPIcs.SoCG.2026.27.html)
Percolation of random compact diamond-shaped systems on the square lattice (https://arxiv.org/abs/2508.01320)
Lower bounds on non-random fluctuations in planar first passage percolation (https://pith.science/paper/2511.06166)
Inhomogeneous first-passage percolation (https://www.researchgate.net/publication/258566821_Inhomogeneous_first-passage_percolation)
A note on anisotropic first-passage percolation (https://www.researchgate.net/publication/254207467_A_note_on_anisotropic_first-passage_percolation)
Disjoint crossings, positive speed and deviation estimates for first passage percolation (https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/view/3490.html)
First-passage percolation on cartesian power graphs (https://scispace.com/papers/fir
… [367 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:49:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:49:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:49:44</summary>

**Checking diamond failure bounds**

**Checking adapted shear directions**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:50:08</summary>

**Adapting uniform derivative saturation**

**Checking extended slope bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:50:17</summary>

**Isolating slope-rotation decay**

</details>

*Tool call — 2026-12-13 07:50:19*

````text
exec
text(String(load("diamond1")).split("--------------------------------------------------------------------------------")[0]);await eval(load("ep"))("grep -n 'shape\\|direction\\|oriented\\|cone' checks/{flatness,lattice,shape}.md | tail -25")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

DOI: 10.1214/ECP.v8-1089 (https://projecteuclid.org/journals/electronic-communications-in-probability/volume-8/issue-none/Strict-Convexity-of-the-Limit-Shape-in-First-Passage-Percolation/10.1214/ECP.v8-1089.pdf#page=1)
citeturn134search12 [wordlim: 200] Published: 8.2 years ago; Crawled: 2 weeks ago; # STRICT CONVEXITY OF THE LIMIT SHAPE IN FIRST-PASSAGE PERCOLATION ... Keywords: Shape theorem, first-passage percolation, oriented percolation ... It has been observed by Durrett and Liggett [2] that when the edge passage time distribution \(F\) is supported by two points, the limit shape need not be strictly convex: its boundary may include nontrivial sections of hyperplanes.
DOI: 10.1214/ECP.v8-1089

*Elect. Comm. in Probab.* **8** (2003) 135–141

**ELECTRONIC COMMUNICATIONS in PROBABILITY**

# STRICT CONVEXITY OF THE LIMIT SHAPE IN FIRST-PASSAGE PERCOLATION

**STEVEN P. LALLEY**¹

*Department of Statistics, University of Chicago, Chicago IL 60637 USA*  
email: [email redacted]

*Submitted* 26 September 2003, *accepted in final form* 8 October 2003

AMS 2000 Subject classification: 60K35  
Keywords: Shape theorem, first-passage percolation, oriented percolation

### Abstract

Sufficient conditions are given for the strict convexity of the limit shape in standard first-passage percolation. These conditions involve (1) asymptotic “straightness” of the geodesics, and (2) existence of mean-zero limit distributions for the first-passage times.

## 1 Introduction

The limit shape of the infected set in standard first-passage percolation (see [5] and [7] for an introduction to the subject) is well known to be convex. It is widely believed that, with few exceptions (perhaps only when the distribution \(F\) of the passage time of an edge is supported by two points), the limit set \(\mathcal{B}\) is *strictly* convex in the sense that line segments connecting any two points of \(\mathcal{B}\) are entirely contained, except for their endpoints, in the interior of \(\mathcal{B}\). 
checks/lattice.md:8:Strict comparison Taux=τ+1(τ≥m+ε) gives μaux>μ outside equality cone by vBK (useful) + Auffinger-Damron 1105.4172 Theorem 4.2 (non-useful p_m≥oriented pc, m>0) possibly Marchand extension. Verify precise conditions. Then every geodesic contains positive fraction of such edges by simultaneous shape. Equality μ=m∥·∥1 implies no strict and under Curv must be isolated direction t=1, p=oriented pc. Need inspect. 
checks/lattice.md:12:Bad event at largest dyadic r≥ell failing fixed test X_r (free & aux shape and Kesten length around p, prescribed slab upper paths, small edge max). Determined by square p+[-Cr,Cr]^2 via truncated tests, prob exp(−c r^σ). All bigger scales good. Thus crude old upper strip costs ≤C'r on enlarged ball, and lower ≥c s to distance s≥C'r. Witness d(p,z)≤h ⇒ z physically ≤C''r away, D(z) within h. For each strict witness, stop its prefix at last crossing of radius L r about p, with L chosen so
… [19376 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:50:19</summary>

````text
<current_time_reminder>It is 2026-12-13 07:50:19 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:50:28 UTC

The audit now covers the signed comparison, the first common cut, and the step that swaps two samples. I’m checking the earlier estimates against the exact assumptions used later. The paper will separate the all-direction claim for useful laws from the flat-edge example, where a nonconstant law has bounded diagonal variance.

<details><summary>Reasoning summary — 2026-12-13 07:50:52</summary>

**Refining lattice-paper scope**

**Analyzing contact propagation**

**Checking local cone separation**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:51:12</summary>

**Examining support monotonicity**

**Testing two-sided contacts**

**Checking directional regularity**

</details>

*Tool call — 2026-12-13 07:51:14*

````text
exec
await eval(load("ep"))("cat checks/review/scope.md; wc -l *.tex; head -110 power.tex; grep -nE '\\\\(section|subsection|begin\\{(thm|prop|cor|lemma))' {power,intrinsic,profiles,regularity}.tex")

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
… [11795 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:51:14</summary>

````text
<current_time_reminder>It is 2026-12-13 07:51:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:51:18*

````text
exec
await eval(load("ep"))("sed -n '150,489p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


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

We recall two other c
… [32798 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:51:18</summary>

````text
<current_time_reminder>It is 2026-12-13 07:51:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:51:45</summary>

**Assessing adaptive crossings**

**Analyzing overhang transfer**

**Checking arrival-time conflict**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:52:00</summary>

**Exploring multiscale entropy**

</details>

*Tool call — 2026-12-13 07:52:01*

````text
exec
text(await tools.clock__curr_time({})); text(await tools.exec_command({cmd:"ls -l /home/scott/.codex/skills/{exposition-standards,statement-spine,latex-math-writing,math-figures,visual-paper,honest-publication,writing-workflow,manuscript-audit}/SKILL.md; ls -la /home/scott/FPP-exponents/endpoint/checks/review | head -40; pwd"}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"current_time":"2026-12-13 07:52:02 UTC"}
{"chunk_id":"ca1001","wall_time_seconds":0.000174065,"exit_code":0,"original_token_count":757,"output":"-rw-r-----+ 1 scott scott 11590 Nov 29 13:10 /home/scott/.codex/skills/exposition-standards/SKILL.md\n-rw-r-----+ 1 scott scott 11398 Dec  4 16:57 /home/scott/.codex/skills/honest-publication/SKILL.md\n-rw-r-----+ 1 scott scott  8593 Oct 24 19:08 /home/scott/.codex/skills/latex-math-writing/SKILL.md\n-rw-r-----+ 1 scott scott  3769 Dec  1 10:19 /home/scott/.codex/skills/manuscript-audit/SKILL.md\n-rw-r-----+ 1 scott scott  3725 Oct  7 12:50 /home/scott/.codex/skills/math-figures/SKILL.md\n-rw-r-----+ 1 scott scott 12741 Nov 29 13:10 /home/scott/.codex/skills/statement-spine/SKILL.md\n-rw-r-----+ 1 scott scott  6490 Oct  7 12:50 /home/scott/.codex/skills/visual-paper/SKILL.md\n-rw-r-----+ 1 scott scott 12561 Nov 29 13:10 /home/scott/.codex/skills/writing-workflow/SKILL.md\ntotal 244\ndrwxr-x---+ 25 scott scott  4096 Dec 13 07:47 .\ndrwxr-x---+  8 scott scott 12288 Dec 13 07:22 ..\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 aperture\n-rw-r-----+  1 scott scott   241 Dec 13 07:22 aperture-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 channels\n-rw-r-----+  1 scott scott   239 Dec 13 07:22 channels-log.txt\n-rw-r-----+  1 scott scott  1534 Dec 13 07:24 cites.py\n-rw-r-----+  1 scott scott  3966 Dec 13 07:47 core.md\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 corridors\n-rw-r-----+  1 scott scott   242 Dec 13 07:22 corridors-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 crowding\n-rw-r-----+  1 scott scott   241 Dec 13 07:22 crowding-log.txt\ndrwxr-x---+  2 scott scott  4096 Dec 13 07:24 directions\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 encounters\n-rw-r-----+  1 scott scott   243 Dec 13 07:22 encounters-log.txt\n-rw-r-----+  1 scott scott  1261 Dec 13 07:27 errata.md\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 exchange\n-rw-r-----+  1 scott scott   241 Dec 13 07:22 exchange-log.txt\n-rw-r-----+  1 scott scott 10904 Dec 13 07:41 facet.md\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 gates\n-rw-r-----+  1 scott scott   238 Dec 13 07:22 gates-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 intrinsic\n-rw-r-----+  1 scott scott   242 Dec 13 07:22 intrinsic-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 lattice\n-rw-r-----+  1 scott scott   241 Dec 13 07:22 lattice-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 layers\n-rw-r-----+  1 scott scott   238 Dec 13 07:22 layers-log.txt\n-rw-r-----+  1 scott scott  9987 Dec 13 07:48 local.md\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 marks\n-rw-r-----+  1 scott scott   238 Dec 13 07:22 marks-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 outward\n-rw-r-----+  1 scott scott   240 Dec 13 07:22 outward-log.txt\ndrwxr-x---+  3 scott scott  4096 Dec 13 07:24 peano\n-rw-r-----+  1 scott scott   371 Dec 13 07:22 peano-log.txt\ndrwxr-x---+  3 scott scott  4096
… [272 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:52:02</summary>

````text
<current_time_reminder>It is 2026-12-13 07:52:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:52:19</summary>

**Checking behavior near W**

</details>

*Tool call — 2026-12-13 07:52:20*

````text
exec
await eval(load("ep"))("sed -n '68,177p' aperture.tex; sed -n '63,134p' support.tex; tail -65 peano.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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
… [20515 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:52:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:52:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:52:39</summary>

**Simplifying local lower proof**

**Checking tilt-shift estimates**

</details>

*Tool call — 2026-12-13 07:52:40*

````text
exec
await eval(load("ep"))("sed -n '590,636p' support.tex; sed -n '918,945p' peano.tex; sed -n '364,525p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

\end{proof}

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

For each pair of cells in a step, writing~$r$ for the actual longitudinal displacement in scaled units, we use two lower bounds with random deficits.
\begin{enumerate}
\item the reduced cost using~$p_*$ is at least zero,
\item on a full piece, the reduced cost using~$p$ is at least~$c_2 R-C_2 R r$.
\end{enumerate}
Each nonnegative deficit, taken as a supremum of the requisite shortfall over possible pairs of vertices, has exponential norm at most~$C R^{3/5}$, with~$C$ independent of~$R$ for sufficiently large~$s_0$ after~$R$.

Here are the details. For cell centers with time displacement below~$-1/20$, nonnegativity suffices since~$R w_s=o(s)$ at fixed~$R$. Oth
… [26415 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:52:41</summary>

````text
<current_time_reminder>It is 2026-12-13 07:52:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:53:05</summary>

**Refining the B_z envelope**

**Designing parallel corridors**

</details>

*Tool call — 2026-12-13 07:53:09*

````text
exec
await eval(load("ep"))("grep -nE 'tail|exponential' regularity.tex | head -30; sed -n '220,260p' regularity.tex; ls checks/")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

105:These assumptions hold for every law with an exponential moment and~$\nu(\{\Tmin\})<1/2$, using the strict convexity theorem of Armstrong and Bou-Rabee~\cite[Theorem~D]{ABG}. All exponents and constants below can depend on the law. Lengths of physical displacements are Euclidean unless otherwise specified. The problem of conditional collisions is motivated by~\cite{AB1}, and the dependence on curvature by~\cite{AB2}.
174:for nonzero~$z$, the exponential length bound from a fixed vertex for self-avoiding paths of small cost per edge, and the exponential upper bound for sums on prescribed paths.
246:\section{An exponential lower tail across a strip}\label{tails}
313:When~$s/k<m_0+1$ use directly the ordinary lower tail for long displacements. In fact for all~$v\ge s/(m_0+1)$, with~$C_0$ sufficiently large, the probability of any path in question with
331:The moment bound follows from~\eqref{exp} for negative costs, and from~\eqref{prior}, \eqref{free} and the prescribed path moments on exceptions for the upper tail. Also~$\Var X_s\ge c_2 Q_s^2$ by~\eqref{neg}, \eqref{free} and~\eqref{flatmean}. Suppose~$\E X_s/Q_s\to0$ along a sequence. For each fixed integer~$k$ concatenate greedy crossings of~$k$ successive independent strips of length~$s$. The sum~$H$ of their reduced costs has the law of a sum of~$k$ independent copies of~$X_s$, by translation invariance conditionally on the previous strips. We have
401:Choose~$\epsilon_0$ small enough using~\eqref{Gmean}, \eqref{correct}, so that each summand has expectation at least~$c_2/2$. Its negative part has a uniformly bounded exponential moment, and its positive part a uniformly bounded second moment. By Taylor's inequality for the exponential, for some fixed~$\lambda,\gamma>0$,
428:We record the geometric fact needed in this and the next section. For some sufficiently large~$D_0$, except with probability smaller than any inverse power of~$n$, the path stays within distance~$C n$ of zero and every displacement along it of length at least~$(\log n)^{D_0}$, oriented in path order, has direction within~$o(1)$ of~$(1,t)/|(1,t)|$. Indeed the first assertion follows from~\eqref{ordinary} and the length bound. Impose the local free tests of~\cite[Section~3]{pow} with relative accuracy~$r^{-1/10}$ at all dyadic scales above~$(\log n)^{D_0}/10$ at all vertices of this box. The exponential bounds there give the required failure probability. At any vertex on the path the displacement to or from another vertex at distance at least~$n/3$ has norm minus support~$o(n)$ by the global cost comparison and the free lower tests on the other pieces, giving the direction by strict convexity. At smaller radii at least one side of the vertex reaches~$n/2$. Compare supporting vectors on this side at successive doubled radii using the triangle excess~$O(r^{9/10})$, then compare with displacements on the other side at comparable distances. By~\cite[Section~3]{pow} each change i
… [6651 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:53:09</summary>

````text
<current_time_reminder>It is 2026-12-13 07:53:09 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:53:28</summary>

**Deriving optimal slow tail**

**Establishing uniform moment bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:53:46</summary>

**Developing inductive Orlicz bounds**

**Establishing recursive slope bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:54:03</summary>

**Shrinking the fan**

**Defining dyadic times \(r_j\)**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:54:21</summary>

**Choosing slab parameters**

**Checking outside-tube bounds**

</details>

#### Astra — 2026-12-13 07:54:24 UTC

I found a way to strengthen the tail estimates, conditional on the earlier fluctuation and shape arguments. A family of paths can spread out from both endpoints in stages. That gives separate estimates for unusually fast and unusually slow passage times. I’ll check the exponents and the effect of a single very large edge before including them.

*Tool call — 2026-12-13 07:55:18*

````text
exec
await eval(load("epfile"))('checks/review/tails.md',String.raw`2026-12-13 07:55 NEW strong corollary for U, after full proof: two-sided KPZ tail exponents, asymmetric.
Let n horizontal, |t|≤1, nt integer, Q=n^1/3, W=n^2/3, D=T−ng(t). For 1≤x≤c n^2/3 
   c exp(−C x^1.5) ≤ P(D<−xQ) ≤ C exp(−c x^1.5)  (upper all x)
   c exp(−C x^3) ≤ P(D>xQ) ≤ C exp(−c min(x^3,xQ)) (upper all x).
For bounded law upper slow exp(−c x^3); if ν([u,∞))≥e^−C u for all u≥1 get matching minimum exponent lower for slow, via independence/event every one of edges at start high conditioned on outside T from its neighbors to target high by lower tail and FKG (force additive xQ). Uniform constants. Give all as one theorem, no false claim of universal slow cubic for exp. 
Proof. First general exponential upper mgf via tightness induction: for integer strips length s≥2 with endpoints |P(v)|≤B W_s (B fixed, t slope), costs d^{tube} restricted within D W_s of chord, face edges omitted, positive part X=(d^{tube}−ℓ_t(v))_+/Q_s. Uniform tightness from cell localization and strip costs as D→∞. For induction assume E exp(λ X_l)≤2 for l<s. Split into J fixed equal chords lengths about s/J, round nearest sites. For W_s=s^2/3 ratio, child endpoint offsets ≤B W_l for J large, nested child tubes fit in parent, for all large s. For general intrinsic Q_s powers, W_s/W_l≤C J^{1−η}, Q_l/Q_s≤C J^-ρ, likewise for large fixed J; choose J so Q_l/Q_s≤1/2 uniformly. Then X_s≤.5 sum child X_l with independent fields. Thus E exp(2λ X_s)≤2^J. Choose D so large, C0 then large, P(X_s>C0)≤2^{−J−4} uniformly (using unconditioned tightness and location by large D); Hölder splits E exp(λX_s)≤exp(λC0)+1/4≤2 for λ small, handle finitely many base lengths by deterministic connections fitting in tube, choosing D or C0 larger if necessary and λ small. s≥2 crucial. This also applies to W+G upper via uniform ψ1/2 tightness for displacement tilt small D≤s^-1/3, without any transverse offset only constant rounding, take wide Cs tube, or any |t|≤2 with exponential weight envelope A(s,t) (s^{1/3}+s^{8/15}|t−t0|^{3/5}) using balls of Cs (not strips) for dependence residue classes. For moments small additive rounding use centered physical cost T−μ of each child.
Upper negative direct by amplified BK stopping (Reg) after C² where Q_{n/k}~(n/k)^1/3. Lower negative concatenate some k ~ C x^1.5 steps direct FKG fixed near chords with negative probability uniformly positive via Intrinsic cheap, rounding O(1) absorbed and k≤cn via x≤c0 n^2/3. 
Slow upper fan in strip. Take k integer in [1,n/C0], r=n/k, a_j=floor(r/(4*2^j)) down to last J with a_j≥s0 fixed large, so s0≤a_J≤2s0+1. For i=0,...,k−1 take anchors at both cuts k a_j and n−k a_j at transverse offset nearest i a_j^{2/3}. Join toward middle from each end across each slab length k(a_j−a_{j+1}) by k equal chords of length l≈a_j. Middle slab length n−2k a_0≈2k a0 split into k almost equal integer chords of length l≈a0. All child displacements satisfy |P|≤C l^2/3. Use d^{tube} on each one with common D. For fixed slab and fixed step within it, chords across indices i have vertical separation at least c|i−i'|l^2/3−C at each time. Hence all k^2 chords in slab use independent weights within each of a bounded number of classes by grouping i by residue, face-edge omissions. Uniform exp moment + Hölder or union gives P(sum of all reduced costs in slab>C (j+1)k² a_j^1/3) ≤C exp(−c (j+1) k²), use j=0 for middle. Sum in j no factor log, total ≤C k² r^1/3. First and last portions through origin at j=J have length O(k), fixed paths within strip, all k have cost ≤C k r^1/3 except with prob ≤Ce^−c k r^1/3 by ordinary tail plus union or deterministically if bounded weights, for large C. Average over k, get P(d_n−μ>C k r^1/3)≤C exp[−c min(k²,k r^1/3)], no min bounded weights. Choose k=floor(c' x^1.5) (k r^1/3=k^2/3 n^1/3), all x≥1 to const times n^2/3 (can take c' small for any fixed upper multiple). At larger deviations >C n prescribed path, deterministic for bounded.
Slow lower free T (hence strip). k as before, l=n/k, cut into k pieces length l_i≈l. For each column layer charge ALL unrestricted paths from each small interval of width δ W_l to next cut (no restriction at end) reduced cost ≥cQ_l with probability c. Use Reg soft mean and uniform upper second moment, pass to unrestricted via profile approximation: free tilted minimizer from such interval with endpoints at incl first cut, high probability all displacements close to t (central trial O(Q_l); general lower via tilt tails); for these endpoints strip error o(Q_l) by union. Alternative free tilt lower via endcap cost. Cover [−D k W_l,D k W_l] at each initial cut by O_D(k) such intervals relative to t reference height. Use FKG for all increasing lower events even overlapping unrestricted paths: prob ≥e^−C_D k². At first hits of k+1 cuts (last actual endpoint), unless some absolute offset ≥D k W_l, all paths pay ≥c k Q_l. Add increasing event that all 0→(n,nt) walks leaving this band at ANY of those first hits cost ≥μ+c kQ_l, prob ≥1/2 uniform by cell extension at lengths n (only times between 0 and n, values at distance ≥D√(k^2/3) W_n cost excess ≥c (|Y|/W_n)² Q_n from quadratic lower; cover y in unit bands simultaneous, for |Y|≫n use ordinary). FKG leaves ≥.5 e^-C k². Take k=ceil(C x^1.5). Constants chosen independent. 
By same chamber via free lower step tails + dyadic connectors, can obtain sharp wandering upper exp(−c u^3) W and lower exp(−C u^3) via fast detour plus BK or independence. Consider further. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:55:19</summary>

````text
<current_time_reminder>It is 2026-12-13 07:55:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 07:55:22*

````text
exec
text(await tools.clock__curr_time({}));await eval(load("ep"))("cat checks/review/{directions,peano}/cites.tsv | cut -f1-5; curl -fsS https://mempool.space/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"current_time":"2026-12-13 07:55:22 UTC"}
ID	paper	line	target	argument
directions-1	directions	59	useful	-
directions-2	directions	59	regularity	-
directions-3	directions	136	ext.AB	-
directions-4	directions	136	intrinsic	Theorems~A and~B
directions-5	directions	136	regularity	Theorem~A
directions-6	directions	136	useful	-
directions-7	directions	136	ext.ABG	-
ID	paper	line	target	argument
peano-1	peano	73	ext.AB	Lemma~2.1
peano-2	peano	102	ext.AB	-
peano-3	peano	104	ext.AB	-
peano-4	peano	117	ext.RSZZ	-
peano-5	peano	117	ext.two	-
peano-6	peano	126	ext.AB	-
peano-7	peano	126	ext.ABI	-
peano-8	peano	139	ext.AB	Section~2
peano-9	peano	143	ext.ADH	-
peano-10	peano	147	ext.AB	Section~2
peano-11	peano	153	ext.vBK	-
peano-12	peano	153	ext.Mar	-
peano-13	peano	153	ext.AD	Theorem~4.2 and Lemma~9
peano-14	peano	510	ext.BK	-
peano-15	peano	662	ext.ADH	Theorem~3.13
peano-16	peano	662	ext.AB	Section~2
peano-17	peano	1178	ext.DCTT	Theorem~1.1
peano-18	peano	1191	ext.Mar	-
peano-19	peano	1191	ext.ADH	-
979948

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:55:23</summary>

````text
<current_time_reminder>It is 2026-12-13 07:55:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:55:48</summary>

**Choosing the detour point**

**Defining the corridor event**

**Replacing the original field**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:56:04</summary>

**Computing δ-dependent exponents**

**Refining lower-tail estimates**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:56:21</summary>

**Applying FKG transfer**

**Bounding corridor crossings**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:56:40</summary>

**Bounding remote-point costs**

**Formulating uniform cell bounds**

</details>

*Tool call — 2026-12-13 07:57:20*

````text
exec
await eval(load("epfile"))('checks/review/tails.md',String.raw`07:57 NEW matching transversal tail on a specified column, also upper simultaneously whole. For εn≤m≤(1−ε)n, sign + (or −), U so C², every x in [1,c n^1/3],
 P(every full-plane geodesic to (n,nt) visits column m only at P≥x W_n)≥c exp(−C x³)
 P(some geodesic reaches |P|≥x W_n)≤C exp(−c x³) 
including arbitrary geodesic choices. Upper if x larger use exp(−c min(x³,x W_n)). Novel lower proof by forcing short fast crossing in box and excluding jumps into center by upper tail sharper at short length.
Sharp cell lemma: rectangular cells in (time,P) units r,W_r=s^2/3, sides 1, centers time separation ≤B r either sign and transverse offset d W_r. Prime probability any walk between them with A < c D(d) Q_r−u Q_r bounded by C exp(−c min{(D+u)^1.5,(D+u)Q_r}) for u≥0, D(d)=min(d²,|d| r^1/3). Add two caps of time (2+B)r to fixed anchor points on center lines, so full time ∈[c r,C r], slope correction P≈d W_r. Uniform upper event for connections cost ≤C Q_r all points has probability at least .5 by dyadic connectors at fixed fractions and/or using time (B+large)r, and is decreasing, so FKG bounds original cheap-event probability by twice that of the extended chord. Its norm excess ≥c D Q_r−O(1). For |d|≤C r^1/3 bounded slopes use negative tail on length ~r; for larger |d| use ordinary lower at linear deficit or event empty when u≫D. Gives combined exponent. Can center at exact anchor times avoiding lattice n nonintegral. Upper wander follows by splitting a low cost walk at such a visit, using r=n and summing cells with d≥x; time outside [−C n,C n] excluded via ordinary length for x≤cn^1/3. Bound T−μ positive by x²Q_n small constant threshold using slow upper. For x above use direct radius by length and shape gap.
Lower wander proof: fixed δ>0 sufficiently small depending only on ε, later. Let box B at time [m−δn,m+δn] and offsets [3xW,5xW]. Require existence of central crossing between endpoints at offsets 4xW (rounded) of reduced cost ≤−H x² Q_n using only internal edges. H sufficiently large depending on ε only, point center slope t. Concatenate k=ceil(C_H δ^−1/2 x³) negative crossings on equal lengths l≈2δn/k, within D W_l of line, D fixed from negative event with high localization. l≥l0 for x≤c δ n^1/3 with c small and δ small; W_l≤C δ x^-2 W hence tube fits. Cost ≤−c k l^1/3 ≤−H x² Q, probability ≥exp(−C_H δ^−1/2 x³). Outside box any walk avoiding those edges has cost ≥μ−H x²Q/3 except with prob <.1 by fast tail. This event is independent of box. Connections from start and to end for the two prescribed anchors cost in total ≤ H x² Q/3 reduced except with prob .1 by shape upper at small slope deviations and intrinsic. This event is decreasing hence positive association with forced crossing. Union conditional probabilities: with probability ≥.8 exp(−C_H δ^−1/2 x³) every geodesic uses internal edge in box and T≤μ. If in addition one visits column m at P≤xW, split it at such a vertex and a vertex of box in path order. Use cell lemma at r=δn for middle portion, transverse displacement ≥2xW forces reduced cost ≥c x² Q/δ except with prob ≤C exp(−c x³ δ^−2) (sum over cells at P≤xW, elementary dyadic; x≤c δ n^1/3). Use cell lemma at r=n to all offsets for two complementary portions with allowed negative u=c x²/δ small coefficient, probability ≤C exp(−c x³ δ^−3/2). Sum these probabilities (polynomial factors in δ^-1 and x absorbed). Outside them cost >μ. Take δ sufficiently small AFTER H so these exceptions smaller than .4 exp(−C_H δ^−1/2 x³) uniformly, proving lower. Works for sign − as well, all geodesics including with zero loops via ordinary length to distant vertex and split. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:57:20</summary>

````text
<current_time_reminder>It is 2026-12-13 07:57:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 07:57:26 UTC

The tail calculation gives a useful distinction. For slow passage, the proposed cubic exponent holds for bounded weights. With an exponential moment, a delay at the starting vertex can dominate large deviations, so the estimate includes a second term. I also have a candidate matching bound for how far geodesics wander at a specified bulk column. Both will go through a separate proof check.

<details><summary>Reasoning summary — 2026-12-13 07:57:50</summary>

**Writing extension proof notes**

**Developing soft-price lemma**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:58:06</summary>

**Checking coalescence bounds**

**Checking two-sided bounds**

</details>

*Tool call — 2026-12-13 07:58:12*

````text
exec
await eval(load("ep"))("sed -n '292,396p' corridors.tex; sed -n '157,259p' aperture.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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
where the large integer~$K$ is fixed below. The edges internal to this set are the ones that can be replaced. We use two local certificates for this square.
\begin{itemize}
\item $\mathcal U_x$ guarantees for every pair~$u,w$ in~$B_x$ a path inside~$B_x$ in the strip with cost at most~$\mu(w-u)+C_K h$. Use this event itself, which is decreasing in the weights.
\item $\mathcal D_x$ guarantees cost at least~$\mu(w-u)-h$ for paths in the strip between all such pairs. Test this for paths in~$B(x,K'\ell)$ and exclude paths from~$B_x$ to the boundary of that square of cost below~$C'_K\ell$,
… [20532 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:58:13</summary>

````text
<current_time_reminder>It is 2026-12-13 07:58:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 07:58:40</summary>

**Checking angular tests**

**Simplifying J via tilts**

**Handling convex corners**

</details>

<details><summary>Reasoning summary — 2026-12-13 07:58:59</summary>

**Constructing geodesic barriers**

**Testing supporting normals**

**Bounding free-chain tilt sums**

</details>

*Tool call — 2026-12-13 07:59:06*

````text
exec
await eval(load("ep"))("sed -n '256,297p' aperture.tex; sed -n '335,443p' peano.tex; sed -n '260,364p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Take indices~$i_*\pm\lceil B'R\rceil$ with~$B'$ much larger than~$C'_B$, and then choose~$C_3$ large so both are in~$I$ at the centers under consideration. At the lower of these two vertices the first type must still win in the fresh field. Indeed a minimizing start for the other type would have to be on the other side of the change of preference and would therefore have to travel a vertical distance~$d_1\ge B'R/2$. Its passage time is at least
\[
 \mu(e_2)d_1-C d_1^{a_*}-C_4' R
\]
by the old tests and the bypass. The coefficient of~$d_1^{a_*}$ is independent of~$B'$ since the test radius can be a fixed multiple of~$d_1$. This costs more than the maximal decrease of~$G$ over that distance. The upper vertex has the opposite type by the same reasoning. These new witnesses are within fresh distance~$C R$ of~$p$. Thus in either case the fresh field has~$E_p(CR,c)$. Conditioning on the exterior proves~\eqref{erase} exactly as in the two-start case.

\paragraph{Regular contacts.}
Take~$l=\lceil h^B\rceil$, $B>10/\eta$ large, where~$\eta$ is from Lemma~\ref{dirs}. At a regular center with~$N-p_1<4l$, the estimates at and above~$l$ give~$|V(p)-F(p_2)|\le C l$ by the same vertical gap. Thus two such contacts have
\[
 d(p,q)\le(\mu(e_2)-c_1)|p_2-q_2|+C l
\]
by~\eqref{plan}. The free lower tests imply diameter~$C l$, as in~\cite[Section~6]{lat}. Their integrated contribution is at most~$C h l^2$.

For a regular center at distance at least~$4l$ from the terminal face use the two alternative changes of weights of~\cite[Section~5]{lat}. Explore in order of arrival from the offers, always labeling an unread edge by the strict type of its first reached endpoint before reading its weight. Dijkstra exploration is valid with the finitely many starting offers, by finiteness of passage time balls. In the annulus with radii~$l/2,3l$ use the forward tube about direction~$(1,t_0)$ of half-width~$C l^{1-\eta}$. On edges first reached by the chosen type replace the weight by its minimum with an independent sample, independently with probability~$h^2/l$. The likelihood estimate of~\cite[Lemma~5.1]{lat} only requires predictability. There are~$O(l^{2-\eta})$ specified edges. Thus, outside an event of conditional probability~$C e^{-c_1 h^{c_2}}$ given the exterior, comparison with the ordinary law costs at most a factor two.

For clarity, the old minimizing tail from~$p$ to the terminal face follows the tube between radii~$l$ and~$2l$ by~\eqref{dir}. Every specified vertex has old arrival at least~$D(p)+c_1l$ by comparison to the tail vertex at radius~$3.5l$, using the strip shape tests and~$D+V\ge U$. The arrival bound persists up to first visit, so the two witnesses and~$D(p)$ are preserved. By~\eqref{strict} and regularity the indicated tail portion has at least~$c_1 l$ edges above the weight threshold. For one of the two types the change gives, with probability at least~$1/2$ conditionally on the old field,
\[
 D'(p)+V'(p)\
… [31014 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 07:59:06</summary>

````text
<current_time_reminder>It is 2026-12-13 07:59:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:00:01*

````text
exec
await eval(load("epfile"))('checks/review/localG.md',String.raw`2026-12-13 07:59 separate appendix for all earlier W+G results. Useful U claim uniform supersedes old W+C, G if U holds. Outside U under usual W (exp, p0<pc) plus strict gap above m|·|_1 at (1,t0), (G) two-sided power cap c v²≤g(t0+v)−g0−b0v≤C |v|^{1+δ}, δ>.5. Jacquet replaced by Marchand AD Thm4.2 + Lem9 for local gap μ^+−μ. Aim:
(i) spatial flat L² bound polynomially near q0; J(h) polynomial. Use aperture §§2-3, peano §§4-5. Conditions: terminal lip perturb ≤N^-α, initial any allowed by main contacts, fixed singleton or ordered price interval. At any p regular dyadic r≥l estimates free lower/upper & + within r^a, a∈(.5,min(.6,δ)), strip upper Cr and r^.85 for width N≥r^.9, and on chord of bounded slope Cr^a log r by dyadic subdivision near endpoints until Cr^a cutoff. Terminal tilt near b0 forces initial orientation for tail p→exit with high probability. Backward propagation to radius r via r^γ, 1/δ<γ<1/a, gives r^-η by aperture Lem2.1, also full walks slack 3 from any participating source using tests at visit (both sides propagation as in Power, compare opposite to large side *longer chord vector* carefully see below). No strict convexity needed. At contact use one-color thinning l=h^B B>10/η on tail in strip h^B radius tube. Log likelihood transcript proof conditional on exterior and exception handling, count via erasure as Corridors. Thus J(h)≤C h^C. This is only new input to main upper. 
(ii) upper use support/aperture gauge z=Ax, D(t)=|t−t0| or under Peano (C) sharper D(s)=√e(|s−t0|), where e majorizes Taylor remainder and d^3, doubling as in peano, D(s)≤C|s−t0|, D(s)≤C(D(t)+|s−t|), globally define continuation comparable to distance. d_t(u)≥c u²−C D(t)² for bounded u small (under G use shift d_t≥(2/3)d_t0(u−D) for u≥5D; under Peano expand and use e(2u)≤8e(u), choose small u). Use support §§2-4 records gauge B_z(s,t)=z s^1/3+z^.7 s^{8/15} D(t)^{.6}. width w≤C(√(nQ)+nD(t)), Q/w tends zero at power rate even D≪|t−t0| by G upper and C1 at t0. D≤n^-1/18 log^C ⇒ |t−t0|≤Cn^-1/27 log^C. Thus local lip N^-α holds through bounded x perturb without asymmetric/oblique. Same MDP via support §9 variable steps yields exp(−c min(x^1.5,x n^1/3)) beyond C n D² + x n^1/3. Includes exact peano result o(n|t−t0|²), and all (G). Under equality and G only critical oriented diagonal per Marchand + ADH external, see peano §17 (constant law also impossible G). Critical 1/5 via DCTT. Supercritical on diagonal bounded sd via same proof using survival at least c>0 no need citation for bounded; can extend entire interior if classic edge speed.
(iii) NEW extension lower W+G δ=1 (two-sided quadratic at t0), incl Peano C, strict gap. Directly use Intrinsic §§3-5 + §7 cheap transfers instead of long older rigidity/records. At t_n=t0+O(n^-1/3), Q=n^1/3, W=n^2/3, use p=b0 (or true support subgradient t). Deterministic reduced shape at offset v in units W: upper C_L(h+v²/h), lower c v²/h−C_L h from G, central shape at v=0 zero if use g(t) and subtract p versus tilt. Needed linear coercivity, tightness, caps as h→0 all. At integer h→∞ upper central error C_L h^{8/15} Q by (ii) sublinear, enough. Slope γ bounded by testing displacements ±1 at unit duration, some C_L uniform, choose M>10(1+C_L) in soft. Initial truncation A_n=n^.95≫√n log² Q. p'=b0+γ/Q. No-meet and pin require loss/gain; use previous contact estimates from (i). Pin take λ=n^-1/100 so polynomial direction tests uniform, move cost vanishes. Reversed linear problems at q=p'±λ/2; optimize displaced ~c λ n chosen by G (δ=1), net gain c λ² n beats coarse errors; simultaneous polylog free-to-strip for those slopes by angular estimate from endpoints. Pin window radius n^.05 beats λ^-2 log², oscillation via mean Monge adjacent differences approximating b0 within C n^−1/4 log n (secants length n^.75 via G), as desired. Upper near-end cap direct. Powers-of-constants use strict direction bound at all S for switch B prefix band. 
IMPORTANT check our two-sided angular extension: need same-side at r and R=r^γ and also other side. For short-side outgoing displacement length r join with long incoming at length comparable r. Since long known within O(r^-η), triangle equality need imply outgoing close: μ(v)+μ(w)−μ(v+w)≤Cr^.85; w=(1,t0)+O(r^-η) calibrated. Support vector of sum small dual deficit on w -> any such dual q has difference to b0 at most C(r^−η+r^−.15)^{δ/(1+δ)} via G Fenchel cap; hence outgoing near desired by G lower, at some smaller exponent. Need only power. Likewise two-side terminal if no outgoing large. Planarity switch uses local geometry via all displacements aligned, no new facet surgery. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:00:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:00:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:00:10*

````text
exec
await eval(load("ep"))("sed -n '514,648p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

We explain the spatial superadditivity forced by~\eqref{detzero}. In each strip we have the planar inequality for increasing starting and ending locations. In particular for the limiting costs
\begin{equation}\label{monge}
 \cA_1(x,y)+\cA_1(x',y')\le\cA_1(x,y')+\cA_1(x',y)
 \qquad(x<x',\ y<y').
\end{equation}
For finite right side approximate both pairs by points of the discrete epigraphs simultaneously in a realization of closed-set convergence. Their orders are preserved. Apply the discrete inequality and the bounded lower estimates on compact sets, and pass to the limit. In detail the lower bounds hold eventually almost surely on any such realization where the limiting epigraph has a finite lower bound on the enlarged compact endpoint window. Otherwise a subsequence of points with costs tending to~$-\infty$ would give every finite cost at some limiting pair by upward closure.

Define~$D(x,y)=\cA_1(x,y+v)$ with~$v$ from Proposition~\ref{fixedzero}. Then~$D(x,x)=0$ and~$D\ge0$. By~\eqref{monge}, whenever~$x\le y\le z$ or~$x\ge y\ge z$,
\begin{equation}\label{space}
 D(x,z)\ge D(x,y)+D(y,z).
\end{equation}
Choose~$b_0$ equal to one of~$0,1/2,-1/2$ with~$d_0=|b_0-v|\ge1/4$. The expectation of~$\cA_1(0,b_0)$ is finite by testing rounded endpoints, \eqref{pair}, \eqref{normbound} and~\eqref{strip}. For example the positive upper tail bound at each fixed level passes to the epigraph cost at the limiting position by closedness on compact windows and the lower bounds, or by joint subsequences with the tight rounded costs. Write~$\sigma=\operatorname{sign}(b_0-v)$. By partitioning an interval of length~$d_0$ into steps of length~$r$ with a possible remainder and using translation invariance in~\eqref{space}, we obtain
\begin{equation}\label{small}
 \E\cA_1(x,x+v+\sigma r)\le C r\qquad (0<r<d_0/2).
\end{equation}

\begin{proof}[Conclusion of Proposition~\ref{negativeprop}]
Fix a small~$r>0$ and set~$v_0=v+4\sigma r$. Choose a positive rational~$\tau<1/4$ sufficiently small depending on~$r$ and use the pinned problem of Lemma~\ref{pin} at~$h=1+2\tau$ and center displacement~$v_0$. We claim that for a constant~$C_2$ independent of~$r$ and for all large~$n$,
\begin{equation}\label{pinclaim}
 \PP(|F_i(a)|\le C_2 r Q)\ge0.95
 \qquad(|i|\le r W,\quad |a-tN-v_0 W|\le rW).
\end{equation}

For uniformity consider any choice of these indices, taking a subsequence so that their transverse locations converge to~$x,y$. The displacement belongs to~$v+\sigma[2r,6r]$. By~\eqref{small} and Markov's inequality,~$\cA_1(x,y)\le C_3 r$ with probability at least~$0.995$, taking a fixed large~$C_3$. Use a middle strip of length~$n$, leaving caps of lengths~$\tau n$ up to rounding. By epigraph approximation and the grid phase observation there is with lower limiting probability at least~$0.995$ a pair in this strip within~$\theta\tau/8$ of the desired two transverse positions and cost at most~$(C_3+1)r$ after the additional linear
… [15612 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:03:43</summary>

````text
<current_time_reminder>It is 2026-12-13 08:03:43 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:03:47 UTC

I’m checking the last step that transfers the lower bound to a prescribed lattice endpoint. Then I’ll record the audit findings and start the unified paper, keeping the general theorem separate from results that need extra hypotheses.

*Tool call — 2026-12-13 08:03:48*

````text
exec
text([load("ep"),load("epfile"),load("ff"),load("otscheck"),load("ffpush")]);await eval(load("ep"))("cat checks/review/{scope,errata}.md; sed -n '514,648p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}"]
2026-12-13 mathematical audit by the authoring assistant only, at user request. No second agent. Review follows manuscript-audit, cross-section format checks and ordinary source/citation tracking techniques. The build-proof-dependency-graph SKILL specifically targets approved Lean declarations and an independent reviewer, both outside this job. No claim of anchored graph, review by others or formal evidence. Lean pins strictly separate. 
Target exchange v1 Theorem A through B (R)+ response conditional implication. Frozen to research archive index b9fa79e80192219e9461c0a78385fe59813afd2e. Scope for textual checks: useful, corridors, scales, power, intrinsic, regularity, profiles, crowding, ties, response, portal, layers, encounters, marks, channels, gates, exchange. Also inspect earlier inputs only as consumed. Standing hypothesis (U), square bond weights iid, m=inf support, exp mo
… [22206 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:03:48</summary>

````text
<current_time_reminder>It is 2026-12-13 08:03:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:03:51*

````text
exec
await eval(load("ep"))("cat checks/review/{localG,tails,facet}.md; cat checks/review/core.md; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 07:59 separate appendix for all earlier W+G results. Useful U claim uniform supersedes old W+C, G if U holds. Outside U under usual W (exp, p0<pc) plus strict gap above m|·|_1 at (1,t0), (G) two-sided power cap c v²≤g(t0+v)−g0−b0v≤C |v|^{1+δ}, δ>.5. Jacquet replaced by Marchand AD Thm4.2 + Lem9 for local gap μ^+−μ. Aim:
(i) spatial flat L² bound polynomially near q0; J(h) polynomial. Use aperture §§2-3, peano §§4-5. Conditions: terminal lip perturb ≤N^-α, initial any allowed by main contacts, fixed singleton or ordered price interval. At any p regular dyadic r≥l estimates free lower/upper & + within r^a, a∈(.5,min(.6,δ)), strip upper Cr and r^.85 for width N≥r^.9, and on chord of bounded slope Cr^a log r by dyadic subdivision near endpoints until Cr^a cutoff. Terminal tilt near b0 forces initial orientation for tail p→exit with high probability. Backward propagation to radius r via r^γ, 1/δ<γ<1/a, gives r^-η by aperture Lem2.1, also full walks slack 3 from any participating source using tests at visit (both sides propagation as in Power, compare opposite to large side *longer chord vector* carefully see below). No strict convexity needed. At contact use one-color thinning l=h^B B>10/η on tail in strip h^B radius tube. Log likelihood transcript proof conditional on exterior and exception handling, count via erasure as Corridors. Thus J(h)≤C h^C. This is only new input to main upper. 
(ii) upper use support/aperture gauge z=Ax, D(t)=|t−t0| or under Peano (C) sharper D(s)=√e(|s−t0|), where e majorizes Taylor remainder and d^3, doubling as in peano, D(s)≤C|s−t0|, D(s)≤C(D(t)+|s−t|), globally define continuation comparable to distance. d_t(u)≥c u²−C D(t)² for bounded u small (under G use shift d_t≥(2/3)d_t0(u−D) for u≥5D; under Peano expand and use e(2u)≤8e(u), choose small u). Use support §§2-4 records gauge B_z(s,t)=z s^1/3+z^.7 s^{8/15} D(t)^{.6}. width w≤C(√(nQ)+nD(t)), Q/w tends zero at power rate even D≪|t−t0| by G upper and C1 at t0. D≤n^-1/18 log^C ⇒ |t−t0|≤Cn^-1/27 log^C. Thus local lip N^-α holds through bounded x perturb without asymmetric/oblique. Same MDP via support §9 variable steps yields exp(−c min(x^1.5,x n^1/3)) beyond C n D² + x n^1/3. Includes exact peano result o(n|t−t0|²), and all (G). Under equality and G only critical oriented diagonal per Marchand + ADH external, see peano §17 (constant law also impossible G). Critical 1/5 via DCTT. Supercritical on diagonal bounded sd via same proof using survival at least c>0 no need citation for bounded; can extend entire interior if classic edge speed.
(iii) NEW extension lower W+G δ=1 (two-sided quadratic at t0), incl Peano C, strict gap. Directly use Intrinsic §§3-5 + §7 cheap transfers instead of long older rigidity/records. At t_n=t0+O(n^-1/3), Q=n^1/3, W=n^2/3, use p=b0 (or true support subgradient t). Deterministic reduced shape at offset v in units W: upper C_L(h+v²/h), lower c v²/h−C_L h from G, central shape at v=0 zero i
… [25189 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:03:51</summary>

````text
<current_time_reminder>It is 2026-12-13 08:03:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:03:55*

````text
exec
await eval(load("ep"))("ls; cat checks/review/{pressure,local}.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

aperture.pdf
aperture.tex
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
gates.pdf
gates.tex
growth.pdf
growth.tex
intrinsic.pdf
intrinsic.tex
kicks.pdf
kicks.tex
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
microscopic.pdf
microscopic.tex
outward.pdf
outward.tex
overlap.pdf
overlap.tex
peano.pdf
peano.tex
portal.pdf
portal.tex
power.pdf
power.tex
powers.pdf
powers.tex
predictions.pdf
predictions.tex
profiles.pdf
profiles.tex
regularity.pdf
regularity.tex
response.pdf
response.tex
rotations.pdf
rotations.tex
scales.pdf
scales.tex
separating.pdf
separating.tex
shears.pdf
shears.tex
support.pdf
support.tex
ties.pdf
ties.tex
timestamps
useful.pdf
useful.tex
2026-12-13 07:25. Own second pass from equations. Scope response + profiles, frozen at Exchange v1.
Direct citations, own comparison (IDs by checks/review/cites.py). No Lean status. 
- response-1,2,3 + profiles-1,2,3,4 qualitative inputs, ordinary bounds. Only need strict convexity+C1 and useful law prior. Profile citation to corridors as history only. 4-7, response regularity vs enlarged chart comparison, profiles-5:10 scale estimates rely on Intrinsic A,B, Power B + Regularity §§2-4 (Theorem A remainder not needed). R positive unique by strict convexity and d(u)~μ_v|u| at infinity. Shift reciprocal comparison at t=±1 and in [1,2] via swapping and rounding: |[s|t|]/|t|−s|<1/2 for integral s and |t|>1. r real comparisons follow d centred mass, bounded lengths compact. Shrink u_{2s} uniform gives power ratio <.5. 
- profiles-11:15 estimates adapted in situ. Coarse estimates at each dyadic scale use ordinary stretched tail and length bound. Triangle at intermediate point z on primal geodesic w.r.t. distant y forces defect μ(z)−ℓ_y(z)=O(r^.9) by supporting inequality and approximating all pairs. C1,1/4 -> support continuity at rate O(r^-.02), sums along doubled radii, inverse continuous by strict convexity. Free at endpoint local controls only needed in plane; strip at start for tilted free. Simple minimizing path cannot enter final column earlier, each site deg1. Profile simultaneous estimates fixed faces. Connecting tree height spread ∼W_s/2^j at length s/2^j: slope perturb O(u_s) except rounding, fluctuations scale ≤C 2^−.1j Q_s by slope comparison + growth; exponential union over O(2^j) edges. Uniform v exception at bounded scales direct exponential. 
- response-8:11 and esp. 12-14 use Profiles 2,3,4.2 for m≤2 n^(1+ζ)/L vs n^4 there, redo concatenation explicitly §5. L^1/64 m=O(n^(.05+ζ+.95/64))≤n^(1/12). Chord slope ≤2 uniformly as cost error o(L). Tilt averaging telescope k/M ~ n^-ζ times Q_N/Q≤C n^(ζ/2). Seam final charged lag sign computed independently, exact as given. α boundary counts 
… [11833 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:03:55</summary>

````text
<current_time_reminder>It is 2026-12-13 08:03:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:03:57*

````text
exec
await eval(load("ep"))("sed -n '109,366p' intrinsic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

As a result, if there is
… [27955 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:03:58</summary>

````text
<current_time_reminder>It is 2026-12-13 08:03:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:02*

````text
exec
await eval(load("ep"))("sed -n '386,516p' intrinsic.tex; cat checks/review/cites.py; wc -l *.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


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
There i
… [17034 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:02</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:10*

````text
exec
await eval(load("ff"))("cat AGENTS.md; cat research/GUIDE.md",8000)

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
`FPPVariance` `95ee324` (Armstrong and Bou-Rabee), of which the library `IsotropicVariance` is used for the continuum and, for the lattice campaign (Scott, 2026-12-13), the library `CurvatureVariance`; and, for the lattice campaign only (D-18), the package `AhlbergHoffman` @9e730be
(FPP-Geodesics, Ahlberg–Bou-Rabee–Hoffman), library `AhlbergHoffman`.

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
  state `DRAFT_SORRY` until it is sealed. These are the only permitted `sorry`. Until the first freeze the manifest 
… [21195 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:10</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:15*

````text
exec
text([load("ffile"),load("registrysync"),load("otszip"),load("epedit")]);await eval(load("ep"))("cat checks/{exchange,gates}-check.md; head -100 checks/registry.py; wc -l /home/scott/.codex/skills/{math-figures,latex-math-writing,exposition-standards,visual-paper,statement-spine,writing-workflow,manuscript-audit}/SKILL.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(file,data,how='>')=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load(\"ff\"))(\"cat \"+how+\" research/\"+file+\" <<'__DATA_END__'\\n\"+data.trimEnd().replaceAll(\"§\",\"`\")+\"\\n__DATA_END__\")}","async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async(d=load(\"otsbase\"))=>await eval(load(\"ep\"))(`python3 - <<'PY'\nimport os, json, zipfile, pathlib, hashlib\np=pathlib.Path('${d}')\nv=json.loads((p/'verified.json').read_text())\nassert v['file_count']==v['bitcoin_proof_count']>0\nq=p.with_suffix('.zip')\nwith zipfile.ZipFile(q,'w',zipfile.ZIP_DEFLATED, compresslevel=2) as z:\n for src in sorted(p.rglob('*')):\n  if src.is_file() and src.suffix!='.bak' and 'backup' not in src.parts:\n   z.write(src,arcname=src.relative_to(p.parent))\nwith zipfile.ZipFile(q) as z:\n assert z.testzip()==None\n for v in v['proofs']:\n  for suf,key in (('','sha256'),('.ots','proof_sha256')):\n   assert hashlib.sha256(z.read(p.name+'/'+v['file']+suf)).hexdigest()==v[key]\n print(q, q.stat().st_size, len(z.namelist()))\nPY`)","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
2026-12-13 07:21 own review, Exchange v1.
- Theorem B exactly matches Response (R) with ζ=h0/100, a<ζ/100, uniform tilt and gap. Theorem A conditional on all earlier proposed results; no independent checks requested.
- Subsets of concentric masks restrict to ≤C(1+r/s) possibilities per time interval; weighted Z tail and frequency independent of D, modified layer s=L threshold beats all polynomial union bounds. E=A∩B with A all time intervals within ±h, every arrangement, B exterior. D fixed after Z, diameter parameter after intersection tolerance, input tests η before choice of B.
- G_ext uses conditional probability of failure given outside of both holes, requires zero only with A. Current swap toggles assignments, earlier tests preserved by smaller swaps. G ⇒ J a.s. under original or after bounded-density changes. Paired assignments use translated sites, exact integer multiple of d, auxiliary/secondary fields align.
- L uses exterior conditional probability over uniform finite list. On typical original marked pair, motion via Marks global localization and repair at every E, even without intersection test at current. L + typical ⇒ T preserves marks with positive probability. Guard P only affected earlier A slices, both signs preserved. No dependence of earlier opportunities on current center data except A. 
- Uniform threshold p*>0 fixed before B. Event count geometric using density a
… [8431 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:15</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:20*

````text
exec
await eval(load("ep"))("cat exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 10124)
Total output lines: 501

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[hypertexnames=false,colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Exchanging the regions where paths meet}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Exchanging the regions where paths meet}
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
\newcommand{\HH}{\mathcal H}
\newcommand{\FF}{\mathcal F}
\newcommand{\LL}{\mathcal L}
\newcommand{\OO}{\mathcal O}
\newcommand{\RR}{\mathcal R}
\newcommand{\EE}{\mathcal E}
\newcommand{\CC}{\mathcal C}
\newcommand{\MM}{\mathfrak m}
\newcommand{\ZZ}{\mathcal Z}
\newcommand{\UU}{\mathcal U}
\newcommand{\TT}{\mathcal T}
\newcommand{\WW}{\mathcal W}
\newcommand{\AAa}{\mathcal A}
\title{Exchanging the regions where paths meet\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a proof of the response estimate of~\cite{resp} for useful laws with an exponential moment. It gives positive H\"older continuous curvature of the limit shape and two-sided bounds of order~$|z|^{1/3}$ for the standard deviation of passage time. The argument compares independent samples, interchanging a region where paths from two groups of starts approach one another. We give an involution for selecting the region and a weighted estimate for the exceptional cases. The proof relies on the companion research drafts, in particular on~\cite{marks,gates}. The results stated here are proposals for checking and the dependencies are essential.

\section{Results and proof strategy}\label{intro}
Take independent nonnegative weights of common law~$\nu$ on the unoriented edges of the square lat
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:20</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:27*

````text
exec
await eval(load("ep"))("sed -n '55,430p' gates.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 11696)
Total output lines: 374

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

\subsection{Two samples}

Use the data of~\cite[Sections~1--2]{marks}. We recall what we need. For a large integer~$k$ put
\[
 n=k^{20},\qquad L=k^{19},\qquad d=\lfloor W_L\rfloor,\qquad
 N=mL,\qquad n^{1+\zeta}\le N\le 3 n^{1+\zeta}.
\]
Take~$0<h_0<10^{-4}$ as there, $\zeta=h_0/100$, $0<a<\zeta/100$, and a tilt~$q$ with~$|q-p|\le 1/Q_n$ and~$q=g'(t')$ for~$|t'|\le1$. In each sample there are two problems~$J=A,B$. Use separate initial prices~$f_J(y)+(q-p)y$ and common terminal price~$-(q-p)y$ at height~$y$. The initial prices are finite on nonempty subsets of~$[-n^a W_n,n^a W_n]\cap\Z$ with all starts of~$A$ below those of~$B$ and a gap of at least~$n^{-a}W_n$. Use infinite initial prices elsewhere. Add these prices to the reduced cost~$A(\pi)$, using the letter~$A$ with an argument for costs.

Write~$D^J$ for the minimum arrival values, including initial price, and~$H$ for the minimum continuation values including terminal price. Write~$M_J$ for the full minimum and~$\Delta=M_A-M_B$. Ordinary edges have additional independent continuous secondary costs uniform on~$[1,2]$, with no secondary prices. Use lexicographic minimization when specifying both coordinates of a value. Conditions on sizes and slacks always concern primary costs. Initial sets, prices, $N$ and~$q$ may differ in the two samples. The same~$n,t$ are used throughout.

In each sample specify one
… [37152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:27</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:33*

````text
exec
await eval(load("ep"))("head -24 checks/references/geodesics.txt; head -45 ../checks/Curvature.txt; sed -n '220,281p' gates.tex; sed -n '155,210p' checks/registry.py; df -h /home/scott/FPP-exponents")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
          CURVATURE AND VARIANCE IN LATTICE FIRST-PASSAGE
                          PERCOLATION

                             SCOTT ARMSTRONG AND AHMED BOU-RABEE


       Abstract. We prove that, in first-passage percolation on Zd with d ≥ 2 and time constant µ,
                                                                       1
       the passage time T (0, x) satisfies E[exp(|T (0, x) − µ(x)|/|x| 2 (1−ε) )] ≤ C for some ε > 0 in every
       direction in which the limit shape is curved. Hence Var[T (0, x)] ≤ C|x|1−ε , which answers a question
       of Kesten in these directions. The proof adapts our argument for rotationally invariant first-passage
       percolation on Rd [AB26] to the lattice.




                                              1. Introduction
  Let d ≥ 2, and give each edge e between nearest neighbors of Zd a nonnegative random weight τe ,
independently with a common law ν. The passage time between two points x, y ∈ Zd is
                                                      X
                                      T (x, y) := inf   τe ,
                                                             π
                                                                 e∈π

where the infimum is over the nearest-neighbor paths π from x to y. Let pc (d) be the critical
probability of bond percolation on Zd .
Assumption (W). The law ν is supported in [0, ∞), ν({0}) < pc (d), and eax ν(dx) 
… [15566 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:33</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:04:49*

````text
exec
await eval(load("epfile"))("checks/review/localG.md",String.raw`2026-12-13 08:04. Transfer in §7 of Intrinsic checked for local G under gap δ=1. Use b0 in place of p and Q=n^{1/3}, W=Q². f_t(v) bounded above by C_L(1+v²), below by c v²−C_L for |v|≤aQ and outside this interval by the convex linear extension. Thus subtract γ large but fixed ok by quadratic bound. For fixed h, prior errors at h,x are ≤C v²(h^{1/3}+C_L h^{8/15}+h^{-1/15}|x|^{3/5}), summable on cells, dyadic caps. Thus γ bounded by testing ±1,h=1 only and k^{8/15}=o(k) in §5 chain; no O(√k) needed. Uniform negative event at finitely many h by contradiction for n,t_n with |t_n−t0|≤L n^-1/3. At prescribed N take n=⌊N/M⌋ so |t_N−t0|≤L n^-1/3. Remainder length ≤ max(h)n+2, upper central error C_{L,maxh} Q, uniform in M. k≫M/maxh, choose M once after list to get saving ≥Q and positive constant probability. Covers prescribed endpoint. No need sub-antidiagonal chart symmetry at local t0=±1, |b0|<μ_v by G lower and convexity.`)
await eval(load("ep"))("cat /home/scott/.codex/skills/manuscript-audit/SKILL.md; cat checks/review/errata.md; head -10 checks/{aperture,peano}-check.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


---
name: manuscript-audit
description: Audit mathematical manuscripts, formalization correspondences, substantial plans, or proof-completion work with tiered frozen snapshots, exact evidence, adversarial refutation, provenance, findings ledgers, and explicit closeout criteria. Use for a quick theorem check, a focused section audit, or a full manuscript/formalization campaign; do not use it as permission to repair findings unless the user also asks for changes.
---

# Audit Mathematical Work

Use [references/audit-methodology.md](references/audit-methodology.md) as the canonical protocol. Read it completely for a tier-2 or tier-3 audit; for a tier-1 check, read its task selector, tier table, and MUST rules before inspecting the target.

## Keep audit and repair separate

An audit request authorizes read-only inspection, evidence collection, and reporting. It does not by itself authorize edits to the manuscript, formalization, repository history, or external systems. Record proposed repairs separately and apply them only when the user asks for implementation.

## Select the smallest honest tier

Requested assurance and evidence depth take priority over object size. An explicit “focused audit,” source-correspondence audit, or refutation-backed verdict is tier 2 even for one theorem; a “quick” or “local check” is tier 1.

- Tier 1: one local theorem, statement, or claim. Record an immutable version, exact anchor text, commands or read evidence, and a bounded verdict.
- Tier 2: one lemma, section, plan, or correspondence surface. Freeze a manifest, maintain findings, and run an independent refutation pass.
- Tier 3: a full manuscript, formalization, or large campaign. Use the complete phase skeleton, ledgers, owner gates, provenance checks, sampling, and closeout report.

Do not burden a local check with campaign machinery, and do not close a campaign with local-check evidence.

## Core protocol

1. Record the permission envelope and exact audit scope.
2. Freeze the input revision and hashes before classifying findings.
3. Inventory statements, proof dependencies, sources, labels, draft markers, and normalizations mechanically before interpreting them.
4. Separate finding discovery, adversarial refutation, accepted repair, and hygiene into distinct passes.
5. Cite immutable anchor text and evidence. A line number without the frozen revision is not durable evidence.
6. Mark an unrefuted warning `UNREFUTED-TENTATIVE`; do not promote it to a reportable blocker until an independent attempt to disprove it has failed.
7. Preserve gaps, sketches, and uncertainty. Polished prose or successful compilation does not upgrade mathematical status.
8. Close only against criteria declared before the work began, and report what was not audited.

For formal Lean declarations, use `lean-statement-audit` when the task is an exact manifest-bound source correspondence check. Use `build-proof-dependency-graph` for a reviewed
… [7949 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:49</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:49 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:04:53 UTC

The endpoint transfer works with the same slope throughout. I found two corrections in the archived proofs. The stopping estimate first controls endpoint displacement, and the strip connection needs length at least two. I’ll include the repairs and the limits of my review in the audit report on `main`.

*Tool call — 2026-12-13 08:04:55*

````text
exec
await eval(load("ep"))("sed -n '139,161p' portal.tex; sed -n '136,144p' ties.tex; grep -nEi 'part v|first moment|scope' useful.tex; curl -fsS https://mempool.space/api/blocks/tip/height; cat checks/stamps.md|tail -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\end{equation}
The bound also holds with the span replaced by the absolute transverse displacement for all walks.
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

We use the disjoint occurrence inequality only for decreasing events in finite edge sets, with witnesses restricted to specified sets of path edges. As in~\cite[Section~2]{cor}, independent bits representing quantiles of the weights suffice. One may first approximate from below by finite dyadic quantiles and use non-strict upper cost thresholds, taking limits on finite families of simple paths. A strict upper bound is an increasing union of non-strict bounds.
\begin{equation}\label{explow}
 A(\pi)\ge c |P(z)|/Q_s-C v Q_s
\end{equation}
outside probability~$C e^{-c v}$ f
… [3965 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:04:55</summary>

````text
<current_time_reminder>It is 2026-12-13 08:04:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:05:53*

````text
exec
await eval(load("ffile"))("AUDIT.md",String.raw`# Self-review of the lattice argument through Exchange v1

**Verdict as of 13 December 2026.** The argument is a proposed proof. I found two incorrect assertions in intermediate estimates, described below. I found repairs that preserve the conclusions of those estimates. In the rest of the chain I did not identify a further obstruction in this pass. A mistake in any one of the interdependent estimates could change the main conclusion.

I wrote the drafts and did these checks myself, at the user's request. This is a limited author review. There has been no independent refutation pass and I did not check a formal proof. It therefore falls short of a full independent manuscript audit. The corrections below are proposed changes to the mathematics in the next edition. The archived bytes stay fixed.

## Scope and evidence

The target was Theorem A of [Exchange v1](archive/20261213T072200Z/exchange.tex) through Theorem B of the same draft. The [frozen index at b9fa79e](https://github.com/scottnarmstrong/FPP-fluctuations/blob/b9fa79e80192219e9461c0a78385fe59813afd2e/research/index.json) identifies the TeX and PDF inputs by SHA-256. The [guide](GUIDE.md) gives individual links. References below to a named paper mean its latest version at that snapshot.

The edge law is iid on square-lattice bonds, nonnegative, with a finite exponential moment. At minimum zero the atom must be smaller than the ordinary bond threshold. At a positive minimum the atom must be smaller than the oriented bond threshold. The precise target is a positive, bounded, Hölder continuous second derivative of $g(t)=\mu(1,t)$ on $[-1,1]$ and two-sided bounds of order $|z|^{1/3}$ for standard deviation in every direction.

I inventoried the TeX labels, cross-references and cited inputs, followed the implications backward from the final estimate, and then checked the most fragile interfaces again. I tested claims involving counting measures against the tagged weight, kept the two samples and the four assignments separate, and checked where a statement uses ordinary product probability, disjoint occurrence or a conditional law. For the limiting arguments I checked the order of the scale, window and tolerance limits. The reference checks were textual. In Gates, the apparent return from the proof to the statement uses the definition of the four intervals in (2.3).

## Corrections

1. **Range versus displacement.** [Portal, Lemma 2.2, line 150](archive/20261213T062625Z/portal.tex#L150) asserts $\operatorname{span}_P(\pi)\le j(D_1+1)W_s$. A piece can first go nearly to one transverse boundary and then reach the other. The stopping rule controls the displacement of its endpoints. Write $z$ for the displacement of the whole path and use $|P(z)|\le j(D_1+1)W_s$. The cost and counting estimates are unchanged. Apply the result first to simple paths and then to walks by loop erasure. On that same simultaneous event split any walk at visits to its two transverse extremes in path order. Apply the displacement estimate to the middle portion and retain the lower cost bounds for the outer portions. This gives the claimed span estimate with three times the additive constant. The change concerns the proof. The event used later still works.
2. **Degenerate strip.** [Ties, Section 2, line 141](archive/20261213T052836Z/ties.tex#L141) says “opposite strip faces at distance $s$” and allows arbitrary bounded lengths. Deleting the vertical edges on both faces makes every unequal-height pair disconnected when $s=1$. Require integer $s\ge2$ in this assertion. The deterministic paths used for the bounded lengths can then change height at an interior column. The applications take large lengths.

## Checks of the implications

| Text checked | Main point tested | What the argument needs |
|---|---|---|
| Useful, Corridors | Comparison after raising the weights on a positive part of their support. Separation of the two populations in the contact count. | Useful invokes the arguments of Armstrong and Bou-Rabee as well as Jacquet. The contact estimate integrates over the lag and includes finite intervals of offers. |
| Scales, Power | Choice of the bad length and tilt. The direction at a switch. Costs along a changed path. | The limiting profile argument is used on the selected sequences. The separation estimate charges failures of the local tests. |
| Intrinsic | Independence of hitting two separated intervals in the projection of the set of zeros. Existence of a negative value at the specified length. | Soft penalties localize the endpoints. A meeting of two optimizers has a cost in the lag integral. Finite lists of rational durations and concatenation remove the change of length. |
| Regularity, Profiles | Passage from a symmetric second difference to adjacent mass comparison, bounds on strip costs, and the pressure comparison. | The intrinsic estimates precede these steps. The Gaussian approximation is a hypothesis in Profiles and has to be produced later. |
| Crowding, Ties | Entropy for ordered arrays, disjointness of certificates, and comparison of near minimizers with independent copies. | A polynomial bound on the chance of an interval hit is needed uniformly over deterministic endpoint prices. Random outside prices are fixed before the middle is sampled. |
| Portal, Layers, Encounters | A box can be selected by the paths. The favorable comparison test must stay in the count. | The conditional second moment and the estimates on a refreshed region are needed together. A high probability at one deterministic center would be insufficient. |
| Marks | The signed contribution, its total variation, and the indicator of the first shared cut. | One needs control of *all* competing options. Equality of arrivals and continuations up to additive constants includes the secondary coordinate for selection. |
| Channels, Gates | Interchanges of pieces in unchanged bands and the cost of the wrong incoming curve. | The 
… [2541 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.0 seconds
Output:




50 versions, 19 batches, 48 direct confirmations
50 PDF and TeX pairs checked. 48 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
50 PDF and TeX pairs checked. 48 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
?? AUDIT.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:05:54</summary>

````text
<current_time_reminder>It is 2026-12-13 08:05:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:05:59*

````text
exec
await eval(load("ff"))(`python3 - <<'PY'
import re
from pathlib import Path
assert all((Path('research')/link.split('#')[0]).is_file() for link in re.findall(r'\\]\\(([^)]+)\\)',Path('research/AUDIT.md').read_text()) if '://' not in link)
PY
git status --short; git diff --check`)
await eval(load("ffpush"))("Record the lattice proof self-review through Exchange and its two corrections")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.2 seconds
Output:

 M research/GUIDE.md
 M research/README.md
?? research/AUDIT.md

 research/AUDIT.md  | 41 +++++++++++++++++++++++++++++++++++++++++
 research/GUIDE.md  |  4 ++--
 research/README.md |  2 +-
 3 files changed, 44 insertions(+), 3 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   65df0f7..cff839f  HEAD -> main
cff839fa8a9c23475a75d13084a127562f796031
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:02</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:02 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:06:06 UTC

The [self-review is on `main`](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/AUDIT.md). I found no further obstruction in that pass. The argument still needs independent scrutiny, especially where the two environments are exchanged. I’m now using the statement-spine, exposition-standards, math-figures and visual-paper skills to organize and typeset the unified paper.

*Tool call — 2026-12-13 08:06:07*

````text
exec
await eval(load("ep"))("cat /home/scott/.codex/skills/{statement-spine,exposition-standards,math-figures,visual-paper}/SKILL.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

---
name: statement-spine
description: Fix the statements of a manuscript's opening part (definitions, main theorems, principal statements, deduction, later lemmas) in natural form before any prose, on every route - against the Lean with a clause map (routes L and LS), or in audited groups with handoff contracts and a closure audit (route S) - freeze a small surface with the author's approval, and control later changes with a drift log. Load after the skeleton and architecture exist and before any section is drafted, or when a frozen statement or a later lemma must change.
---

# Statement spine

The spine is one document that fixes the statements of the opening part before any prose: the definitions the main
theorems need, the main theorems, the principal statements, the deduction of the main theorems from them, the later
lemmas that prove them, and the measured typeset size. Every section is written against it. **The paper claims nothing
its authority does not support. Route L: the Lean, with weaker or more natural forms allowed and stronger never. Route
S: nothing is trusted until a refute-first audit by another model family has audited it. Route LS: every statement
carries a support, `lean`, `audited` or `both`, and is held to it.** Statements take a natural form, not the source's
shape. **Freeze a small surface**: about 15–25 frozen exports, namely the main theorems, the principal statements and
the public definitions, never every statement ([L56](../enslopify/references/lessons-learned.md#l56)).

## When to use

- Routes L and LS: after the closure of the main theorem is computed
  ([lean-dependency-graph](../lean-dependency-graph/SKILL.md)) and the unit outlines exist
  ([coarse-graining](../coarse-graining/SKILL.md)). Route S: after the skeleton and architecture are chosen
  ([proof-skeleton](../proof-skeleton/SKILL.md)). Always before [writing-workflow](../writing-workflow/SKILL.md)
  drafts.
- When a frozen statement must change, or a later lemma is split, added or reworded.

Not for: one Lean declaration against a source (`lean-statement-audit`); style caps
([exposition-standards](../exposition-standards/SKILL.md), whose `check_shape.py` this skill uses); the general drift
protocol (`math-paper-campaign`); the published table ([honest-publication](../honest-publication/SKILL.md)).

## Procedure, routes L and LS

1. **Fix the authorities.** Pin the commit; name the roots of the main theorem and the dependency database; mark
   outlines and summaries as maps, never evidence; name the reader, detail standard, exemplar. Route LS: also do
   the [intake](references/spine-procedure.md#route-ls-intake). *Deliverable:* a brief section.
2. **Two independent drafts** ([L16](../enslopify/references/lessons-learned.md#l16)), preferably of different
   families (`assets/prompts/spine-drafter.md`). **Write the deduction first and count open inputs, not pages**
   ([L52](../enslopify/references/lessons-
… [31524 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:07</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:06:15*

````text
exec
await eval(load("ep"))("cat /home/scott/.codex/skills/math-figures/references/{value-and-design,static-figures,review}.md; cat /home/scott/.codex/skills/exposition-standards/assets/global-devices-checklist.md; for f in newtxtext.sty newtxmath.sty libertine.sty mathpazo.sty ebgaramond.sty microtype.sty tikz.sty titlesec.sty tcolorbox.sty fancyhdr.sty fourier.sty tgpagella.sty XCharter.sty zref-lastpage.sty inconsolata.sty newpxmath.sty;do kpsewhich \"$f\" || echo \"missing $f\";done")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

# Value and design

## The value test

Before drawing, answer in writing:

1. **What is the one idea?** One sentence, in the paper's terms.
2. **What question does the visual answer** that a reader of the text would ask?
3. **Why a picture?** Name what the picture shows that the text alone does not make
   immediate. Visuals earn their place by showing one of:
   - a **mechanism**: how a quantity is produced (an error term *is* the area between
     two curves; a cancellation comes from two contributions of opposite sign);
   - a **geometry**: where something lives, which faces of a domain matter, how a
     change of variables turns a level set into a slice;
   - a **comparison of scales or rates**: linear versus quadratic variation at two
     points, giving two different powers;
   - **the order of a proof**: decompose, estimate each piece, then sum;
   - **what changes at a threshold**: an exponent that was zero becomes positive;
   - or it **teaches**: an orientation or notation-setting picture (the scales of a
     domain, the faces of its boundary) that lets a reader follow the next step.
4. **Would a reader understand the idea faster or more correctly with it?** If not, or
   if the visual is decoration, a formula drawn as a shape, or a picture of the
   statement rather than of the reason, do not make it.

Record the answers in a figure-notes file (one section per visual: the quantity, the
point a reader must see, the encoding, what is exact). Read the notes before changing
a visual; update them with every correction.

## Designing the encoding

- **Lead with the point.** Arrange panels in the order of the argument; number the
  steps when the reading order matters. A panel order that runs against the proof is
  the first thing readers notice.
- **Encode the decisive fact visibly**: shade the area that equals the error term;
  mark the single point where two curves cross; draw only the region where the
  estimate is used. If the decisive fact is a sentence, put that sentence next to the
  picture.
- **Formulas go in the caption**, not in the drawing, unless a formula is the point. A
  dense formula inside a panel competes with the picture and is unreadable at text
  width.
- **Distinguish curves individually**: contrast plus a label for each, not a colour
  legend alone.
- **Exact, schematic, illustration.** Say which geometry is exact (supports, signs,
  zero crossings, an exact area), which proportions are schematic (widths not to
  scale), and which data are illustrations (simulated paths, binned counts).
  Illustrative constants are labelled as such.
- **Bounds are bounds.** A paper's estimate is an upper bound uniform over a class;
  draw it as a reference curve, never as a fit to sample data; choose the reference
  constant so that it visibly bounds the plotted example, and label it illustrative.
- **No false envelopes.** Typical scales are not envelopes: do not draw curves that
  eve
… [8169 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:17</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:06:29</summary>

**Comparing book typography**

</details>

*Tool call — 2026-12-13 08:06:30*

````text
exec
await eval(load("ep"))(`for f in corridors scales power intrinsic regularity profiles microscopic crowding ties response portal layers encounters marks channels gates exchange aperture peano support useful; do echo ---$f; grep '^\\\\section' $f.tex; done`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

---corridors
\section{Setup}
\section{Elementary inputs}
\section{Small savings per unit length}\label{fastsec}
\section{One fast crossing and two disjoint crossings}\label{crossings}
\section{Regular squares and fresh fillings}\label{reg}
\section{Planarity and replacement of exceptional regions}\label{erase}
\section{Making a given contact one of the last}\label{activate}
\section{Counting and iteration}
\section{Consequence for vertical shifts}\label{shift}
---scales
\section{Results}
\section{Comparisons of scales}
\section{Scales for a contradiction}\label{records}
\section{Uniform estimates on small cells}\label{cells}
\section{Large values of the tail parameter}\label{large}
\section{Choosing the two penalties}\label{penalties}
\section{Localization of penalized paths}\label{loc}
\section{Balance of the endpoint derivatives}
\section{Identifying the central cost}
\section{An implication for the regularity of the shape}\label{regshape}
---power
\section{Results and outline}
\section{Passage-time estimates}
\section{Direction control at a contact}\label{geometry}
\section{A gain on separating pinned routes}\label{out}
\section{A lower bound for errors on an interval of slopes}\label{obstruct}
\section{Shrinking intervals in the derivative coordinate}\label{shrink}
\section{Improving the estimate for contacts}\label{improve}
\section{Deductions}
---intrinsic
\section{Results}
\section{Estimates in the chosen coordinates}\label{est}
\section{Two consequences of moving a group of starts}\label{moving}
\section{Absence of negative returns}\label{zero}
\section{Consecutive strips and the diagonal of zero cost}\label{diag}
\section{Removing the supremum over shorter lengths}\label{lower}
\section{Consequences at every length}
---regularity
\section{Results}
\section{Doubling from a comparison with a tilted minimum}\label{doubling}
\section{An exponential lower tail across a strip}\label{tails}
\section{Positive mean cost to a free endpoint}\label{positive}
\section{Testing a proposed crossing from its past}\label{history}
\section{The gain in the variance test}
---profiles
\section{Setup and results}\label{intro}
\section{Input estimates}\label{inputs}
\section{The initial part of a crossing}\label{tube}
\section{A variational formula for the tilt window}\label{pressure}
\section{Smoothing with Brownian data}\label{gaussian}
\section{Comparison on successive tilt windows}
---microscopic
\section{Statements}
\section{Inputs and a local test}\label{inputs}
\section{Paying for a local change with future edges}\label{remote}
\section{Replacing visits by first hits}
\section{The two variance inequalities}
---crowding
\section{Setting and results}
\section{Passage-time estimates used below}\label{inputs}
\section{Ordered heights and disjoint occurrence}\label{order}
\section{Covering all cheap paths}\label{cover}
\section{Control of the middle of a family of geodesics}\label{family}
\section{Joining paths 
… [4928 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:30</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:06:33*

````text
exec
await eval(load("ep"))("sed -n '338,716p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


In this section assume in addition that
\begin{equation}\label{smallvar}
 \sup_{|v|\le w/(2n)}|g'(t+v)-p|\le (\log n)^{-50}.
\end{equation}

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
A path from the upper start to a vertex~$z$ disjoint from a route from the lower start to the right face requires that the downward vertical ray from~$z$ intersect that route. Otherwise extend the path by this ray to the bottom of a large rectangle. The two pairs of boundary points alternate, which forces an intersection. Paths can be extend
… [32508 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:34</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:06:45*

````text
exec
await eval(load("ep"))("sed -n '44,245p' power.tex; sed -n '75,161p' corridors.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
\title{A power bound on the flatness of the shape\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a quantitative improvement of strict convexity. For useful weights with an exponential moment, if the shape is strictly convex, its dual has a H\"older continuous derivative of some positive order. In combination with the companion draft on fluctuations and second differences this gives a power improvement on the square root scale in \emph{every} direction. An input to the argument is the H\"older regularity of the primal norm from that draft. By the strict convexity theorem of Armstrong and Bou-Rabee, the results would apply without shape assumptions for laws with an exponential moment and mass less than one half at the minimum. The predicted one-third power remains open in the full generality considered here.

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
\begin{equa
… [19838 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:45</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:06:53*

````text
exec
await eval(load("ep"))("sed -n '161,290p' corridors.tex; sed -n '249,335p' power.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
Fix~$C_0<\infty$. Let~$0<\eta<1/10$ and~$\log n\ge C\eta^{-2}$. There is a deterministic collection of edge sets, grouped by the scales~$s=n2^{-j}$ in~$[n^{1/10},n^{1/5}]$, satisfying both conditions below.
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

At this level record the endpoint positions on a 
… [16314 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:06:53</summary>

````text
<current_time_reminder>It is 2026-12-13 08:06:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:07:02*

````text
exec
text([load("websearch"),load("lit")]);await eval(load("ep"))("cat /home/scott/.codex/skills/exposition-standards/assets/shape-config.example.json; sed -n '55,147p' crowding.tex; sed -n '55,138p' ties.tex; sed -n '80,148p' regularity.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,24).join(\"\\n\"))}","async(key,queries)=>{let r=await tools.web__run({literature_search_query:queries.map(q=>({q})),response_length:'long'});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,32).join(\"\\n\"))}"]
{
  "_comment": "check_shape.py configuration with this collection's defaults (word caps and the four-reference cap as measured in campaign A). Words: target and cap; refcap: cross-references plus tags. tag_regex matches the short statement tags of a manuscript (an example shape: two capitals, or one capital and a digit); replace it with yours or delete it.",
  "environments": {
    "theorem":     {"target": 100, "cap": 150, "refcap": 4},
    "proposition": {"target": 100, "cap": 150, "refcap": 4},
    "lemma":       {"target": 100, "cap": 150, "refcap": 4},
    "corollary":   {"target": 100, "cap": 150, "refcap": 4},
    "definition":  {"target": 120, "cap": 200, "refcap": 6}
  },
  "main_environments": ["maintheorem"],
  "main": {"target": 200, "cap": 250, "refcap": 8},
  "tag_regex": "\\b(?:[A-Z]{2}|[A-Z][0-9])\\b"
}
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
 \text{with }\sum_{i=1}^k A(\pi_i)\le 
… [17536 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:07:02</summary>

````text
<current_time_reminder>It is 2026-12-13 08:07:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:07:08*

````text
exec
await eval(load("websearch"))("booksearch",["2026 arxiv first passage percolation variance fluctuation exponent Z2 geodesic 1/3 limit shape Armstrong Bou Rabee","conditional collision first passage percolation 2026 geodesics sublinear curvature KPZ site:arxiv.org","planar first passage percolation sharp geodesic exponents midpoint small ball coalescence Dembin Elboim Peled 2026"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
# COALESCENCE OF GEODESICS AND THE BKS MIDPOINT PROBLEM IN PLANAR FIRST-PASSAGE PERCOLATION (https://link.springer.com/content/pdf/10.1007/s00039-024-00672-z.pdf#page=1)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/abs/2610.42124)
Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation (https://arxiv.org/abs/2204.02332)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_53_2/aop_53_2.pdf#page=16)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier (https://arxiv.org/abs/2604.01214)
Publications · Ahmed Bou-Rabee (https://nitromannitol.github.io/publications.html)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/pdf/2610.42124#page=1)
Fluctuation bounds for rotationally invariant first-passage percolation — Valency Hub™ (https://hub.valency.io/works/W_2zu7xer6)
Geodesics and the limit shape in planar first-passage percolation (https://delphi.science/r/palomar/PALOMAR-2026-12-05-000015)
[2612.02354] Geodesics and the limit shape in planar first-passage percolation | aiXiv (https://aixiv.online/abs/2612.02354)
First-Passage Percolation on Spread-out line graphs: Microscopic Regime (https://arxiv.org/abs/2607.28865)
First-Passage Percolation on Spread-out line graphs:... (https://arxivlens.com/paperview/details/first-passage-percolation-on-spread-out-line-graphs-microscopic-regime-3969-e77e37c4)
GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)
Title and Abstract | ICTS (https://icts.res.in/program/fpp2022/title-and-abstract)
Rotationally invariant first passage percolation: Breaking... (https://arxivlens.com/paperview/details/rotationally-invariant-first-passage-percolation-breaking-the-n-log-n-variance-barrier-8172-8eb28
au:Armstrong_S in:math - SciRate Search (https://scirate.com/search?q=au%3AArmstrong_S+in%3Amath)
Prof. Ron Peled - Publications (https://sites.google.com/umd.edu/peledron/publications)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=30)
PERCOLATION SINCE SAINT-FLOUR (https://www.statslab.cam.ac.uk/~grg1000/papers/stf.pdf#page=3)
8
Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation- Ron Peled - YouTube (https://www.youtube.com/watch?v=fpbzdNkga7o)
In Planar First-Passage Percolation, Non-Crossing Geodesics Tend to Coalesce by Daniel Ahlberg - YouTube (https://www.youtube.com/watch?v=juzee_URixg)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:07:10</summary>

````text
<current_time_reminder>It is 2026-12-13 08:07:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:07:14*

````text
exec
await eval(load("lit"))("newlit",[ "Curvature and variance lattice first passage percolation fluctuations exponent universal","KPZ one third variance estimates first passage percolation iid two dimensions geodesic shape regularity","fluctuations lower bound geodesic midpoint coalescence first passage percolation small ball"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Lower bounds on non-random fluctuations in planar first passage percolation (https://aixiv.openai.com/2511.06166/snippet-17-28 ; rewritten summary of https://arxiv.org/abs/2511.06166)
Rotationally invariant first passage percolation: Concentration and scaling relations (https://aixiv.openai.com/2312.14143/snippet-253-271 ; rewritten summary of https://arxiv.org/abs/2312.14143)
Shape curvatures and transversal fluctuations in the first passage percolation model (https://aixiv.openai.com/math/0701689/snippet-161-171 ; rewritten summary of https://arxiv.org/abs/math/0701689)
Geodesic trees in last passage percolation and some related problems (https://aixiv.openai.com/2308.07312/extended-abstract ; rewritten summary of https://arxiv.org/abs/2308.07312)
Differentiability at the edge of the percolation cone and related results in first-passage percolation (https://aixiv.openai.com/1105.4172/snippet-211-225 ; rewritten summary of https://arxiv.org/abs/
Percolation since Saint-Flour (https://aixiv.openai.com/1207.0373/snippet-29-37 ; rewritten summary of https://arxiv.org/abs/1207.0373)
Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension (https://aixiv.openai.com/2001.08736/snippet-125-154 ; rewritten summary of https://arxiv.org/abs/2001.08736)
The universal relation between scaling exponents in first-passage percolation (https://aixiv.openai.com/1105.4566/extended-abstract ; rewritten summary of https://arxiv.org/abs/1105.4566)
Coalescence of geodesics and the BKS midpoint problem in planar first-passage percolation (https://aixiv.openai.com/2204.02332/snippet-223-277 ; rewritten summary of https://arxiv.org/abs/2204.02332)
The universal relation between scaling exponents in first-passage percolation (https://aixiv.openai.com/1105.4566/snippet-105-129 ; rewritten summary of https://arxiv.org/abs/1105.4566)
Localization and free energy asymptotics in disordered statistical mechanics and random growth models (https://aixiv.openai.com/1906.07780/snippet-5272-5296 ; rewritten summary of https://arxiv.org/ab
Lower bounds on non-random fluctuations in planar first passage percolation (https://aixiv.openai.com/2511.06166/snippet-30-36 ; rewritten summary of https://arxiv.org/abs/2511.06166)
A simplified proof of the relation between scaling exponents in first-passage percolation (https://aixiv.openai.com/1109.0523/snippet-123-139 ; rewritten summary of https://arxiv.org/abs/1109.0523)
A simplified proof of the relation between scaling exponents in first-passage percolation (https://aixiv.openai.com/1109.0523/snippet-171-221 ; rewritten summary of https://arxiv.org/abs/1109.0523)
Small deviation estimates and small ball probabilities for geodesics in last passage percolation (https://aixiv.openai.com/2101.01717/snippet-116-134 ; rewritten summary of https://arxiv.org/abs/2101.
Fluctuation lower bounds in planar random growth models (https://aixiv.openai.com/1810.03656/snippe
… [3081 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:07:16</summary>

````text
<current_time_reminder>It is 2026-12-13 08:07:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:07:23*

````text
exec
await eval(load("ep"))("sed -n '194,439p' response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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


\begin{proof}
Set~$c=b-\delta d$. At the initial column,
\[
 P_0(b)+Nh(p)-\delta d=\min(U_A^d,U_B+c).
\]
At the last column the same correction gives a minimum in which, at each~$y$, the cheaper class is chosen with lag~$b$, then charged with lag~$c$. The unrestricted minimum with lag~$c$ is~$\min(U_A,U_B+c)$. The excess from imposing the choice is nonnegative, at most~$|\delta|d$, and vanishes if~$|c-\Delta|>|\delta|d$. In fact in that case the same class wins at both lags, and at its minimizing height it is strictly cheaper at lag~$b$. Consequently the integrated error divided by~$d$ is at most~$2\delta^2d\le 2d/W$. This accounts for a terminal tilt even if the tilt window is one-sided.

For fixed~$n$ all the terms are integrable uniformly over the bounded interval of~$b$. For an upper bound in~\eqref{seamcost} take a prescribed path from a site of price zero to a fixed height at column~$i$, then a prescribed continuation for each possible shift. At~$i=0$ take the site itself. For the lower bound use the minimum over both classes and both possible shifts without a class constraint. For each fixed shift the resulting joined environment has the product law, by translation of the independent future, with a deterministic tilt correction. This gives the lower moment bounds from~\eqref{crude}. The conditional distribution statement above applies
… [17143 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:07:24</summary>

````text
<current_time_reminder>It is 2026-12-13 08:07:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:07:32*

````text
exec
await eval(load("ep"))("sed -n '179,292p' profiles.tex; sed -n '329,449p' crowding.tex; sed -n '100,153p' profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\subsection{Coarse direction control}

We recall a local comparison argument from~\cite[Section~3]{pow}. All exponents denoted~$\omega$ in the proof may be decreased to positive constants depending on the law. In particular for two prescribed vertices on opposite faces of a strip of length~$s\ge2$ at absolute slope at most two,
\begin{equation}\label{strip}
 \PP(d_s-T>C s^{1/64})\le C e^{-c_1 s^\omega}.
\end{equation}
Here and below~$T$ between face heights uses the corresponding physical vertices. We will also use
\begin{equation}\label{coarse}
 \PP\left(\begin{array}{c}
 \text{some displacement of length at least~$l$ from the start to a vertex}\\
 \text{of a minimizing path in~\eqref{F} makes angle~$>\delta$ with~$(1,t)$}
 \end{array}\right)\le C_\delta e^{-c_\delta l^\omega}.
\end{equation}
The start is fixed, $l\ge1$ and~$\delta>0$ is fixed. The estimate is uniform in~$N$. We give the details to justify the strength of the exceptions.

Use the ordinary estimates of~\cite[Section~2]{pow}, namely the mean error~$O(\sqrt r\log(2+r))$ for displacement length~$r\ge1$, and the tail~$e^{-v}$ at~$C(\sqrt{rv}+v)$ about the mean, for~$v\ge1$. We use also the exponential bound for simple paths of length at least~$r$ and cost at most~$c_1 r$ from a deterministic vertex, and the prescribed path upper tail. In the strip at a fixed root, at every sufficiently large dyadic radius~$r$ with~$N\ge10 r^{9/10}$ we can test all pairs in its ball of radius~$r$ to have distance within~$C r^{9/10}$ of the norm, except with probability~$C e^{-c_2 r^\omega}$. This is the local estimate of~\cite[Section~3]{pow} with tolerance~$r^{-1/10}$. For the upper test, move endpoints away from the faces by~$O(r^{9/10})$ and divide the chord into~$O(r^{1/10})$ short steps of length at most~$c_3 r^{9/10}$. Free errors of size at most~$r^{8/10}$ and confinement on each step follow by the ordinary tests and the length bound for small~$c_3$. The short endpoint connections use prescribed paths. Free tests have the same form without the width restriction. The conclusions apply also to any fixed enlargement of the tested radius, changing the width restriction accordingly.

For~\eqref{strip}, in the plane apply the tests at both endpoints above radii~$s^{1/128}$ and require the free geodesic to have length at most~$C s$. For~\eqref{coarse}, its minimizing paths have length at most~$C N$ except with probability~$C e^{-c_4 N}$. More generally the probability of length above~$C N+w$ is at most~$C e^{-c_5(N+w)}$ for~$w\ge0$. Indeed compare with a prescribed central path, use the lower free bound for remote exits with~$|p|<\mu(e_2)$ uniformly, and use the length bound with the resulting raw cost budget. This proves existence of the minima as well. If~$l>C N$ the length estimate suffices. Otherwise impose the strip tests at the initial vertex from radii~$c_6 l$ through radii~$C_7 N$ large enough to contain the paths. The width restriction holds the
… [31436 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:07:32</summary>

````text
<current_time_reminder>It is 2026-12-13 08:07:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:07:54</summary>

**Establishing the Monge sandwich**

</details>

*Tool call — 2026-12-13 08:07:56*

````text
exec
await eval(load("ep"))("sed -n '53,106p' profiles.tex; sed -n '56,119p' microscopic.tex; sed -n '120,161p' peano.tex; sed -n '81,127p' useful.tex; curl -fsS https://mempool.space/api/blocks/tip/height")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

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

In a vertical strip of integer length~$N$ omit the vertical edges on its two faces. Let~$d_N(x,y)$ be the resulting passage distance between height~$x$ on the initial face and height~$y$ on the other, taking~$+\infty$ for disconnected pairs at~$N=1$. Define the random profile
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
where the functions on~$C([-L,L])$ use the uniform norm. The distance uses only the laws on this interval. In the following test fix~$0<c_*<C_*<\infty$
… [11597 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:07:56</summary>

````text
<current_time_reminder>It is 2026-12-13 08:07:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:08:16</summary>

**Deriving uniform endpoint bounds**

</details>

*Tool call — 2026-12-13 08:09:12*

````text
exec
await eval(load("epfile"))('checks/review/brownian.md',String.raw`2026-12-13 08:07. New section after curvature; actually obtain the Brownian approximation as a theorem from Propositions 4.2 + Lemma 3.1 Response at ordinary horizon S=mL with m∈[M,2M). Normalize n=k^20,Q=Q_n,W=Q²~n^2/3 after curvature, p=g'(t). 
1. Variance parameter. Let κ=κ_{n,t} after (R), bounded between c,C by pressure at 0. For every m, q on inward side or equal p, use Gaussian replacement for two prices u=0,v=0 at - or +[W] and 0, plus ordinary profile approximation (join). For centered diff, E|F_{S,q}(w)-F_{S,q}(0)|=2 sqrt(κ w/π)+O(n^-β Q) at that and all w~W. Coupling horizons for nearby n=k^20 windows: S divisible by two L impossible! Use ordinary profiles at different horizons via tilt sandwich at common earlier r using monge, below. Thus compare κ_{n,t} also with limit D(t) using same underlying sequence of tilt p. Uniform dyadic ratios give convergence at rate. Lipschitz comparison in p at same horizon: for q≥p, G_{N,q}(j)-G_{N,q}(i) ≤ G_{N,p}(j)-G_{N,p}(i), i<j, G_{N,p}=F_{N,p}−p·. By Monge optimal terminal q(i) high relative p(j) gives interchange; otherwise directly compare own endpoints to optimize with other's slope to bound G_q(j)-G_p(j)≤−(q−p)y_{p,j}≤−(q−p)y_{q,i}≤G_q(i)-G_p(i). E gap exact (q-p)(j-i) via stationarity. Hence |E|F_{S,p}(w)-F_{S,p}(0)|−E|F_{S,q}(w)-F_{S,q}(0)||≤2|q-p|w. Choose n depending |p−q| balancing n^−β and √W |p−q| giving Hölder continuous variance parameter D(t)=2 lim κ_{n,t}. 
2. Coupled horizon comparison. Fix S large, |t|≤1, w≤c S^{2/3}. Compare G^±=G_{S,p±δ}, δ=S^-1/3 log^D S, bracketing G_N at larger horizon N≥2S or pinned strip point to (N,y), |y−Nt|≤D1 N^2/3. Use common field for both strips. First hits of N paths at S satisfy rootloc lemma for tilted. Same proof holds for fixed endpoint (at final known, any central slope shift absorbed into A) via comparing minimizing prefixes to strip distances. Thus uniformly for |i|≤w every long first hit lies between both deterministic outer lines tS±cδ S with prob ≥1−C_A S^−A for D large enough. Same for short hits of p±δ tilted on other side. Uniform curvature gives |t_{p±δ}−t|≥cδ on larger chart |t|≤5/4. Use this simultaneously for all |i|≤w by union, or use order in each. For i<j in this interval, first-hit crossings in [0,S] give by swapping prefixes including at common site 
 G^+(j)−G^+(i) ≤ G_N(j)−G_N(i) ≤ G^−(j)−G^−(i).
Planarity forces since start i < j and short terminal high vs long lower; slopes of endpoint data irrelevant. Prefix up to first visit valid within shorter strip with omitted boundary, no restriction on later continuation. G_{S,p} obeys same sandwich by monotonicity in p. Therefore expected maximum absolute difference in increments across these windows (for same p adjustment) ≤ 4 δ w + negligible by taking gap of two extremes and using E gap stationarity. Exceptional events absorbed by detour moments O(w+log S) depending only on starting region, both extremes and all pairs. Coupled S,S' via N≫max(S,S') compares E |F(w)-F(0)| also to obtained common Cauchy limit. In fact for N≥S already compare via much larger tilted horizon and triangle at both S,N, incl N between S and 2S. 
3. Expected minima determine all finite-dimensional distributions. For grid of fixed m indices including i=0 take price at zero v and at others u_j=−a_j. Right derivative of expected minimum in v at v=0 =P(all normalized increments >a_j); use left derivative for ≥. Uniform in prices plus Gaussian CDF continuity (nonzero grid) yields joint weak convergence, tightness from rough profile theorem. Can add polynomial rate for fixed marginals by sandwich at ±n^−β/2. Interpolated ordinary profile at all lengths w→∞ and N/w^{3/2}→∞, both fixed point-end and tilted. Need sandwich WITHOUT log^D S loss for slow divergence when N only w^{3/2} loglog w. For extremes use event with δ=S^−1/3 A_S with A_S→∞ slowly such that δ√w→0; failure tends zero by extreme rootloc **using only extreme starts**. Then monotonicity at fixed terminal implies all intermediate first hits ordered (strip first hits for fixed endpoint selected unique with secondary, prove if meets before both then same hit). For full plane compare d−T upper uniform per pair via tests at radius l small at ends as in power, yielding tail e^{-c l^ω} for cost gap Cl; union over O(w) starts. Works even N huge. Shrink intercept errors after dividing by √w. For N too short to fit n chosen w∼n^{2/3}, compare long tilted N'≫max via same argument. F∞ increments on half-plane converge for fixed w in L¹ at O(w S^-1/3 log^C S) and a.s. on dyadic subsequences via common coupling. Actually can identify with coalescent subsequential rays difference to common vertex minus tilt via convergence in joint law and continuity. 
4. Upper full plane result for common point can combine with independence of far fluctuations using deterministic first-hit argument on short prefix plus independence of later unaffected, resampling leaves global cost close since uniform fluctuation O(Q_s) at all relevant starts and localized endpoints, s≪N. Potential bulk asymptotic independence, two endpoints have independent local Brownian motions + scaled point cost. Evaluate.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:09:12</summary>

````text
<current_time_reminder>It is 2026-12-13 08:09:12 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:09:16 UTC

I found a further consequence of the proposed response estimate. Expected minima with arbitrary starting prices determine the joint law of profile increments. That gives a route to a Brownian limit for passage-time differences near one endpoint. I’ll check the comparison between different strip lengths before including it.

*Tool call — 2026-12-13 08:09:54*

````text
exec
await eval(load("epfile"))('checks/review/brownian.md',String.raw`2026-12-13 08:09. Precise statement and proof of two endpoints. For |t|≤1, N/w^{3/2}→∞, z=[Nt], uniformly, interpolate field
 X_{N,w}(i/w,j/w)=(T((0,i),(N,z+j))−T((0,0),(N,z))−p(j−i))/√w .
On compact rectangles convergence to independent sum σ(t)[B_1(u)+B_2(v)], uniformly in triangular array (i.e. t→t*). Also joint with normalized T asymptotically independent, phrased along any subsequence with a one-point limit. Use s integer between w^{3/2} and N with both ratios tending to ∞, s≤N/4. For strip start increments for *all* i,j in window, first-hit ordering over all pairs bracketed by extreme endpoints and starts through Monge on strip FIRST HIT paths to (N,z±Aw). Careful: two paths selected with distinct endpoints may meet before first hit then split and reverse by first hit, crossover again after s implies double intersection. Given ordered starts and ends, common segment necessarily traversed same direction (else swapped tails argument yields selected crossed pair through v, swapping at v along opposite orientations creates loops impossible). Can instead avoid by using monotonicity of d_N differences in endpoint j directly: sandwich as function of j using endpoints ±Aw only. For each of these two separate common endpoints, first hits ordered over starts by planarity+unique common continuation gives sandwich from extreme i. End increments reverse signs via rotation by π giving terminal contribution F_{s,p}^{reverse}(−j)−F_{s,p}^{reverse}(0); independent, Brownian reflected equivalent. Free/strip uniform cost difference in probability o(√w) via endpoint local tests and O(w²) union. 
Independence of one-point cost: resample the two small strip fields completely using fresh independent weights, untouched other bonds. For strip selected main minimizer cut at first s and, in reversal, first distance s from right. Middle may reenter resampled strips; choose cuts at 2s and N−2s forward and backward. Exclude macroscopic return into [0,s] after leaving 2s or [N−s,N] after leaving N−2s in reverse by comparing directions at endpoints on balls dyadically from scale s using local tests and global coarse angle, persists uniformly even N arbitrarily large, or use length high prob: a visit of column s has distance O(s) from start by uniform initial angle. Thus first visit at 2s and return to s all in fixed ball C s, chord projection support gap for any backward displacement, replacement prefix to returned site costs μ+o(s) via strip tests. Similar from right. Cuts ordered by construction. First-hit offsets O_P(W_s) by rootloc with pinned terminal, under both laws. Replace both outer portions up to these cuts by costs in resampled strips of length 2s (including shared weights in [s,2s]), each at difference O_P(Q_s) by simultaneous estimates, same in reverse. No conditioning or union over N. Thus centered costs change by o_P(Q_N); resampled cost has original law independent of the two short profiles. Full-plane difference similarly o_P(Q_N) by endpoint tests. This establishes claimed independence. 
For tilt scaling approximation of long profile F_{S,p} compare to ideal length S*=m L chosen as n~w^1.5, S*=n^{1+ζ}; any other S≫w^1.5 compared via N'≫S,S*, maintaining δ√w→0. Use monotonicity over starts. 
Potential mixing extension: exponential uniform tails imply Wasserstein convergence for all moments on fixed windows, even for pinned. Need uniform integrability at bounded cost scale via rough tilted gradient lemma with deterministic δ=A_S S^-1/3 and increasing A_S, varying thresholds; direct on tilted. For pinned may avoid claiming moments unless established. 
`);await eval(load("ep"))("curl -fsS https://mempool.space/api/blocks/tip/height; cat /home/scott/.codex/skills/exposition-standards/assets/wordlists/*.txt | head -85")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


979949#!ignorecase
# Allowed phrases. A hit that lies inside a match of one of these regexes on the same line is
# dropped. Each entry is a decision about a literal technical term; record who took it.
# Project-specific terms of art go in the project's own allow file (check_vocabulary.py --allow
# FILE), not here: one narrow regex per decision, with a comment line above it naming who
# allowed it and when (in overnight mode: "provisional, on the morning list").
# From the banned-word list itself: "the spectral gap" only as a fixed technical term.
\bspectral gaps?\b
# Literal terms, not the banned figurative uses of "clock" and "lens":
\b(?:counter|anti)?clockwise\b
\blens spaces?\b
# Examples to enable per project, after the author agrees:
# \bbridges? (?:edge|of the graph)\b
# \bextinction (?:probability|time)\b
# \bcalibrat(?:ed|ion)s? (?:form|geometry|submanifold)s?\b
#!ignorecase
# Banned words for a mathematics manuscript: one regex per line, matched case-insensitively.
# Copied from references/banned-words.md of the latex-math-writing skill (collection
# math-paper-skills, licensed CC BY 4.0; this collection requires math-paper-skills), whose check
# command this list transcribes entry by entry. Keep it in sync with that list; add or remove
# words only on the author's instruction.
# Qualified entries there ("bridge (figurative)", "gap": "spectral gap" only as a fixed term)
# are matched in every sense here. Some words are terms of art in some fields (a gap in a
# spectrum, a bridge of a graph, a certificate in complexity theory): the author allows such a
# phrase in the project's allow file (--allow FILE), the editor records the decision there as a
# comment, and in overnight mode the editor may allow it provisionally and put it on the morning
# list for the author.
\bledgers?\b
\bcertif[a-z]*\b
\bbridg[a-z]*\b
\bbudget[a-z]*\b
\bchampion[a-z]*\b
\bclock[a-z]*\b
\bcollar[a-z]*\b
\bcomprehensive[a-z]*\b
\bconsumers?\b
\bcrank[a-z]*\b
\bcutting-edge\b
\bdeep[ -]dives?\b
\bdelv[a-z]*\b
\bdriv(?:er|ers|ing)\b
\bextinction\b
\bfoster[a-z]*\b
\bgame-changers?\b
\bgaps?\b
\bgarner[a-z]*\b
\bgat(?:e|es|ed|ing|ekeepers?)\b
\bgroundbreaking\b
\bharness[a-z]*\b
\bholistic[a-z]*\b
\billuminat[a-z]*\b
\bintricate[a-z]*\b
\blandscapes?\b
\blens(?:es)?\b
\bleverag[a-z]*\b
\bmarching\b
\bmultifaceted\b
\bnavigat[a-z]*\b
\bno[ -]go\b
\bnuanced?\b
\bpanorama[a-z]*\b
\bparadigm[a-z]*\b
\bpivotal\b
\bproducers?\b
\bridges?\b
\brobustly\b
\bschedul[a-z]*\b
\bseamless[a-z]*\b
\bshed(?:s|ding)? light\b
\bshowcas[a-z]*\b
\bspearhead[a-z]*\b
\bstate-of-the-art\b
\bsynerg[a-z]*\b
\btapestr[a-z]*\b
\btoolkits?\b
\btransformative\b
\bunder the hood\b
\bunderpin[a-z]*\b
\bunderscor[a-z]*\b
\bunlock[a-z]*\b
\bunprecedented\b
\bworkhorses?\b
# File paths. Arguments of \input, \include, \includegraphics, \url and \href are blanked before
# matching, so deliberate links and inputs do not count.
(?:^|[\s({\[])(?:~|\.{1,2})?/
… [21 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:09:54</summary>

````text
<current_time_reminder>It is 2026-12-13 08:09:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:10:01*

````text
exec
text([load("readEP"),load("epfreeze")])
await eval(load("ep"))("cat /home/scott/.codex/skills/latex-math-writing/SKILL.md; grep -ni 'theorem\\|corollary' ../checks/Curvature.txt|head -18; sed -n '119,156p' microscopic.tex; sed -n '63,112p' aperture.tex; sed -n '74,119p' peano.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async p=>(await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000})).output","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")"]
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

Do not normalise untouched text merely to enforce
… [18089 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:01 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:10:08 UTC

The comparison works by bracketing each long path between two shorter paths with nearby terminal slopes. It also suggests that the two endpoints have independent local limits. I’m using the math-paper-campaign skill to keep track of which statements come from the audit and which need new proofs. I’ll keep all review in my own hands.

*Tool call — 2026-12-13 08:10:09*

````text
exec
await eval(load("ep"))("cat /home/scott/.codex/skills/math-paper-campaign/SKILL.md; cat /home/scott/.codex/skills/latex-math-writing/references/house-style.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

---
name: math-paper-campaign
description: Run a careful, multi-step campaign on a complete mathematical LaTeX paper — either building it from a proof outline, notes, a formal (Lean) development, or an earlier draft, or taking an already checked manuscript through phased polishing (reduce, cite, linearise, rewrite, introduction, final audit) to a publication-ready paper. Use for whole-paper writing, rewriting, or "make this paper better" requests that need statement-by-statement control, independent reviews, ledgers, and rendered-page checks.
---

# Mathematics Paper Campaign

Own the mathematical meaning, the public statement surface, the architecture, source fidelity, the canonical manuscript, and the acceptance gates of a whole paper. Use the `latex-math-writing` skill for the prose and typesetting of every packet; this skill controls the process around it.

The governing rule: **work on one mathematical statement at a time.** Never turn an outline into a section, or a messy section into a clean one, in a single undifferentiated pass.

Carry the campaign through successive packets until the requested paper is complete. Do not stop after producing plans or review notes when the next packet is ready. Pause only for a genuine mathematical gap, a consequential author decision, missing source material, or authority the user has not granted.

## Choose the route

| Starting point | Route |
|---|---|
| a proof outline, notes, a formal development, or a draft whose proofs are not yet all written and checked | **[Route A: build](references/route-build.md)** — establish and write a correct, reviewed paper |
| a manuscript whose statements and proofs have been checked at a named revision, to be made clear and publication-ready | **[Route B: polish](references/route-polish.md)** — Phases 0–6: freeze, reduce, cite, linearise, rewrite, introduction, final audit |
| an old paper to be restructured around a new spine | Route A's [rewrite mapping](references/route-build.md#7-rewrite-an-existing-manuscript), then Route B once the mathematics is checked |
| a completed formal (e.g. Lean) development to be turned into a readable paper | Route A with [A paper from a completed formalization](references/from-formalization.md): the editor's role, the detail standard, a proof map and a pilot first, claims and a pinned correspondence table |

A paper built under Route A that needs substantial compression or restructuring continues into Route B from Phase 0; a paper built carefully needs only Route B's introduction phase and final audit (Phases 5 and 6). If only part of a manuscript is checked, run Route B on the checked packets and Route A on the rest, keeping the unchecked material blocked and visible.

A request for one phase or one local edit does not authorise restarting the whole campaign. A narrow edit belongs to `latex-math-writing` alone.

## What both routes share

[Shared controls](references/shared-controls.md)
… [12343 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:09</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:10:13*

````text
exec
await eval(load("ep"))("cat /home/scott/.codex/skills/math-paper-campaign/references/{route-build,shared-controls}.md; cat /home/scott/.codex/skills/latex-math-writing/references/writing-rules.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Route A: build the paper

From a proof outline, notes, a formal development, or an earlier draft to a complete paper whose every claim is reviewed. Apply the [shared controls](shared-controls.md) throughout.

## 1. Brief and pre-writing decisions

Write the brief described in [control artefacts](control-artifacts.md#paper-brief). For a complete rewrite, read the entire current manuscript before prescribing its architecture, and judge comparable passages, including dense proofs and final consequences, against the [house style's explanation levels](../../latex-math-writing/references/house-style.md#calibrate-the-level-of-explanation) or the designated style. Confirm the current revision and preserve concurrent edits; do not revive diagnoses of text that has since changed without checking it.

For a paper started from scratch, do not create the canonical manuscript until the author has settled every decision that could change the paper's spine: model assumptions and normalisations, geometry or regime boundaries, the hierarchy of principal results, notation and source authorities, authorship metadata, and delivery format. Keep a short list of open decisions and obtain explicit approval for consequential theorem surfaces. A decision may be deferred only when it cannot affect the first writing route; record that boundary. For a rewrite, this gate applies before opening a new canonical manuscript, not before inspecting the old source.

When the brief combines a page limit with a completeness requirement (every definition in the document), typeset the frozen definitions and statements alone, in dependency order, and measure them before allocating section budgets. Budgets summed from estimates are targets, not measurements; never tell the author that a length is or is not achievable without a compiled measurement. If the measured surface plus minimal prose exceeds the limit, present measured options to the author: for example a short argument with a reference part in the same PDF (see [two routes and short forms](../../latex-math-writing/references/artisan-writing.md#deferred-proofs-and-technical-modules)), a change of scope, or a longer continuous text.

## 2. Freeze the mathematical spine

Build a dependency graph from the principal conclusions backwards to accepted inputs. For each proposed public statement, record a specification envelope in the ledger: its role and later use, permitted hypotheses, required conclusion and normalisation, constant dependencies and uniformities, and direct dependencies with the exact source or proof route.

Reject a public result that is merely a component extraction, an immediate specialisation, a proof-local identity, or a formalisation convenience.

When the paper digests a long source, establish the spine independently at least twice (for example by the orchestrator and by an independent reviewer) before freezing it. For statements that describe one jointly chosen obj
… [31020 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:13</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:10:20*

````text
exec
let j=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/2310.04091",pattern:"one edge"},{ref_id:"https://arxiv.org/pdf/2310.04091",pattern:"Theorem 1.5"}],response_length:"short"});store('jacqB',j);text(j)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

 (https://arxiv.org/pdf/2310.04091)
citeturn137view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 41; Source: find({"ref_id":"https://arxiv.org/pdf/2310.04091","pattern":"one edge"}); Total lines: 3117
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
L698@P11: |B∞(0, ℓΛ + 1)|e(tmin + 1) + T
L699@P11: Λ + 1
L700@P11: 2tmin 
L701@P11: . (2.3)
L702@P11: Lemma 2.5. In the case (FU), we can define an event T , whose probability is positive, only depending
L703@P11: on the edges of B∞(0, rP ) and such that for all x, y ∈ ∂B∞(0, rP ), for every self-avoiding path π going
L704@P11: from x to y and using only edges in ∂B∞(0, rP ) and every path π˜ going from x to y using edges of
L705@P11: B∞(0, rP ) and at least one edge which is not in ∂B∞(0, rP ), we have
L706@P11: T (π) < T (˜π).
L707@P11-12: 12Proof. Fix
L708@P12: ν > |∂B∞(0, rP )|e(tmin + 1).
L709@P12: Define the event T as the event on which for all edge e ∈ B∞(0, rP ),
L710@P12: • T (e) < tmin + 1 if e ∈ ∂B∞(0, rP ),
L711@P12: • T (e) > ν else.
L712@P12: Since the support of F is unbounded, the event T has a positive probability. Assume that T occurs.
L713@P12: Then, let x, y ∈ ∂B∞(0, rP ). Let π be a self-avoiding path going from x to y and using only edges in
L714@P12: ∂B∞(0, rP ) and ˜π be a path going from x to y using edges of B∞(0, rP ) and at least one edge e
L715@P12: ′ which
L716@P12: is not in ∂B∞(0, rP ). We get
L717@P12: T (π) ≤ |∂B∞(0, rP )|e(tmin + 1),
L718@P12: and
L1836@P25: only edges in the direction ε1 having at least one edge in B∞(C(T ), ℓΛ − 3) and which does not visit any
L1837@P25: vertex of π
L1838@P25: ′
L1839@P25: . Thus, the only path of length 2(ℓ
L1840@P25: Λ −1) satisfying the three conditions above is the one from
L1841@P25: C(T ) − (ℓ
L1842@P25: Λ − 1)ε1 + (ℓΛ − 1)ε2 to C(T ) + (ℓΛ − 1)ε1 + (ℓΛ − 1)ε2 and the only pattern entirely contained
L1843@P25: in B3,s,N is the one centered in C(T ).
L1844@P25: In the case (FU). If, in the environment T
L1845@P25: ∗
L1846@P25: , there is a pattern entirely contained in B3,s,N centered
L1933@P26: Furthermore, the passage times of the edges outside B3,s,N have not been modified. Hence,
L1934@P26: X
L1935@P26: e∈π˜∩Bc
L1936@P26: 3,s,N
L1937@P26: T
L1938@P26: ∗
L1939@P26: (e) = X
L1940@P26: e∈π˜∩Bc
L1941@P26: 3,s,N
L1942@P26: T (e).
L1943@P26: Thus,
L1944@P26: T
L1945@P26: ∗
L1946@P26: (˜π
… [6485 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:22</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:10:28*

````text
exec
let j=await tools.web__run({open:[{ref_id:"turn137view0",lineno:121}],response_length:"short"});text(String(j).slice(0,4200))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

 (https://arxiv.org/pdf/2310.04091)
citeturn138view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 41; Source: open({"ref_id":"turn137view0","lineno":121}); Total lines: 3117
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
L99@P1: . We say that x satisfies the condition (π; P) if these two
L100@P1: conditions are satisfied:
L101@P1: 1. θxπ visits u
L102@P1: Λ and vΛ, and the subpath of θxπ between uΛ and vΛ is entirely contained in Λ,
L103@P1: 2. θxT ∈ AΛ.
L104@P1: Note that, if x satisfies the condition (π; P) when π is a geodesic, then the subpath of θxπ between u
L105@P1: Λ
L106@P1: and v
L107@P1: Λ is one of the optimal paths from uΛ to vΛ entirely contained in Λ in the environment θxT . When
L108@P1: the pattern is given, we also say "π takes the pattern in θ−xΛ" for "x satisfies the condition (π; P)". We
L109@P1: denote:
L110@P1: N
L111@P1: P(π) = X
L112@P1: x∈Zd
L113@P1: 1{x satisfies the condition (π;P)}. (1.4)
L114@P1: Note that the number of terms in this sum is actually bounded from above by the number of vertices
L115@P1: in π. If N P(π) ≥ 1, we say that π takes the pattern. The aim of the article is to investigate, under
L116@P1: reasonable conditions on P, the behavior of N P(γ) for all geodesics γ from 0 to x with kxk1 large. The
L117@P1: first step is to determine these reasonable conditions, that is why we define the notion of valid patterns.
L118@P1: Definition 1.1. Denote by {ε1, . . . , εd} the vectors of the canonical basis. An external normal unit
L119@P1: vector associated to a vertex z of the boundary of Λ is an element α of the set {±ε1, . . . , ±εd} such that
L120@P1: z + α does not belong to Λ.

… [1248 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:29</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:10:34*

````text
exec
let j=await tools.web__run({open:[{ref_id:"turn137view0",lineno:169}],response_length:"short"});text(String(j).slice(0,4200));await eval(load("websearch"))("jqOld",["Antonin Jacquet geodesics patterns first passage percolation theorem 1.4 bounded arxiv exponential under useful"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:

 (https://arxiv.org/pdf/2310.04091)
citeturn139view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 41; Source: open({"ref_id":"turn137view0","lineno":169}); Total lines: 3117
L93@P1: environment T translated by −x, i.e. the family of random variables indexed by the edges of Z
L94@P1: d defined
L95@P1: for all e ∈ E by
L96@P1: (θxT ) (e) = T (θ−xe).
L107@P1: Λ is one of the optimal paths from uΛ to vΛ entirely contained in Λ in the environment θxT . When
L108@P1: the pattern is given, we also say "π takes the pattern in θ−xΛ" for "x satisfies the condition (π; P)". We
L109@P1: denote:
L110@P1: N
L111@P1: P(π) = X
L112@P1: x∈Zd
L113@P1: 1{x satisfies the condition (π;P)}. (1.4)
L114@P1: Note that the number of terms in this sum is actually bounded from above by the number of vertices
L115@P1: in π. If N P(π) ≥ 1, we say that π takes the pattern. The aim of the article is to investigate, under
L116@P1: reasonable conditions on P, the behavior of N P(γ) for all geodesics γ from 0 to x with kxk1 large. The
L117@P1: first step is to determine these reasonable conditions, that is why we define the notion of valid patterns.
L118@P1: Definition 1.1. Denote by {ε1, . . . , εd} the vectors of the canonical basis. An external normal unit
L119@P1: vector associated to a vertex z of the boundary of Λ is an element α of the set {±ε1, . . . , ±εd} such that
L120@P1: z + α does not belong to Λ.
L121@P1: Definition 1.2. We say that a pattern is valid if the following three conditions hold:
L122@P1-2: 2• AΛ has a positive probability,
L123@P2: • when AΛ occurs, there exists a path between the two endpoints, entirely contained in Λ, whose
L124@P2: passage time is finite,
L125@P2: • one of the following two conditions holds:
L126@P2: – the support of L is unbounded,
L127@P2: – there exist two distinct external normal unit vectors, one associated with u
L128@P2: Λ and one associated
L129@P2: with v
L130@P2: Λ.
L131@P2: Remark 1.3.
L132@P2: • The second condition is always satisfied when L(∞) = 0.
L133@P2: • The existence of the two distinct vectors in the third condition of Definition 1.2 is equivalent to the
L134@P2: fact that the endpoints of the pattern belong to two different faces. As explained in Remark 1.3 in
L135@P2: [6], a real obstruction can appear when the support of L is bounded and this third condition is not
L136@P2: satisfied.
L137@P2: 1.3 Main result and applications
L138@P2: Here is our main result. We assume that one of the following two conditions is satisfied:
L139@P2: L(∞) > 0 and L([0, ∞)) > pc,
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
… [4720 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:37</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:10:48*

````text
exec
await eval(load("ep"))("mkdir -p checks/book/{src,tests,out,notes}; sed -n '56,85p' support.tex; sed -n '55,109p' directions.tex; sed -n '40,84p' peano.tex; sed -n '56,94p' lattice.tex; sed -n '64,98p' outward.tex; head -42 ../checks/Isotropic.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newcommand{\ang}{\operatorname{ang}}
\newcommand{\ellh}{\mathcal L}
\newcommand{\Hit}{\mathcal H}
\title{The fluctuation scale at directions with\\a quadratic lower bound on second differences}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent We propose a proof of the upper fluctuation scale~$n^{1/3}$ under a one-sided estimate on centered second differences of the time constant. We require neither differentiability nor an upper bound on the second differences. We use the companion draft~\cite{cor} on contacts and give the rest of the proof here. For a large class of weight laws, the shape results of Armstrong and Bou-Rabee~\cite{ABG} give applications with no additional shape hypothesis, for a dense set of directions parametrized by almost every supporting normal. The argument does not give the bound in every prescribed direction.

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

\begin{thm}\label{main}
Assume~\eqref{W} and~\eqref{G}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and all~$x\ge1$,
\begin{align}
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
 \quad\text{for ev
… [13383 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:10:48</summary>

````text
<current_time_reminder>It is 2026-12-13 08:10:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:11:44*

````text
exec
store("bdir","/home/scott/FPP-exponents/endpoint/checks/book")
store("b",`async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load("bdir"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}`)
store("br",`async file=>(await tools.exec_command({cmd:"cat "+file,workdir:load("bdir"),max_output_tokens:100000})).output`)
store("bf",`async (file,t,mode=">")=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load('b'))('cat '+mode+' '+file+" <<'__B_END__'\\n"+t.trimEnd()+'\\n__B_END__')}`)
store("be",`async (file,trans)=>{let prev=await eval(load("br"))(file); let next=trans(prev);if(next===prev||typeof next!="string") throw Error("unchanged or not string"); await eval(load("bf"))(file,next)}`)
store("tx",`async (name,s,mode=">>")=>await eval(load("bf"))("src/"+name+".tex",s,mode)`)
store("te",`async (name,s)=>await eval(load("be"))("src/"+name+".tex",s)`)
store("bs",`async (dest,src,start,end,trans=(s=>s),how=">>")=>{let s=await eval(load("br"))("../../"+src+".tex");let i=typeof start==="string"?s.indexOf(start):s.split("\\n").slice(0,start-1).join("\\n").length+1,j=typeof end==="string"?s.indexOf(end,i+1):s.split("\\n").slice(0,end).join("\\n").length;if(i<0||j<=i)throw Error('ranges '+i+' '+j);s=trans(s.slice(i,j).trim());await eval(load("tx"))(dest,"\\n"+s,how)}`)
await eval(load("bf"))("BRIEF.md",String.raw`2026-12-13. Scott's request: after own review, one beautifully written lattice paper with all results. No public release, no assumptions about authorship, no formal claims. Write as a proposed proof, independently readable, for probabilists and geometers. Primary scope iid square-lattice exponential useful weights. Additional directional results for other laws and qualitative shape under first moments. Standalone TeX + PDF with all vector drawings included, exact SHA256 and OTS receipts to research/ on main, user authorized research-only commits and pushes. No external messages or uploads. Blinded calendar commitments. No Lean operations. Shared machine, avoid heavy use, one small sequential TeX build at a time. 
Single canonical manuscript in checks/book/src, ordered by layout. Generated copies in out and at ../../planar.tex (at release only). Source drafts preserved in the 50 pairs in FPP-fluctuations research/archive. Baseline frozen b9fa79e80192219e9461c0a78385fe59813afd2e and self-review cff839fa8a9c23475a75d13084a127562f796031. Original texts for proofs and references, never public citations to internal drafts. Audit details ../review/*.md incl errata, local, core, pressure. All drafts provisional. SKILLs manuscript-audit, latex-math-writing, math-paper-campaign route A, statement-spine, exposition-standards, math-figures used as applicable. User specifically restricted checks to my own review. Thus no independent-reader or formal "freeze" claims, no website (visual-paper skill is for a website; borrow the principle of exact links only). 
Style from house, compare introductions in /home/scott/FPP-exponents/checks/{Isotropic,Curvature}.txt and ABG paper in ../references/geodesics.txt. TeX scripts and PDF raster checks locally. Major drafts only at integrated publication milestones. Further checks after this version tracked in notes and within research. The older preliminary drafts are retired as authorities. A verified hash or independent statement about a related Lean campaign never supports a mathematical judgment here. 
Key new proofs requiring detailed own review before including: ../review/facet.md replacing external shape results in principal theorem; ../review/tails.md and ../review/brownian.md for stronger consequences; ../review/localG.md adapting intrinsic to all previous local assumptions outside U. Avoid overclaim. No page limit; 210-275 pages plausible, include what's necessary including a generous front route; final number per measured PDF. Lattice early results to subsume by implication where possible. Everything provisional, no external referee claim. 
Use of time. Deadline 2026-12-14 05:25:23 UTC. At 08:11 UTC 13th 21h14m, about 2M tokens at current inference rate. Allow many contexts. Aim to finish principal TeX first, all remaining original results, new theorems, further review, aids, final release and OTS confirmation with ample time. No scripts running unattended. Verify BTC gates+exchange via load("otsgates")/load("otsexchange") at live tip≥979951.`)
await eval(load("bf"))("STYLE.md",String.raw`House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce
… [1315 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:11:44</summary>

````text
<current_time_reminder>It is 2026-12-13 08:11:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:12:57*

````text
exec
await eval(load("bf"))("SPINE.md",String.raw`2026-12-13. PROVISIONAL main results and dependencies. Baseline in BRIEF. User asked for original proposed proof(s) and own review. No formal certification. Basic symbols in NOTATION. Use chronology only when essential. Extra steps flagged checks. 
Public theorem A. Under (U) no shape hypotheses, g∈C^{2,γ} on bounded charts with g'' bounded above and below by positive constants there, limit ball positive Hölder curvature by homogeneity. For every z≠0, sd T(0,z)≈ |z|^{1/3}, mean excess ET−μ≈|z|^{1/3} (check bounded lengths strict mean), all fixed centered absolute moments ≈ corresponding power. Power tails C x² Q at early stage, sharp at end. 
B. Passage tail D=T(0,z)−μ(z), R=|z|≥C, q=R^1/3. For 1≤x≤c R^2/3, fast prob lower e^−C x^1.5, upper Ce^−c x^1.5, slow lower e^−C x³, upper Ce^−c min(x³,x q); all x≥1 upper. Bounded weights cubic upper, for exponential lower tail of weight at infinity, matching min lower. Check ../review/tails.md. 
C. |t|≤1, [nt], all minimizing paths for transversal tail and even visits by backtracking; up to x≤c n^1/3, slow event all geodesics on chosen side at every visit to prescribed αn≤i≤(1−α)n column has prob ≥e^−C x^3, some visit anywhere far ≤C e^−c x³; beyond full range upper e^−c min(x³,x n^2/3). Selected via common secondary heights for midpoint & coalescence. 
D. Exact conditional collisions for first hits averaging a bulk interval and global sum, order n^2/3, any measurable simple geodesic selection. Conditioning on all edges both endpoints x≤i, additional randomness independent of conditioning. Fixed midpoint vertex upper order n^-2/3 for visits + first, lower for supremum, selected as above. Coalescence both versions and half-plane limits / column intensity. Crowding and small intervals and uniform path stability. State as one idea per separate prop/theorem near use. 
E. Brownian consequences NEW on basis of (R) + A and rootloc. Uniform over slopes, positive Hölder σ. Two endpoint limiting field on compact sets when w→∞, N/w^{3/2}→∞ subtract p(j−i), divide √w, independent Brownian sum independent of any subsequential normalized central limit. Tilted half-plane increments L¹ coupling and BM. ../review/brownian.md. Does not identify global one-point law.
Side. Outside U weight 1 or 2 with positive atom above oriented threshold: order one sd along diagonal. W (p0<pc, exponential) plus local G, strict g(t0)>m(1+|t0|), use local proof as in ../review/localG.md. Include original aperture, lattice, Peano estimates; D=√majorant. If δ=1, lower with no Peano. Equality diagonal critical conditional upper. Qualitative useful+E Y<∞ shape by reduction to ABG, separate. 
Principal deductions:
I. A follows from intrinsic sd≍Q, nonrandom ≥cQ (flat), doubling + response (R) → expected Gaussian minima with common κ → h concave second differences smooth approximation + Taylor → C²,γ, norm uniform → Q~n^1/3. Explain first with no shape. B,C,D,E all use subchains as indicated. State first with ordinary powers, then exact formulas in Q in proofs. 
II. Estimates for all iid U. Planarity of paths incl tie policy, ordinary concentration and nonrandom via antipodal chord, Jacquet, Kesten, BK. Contacts J(h) ≤ exp(C h/log^a h) via corridors first and power. L² tilt via one-step shift. Applies to oblique chart. 
III. Candidate R and envelope B, no differentiability. Scales upper contradiction for uniform records and affine penalties including slanted coordinates. Handles facets. Tube + heavy variance imply C1,1/2−. Power bootstrap via switch gain at vanishing angle differentiated shape, m=log n/(loglog n)^4, clipped pin. U shrinking then refined log^200 contact -> fixed m. Globally C1 strict and power. Intrinsic epigraph proofs with pin -> negative -> remove B/R. 
IV. Doubling by greedy mean and nearby negative chords. Uniform point estimates, BK stopping and positive mean small interval. Tilted profiles increment all moments. Crowding ordered arrays, cover. Near-tie small ball and overlap. 
V. Define (R) uniform lag response, layers, q, d. Gaussian interpolation/pressure and curvature. Then exact proof via sum over layers (VI), signed marks compared to shared cut. No circular use of quadratic estimates. 
VI. Layer estimates, portal moments, encounter hierarchy, marks localization, prescribed crossings, exact matching and exchange involution proof. Key steps checked previously in ../review/local.md and ../{exchange,gates,channels,marks,encounters,portal,layers}-check.md. 
VII. Consequences sharp deviation estimates and wander, geodesic midpoint and coalescence, conditional collision at exact sites, Brownian. 
Appendices. Useful+first moment, directional laws beyond U, exceptional flat edge. Give deterministic direction results (Frostman, averages, dimension exceptional, ternary counterexample) as intermediate optional with Q or subsume, prove singular example. Optional history entropy (dominated by sharp collision) include if lends independent proof for >1/4. 
External authorities. FPP-variance and FPP-Geodesics fixed links, Kesten and Jacquet + van den Berg Kesten inequality, references in source. No reliance on other AI drafts. Specific laws outside U use Marchand, Auffinger-Damron, DCTT etc as in Peano. Distinguish exact equivalent/later higher strengths. 
Goals. No lost lattice conclusions. Earlier local one-sided D upper U follows already from envelope via shift at t0. C^1,1/2+ε and Q≥n^.25+ε from final result, but proof via conditional collisions also. Directional deterministic results under doubling only can be included in appendix. Profiles weak criteria under U now true and simple cor. New manuscript one PDF, titled "Fluctuations and curvature in planar first-passage percolation".`)
await eval(load("bf"))("NOTATION.md",String.raw`Common symbols. ν common law τ_e nonnegative iid; τ_* inf supp; T, μ; |z| Euclidean except expressly ∞ norm squares; [·]=floor(u+1/2), fixed integer-translation equivariant, care reversal. g(t)=μ(
… [1629 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:12:57</summary>

````text
<current_time_reminder>It is 2026-12-13 08:12:57 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:13:04 UTC

I’ve settled on a structure that puts the main claims and a short route through the proof first. The detailed argument will derive the fluctuation scale before assuming anything about curvature. Separate sections will cover the collision estimate, geodesics, and the laws where a flat edge allows different behavior.

*Tool call — 2026-12-13 08:13:46*

````text
exec
await eval(load("bf"))("layout",`front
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
balance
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
bibliography`)
await eval(load("tx"))("00",String.raw`\documentclass[11pt,letterpaper]{article}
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
\markboth{Fluctuations and curvature in planar first-passage percolation}{}`,">")
await eval(load("bf"))("assemble.py",String.raw`from pathlib import Path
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
`)
await eval(load("bf"))("run.sh",String.raw`#!/bin/bash
set -eu
name=test
if test $# -eq 0 || test "$1" = all; then name=planar; fi
python3 assemble.py "$@"
cd out
nice -n 12 latexmk -silent -pdf -pdflatex="pdflatex -interaction=no
… [840 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:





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
Sun Dec 13 08:13:46 UTC 2026
979950
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:13:46</summary>

````text
<current_time_reminder>It is 2026-12-13 08:13:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:13:59</summary>

**Drafting main statements**

</details>

*Tool call — 2026-12-13 08:14:01*

````text
exec
await eval(load("b"))("wc -w ../../{intrinsic,regularity,scales,corridors,power,crowding,layers,portal,ties,profiles,marks,response,gates,exchange,channels,encounters,microscopic}.tex; ls /home/scott/FPP-exponents/endpoint/checks/references; grep '\\\\bibitem' ../../{corridors,peano,useful}.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  9577 ../../intrinsic.tex
  4955 ../../regularity.tex
  7020 ../../scales.tex
  6649 ../../corridors.tex
  8331 ../../power.tex
  5832 ../../crowding.tex
  4931 ../../layers.tex
  4112 ../../portal.tex
  5696 ../../ties.tex
  4569 ../../profiles.tex
  5541 ../../marks.tex
  3629 ../../response.tex
  6786 ../../gates.tex
  4989 ../../exchange.tex
  3714 ../../channels.tex
  5333 ../../encounters.tex
  3783 ../../microscopic.tex
 95447 total
geodesics.pdf
geodesics.txt
strict.pdf
strict.txt
../../corridors.tex:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
../../corridors.tex:\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.
../../corridors.tex:\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
../../corridors.tex:\bibitem{vBK} J.~van den Berg and H.~Kesten, \emph{Inequalities for the time constant in first-passage percolation}, Ann. Appl. Probab. \textbf{3} (1993), 56--80.
../../corridors.tex:\bibitem{Mar} R.~Marchand, \emph{Strict inequalities for the time constant in first passage percolation}, Ann. Appl. Probab. \textbf{12} (2002), 1001--1038.
../../corridors.tex:\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.
../../corridors.tex:\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.
../../peano.tex:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
../../peano.tex:\bibitem{ABI} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.
../../peano.tex:\bibitem{AD} A.~Auffinger and M.~Damron, \emph{Differentiability at the edge of the percolation cone and related results in first-passage percolation}, \href{https://arxiv.org/abs/1105.4172}{arXiv:1105.4172}.
../../peano.tex:\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.
../../peano.tex:\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
../../peano
… [2132 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:14:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:14:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:14:14</summary>

**Constructing a strict detour proof**

</details>

*Tool call — 2026-12-13 08:15:02*

````text
exec
await eval(load("tx"))("front",String.raw`\title{Fluctuations and curvature in planar\\[2pt] first-passage percolation}
\author{\normalsize Research draft \enspace$\cdot$\enspace Proposed proofs for scrutiny}
\maketitle
\begin{abstract}
We study first-passage percolation with independent identically distributed edge weights on the square lattice. We propose a proof that for useful laws with an exponential moment the standard deviation of passage time over distance~$n$ is of order~$n^{1/3}$ in every direction, and that the limit shape has positive H\"older continuous curvature. The two conclusions are linked. The first step identifies the fluctuation scale through a second difference of the time constant. To determine that difference we ask how much the expected cost of an optimal path changes when two groups of starting points are moved apart. An exchange of the environments around the places where paths meet leads to a comparison with Brownian motion. We also study deviations of passage times, transverse wandering, coalescence and the effect of resampling the environment beyond a column.
\end{abstract}
\tableofcontents`,">")
await eval(load("tx"))("intro",String.raw`\section{The results}\label{intro}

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

Put~$n=|z|$ and~$X_z=(T(0,z)-\mu(z))/n^{1/3}$. A delay at a single site can affect the upper tail of~$X_z$. The lower tail admits a bound with one exponent throughout its range.

\begin{maintheorem}[Passage times]\label{th:tails}
Under~\eqref{U}, uniformly in~$z\ne0$ and~$x\ge1$,
\begin{align}
 \PP(X_z<-x)&\le C\exp(-c x^{3/2})\,,\label{main:fast}\\
 \PP(X_z>x)&\le C\exp\big(-c\min\{x^3,x n^{1/3}\}\big)\,.\label{main:slow}
\end{align}
For~$1\le x\le c_0 n^{2/3}$,
\begin{equation}\label{main:lower}
 \PP(X_z<-x)\ge c\exp(-C x^{3/2})\,,
 \qquad \PP(X_z>x)\ge c\exp(-C x^3)\,.
\end{equation}
For bounded weights one may use~$x^3$ alone in~\eqref{main:slow}. If~$\nu([s,\infty))\ge e^{-Cs}$ for all sufficiently large~$s$, one may replace~$x^3$ in~\eqref{main:lower} by~$\min\{x^3,x n^{1/3}\}$.
\end{maintheorem}

\subsection{Where paths go}

For the rest of this section take integer~$n\ge1$, $|t|\le1$, and write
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

… [1626 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:



test words 998 lines 214 labels 17
unused 14 intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, th:bm, th:coll, th:main, th:tails, th:wander
Output written on test.pdf (3 pages, 234921 bytes).
Pages:           3
File size:       234921 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:05</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:15:08*

````text
exec
await eval(load("bv"))([1,2,3],815)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:09</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:15:14*

````text
exec
await eval(load("b"))("date -u; curl -fsS https://mempool.space/api/blocks/tip/height; cat ../review/scope.md|head -2; cat /home/scott/.codex/skills/exposition-standards/scripts/check_shape.py |head -100; command -v texcount")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Sun Dec 13 08:15:14 UTC 2026
9799512026-12-13 mathematical audit by the authoring assistant only, at user request. No second agent. Review follows manuscript-audit, cross-section format checks and ordinary source/citation tracking techniques. The build-proof-dependency-graph SKILL specifically targets approved Lean declarations and an independent reviewer, both outside this job. No claim of anchored graph, review by others or formal evidence. Lean pins strictly separate. 
Target exchange v1 Theorem A through B (R)+ response conditional implication. Frozen to research archive index b9fa79e80192219e9461c0a78385fe59813afd2e. Scope for textual checks: useful, corridors, scales, power, intrinsic, regularity, profiles, crowding, ties, response, portal, layers, encounters, marks, channels, gates, exchange. Also inspect earlier inputs only as consumed. Standing hypothesis (U), square bond weights iid, m=inf support, exp moment, atom at m below p_c if 0 and below oriented threshold if positive. C1+strict convexity from useful relies on ABG and Jacquet external statements/arguments. Primary constants uniform on slope chart. All outward marks measured on ordered initial groups and common terminal q in one-sided support window. Individual X signed, Lambda absolute. 
#!/usr/bin/env python3
"""Measure words and references in theorem-like environments against targets and caps.

Usage:
  check_shape.py [options] FILE [FILE ...]
  check_shape.py [options] --root main.tex      (every active input reachable from main.tex)

Works on .tex files and on Markdown files whose statements are raw LaTeX environments
(a statement spine). Exit status: 0 no cap exceeded, 1 a cap exceeded, 2 usage or input error.

Counting rule (keep it fixed for a whole campaign, so that numbers stay comparable):
  1. The body is the text between \\begin{ENV} and the matching \\end{ENV}. The optional
     [title] right after \\begin{ENV} is not counted. Starred variants count as ENV.
  2. TeX comments (an unescaped % to the end of the line) and every \\label{...} are removed.
  3. Every control word (\\frac, \\alpha, \\mathbb, ...) is replaced by a space, and so is each
     of the characters { } $ \\ & _ ^ .
  4. The remaining whitespace-separated tokens are counted. Formulas count as their tokens:
     "$\\sup_{x\\in B}|u(x)|\\le C$" counts 4 tokens (x, B, |u(x)|, C).

References: \\ref, \\eqref, \\autoref, \\nameref, \\pageref, \\vref, \\cpageref count once each;
\\cref, \\Cref, \\labelcref count once per label of their comma list; \\crefrange and \\Crefrange
count once. Matches of --tag-regex (statement tags such as "Q3") count too, outside the
arguments of reference, label and citation commands. Two references, or two tags, joined only
by "--", "-" or an en dash form a range and count once. Citations (\\cite) are not counted.
"""
import argparse
import json
import os
import re
import sys

DEFAULT_ENVS = {
    "theorem": (100, 150, 4),
    "p
… [2609 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:14</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:15:18*

````text
exec
text([load("otsgates"),load("otsexchange"),load("pollcert")]);await eval(load("otscheck"))(load("otsgates"));await eval(load("otscheck"))(load("otsexchange"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:

["timestamps/20261213T071420Z-gates-v1","timestamps/20261213T072200Z-exchange-v1","async(ids)=>{for(let session_id of ids)text(await tools.write_stdin({session_id,chars:'',yield_time_ms:1000,max_output_tokens:255}))}"]
{"chunk_id":"2b1fb3","wall_time_seconds":1.001742926,"session_id":53490,"original_token_count":0,"output":""}
{"chunk_id":"9f5787","wall_time_seconds":1.00094251,"session_id":67226,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:20</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:20</summary>

````text
<command_sessions>running 53490 67226</command_sessions>
````

</details>

*Tool call — 2026-12-13 08:15:24*

````text
exec
await eval(load("pollcert"))([53490,67226]);await eval(load("b"))("python3 /home/scott/.codex/skills/exposition-standards/scripts/check_shape.py --list src/intro.tex; python3 /home/scott/.codex/skills/exposition-standards/scripts/check_vocabulary.py src/intro.tex; cat ../review/errata.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"8dc3e7","wall_time_seconds":0.000008696,"exit_code":0,"original_token_count":337,"output":"Warning: truncated output (original token count: 337)\nTotal output lines: 27\n\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://btc.calendar.catallaxy.com: Timestamped by transaction 3c3d6605bc268d51a09d4948a01f2a3c0326830dc2a1738864c40f1148aff192; waiting for 5 confirmations\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s)…82 tokens truncated….opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979951,\n  \"https://mempool.space/api\": 979951\n }\n}\n979946 2026-12-13T07:43:19+00:00 0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd\n"}
{"chunk_id":"4d5a0c","wall_time_seconds":0.000004899,"exit_code":0,"original_token_count":337,"output":"Warning: truncated output (original token count: 337)\nTotal output lines: 27\n\nGot 1 attestation(s) from https://bob.btc.calendar.opentimestamps.org\nGot 1 attestation(s) from https://alice.btc.calendar.opentimestamps.org\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Timestamped by transaction 3c3d6605bc268d51a09d4948a01f2a3c0326830dc2a1738864c40f1148aff192; waiting for 5 confirmations\nSuccess! Timestamp complete\nGot 1 attestation(s) from cache\nSuccess! Timestamp complete\nGot 1 attestation(s)…82 tokens truncated…dar.opentimestamps.org\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3\n },\n \"verification\": \"Local SHA-256, OTS tree replay, header Merkle root and proof of work. Header and height checked via Blockstream and mempool.space, without local full-node chain validation.\",\n \"tips\": {\n  \"https://blockstream.info/api\": 979951,\n  \"https://mempool.space/api\": 979951\n }\n}\n979946 2026-12-13T07:43:19+00:00 0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd\n"}
file	line	env	title	words	target	cap	refs	refcap	status
src/intro.tex	21	maintheorem	Fluctuations and curvature	49	200	250	1	8	ok
src/intro.tex	40	maintheorem	Passage times	92	200	250	3	8	ok
src/intro.tex	62	maintheorem	Transverse wandering	79	200	250	1	8	ok
src/intro.tex	80	maintheorem	Conditional collisions	37	200	250	1	8	ok
src/intro.tex	101	maintheorem	The two ends	83	200	250	1	8	ok
shape: 5 environments, 0 over word cap
… [1453 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:24</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:24</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 08:15:26*

````text
exec
for(let d of ["otsgates","otsexchange"])await eval(load("otszip"))(load(d));await eval(load("registrysync"))();await eval(load("ffpush"))("Confirm Bitcoin attestations for Gates and Exchange at block 979946")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.9 seconds
Output:

timestamps/20261213T071420Z-gates-v1.zip 334481 13

timestamps/20261213T072200Z-exchange-v1.zip 342181 13

50 versions, 19 batches, 50 direct confirmations
50 PDF and TeX pairs checked. 50 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
50 PDF and TeX pairs checked. 50 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M README.md
 M SHA256SUMS
 M archive/20261213T071420Z/SHA256SUMS.ots
 M archive/20261213T071420Z/gates.pdf.ots
 M archive/20261213T071420Z/gates.tex.ots
 M archive/20261213T071420Z/report.json
 M archive/20261213T072200Z/SHA256SUMS.ots
 M archive/20261213T072200Z/exchange.pdf.ots
 M archive/20261213T072200Z/exchange.tex.ots
 M archive/20261213T072200Z/report.json
 M index.json

 research/archive/20261213T071420Z/report.json      |  38 +++++++++++++++------
 research/archive/20261213T072200Z/SHA256SUMS.ots   | Bin 1015 -> 1982 bytes
 research/archive/20261213T072200Z/exchange.pdf.ots | Bin 1015 -> 1982 bytes
 research/archive/20261213T072200Z/exchange.tex.ots | Bin 980 -> 1947 bytes
 research/archive/20261213T072200Z/report.json      |  38 +++++++++++++++------
 research/index.json                                |  31 ++++++++++++-----
 11 files changed, 94 insertions(+), 42 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   aaacaa0..4b4e60c  HEAD -> main
4b4e60c7325d2ad3f002a17aacfc0563cdc22bb6
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:30</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:30 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:15:34 UTC

All 50 archived PDFs now have individually checked Bitcoin timestamps. The last two receipts reached block 979946, and I pushed the [updated catalogue and proofs](https://github.com/scottnarmstrong/FPP-fluctuations/tree/main/research). I also typeset the five proposed opening theorems to check their scope and readability.

*Tool call — 2026-12-13 08:15:56*

````text
exec
await eval(load("epfile"))('checks/stamps.md',`08:15:30 UTC gates + exchange proofs anchored 979946 completed all 50, block 0000000000000000000173ff1425d1e74fded53e3351b1465b36b9101ee05ecd 2026-12-13T07:43:19+00:00. Verified 50/50 pushtip 4b4e60c7325d2ad3f002a17aacfc0563cdc22bb6. Self-review report through exchange v1 pushed cff839fa8a9c23475a75d13084a127562f796031. New manuscript in checks/book.`)
await eval(load("bf"))('notes/start.md',`08:15:30. Self-review report pushed to main cff839f, 50/50 anchors 4b4e60c. Preliminary 5 statements front intro (all latter numbers at n=[nt], sharp tail and dual-end BM NEW from ../review/{tails,brownian}.md) tested 3pp. Template Latin Modern CM & article as house style. All figures editable TikZ in src templates. Aim single page title + compact 2-col ToC, main theorem next page. Need decide once full manuscript. No second reader per request. No formal certification. User notices: manuscript-audit, latex-math-writing, build-proof-dependency-graph (only generic ideas), cross-section-consistency, statement-spine, exposition-standards, math-figures, visual-paper (not applicable website, no deployment) and math-paper-campaign all informed and read. Keep editorial notes in this folder. See BRIEF, SPINE, STYLE, NOTATION, layout. 
V8 current helpers b(cmd,max=3800,ms=10000), bf(file,data,how='>'), br(file)=read, be(file,s=>transform), tx('name',String.raw content,how='>>') writes src/name.tex, te('name',s=>transform), bs(dest,srcDraftWithoutExt,linestartOrStringIncl,lineendInclOrStringExcl,transform,how) RAW source slice, build('front intro' or default all, max=2000) sets out/test.pdf or planar.pdf; bv([1,2],width=910,name='test') raster view. Draft what we can from scratch and adapt with care proof-by-proof. Existing labels indexed in checks/review and references. All working builds are scratch fragments. No stamped major issue until full PRECHECKS. 
Main paper v1 target. Plan formal closure of front A in Part V via exact R proved later Part VI in logical order. Later theorem proofs in Part VII and VIII. Capital letter system. Mark self-review only. Commands invoked using await eval(load("tx"))(...), etc.`)
await eval(load("b"))("sha256sum src/intro.tex >notes/first-main.sha256; grep -m4 -E '5\\.8|5\\.9|Kesten|\\[Kes' ../references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:



the shape theorem of Cox and Durrett [1981] and Kesten [1986], in the form of Auffinger, Damron,
Bigeodesics. Whether bigeodesics exist is a question that Kesten [1986] attributed to Furstenberg,
Kesten [1985] for disjoint witnesses, proved there for every law, bounds the probability that a long
and the square-lattice bond threshold of Kesten (1980), Comm. Math. Phys. 74 (1980), 41–59.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:15:56</summary>

````text
<current_time_reminder>It is 2026-12-13 08:15:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:03*

````text
exec
await eval(load("websearch"))("mid","Burago subadditive periodic metric proof curve half displacement lemma Hobby Rice length || first passage percolation Kesten proposition 5.8 path exponential bound 1986 50 years || van den Berg Kesten inequality disjoint occurrence Harris product measures Reimer 1985 proof Graham Grimmett".split(" || "))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

22                                                                 Geoffrey R. Grimmett (https://www.statslab.cam.ac.uk/~grg1000/papers/kesten-ptrf-final.pdf#page=22)
Harry Kesten’s work in probability theory (https://link.springer.com/article/10.1007/s00440-021-01046-4)
Technical Report (https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/reimer_review.pdf#page=3)
**ON THE TIME CONSTANT AND PATH LENGTH OF FIRST-PASSAGE PERCOLATION** (https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CE9638EB9D6A5F3CFC08052FED061F2A/S0001867800020127a.pdf/o
pgs-rev2.dvi (https://www.statslab.cam.ac.uk/~grg1000/books/USpgs-rev2.pdf#page=64)
Van den Berg–Kesten inequality (https://en.wikipedia.org/wiki/Van_den_Berg%E2%80%93Kesten_inequality)
The van den Berg-Kesten-Reimer Inequality 5 (https://randall.math.gatech.edu/r-bcr-f.pdf#page=5)
On the time constant and path length of first-passage percolation (https://www.cambridge.org/core/journals/advances-in-applied-probability/article/on-the-time-constant-and-path-length-of-firstpassage-
pr.probability - Van Den Berg-Kesten-Reimer inequality - MathOverflow (https://mathoverflow.net/questions/97574/van-den-berg-kesten-reimer-inequality)
The van den Berg-Kesten-Reimer Inequality 17 (https://randall.math.gatech.edu/r-bcr-f.pdf#page=17)
A BK inequality for randomly drawn subsets of fixed size (https://arxiv.org/abs/1105.3862)
The case of equality in BK (https://www.researchgate.net/publication/408407482_The_case_of_equality_in_BK)
J P E n a l (https://studylib.net/doc/10603780/j-p-e-n-a-l)
C:WINNTPROFILESBORGSPERSONALTEXBKBKTECHREPORT.DVI PDF document (https://device.report/m/7bb0e5a49798afd6afcf3c2752cd404078d575f5f831f2553abc1674a7876e82)
Functional van den Berg-Kesten-Reimer Inequalities and their Duals, with Applications (https://arxiv.org/abs/1508.07267)
ON THE TIME CONSTANT AND PATH LENGTH OF FIRST-PASSAGE PERCOLATION (https://pascal-francis.inist.fr/vibad/index.php?action=getRecordDetail&idt=PASCAL8130264582)
A Course in Metric Geometry - Burago D., Burago Y., Ivanov S. - 2001 (https://djvu.online/file/cAGtJO9Qepgru)
Probability on Graphs - Statistical Laboratory (https://studyres.com/doc/4720348/probability-on-graphs---statistical-laboratory?page=223)
3 - (Progress in Probability and Statistics 2) Harry Kesten (Auth.) - Percolation Theory For Mathematicians-Birkhäuser Basel (1982) | PDF | Vertex (Graph Theory) | Mathematics (https://www.scribd.com
Nonuniqueness of percolation on nonamenable quasi-transitive graphs | Plectis Atlas (https://wcook04.github.io/plectis-atlas/papers/Nonuniqueness-of-percolation-on-nonamenable-quasi-transitive-graphs-
On monochromatic arm exponents for 2D critical percolation (https://www.academia.edu/25600967/On_monochromatic_arm_exponents_for_2D_critical_percolation)
50 years of first passage percolation (https://arxiv.org/abs/1511.03262)
A Problem in Last-Passage Percolation (https://arxiv.org/abs/0706
… [76 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:05</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:12*

````text
exec
await eval(load("websearch"))("hobby",["Burago lemma subcurve halves periodic metrics curve proof 1992 arxiv Burago lecture notes","Hobby Rice theorem moment problem sign changes original 1965 continuous article"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

Jiˇr´ı Matouˇsek (https://www.maths.ed.ac.uk/~v1ranick/papers/matousek1x.pdf#page=66)
A moment problem (https://www.cambridge.org/core/services/aop-cambridge-core/content/view/DBD3C8D449BC81D001C5D10B203EDB17/S1446788700028500a.pdf/div-class-title-a-moment-problem-div.pdf#page=1)
A moment problem in 𝐿₁ approximation (https://documentsdelivered.com/source/040/086/040086737.php)
A Complete Bibliography of the Publications of (https://www.tug.org/utah/bibnet/authors/r/rice-john-r.pdf#page=51)
BULLETIN OF THE (https://pinkus.net.technion.ac.il/files/2021/02/mean.pdf#page=3)
# Topological lemma from Burago (1992) (https://people.math.wisc.edu/~htran24/IU-talk-HT.pdf#page=19)
4[92].ppt (https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/492.pdf#page=32)
A Course in Metric Geometry - Burago D., Burago Y., Ivanov S. - 2001 (https://djvu.online/file/cAGtJO9Qepgru)
Vol. 60, No. 1, Oct., 1976 of Proceedings of the American Mathematical Society | JSTOR (https://www.jstor.org/stable/i336050)
Hobby–Rice theorem (https://en.wikipedia.org/wiki/Hobby%E2%80%93Rice_theorem)
Théorème de Hobby-Rice (https://fr.wikipedia.org/wiki/Th%C3%A9or%C3%A8me_de_Hobby-Rice)
Dmitri Burago | Eberly College of Science (https://science.psu.edu/math/people/dyb6)
A smooth, complex generalization of the hobby-rice theorem (https://collaborate.princeton.edu/en/publications/a-smooth-complex-generalization-of-the-hobby-rice-theorem/)
Hobby–Rice theorem — Edgepedia (https://www.edgechat.ai/hobby-rice-theorem)
The Early History of the Moment Problem (https://www.sciencedirect.com/science/article/pii/S0315086083710049)
BibTeX bibliography rice-john-r.bib (https://netlib.org/bibnet/authors/r/rice-john-r.html)
Теорема Хобби — Райса (https://ru.wikipedia.org/wiki/%D0%A2%D0%B5%D0%BE%D1%80%D0%B5%D0%BC%D0%B0_%D0%A5%D0%BE%D0%B1%D0%B1%D0%B8_%E2%80%94_%D0%A0%D0%B0%D0%B9%D1%81%D0%B0)
Search | arXiv e-print repository (https://rt.cindy.cat/index.php?q=aHR0cHM6Ly9hcnhpdi5vcmcvc2VhcmNoLz9zZWFyY2h0eXBlPWF1dGhvciZxdWVyeT1CdXJhZ28lMkMrRA)
Recent developments on the moment problem (https://link.springer.com/article/10.1186/s40488-017-0059-2)
The Problem of Moments: A Bunch of Classical Results with Some Novelties (https://www.mdpi.com/2073-8994/15/9/1743)
On the Moment Problem and Related Problems (https://www.mdpi.com/2227-7390/9/18/2289)
Moment problem (https://en.wikipedia.org/wiki/Moment_problem)
Dmitri Burago (https://en.wikipedia.org/wiki/Dmitri_Burago)
Dmitri Burago (https://fr.wikipedia.org/wiki/Dmitri_Burago)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:13</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:18*

````text
exec
text(String(load("hobby")).slice(0,2000));text(String(load("kesten")).match(/.{0,150}5\.8.{0,150}/g)?.slice(0,4))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Jiˇr´ı Matouˇsek (https://www.maths.ed.ac.uk/~v1ranick/papers/matousek1x.pdf#page=66)
citeturn142search12 [wordlim: 200] Published: 1.9 years ago; moment curve. ... required in the necklace problem. ... First we note that the result follows from a continuous version. ... 3.2.3 Theorem (Hobby–Rice theorem [HR65]).
3.2 On Multicolored Partitions and Necklaces
55
First proof: by ham sandwich. We place the necklace into Rd along the
moment curve. Let γ(t) = (t, t2, . . . , td) be the parametric expression of the
moment curve γ. If the necklace has n stones, we deﬁne
Ai = {γ(k) : the kth stone is of the ith kind, k = 1, 2, . . . , n}.
Let us also call the points of Ai the stones of the ith kind. By the (general
position discrete) ham sandwich theorem (Corollary 3.1.3), there exists a
hyperplane h simultaneously bisecting each Ai. This h cuts the moment curve,
and the necklace lying along it, in at most d places. All the sets Ai were
assumed to be of even size, so h contains no stones, and these cuts are as
required in the necklace problem.
h
Second proof. We reproduce another proof as well, whose clever encoding
of the divisions of the necklace by points of the sphere is of independent
interest.
	 x
First we note that the result follows from a continuous version. By a
continuous probability measure on [0, 1] we mean a probability measure µ on
[0, 1] such that
0 dµ is continuous in x.
3.2.3 Theorem (Hobby–Rice theorem [HR65]).
Let µ1, µ2, . . . , µd be continuous probability measures on [0, 1]. Then there
exists a partition of [0, 1] into d+1 intervals I0, I1, . . . , Id (using d cut points)
and signs ε0, ε1, . . . , εd ∈{−1, +1} with
d

εj · µi(Ij) = 0
for i = 1, 2, . . . , d.
j=0--------------------------------------------------------------------------------
A moment problem (https://www.cambridge.org/core/services/aop-cambridge-core/content/view/DBD3C8D449BC81D001C5D10B203EDB17/S1446788700028500a.pdf/div-class-title-a-moment-problem-div.pdf#page=1)
citeturn142sea
["Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({\"ref_id\":\"https://arxiv.org/pdf/1511.03262\",\"pattern\":\"Proposition 5.8\"}); Total lines: 8357","L4480@P76: Last, we appeal to Kesten’s result [113, Proposition 5.8], which states that under the","L4480@P76: Last, we appeal to Kesten’s result [113, Proposition 5.8], which states that under the"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:18</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:22*

````text
exec
let j=await tools.web__run({find:[{ref_id:'https://arxiv.org/pdf/1511.03262',pattern:'[113]'}],response_length:'short'});text(String(j).match(/.{0,30}\[113\].{0,180}/g));text(String(load("hobby")).slice(1900,2580))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

["rg/pdf/1511.03262\",\"pattern\":\"[113]\"}); Total lines: 8357",": Theorem 2.5 (Theorem 6.1 in [113]). For FPP on Z"," 2.7 (Cox-Kesten [54], Kesten [113]). The time constant µ(e1) is continuous",": 65Theorem 3.35 (Theorem 5.2 [113]). For any \u000f > 0, there exist a positive constant A(\u000f)","L3837@P65: in [113].","65: Theorem 3.38 (Theorem 5.9 [113]). Assume that Re","ion 3.40 (Proposition 5.23 in [113]). Let Xi(M, N) be independent random","93@P67: Lemma 3.41 ((4.13) in [113]). For any t > 0,","L8235@P155: [113] Kesten, H. (1986). Aspects of first passage percolation. Ecole d’ ´ Et´e de Probabilit´es ´"]
10B203EDB17/S1446788700028500a.pdf/div-class-title-a-moment-problem-div.pdf#page=1)
citeturn142search13 [wordlim: 200] Published: 18.9 years ago; Crawled: 2 weeks ago; # A MOMENT PROBLEM ... (Received 4 February 1965) ... **THEOREM.
# A MOMENT PROBLEM

**LAJOS TAKÁCS***

(Received 4 February 1965)

## 1. Introduction

Let \(v\) be a discrete random variable taking on nonnegative integer values and set \(P\{v=k\}=P_k,\ k=0,1,\cdots\). Suppose that the binomial moments

\[
\tag{1}
B_r=E\left\{\binom{v}{r}\right\}
=\sum_{k=r}^{\infty}\binom{k}{r}P_k,
\qquad r=0,1,\cdots,
\]

are finite. Frequently the problem arises under what conditions the probabilities \(P_k,\ k=0,1,\c
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:24</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:29*

````text
exec
await eval(load("b"))("sed -n '7920,7965p' ../references/geodesics.txt; grep -ni 'Kesten, H.\\|Kesten H.\\|Kesten, H\\|Aspects of\\|Kesten.*1986' ../references/geodesics.txt |tail -8; grep -n 'Aspects of\\|van den Berg' ../../..//checks/Curvature.txt|tail -9")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

157:the shape theorem of Cox and Durrett [1981] and Kesten [1986], in the form of Auffinger, Damron,
247:Bigeodesics. Whether bigeodesics exist is a question that Kesten [1986] attributed to Furstenberg,
6026:H. Kesten, Aspects of first passage percolation, in: École d’Été de Probabilités de Saint-Flour
993:[Kes86] H. Kesten (1986). Aspects of first passage percolation. In École d’Été de Probabilités de Saint-Flour XIV—1984,

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:29</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:33*

````text
exec
await eval(load("b"))("sed -n '984,1000p' ../../../checks/Curvature.txt; sed -n '6024,6032p' ../references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


[BR08] M. Benaı̈m and R. Rossignol (2008). Exponential concentration for first passage percolation through modified
        Poincaré inequalities. Annales de l’Institut Henri Poincaré, Probabilités et Statistiques 44, 544–573.
[BSS23] R. Basu, V. Sidoravicius and A. Sly (2023). Rotationally invariant first passage percolation: Concentration
        and scaling relations. arXiv:2312.14143.
[BSS26] R. Basu, V. Sidoravicius and A. Sly (2026). Rotationally invariant first passage percolation: Breaking the
        n/ log n variance barrier. arXiv:2604.01214.
[DCT16] H. Duminil-Copin and V. Tassion (2016). A new proof of the sharpness of the phase transition for Bernoulli
        percolation on Zd . L’Enseignement Mathématique 62.
[Kes86] H. Kesten (1986). Aspects of first passage percolation. In École d’Été de Probabilités de Saint-Flour XIV—1984,
        Lecture Notes in Mathematics 1180, Springer, 125–264.
[Kes93] H. Kesten (1993). On the speed of convergence in first-passage percolation. Annals of Applied Probability 3,
        296–338.
[Ope26] OpenAI (2026). Strict convexity and differentiability of the planar exponential first-passage limit shape.
        Preprint, September 24, 2026, https://github.com/openai/math/tree/1581d4c/preprints.
A. S. Kechris, Classical Descriptive Set Theory, Graduate Texts in Mathematics 156, Springer,
   New York, 1995.
H. Kesten, Aspects of first passage percolation, in: École d’Été de Probabilités de Saint-Flour
   XIV—1984, Lecture Notes in Math. 1180, Springer, Berlin, 1986, 125–264.
J. F. C. Kingman, The ergodic theory of subadditive stochastic processes, J. Roy. Statist. Soc. Ser.
   B 30 (1968), 499–510.
U. Krengel, Ergodic Theorems, de Gruyter Studies in Mathematics 6, Walter de Gruyter, Berlin,
   1985.
C. Licea and C. M. Newman, Geodesics in two-dimensional first-passage percolation, Ann. Probab.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:33</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:16:36*

````text
exec
text(String(load("kesten")).split('L4480@P76:')[1]?.slice(0,480))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 Last, we appeal to Kesten’s result [113, Proposition 5.8], which states that under the
L4481@P76: assumption F(0) < pc, there exist constants a, C9 > 0 such that for all n ≥ 1,
L4482@P76: P (∃ self-avoiding γ starting at 0 with #γ ≥ n but with T(γ) < an) ≤ e
L4483@P76: −C9n
L4484@P76: .
L4485@P76: By a union bound, for all n ≥ 1 and x ∈ Z
L4486@P76: d with kxk∞ ≥ C0
L4487@P76: ,
--------------------------------------------------------------------------------
 (https://arxiv.
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:16:36</summary>

````text
<current_time_reminder>It is 2026-12-13 08:16:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:17:43*

````text
exec
await eval(load("b"))(String.raw`python3 - <<'PY'
from pathlib import Path
import re,csv
with open('notes/orig.tsv','w') as f:
 out=csv.writer(f,delimiter='\t',lineterminator='\n');out.writerow(['source','line','kind','name','to','status'])
 for a,b in dict(corridors='contact rate change',scales='upper balance',power='separate flatness',intrinsic='negative natural',regularity='doubling profiles collision',microscopic='collision',profiles='profiles smoothing brownian',directions='rays',crowding='crossings paths',ties='stability',response='response smoothing identity',layers='layers',portal='approach',encounters='encounters',marks='marks',channels='channels',gates='match',exchange='exchange',aperture='local',peano='local',lattice='local',outward='local',support='upper',useful='moments').items():
  s=Path('../../'+a+'.tex').read_text()
  for m in re.finditer(r'\\begin\{(thm|prop|lemma|cor|claim)\}(?:\[(.*?)\])?\s*(?:\\label\{(.*?)\})?',s):
   out.writerow([a,s[:m.start()].count('\n')+1,m[1],m[3] or m[2] or '',b,'REWRITE' if a not in ['aperture','peano','lattice','outward','support','directions'] else 'MERGE'])
refs={}
for a in ['peano','useful','crowding','ties','exchange']:
 for l in Path('../../'+a+'.tex').read_text().splitlines():
  m=re.match(r'\\bibitem\{(.*?)\} ',l)
  if m and m[1] in 'AB ABG ABI AD ADH BK vBK Mar DCTT J RSZZ DEP Ale Elb zhang BGHH'.split():refs[m[1]]=l
refs['K86']=r"\bibitem{K86} H.~Kesten, \emph{Aspects of first passage percolation}, in \'Ecole d'\'Et\'e de Probabilit\'es de Saint-Flour XIV--1984, Lecture Notes in Math. \textbf{1180}, Springer, 1986, 125--264."
refs['HR']=r"\bibitem{HR} C.~R.~Hobby and J.~R.~Rice, \emph{A moment problem in $L_1$ approximation}, Proc. Amer. Math. Soc. \textbf{16} (1965), 665--670."
Path('src/bibliography.tex').write_text('\\clearpage\n\\phantomsection\n\\addcontentsline{toc}{section}{References}\n\\begin{thebibliography}{99}\n\\raggedright\n'+ '\n\n'.join(sorted(refs.values(),key=lambda i:i.split('} ')[1].split('~')[-1]))+'\n\\end{thebibliography}\n')
PY
wc -l notes/orig.tsv; head src/bibliography.tex`)
await eval(load("tx"))("basic",String.raw`\section{Passage times and crossings}\label{basics}

The proof uses two properties of the weight law at quite different points. The exponential moment gives concentration on the scale of the square root of the distance. Usefulness ensures that a long geodesic contains a positive density of edges whose weights can be decreased. We begin by separating these inputs.

A walk may repeat edges. Its cost~$T(\pi)$ counts their weights with multiplicity. We use \emph{path} for a walk without repeated vertices and~$\#\pi$ for the number of edges. A walk can always be made into a path between the same endpoints by erasing loops, without increasing its cost. Except in the last part of the paper we work under~\eqref{U}. We specify which preliminary estimates hold under the weaker assumption
\begin{equation}\label{W}\tag{W}
 \nu(\{0\})<p_c\,,
 \qquad \E e^{b\tau_e}<\infty\quad\text{for some }b>0\,.
\end{equation}
We use~$c,C$ for positive constants which can change from line to line. Where~$c$ denotes a time lag we use~$c_1,c_2,\ldots$ for small constants. Bounds are uniform in translations and in the indicated ranges of the directions. We say an event has overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.

\subsection{Two elementary scales}

Under~\eqref{W}, Kesten's length bound~\cite[Proposition~5.8]{K86}, in the form recalled in~\cite[p.~77]{ADH}, gives
\begin{equation}\label{b:length}
 \PP\big(\exists\text{ path }\pi\text{ from }0,\ \#\pi\ge r,\ T(\pi)\le c r\big)
 \le C e^{-c r}\qquad(r\ge1)\,.
\end{equation}
One can use~$c\,\#\pi$ in the cost test by summing the estimate over the possible lengths. For a prescribed path with~$l$ edges the exponential moment gives
\begin{equation}\label{b:pres}
 \PP(T(\pi)>C l+u)\le C\exp(-c(l+u))\qquad(u\ge0)\,.
\end{equation}
In particular minima are attained in every connected subgraph, almost surely simultaneously for all such subgraphs. Indeed from any fixed start there are only finitely many paths below each fixed cost.

Let~$a(z)=\E T(0,z)$. Stationarity and the triangle inequality give subadditivity, and~$a(z)\le |z|_1\E\tau_e$. Thus the limit defining~$\mu$ exists on~$\Z^2$, agrees with the infimum over~$k$, and extends first to rational and then to real arguments by homogeneity and the Lipschitz bound. The lower bound~\eqref{b:length} gives~$\mu(z)\ge c|z|$. This proves that~$\mu$ is a norm. It has all the symmetries of the square.

\begin{proposition}\label{b:ordinary}
Assume~\eqref{W}. For~$z\ne0$, $n=|z|$, and~$u\ge1$,
\begin{align}
 \PP\big(|T(0,z)-a(z)|>C(\sqrt{nu}+u)\big)&\le e^{-u}\,,\label{b:tail}\\
 0\le a(z)-\mu(z)&\le C\sqrt{n\log(2+n)}\,.\label{b:mean}
\end{align}
\end{proposition}

The second estimate is useful here even in directions where the shape could have a corner. In the plane there is a short way of passing from the first estimate to the second. It uses a chord with exactly half the displacement of a curve.

\begin{proof}
\step{Concentration}
First restrict to paths of at most~$C_0 n$ edges, and call the resulting minimum~$Y$. This depends on finitely many weights. By~\eqref{b:length} and~\eqref{b:pres}, for~$C_0$ sufficiently large the restriction changes the answer with probability at most~$C e^{-c n}$. The change in the mean is at most~$C e^{-c' n}$ by Cauchy--Schwarz and the second moment bound from a prescribed path.

For~$Z>0$ write~$\Ent Z=\E[Z\log Z]-\E Z\log\E Z$. The product inequality~$\Ent Z\le\sum_e\E\Ent_e Z$ uses entropy in one coordinate with the others held fixed. It follows by iterating the identity for entropy conditional on one coordinate and using convexity of the entropy functional on the remaining variables. That convexity follows, for example, from the joint convexity of~$x\log(x/y)$ for~$x,y>0$.

Let~$Y'$ use an independent replacement~$\tau'_e$ of just edge
… [2781 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

217 notes/orig.tsv
\clearpage
\phantomsection
\addcontentsline{toc}{section}{References}
\begin{thebibliography}{99}
\raggedright
\bibitem{Ale} K.~S.~Alexander, \emph{Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension}, \href{https://arxiv.org/abs/2001.08736}{arXiv:2001.08736}.

\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.

\bibitem{ABI} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:17:43</summary>

````text
<current_time_reminder>It is 2026-12-13 08:17:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:17:48*

````text
exec
await eval(load("build"))("intro basic")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:

test words 2009 lines 317 labels 24
unused 16 b:ordinary, basics, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, th:bm, th:coll, th:main, th:tails, th:wander
unused source 15 AB, ABG, ABI, AD, Ale, BGHH, BK, DCTT, DEP, Elb, J, Mar, RSZZ, vBK, zhang
Output written on test.pdf (5 pages, 237675 bytes).
Pages:           5
File size:       237675 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:17:50</summary>

````text
<current_time_reminder>It is 2026-12-13 08:17:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:17:52*

````text
exec
await eval(load("bv"))([3,4],775)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:17:53</summary>

````text
<current_time_reminder>It is 2026-12-13 08:17:53 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:17:58 UTC

The first proof section now includes a short planar argument for the error in the mean passage time. Every continuous path from \(0\) to \(2z\) contains a subpath with displacement \(z\). That lets us compare the mean at successive lengths without using any curvature information.

*Tool call — 2026-12-13 08:18:01*

````text
exec
await eval(load("b"))("sed -n '488,573p' ../../corridors.tex; sed -n '409,503p' ../../scales.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4596)
Total output lines: 181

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
Substituting~$f$ for~$J$ on the right, the second term is at most~$C\exp(-c_1 R/(2L^{C_3}))$ for large~$h$. The dyadic sum with~$f$ is exponentially small in~$R$. At fixed~$N,I$ the supremum of~$J(u)/f(u)$ for~$u\ge h_0$ is finite by~\eqref{apriori}. Dividing~\eqref{finalrec} by~$f(h)$ and taking this supremum bounds it by one plus half itself for a fixed sufficiently large~$h_0$, uniformly in all parameters. Monotonicity below~$h_0$ proves~\eqref{subexp}.
\end{proof}

\section{Consequence for vertical shifts}\label{shift}

Let~$H_p$ be one plus the sum of strip weights on all edges internal to~$B(p,10)$. We have
\begin{equation}\label{integrable}
 \int_\R \E\sum_p H_p\one_{E_p(H_p,c)}\,\diff c\le C .
\end{equation}
Indeed, for large dyadic~$h$ and~$h/2<H_p\le h$, use allowance~$h$. For centers regular above~$h$ apply Lemma~\ref{eraselemma} at~$h$ with~$\mathcal E_p=\{H_p>h/2\}$ of proba
… [12350 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:18:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:18:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:18:05*

````text
exec
await eval(load("b"))("sed -n '563,580p' ../../corridors.tex; sed -n '340,478p' ../../corridors.tex",5600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

The two faces are~$l=0,N$, the translation in Corollary~\ref{move} is by one in the~$j$ coordinate with either sign, and~$\mt$ is the norm of the physical vector corresponding to~$(0,1)$.
\end{cor}

\begin{proof}
These are unimodular changes of coordinates of the square lattice, with planar straight edges. Use the maximum norm, squares, tubes and coordinates of vertices in the new coordinates. Every step has length one in this norm and changes each coordinate by at most one. For~\eqref{gap} and the shortest path in the rate argument, use physical coordinate sum norm, which is at most three times the new maximum norm. Thus in the rate argument weights within~$c_3/8$ still suffice. Likewise in the prescribed path estimates use the corresponding fixed multiple in the length bounds. Neither the concentration estimates nor strict comparison are changed apart from constants. The interval decompositions, path covers and rate comparisons are in the new coordinates with the same proofs.

For the strip and rectangle arguments a step of~$(0,\pm1)$ can be made in two edges via either adjacent column, staying between the two heights. Thus in any lattice rectangle with at least two columns, all pairs have paths inside of length at most~$|l_1-l_2|+2|j_1-j_2|$, first moving horizontally and then using these steps. This also supplies the short paths in the definition of~$H_p$. No edge lies on the vertical faces, and all edges and interior vertices stay between them on a path stopped at first crossing. The planarity argument uses only the ordered vertices on these faces. Every other estimate uses the preceding bounds or depends only on the edge labels and product law. This proves the assertions.
\end{proof}

\begin{thebibliography}{10}\raggedright
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
\bibitem{vBK} J.~van den Berg and H.~Kesten, \emph{Inequalities for the time constant in first-passage percolation}, Ann. Appl. Probab. \textbf{3} (1993), 56--80.
\bibitem{Mar} R.~Marchand, \emph{Strict inequalities for the time constant in first passage percolation}, Ann. Appl. Probab. \textbf{12} (2002), 1001--1038.
\bibitem{lat} \emph{Competition and the fluctuation scale on the square lattice}, companion research draft.
\bibitem{pen} \emph{Endpoint penalties and fluctuations in planar lattice first-passage percolation}, companion research draft.
\end{thebibliography}
\end{lemma}

\begin{proof
… [14834 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:18:05</summary>

````text
<current_time_reminder>It is 2026-12-13 08:18:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:18:17</summary>

**Checking K3,3 disjointness**

</details>

*Tool call — 2026-12-13 08:19:11*

````text
exec
await eval(load("tx"))("basic",String.raw`
\subsection{Edges on which a decrease is possible}\label{b:heavysec}

Fix any~$v_*>\Tmin$ with~$\nu([v_*,\infty))>0$. Such a threshold exists under~\eqref{U}. Call edges at or above the threshold heavy. Add one to each heavy weight, denoting the new distance and norm by~$T^+$ and~$\mu^+$. We will often use a comparison of the two distances in a box of a given size even though the path in that box was selected using information from outside it.

\begin{lemma}\label{b:strict}
Under~\eqref{U}, for all~$v\in\R^2$,
\begin{equation}\label{b:strictest}
 \mu^+(v)-\mu(v)\ge c|v|\,,
 \qquad \mu(v)-\Tmin |v|_1\ge c|v|\,.
\end{equation}
Every walk~$\pi$ between~$x$ and~$y$ with~$T(\pi)\le T(x,y)+h$ has at least~$T^+(x,y)-T(x,y)-h$ heavy traversals, counted with multiplicity.
\end{lemma}

\begin{proof}
The deterministic assertion follows by testing~$\pi$ in the increased weights. For the strict comparison apply Jacquet's pattern theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law. Its support is finite-valued almost surely and its atom at the minimum is unchanged. The pattern consists of a single horizontal bond of weight at least~$v_*+1$. It has positive probability and satisfies the two-face condition of~\cite[Definition~1.2]{J}, with exterior normals~$-e_1,e_1$. With probability at least~$1-Ce^{-c|z|}$ every geodesic in the increased field from~$0$ to~$z$ uses at least~$c|z|$ such bonds. Testing one of these paths in the old field gives~$T^+(0,z)-T(0,z)\ge c|z|$ on that event. Taking expectations along integer multiples and then using continuity proves the first inequality.

In the original field every geodesic has at least~$T^+(0,z)-T(0,z)$ heavy edges. Hence
\begin{equation*}
 T(0,z)\ge \Tmin |z|_1+(v_*-\Tmin)\big(T^+(0,z)-T(0,z)\big)\,.
\end{equation*}
This yields the second inequality by the same limiting argument.
\end{proof}

The distinction between~$T$ and~$T^+$ permits a useful extension. Suppose~$x,y$ are a distance of order~$r$ apart and a path joining them has cost at most~$\mu(y-x)+o(r)$. A lower bound~$T^+(x,y)\ge\mu^+(y-x)-o(r)$ alone guarantees order~$r$ heavy edges on the path. By~\eqref{b:tail} this lower bound, even with error~$r^{3/4}$, holds simultaneously for polynomially many prescribed pairs with overwhelming probability.

\subsection{Two product inequalities}\label{b:product}

We use positive association for increasing events and also for decreasing events, always with respect to the edge weights. For two increasing functions the statement follows for one coordinate by taking the expected product of the differences on two independent copies. Iterating conditional expectations gives the finite product statement. Approximation by conditional expectations on increasing finite sets of coordinates gives the countable case. In particular we may concatenate events of cheap connections at deterministic locations at a probability at least the product, even where the sets of edges overlap.

In the other direction we use the van den Berg--Kesten inequality~\cite{BK}. Suppose each of finitely many events asks for a path satisfying an upper bound on its cost. The allowed paths and the bound on each are deterministic. The probability of witnessing all the events on edge-disjoint paths is at most the product of their probabilities. Different paths can visit the same vertex. The statement also applies to a walk, with the whole set of edges used by that walk serving as its witness.

Here are details for general weights. It suffices to treat finite lists of possible walks and non-strict inequalities, by exhaustion and approximation of strict bounds from below. Represent the weights by quantiles of independent uniform variables. Approximate each uniform variable from below by its first~$l$ binary digits, using the lower endpoint of the support for quantile zero. The resulting variables increase to the given weights almost surely, since the quantile function has at most countably many discontinuities. The events for these approximations are decreasing in independent bits. Disjoint paths use disjoint sets of bits. Apply~\cite{BK} with the order of the bits reversed, iterating the inequality since disjoint occurrence of increasing events is increasing. Then let~$l\to\infty$. This argument allows the same event to appear several times.

\subsection{Strip conventions and planarity}\label{b:strips}

A strip of integer length~$N\ge2$ consists of the portion of the lattice between columns~$0$ and~$N$, with vertical edges on both faces deleted. Translation of this convention is understood. Write~$d$ for its metric, allowing zero distances between different vertices, and
\begin{equation}\label{b:D}
 s_i=(0,i)\,,\quad z_j=(N,j)\,,\quad D_N(i,j)=d(s_i,z_j)\,.
\end{equation}
The notation~$z_j$ for a point on the last face is local to crossings in a fixed strip. Consecutive strips have independent edge sets. A path from one face to the other visits each face only at its endpoint, since a boundary vertex has degree one. Inside a strip paths can go in either direction. A unit strip, if needed, has only horizontal edges, with infinite cost for a crossing between distinct heights.

We will need a second choice of faces in the argument that precedes differentiability. Allow lattice coordinates~$(l,j)$ in a unimodular basis with steps
\begin{equation}\label{b:oblique}
 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
\end{equation}
Take~$0\le l\le N$. These faces have no edges along them, and individual boundary vertices can now have degree two. We use this choice only where expressly indicated. The norm in these coordinates is~$\mu$ applied to the physical vector, and~$\mv$ denotes the value of the norm at the transverse basis vector~$(0,1)$, equal to~$\mu(e_2)$ in ordinary coordinates. All coordinate lengths are uniformly comparable. In particular the physical coordinate sum norm is at most three times the maximum norm in either choice of c
… [2371 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:


test words 3175 lines 376 labels 32
unused 24 b:D, b:heavysec, b:monge, b:oblique, b:ordinary, b:product, b:strict, b:strictest, b:strips, basics, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, th:bm, th:coll, th:main, th:tails, th:wander
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (8 pages, 253519 bytes).
Pages:           8
File size:       253519 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:24</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:22:27*

````text
exec
text([load("b"),load("tx"),load("build"),load("bs")]);await eval(load("b"))("cat notes/start.md SPINE.md layout; tail -50 src/basic.tex; grep 'Warning\\|Overfull\\|Output written' out/test.log",5500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async (name,s,mode=\">>\")=>await eval(load(\"bf\"))(\"src/\"+name+\".tex\",s,mode)","async (parts=\"all\",max=2000)=>await eval(load(\"b\"))(\"bash run.sh \"+parts,max,30000)","async (dest,src,start,end,trans=(s=>s),how=\">>\")=>{let s=await eval(load(\"br\"))(\"../../\"+src+\".tex\");let i=typeof start===\"string\"?s.indexOf(start):s.split(\"\\n\").slice(0,start-1).join(\"\\n\").length+1,j=typeof end===\"string\"?s.indexOf(end,i+1):s.split(\"\\n\").slice(0,end).join(\"\\n\").length;if(i<0||j<=i)throw Error('ranges '+i+' '+j);s=trans(s.slice(i,j).trim());await eval(load(\"tx\"))(dest,\"\\n\"+s,how)}"]
08:15:30. Self-review report pushed to main cff839f, 50/50 anchors 4b4e60c. Preliminary 5 statements front intro (all latter numbers at n=[nt], sharp tail and dual-end BM NEW from ../review/{tails,brownian}.md) tested 3pp. Template Latin Modern CM & article as house style. All figures editable TikZ in src templates. Aim single page title + compact 2-col ToC, main theorem next page. Need decide once full manuscript. No second reader per request. No formal certification. User notices: manuscript-audit, latex-math-writing, build-proof-dependency-graph (only generic ideas), cross-section-consistency, statement-spine, exposition-standards, math-figures, visual-paper (not applicable website, no deployment) and math-paper-campaign all informed and read. Keep editorial notes in this folder. See BRIEF, SPINE, STYLE, NOTATION, layout. 
V8 current helpers b(cmd,max=3800,ms=10000), bf(file,data,how='>'), br(file)=read, be(file,s=>transform), tx('name',String.raw content,how='>>') writes src/name.tex, te('name',s=>transform), bs(dest,srcDraftWithoutExt,linestartOrStringIncl,lineendInclOrStringExcl,transform,how) RAW source slice, build('front intro' or default all, max=2000) sets out/test.pdf or planar.pdf; bv([1,2],width=910,name='test') raster view. Draft what we can from scratch and adapt with care proof-by-proof. Existing labels indexed in checks/review and references. All working builds are scratch fragments. No stamped major issue until full PRECHECKS. 
Main paper v1 target. Plan formal closure of front A in Part V via exact R proved later Part VI in logical order. Later theorem proofs in Part VII and VIII. Capital letter system. Mark self-review only. Commands invoked using await eval(load("tx"))(...), etc.
2026-12-13. PROVISIONAL main results and dependencies. Baseline in BRIEF. User asked for original proposed proof(s) and own review. No formal certification. Basic symbols in NOTATION. Use chronology only when essential. Extra steps flagged checks. 
Public theorem A. Under (U) no shape hypotheses, g∈C^{2,γ} on bounded charts with g'' bounded above and below by positive constants there, limi
… [13557 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:27</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:22:29*

````text
exec
await eval(load("b"))("cat BRIEF.md STYLE.md NOTATION.md src/{00,front,intro}.tex ../review/facet.md",7600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13. Scott's request: after own review, one beautifully written lattice paper with all results. No public release, no assumptions about authorship, no formal claims. Write as a proposed proof, independently readable, for probabilists and geometers. Primary scope iid square-lattice exponential useful weights. Additional directional results for other laws and qualitative shape under first moments. Standalone TeX + PDF with all vector drawings included, exact SHA256 and OTS receipts to research/ on main, user authorized research-only commits and pushes. No external messages or uploads. Blinded calendar commitments. No Lean operations. Shared machine, avoid heavy use, one small sequential TeX build at a time. 
Single canonical manuscript in checks/book/src, ordered by layout. Generated copies in out and at ../../planar.tex (at release only). Source drafts preserved in the 50 pairs in FPP-fluctuations research/archive. Baseline frozen b9fa79e80192219e9461c0a78385fe59813afd2e and self-review cff839fa8a9c23475a75d13084a127562f796031. Original texts for proofs and references, never public citations to internal drafts. Audit details ../review/*.md incl errata, local, core, pressure. All drafts provisional. SKILLs manuscript-audit, latex-math-writing, math-paper-campaign route A, statement-spine, exposition-standards, math-figures used as applicable. User specifically restricted checks to my own review. Thus no independent-reader or formal "freeze" claims, no website (visual-paper skill is for a website; borrow the principle of exact links only). 
Style from house, compare introductions in /home/scott/FPP-exponents/checks/{Isotropic,Curvature}.txt and ABG paper in ../references/geodesics.txt. TeX scripts and PDF raster checks locally. Major drafts only at integrated publication milestones. Further checks after this version tracked in notes and within research. The older preliminary drafts are retired as authorities. A verified hash or independent statement about a related Lean campaign never supports a mathematical judgment here. 
Key new proofs requiring detailed own review before including: ../review/facet.md replacing external shape results in principal theorem; ../review/tails.md and ../review/brownian.md for stronger consequences; ../review/localG.md adapting intrinsic to all previous local assumptions outside U. Avoid overclaim. No page limit; 210-275 pages plausible, include what's necessary including a generous front route; final number per measured PDF. Lattice early results to subsume by implication where possible. Everything provisional, no external referee claim. 
Use of time. Deadline 2026-12-14 05:25:23 UTC. At 08:11 UTC 13th 21h14m, about 2M tokens at current inference rate. Allow many contexts. Aim to finish principal TeX first, all remaining original results, new theorems, further review, aids, final release and OTS confirmation with ample time. No scripts running unattended. Verify BT
… [26272 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:29</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:29 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:22:34 UTC

I’m writing the strip comparison next. It’s the first place the proof uses the order of paths in the plane. I’ll spell out how ties are handled, since the argument needs to work for discrete edge weights too.

*Tool call — 2026-12-13 08:22:35*

````text
exec
await eval(load("b"))("cat ../../corridors.tex",12580)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 12607)
Total output lines: 571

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

\noindent This draft proposes a contact bou
… [37151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:35</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:22:38*

````text
exec
await eval(load("b"))("nl -ba ../../corridors.tex | sed -n '259,397p'; grep -nE 'section|contact|rate|independent' ../../power.tex; cat ../corridors-check.md",6900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7605)
Total output lines: 196

   259	 \sum t\le n(\mu(v)-a+\delta/4),\qquad
   260	 \sum r(u,t)\le n(I_v(a)+\delta/3).
   261	\]
   262	We used~$C\log(2m)/m\le\delta/10$ and large~$k$.
   263	
   264	Apply the convex hull theorem of Carathéodory to the average of these vectors~$(u,t,r(u,t))\in\R^4$. After multiplying by the number of pieces divided by~$n$, we have at most five triples~$(u_i,t_i,r_i)$ and nonnegative numbers~$\lambda_i$ satisfying
   265	\[
   266	 \sum\lambda_i\le C/m,\quad \sum\lambda_i u_i=v,\quad
   267	 \sum\lambda_i t_i\le\mu(v)-a+\delta/4,\quad
   268	 \sum\lambda_i r_i\le I_v(a)+\delta/3.
   269	\]
   270	At parameter values~$s=0,m,2m,\ldots$ up to~$\ell$, including~$\ell$ as the final value, require a cumulative number~$\lfloor s\lambda_i\rfloor$ of occurrences of piece~$i$. Concatenate the new pieces between parameter values in a fixed order. The endpoint at~$s$ differs from~$sv$ by at most~$5m$, and each batch has bounded size. All piece boxes stay within~$C m$ of~$[0,z]$. Finish by a prescribed path with at most~$10m$ edges to~$z$, requiring that all its weights be below a fixed finite constant of positive lower-tail probability. Its cost and its negative log probability are at most~$C m$. All piece events use deterministically translated boxes and are decreasing in the weights. By positive association their intersection, including the final correction, has negative log probability at most~$\ell(I_v(a)+\delta/3)+C m$. The total cost is at most~$\ell(\mu(v)-a+\delta/4)+C m$. Since~$h\ge C\delta^{-C}$ we have~$C m\le\delta h/2$ and the paths are in the required tube. Loops can be removed.
   271	\end{proof}
   272	
   273	\begin{prop}\label{onevstwo}
   274	Fix any large number~$M$. For a fixed sufficiently large~$P$, take
   275	\begin{equation}\label{lengths}
   276	 0<b\ll1,\qquad L=\exp(b^{-P}),\qquad
   277	 h\ge L^{C_1},\qquad \ell=\lceil L h\rceil .
   278	\end{equation}
   279	Here~$P,C_1$ can be chosen independently of~$M$, and the smallness threshold for~$b$ can depend on~$M$. For each~$z$ of length~$\ell$ there is a saving~$S=S(z,b,h)$ with
   280	\[
   281	  2M h\le S\le \mu(z)/2
   282	\]
   283	having both of the following properties.
   284	\begin{enumerate}
   285	\item With probability at least~$e^{-1.1b h}$ there is a path from~$0$ to~$z$ within~$\cR(z,h)$ of cost at most~$\mu(z)-S+h$.
   286	\item With probability at most~$e^{-1.7b h}$ there are two edge-disjoint paths, each between some~$u,w\in\cR(z,h)$ and of cost at most~$\mu(w-u)-S+M h$. The endpoints of the two paths may differ, and the paths may leave the tube.
   287	\end{enumerate}
   288	\end{prop}
   289	
   290	\begin{proof}
   291	Choose~$d_0=b/(100(M+C_2))$ with~$C_2$ a sufficiently large absolute constant depending on the norm. By~\eqref{quadrate},~\eqref{smallrate} and continuity there exists~$a\in(0,\exp(-d_0^{-A}))$ with
   292	\[
   293	 
… [24722 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:38</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:22:44*

````text
exec
await eval(load("b"))("head -110 src/basic.tex; sed -n '151,219p' ../../power.tex; cat run.sh; nl -ba ../../corridors.tex | sed -n '383,400p'",5000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Passage times and crossings}\label{basics}

The proof uses two properties of the weight law at quite different points. The exponential moment gives concentration on the scale of the square root of the distance. Usefulness ensures that a long geodesic contains a positive density of edges whose weights can be decreased. We begin by separating these inputs.

A walk may repeat edges. Its cost~$T(\pi)$ counts their weights with multiplicity. We use \emph{path} for a walk without repeated vertices and~$\#\pi$ for the number of edges. A walk can always be made into a path between the same endpoints by erasing loops, without increasing its cost. Except in the last part of the paper we work under~\eqref{U}. We specify which preliminary estimates hold under the weaker assumption
\begin{equation}\label{W}\tag{W}
 \nu(\{0\})<p_c\,,
 \qquad \E e^{b\tau_e}<\infty\quad\text{for some }b>0\,.
\end{equation}
We use~$c,C$ for positive constants which can change from line to line. Where~$c$ denotes a time lag we use~$c_1,c_2,\ldots$ for small constants. Bounds are uniform in translations and in the indicated ranges of the directions. We say an event has overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.

\subsection{Two elementary scales}

Under~\eqref{W}, Kesten's length bound~\cite[Proposition~5.8]{K86}, in the form recalled in~\cite[p.~77]{ADH}, gives
\begin{equation}\label{b:length}
 \PP\big(\exists\text{ path }\pi\text{ from }0,\ \#\pi\ge r,\ T(\pi)\le c r\big)
 \le C e^{-c r}\qquad(r\ge1)\,.
\end{equation}
One can use~$c\,\#\pi$ in the cost test by summing the estimate over the possible lengths. For a prescribed path with~$l$ edges the exponential moment gives
\begin{equation}\label{b:pres}
 \PP(T(\pi)>C l+u)\le C\exp(-c(l+u))\qquad(u\ge0)\,.
\end{equation}
In particular minima are attained in every connected subgraph, almost surely simultaneously for all such subgraphs. Indeed from any fixed start there are only finitely many paths below each fixed cost.

Let~$a(z)=\E T(0,z)$. Stationarity and the triangle inequality give subadditivity, and~$a(z)\le |z|_1\E\tau_e$. Thus the limit defining~$\mu$ exists on~$\Z^2$, agrees with the infimum over~$k$, and extends first to rational and then to real arguments by homogeneity and the Lipschitz bound. The lower bound~\eqref{b:length} gives~$\mu(z)\ge c|z|$. This proves that~$\mu$ is a norm. It has all the symmetries of the square.

\begin{proposition}\label{b:ordinary}
Assume~\eqref{W}. For~$z\ne0$, $n=|z|$, and~$u\ge1$,
\begin{align}
 \PP\big(|T(0,z)-a(z)|>C(\sqrt{nu}+u)\big)&\le e^{-u}\,,\label{b:tail}\\
 0\le a(z)-\mu(z)&\le C\sqrt{n\log(2+n)}\,.\label{b:mean}
\end{align}
\end{proposition}

The second estimate is useful here even in directions where the shape could have a corner. In the plane there is a short way of passing from the first estimate to the second. It uses a chord with exactly half the displaceme
… [16747 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:44</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:22:51*

````text
exec
text([load("bf"),load("te")]);await eval(load("b"))("cat assemble.py; cat /home/scott/.codex/skills/latex-math-writing/references/writing-rules.md | head -150")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (file,t,mode=\">\")=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load('b'))('cat '+mode+' '+file+\" <<'__B_END__'\\n\"+t.trimEnd()+'\\n__B_END__')}","async (name,s)=>await eval(load(\"be\"))(\"src/\"+name+\".tex\",s)"]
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
4. Compatible local manuscript conventions and explicit
… [8549 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:22:51</summary>

````text
<current_time_reminder>It is 2026-12-13 08:22:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:23:48*

````text
exec
await eval(load("tx"))("contact",String.raw`\section{Two competing families of paths}\label{contacts}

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

Let~$f,g$ be square-integrable random variables. We will use the identity
\begin{equation}\label{c:int}
 \int_{-M}^M\min(f,g+c)\,\diff c
 =M(f+g)-\frac{M^2}2-\frac{(f-g)^2}2
   +\frac{\big(|f-g|-M\big)_+^2}2\,.
\end{equation}
Indeed, the two affine costs cross at~$c=f-g$. The last term accounts for a crossing outside the interval. Take~$f=F_{N,q}(i)$ and~$g=F_{N,q}(j)$, for~$i<j$. If we raise the lower start by one and write~$f'=F_{N,q}(i+1)$, stationarity cancels the term linear in~$M$. Thus
\begin{multline}\label{c:onediff}
 \lim_{M\to\infty}\int_{-M}^M
 \big(\E\min(f',g+c)-\E\min(f,g+c)\big)\,\diff c\\
 =\frac12\E(f-g)^2-\frac12\E(f'-g)^2\,.
\end{multline}
It suffices to bound the left side from above by a constant and sum over~$i$ up to~$j-1$.

Here is the coupling we will use. Grow the two populations in increasing order of arrival time. As each edge is reached, transfer its weight to a new field, moving it up one step if it is reached by the lower population. The new field still has the product law, because the decision where to put a weight is made before reading it. We may lose an edge of the winning path if its place was taken by an edge of the other type. We will bound the total loss, integrated over~$c$, by counting places where both populations reach the vicinity of a nearly optimal path.

\subsection{Offers and contacts}\label{c:def}

It will be useful to move a whole interval of starts. On a finite integer interval~$I$ give each~$s_i$ two offers, $G_1(i)$ and~$G_2(i)+c$, and each~$z_j$ an additional cost~$f_0(j)$. Require
\begin{equation}\label{c:lip}
 \max\{\Lip G_1,\Lip G_2,\Lip f_0\}\le\mv-\kappa\,,
 \qquad G_1-G_2\ \text{strictly increasing on }I\,.
\end{equation}
The functions are given on~$\Z$. Alternatively allow a single start for each family, with the first strictly below the second and arbitrary offers, keeping only the restriction on~$f_0$. Write~$I_1=I_2=I$ in the first case and use the respective singletons in the second. Define
\begin{align*}
 A_i(x)&=\min_{j\in I_i}\big\{G_i(j)+d(s_j,x)\big\}+c\one_{\{i=2\}}\,,&
 D(x)&=\min\{A_1(x),A_2(x)\}\,,\\
 V(x)&=\min_{j\in\Z}\{d(x,z_j)+f_0(j)\}\,,&
 U&=\min_x\{D(x)+V(x)\}\,.
\end{align*}
We call~$D(x)$ the arrival time and~$V(x)$ the remaining cost. A route is a walk with its initial and terminal costs included. Write~$u_i$ for the minimum of family~$i$ alone with the lag omitted. Thus~$U=\min(u_1,u_2+c)$.

If~$A_i(x)$ is strictly smaller than the other arrival, call~$x$ of strict type~$i$. Every vertex of a minimizing prefix to~$x$ has the same strict type. Otherwise substituting a prefix of the other type would contradict strictness. All starts used on strict prefixes of type~$1$ lie below those of type~$2$ by~\eqref{c:lip}. Almost surely the lags at which there is a tie between families at some vertex or at the terminal minimum form a countable set. All assertions integrated over the lag can therefore ignore these ties. There can be arbitrarily many ties within a family.

\begin{definition}\label{c:contact}
A contact at~$x$ with allowance~$h\ge1$ is the event
\begin{equation}\label{c:E}
 E_x(h,c)=
 \left\{D(x)+V(x)\le U+h\,,\
 \begin{array}{c}
 \text{both strict types occur within}\\
 \text{passage time }h\text{ of }x
 \end{array}\right\}\,.
\end{equation}
Call vertices of the two strict types in the closed~$d$-ball witnesses. Set
\begin{equation}\label{c:J}
 J(h)=\int_\R \sum_x\PP(E_x(h,c))\,\diff c\,,
\end{equation}
summing over the vertices of the strip.
\end{definition}

Both~$D$ and~$V$ are~$1$-Lipschitz in~$d$. At a contact, from either witness we can go via~$x$ to the right face at total cost, including the prefix, at most~$U+3h$. In particular
\begin{equation}\label{c:band}
 E_x(h,c)\ \Longrightarrow\ |u_1-u_2-c|\le3h\,.
\end{equation}
The bound we need on the number of such places is uniform in the number and separation of the starts.

\begin{theorem}[Contact estimate]\label{c:main}
Assume~\eqref{U}. There is~$a>0$ such that
\begin{equation}\label{c:bound}\tag{$\cts_a$}
 J(h)\le C\exp\left(\frac{C h}{(\log(2+h))^a}\right)
 \qquad(h\ge1)\,.
\end{equation}
The constants are uniform in the two strip conventions, the lengths and the offers above. They can depend on~$\kappa$ and the law.
\end{theorem}

Sections~\ref{rates} and~\ref{redraw} will prove this theorem. The fact that~$\log J(h)=o(h)$ as an upper bound will suffice for Theorem~\ref{c:stat}. We retain the logarithmic factor because later we must move starts by a distance which grows with the length of the strip.

\paragraph{Finiteness.}
For each fixed strip and finite start sets we have
\begin{equation}\label{c:apriori}
 J(h)\le C_{N,I_1,I_2}(1+h)^3\,.
\end{equation}
Indeed fix a start and compare with the horizontal path. Its cost before endpoint prices is at most~$C N+Y$ 
… [939 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:23:48</summary>

````text
<current_time_reminder>It is 2026-12-13 08:23:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:23:54*

````text
exec
await eval(load("b"))("cat /home/scott/.codex/skills/math-figures/SKILL.md | head -105; cat src/bibliography.tex",1800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1891)
Total output lines: 101

---
name: math-figures
description: Design, build and review figures and animations for mathematical papers and their companion websites — editable TikZ figures in the paper's notation, interactive figures, and pedagogical animations — under one rule, that a visual earns its place only by expressing a mathematical idea or teaching one. Use when proposing, drawing, revising, reviewing or animating any figure for a mathematical manuscript, talk or visual paper, or when deciding whether a figure should exist at all.
---

# Mathematical Figures and Animations

**A figure or an animation has value only if it adds mathematical insight or is
pedagogical. Otherwise it is useless.** It is never an aesthetic addition. Every
visual must express one mathematical idea that the text states and the picture makes
immediate: a mechanism, a geometry, a comparison of scales, the order of steps in a
proof. A visual that only decorates, restates a formula as a shape, or shows that
something "looks nice" is not made, however attractive. Remove a figure that fails
this test even if it is finished.

## Workflow

1. **Understand the step.** Read the proof or argument the visual would serve until
   you can state what it does and why it works.
2. **State the idea in one sentence** and the question the visual answers ("why is the
   error term small after this step?"). Record both in a figure-notes file before
   drawing anything.
3. **Apply the value test** of [value and design](references/value-and-design.md). No
   idea, or an idea the text already makes immediate: no figure.
4. **Design the encoding**: what each visual element stands for, which parts are
   exact, which are schematic, which are illustrations (simulated or sample data), and
   where the formulas go (usually the caption, not the drawing).
5. **Build**: static paper figures as editable TikZ in the paper's notation ([static
   figures](references/static-figures.md)); animations as scripted videos with
   chapters and banners ([animations](references/animations.md)); figures for a
   website per the `visual-paper` skill's [figures
   reference](../visual-paper/references/figures.md).
6. **Check against the source**: notation verbatim, every number, sign, factor and
   constant, rendered at the real text width.
7. **Independent review** with the concrete checklist in
   [review](references/review.md); record each correction and why.
8. **Author approval.** A figure is finished only on the authors' word. Integrate it
   into the manuscript only when asked; never edit the paper otherwise.

## Non-negotiable rules

- **One idea per visual**, stated in words before drawing; several ideas need several
  panels or several visuals.
- **The paper's notation, verbatim**, through its own macros; no symbol that the paper
  does not define, and none left undefined in the caption or on screen.
-
… [4344 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:23:54</summary>

````text
<current_time_reminder>It is 2026-12-13 08:23:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:24:00 UTC

The paper now starts the comparison with an exact identity. Integrating the winning cost over the delay between two starts produces half the squared difference of their passage times. That shows the reader why counting contacts can control fluctuations before we introduce the longer geometric proof.

*Tool call — 2026-12-13 08:24:09*

````text
exec
await eval(load("bf"))("notes/figures.md",`Fig c:arms. Question: where does planarity enter the quantitative contact bound? One idea: between two disjoint balls, three connected sets joining them cannot all touch the outer face. Exact K2,3 graph topology. Schematic after contraction, not a simultaneous strip configuration. Color/dash coding illustrative. Labels B_x, B_y defined as contracted d balls, arms pair = one exterior connected set, exact number three. No actual impossible planar embedding of K3,3. Own review only, user requested integrated paper. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:24:09</summary>

````text
<current_time_reminder>It is 2026-12-13 08:24:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:25:05*

````text
exec
await eval(load("tx"))("contact",String.raw`
\subsection{The order of the contacts}\label{c:top}

We can count contacts in any fixed interval of arrival times. The difficulty will be to make the location of such an interval recoverable from the environment.

\begin{lemma}\label{c:order}
In a common field, at the same lag and allowance, any two contacts~$x,y$ satisfy
\begin{equation}\label{c:plan}
 d(x,y)\le |D(x)-D(y)|+10h\,.
\end{equation}
\end{lemma}

\begin{proof}
At each contact take the two minimizing prefixes to its strict witnesses and a minimizing tail from the contact to the right face. On a prefix for~$x$ and on its tail, respectively, we have
\begin{equation*}
 D(z)\le D(x)+2h-d(x,z)\,,
 \qquad D(z)\ge D(x)+d(x,z)-h\,.
\end{equation*}
The first inequality follows by going from~$z$ to the witness and then to~$x$. The second follows from~$D(z)+V(z)\ge U$ and optimality of the tail.

Suppose~\eqref{c:plan} fails. These estimates imply that a prefix and a tail belonging to different contacts are disjoint. A prefix and tail for the same contact~$x$ can intersect only in~$B_x=\{z:d(x,z)\le2h\}$. The balls~$B_x,B_y$ are disjoint, and every arm misses the other ball. For instance, a prefix for~$x$ reaching~$z\in B_y$ would give~$D(y)-2h\le D(x)+4h-d(x,y)$. Also any two prefixes of opposite types are disjoint by strictness.

Extend the used starts horizontally to the left of the strip. Join the two type~$1$ starts there on a vertical line and do the same for type~$2$. The vertical intervals are disjoint by the order of the starts. Coincident starts of the same type cause no difficulty. Extend the tails past the right face and join them in the same way. Follow each arm from outside the strip just up to its first entry into its own ball.

This leaves three disjoint connected sets outside the balls, each adjacent to both balls and accessible from the outer face. Add a vertex in that face with edges to the three sets. Each ball is connected by minimizing paths and is finite almost surely by~\eqref{b:length}. Contracting the sets and the balls gives a~$K_{3,3}$ minor of a finite planar graph, a contradiction. Figure~\ref{fig:arms} shows the obstruction.
\end{proof}

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \coordinate (x) at (-3.35,0);
 \coordinate (y) at (3.35,0);
 \draw[pathA] (x) .. controls (-2.5,1.04) and (-1.7,1.15) .. (0,1.15)
                    .. controls (1.7,1.15) and (2.5,1.04) .. (y);
 \draw[pathB] (x) .. controls (-2.5,-1.04) and (-1.7,-1.15) .. (0,-1.15)
                    .. controls (1.7,-1.15) and (2.5,-1.04) .. (y);
 \draw[line width=1.1pt] (x) -- (y);
 \foreach \i in {x,y}{\node[draw,circle,fill=window,minimum size=8mm,inner sep=.3mm] at (\i) {$B_{\i}$};}
 \foreach \i in {-1.15,0,1.15}{\node[markpoint,inner sep=2pt] at (0,\i) {};}
 \node[above=2pt] at (0,0) {enclosed};
 \node[above=2pt] at (0,1.15) {outer face};
 \node[below=2pt] at (0,-1.15) {outer face};
\end{tikzpicture}
\caption{The graph after contraction, before adding the exterior vertex. Each black dot represents a pair of arms joined outside the strip. In any planar drawing one of the three dots is separated from the outer face.}\label{fig:arms}
\end{figure}

\subsection{Replacing an exceptional square}\label{c:regular}

At a fixed site, an unlikely local event can be estimated directly. At a contact, its probability may be much larger, since the optimizing paths have already selected the site. We give a version of the estimate which sums over contacts. Its price is an increase in the allowance in~\eqref{c:E}.

Let~$B(x,r)$ denote the closed square of radius~$r$ in the maximum norm~$\mx{\cdot}$, intersected with the strip when working there. All squares are in the chosen coordinates. Choose~$\epsilon_*>0$ sufficiently small compared to~$\kappa$ and~$\min_{\mx{v}=1}\mu(v)$. At a large dyadic radius~$r$ impose the following tests at~$x$ for every~$u,v\in B(x,r)$,
\begin{equation}\label{c:coarse}
 \mu(v-u)-\epsilon_* r\le d(u,v)\le C r\,.
\end{equation}
We use a local event implying these inequalities. Test the upper bound along prescribed paths within the square. For the lower bound test paths in~$B(x,C_* r)$ and exclude paths from the smaller square to the boundary of the larger one of cost less than~$C' r$, with~$C'$ larger than all the norm values in~\eqref{c:coarse} divided by~$r$. Here boundary means distance~$C_*r$ from~$x$, taking~$C_*$ a large integer. The failure probability is at most~$C e^{-c_1 r}$ by~\eqref{b:pres}, \eqref{b:tail} and~\eqref{b:length}. Call~$x$ regular from~$r$ if these local events hold at every dyadic radius at least~$r$. The lower estimate at any intermediate radius~$s\ge r$ then loses at most~$2\epsilon_* s$.

\begin{lemma}[Replacement]\label{c:erase}
Let~$r\ge h$ be large and dyadic. For each vertex~$x$ let~$\mathcal E_x$ depend only on edges internal to~$B(x,C_* r)$, be independent of the lag in its definition and have probability at most~$\epsilon$. Then
\begin{equation}\label{c:erasebd}
 \int_\R\sum_x\PP\big(E_x(h,c),\ x\text{ regular from }2r,\ \mathcal E_x\big)\,\diff c
 \le C\epsilon\big(r^3+J(Cr)\big)\,.
\end{equation}
The size constant~$C_*$ can be increased, changing~$C$.
\end{lemma}

\begin{proof}
Within distance~$C_4 r$ of either endpoint of the starting interval or either singleton start, count the sites directly. Integration over~$c$ costs at most~$6h$ per site in each field by~\eqref{c:band}, so their total contribution is at most~$C\epsilon r^3$. We choose~$C_4$ at the end.

For any other~$x$ fix the lag and the weights outside the internal edges of~$B(x,C_*r)$. Suppose one filling realizes the contact and the stated regularity. Draw a fresh independent filling. With conditional probability at least~$1/2$ all pairs in the square can be joined inside it with cost at most~$C_5 r$, by~\eqref{b:pres}. We show that every such filling realizes~$E_x(Cr,c)$.

For the old filling the upper estimate~\eqref{c:coarse} at a larger dyadic
… [2709 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:25:05</summary>

````text
<current_time_reminder>It is 2026-12-13 08:25:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:25:09*

````text
exec
await eval(load("build"))("intro basic contact")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

test words 5252 lines 560 labels 56
undefined 2 rates, redraw
unused 37 b:D, b:heavysec, b:monge, b:oblique, b:ordinary, b:product, b:strict, b:strictest, basics, c:J, c:bound, c:contact, c:def, c:erase, c:flat, c:int, c:integration, c:main, c:onediff, c:order, c:regular, c:top, contacts, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, th:bm, th:coll, th:main, th:tails, th:wander
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (12 pages, 319458 bytes).
Pages:           12
File size:       319458 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:25:10</summary>

````text
<current_time_reminder>It is 2026-12-13 08:25:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:25:14*

````text
exec
await eval(load("b"))("grep 'fig:arms' out/test.aux; cat /home/scott/.codex/skills/latex-math-writing/references/banned-words.md | head -80")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{fig:arms}{{1}{10}{The graph after contraction, before adding the exterior vertex. Each black dot represents a pair of arms joined outside the strip. In any planar drawing one of the three dots is separated from the outer face.\relax }{figure.caption.61}{}}
# Banned words

These words must not appear in a mathematics research paper. The ban covers
every part of the paper a reader sees: title, abstract, body, theorem
statements, proofs, footnotes, captions, section titles, acknowledgements, and
comments in the TeX source if it is distributed. It also covers inflected
forms (plural, past tense, participle, adverb) unless an entry says otherwise.

Do not swap a banned word for a synonym of the same kind. Say what is meant
mathematically: name the estimate, the quantity, the step, or the comparison.

## Absolute

**ledger** and **certificate** are banned in every context and every form:
ledger(s); certificate(s), certify, certifies, certified, certification.

## List

A qualifier in parentheses limits the ban to that use. An entry without one is
banned in every sense.

- bridge / bridging (figurative)
- budget
- certificate / certifies
- champion (verb)
- clock (figurative)
- collar
- comprehensive (as filler)
- consumer
- crank / crank out
- cutting-edge
- deep dive
- delve
- driver / drivers / driving (figurative)
- extinction
- foster
- game-changer
- gap (any sense; "the spectral gap" only as a fixed technical term of art)
- garner
- gate / gating / gatekeeper
- groundbreaking (as filler)
- harness (verb)
- holistic
- illuminate
- intricate
- landscape (figurative)
- ledger
- lens (figurative)
- leverage (verb or noun)
- marching (figurative)
- multifaceted
- navigate (figurative)
- no go / no-go
- nuanced
- panorama
- paradigm / paradigm shift
- pivotal
- producer
- ridge
- robustly
- schedule
- seamless / seamlessly
- shed light on (as filler)
- showcase
- spearhead
- state-of-the-art
- synergy
- tapestry
- toolkit
- transformative
- under the hood
- underpins
- underscore / underscores
- unlock
- unprecedented
- workhorse

## Check

Run this on the changed TeX files before accepting a draft. Then judge every

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:25:14</summary>

````text
<current_time_reminder>It is 2026-12-13 08:25:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:25:17*

````text
exec
await eval(load("bv"))([10],830)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:25:17</summary>

````text
<current_time_reminder>It is 2026-12-13 08:25:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:25:23 UTC

I’ve added a diagram for the planarity step and checked it in the rendered draft. It shows why two widely separated contacts at similar arrival times are impossible. Once the paths are joined outside the strip, one of the three connections has to be enclosed.

*Tool call — 2026-12-13 08:25:48*

````text
exec
await eval(load("tx"))("contact",String.raw`
\subsection{Moving the starting points}\label{c:move}

We now deduce Theorem~\ref{c:stat} from Theorem~\ref{c:main}, including a version for the two families. Let~$H_x$ be one plus the sum of strip weights on the edges internal to~$B(x,10)$. We claim that
\begin{equation}\label{c:integrable}
 \int_\R\E\sum_x H_x\one_{E_x(H_x,c)}\,\diff c\le C\,.
\end{equation}
For large dyadic~$h$ and~$h/2<H_x\le h$, use allowance~$h$. For centers regular from~$2h$, apply Lemma~\ref{c:erase} at~$h$ with~$\mathcal E_x=\{H_x>h/2\}$ of probability at most~$C e^{-c_1 h}$. For the other centers sum over the largest failing dyadic radius~$r\ge2h$, applying the same lemma with the failure of the local test as~$\mathcal E_x$. This bounds the contribution from this range by
\begin{equation*}
 Ch\sum_{r\ge h\ {\rm dyadic}}e^{-c_1 r}\big(r^3+J(Cr)\big)\,.
\end{equation*}
The sum over~$h$ is finite by~\eqref{c:bound}. Bounded values of~$H_x$ are covered directly by the same theorem.

Suppose family~$1$ moves by~$\sigma=\pm1$ in the second coordinate. In the interval case we allow its new starts in~$I+\sigma$ with the unchanged function~$G_1$ evaluated there. In the singleton case just specify its new offer at the displaced point. Family~$2$ is unchanged. Let~$U'$ be the new minimum, in a field to be coupled with the old one.

\begin{proposition}\label{c:shift}
For almost every~$c$ there is a coupling of the two product fields such that
\begin{align}
 U'&\le U+\sum_x H_x\one_{E_x(H_x,c)}\nonumber\\
 &\quad +\one_{\{u_1<u_2+c\}}\big(G_1(i+\sigma)-G_1(i)+f_0(j+\sigma)-f_0(j)\big)\,.\label{c:cost}
\end{align}
Here~$i,j$ are the initial and final heights of any old minimizing path.
\end{proposition}

\begin{proof}
Start with the given offers. Finalize vertices in increasing order of arrival time, reading unread incident edges when finalizing a vertex. Resolve ties by fixed rules. This is Dijkstra's algorithm. Every sublevel of~$D$ is finite by~\eqref{b:length}, so the procedure reaches every vertex. Nonnegativity suffices even for ties caused by zero weights. For almost every lag, almost surely the first finalized endpoint of each edge and its strict type are known before revealing the edge.

Send each weight to the translate by~$\sigma e_2$ in strip coordinates if this type is~$1$, and to its own edge if the type is~$2$. If the destination is already used, discard the weight. Fill all unused destinations independently. To see the product law, start instead with independent prospective values at the destinations. At each requested unused destination read its prospective value as the old edge weight. At repeated requests use independent extra values. Each next old edge then has the correct law conditionally on the previous exploration. This gives the same coupling, since unused prospective values remain independent of the exploration. For the infinite strip the argument applies first to finite exploration histories and finite lists of destinations, then by a limit, using that each destination has only two possible preimages.

Transfer a minimizing path, translating it if family~$1$ won. Every vertex of the path has the winning type, by substitution of prefixes. A missing weight on the transferred path means that the destination was taken by an edge one vertical step away with opposite label. Its weight is at most~$H_x$ for the starting vertex~$x$ of the old edge in path order. A vertex of the opposite type can be reached from~$x$ in time at most~$H_x$ using a prescribed strip path, even next to a face. Thus~$E_x(H_x,c)$ holds and each~$x$ is charged at most once. Endpoint costs give the remaining terms of~\eqref{c:cost}.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{c:stat} assuming Theorem~\ref{c:main}]
Use the two singleton starts with offers~$qi$ and~$qj+c$, and terminal price~$f_0(y)=-qy$. Raise the lower start by one, changing its offer to~$q(i+1)$. The endpoint terms in~\eqref{c:cost} cancel. Take expectations, integrate over~$[-M,M]$ and use~\eqref{c:integrable}. This bounds the left side of~\eqref{c:onediff} by~$C$, and the asserted estimate follows by telescoping.
\end{proof}

The coupling will be used again with a much larger displacement, this time to obtain a strict gain by moving the two starts apart. The construction of the new product field works without change for any integer displacement. Proving that the gain exceeds the cost of the missing edges will require information on the directions of the paths.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:25:48</summary>

````text
<current_time_reminder>It is 2026-12-13 08:25:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:25:55*

````text
exec
await eval(load("b"))("sed -n '665,743p' ../../power.tex; cat /home/scott/.codex/skills/exposition-standards/scripts/check_shape.py | head -80")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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
… [7197 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:25:55</summary>

````text
<current_time_reminder>It is 2026-12-13 08:25:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:26:11*

````text
exec
await eval(load("bf"))("notes/contact.md",`Source corridors v2 §§1–9, power v1 §2 and §7. Notation change p→x, previous F→f0, μ_v oblique, letter κ; copied claims for interval shift, theorem J and L² for both orientations. Planarity proof complete with graph fig:arms inspected artificial p10 status okay. New unification: propose rate I_v(r2)−I_v(r1)≤(log s)^−K(r2−r1) for 0≤r1≤r2≤1/s. Compressed cover η=(log s)^−.2, n=s^4, scale t∈[n^.1,n^.2], cost (n/t)loglog s, tilt α=(log s)^.1/t, αn≫n^.6, density exp(C n/t). secants ≤C loglog/(log s)^.1, K=1/20. Improved later: n=s^5, t=s, η=(log s)^{-2J}, cost n/s log s, J>K+2. Then for fixed K and all 0<a<K choose b=(log h)^−a, L=h^ξ fixed ξ small, s=floor(L^1/4) in rate, repeat same proof once. No original exp scale choices. All constants uniform. Later if desirable for polynomial J choose exact tails (incl two disjoint) etc; no need. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:26:11</summary>

````text
<current_time_reminder>It is 2026-12-13 08:26:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:27:06*

````text
exec
await eval(load("tx"))("rate",String.raw`\section{One fast crossing and two disjoint crossings}\label{rates}

Our aim is to recognize a contact by looking for the last time the two populations are still in competition. Start at the contact and follow a minimizing tail to the right. Farther along this tail we will redraw a square so as to save much more than the allowance~$h$. This should settle the competition. Indeed two later strict witnesses would have to make comparable savings on disjoint prefixes.

The issue is quantitative. We can afford to pay a probability of order~$\exp(-b h)$ for the change, where~$b$ tends slowly to zero. We need the probability of two fast paths to be much smaller, even if each can spend an extra~$M h$ for a large fixed~$M$. This is a question about the slope of a lower large-deviation rate function near zero. We answer it here for full-plane passage times, uniformly over the direction of the crossing. The return to the strip is in Section~\ref{redraw}.

\subsection{The cost of a small saving}\label{r:rate}

For a rational vector~$v$ with~$\mx{v}=1$ let~$D$ be a positive integer such that~$Dv$ is integral. Define
\begin{equation}\label{r:I}
 I_v(a)=\lim_{k\to\infty}-\frac1{kD}
 \log\PP\big(T(0,kD v)\le kD(\mu(v)-a)\big)\,.
\end{equation}
The parameter~$a$ is a saving per unit length. By Lemma~\ref{b:strict}, $\mu(v)-\Tmin |v|_1\ge 4a_*$ for some~$a_*>0$, where~$|\cdot|_1$ is in the physical coordinates. For~$a<2a_*$ a shortest coordinate path realizes the threshold at an exponential price by taking each weight within~$a_*/3$ of~$\Tmin$. We used~$|v|_1\le3$ in both charts.

Positive association and concatenation make the negative logarithm subadditive. Thus the limit exists, equals the infimum and is independent of the denominator. The function is nondecreasing. Concatenation also gives convexity at rational proportions, which extends to convexity and continuity on~$(-\infty,2a_*)$ by local boundedness. The rate vanishes for~$a<0$ by Proposition~\ref{b:ordinary}, hence at zero. In the other direction, by~\eqref{b:tail},
\begin{equation}\label{r:quad}
 I_v(a)\ge c_1 a^2\qquad (0\le a\le a_*)\,.
\end{equation}

Write~$\mathcal R_K$ for the following assertion, uniform in~$v$ for large integers~$s$,
\begin{equation}\label{r:flat}\tag{$\mathcal R_K$}
 I_v(y)-I_v(x)\le (\log s)^{-K}(y-x)
 \qquad(0\le x\le y\le 1/s)\,.
\end{equation}

\begin{proposition}\label{r:initial}
Under~\eqref{U}, $\mathcal R_{1/20}$ holds.
\end{proposition}

The idea is to decrease a small proportion of the weights in a thin set containing the geodesic. There are two costs. We have to choose the set without seeing the weights, and then we have to compare the changed law with the original law. To reduce both costs it suffices to approximate a path of bounded length by chords at \emph{some} scale. No estimate on the straightness of a geodesic at a prescribed scale is needed.

\begin{lemma}\label{r:cover}
Fix~$C_0<\infty$. Let~$0<\eta<1/10$ and~$\log n\ge C\eta^{-2}$. There is a deterministic collection of edge sets, grouped by the scales~$l=n2^{-j}$ in~$[n^{1/10},n^{1/5}]$, with the following properties.
\begin{enumerate}
\item Every lattice path of at most~$C_0 n$ steps starting at zero is contained in some member.
\item At a fixed scale~$l$ there are at most~$\exp(C(n/l)\log(C/\eta))$ members and each contains at most~$C n\eta l$ edges.
\end{enumerate}
The constants may depend on~$C_0$.
\end{lemma}

\begin{proof}
Parametrize the path at constant speed by~$X:[0,n]\to\R^2$, using linear interpolation. On every dyadic subinterval~$H$ of~$[0,n]$ let~$e_H$ be the maximal distance from this interpolant to its chord at the same parameter, divided by~$|H|$. Use~$\delta_H$ for the analogous quantity at the midpoint. The increments of successive dyadic chord velocities on halves of~$H$ have magnitude~$2\delta_H$. Orthogonality in the two coordinates and the Lipschitz bound give
\begin{equation*}
 \sum_{j\ge0}2^{-j}\sum_{H\text{ at level }j}\delta_H^2\le C\,.
\end{equation*}
Expanding by successive linear interpolations,
\begin{equation*}
 e_H\le\sum_{k\ge0}2^{-k}
    \max_{H'\subseteq H,\ |H'|=2^{-k}|H|}\delta_{H'}\,.
\end{equation*}
By Cauchy--Schwarz the square is bounded by the sum of~$C2^{-3k/2}\delta_{H'}^2$ over these~$k,H'$. Averaging on level~$j$ costs a factor~$2^k$ in passing to the average on level~$j+k$. Thus the displayed square sum for~$\delta_H$ holds for~$e_H$ as well. There is a level in the stated range with average~$e_H\le\eta$, since there are at least~$c_1\log n$ levels.

At this level record the endpoint positions on a grid of mesh~$\eta l$ by nearest point rounding, starting at zero. Each new position has at most~$C\eta^{-2}$ choices. Record also~$k_H=\lceil e_H/\eta\rceil$. Their sum is at most~$2n/l$, so these nonnegative integers have at most~$\exp(C n/l)$ possible lists. Use all edges meeting the neighborhoods of radii~$(k_H+3)\eta l$ of the rounded chords. These include the path. Since~$e_H\le 2C_0$ in maximum norm and~$\eta l\ge1$, the number of edges per chord is at most~$C(1+k_H)\eta l^2$, as required.
\end{proof}

We give the change of law separately, since we will use it with a finer path estimate in a later part of the proof. Let~$z$ be a nearest lattice point to~$nv$. Fix~$c_2>0$ small enough that with probability at least~$1/2$ there is a path from~$0$ to~$z$ of cost at most~$\mu(z)+n^{3/5}$, length at most~$C_0 n$ and with at least~$c_2 n$ heavy edges. This holds for~$C_0$ and~$n$ large by~\eqref{b:length}, Proposition~\ref{b:ordinary} and Lemma~\ref{b:strict}, using also the passage time estimates in the increased law.

\begin{lemma}\label{r:tilt}
Suppose a deterministic set of at most~$V$ edges contains such a path with probability at least~$e^{-H}$. For~$C n^{-2/5}\le\alpha\le1$,
\begin{equation}\label{r:tiltbd}
 I_v(c_3\alpha)\le C\frac{1+H+V\alpha^2}{n}\,.
\end{equation}
Here~$c_3>0$ depends only on~$c_2$ and the law.
\end{lemma}

\begin{proof}
Independe
… [2147 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:27:06</summary>

````text
<current_time_reminder>It is 2026-12-13 08:27:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:27:12 UTC

I found a simplification while rewriting the probability estimate for fast crossings. The first, weak estimate and its later improvement can use the same change of law. Only the estimate for how tightly a path follows its chords needs to change. I’ll keep those two inputs separate so the dependence on shape is easy to check.

*Tool call — 2026-12-13 08:27:54*

````text
exec
await eval(load("tx"))("rate",String.raw`
\subsection{From the rate function to a thin tube}\label{r:finite}

For~$z\in\Z^2$ with~$\mx{z}=\ell$ put~$v=z/\ell$ and define
\begin{equation*}
 \mathcal T(z,h)=\{w\in\Z^2:\dist_\infty(w,[0,z])\le h\}\,.
\end{equation*}
The rate in~\eqref{r:I} gives an upper bound on the probability of a cheap path at any length. We need a lower bound, at the particular length~$\ell$ and with the path confined to~$\mathcal T(z,h)$. We obtain it by decomposing a much longer path, retaining a bounded number of different pieces, and reassembling them in the required proportions.

\begin{lemma}\label{r:tube}
Let~$0<\delta<1/10$, $0<a<a_*$, $h\ge C\delta^{-C}$ and~$\ell\ge h$. If~$I_v(a)\le1$, then with probability at least~$\exp(-\ell(I_v(a)+\delta))$ there is a path in~$\mathcal T(z,h)$ from zero to~$z$ of cost at most
\begin{equation*}
 \mu(z)-a\ell+\delta\ell\,.
\end{equation*}
\end{lemma}

\begin{proof}
Take~$m=\lceil C_1\delta^{-3}\rceil$ with~$C_1$ large. Let~$n=k\ell$ for arbitrarily large~$k$. By~\eqref{r:I} the event of cost at most~$n(\mu(v)-a)$ from zero to~$nv$ has probability at least~$\exp(-n(I_v(a)+\delta/10))$ for large~$k$. We can require a witnessing path of length at most~$C_0 n$, at a cost of at most a factor two in probability. Indeed~\eqref{b:length} excludes longer such paths with exponentially small probability of larger rate, taking~$C_0$ large.

Cut this path successively at first distance~$m$ in maximum norm from the previous cut, allowing a shorter last piece. There are at most~$C_0 n/m+1$ pieces. For each piece record its displacement~$u$ and its cost rounded up to an integer~$t$. There are at most~$\exp(C (n/m)\log(2m))$ lists for~$n$ large. In fact there are at most~$(2m+1)^2$ possible displacements per piece, and the sum of the recorded costs is at most~$n(\mu(v)-a)+C_0n/m+1$. Counting compositions gives the bound. Let
\begin{equation*}
 r(u,t)=-\log\PP\big(\text{a path from zero to }u\text{ in }[-m,m]^2
                      \text{ of cost at most }t\big)\,.
\end{equation*}
For a given list the cuts have specified positions. All the indicated events must have disjoint witnesses. By the disjoint occurrence inequality of Section~\ref{b:product} and the count, some list satisfies
\begin{equation*}
 \sum u=nv\,,\quad
 \sum t\le n(\mu(v)-a+\delta/4)\,,\quad
 \sum r(u,t)\le n(I_v(a)+\delta/3)\,.
\end{equation*}
Here we used~$C\log(2m)/m\le\delta/10$ and large~$k$.

Apply Carath\'eodory's convex hull theorem to the average of these vectors~$(u,t,r(u,t))\in\R^4$. After multiplying by the number of pieces divided by~$n$, we have at most five triples~$(u_i,t_i,r_i)$ and nonnegative numbers~$\lambda_i$ satisfying
\begin{equation*}
 \sum\lambda_i\le C/m\,,\quad \sum\lambda_i u_i=v\,,\quad
 \sum\lambda_i t_i\le\mu(v)-a+\delta/4\,,\quad
 \sum\lambda_i r_i\le I_v(a)+\delta/3\,.
\end{equation*}
At parameter values~$s=0,m,2m,\ldots$ up to~$\ell$, including~$\ell$ as the final value, require a cumulative number~$\lfloor s\lambda_i\rfloor$ of occurrences of piece~$i$. Concatenate the new pieces between parameter values in a fixed order. The endpoint at~$s$ differs from~$sv$ by at most~$5m$ in maximum norm, and each batch has bounded size. All piece boxes stay within~$C m$ of~$[0,z]$. Finish by a prescribed path with at most~$15m$ edges to~$z$, requiring that all its weights be below a fixed finite constant of positive lower-tail probability. Its cost and its negative log probability are at most~$C m$.

All piece events use deterministically translated boxes and are decreasing in the weights. By positive association their intersection, including the final correction, has negative log probability at most~$\ell(I_v(a)+\delta/3)+C m$. The total cost is at most~$\ell(\mu(v)-a+\delta/4)+C m$. Since~$h\ge C\delta^{-C}$ we have~$C m\le\delta h/2$ and the paths are in the required tube. Erase any loops.
\end{proof}

\subsection{The two probabilities}\label{r:one}

Suppose~$\mathcal R_K$ holds. Fix~$0<a<K$ and choose a sufficiently small fixed~$\xi>0$. For large~$h$ set
\begin{equation}\label{r:choice}
 b=(\log h)^{-a}\,,\qquad L=h^\xi\,,\qquad
 \ell=\lceil L h\rceil\,.
\end{equation}
We will use the estimates for any sufficiently small~$\xi$, chosen after the fixed geometric constants. In particular~$h\ge L^{C_1}$ for as large a fixed~$C_1$ as is needed in the proof.

\begin{proposition}\label{r:onevstwo}
Fix~$M\ge1$. For each~$z$ with~$\mx{z}=\ell$ there is~$2M h\le S\le\mu(z)/2$ with both properties below.
\begin{enumerate}
\item With probability at least~$e^{-1.1b h}$ there is a path from~$0$ to~$z$ in~$\mathcal T(z,h)$ of cost at most~$\mu(z)-S+h$.
\item With probability at most~$e^{-1.7b h}$ there are two edge-disjoint paths, each between some~$u,w\in\mathcal T(z,h)$ and of cost at most~$\mu(w-u)-S+M h$. Their endpoints may differ and they may leave the tube.
\end{enumerate}
\end{proposition}

\begin{proof}
Take~$s=\lfloor L^{1/4}\rfloor$ in~\eqref{r:flat}. By~\eqref{r:quad}, $I_v(1/s)>b h/\ell$ for large~$h$, whereas~$I_v(0)=0$. Thus for some~$\tau\in(0,1/s)$,
\begin{equation*}
 I_v(\tau)=\frac{b h}{\ell}\,,\qquad v=\frac z\ell\,.
\end{equation*}
Every secant slope on~$[0,\tau]$ is bounded by~$b/(100(M+C_2))$ for large~$h$, since~$a<K$ and~$\log s\asymp\log h$. Here~$C_2$ is a fixed constant for the norm comparison below. In particular~$S=\tau\ell\ge100(M+C_2)h$, while~$\tau\to0$. Lemma~\ref{r:tube} with~$\delta=b/(100L)$ gives the first assertion. Its size condition holds for small enough~$\xi$.

For the second, order the endpoints~$u,w$ by nearest points along the chord. With~$q=w-u$,
\begin{equation*}
 \mu(q)+\mu(z-q)\le\mu(z)+C_2 h
\end{equation*}
by homogeneity and the triangle inequality. If~$p_{u,w}$ is the probability of the indicated cheap path between these points, then
\begin{equation*}
 p_{u,w}\le\exp\left(-\ell I_v\left(\frac{S-(M+C_2)h}{\ell}\right)\right)
           \le e^{-0.98b h}\,.
\end{equation*}
For the first inequality concaten
… [531 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:


test words 7692 lines 765 labels 74
undefined 1 redraw
unused 37 b:D, b:heavysec, b:monge, b:oblique, b:strictest, basics, c:J, c:contact, c:def, c:flat, c:int, c:integration, c:move, c:order, c:regular, c:shift, c:top, contacts, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, r:choice, r:finite, r:one, r:onevstwo, r:rate, th:bm, th:coll, th:main, th:tails, th:wander
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: There were undefined references.
Output written on test.pdf (17 pages, 361895 bytes).
Pages:           17
File size:       361895 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:27:56</summary>

````text
<current_time_reminder>It is 2026-12-13 08:27:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:27:59*

````text
exec
text(ALL_TOOLS.filter(t=>t.name.includes("up_next")));await eval(load("b"))("nl -ba ../../corridors.tex | sed -n '405,515p'",3340)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[]
   405	\section{Making a given contact one of the last}\label{activate}
   406	
   407	Use~\eqref{lengths} and let~$R$ be a large dyadic radius with~$R/\ell$ sufficiently large. Suppose in the old field that
   408	\begin{equation}\label{old}
   409	 E_p(h,c)\text{ holds},\quad p\text{ is regular above }R,\quad N-p_1\ge4R,
   410	 \quad\text{and the event of Lemma~\ref{find} fails}.
   411	\end{equation}
   412	Choose a minimizing tail from~$p$ to the terminal face for~$V(p)$. Before it first reaches radius~$2R$ from~$p$ it has a good vertex~$x$ of radius between~$R$ and~$2R$. Indeed consider the portion from its last visit to radius~$R$ before then. Let~$y$ be the first subsequent vertex at distance~$\ell$ from~$x$ and put~$z=y-x$. Translate the chord~$[x,y]$ horizontally by an integer of absolute value at most~$2h+3$ so that the translate of~$\cR(z,h)$ stays strictly inside the strip. This is possible since~$N\ge4R$. Denote the translated endpoints by~$\bar x,\bar y$, the translated tube by~$\mathcal H$, and its internal edges by~$A$. They are contained in~$B_x$. In this section redraw the weights internal to~$B_x$, with primes denoting the new field. Let~$S$ be as in Proposition~\ref{onevstwo}. We choose~$K$ and then~$M$ sufficiently large, independently of~$b,h,R$.
   413	
   414	\begin{lemma}\label{activation}
   415	Given the old field in~\eqref{old}, with probability at least~$e^{-1.2b h}$ the following hold in the new field.
   416	\begin{enumerate}
   417	\item All distances differ from their old values by at most~$C\ell$. We have~$D'(p)=D(p)$ and both strict witnesses at~$p$ remain within new distance~$h$ with the same strict types.
   418	\item With a fixed~$C_7$,
   419	\begin{equation}\label{gained}
   420	 D'(p)+V'(p)\le U-S+C_7 h .
   421	\end{equation}
   422	\item If two strict minimizing prefixes of opposite types can each be continued from its witness vertex to give a route of adjusted cost at most
   423	\begin{equation}\label{threshold}
   424	 U-S+(C_7+5)h ,
   425	\end{equation}
   426	then at least one of the two witness vertices has arrival time at most~$D'(p)+C_8 R$.
   427	\end{enumerate}
   428	All the costs in the last assertion include the offers, lag and terminal costs.
   429	\end{lemma}
   430	
   431	\begin{proof}
   432	Require the first crossing of Proposition~\ref{onevstwo} on~$A$ and the new events~$\mathcal U_x$ and~$\mathcal D_x^{\setminus A}$. The first two are decreasing, so their intersection costs at most a factor~$1/0.99$ in probability relative to the crossing alone, by positive association and~\eqref{rare}. The last event is independent of the crossing and conditionally has probability at least~$0.99$ by goodness. Thus the intersection of all three has probability at least~$0.98e^{-1.1b h}$. Exclude also the event that there are two disjoint crossings as in the second assertion of Proposition~\ref{onevstwo}, \emph{with both paths entirely in~$B_x$}. 
… [7739 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:28:00</summary>

````text
<current_time_reminder>It is 2026-12-13 08:28:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:29:10*

````text
exec
await eval(load("tx"))("change",String.raw`\section{Locating a contact after a local change}\label{redraw}

We prove the following implication, which we will use twice.
\begin{proposition}\label{d:imp}
Under~\eqref{U}, $\mathcal R_K$ implies~$\cts_a$ for each~$0<a<K$.
\end{proposition}

Together with Proposition~\ref{r:initial} this gives Theorem~\ref{c:main}, hence Theorem~\ref{c:stat}. We continue with the parameters~\eqref{r:choice}. All distances between sites in this section use the maximum norm, unless we refer explicitly to the passage time~$d$.

\subsection{Where to make the change}

The square we redraw should have its crossing times within~$O(h)$ of the norm. This is typical on the scale~$\ell$ but the failure probability can still be much larger than the probability of the fast path. For this reason we will look for the square on a much longer piece of the minimizing tail. We first specify the tests on individual squares.

Suppose~$N\ge10\ell$. For~$x$ in the strip let
\begin{equation*}
 B_x=B(x,K_0\ell)
\end{equation*}
with a large fixed integer~$K_0\ge10$. The edges internal to this square, intersected as usual with the strip, are the ones to be redrawn. Consider two events.
\begin{itemize}
\item On~$\mathcal U_x$ every pair~$u,w\in B_x$ has a path in~$B_x$ of cost at most~$\mu(w-u)+C_0 h$. Use this event itself, which is decreasing in the weights.
\item On~$\mathcal D_x$ every strip path between any such~$u,w$ costs at least~$\mu(w-u)-h$. To define the event, test this for paths in~$B(x,K_1\ell)$ and exclude paths from~$B_x$ to the boundary at radius~$K_1\ell$ of cost below~$C'_0\ell$, as in~\eqref{c:coarse}. Take~$C'_0$ larger than the diameter of~$B_x$ in~$\mu$ divided by~$\ell$, then~$K_1$ sufficiently large. For a subset~$A$ of the edges internal to~$B_x$, let~$\mathcal D_x^{\setminus A}$ be the same tests restricted to paths avoiding these edges. They still give the lower bound for all paths avoiding~$A$, and are independent of its weights. In particular~$\mathcal D_x\subseteq\mathcal D_x^{\setminus A}$.
\end{itemize}
Here~$C_0,C'_0$ may depend on~$K_0$. We claim that
\begin{equation}\label{d:rare}
 \PP(\mathcal U_x^c)+\PP(\mathcal D_x^c)
 \le C\exp(-c_1 h/L^{C_2})\,.
\end{equation}
For~$\mathcal D_x$ use~\eqref{b:tail} and~\eqref{b:length}, with~$\ell\le2 L h$. For~$\mathcal U_x$ first move the endpoints into the rectangle by at most~$3h+3$ to ensure a margin of at least~$h$ on all sides. Its side lengths are at least~$10\ell$. Join the end offsets by prescribed paths within it of cost~$O(h)$ except with exponentially small probability. Divide the new chord into at most~$C L$ steps of length at most~$c_2 h$, rounded to the lattice. Each can be joined in the plane with cost at most its norm plus~$h/L$ by Proposition~\ref{b:ordinary}, with failure probability of the form~\eqref{d:rare} if~$\xi$ is sufficiently small. Choose~$c_2$ small and take~$L$ large so these costs are too small to reach the margin, outside a further event exponentially small in~$h$ by~\eqref{b:length}. Rounding costs~$O(L)$ in the norm sum. All polynomial factors in~$\ell$ from these estimates can be absorbed in~\eqref{d:rare}.

Call~$x$ good if~$\mathcal U_x,\mathcal D_x$ hold and the conditional probability of~$\mathcal D_x$ given the weights outside the internal edges of~$B_x$ is at least~$0.99$. This last condition is local, depending only on~$B(x,K_1\ell)$. By Markov's inequality,~\eqref{d:rare} bounds the failure probability up to a constant. For any good~$x$, redraw the weights internal to~$B_x$ independently. In the new field, conditionally on the entire old field,~$\mathcal D_x^{\setminus A}$ has probability at least~$0.99$ and is independent of every event on the redrawn edges in~$A$.

\begin{lemma}\label{d:find}
For~$R\ge100\ell$ the probability of a path of vertices which are not good in~$B(p,2R)$ of diameter at least~$R/2$ is at most
\begin{equation}\label{d:avoid}
 C\exp(-c_1 R/L^{C_3})\,.
\end{equation}
This event can be tested using only edges internal to~$B(p,C_*R)$, increasing~$C_*$ by a fixed factor.
\end{lemma}

\begin{proof}
Tile by disjoint lattice squares of side~$\ell$ and mark a tile if it contains a vertex which is not good. The probability of a mark is bounded by~\eqref{d:rare} with adjusted constants by a union bound, and the marks have fixed finite dependence range in tile units. Such a path gives a simple chain of at least~$c_2 R/\ell$ touching marked tiles. There are~$C(R/\ell)^2$ possible first tiles and at most eight choices at each step. A fixed fraction along a simple chain can be selected at mutual distances beyond the dependence range. Multiplying probabilities for this selection and summing the geometric series gives~\eqref{d:avoid}, since~$h/L^{C_2}$ is large and~$\ell\le2 L h$.
\end{proof}

\subsection{The gain and the last arrival}\label{d:gain}

Take a large dyadic~$R$ with~$R/\ell$ sufficiently large. Consider a vertex~$p$ and a lag~$c$ for which the old field satisfies
\begin{equation}\label{d:old}
 \begin{gathered}
 E_p(h,c)\,,\qquad p\text{ regular from }R\,,\qquad N-p_1\ge4R\,,\\
 \text{the exceptional path in Lemma~\ref{d:find} is absent.}
 \end{gathered}
\end{equation}
Choose a minimizing tail from~$p$ to the terminal face for~$V(p)$. Before it first reaches radius~$2R$ from~$p$ it has a good vertex~$x$ at distance between~$R$ and~$2R$. Indeed consider the portion from its last visit to radius~$R$ before then.

Let~$y$ be the first subsequent vertex at distance~$\ell$ from~$x$ and put~$z=y-x$. Translate the chord~$[x,y]$ horizontally by an integer of absolute value at most~$2h+3$ so that the resulting tube of radius~$h$ stays strictly inside the strip. This is possible since~$N\ge4R$. Denote the translated endpoints by~$\bar x,\bar y$, the translated tube by~$\mathcal H$, and its internal edges by~$A$. They are contained in~$B_x$. Redraw the weights internal to~$B_x$, using primes for the new field. Let~$S$ be as in Proposition~\ref{r:onevstwo}.
… [4831 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:29:10</summary>

````text
<current_time_reminder>It is 2026-12-13 08:29:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:29:15 UTC

The local change argument now spells out which edges are redrawn and which stay fixed. That distinction matters because a path chosen using the original weights can bias the location of the square. The proof counts all possible locations before averaging over the new weights.

*Tool call — 2026-12-13 08:29:52*

````text
exec
await eval(load("tx"))("change",String.raw`
\subsection{Counting the possible locations}

A difficulty in using Lemma~\ref{d:activate} is that the old value~$U$ is unknown in the changed field. We avoid having to recover it by using a list of possible cost levels. For each integer~$m\ge h$ let
\begin{equation*}
 \mathcal A_m=\{q:\ D(q)+V(q)\le U+m\,,\
     \text{both strict types within passage time }h\text{ of }q\}\,.
\end{equation*}
Thus only the allowance on the route varies with~$m$. A vertex~$p$ is marked at~$m,R$ if
\begin{equation}\label{d:marked}
 \begin{gathered}
 p\in\mathcal A_m\,,\qquad
 \max_{q\in\mathcal A_m} D(q)\le D(p)+C_{10}R\,,\\
 \{q:d(p,q)\le C_{11}R\}\subseteq B(p,C_{12}R)\,.
 \end{gathered}
\end{equation}
All sets here are finite almost surely by the argument for~\eqref{c:apriori}. We will only use~$h\le m\le C_{13}\ell$. First choose~$C_{10},C_{13}$ below, then~$C_{11}>C_{10}+10C_{13}$ and finally~$C_{12}$ sufficiently large.

On the event in Lemma~\ref{d:activate} take
\begin{equation*}
 m=\lfloor U-S+(C_7+2)h-U'\rfloor\,.
\end{equation*}
Then~$h\le m\le C_{13}\ell$ by~\eqref{d:gained} and the distance comparison. In the new field~$p\in\mathcal A'_m$. For any~$q\in\mathcal A'_m$ its witnesses give two routes as in~\eqref{d:threshold}, since each costs at most~$U'+m+2h$. The lemma gives~$D'(q)\le D'(p)+C_8 R+h$. Also~$d'(p,q)\ge d(p,q)-C\ell$ and the old lower tests bound the ordinary radius of the new ball in~\eqref{d:marked} by~$C_{12}R$. Thus~$p$ is marked in the new field for one such~$m$.

For a fixed field and lag, two vertices marked at the same~$m,R$ have arrivals within~$C_{10}R$. Both are contacts with allowance~$m$. By Lemma~\ref{c:order} and the last bound in~\eqref{d:marked} there are at most~$C R^2$ such vertices. Their existence requires a band of lags of length at most~$6m$ by~\eqref{c:band}. Consequently
\begin{equation}\label{d:marktotal}
 \int_\R\sum_p\sum_{h\le m\le C_{13}\ell}
    \PP(p\text{ marked at }m,R)\,\diff c\le C R^4\,.
\end{equation}

For fixed~$p,c$, on~\eqref{d:old} some~$x\in B(p,2R)$ gives conditional probability at least~$e^{-1.2b h}$ of a mark in the field with~$B_x$ redrawn. Sum over all such~$x$ and take expectations, dropping the old conditions on the right. For each fixed choice of~$x$ the redrawn field has the ordinary law. There is no need to identify the chord in this field. Thus~\eqref{d:marktotal} bounds the contribution from~\eqref{d:old} to~$J(h)$ by
\begin{equation}\label{d:goodcontrib}
 C R^6 e^{1.2b h}\,.
\end{equation}

The remaining regular centers within~$4R$ of the terminal face contribute at most~$C h R^2$. Indeed~$|V(p)-f_0(p_2)|\le C R$ there. For the upper bound use the horizontal terminal point and~\eqref{c:coarse}. For the lower bound use~\eqref{c:coarse} at larger radii and~$\Lip f_0\le\mv-\kappa$. Thus at two such contacts~$p,q$ at the same lag
\begin{equation*}
 d(p,q)\le |D(p)-D(q)|+10h\le (\mv-\kappa)|p_2-q_2|+C R\,.
\end{equation*}
The lower test gives~$d(p,q)\ge(\mv-2\epsilon_*)|p_2-q_2|-C R$, so the diameter is at most~$C R$. Count and use~\eqref{c:band}. This estimate covers the entire strip if~$N<4R$.

\subsection{Iteration}

\begin{proof}[Proof of Proposition~\ref{d:imp}]
With~$b,L,\ell$ as in~\eqref{r:choice}, choose the dyadic~$R$ such that
\begin{equation*}
 e^{b h}\le R<2e^{b h}\,.
\end{equation*}
For centers failing regularity from~$R$ apply Lemma~\ref{c:erase} at the largest failing dyadic radius~$r\ge R$, almost surely finite. For regular centers farther than~$4R$ from the terminal face with the event of Lemma~\ref{d:find}, apply Lemma~\ref{c:erase} at~$R$ with that extra event. It is local and independent of the lag in its definition, even though the path in the application would have been chosen depending on the lag. Together with~\eqref{d:goodcontrib} and the terminal count this yields
\begin{equation}\label{d:rec}
 \begin{aligned}
 J(h)\le {}& e^{C_{14} b h}
  +C\exp(-c_1 R/L^{C_3})\big(R^3+J(CR)\big)\\
 &+C\sum_{r\ge R\ {\rm dyadic}}e^{-c_1 r}\big(r^3+J(Cr)\big)\,.
 \end{aligned}
\end{equation}

Set~$f(u)=\exp(D_0 u/(\log u)^a)$ with~$D_0>C_{14}+1$. Choose~$\xi$ in~\eqref{r:choice} so small that all the preceding estimates hold and~$\xi C_3<a/2$. Then
\begin{equation*}
 \frac{L^{C_3}}{(\log(CR))^a}\le h^{-a+\xi C_3+o(1)}\longrightarrow0\,.
\end{equation*}
Substituting~$f$ for~$J$ on the right of~\eqref{d:rec}, the second term is at most~$C\exp(-c_1 R/(2L^{C_3}))$ for large~$h$. The dyadic sum is exponentially small in~$R$. At fixed strip and offers the supremum of~$J(u)/f(u)$ for~$u\ge h_0$ is finite by~\eqref{c:apriori}. Dividing~\eqref{d:rec} by~$f(h)$ and taking this supremum bounds it by one plus half itself for a fixed sufficiently large~$h_0$, uniformly in the parameters. Monotonicity below~$h_0$ proves~\eqref{c:bound}.
\end{proof}
`)
store("checkbk",`async (names="*")=>await eval(load("b"))("f=/home/scott/.codex/skills/exposition-standards/scripts; files=\\""+names.split(" ").map(w=>"src/"+w+".tex").join(' ')+"\\"; python3 $f/check_shape.py $files | grep -vE '  ok  |within' | tail -22; python3 $f/check_vocabulary.py $files | head -24")`)
await eval(load("build"))("intro basic contact rate change");await eval(load("checkbk"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


test words 9726 lines 935 labels 89
unused 35 b:D, b:heavysec, b:monge, b:oblique, b:strictest, basics, c:J, c:contact, c:def, c:flat, c:int, c:integration, c:move, c:regular, c:shift, c:top, contacts, d:gain, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, r:finite, r:one, r:rate, th:bm, th:coll, th:main, th:tails, th:wander
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (22 pages, 394928 bytes).
Pages:           22
File size:       394928 bytes

shape: 21 environments, 0 over word cap, 0 over reference cap, 0 over target
src/00.tex:26:process-words:draft
src/front.tex:2:process-words:draft
vocabulary: 2 hit(s) in 8 file(s); 0 exception region(s), 0 region problem(s); categories: banned-words, file-paths, habitual-phrasing, lean-names, process-words

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:29:54</summary>

````text
<current_time_reminder>It is 2026-12-13 08:29:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:29:58*

````text
exec
await eval(load("b"))("wc -lm ../../{scales,aperture,support,power,intrinsic,regularity}.tex; cat ../scales-check.md ../review/core.md",3410)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   658  57628 ../../scales.tex
   701  67283 ../../aperture.tex
   642  58210 ../../support.tex
   768  66179 ../../power.tex
   649  72885 ../../intrinsic.tex
   544  41730 ../../regularity.tex
  3962 363915 total
# Arbitrary second differences, first check
Own review only, no subagents. v2 inventory, all stated v2 results hypotheses useful (U), strict convexity (S), hence unconditional for laws with exponential moment and mass at minimum <1/2 by ABG Theorem D (pinned). 
* Only dependency outside standard estimates and external shape input is corridors.tex §9. sup paper explanatory only. Scales B_A(s,t)=sup_{1≤m≤s}(s/m)^ρR_A(m,t), d_t(R_A²/A²s)=R_A/s. 0<ρ<1/2 fixed. Increase A→b A updates R by [b,b²], and s→r s by [1,√r]. Thus growth B in s between r^ρ and √r; B=o(√s) by compact strict positivity, and interpolation B≤C s^ρ R^{1−2ρ}. Slope shift v≥5D via symmetric remainders after subtracting support (one endpoint ≥6g*(t')), d_{t'}(v)≥2/3 d_t(v−D), yields B_A(s,t')≤C(B_A(s,t)+A√sD) with D inside root. Reciprocity chart maps supporting line at t to line at 1/t, two remainder locations comparable near 1/t, compact lower away gives constants. 
* q=a(s) minimal tail threshold B_{a x}, scales include s^ρ(a x)². a≤Cs^{.25−.5ρ}√log, records regularity α=.25−.25ρ, γ=.5+2α=1−.5ρ. At record failure Q≥c(Ax)²n^ρ yields x=o(n), Q=o(n), w≤Q²/(Ax)². Pair formula via A x√(sD)≤Q√|y| and temporal envelope growth, all physical slopes≤3 via reciprocal chart reducing slope >2. Connector rounding: last scales ≤ C n^{-ρ} due direct slope penalty A x/Q. Tails B_*(v/x)=max(z,z²); large x inverse min(z,√z) gives k^{ρ/2} cost rate, γ<1 for remainders. Localization strict convexity off-axis gives uniform margin through subsequence p. Other endpoint arguments same as support v1. 
* Theorem B: use established estimates for real t and rounded endpoint. n arbitrary large, Q=B(n,t), w≤Q R. Uniform high probability tube all vertices within longitudinal range from free lower estimate in localization. Redraw covariance test heavy threshold v_*, positive density along selected middle subpath via free strict comparison. n≤C wQ². n≤C R B³ ⇒ R≥c n^{(1−3ρ)/(4−6ρ)}, invert via s=u/d_t(u)^2 to get d_t(u)≤C u^{3/2−3ρ/2}. Every ρ<1/3 allowed. 
* One interim PDF included older body after title due unmatched sub string, immediately corrected before v1. v2 clean, pdftotext showed theorem labels A/B. Need later exhaustive self-audit.

2026-12-13 own second pass at Exchange v1. Read Intrinsic, Power, Scales, Corridors and Useful again. This text records the review of the older arguments (separately see facet.md for proposed replacements). No independent reviewer or formal checking.
- Intrinsic §§2–7. Pinning at any fixed slope displacement v and γ supports derivative shift O(1/Q). Strict transfer of competing populations as explained by gap from offers at first actual site. Clipped K integration sign ok, summation by parts exact L_a in [0,2H]. Soft
… [3364 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:29:58</summary>

````text
<current_time_reminder>It is 2026-12-13 08:29:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:30:01*

````text
exec
await eval(load("b"))("nl -ba ../../scales.tex | sed -n '88,328p'",6096)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

    88	\end{equation}
    89	This equation has a unique positive solution. Thus at transverse displacement~$R^2$ the symmetric difference in cost of the two ends of a chord of longitudinal length~$s$ is~$R$ in the convention of~\eqref{f}. To account for smaller scales set, for any fixed~$0<\rho<1/2$,
    90	\begin{equation}\label{base}
    91	 B(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t).
    92	\end{equation}
    93	
    94	\begin{thm}\label{main}
    95	Assume~\eqref{W} and~\eqref{S}. For all~$n\ge1$ and~$nt\in\Z$ with~$|t|\le2$, and~$x\ge1$,
    96	\begin{equation}\label{goal}
    97	 \PP\left(\left|T(0,(n,nt))-n g(t)\right|> C x^2 B(n,t)\right)\le e^{-x}.
    98	\end{equation}
    99	Here~$n$ is integral. In particular, uniformly in these directions,
   100	\[
   101	 \operatorname{sd}T(0,(n,nt))+\E T(0,(n,nt))-n g(t)\le C B(n,t),
   102	 \qquad B(n,t)=o(\sqrt n).
   103	\]
   104	Constants can depend on the law and~$\rho$.
   105	\end{thm}
   106	
   107	\begin{cor}\label{powers}
   108	Suppose for some~$|t_0|\le1$, $p>1$ and~$c_0>0$ that
   109	\begin{equation}\label{power}
   110	 d_{t_0}(u)\ge c_0 u^p \quad\text{for all sufficiently small }u>0 .
   111	\end{equation}
   112	With~$\chi=(p-1)/(2p-1)$, under the same law and shape hypotheses, for all~$n,t$ as in Theorem~\ref{main},
   113	\begin{equation}\label{pp}
   114	 \operatorname{sd}T(0,(n,nt))+\E T(0,(n,nt))-n g(t)
   115	 \le C\big(n^\chi+\sqrt{n|t-t_0|}\big) .
   116	\end{equation}
   117	In particular this gives the bound~$C_H n^\chi$ throughout~$|nt-nt_0|\le H n^{2\chi}$. The case~$p=2$ gives~$\chi=1/3$ and~$2\chi=2/3$.
   118	\end{cor}
   119	
   120	Theorem~\ref{regular} below shows how to use this estimate in reverse, deriving regularity of the shape. There is also a version of~\eqref{pp} in terms of just one second difference at each~$n$. Indeed the proof below gives~$R(m,t)\le\min(R(n,t),C\sqrt m)$ for~$1\le m\le n$, $|t|\le2$. Thus
   121	\begin{equation}\label{single}
   122	 B(n,t)\le C n^\rho R(n,t)^{1-2\rho}
   123	\end{equation}
   124	by interpolation, with no regularity assumption on the dependence of~$R$ on length.
   125	
   126	
   127	\paragraph{Strategy.}
   128	In~\cite{sup} we used the endpoint comparison of~\cite{cor} with a power bound on the second differences, building on the problem in~\cite{AB}. We need that comparison at a transverse scale~$w$ much smaller than the square of a candidate fluctuation scale~$Q$. We choose~$w$ by the rule~$n d_t(w/n)=Q$. If~$Q$ is much larger than~$R(n,t)$ then~$w\ll Q^2$ by convexity. There is a difficulty when comparing to a slightly different slope at a shorter length. The new shape might be much flatter. We vary the equation defining~$R$ itself as we increase the candidate scale. The resulting family is stable under exactly the changes of slope required by the proof.
   129	
   130	We give the argument in full except for the contact comparison. In a hypothetical sequence of 
… [19062 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:30:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:30:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:30:06*

````text
exec
await eval(load("b"))("nl -ba ../../scales.tex | sed -n '329,602p'",7261)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 7439)
Total output lines: 274

   329	\subsection{Steps small in both coordinates}
   330	
   331	For a lower deviation it is important to cut also when the transverse displacement becomes large. Otherwise, the term~$\sqrt{|y|}$ in~\eqref{pair} could be large even for short time steps.
   332	
   333	Follow a self-avoiding geodesic from~$(0,0)$ to~$(1,0)$ in~\eqref{coords}. Cut at the first vertex where the displacement from the previous cut has maximum norm at least~$1/k$ in these coordinates. Stop at the endpoint or after~$M k$ full pieces, whichever occurs first. Here~$M$ is a large fixed integer to be chosen before~$k$. If the cap is not reached, include the possible short last piece. Otherwise reserve the entire remainder for a separate estimate. Displacements have overshoot~$o(1/k)$ since~$w,n\to\infty$ at fixed~$k$. Assign each cut to a cell of a fixed square grid of side~$\theta a$, where~$a=1/(20k)$ and~$\theta>0$ is sufficiently small. The lists of cells are in a fixed bounded set depending on~$M$, and there are only finitely many at fixed~$M,k,\theta$.
   334	
   335	Let~$(r_i,y_i)$ denote the displacement of one cut piece, excluding the reserved remainder. We have the following two simultaneous types of lower estimates, used separately depending on the list. In each estimate the random deficits have marginal bounds~\eqref{unit} for a fixed pair of cells. Each deficit event can be taken to be the existence of a cheap path for that pair.
   336	\begin{enumerate}
   337	\item Subtracting~$\ellh_{p_*}$, every piece has reduced cost at least~$-C\theta/k$ up to the random deficit.
   338	\item Subtracting~$\ellh_p$, every full piece has reduced cost at least
   339	\begin{equation}\label{positive}
   340	 c_1/k-C_1 r_i
   341	\end{equation}
   342	up to its random deficit, where~$c_1,C_1$ are absolute positive constants.
   343	\end{enumerate}
   344	Indeed if the time difference~$r$ of the cell centers is below~$-a$, nonnegativity of the unadjusted cost suffices. The negative longitudinal term has absolute size at least~$c_2 n/k$ in physical units, whereas~$w+Q=o(n)$. Otherwise apply~\eqref{extend}. The extended longitudinal displacement is at least~$a$, at most~$2/k$, and the absolute transverse displacement is at most~$2/k$. This gives~\eqref{unit} for the errors. For the first assertion use the nonnegative shape after subtracting the support. For the second, if~$r_i\le1/(3k)$, a full piece in this case has transverse displacement at least~$1/k$ in absolute value. Thus the extended slope in normalized coordinates has absolute value above one, and~\eqref{coerc} gives a shape term at least~$(1-C\theta)/k$. For~$r_i>1/(3k)$ the shape term is bounded below by~$-2/k$. These observations prove~\eqref{positive}, for example by taking~$C_1=12$, $c_1=1/10$ and then~$\theta$ small. The errors in the thresholds from using cell centers in~\eqref{positive
… [26194 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:30:06</summary>

````text
<current_time_reminder>It is 2026-12-13 08:30:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 08:30:27</summary>

**Choosing a support-independent chart**

**Analyzing oblique support bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 08:30:45</summary>

**Proving a secant lower bound**

**Simplifying the upper branch**

</details>

<details><summary>Reasoning summary — 2026-12-13 08:30:56</summary>

**Setting normalized tilted coordinates**

**Formulating universal cell lemma**

</details>

*Tool call — 2026-12-13 08:30:58*

````text
exec
await eval(load("b"))("nl -ba ../../scales.tex | sed -n '590,650p'; sed -n '75,180p' ../../intrinsic.tex; sed -n '85,169p' ../../power.tex",3875)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4945)
Total output lines: 252

   590	
   591	\section{An implication for the regularity of the shape}\label{regshape}
   592	
   593	We record an implication of the estimates in the other direction. The upper bound and the localization used to prove it limit how sharply the shape can bend.
   594	
   595	\begin{thm}\label{regular}
   596	Under~\eqref{W} and~\eqref{S}, for every~$0<\epsilon<1/2$ there is a constant~$C_\epsilon$ such that
   597	\begin{equation}\label{smoothness}
   598	 d_t(u)\le C_\epsilon u^{3/2-\epsilon}
   599	 \qquad(|t|\le2,\ 0<u\le1).
   600	\end{equation}
   601	In particular the norm restricted to the Euclidean unit circle is of class~$C^{1,1/2-\epsilon}$. For every~$0<\rho<1/3$, all sufficiently large integers~$n$ and all~$|t|\le2$, one has
   602	\begin{equation}\label{forces}
   603	 R(n,t)B(n,t)^3\ge c_1 n
   604	\end{equation}
   605	with~$B$ formed at exponent~$\rho$.
   606	\end{thm}
   607	
   608	\begin{proof}
   609	Fix~$\rho$ as in the theorem. Let the endpoints be zero and~$(n,[nt])$ with any nearest integer rounding, allowing~$t$ to be real. Take
   610	\[
   611	 Q=B(n,t),\qquad n d_t(w/n)=Q,\qquad R=R(n,t).
   612	\]
   613	Since~$Q\ge R$, convexity and~\eqref{f} give
   614	\begin{equation}\label{wbound}
   615	 c_1 Q\le w\le R Q\le Q^2,\qquad Q\ge c_1 n^\rho .
   616	\end{equation}
   617	Indeed, dilate the argument~$R^2/n$ by~$Q/R$. By Theorem~\ref{main} and a bounded connection for the rounding, the standard deviation is at most~$C Q$. More directly, the proof of~\eqref{pair} applies with~$x=1$ here, since~$a(s)$ has now been bounded by a fixed constant for all~$s$. Use~\eqref{amplitude}, \eqref{timeB}, \eqref{shiftR} and~\eqref{wbound} in place of the record bounds. Rounding the terminal ordinate contributes~$O(1/w)$ to~$y$ at~$r=1$ in~\eqref{pair}.
   618	
   619	With probability at least~$3/4$, every minimizing path from zero to the indicated endpoint has every vertex between the cuts at~$0$ and~$n$ in
   620	\begin{equation}\label{tube}
   621	 \{(l,j):0\le l\le n,\ |j-tl|\le C_0 w\}
   622	\end{equation}
   623	for a fixed large~$C_0$, uniformly for all sufficiently large~$n$. Here are details about uniformity. On any sequence extract so that~$t$ and~$p$ from~\eqref{sym} converge. By~\eqref{wbound} and Lemma~\ref{scalelem}, $w=o(n)$ and~$Q\to\infty$. The bounds~\eqref{connector} and~\eqref{extend} follow as before with~$x=1$, including the rounding estimate at short scales by~$Q\ge c_1 n^\rho$. The deterministic bounds~\eqref{coerc} still hold. Thus the last part of the proof of Lemma~\ref{tight} for free paths applies, since the total reduced cost is bounded in probability by~\eqref{pair}. It uses only these estimates, and the strict gap off the limiting ray. If no uniform choice of~$C_0$ were possible we could choose a sequence with required radii in units of~$w$ tending to infinity, contradicting th
… [12651 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:30:58</summary>

````text
<current_time_reminder>It is 2026-12-13 08:30:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:31:03 UTC

The competition chapter compiles cleanly. In the next chapter I’m treating flat portions and corners of a hypothetical limit shape explicitly. That’s where it would be easy to assume strict convexity or differentiability before proving either one.

*Tool call — 2026-12-13 08:32:04*

````text
exec
await eval(load("be"))("layout",s=>s.replace("upper\nbalance\nseparate","upper\ntrials\nbalance\nfirstsmooth\nseparate"))
await eval(load("bf"))("notes/upper.md",`Source Scales v2 §§1–11 and ../review/facet.md. Remove shape entirely. Maximal trial for unit slope |t|≤1. Transfer larger compact via reciprocity, with no strictness. Use true support q at positive t with 0≤q≤q1 by square reflection incl t=1 symmetric normal. Hence in ordinary coords |p|≥7/8 mu0 necessitates |q|≥3/4 mu0 and q1≥3/4 mu0 and p,q near. In v=(-sgn(t),1), |p-sgn(t)ζ1|≤3/8 mu0; thus choose ordinary for |p|≤7/8 and oblique otherwise everywhere. Exact uniform criterion. No limit normal needed. If d=Q/w bounded away from 0, choose ordinary instead with κ<d/2. For all r≥0 deterministic adapted norm remainder ≥c|y|−C r by physical tilt and coercivity at |y|=4r for u small. Centers/motion lower localization by extension a=C_h if |w' y|≤C_0 n, else strict transverse margin. Negative time in ordinary coords large tail via reflection of true support q chosen. Wide u* >0 implies Q≥ c z sqrt n, bound any M-rem via B_zm ≤C (m^ρ z² +√m z) from temporal factors. All inherited labels mapped in notes. 
`)
await eval(load("tx"))("upper",String.raw`\section{How a second difference sets a scale}\label{u:scales}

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

\begin{corollary}\label{u:power}
Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
\begin{equation*}
 \sd T_{n,t}+\E T_{n,t}-n g(t)
 \le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
\end{equation*}
In particular the bound is~$C_H n^\chi$ throughout~$|nt-nt_0|\le H n^{2\chi}$.
\end{corollary}

\paragraph{Strategy.}
At a putative counterexample, use a large fluctuation scale~$Q$ and choose a width~$w$ such that~$n\dd_t(w/n)=Q$. If~$Q$ greatly exceeds~$R(n,t)$ then~$w\ll Q^2$ by convexity. At this width we can afford to move one of two competing families. This will give a deterministic limit for costs in units of~$Q$, provided we allow a penalty at each end. The penalty derivatives at a minimizing pair must add up to zero in the limit. The limit therefore depends only on the relative position of the penalty centers. Restricting to independent, far apart transverse windows gives determinism. Planarity gives convexity, which lets us compare with a much longer chord. Finally we send the penalties to a limit to return to the original endpoints.

The first issue is how to control shorter chords of slightly different slope at a counterexample. There may be no common estimate of the form~$\dd_t(u)\asymp u^p$. We will vary the equation defining~$R$ itself as we increase the candidate scale.

\subsection{Comparison between lengths and directions}\label{u:comp}

For~$A\ge1$ introduce
\begin{equation}\label{u:RA}
 s\dd_t\left(\frac{R_A(s,t)^2}{A^2 s}\right)=R_A(s,t)>0\,,\qquad
 B_A(s,t)=\sup_{1\le m\le s}(s/m)^\rho R_A(m,t)\,.
\end{equation}
Thus~$R_1=R$ and~$B_1=B$. In this section comparisons are uniform on each fixed bounded slope interval. If the reciprocal of a slope also appears, both slopes must be in the interval.

\begin{lemma}\label{u:grow}
The scales are well defined. For~$r,b\ge1$,
\begin{align}
 cA^2\le R_A(s,t)&\le C(A^2+A\sqrt s)\,,\label{u:rough}\\
 R_A(s,t)\le R_A(r s,t)&\le\sqrt r\,R_A(s,t)\,,\label{u:timeR}\\
 r^\rho B_A(s,t)\le B_A(r s,t)&\le\sqrt r\,B_A(s,t)\,,\label{u:timeB}\\
 b B_A(s,t)\le B_{b A}(s,t)&\le b^2 B_A(s,t)\,.\label{u:ampl}
\end{align}
The last comparison holds also for~$R_A$. In particular
\begin{equation}\label{u:Rbound}
 B_A(s,t)\le C\big(A^2 s^\rho+A\sqrt s\big)\,,\qquad
 B(s,t)\le C s^\rho R(s,t)^{1-2\rho}\,.
\end{equation}
\end{lemma}

\begin{proof}
The even function~$\dd_t$ is convex, vanishes at zero and satisfies~$\dd_t(u)\le C u$ for~$u>0$ and~$\dd_t(u)\ge c u$ for~$u$ sufficiently large. It can vanish on an interval. Still the left side in the equation for~$R_A$, divided by the candidate value of~$R_A$, is continuous, starts at zero and increases strictly to infinity once positive. Indeed dilating the candidate by~$b$ multiplies the ratio by at least~$b$. The two linear bounds give~\eqref{u:rough}.

To prove~\eqref{u:timeR}, test the candidates~$R_A(s,t)$ and~$\sqrt r R_A(s,t)$ at length~$rs$, using~$\dd_t(u/r)\le\dd_t(u)/r$ for the first. Separating~$m\le s$ and~$s\le m\le rs$ in the supremum gives~\eqref{u:timeB}. Testing~$b R_A(s,t)$ and~$b^2 R_A(s,t)$ at parameter~$bA$ proves the analog of~\eqref{u:ampl} for~$R_A$, which gives~\eqref{u:ampl}. The first bound in~\eqref{u:Rbound} follows by 
… [2537 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:32:04</summary>

````text
<current_time_reminder>It is 2026-12-13 08:32:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:32:08*

````text
exec
text([load("bv"),load("br"),load("be")]);await eval(load("b"))("wc -w src/*.tex; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (pages=[1],width=910,name=\"test\")=>{for(let p of pages){let r=await tools.exec_command({cmd:\"pdftoppm -f \"+p+\" -l \"+p+\" -singlefile -scale-to-x \"+width+\" -scale-to-y -1 -png out/\"+name+\".pdf out/page\",workdir:load(\"bdir\")});if(r.exit_code)text(r);else image(await tools.view_image({path:load(\"bdir\")+\"/out/page.png\"}))}}","async file=>(await tools.exec_command({cmd:\"cat \"+file,workdir:load(\"bdir\"),max_output_tokens:100000})).output","async (file,trans)=>{let prev=await eval(load(\"br\"))(file); let next=trans(prev);if(next===prev||typeof next!=\"string\") throw Error(\"unchanged or not string\"); await eval(load(\"bf\"))(file,next)}"]
  133 src/00.tex
 2017 src/basic.tex
  312 src/bibliography.tex
 2034 src/change.tex
 2702 src/contact.tex
  152 src/front.tex
  712 src/intro.tex
 1815 src/rate.tex
  846 src/upper.tex
10723 total
Sun Dec 13 08:32:08 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:32:08</summary>

````text
<current_time_reminder>It is 2026-12-13 08:32:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:32:46*

````text
exec
await eval(load("tx"))("upper",String.raw`
\subsection{A sequence of counterexamples}\label{u:record}

At integer length~$s$ let~$A(s)$ be the infimum of the numbers~$a\ge1$ for which, for every~$|t|\le1$ with~$st\in\Z$ and every~$x\ge1$,
\begin{equation}\label{u:trial}
 \PP\big(|T_{s,t}-s g(t)|>B_{a x}(s,t)\big)\le e^{-x}\,.
\end{equation}
This infimum is admissible by continuity in the parameter from~\eqref{u:ampl} and continuity from below of probabilities. By Proposition~\ref{b:ordinary} and~$B_{a x}(s,t)\ge c s^\rho(a x)^2$ from the length one term, $A(s)\le C s^{1/4-\rho/2}\sqrt{\log(2+s)}$.

Boundedness of~$A(s)$ implies Theorem~\ref{u:upper}. Indeed this gives the assertion for these integer endpoints by~\eqref{u:ampl}. For steeper slopes interchange the axes and reflect, using~\eqref{u:change} and~\eqref{u:timeB} to return to the original scale. Finally changing~$t$ to~$[st]/s$ costs~$O(1)$ in the centering and at most a constant factor in the bound for~$B$, by~\eqref{u:change}. All these steps hold uniformly on each bounded interval of slopes.

Suppose then that~$A(s)$ is unbounded, and put
\begin{equation*}
 \alpha=\tfrac14-\tfrac{\rho}4\,,\qquad
 \gamma=\tfrac12+2\alpha=1-\tfrac{\rho}2<1\,.
\end{equation*}
There are arbitrarily large records~$n$ with~$A=A(n)\to\infty$ such that
\begin{equation}\label{u:reg}
 A(s)\le A\max(1,(s/n)^\alpha)\qquad(s\ge1)\,.
\end{equation}
Indeed, starting from any running maximum, maximize~$A(s)/s^\alpha$ at or beyond it, using decay at infinity. At such~$n$ take~$t,x$ witnessing failure with~$A/2$. Write
\begin{equation}\label{u:Z}
 Z=A x\,,\qquad Q=B_Z(n,t)\,.
\end{equation}
Since~$B_{Z/2}(n,t)\ge Q/4$, for~$c_0=1/4$ this gives
\begin{equation}\label{u:fail}
 \PP\big(|T_{n,t}-ng(t)|>c_0 Q\big)>e^{-x}\,.
\end{equation}
All limits in the proof of Theorem~\ref{u:upper} are through this sequence or a subsequence. In particular~$n,t,x,Z,Q$ all refer to the current record.

\subsection{A symmetric choice of width}\label{u:sym}

Choose~$u>0$ and~$p$ by
\begin{equation}\label{u:width}
 \dd_t(u)=Q/n\,,\qquad w=nu\,,\qquad p=\frac{g(t+u)-g(t-u)}{2u}\,.
\end{equation}
There is a unique~$u$ since~$\dd_t$ increases strictly once positive. We have
\begin{align}
 &x=o(n)\,,\qquad Q=o(n)\,,\qquad w=O(n)\,,\nonumber\\
 &c Z^2 n^\rho\le Q\,,\qquad c Q\le w\le Q^2/Z^2\,,\qquad
 |p|+Q/w\le\mu(e_2)\,.\label{u:wbd}
\end{align}
Indeed, by Proposition~\ref{b:ordinary} and~\eqref{u:fail},
\begin{equation*}
 Q\le C\big(\sqrt{n\log(2+n)}+\sqrt{nx}+x\big)\,.
\end{equation*}
Together with~$Q\ge c Z^2 n^\rho$ this gives~$x=o(n)$ and~$Q=o(n)$. The linear growth of~$\dd_t$ at infinity gives boundedness of~$u$. The one-sided secants at~$t$ are~$p\pm Q/w$ and each has absolute value at most~$\mu(e_2)$. Finally~$Q\ge R_Z(n,t)$, so monotonicity of the defining ratio for~\eqref{u:RA} gives~$n\dd_t(Q^2/(Z^2 n))\ge Q$. This proves the upper bound for~$w$.

In coordinates~$(r,y)$ a lattice site has physical coordinates
\begin{equation}\label{u:coord}
 (nr,tnr+w y)\,.
\end{equation}
For a displacement in these coordinates subtract the linear expression
\begin{equation}\label{u:linear}
 nr g(t)+p w y=\zeta\cdot(nr,tnr+w y)\,,\qquad
 \zeta=(g(t)-tp,p)
\end{equation}
from a cost and divide by~$Q$. Call the result its reduced cost. The deterministic reduced shape at~$(1,v)$ is
\begin{equation*}
 f(v)=\frac{n}{Q}(g(t+u v)-g(t)-p u v)\,.
\end{equation*}
Thus~$f(0)=0$, $f(\pm1)=1$ and, for any~$p_0\in\partial g(t)$,
\begin{equation}\label{u:coerc}
 |f(v)|\le |v|\quad(|v|\le1)\,,\qquad
 f(v)\ge |v|\quad(|v|\ge1)\,,\qquad
 |p-p_0|w/Q\le1\,.
\end{equation}
These follow by convexity and the slopes of the two secants. For~$r>0$ the reduced shape equals~$r f(y/r)$, always at least~$|y|-2r$. With~$p_0$ in place of~$p$ the reduced shape is nonnegative.

We will use a particular support~$\zeta_0=(g(t)-tp_0,p_0)$ satisfying
\begin{equation}\label{u:support}
 (\zeta_0)_1\ge |p_0|\,,\qquad (\zeta_0)_1\ge\mu(e_2)/2\,.
\end{equation}
To see this, reflect to take~$0\le t\le1$. At~$t=0$ take~$p_0=0$. Otherwise a supporting vector has nonnegative entries by reflection. For~$t<1$ compare its action on~$(1,t)$ and on~$(t,1)$, which have the same norm. At~$t=1$ average a support with its reflection about the diagonal. In either case~$g(t)\ge\mu(e_1)=\mu(e_2)$ gives the second assertion. Here and below a line supporting~$g$ gives a supporting vector of~$\mu$ by homogeneity and convexity, first locally around~$(1,t)$, hence globally.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:32:46</summary>

````text
<current_time_reminder>It is 2026-12-13 08:32:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:33:30*

````text
exec
await eval(load("tx"))("trials",String.raw`\section{Short connections and large deviations at a record}\label{u:short}

We first use the record property~\eqref{u:reg} to control pairs of points and then pairs of small cells. This will give two reductions. We can rule out~$x\to\infty$ in~\eqref{u:fail}. In the remaining case we can pass to limits of penalized minima without any union bound over microscopic endpoints.

\subsection{One pair of points}

Put~$\Psi(v)=\max(v,v^2)$ for~$v>0$ and~$P_0(r)=r^\rho$ when~$0<r\le1$, $P_0(r)=r^\gamma$ when~$r>1$. Consider vertices whose displacement is~$(r,y)$ in~\eqref{u:coord}, with~$s=nr\ge1$ and physical slope~$t'=t+u y/r$ in a fixed bounded interval. Then, for~$v\ge1$, the absolute error of the free passage time from the norm in units of~$Q$ is at most
\begin{equation}\label{u:pair}
 C\Psi(v/x)P(r,y)\,,\qquad
 P(r,y)=P_0(r)+\max(1,r^\alpha)\sqrt{|y|}
\end{equation}
except with probability at most~$e^{-v}$. Indeed, by~\eqref{u:trial} and~\eqref{u:reg}, before dividing by~$Q$ the threshold can be taken to be
\begin{equation*}
 C\Psi(v/x)\,B_{Z\max(1,r^\alpha)}(s,t')\,.
\end{equation*}
Here we used~\eqref{u:ampl} in both directions. If~$|t'|>1$ first swap the axes and reflect, using~\eqref{u:trial} at length~$s|t'|$ and then~\eqref{u:change}, \eqref{u:timeB} and~\eqref{u:ampl}. Now apply~\eqref{u:change} to shift from~$t'$ to~$t$. The first term with slope~$t$ is at most~$P_0(r)Q$ up to a constant by~\eqref{u:timeB} and~\eqref{u:ampl}. The second uses
\begin{equation}\label{u:factor}
 Z\sqrt{s|t'-t|}=Z\sqrt{w|y|}\le Q\sqrt{|y|}
\end{equation}
by~\eqref{u:wbd}. This proves~\eqref{u:pair}. In particular~$P(r,y)\le C r^\rho$ for~$0<r\le1$ and~$|y|\le C r$. Also~$P(r,y)\le C M^\gamma$ for~$1\le r\le C M$ and~$|y|\le C M$, $M\ge1$.

We record two uniformity conventions. Rounding the vertices from physical positions with~$nr$ larger than a fixed constant changes~$s$ by~$O(1)$ and the expression under the square root on the right of the equality in~\eqref{u:factor} by~$O(1)$. The extra term in~$P$ is thus at most~$C\max(1,r^\alpha)Z/Q$, with~$Z/Q\le C n^{-\rho}$. Also if~$w/n$ is bounded below by a positive constant, then the bound~$C M^\gamma\Psi(v/x)$ on the error in units of~$Q$ applies to \emph{all} physical displacements of size at most~$C M n$, $M\ge1$. Indeed~$Q\ge c Z\sqrt n$ in this case. Use the larger coordinate for length~$s$ and~\eqref{u:Rbound} at parameter~$Z\max(1,(s/n)^\alpha)$, observing that~$\rho+2\alpha\le\gamma$ and~$Q\ge c Z^2 n^\rho$.

\subsection{Connections to a cell}\label{u:cell}

In this subsection all squares are in the coordinates~\eqref{u:coord}. Fixed points used as anchors can be rounded to nearest physical vertices. We keep~$a>0$ fixed as~$n\to\infty$. We give the estimates for~$a\le1$. They also hold on any fixed bounded range of~$a$ with constants depending on the upper bound.

\begin{lemma}\label{u:connect}
Take a square of side~$\theta a$ centered at~$(r_0,y_0)$ and an anchor at~$(r_0-a,y_0)$, with~$\theta>0$ sufficiently small. Uniformly for all lattice sites in the square the reduced free cost from the anchor is at most
\begin{equation}\label{u:cap}
 C\theta a+C a^\rho\Psi(v/x)
\end{equation}
except with probability at most~$C e^{-v}$, for~$v\ge1$ and large~$n$. The same holds for connections to a later anchor and with~$p_0$ in place of~$p$. The constants are independent of~$a,\theta$.
\end{lemma}

\begin{proof}
Subdivide the square dyadically in both variables. At depth~$j$ assign to each subsquare its center moved back by~$a 2^{-j}$ in time, so the root is the anchor. Round to lattice sites. Follow the nested chain for each point until~$na2^{-j}$ is between a large fixed constant and twice that constant. The displacements before rounding have time comparable to~$a2^{-j}$ and transverse component of absolute value~$\le C\theta a 2^{-j}$ at a parent of depth~$j$. Thus~\eqref{u:coerc} gives reduced shape cost at most~$C\theta a2^{-j}$, also with~$p_0$. Rounding adds~$O(1/Q)$ per piece by Lipschitz continuity of~$\mu$ and boundedness of the coefficients. Take the stopping constant large enough that the physical slopes after rounding remain bounded, using~$w=O(n)$.

Use~\eqref{u:pair} with~$v+C_1(j+1)$ for the~$O(4^{j+1})$ pairs at this depth. The bound sums to~$C a^\rho\Psi(v/x)$, since the extra term from rounding is at most~$C n^{-\rho}\le C(a2^{-j})^\rho$ in~$P$, and
\begin{equation*}
 \Psi((v+C_1(j+1))/x)\le C(j+1)^2\Psi(v/x)\,.
\end{equation*}
The last bounded physical distances can be connected by prescribed paths for cost~$C(v+\log(2+n))$ simultaneously outside probability~$C e^{-v}$, by~\eqref{b:pres}. This and the rounding errors divided by~$Q$ are absorbed for all large~$n$ since~$Q\Psi(v/x)\ge c n^\rho A^2 v$. Summing the deterministic errors proves~\eqref{u:cap}. Reversing the construction proves the other orientation.
\end{proof}

The useful consequence is a lower bound uniform over two cells. Let their centers differ by~$(r,y)$ and their sides be at most~$\theta a$. Extend to a fixed anchor at time~$a$ earlier than the first center on its line of slope~$t$ and one at time~$a$ later than the second on its line of slope~$t$. If~$r+2a\ge c_1 a$ and the extended physical slope is in a fixed bounded interval, then simultaneously for pairs in the two cells the reduced free costs are at least
\begin{equation}\label{u:extend}
 (r+2a) f\big(y/(r+2a)\big)-C\theta a
       - C\Psi(v/x)\big(a^\rho+P(r+2a,y)\big)-O(1/Q)
\end{equation}
except with probability at most~$C e^{-v}$. Indeed subtract the two upper connections of Lemma~\ref{u:connect} from the free time between the anchors. Use~\eqref{u:pair} for that time, taking~$n$ sufficiently large. Constants can depend on~$c_1$ in the comparison of the rounded parameters. With~$p_0$ in place of~$p$ we can use zero in place of the first term. In using this estimate with the disjoint occurrence inequality, the witness to an unusually cheap path between the cells con
… [103 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:33:30</summary>

````text
<current_time_reminder>It is 2026-12-13 08:33:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:34:21*

````text
exec
await eval(load("tx"))("trials",String.raw`
\subsection{Excluding a diverging tail parameter}\label{u:large}

\begin{lemma}\label{u:bounded}
On the sequence~\eqref{u:fail} the parameter~$x$ stays bounded.
\end{lemma}

\begin{proof}
Suppose along a subsequence~$x\to\infty$ and~$u=w/n$ has a limit. Write~$k$ for a large fixed integer. We use constants independent of~$k$ until choosing~$n$ sufficiently large after~$k$.

\step{The probability of a sum of errors}
We spell out the calculation used for both signs of the deviation. Suppose there are at most~$C_0 k$ tests. Each positive error in units of~$Q$ is at most
\begin{equation}\label{u:unit}
 C k^{-\rho}\Psi(v/x)
\end{equation}
except with probability at most~$C e^{-v}$ for every~$v\ge1$. Suppose that for thresholds on any subset of the tests the joint event being estimated costs at most the product of those tail bounds raised to a fixed positive power. This holds for events of disjoint occurrence of cheap paths by Section~\ref{b:product}. It also holds for a bounded number of classes independent within each class, by H\"older's inequality.

For any~$d>0$, the probability that the indicated errors add up to at least~$d$ is at most
\begin{equation}\label{u:sum}
 C_{k,C_0,d} \exp(-c(C_0,d) k^{\rho/2} x)
\end{equation}
for large~$n$ at each fixed~$k$. More precisely we bound the union of the corresponding joint threshold events. Truncate each error at~$d$, round down to multiples of~$d/(4C_0 k)$, decreasing once more if needed for strict inequalities, and sum over the finitely many lists. The remaining positive thresholds~$u_i$ have sum~$\ge d/2$. By inverting~\eqref{u:unit} each threshold gives an exponent at least
\begin{equation*}
 c x\min\{k^\rho u_i,(k^\rho u_i)^{1/2}\}\,.
\end{equation*}
We can take~$v\ge1$ since~$x\to\infty$ at fixed~$k$. If at least~$d/4$ comes from~$k^\rho u_i\le1$, sum the linear terms. Otherwise use~$\sum_i\sqrt{u_i}\ge\sqrt{\sum_i u_i}$ on the other terms. Both give the exponent in~\eqref{u:sum} after adjusting for the fixed power in the joint bound.

\step{Upper deviation}
Concatenate~$k$ chords on the prescribed straight line with longitudinal lengths~$n/k$ up to rounding. Take the connecting paths inside balls of radius~$C n/k$ about the successive starting points. For a fixed sufficiently large~$C$, except with probability~$C k e^{-c n/k}$ these restrictions do not increase the costs, by~\eqref{b:length} and~\eqref{b:pres}. The restricted costs depend on independent sets of weights within each of a bounded number of classes. Thus for the finitely many thresholds just used the single chord bounds~\eqref{u:unit} apply, by~\eqref{u:pair} and~$x=o(n)$, adding the exceptional probability to each marginal. Rounding has total error~$O(k/Q)$. Equation~\eqref{u:sum} bounds the upper probability by~$o(e^{-x})$ on choosing~$k$ large.

\step{Cutting a cheap path}
We must cut also when the transverse displacement becomes large, to control the term~$\sqrt{|y|}$ in~\eqref{u:pair}. Follow a geodesic from~$(0,0)$ to~$(1,0)$ in~\eqref{u:coord}. Cut at the first vertex where the displacement from the previous cut has maximum norm at least~$1/k$ in these coordinates. Stop at the endpoint or after~$M k$ full pieces, whichever occurs first. Here~$M$ is a large fixed integer chosen before~$k$. If fewer than~$M k$ full pieces were taken, include the possible short last piece. Otherwise reserve the entire remainder for a separate estimate. Displacements have overshoot~$o(1/k)$ since~$w,n\to\infty$ at fixed~$k$. Assign each cut to a cell of a square grid of side~$\theta a$, with~$a=1/(20k)$ and~$\theta>0$ small. The lists of cells are in a fixed bounded set depending on~$M$, and there are only finitely many at fixed~$M,k,\theta$.

Let~$(r_i,y_i)$ denote the displacement of one cut piece, excluding the reserved remainder. We use two lower estimates. Each has a random deficit with marginal bounds~\eqref{u:unit} for a fixed pair of cells. Each deficit event can be taken to be the existence of a cheap path for that pair.
\begin{enumerate}
\item Subtracting the support~$\zeta_0$, every piece has reduced cost at least~$-C\theta/k$ up to the random deficit.
\item Subtracting~$\zeta$, every full piece has reduced cost at least
\begin{equation}\label{u:pos}
 c_1/k-C_1 r_i
\end{equation}
up to its random deficit, where~$c_1=1/10$ and~$C_1=12$ will do.
\end{enumerate}

\step{Verification of the two lower estimates}
If the time difference~$r$ of the cell centers is below~$-a$, a backward displacement costs order~$n/k$ above the supporting form. Indeed reflecting the first coordinate of~$\zeta_0$ gives another supporting form, so the excess of the norm over~$\zeta_0$ is at least~$2(\zeta_0)_1 n|r_i|$ for~$r_i<0$. Replacing~$\zeta_0$ by~$\zeta$ loses at most~$Q|y_i|$. Thus both estimates hold without any deficit outside probability~$C_k e^{-c_k n}$ by~\eqref{u:support}, \eqref{b:tail} and a union bound over polynomially many pairs. This exceptional probability can be discarded for the whole argument since~$x=o(n)$.

Otherwise apply~\eqref{u:extend}. The extended longitudinal displacement is at least~$a$ and at most~$2/k$, and the absolute transverse displacement is at most~$2/k$. This gives bounded physical slopes since~$u$ is bounded, and gives~\eqref{u:unit} for the errors. For the first assertion use the nonnegative shape after subtracting the support, absorbing~$O(1/Q)$ in~$C\theta/k$. For the second, if~$r_i\le1/(3k)$ a full piece in this case has transverse displacement at least~$1/k$ in absolute value. Thus the extended slope in normalized coordinates has absolute value above one and~\eqref{u:coerc} gives a shape term at least~$(1-C\theta)/k$. Since~$r_i\ge-(1+\theta)/(20k)$ this implies~\eqref{u:pos} for small~$\theta$. For~$r_i>1/(3k)$ the shape term is bounded below by~$-2/k$, which suffices as well.

\step{Fewer than~$M k$ full pieces}
Use the first estimate and choose~$\theta$ so small that the total deterministic loss is below~$c_
… [2097 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.7 seconds
Output:


test words 12874 lines 1222 labels 130
unused 48 b:D, b:heavysec, b:monge, b:oblique, b:strictest, basics, c:J, c:contact, c:def, c:flat, c:int, c:integration, c:move, c:regular, c:shift, c:top, d:gain, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, r:finite, r:one, r:rate, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:bounded, u:cell, u:comp, u:dd, u:grow, u:large, u:linear, u:record, u:scales, u:shift, u:short, u:sym, u:width
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.
Output written on test.pdf (29 pages, 448167 bytes).
Pages:           29
File size:       448167 bytes

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:34:24</summary>

````text
<current_time_reminder>It is 2026-12-13 08:34:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:34:26*

````text
exec
await eval(load("b"))("tail -40 out/test-build.txt; grep -n -C2 'LaTeX Warning' out/test.log")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Rc files read:
  /etc/LatexMk
Latexmk: Run number 1 of rule 'pdflatex'
This is pdfTeX, Version 3.141592653-2.6-1.40.22 (TeX Live 2022/dev/Debian) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
Latexmk: Run number 2 of rule 'pdflatex'
This is pdfTeX, Version 3.141592653-2.6-1.40.22 (TeX Live 2022/dev/Debian) (preloaded format=pdflatex)
 restricted \write18 enabled.
entering extended mode
939-] (./test.aux)
940-
941:LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.
942-
943- ) 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:34:26</summary>

````text
<current_time_reminder>It is 2026-12-13 08:34:26 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:34:31 UTC

I’ve written the large-deviation part of the upper bound so it also covers a transverse width comparable to the path length. The earlier argument used a narrower width. A reflection of a supporting line gives the estimate needed for backward steps even in the wider case.

<details><summary>Reasoning summary — 2026-12-13 08:34:52</summary>

**Sketching oblique transform**

**Drafting two-panel figure**

</details>

*Tool call — 2026-12-13 08:35:01*

````text
exec
await eval(load("bf"))("notes/figures.md",`
Fig u:tilt. Question: what permits a transverse shift with price strictly below μ(v) even if g has a corner? Idea: use oblique faces instead of horizontal-time cuts. In original normalized r,y coords the faces are r_original = r_adapted −σ w' y/n, so endpoints on ordered faces may be in reverse original time. Attach equal legs to recover a forward displacement for the two-cell estimate. Exact affine geometry at illustrative σ=+1,w'=.8n,h=.8. Arrows label shifted points X,Y and two extensions a; original normalized grid axes, r=0 and r=h oblique. Schematic path. Uses t=.25, w=n for illustration only, no claim of actual t,u. Verify that Y−X and positions with r1=0,r2=.8. 
`,">>")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:35:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:35:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:35:53*

````text
exec
await eval(load("tx"))("balance",String.raw`\section{Endpoint penalties and the balance of their derivatives}\label{u:pen}

We turn to bounded~$x$ in~\eqref{u:fail}. The main point is to pass from the one-step comparison of Proposition~\ref{c:shift} to a statement about a derivative. We cannot differentiate the cost with respect to a lattice endpoint. We can differentiate with respect to the center of a smooth penalty on that endpoint. Putting one penalty at each end of a path will also allow us to compare a free path with a path confined to a strip.

\subsection{Choosing the faces}\label{u:adapt}

Write~$m=\mu(e_2)$ temporarily. Pass to a subsequence so that~$Q/w\to d_*\ge0$. We need the transverse coefficient of our linear cost to have absolute value strictly below the transverse time constant. If~$d_*>0$ we have this by~\eqref{u:wbd}. If~$d_*=0$ it might fail, for instance if the shape had a long straight side. In that case we can change the faces of the strip.

Take~$\sigma=0$ if~$d_*>0$ or~$|p|\le7m/8$. Otherwise take~$\sigma=\sign t$. Use the coordinates
\begin{equation}\label{u:orient}
 l=x_1+\sigma x_2\,,\qquad j=x_2\,,\qquad
 v=(-\sigma,1)\,,\qquad \Lambda=1+\sigma t\,.
\end{equation}
For~$\sigma\ne0$ these are precisely the strips in~\eqref{b:oblique}. We have~$1\le\Lambda\le2$. Put~$p_v=\zeta\cdot v$, $\mv=\mu(v)$. In both cases for large~$n$,
\begin{equation}\label{u:strict}
 |p_v|\le\mv-\kappa_0
\end{equation}
for a fixed~$\kappa_0>0$. Indeed in the second case~$|p-p_0|\le Q/w\le m/8$ by~\eqref{u:coerc} and~\eqref{u:wbd}. Thus~$|p_0|\ge3m/4$ and~$(\zeta_0)_1\ge3m/4$ by~\eqref{u:support}. Also~$(\zeta_0)_1\le m$. It follows that~$5m/8\le\zeta_1\le9m/8$, and~$p$ has the sign of~$t$ by evenness and convexity. Hence~$|p_v|\le3m/8$ while~$\mu(v)\ge m$. This argument works with~$\sigma=0$ whenever~$|p|\le7m/8$, without taking any limit.

Set~$w'=w/\Lambda$. We use scaled coordinates~$(r,Y)$ adapted to the faces, so that
\begin{equation}\label{u:adapted}
 l=\Lambda nr\,,\qquad j=tnr+w'Y\,,\qquad
 (x_1,x_2)=nr(1,t)+w'Y v\,.
\end{equation}
The same point has coordinates~$(r-\sigma w'Y/n,Y)$ in~\eqref{u:coord}. In particular the transverse coordinate has not changed. The reduced cost always uses the same physical form~$\zeta$ in~\eqref{u:linear}.

\begin{lemma}\label{u:local}
Fix~$H<\infty$ and~$\epsilon>0$. There is~$c>0$ such that simultaneously for all pairs with~$-H\le r_1\le r_2\le H$ in~\eqref{u:adapted}, the reduced free cost from~$(r_1,Y_1)$ to~$(r_2,Y_2)$ is at least
\begin{equation}\label{u:global}
 c|Y_2-Y_1|-\epsilon(|Y_1|+|Y_2|)-J_n\,,
\end{equation}
where~$J_n\ge0$ has all fixed moments bounded uniformly in large~$n$.
\end{lemma}

\begin{proof}
First suppose~$w'|Y_2-Y_1|\le C_H n$ with~$C_H$ any fixed constant. Group~$Y_1,Y_2$ by integer parts~$d_1,d_2$. In each unit band a bounded number of small cells in the original coordinates~\eqref{u:coord} suffice, since~$w'/n$ is bounded. The difference of the original time coordinates is between~$-C_H$ and~$2H+C_H$. Use~\eqref{u:extend} with a fixed~$a>C_H+2$. The extended time is between one and a fixed constant, and the physical slope after extension is bounded. See Figure~\ref{fig:tilt}.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=2.26cm,y=1.40cm,font=\small]
 \fill[window!68] (1.12,-1.4) -- (1.92,-1.4) -- (-.32,1.4) -- (-1.12,1.4) -- cycle;
 \draw[guide] (1.12,-1.4) -- (-1.12,1.4) node[above] {$r=0$};
 \draw[guide] (1.92,-1.4) -- (-.32,1.4) node[above] {$r=h$};
 \draw[flow,guide] (-1.93,0) -- (2.60,0) node[below left=2pt] {original time};
 \draw[flow,guide] (-1.75,-1.37) -- (-1.75,1.55) node[above] {$Y$};
 \draw[pathA] (.76,-.95) -- (.78,-.63) -- (.69,-.61) -- (.43,-.1) -- (.49,.14) -- (.22,.32) -- (.23,.58) -- (.04,.95);
 \draw[flow,saving] (-1.24,-.95) -- node[midway,below] {$a$} (.76,-.95);
 \draw[flow,saving] (.04,.95) -- node[midway,above] {$a$} (2.04,.95);
 \draw[trace] (-1.24,-.95) -- (2.04,.95);
 \node[markpoint,label=below left:{$(0,Y_1)$}] at (.76,-.95){};
 \node[markpoint,label=above right:{$(h,Y_2)$}] at (.04,.95){};
 \foreach \x/\y in {-1.24/-.95,2.04/.95}{\draw[fill=white] (\x,\y) circle [radius=1.8pt];}
\end{tikzpicture}
\caption{Extension in the original coordinates, drawn schematically. Labels on the faces use~\eqref{u:adapted}. The two endpoints can be in reverse order in the original time coordinate. Adding two connections of duration~$a$ gives a forward chord between the anchors, shown dashed.}\label{fig:tilt}
\end{figure}

By~\eqref{u:coerc} the first term in~\eqref{u:extend} is at least~$|Y_2-Y_1|-C$. The coefficient of~$\Psi(v_0/x)$ for a tail parameter~$v_0$ is at most~$C(1+|d_1-d_2|^{1/2})$. Since~$\Psi(v_0/x)\le v_0^2$ for~$v_0\ge1$, the probability of violating~\eqref{u:global} with allowance~$J_n=b$ in this pair of bands is at most
\begin{equation*}
 C\exp\big(-c(b+|d_1|+|d_2|)^{1/4}\big)
\end{equation*}
for large~$b$, with constants here allowed to depend on~$H,\epsilon,C_H$. The sum gives all the asserted moments.

For~$w'|Y_2-Y_1|>C_H n$ use~\eqref{u:strict} and the triangle inequality. If~$C_H$ was chosen large enough, the excess of the norm over~$\zeta$ is at least~$c_1 S$ with~$S=n+w'|Y_2-Y_1|$, and the physical length is at most~$C S$. Since~$Q/w'\le C$, a violation of~\eqref{u:global} with~$c$ sufficiently small and allowance~$b$ requires a lower deviation from the norm at least
\begin{equation*}
 c_2\big(S+Q(|Y_1|+|Y_2|+b)\big)\,.
\end{equation*}
By~\eqref{b:tail} the probabilities are exponentially small in this quantity. They sum over all individual pairs, with uniformly bounded moments for the required allowance, since the number of vertices in any unit band is~$O_H(n^2)$. This proves the lemma.
\end{proof}

Consequently, for bounded endpoints and a bounded upper bound on the reduced cost, all visits of even a free walk to the region~$|r|\le H$ between the endpoint faces are bounded in probability in transverse units. Cut at any visit. Apply~\eqref{u:global} to both piece
… [271 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:35:53</summary>

````text
<current_time_reminder>It is 2026-12-13 08:35:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:35:56*

````text
exec
store("b1","intro basic contact rate change upper trials balance")
await eval(load("build"))(load("b1"));await eval(load("b"))("grep 'fig:tilt' out/test.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:

test words 13599 lines 1293 labels 138
unused 49 b:D, b:heavysec, b:monge, b:strictest, basics, c:J, c:contact, c:def, c:flat, c:int, c:integration, c:move, c:regular, c:top, d:gain, intro, main:bm, main:coll, main:fast, main:proc, main:shape, main:size, main:wandl, main:wandu, r:finite, r:one, r:rate, th:bm, th:coll, th:main, th:tails, th:wander, u:Z, u:adapt, u:bounded, u:cell, u:comp, u:dd, u:grow, u:large, u:local, u:orient, u:pen, u:record, u:scales, u:shift, u:short, u:sym, u:width
unused source 13 AB, ABG, ABI, AD, Ale, BGHH, DCTT, DEP, Elb, Mar, RSZZ, vBK, zhang
Output written on test.pdf (31 pages, 479600 bytes).
Pages:           31
File size:       479600 bytes

\newlabel{fig:tilt}{{2}{29}{Extension in the original coordinates, drawn schematically. Labels on the faces use~\eqref {u:adapted}. The two endpoints can be in reverse order in the original time coordinate. Adding two connections of duration~$a$ gives a forward chord between the anchors, shown dashed.\relax }{figure.caption.162}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:35:58</summary>

````text
<current_time_reminder>It is 2026-12-13 08:35:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:36:01*

````text
exec
await eval(load("bv"))([29],860)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:36:01</summary>

````text
<current_time_reminder>It is 2026-12-13 08:36:01 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 08:36:06 UTC

The draft now gives a rule for choosing the strip faces using only the symmetries of the square lattice. If a vertical shift could cost the full transverse time constant, the proof switches to diagonal faces. I’ve checked the coordinate change and added a figure showing how to compare the resulting paths.

*Tool call — 2026-12-13 08:36:40*

````text
exec
await eval(load("tx"))("balance",String.raw`
\subsection{The penalties}

Take strips~$0\le l\le N$ with~$N/(\Lambda n)\to h\in(0,\infty)$. For integer heights~$i,j$ write
\begin{equation*}
 X=i/w'\,,\qquad Y=(j-t N/\Lambda)/w'\,,\qquad
 K_N(X,Y)=\frac{D_N(i,j)-\zeta\cdot(N-\sigma(j-i),j-i)}{Q}\,.
\end{equation*}
Thus~$K_N$ is the reduced cost for a crossing. For centers~$a,b\in\R$ put
\begin{equation}\label{u:penmin}
 U_N(a,b)=\inf_{X,Y}
 \left(K_N(X,Y)+\varphi_1(X-a)+\varphi_2(Y-b)\right)\,,
\end{equation}
using the indicated grids for~$X,Y$. We will use two choices, with parameters fixed as~$n\to\infty$ and~$0<\lambda\le1$.

If~$Q/w\to0$, take~$M\ge1$ and put
\begin{equation}\label{u:sympen}
 \varphi_1(s)=\varphi_2(s)=M\sqrt{\lambda^2+s^2}\,.
\end{equation}
If~$Q/w\to d_*>0$, we have~$\sigma=0$ and~$w'=w$. Increasing~$M$ without bound would then violate the Lipschitz condition on the physical costs. Instead take~$0<\delta<d_*/4$ and put
\begin{equation}\label{u:asympen}
 \varphi_1(s)=\frac{w}{Q}\left((\mv-\delta)\sqrt{\lambda^2+s^2}-p s\right)\,,\qquad
 \varphi_2(s)=\varphi_1(-s)\,.
\end{equation}
These penalties approximate the costs of connecting the desired endpoints to the chosen ones by transverse paths.

Both choices are smooth, strictly convex and have uniformly bounded first and second derivatives for fixed parameters. They obey
\begin{align}
 &\varphi_i(s)\ge \tfrac12|s|\,,\qquad
   \varphi_1(0)=\varphi_2(0)=:\lambda_N\longrightarrow\lambda_\infty\,,\label{u:penlb}\\
 &\left|p_v+\tfrac{Q}{w'}\varphi'_1(s)\right|,\
   \left|-p_v+\tfrac{Q}{w'}\varphi'_2(s)\right|\le\mv-\kappa
   \qquad(s\in\R)\label{u:penlip}
\end{align}
for some~$\kappa>0$ and all sufficiently large~$n$. For the first choice use~\eqref{u:strict}. For the second, $\mv-|p|\ge Q/w$ in~\eqref{u:wbd} gives the first assertion, and the linear terms cancel in the second. In both cases~$\lambda_\infty$ can be made arbitrarily small with~$\lambda$.

\paragraph{Removing excursions at the faces.}
The bounds in~\eqref{u:penlip} are for the physical offer and terminal cost. A free walk between the faces with endpoints~$X,Y$ satisfies
\begin{equation}\label{u:trim}
 \text{reduced cost of the walk}
 +\varphi_1(X-a)+\varphi_2(Y-b)\ \ge\ U_N(a,b)-o_\PP(1)\,.
\end{equation}
The error is uniform over all such walks in a fixed polynomial-size box in physical space and all~$a,b$ for fixed penalty parameters. We use~$o_\PP(1)$ for a quantity tending to zero in probability.

Indeed retain the subwalk from the last visit to the initial face before the first visit to the terminal face, to that first visit. It stays in the strip and uses no edges on its faces, since longitudinal coordinates change by at most one. Each removed part joins two vertices on the same face with height difference~$l_1$. With probability tending to one, simultaneously for all possible pairs in the box its cost is at least
\begin{equation*}
 (\mv-\kappa)|l_1|-C_\kappa\log^2(2+n)\,.
\end{equation*}
For~$|l_1|$ at least a large multiple of~$\log^2(2+n)$ apply~\eqref{b:tail} and a union bound, and for smaller displacements use nonnegativity. By~\eqref{u:penlip} this pays for changing the endpoints in the penalized objective, including the linear subtraction, up to~$O_\kappa(\log^2(2+n)/Q)=o(1)$ in reduced units. This proves~\eqref{u:trim}. A free geodesic between any two endpoints of polynomial size can be used in this argument by~\eqref{b:length} and~\eqref{b:pres}, enlarging the box.

\begin{lemma}\label{u:tight}
The minima in~\eqref{u:penmin} are attained and integrable for large~$n$. The functions~$U_N$ are tight for local uniform convergence. For centers in compact windows the minimizing endpoints and all scaled transverse positions of their strip paths are bounded in probability.
\end{lemma}

\begin{proof}
Use~\eqref{u:global} with~$\epsilon=1/4$, together with~\eqref{u:penlb} and any prescribed pair. These imply attainment and integrability. To get uniform estimates, test at~$X=0$, $j$ nearest to~$tN/\Lambda$ using a free geodesic. Its reduced cost is bounded in probability by~\eqref{u:pair}, the deterministic shape term being~$O(1/Q)$ from rounding. By~\eqref{u:trim} this gives
\begin{equation*}
 U_N(0,0)\le 2\lambda_N+\|\varphi'_2\|_\infty/w'+O_\PP(1)\,.
\end{equation*}
The free cost bound is independent of the penalties and the trimming error tends to zero at each fixed choice. Combining with~\eqref{u:global}, under~\eqref{u:sympen} we obtain for every minimizing pair at~$(0,0)$
\begin{equation}\label{u:collapse}
 (M-\tfrac14)(|X|+|Y|)\le 2M\lambda+M/w'+Z_n
\end{equation}
on events of probability tending to one, with~$Z_n$ bounded in probability independently of~$M,\lambda$. Under~\eqref{u:asympen} the same statement holds with~$1/4$ in place of~$M-1/4$ on the left and~$C\lambda+C/w'$ in place of the first two terms on the right, independently of~$\delta,\lambda$. For centers displaced from zero by~$O(1/w')$ only the constants on the rounding terms change.

Boundedness in probability of~$U_N(0,0)$ and the deterministic Lipschitz bounds for~$U_N$ give tightness by compactness on bounded sets. The endpoints stay bounded in probability uniformly on compact windows by~\eqref{u:global}. The localization of all path positions follows from the observation after Lemma~\ref{u:local}.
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

<details><summary>Context added by the Codex harness — 2026-12-13 08:36:40</summary>

````text
<current_time_reminder>It is 2026-12-13 08:36:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 08:37:28*

````text
exec
await eval(load("tx"))("balance",String.raw`
\subsection{Balance at the two ends}\label{u:bal}

\begin{proposition}\label{u:det}
Every subsequential limit of~$U_N$ is a deterministic function of~$b-a$, convex in that variable.
\end{proposition}

\begin{proof}
Suppose~$U_N$ converges in law locally uniformly to~$U_\infty$. Let~$M_0\ge1$ bound both penalty derivatives in absolute value. For Lebesgue almost every~$a,b$ the limiting function is almost surely differentiable there by the Lipschitz bound, Rademacher's theorem and Fubini's theorem. At such a point put
\begin{equation*}
 P_1=-\partial_a U_\infty(a,b)\,,\qquad P_2=-\partial_b U_\infty(a,b)\,.
\end{equation*}
We will use two competing penalties at the first end to show
\begin{equation}\label{u:zero}
 \E[(P_1+P_2)(M_0+1-P_1)]=0\,.
\end{equation}
Reversing the strip gives a second identity. Their sum will be the negative of a square.

\step{Choosing one end by a lag}
Take~$\xi\downarrow0$ so slowly that~$w'/(\xi Q^2)\to0$, possible by~\eqref{u:wbd} and~$Z\to\infty$. Replace the first penalty in~\eqref{u:penmin} by
\begin{equation}\label{u:two}
 \min\big(\varphi_1(X-a+\xi),\,\varphi_1(X-a-\xi)+2\xi r\big)\,,
 \qquad |r|\le M_0+1\,.
\end{equation}
Use a measurable minimizing pair~$X_r,Y_r$, and let~$A_r$ be the event that the first offer wins. The change in the objective is bounded by~$C\xi$ uniformly. For fixed~$r$, and also jointly with an independent uniform~$r$ in this interval, we have
\begin{equation}\label{u:grad}
 \big(\varphi'_1(X_r-a),\varphi'_2(Y_r-b)\big)
 \ \Longrightarrow\ (P_1,P_2)
\end{equation}
jointly with the cost function and, in the latter case, with~$r$.

To verify this, take a joint subsequential limit of the function, the bounded derivatives and~$r$. The chosen pair gives an additive~$O(\xi)$ approximation for the original minimum at~$(a,b)$. Testing it at~$(a+s,b+t')$ bounds the increment of~$U_N$ from above by
\begin{equation*}
 -s\varphi'_1(X_r-a)-t'\varphi'_2(Y_r-b)+C(s^2+(t')^2)+C\xi\,.
\end{equation*}
Pass to the limit for rational~$s,t'$ and use differentiability. The limiting pair is necessarily as in~\eqref{u:grad}. In particular it is independent of the uniform~$r$. The winning inequality in~\eqref{u:two} now gives, jointly for this random~$r$,
\begin{equation}\label{u:wins}
 \one_{A_r}\ \Longrightarrow\ \one_{\{P_1<r\}}\,,
\end{equation}
since the difference quotient of the two penalties without the lag differs from~$\varphi'_1(X_r-a)$ by~$O(\xi)$ uniformly and~$\PP(P_1=r)=0$.

\step{A one-step comparison}
In physical units the offers and terminal cost, apart from the lag~$c=2\xi Qr$, are
\begin{align*}
 G_1(i)&=p_v i+Q\varphi_1(i/w'-a+\xi)\,,\\
 G_2(i)&=p_v i+Q\varphi_1(i/w'-a-\xi)\,,\\
 f_0(j)&=-p_v j+Q\varphi_2((j-tN/\Lambda)/w'-b)\,.
\end{align*}
The omitted constant in the objective is deterministic and independent of the endpoints. Strict convexity of~$\varphi_1$ makes~$G_1-G_2$ strictly increasing. By~\eqref{u:penlip} these three functions obey~\eqref{c:lip}. Use Proposition~\ref{c:shift} for either sign of the displacement~$\epsilon=\pm1$ in the second coordinate of the strip. A shift of both selected endpoints has no linear expense since the two linear terms cancel. The endpoint change for a winner of type one is therefore
\begin{equation*}
 \frac{\epsilon Q}{w'}\big(\varphi'_1(X_r-a+\xi)+\varphi'_2(Y_r-b)\big)
       +O(Q/(w')^2)
\end{equation*}
in physical units.

First truncate the starts in the old field to~$I=[-L,L]\cap\Z$, using the corresponding truncated minimizer. In the new field allow all starts for both offers. This unrestricted minimum has the same expectation as the original unrestricted minimum. Subtract the old truncated expectation, integrate in~$r$ and then let~$L\to\infty$ at fixed~$n$. The minimum expectations converge by monotonicity and the integrable bounds of Lemma~\ref{u:tight} for the bounded perturbation~\eqref{u:two}. For each realization and~$r$ all minimizing pairs lie in a bounded set, so we may use the same fixed tie rule and the indicators and bounded derivatives converge too.

The integral of the expected loss over~$c$ is bounded independently of~$I$ by~\eqref{c:integrable}. Changing to~$r$ and dividing by~$Q/w'$ yields at most~$C w'/(\xi Q^2)$. Using both signs therefore gives
\begin{equation}\label{u:avg}
 \left|\int_{-M_0-1}^{M_0+1}\E\left[\one_{A_r}
   \big(\varphi'_1(X_r-a+\xi)+\varphi'_2(Y_r-b)\big)\right]\diff r\right|
 \le C\left(\frac{1}{w'}+\frac{w'}{\xi Q^2}\right)\,.
\end{equation}
The limit by~\eqref{u:grad} and~\eqref{u:wins} gives~\eqref{u:zero}.

\step{Reversal}
Rotate the strip by~$\pi$ and translate to start on its left face again. The new transverse coordinates are the negatives of the former ones in reverse order, up to a common deterministic translation of size~$O(1/w')$ by rounding. The two penalties in reversed order with their arguments negated are the same pair by~\eqref{u:sympen} or~\eqref{u:asympen}. The limiting function at the reversed centers~$(-b,-a)$ is the original function at~$(a,b)$ in this coupling. Therefore the derivatives in~\eqref{u:zero} become~$-P_2,-P_1$, giving
\begin{equation*}
 \E[(-P_2-P_1)(M_0+1+P_2)]=0\,.
\end{equation*}
Adding~\eqref{u:zero} gives~$\E(P_1+P_2)^2=0$. By Fubini's theorem the directional derivative of~$U_\infty$ along~$(1,1)$ vanishes almost everywhere almost surely. Absolute continuity on lines, first on almost every such line and then continuity, give
\begin{equation}\label{u:inv}
 U_\infty(a+s,b+s)=U_\infty(a,b)
 \qquad(a,b,s\in\R)
\end{equation}
in the same realization.

\step{Determinism and convexity}
At fixed centers restrict both endpoints and the paths in~\eqref{u:penmin} to a transverse window of radius~$L$ about the reference chord in scaled coordinates. By Lemma~\ref{u:tight} this changes the minimum with probability tending to zero as~$L\to\infty$, taking~$n\to\infty$ first. At centers shifted by~$\lceil4L w'\rceil/w'$ use the translated window. The corresponding restricted vari
… [901 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 08:37:28</summary>

````text
<current_time_reminder>It is 2026-12-13 08:37:28 UTC.</current_time_reminder>
````

</details>


---

[index](README.md) · [previous](part-006.md) · [next](part-008.md)
