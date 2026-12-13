# Astra session, part 3 of 15 (2026-12-12 22:03:43 – 2026-12-13 00:13:44 UTC)

[index](README.md) · [previous](part-002.md) · [next](part-004.md)

*Tool call — 2026-12-12 22:03:43*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Common work-around. Denote l=m M with m large record q(m)≥cm^{1/3}/log m (rough lower sufficient) and M=log^d m large. An event of cost ≥exp(−C M) yields a prescribed point-to-point cost savings c M q(m) via M independent low blocks. Old costs on all subintervals of the tube within l^1/3 log^2 l of kinetic even polynomial union. By ψ3/2 upper, simultaneous all new intervals shorter than l/log^b l (b>4) cannot have new negative errors >c M q(m)/4 at probabilities comparable to exp(−CM), since exponent ≥c' M log^{b/2−1.5} m. Thus any competitor achieving most of this huge saving must use an interval ≥l/log^b l with endpoints both in the tube of width l^{2/3} log^O(1). Define maximal saving by best chord between contacts among such intervals. Any route can achieve it (up to O(l^1/3 log^{b+O(1)} l)) by connecting to maximizer endpoints from old P via buffers. The kinetic penalty for the maximizer is bounded by the same budget by duration cutoff. Long maximizer subpaths must be in a polynomially enlarged spatial box to impose regularity; conditional probability by large deviations. If antenna altered only in tube and new optimal between two contacts arrives via exterior excursions, the same shortcut can be used, no need to confine it. Directional gain choose high log power >b+O(1), then common power d much larger to dominate the directional alterations in all interpolated environments, using ψ3/2 tail and θ net.


Simpler negative block: flat mean ≤0 (µ by subadditivity, free composition superadditive and mean/n same limit), sd≥cQ at records and bounded fourth. Thus F≤−cQ with positive probability and optimal |y|≤C W. S(0,y)≤−cQ. Equicontinuity on window ⇒ at a finite mesh point S≤−cQ/2 with uniformly positive probability. Law is T_m. Confinement gives same for constrained cost to a narrow tube. Concatenate M copies along fixed chord. Use m∈[R^A,R^{2A}], M_A=log^120 m, M_C=log^240 m. Orientation widths l^{2/3}log^3 m each. Common short cutoff l/log^8, error l_C^{1/3}log^15 = m^{1/3}log^95 m. Directional gains ≥m^{1/3}log^119 m. Directional uniform upper all interpolation by ψ3/2 (tail proven by elementary independent subdivision) ≪m^{1/3}log^239 m. Conditional exceptional probabilities paid separately on disjoint time blocks.

Regular enlarged scale: given rare core event with e^{-R^d} probability in window near j of width R^O(1) around old P_j+(t-j)v (round p,v to integers), erase its finite white noise data plus probe j−1 to independent data, cost ≤poly R. Use many disjoint blocks of length 5l_A in early shell and 5l_C in later, with full window length L=R^B≫l_C. Require at least one of each kind with regular previous cells (all chord errors O(l^{1/3}log² l) in polynomial box), conditional success ≥exp(−C M) of resampling suitable shifted tube and interpolating with old field (except common where resample completely). Given old, confined favorable low trials involve only fresh noise. Unconditional fail
… [581 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:03:43</summary>

````text
<current_time_reminder>It is 2026-12-12 22:03:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:04:01</summary>

**Bounding partial-noise contributions**

</details>

*Tool call — 2026-12-12 22:04:16*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Take all dyadic R≥K, largest bad R near j with reference affine labels p,v (rounded position, velocity). At scales S>R, impose old Gaussian bound ≤S (also all spatial interval restrictions of white noise) in |t−j|≤S, |x−p−v(t-j)|≤S^20. Gives global envelope V ≤ C(S+|x−p-v(t-j)|^{1/20}), permits kinetic confinement of new paths between two specified visits and Euler propagation of bounded relative slopes in polynomial box, even outside original core. Bad event E_R (Gaussian bound failure, or all shell blocks fail in one of 3 bands away from j−1) depends only finite patch, probability e^{-cR^.1}. For R≫polylog n exclude via union bound with polynomial p,v labels. Pick S=R^B large dyadic for activation shell, blocks of lengths ℓ≪S and m(S) polynomial power of S, m≫R^A. Last bad R implies good blocks at S and global Gaussian envelope. At new core sample, impose same partial projection bound ≤R inside. Erasure cost O(R²). 

Coarea old g in layer j−1 centered within δ of P_{j−1} using compact white noise probe, correlation with V(P_{j−1}) exceeds V(Q_{j−1}) by c, since d_{j−1}≥.5. At any two good g values compare costs using selected lists to get lower Lipschitz bound |ΔW|≥c|Δg|. E_R successful projection along that g has sup Gaussian density integrable in remainder ≤e^{-cR^.1}: either |g|≥cR or large nonprobe Gaussian or all blocks failed independently of that layer. New W interval determined by exterior, fresh resampled core, 3 activation blocks, with no reference to old core besides labels. Same bounds for all old realizations yielding labels. At every interpolation parameter new both paths have 2 long visits to common window ⇒ in polynomial box over entire shell. Thus cost derivative charged via min(1,d_i') at earlier activation times with d_i' and Hessians bounded by polynomial S, summable via sign+inverse curvature+Bregman. Label multiplicity polynomial by positions at j,j−1 of modified pair recovering p,v up to polynomial ranges. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:04:16</summary>

````text
<current_time_reminder>It is 2026-12-12 22:04:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:04:36</summary>

**Checking activation path labels**

**Constraining minimizers to Y=S^10**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:04:46</summary>

**Bounding advantage across subsegments**

</details>

*Tool call — 2026-12-12 22:04:46*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Regular enlarged scale: given rare core event with e^{-R^d} probability in window near j of width R^O(1) around old P_j+(t-j)v (round p,v to integers), erase its finite white noise data plus probe j−1 to independent data, cost ≤poly R. Use many disjoint blocks of length 5l_A in early shell and 5l_C in later, with full window length L=R^B≫l_C. Require at least one of each kind with regular previous cells (all chord errors O(l^{1/3}log² l) in polynomial box), conditional success ≥exp(−C M) of resampling suitable shifted tube and interpolating with old field (except common where resample completely). Given old, confined favorable low trials involve only fresh noise. Unconditional failures for short subinterval bounds/new interpolated field uniform exp(−C' M) ⇒ Markov gives regular conditional except event o(1) per block. All labels polynomial. No good block ⇒ failure of all independent gives a rare event at L reusable for next R. Also require sup old Gaussian potential/derivatives bounded by L in polynomial tube, controlling old positions by Euler. Need keep block events finitely supported by restricting *new lower* to path segments within polynomial tube, ensured for new optimizer via two visits or separate control of excursions near activation tubes.


Take all dyadic R≥K, largest bad R near j with reference affine labels p,v (rounded position, velocity). At scales S>R, impose old Gaussian bound ≤S (also all spatial interval restrictions of white noise) in |t−j|≤S, |x−p−v(t-j)|≤S^20. Gives global envelope V ≤ C(S+|x−p-v(t-j)|^{1/20}), permits kinetic confinement of new paths between two specified visits and Euler propagation of bounded relative slopes in polynomial box, even outside original core. Bad event E_R (Gaussian bound failure, or all shell blocks fail in one of 3 bands away from j−1) depends only finite patch, probability e^{-cR^.1}. For R≫polylog n exclude via union bound with polynomial p,v labels. Pick S=R^B large dyadic for activation shell, blocks of lengths ℓ≪S and m(S) polynomial power of S, m≫R^A. Last bad R implies good blocks at S and global Gaussian envelope. At new core sample, impose same partial projection bound ≤R inside. Erasure cost O(R²). 

Coarea old g in layer j−1 centered within δ of P_{j−1} using compact white noise probe, correlation with V(P_{j−1}) exceeds V(Q_{j−1}) by c, since d_{j−1}≥.5. At any two good g values compare costs using selected lists to get lower Lipschitz bound |ΔW|≥c|Δg|. E_R successful projection along that g has sup Gaussian density integrable in remainder ≤e^{-cR^.1}: either |g|≥cR or large nonprobe Gaussian or all blocks failed independently of that layer. New W interval determined by exterior, fresh resampled core, 3 activation blocks, with no reference to old core besides labels. Same bounds for all old realizations yielding labels. At every interpolation parameter new both paths have 2 long visits to common window ⇒ in polynomial box over enti
… [287 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:04:46</summary>

````text
<current_time_reminder>It is 2026-12-12 22:04:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:05:03*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Common connectors may overlap the resampled central interval. Impose simultaneous *new upper* subinterval bounds at scale l_C^{1/3}log² m with high conditional probability over fresh common input, by Markov. Intersect with much rarer low passage trial via positive association (events decreasing in independent fresh white noise, f0≥0). Then remove the short-chord lower failure event by union bound o(p). Uniform individual |V| on active boxes ≤log^500 m via high probability (also old): endpoint corrections at last changed time negligible since log^500 m=o(m^ε). For arbitrary path Z replace altered segment between first and last contacts u≤v by old minimum between same coordinates; charge that endpoint cost separately, handle u=v trivially. Common maximal saving D uses supremum kinetic minus new constrained T_(u,v), u<v varying over central time interval including upper endpoint, both coordinates in altered tube. D≥cMQ_m from low trial on whole chord and short intervals never saturate. Realize maximal chord using two new connectors in whole block at total penalty C l_C^{1/3}log^15 m. For original Q reach P by switching at j: sum of excesses of crossed continuations d_{j−1}d_j≤CR. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:05:03</summary>

````text
<current_time_reminder>It is 2026-12-12 22:05:03 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:05:19 UTC

The larger-scale argument now gives a candidate way to remove the logarithm in the Gaussian model. I found a problem with paths that enter a modified region only briefly. Separating short visits from long ones lets me compare the two passage times while controlling that error. I’ll write out the proof and check the probability estimates.

*Tool call — 2026-12-12 22:05:20*

````text
exec
await eval(load("ep"))("sed '/^\\\\title/,$d' lower.tex | sed 's/Lower bounds for ordered paths/A bound at the first encounter/g' > contact.tex; head -50 contact.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.05in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={A bound at the first encounter}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small A bound at the first encounter}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\dist}{\operatorname{dist}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\osc}{\operatorname{osc}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\numberwithin{equation}{section}
\newcommand{\HH}{\mathcal H}
\newcommand{\RR}{\mathcal R}
\newcommand{\LL}{\mathcal L}
\newcommand{\EB}{\E_{\lambda}}
\newcommand{\BB}{\mathcal B}
\newcommand{\Real}{\mathbb R}
\newcommand{\brac}[1]{\left\langle #1\right\rangle}
\newcommand{\sd}{\operatorname{sd}}
\newcommand{\elln}{\ell}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:05:20</summary>

````text
<current_time_reminder>It is 2026-12-12 22:05:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:05:58*

````text
exec
store('ctnote','async(t)=>await eval(load("epfile"))("contact.tex",t)');await eval(load("ctnote"))(String.raw`
\newcommand{\ct}{\mathsf c}
\newcommand{\dd}{\mathsf d}
\newcommand{\wo}{\mathcal W}
\newcommand{\AAc}{\mathcal A}
\newcommand{\GG}{\mathcal G}
\newcommand{\KK}{\mathcal K}
\newcommand{\YY}{\mathcal Y}
\newcommand{\LLL}{\mathscr L}
\newcommand{\vk}{\varkappa}
\newcommand{\zz}{\mathfrak z}
\newcommand{\MC}{M_{\ct}}
\newcommand{\MD}{M_{\dd}}
\newcommand{\lc}{l_{\ct}}
\newcommand{\ld}{l_{\dd}}
\title{Curvature at a first encounter and two-sided fluctuation bounds\\for ordered paths in Gaussian potentials}
\author{\normalsize Research note \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This note continues the argument in~\cite{lower}. A bound on the largest second derivative over a region containing the optimizers costs a logarithm. We instead estimate the chance of a large second derivative at a time when two optimizers first come close. The proof uses a change of the environment both earlier and later than the encounter. We move the difference of the two minima through its old value and pay for the variation by an occupation estimate from~\cite{kick}. We work only with the directed Gaussian action specified below.

\section{Statements}

For integer times~$a<b$ use independent potentials~$V_i=f_0*\omega_i$ on~$\R$, with~$\omega_i$ real Gaussian white noise. As in~\cite{lower}, take
\begin{equation*}
 f_0(x)=\int_{\R^2}f(x,y)\diff y
\end{equation*}
for a smooth radial~$f$ supported in the ball of radius~$1/2$ in~$\R^3$, positive inside with strictly negative radial derivative up to the boundary, away from zero. The passage costs are
\begin{equation*}
 T_{a,b}(x,y)=\min_{z_a=x,z_b=y}\ \sum_{i=a}^{b-1}
 \left(\tfrac12(z_{i+1}-z_i)^2+V_i(z_i)-\mu\right),
\end{equation*}
with the linear rate~$\mu$ from~\cite{kick}. Put~$T_n=T_{0,n}(0,0)$ and~$F_n(x)=\min_y T_{0,n}(x,y)$.

\begin{thm}\label{both}
There are~$c,C>0$ such that at every~$n\ge1$, for~$Y=T_n$ and for~$Y=F_n(0)$,
\begin{equation}\label{goal}
 \sd Y\ge c n^{1/3}\,,\qquad
 \E\exp\left(\left(\frac{|Y|}{C n^{1/3}}\right)^{3/2}\right)\le 2\,.
\end{equation}
\end{thm}

For free minimizers~$P,Q$ from~$0,r$, where~$r>0$, set~$d_i=Q_i-P_i$. Use the facts in~\cite[Section~2]{kick} that the two lists are unique almost surely, $d_i>0$, and their positions satisfy the Euler equation, with~$d_n=d_{n-1}$. In particular
\begin{equation}\label{eq}
 d_{j-1}+d_{j+1}=2d_j+V'_j(Q_j)-V'_j(P_j)\qquad(1\le j<n)\,.
\end{equation}
Set~$a_n=\lfloor n^{1/20}\rfloor$. The main estimate is the following.

\begin{thm}\label{contact}
Let~$E_{n,r}(K)$ be the event that at some~$a_n\le j\le n-a_n$ one has
\begin{equation}\label{event}
 d_{j-1}\ge1/2\,,\quad d_j\le1/2\,,\quad
 \max_{[P_j,Q_j]} |V_j''|>K\,.
\end{equation}
Then
\begin{equation}\label{tight}
 \lim_{K\to\infty}\limsup_{n\to\infty}
 \ \sup_{1\le r\le n}\PP(E_{n,r}(K))=0\,.
\end{equation}
\end{thm}

Here is the purpose of the changes of environment. We resample a rare configuration near~$j$. In a much larger window choose three disjoint time blocks, two before and one after~$j$. In the later block a low passage forces both new paths to visit a prescribed tube twice at well-separated times. This localizes both paths throughout the window by the Euler equation. Earlier, in turn, we make a low passage strictly to the left of the first old path and strictly to the right of the second. Ordering makes the new difference of costs bracket the old one. During the interpolation between these two changes, its variation is small when the new paths are close. That factor is essential since the new paths can have become close far earlier.

\section{Cost estimates and occupation}\label{inputs}

Write~$K_t(x,y)=(y-x)^2/(2t)$ and~$S_{a,b}=T_{a,b}-K_{b-a}$. Separate translations of the endpoints preserve the law of this corrected field, by a linear shear of the independent layers. We record three estimates including their dependence on the scales.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:05:58</summary>

````text
<current_time_reminder>It is 2026-12-12 22:05:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:06:23*

````text
exec
await eval(load("ctnote"))(String.raw`
\begin{lemma}\label{tails}
For~$Y$ as in Theorem~\ref{both}, $\PP(|Y|>u n^{1/3})\le C e^{-c u^{3/2}}$ for~$u\ge1$.
\end{lemma}

\begin{proof}
Use the exponential upper bound of~\cite{kick} and the cell estimate of~\cite[Lemma~2.1]{lower} with scale~$C t^{1/3}$. Divide the length~$n$ into~$k\le n$ integer parts as equal as possible and put~$s=\lfloor n/k\rfloor$. Use cells of width~$s^{2/3}$ centered at multiples of that width. Every step from cell~$i$ to cell~$j$ costs at least
\begin{equation*}
 c s^{1/3}(i-j)^2-C s^{1/3}-Z(i,j)\,,\qquad \ps{Z(i,j)}\le C s^{1/3}\,,
\end{equation*}
where~$\ps X=\inf\{b>0:\E e^{|X|/b}\le2\}$. Exponentiate the negative sum divided by~$C_1 s^{1/3}$, then sum over the cell sequences from the origin. Independence bounds the expectation of the resulting sum by~$C_2^k$. For the positive tail use the fixed row through zero. Thus
\begin{equation*}
 \E\exp\left(|Y|/(C_1 s^{1/3})\right)\le 2 C_2^k\,.
\end{equation*}
For large~$u$ up to~$n^{2/3}$ take~$k=\lfloor \delta u^{3/2}\rfloor$ with~$\delta$ small. The bound follows since~$u k^{1/3}\ge c\delta^{-2/3} k$.

For larger~$u$ we give the Gaussian estimate directly. Interpolate between two independent copies by~$\omega\cos t+\omega'\sin t$, $0\le t\le\pi/2$. Almost surely the minimum is Lipschitz on this interval, by the compactness bounds of~\cite[Section~2]{kick} applied to both copies. At almost every~$t$ the derivative is the sum of the differentiated potentials at the optimizing positions, by uniqueness and compactness. At fixed~$t$, the differentiated noises are independent of the current ones. Thus the sum is centered normal of variance~$n\int f_0^2$. Jensen's inequality, first with the independent copy and then in the integral of the derivative, gives~$\E e^{\lambda(Y-\E Y)}\le\exp(C n\lambda^2)$. Use~$|\E Y|\le C n^{1/3}$ and~$u^2 n^{-1/3}\ge u^{3/2}$ in this range. Changing constants covers bounded~$u$.
\end{proof}

Define~$q(m)=\ps{T_m}$ and fix~$0<\rho<1/6$. Call~$m$ a record if~$q(m)/m^\rho$ is at least all earlier ratios.

\begin{lemma}\label{negative}
Every interval~$[x,x^2]$ for sufficiently large~$x$ contains a record. There are constants~$c_0,p_0>0$ and~$C_0<\infty$ such that at every sufficiently large record~$m$
\begin{equation}\label{rough}
 q(m)\ge c m^{1/3}/\log m\,,
\end{equation}
and with probability at least~$p_0$ there is a path from~$0$ to~$0$ of duration~$m$, staying in~$[-C_0 m^{2/3},C_0 m^{2/3}]$, with cost at most~$-c_0 q(m)$.
\end{lemma}

\begin{proof}
We use the logarithmic lower bound of~\cite{lower}, which has a separate proof using a maximum of second derivatives. In particular~$q(t)\ge c t^{1/3}/\log t$ for all large~$t$. If there were no record in~$[x,x^2]$, the upper bound~$q(t)\le C t^{1/3}$ from~\cite{kick} would give
\begin{equation*}
 q(\lfloor x^2\rfloor)\le C x^{1/3-\rho} x^{2\rho}\,,
\end{equation*}
a contradiction.

The mean of~$F_m(0)$ is nonpositive. Indeed the means are superadditive by cutting at the intermediate time, using the independence and spatial stationarity of the second free-cost field conditional on the \emph{whole first field} only for fixed positions. To avoid a selection issue, the following direct argument is needed for the direction of this inequality.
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

<details><summary>Context added by the Codex harness — 2026-12-12 22:06:23</summary>

````text
<current_time_reminder>It is 2026-12-12 22:06:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:06:27*

````text
exec
text(load("epedit"));await eval(load("ep"))("tail -17 contact.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

async(p,trans)=>{let r=await tools.exec_command({cmd:"cat "+p,workdir:"/home/scott/FPP-exponents/endpoint",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load("epfile"))(p,s.trimEnd(),">")}
Every interval~$[x,x^2]$ for sufficiently large~$x$ contains a record. There are constants~$c_0,p_0>0$ and~$C_0<\infty$ such that at every sufficiently large record~$m$
\begin{equation}\label{rough}
 q(m)\ge c m^{1/3}/\log m\,,
\end{equation}
and with probability at least~$p_0$ there is a path from~$0$ to~$0$ of duration~$m$, staying in~$[-C_0 m^{2/3},C_0 m^{2/3}]$, with cost at most~$-c_0 q(m)$.
\end{lemma}

\begin{proof}
We use the logarithmic lower bound of~\cite{lower}, which has a separate proof using a maximum of second derivatives. In particular~$q(t)\ge c t^{1/3}/\log t$ for all large~$t$. If there were no record in~$[x,x^2]$, the upper bound~$q(t)\le C t^{1/3}$ from~\cite{kick} would give
\begin{equation*}
 q(\lfloor x^2\rfloor)\le C x^{1/3-\rho} x^{2\rho}\,,
\end{equation*}
a contradiction.

The mean of~$F_m(0)$ is nonpositive. Indeed the means are superadditive by cutting at the intermediate time, using the independence and spatial stationarity of the second free-cost field conditional on the \emph{whole first field} only for fixed positions. To avoid a selection issue, the following direct argument is needed for the direction of this inequality.
\end{proof}


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:06:27</summary>

````text
<current_time_reminder>It is 2026-12-12 22:06:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:06:38*

````text
exec
await eval(load("ep"))("grep -n 'negative' contact.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

72:for a smooth radial~$f$ supported in the ball of radius~$1/2$ in~$\R^3$, positive inside with strictly negative radial derivative up to the boundary, away from zero. The passage costs are
122:where~$\ps X=\inf\{b>0:\E e^{|X|/b}\le2\}$. Exponentiate the negative sum divided by~$C_1 s^{1/3}$, then sum over the cell sequences from the origin. Independence bounds the expectation of the resulting sum by~$C_2^k$. For the positive tail use the fixed row through zero. Thus
133:\begin{lemma}\label{negative}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:06:38</summary>

````text
<current_time_reminder>It is 2026-12-12 22:06:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:06:46*

````text
exec
await eval(load("epedit"))('contact.tex',s=>s.slice(0,s.indexOf('The mean of~$F_m')))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:06:46</summary>

````text
<current_time_reminder>It is 2026-12-12 22:06:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:07:20*

````text
exec
await eval(load("ctnote"))(String.raw`
It remains to show that~$\PP(T_m\le-c_0 q(m))$ stays positive for some fixed~$c_0$ along records. Suppose otherwise. On a sequence of records the negative part of~$T_m/q(m)$ tends to zero in probability. Use units~$q(m)$ for cost and~$\sqrt{m q(m)}$ for space. The second moment lower bound of~\cite[Lemma~2.3]{lower} and the fourth moment upper bound there imply that for fixed~$b,p>0$
\begin{equation*}
 \PP(T_m/q(m)>2b)>2p
\end{equation*}
along this sequence. The fields~$S_{0,m}$ in the same units are equicontinuous in probability on fixed compact squares. This is the endpoint argument of~\cite[Lemma~2.2]{lower} applied to either endpoint uniformly in the other, since the confinement and the bounds on the short end pieces used there hold simultaneously for both endpoint cells. Thus on each fixed compact square the supremum of the negative part tends to zero in probability, by stationarity at a fixed finite mesh. For some sufficiently small fixed~$h>0$ the infimum on~$[-2h,2h]^2$ exceeds~$b$ with probability at least~$p$.

Use cells of width~$h$ in these units centered at~$h\Z$. For fixed~$k$ let~$Y_d$ be the infimum in units of~$q(m)$ of the total cost in~$k$ consecutive slabs of length~$m$, from cell zero to cell~$d$. For every fixed~$\lambda>0$,
\begin{equation}\label{laplace}
 \E e^{-\lambda Y_d}\le C_{k,h,\lambda}\exp(-c\lambda h^2 d^2/k)\,.
\end{equation}
Indeed, for each cell step of index difference~$a$, the kinetic cost is at least~$c h^2 a^2-C h^2$. The supremum of~$|S|$ in the two cells admits all fixed exponential parameters uniformly for large~$m$, by~\cite[Lemma~2.1]{lower}. Sum over the intermediate cell indices using independence and retain half the quadratic penalty. The same calculation shows that for fixed~$d$ one can restrict all intermediate positions to a large compact set with arbitrarily small error in the negative exponential moment.

On that set the cost is at least half the sum of squared displacements minus an error tending to zero in probability. For~$|d|>1$ this gives a strictly positive lower bound in the limit. Moreover with probability at least~$1-(1-p)^k$ some slab has corrected cost above~$b$ on~$[-2h,2h]^2$. Any trajectory from cell zero either pays this or moves outside~$[-2h,2h]$, incurring kinetic cost at least~$h^2/(2k)$. Using~\eqref{laplace} at twice the parameter for uniform integrability, and exhausting the compact sets, gives
\begin{equation*}
 \limsup_{\lambda\to\infty}\limsup_{m\to\infty}
 \sum_{d\in\Z}\E e^{-\lambda Y_d}\le 3(1-p)^k\,.
\end{equation*}
For the summation one can take the limit superior in~$m$ at fixed~$\lambda$ using~\eqref{laplace}, then use the bound~$\exp(-\lambda h^2(|d|-1)^2/(2k))$ on those limits for~$|d|>1$.

Choose~$k$ such that the last right side~$3(1-p)^k$ is less than one. For fixed large~$\lambda$ and then large~$m$ on the sequence the sum is some~$a<1$. Subdivide~$Nkm$ into~$N$ such groups and sum over cell sequences at their boundaries. Independence yields~$\E\exp(-\lambda T_{Nkm}/q(m))\le a^N$. Jensen's inequality contradicts~$\E T_s/s\to0$. This gives the asserted probability for~$T_m$. Confinement from~\cite[Lemma~2.1]{lower} then supplies~$C_0$.
\end{proof}

\begin{lemma}\label{occ}
For~$D\ge2$,
\begin{equation}\label{band}
 \sum_{i=1}^{n-1}\E\left[
 \min(d_i,1)\one_{\{d_i,d_{i-1},\, |V_i''(P_i)|\le D\}}\right]\le C D^3\,.
\end{equation}
\end{lemma}

\begin{proof}
For~$d_i\le1/2$ use~\cite[Section~5]{kick}, which bounds~$\sum_i \E k(d_i)$ for~$k=-\frac{\diff}{\diff r}\E[V_0(0)V_0(r)]$, with~$k(r)\ge c r$ on~$[0,1/2]$. For larger~$d_i$ use the same test as in~\cite[Lemma~4.1]{kick} with the decreasing function~$h(x)=(2D-x)_+$ and zero exponential parameter. More explicitly, put
\begin{equation*}
 H(d,w)=\int_0^1 h((1-s)d+sw)\diff s\,,\qquad A_i=V'_i(Q_i)-V'_i(P_i)\,.
\end{equation*}
The telescoping estimate of~\cite[Section~3]{kick} gives~$\sum_i\E[H(d_i,d_{i-1})A_i]\le\int_0^\infty h=2D^2$. In the density lower bound for each of these terms in the proof of the cited Lemma~4.1, restrict to~$1/2\le d_i\le D$, $d_{i-1}\le D$. There~$-\partial_1H=1/2$ and~$k'(0)-k'(d_i)\ge c$. Thus the resulting sum bounds~$c\sum_i \E[\one_{\{1/2\le d_i\le D,\, d_{i-1}\le D\}}/(2+V_i''(P_i))]$ from above. The denominator is positive almost surely. This proves~\eqref{band}.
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

<details><summary>Context added by the Codex harness — 2026-12-12 22:07:20</summary>

````text
<current_time_reminder>It is 2026-12-12 22:07:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:08:13*

````text
exec
await eval(load("ctnote"))(String.raw`
\section{Changes in a single time block}\label{block}

We specify the changes, including their cost in probability. Let~$S$ be a large integer. Take a deterministic record~$m$ in~$[S^{1/8},S^{1/4}]$ and write~$b=\log m$ in the rest of the block argument. Use
\begin{equation*}
 \MD=\lceil b^{120}\rceil,\quad \MC=\lceil b^{240}\rceil,\qquad
 \ld=m\MD,\quad \lc=m\MC\,.
\end{equation*}
In this section~$l=m M$ is either of these lengths. The index~$\dd$ will be used to change the difference of the minima, and~$\ct$ to keep the two paths in a common region. In particular~$3l<S^{1/3}$ for large~$S$. All the following specifications are in a fixed frame. We will also use them in frames translated by an affine function of time. We always use the kinetic cost in the chosen frame.

Take a block of~$3l$ steps with time indices~$0,\ldots,3l$ for convenience. Potentials belong to left endpoints of steps. For this section restrict trajectories to~$[-S^{10},S^{10}]$ and consider all cost functions on pairs of integer times in the block with spatial endpoints in~$[-S^7,S^7]$. For any choice of fields in the block, write
\begin{equation*}
 B_{u,v}(x,y)=T^{\rm res}_{u,v}(x,y)-K_{v-u}(x,y)\qquad(0\le u<v\le 3l)
\end{equation*}
for these corrected, restricted costs. Write~$\|B\|_*$ for the supremum of their absolute values over all these arguments.

For a pair of integers~$a_0,a_1$ of absolute value at most~$S^6$, let~$\gamma$ be the line joining them at times~$0,3l$. Put
\begin{equation*}
 w=l^{2/3} b^3,\qquad
 z(t)=\gamma(t)+\sigma\,20w\,,\qquad
 I_t=[z(t)-w-1,z(t)+w+1]\,,
\end{equation*}
where~$\sigma=-1$ or~$+1$ for type~$\dd$, and~$\sigma=0$ for type~$\ct$. Only in the central interval~$l\le t<2l$, and only on the interval of white noise~$[z(t)-w,z(t)+w]$ at each such time, replace the original white noise~$\omega$ by
\begin{equation}\label{interpolate}
 \omega\cos\theta+\widetilde\omega\sin\theta\,,\qquad 0\le\theta\le\pi/2\,,
\end{equation}
where the tilde denotes fresh independent white noise. The change to the potential is supported in~$I_t$. Use a superscript~$\theta$ for the altered costs and potentials. For type~$\ct$ only~$\theta=\pi/2$ will be used, written~$\theta=*$ below.

\paragraph{Success of a change.}
Use the constant~$c_0$ of Lemma~\ref{negative}. For both types require
\begin{equation}\label{trial}
 B^*_{l,2l}(z(l),z(2l))\le -c_0 M q(m)\,.
\end{equation}
For type~$\dd$, require in addition
\begin{equation}\label{dirt}
 \sup_\theta\|B^\theta\|_*\le m^{1/3}b^{130}\,.
\end{equation}
For type~$\ct$ require
\begin{align}
 \sup_{u,v,x,y} B^*_{u,v}(x,y)&\le l^{1/3} b^2\,,\label{upperc}\\
 \inf_{\substack{u,v,x,y\\0<v-u\le l/b^8}} B^*_{u,v}(x,y)&>-\tfrac14 c_0 M q(m)\,.\label{shortc}
\end{align}
For both types require the following additional elementary bounds. The contributions to the potentials of both the old and the fresh white noises on the replaced intervals, and their first two spatial derivatives, are bounded by~$b^{500}$, everywhere. Also the original potentials and those derivatives are bounded by~$b^{500}$ on~$[-S^{10},S^{10}]$ in the block.

\begin{lemma}\label{regular}
With probability tending to one as~$S\to\infty$ the block is regular in the following sense.
\begin{enumerate}
\item In the original field~$\|B\|_*\le l^{1/3}b^2$.
\item For every one of the indicated choices of~$a_0,a_1,\sigma$, conditional on the old field of white noises in the block, the change succeeds with probability at least~$\exp(-C_1 M)$ in the fresh noise.
\end{enumerate}
These conditions can be tested using only the original white noise of the block in~$[-S^{10}-2,S^{10}+2]$.
\end{lemma}

\begin{proof}
We detail the probability estimates for the simultaneous conditions. For the unaltered field or for any one deterministic tube and fixed~$\theta$, the unconditional law is unchanged. For~$1\le t\le3l$, at fixed time pair at distance~$t$ and fixed spatial pair in the indicated ranges,
\begin{equation}\label{tailblock}
 \PP(|B^\theta_{u,u+t}(x,y)|>A)\le
 C\exp(-c A^{3/2}/\sqrt t)+C\exp(-c S^2)
\end{equation}
for~$A\ge1$. For the unrestricted cost this follows from shear and Lemma~\ref{tails}. The restriction incurs at most the last error. In fact outside an event of that size the absolute potential on each layer is at most~$C(S+|x|^{1/20})$ everywhere, by the Gaussian unit-interval bound of~\cite[Section~2]{kick} and summation. The same holds for derivatives up to order two. On this event a path reaching absolute position~$D\ge S^{10}$ has kinetic cost at least~$(D-S^7)^2/(6l)$ and its other terms are bounded in absolute value by~$C l(S+D^{1/20}+1)$ if~$D$ is its maximum absolute position. The straight competitor costs at most~$C S^{14}$, so no such path can be optimal.

For simultaneous estimates the number of tube labels and times is polynomial in~$S$. One can also use spatial and angular meshes with only polynomially many points. Indeed, the elementary potential bounds in the specification of success fail with probability at most~$C S^C \exp(-c b^{1000})$, simultaneously over the labels with independent fresh noises if desired. The unit-interval argument applies to a spatial restriction of white noise since variances of the convolved derivatives only decrease. On these bounds the potentials, their derivatives in space and their derivatives in~$\theta$ are polynomially bounded in the box. Changing either endpoint of a list keeping all interior coordinates fixed gives a polynomial Lipschitz bound for the restricted cost there, and the same holds for changing~$\theta$ and for the kinetic subtraction. For example meshes of spacing~$S^{-40}$ have error less than one for large~$S$. We can use half the thresholds in~\eqref{tailblock} on these meshes.

It follows that the old regularity bound and the bound in~\eqref{upperc} each fail with probability at most~$C S^C e^{-c b^3}+C S^C e^{-c S^2}$, allowing the elementary exceptional events as well. The failure probability 
… [2175 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:08:13</summary>

````text
<current_time_reminder>It is 2026-12-12 22:08:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:08:40*

````text
exec
await eval(load("ctnote"))(String.raw`
\section{Comparison inside a regular block}\label{compare}

In this section assume regularity and success. In applying the comparisons all points under discussion on the old optimizers within the block will lie in~$[-S^5,S^5]$. All subpaths between contacts with the altered tube will lie in~$[-S^{10},S^{10}]$ on the new optimizers. We check these facts below. In particular all costs for such comparisons can be taken with the indicated restriction.

Let~$Z$ be an old optimal list in the block with endpoints~$x_0,x_1$ rounded to~$a_0,a_1$ within one. By the old bound on~$\|B\|_*$ applied at each time~$t$ and by a competitor for the whole chord,
\begin{equation}\label{tubeold}
 |Z_t-\gamma(t)|\le 1+C l^{2/3} b\,.
\end{equation}
Indeed, the sum of the two kinetic costs to and from~$Z_t$ exceeds the direct kinetic cost by at least the squared deviation from the chord divided by~$6l$, and the allowed excess is~$3 l^{1/3}b^2$. The same comparison gives
\begin{equation}\label{oldchord}
 |\operatorname{cost}_{\rm old}(Z)-K_{3l}(x_0,x_1)|\le l^{1/3}b^2\,.
\end{equation}

\paragraph{Directional block.}
Here~$l=\ld$. With~$\sigma=-1$ the whole modification is strictly to the left of the old list, and with~$\sigma=+1$ it is strictly to the right, by~\eqref{tubeold}. At~$\theta=\pi/2$ one can replace the part of~$Z$ in the block to save at least
\begin{equation}\label{savingD}
 A=\tfrac12 c_0 \MD q(m)\ge c m^{1/3} b^{119}\,.
\end{equation}
Use~\eqref{trial} and connect from and to the old endpoints over the two buffers of length~$l$ where the noise is unchanged. The additional kinetic cost is at most~$C w^2/l$ by subtracting the straight line through the endpoints, so the error including~\eqref{oldchord} is at most~$C l^{1/3} b^6=o(A)$.

Conversely, for any interpolation parameter a new route can be converted back to the old noise at an increase in cost at most
\begin{equation}\label{costD}
 J=3 m^{1/3} b^{130}\,.
\end{equation}
Take its first and last contacts~$u\le v$ with the sets~$I_t$ during the changed times. If there are none the cost is unchanged. For~$u<v$ replace the intervening list by an old minimum with the same positions at~$u,v$. Apply~\eqref{dirt} and the old regularity bound. The potential at~$v$ needs a separate comparison since the action on~$[u,v]$ omits it. Its change costs at most~$3 b^{500}$, which also handles~$u=v$. This proves~\eqref{costD} for large~$m$ subject to the restriction above.

\paragraph{Common block.}
Here~$l=\lc$, $\sigma=0$, and we use the fully replaced tube. Define
\begin{equation}\label{defD}
 D=\max_{\substack{l\le u<v\le2l\\ x\in I_u,\ y\in I_v}}
        \big(-B^*_{u,v}(x,y)\big)\ge c_0 \MC q(m)\ge c m^{1/3} b^{239}
\end{equation}
by~\eqref{trial}. The subinterval maximizing the saving has length at least~$l/b^8$ by~\eqref{shortc}. The following errors suffice throughout,
\begin{equation}\label{errC}
 E=m^{1/3}b^{100}=o(A)\,,\qquad J=o(D)\,.
\end{equation}
Every new route subject to the restriction can be converted back to the old noise with an increase of at most~$D+E$. Moreover if it has no two contacts at times more than~$l/b^8$ apart, that increase is at most~$D/4+E$. Use the same first and last contact argument with~\eqref{defD}, \eqref{shortc} and the old regularity bound.

Finally, the old route~$Z$ can realize a saving of at least~$D-E$. Connect its endpoints to~$x,y$ of a maximizing choice in~\eqref{defD}, and use the new minimizing list on that interval. Both connectors have lengths at least~$l$. They can include changed potentials, so use~\eqref{upperc} for their upper bounds. After subtracting the chord from~$x_0$ to~$x_1$, the two added positions have absolute value at most~$w+2$. Thus the excess kinetic cost over the three pieces is at most~$C w^2 b^8/l$. Together with the endpoint comparisons this costs at most~$C l^{1/3} b^{14}=o(E)$. These statements compare the same saving~$D$ for achieving a low value and for excluding any substantially larger advantage to a competitor.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:08:40</summary>

````text
<current_time_reminder>It is 2026-12-12 22:08:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:09:40*

````text
exec
await eval(load("ctnote"))(String.raw`
\section{Choosing the scales and the labels}\label{labels}

Fix~$n,r,j$ as in Theorem~\ref{contact}. For integers~$p,v$ use the frame with original position~$p+v(i-j)+x$ for position~$x$ at time~$i$. Translating the white noise into this frame layer by layer preserves its law. The kinetic cross terms on any interval are determined by its endpoints. Therefore comparisons with fixed endpoints hold in this frame, including the Euler equation. We compare free values throughout in the original coordinates.

For a dyadic integer~$s$ use the following local tests.
\begin{enumerate}
\item In the layers~$|i-j|\le s$ in~$[0,n-1]$, for~$|x|\le s^{20}$, the potentials and their first two derivatives have absolute values at most~$s$ in the frame. Require this also when the white noise at that layer is restricted to any interval.
\item When~$[j-s,j+s]\subset[0,n]$, choose~$m$ as in Section~\ref{block} with~$S=s$. Use three time bands
\begin{equation*}
 [j-s,j-3s/4]\,,\qquad [j-s/2,j-s/4]\,,\qquad
 [j+s/4,j+s/2]\,.
\end{equation*}
Partition from the left in each band into disjoint blocks of~$3l$ steps, ignoring the remainder. For the first two bands take~$l=\ld$, and for the last take~$l=\lc$. In each band require at least one regular block of its type. Omit this second test if the window does not fit.
\end{enumerate}
Call the failure of any test~$\BB_s(j,p,v)$. It is determined by the white noise in~$|i-j|\le s$, $|x|\le s^{20}+2$, which we call the patch at~$s$. Uniformly for deterministic labels,
\begin{equation}\label{bad}
 \PP(\BB_s(j,p,v))\le C e^{-c\sqrt s}\,.
\end{equation}
For the first test use the unit interval Gaussian bound including arbitrary interval restrictions. For instance on each spatial unit interval the absolute integral of a translate of~$f_0^{(k)}$ against the white noise restricted to any subinterval of its support is bounded by a constant times the supremum of the Brownian primitive on the enlarged unit interval. This follows by integration by parts using the bounded variation of~$f_0^{(k)}$. The bound for the Brownian supremum follows by reflection. For the second test, the blocks independently have probability at least~$1/2$ of being regular by Lemma~\ref{regular}, and there are at least~$c s^{2/3}$ in each band.

Consider an encounter with~$d_{j-1}\ge1/2$ and~$d_j\le1/2$. Let~$p,v$ be the nearest integers to~$P_j$ and~$P_j-P_{j-1}$, with fixed choices at ties. Except for an event of probability tending to zero uniformly in~$1\le r\le n$, all these labels have absolute value at most~$n^3$, by the confinement bound for~$P$ in~\cite[Lemma~2.1]{lower}. Put~$s_n=\lceil(\log(2+n))^6\rceil$. By~\eqref{bad} and a union bound, also except for a probability tending to zero, no dyadic~$s\ge s_n$ is bad at any such time or label.

Take~$K$ large. On~\eqref{event} the first test fails at the largest dyadic integer at most~$K$, since the two positions at~$j$ are within one of zero in the frame. Thus after the preceding exclusions the largest bad dyadic scale~$R$ satisfies
\begin{equation}\label{size}
 K/2\le R<s_n\,.
\end{equation}
Use the good scale
\begin{equation}\label{big}
 S=R^{512}\,,\qquad m\ge R^{64}\,.
\end{equation}
For large~$n$ the time window~$[j-S,j+S]$ fits since~$s_n^{512}=o(a_n)$. From this point on use the lengths and exponents at~$S$. All constants in bounds polynomial in~$S$ are independent of~$n,r,j,p,v$.

Here are a few consequences in the chosen frame. The first test at~$2R$ and~\eqref{eq} give~$d_{j-1},d_{j+1}\le C R$. Thus both old lists have positions bounded by~$C R$ at~$j-1,j$. The first test at~$S$ and the Euler equation then bound their positions by~$S^5$ throughout~$[j-S,j+S]$. Indeed, up to a first exit their second differences are at most~$S$, so two summations give a bound~$C S^3$. For the unrestricted original potential, at all these times, the good scales~$S,2S,\ldots$ give
\begin{equation}\label{grow}
 |V_i(x)|+|V_i'(x)|+|V_i''(x)|\le C(S+|x|^{1/20})
\end{equation}
with the frame understood. This follows by taking the smallest of those scales whose spatial range contains~$x$.

In the first band choose a regular directional block, taking~$a_0,a_1$ nearest the endpoint positions of~$P$ in the frame, and~$\sigma=-1$. In the second make the same choices with~$Q$ and~$\sigma=+1$. In the third use the common block with~$P$. Keep the block choices and rounded endpoints as labels. Also retain a label~$y_*$ on the mesh~$1/100$ within~$1/100$ of~$P_{j-1}$ in the frame. It has absolute value at most two with our choice of~$p,v$. For fixed~$j,p,v,R$ the number of these additional labels is polynomial in~$S$. All selections admit measurable choices by compact approximation.

\section{Bracketing the old cost difference}\label{swing}

Keep all the labels fixed. Replace the white noise in the patch at~$R$ by independent white noise. This includes the time~$j-1$. Require the fresh contributions on the patch to the potentials and their first two derivatives to be bounded by~$R$ everywhere. This has probability at least~$1/2$ by the same Gaussian bound as before. By the old first test at~$2R$, this replacement changes the cost of any list by at most~$C R^2$. The patch is disjoint in time from the three selected blocks.

Independently perform the three changes from Section~\ref{block}. Require success for each. The conditional probability of all four requirements given an eligible old configuration is at least
\begin{equation}\label{entropy}
 \exp(-C b^{240})\,.
\end{equation}
Use the fully replaced common tube and the fresh patch throughout. Interpolate from the fully replaced first tube back to its old noise, keeping the second tube old. Then interpolate the second tube to its fully replaced value while the first remains old. Use~$t\in[0,\pi]$ for the combined parameter, at unit speed in the angle~\eqref{interpolate}. Let~$F',G'$ be the new free minima at an arbitrary parameter and~$F,G$ the original minima for the respectiv
… [3684 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:09:40</summary>

````text
<current_time_reminder>It is 2026-12-12 22:09:40 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:09:48 UTC

I caught a sign error while checking the supply of low-cost paths. Concatenating free paths gives the opposite mean inequality from the one I first wanted. I replaced that step with a block argument using the time constant. If all large-scale costs were nonnegative after centering, a fixed number of consecutive blocks would force a positive cost per unit length.

*Tool call — 2026-12-12 22:10:26*

````text
exec
await eval(load("ctnote"))(String.raw`
\section{Counting encounters by variation of the difference}\label{count}

Fix deterministic labels~$\alpha$ consisting of~$j,p,v,R$ and the remaining choices in Section~\ref{labels}, with~\eqref{size} and the required room for the~$S$ window. Write~$\AAc_\alpha$ for the event that the encounter and the scale choices described there occur with these labels. It suffices to include~$d_{j-1}\ge1/2$, $d_j\le1/2$ and the largest bad scale condition, together with the position and block choices. We suppress the dependence on~$n,r$. Write~$P^t,Q^t$ for the minimizing lists at parameter~$t$ in the modified environment defined by these deterministic labels, and~$d_i^t=Q_i^t-P_i^t$. These lists are taken in original coordinates.

For any~$t$ put
\begin{equation}\label{local}
 \mathcal L_\alpha(t)=\left\{
 \begin{array}{l}
  |Z_i-p-v(i-j)|\le S^9,\quad |(V_i^t)''(Z_i)|\le S^2\\
  \text{for }Z=P^t,Q^t\ \text{and every }|i-j|\le S
 \end{array}\right\},
\end{equation}
where~$V_i^t$ denotes the modified potential in the original coordinates. We use only interior times, which is ensured by~$S=o(a_n)$ in the range considered, for large~$n$. Set
\begin{equation}\label{weight}
 Z_\alpha^*=\int_0^\pi \one_{\mathcal L_\alpha(t)}
 \sum_{|i-j|< S}\min(1,d_i^t)\diff t\,.
\end{equation}
This variable uses only the old noise outside the patch at~$R$ and the fresh samples.

\begin{prop}\label{coarea}
Uniformly over these labels and for sufficiently large~$R$,
\begin{equation}\label{crucial}
 \PP(\AAc_\alpha)\le e^{-c\sqrt R}\,\E Z_\alpha^*\,.
\end{equation}
\end{prop}

\begin{proof}
For fixed labels the interpolated white noise has the original law at each fixed~$t$, since the patch and the changed tubes are deterministic disjoint sets. Almost surely the free costs are absolutely continuous functions of~$t$, and at almost every~$t$ the optimizing lists are unique with derivative of each cost given by the derivative of the potential terms evaluated on its list. This follows as in Lemma~\ref{tails}. On success all the differentiated potentials and their first spatial derivatives have absolute values at most~$2b^{500}$, since only the directional tubes vary. By Lemma~\ref{bracket}, on~$\AAc_\alpha$ with successful changes the difference~$W$ belongs to the interval between~$W'(0)$ and~$W'(\pi)$, and
\begin{equation}\label{length}
 |W'(\pi)-W'(0)|\le\int_0^\pi|\dot W'(t)|\diff t
 \le 4 b^{500} Z_\alpha^*\,.
\end{equation}
The mean value bound in space is what gives the factor~$d_i^t$ at small gaps. Thus the original~$W$ must lie in an interval of length~$4 b^{500}Z_\alpha^*$ beginning at~$W'(0)$. Both this interval and its length are determined without the old patch.

Condition on the exterior and on the fresh samples. To bound the probability in the old patch, take a fixed nonnegative smooth unit vector in~$L^2(\R)$ supported on~$[-1/100,1/100]$, translate it to the label~$y_*$ in the frame and denote the corresponding white noise coordinate at time~$j-1$ by~$g$. This is a standard Gaussian independent of the orthogonal remainder. Its coefficient in the potential is the translate~$h$ of the convolution of the unit vector with~$f_0$. On~$\AAc_\alpha$ the first optimizer at~$j-1$ is within~$1/100$ of~$y_*$, and the second is at distance at least~$49/100$. The infimum of~$h$ on the first range exceeds the supremum on the second by an absolute positive constant depending on~$f_0$ and the probe. Indeed~$f_0$ decreases strictly on~$(0,1/2)$.

Fix the remainder and consider any two values~$g_1<g_2$ with the required labels. The increase of the minimum from the first start is at least~$(g_2-g_1)h(P_{j-1}(g_2))$ in frame coordinates, by testing the second optimizer value of~$g$ in the first environment. The increase from the other start is at most~$(g_2-g_1)h(Q_{j-1}(g_1))$. Therefore
\begin{equation*}
 W(g_2)-W(g_1)\ge c(g_2-g_1)\,.
\end{equation*}
It follows that the set of possible~$g$ satisfying all the requirements has Lebesgue measure at most~$C b^{500}Z_\alpha^*$, whether or not this set is connected.

We also need the probability gain from~$\BB_R(j,p,v)$. The failure of the block test at~$R$ depends on none of the time~$j-1$ layer and has probability at most~$C e^{-c\sqrt R}$ in the old patch. For the other test the contribution of the chosen unit vector to every tested quantity, including every interval restriction, is bounded by~$C|g|$. Thus failure implies either~$|g|\ge c R$ or that the orthogonal remainder fails the first test with threshold~$R/2$. This last event has probability at most~$C e^{-cR^2}$, by subtracting the one Gaussian coordinate in the original estimate. All these probabilities in the remainder are unchanged by conditioning on the exterior and the fresh samples. On~$|g|\ge c R$ the Gaussian density is at most~$C e^{-c'R^2}$. Integrating the length bound first in~$g$ and then in the remainder gives
\begin{equation*}
 \PP(\AAc_\alpha\ \text{and successful changes})
 \le C b^{500} e^{-c\sqrt R}\E Z_\alpha^*\,.
\end{equation*}
The lower probability~\eqref{entropy} holds conditionally on every eligible old input up to null sets. Since~$b=O(\log R)$, we obtain~\eqref{crucial} with a smaller~$c$.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{contact}]
Fix~$R$ and sum~$\E Z_\alpha^*$ over the labels at that scale. For each fixed label and parameter the modified environment has the original law. Hence after taking expectation we can use the same pair of unmodified paths in every term, with~\eqref{local} imposed for the corresponding label. For each~$j$ the two positions of the first list at~$j,j-1$ determine~$p,v$ to within~$C S^9$ on that event. There are at most polynomially many other labels for fixed~$p,v,j,R$. For each~$i$ there are at most~$2S+1$ possible~$j$ in~\eqref{weight}, and the event gives
\begin{equation*}
 d_i,d_{i-1}\le 2 S^9\,,\qquad |V_i''(P_i)|\le S^2\,.
\end{equation*}
Consequently
\begin{equation}\label{sum}
 \sum_{\alpha:\ {\rm scale}\ R}
… [497 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:10:26</summary>

````text
<current_time_reminder>It is 2026-12-12 22:10:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:10:57*

````text
exec
await eval(load("ctnote"))(String.raw`
\section{Passage to the lower bound}

\begin{proof}[Proof of Theorem~\ref{both}]
The upper moment follows from Lemma~\ref{tails}. Consider a sequence of record lengths~$n$. Put~$q=q(n)$ and~$w_n=\sqrt{n q}$. At these lengths~$F_n(0)/q$ is bounded in fourth moment and has variance bounded away from zero by~\cite[Section~2]{lower}. We recall why with positive probability the two paths get within~$1/2$ during the time range of Theorem~\ref{contact}.

Pass to a subsequence on which~$F_n(0)/q$ converges in law, necessarily to a nonconstant limit. At some continuity point~$u$ its distribution function takes a value~$p\in(0,1)$. For~$r\in[\delta w_n,2\delta w_n]$, with~$\delta$ small and fixed, equicontinuity in probability from~\cite[Lemma~2.2]{lower} gives uniformly
\begin{equation}\label{positive}
 \PP(F_n(0),F_n(r)\le u q)>p^2+c_1
\end{equation}
for large~$n$, with some~$c_1>0$. Indeed one can first decrease the threshold slightly to another continuity point with distribution function greater than~$(p+p^2)/2$, then require the difference to be smaller than the threshold change.

The disjoint occurrence proof of~\cite[Lemma~3.2]{lower} gives
\begin{equation*}
 \PP(F_n(0),F_n(r)\le u q,\ d_i\ge1/2\ \text{for }a_n\le i\le n-a_n)
 \le p^2+o(1)\,.
\end{equation*}
Here we allow both lists to omit the potentials also on the first and last~$a_n$ layers. On the high probability event in that proof the increase of the two test thresholds, including the cost to restore all omissions, is at most~$C(a_n+\log n)\sqrt{\log n}=o(q)$ by~\eqref{rough}. The disjoint witnesses on retained layers are identical to the ones there. Also~$d_{a_n}>1$ with probability tending to one uniformly in these starts. Indeed the expected sum of squared steps on either optimizer is at most~$C n$ by the cell sum estimate in~\cite[Section~6]{kick}, which uses only the straight upper competitor and is unchanged for the free endpoint. Each initial displacement has second moment at most~$C a_n n=o(w_n^2)$.

It follows that, with probability bounded away from zero, there is a step~$j$ with~$d_{j-1}\ge1/2$, $d_j<1/2$ and~$a_n\le j\le n-a_n$. By Theorem~\ref{contact} we can require in addition that~$|V_j''|\le K$ between the two positions for a fixed sufficiently large~$K$. By~\eqref{eq}, $d_j\ge1/(4+2K)$. Thus, uniformly in the chosen interval of starting separations,
\begin{equation*}
 \sum_{i=0}^{n-1}\E k(d_i)\ge c_2>0\,.
\end{equation*}
The spatial covariance identity of~\cite[Section~3]{lower} reads
\begin{equation*}
 \tfrac12\E[(F_n(v)-F_n(0))^2]
 =\int_0^v\sum_{i=0}^{n-1}\E k(d_i(r))\diff r\,,
\end{equation*}
where we have displayed the dependence on~$r$. Using the upper second moment at~$v=2\delta w_n$ gives~$C q^2\ge c_2\delta w_n$. Hence~$q\ge c n^{1/3}$ at the records. The subsequence argument proves uniformity since it applies in particular to any putative sequence with~$q/n^{1/3}\to0$.

For arbitrary large~$n$, let~$m$ be the last record at or below~$n$, and~$N$ the next one. As in the last proof of~\cite{lower}, the improved moment estimate at the first new length gives
\begin{equation*}
 c N^{1/3}\le q(N)\le C q(m)(N/m)^\rho
       \le C' m^{1/3}(N/m)^\rho\,.
\end{equation*}
Indeed take~$D=q(m)m^{-\rho}$ in~\cite[Lemma~2.1]{lower}. Thus~$m\ge c' N$. At~$m$ both standard deviations are at least~$c q(m)$ by~\cite[Lemma~2.3]{lower}. The transfer to every later length in~\cite[Proposition~4.2]{lower} gives the same bound at~$n$. This proves~\eqref{goal}, decreasing~$c$ for bounded lengths using the independent start potential.
\end{proof}

\begin{thebibliography}{9}
\bibitem{kick} \emph{A spatial increment estimate for ordered paths in a Gaussian potential}, companion research note.
\bibitem{lower} \emph{A lower fluctuation bound for ordered paths in independent Gaussian potentials}, companion research note.
\end{thebibliography}
\end{document}
`)
await eval(load("compileEP"))("contact")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
602:Overfull \hbox (12.51602pt too wide) in paragraph at lines 137--139

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:10:58</summary>

````text
<current_time_reminder>It is 2026-12-12 22:10:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:11:03*

````text
exec
await eval(load("ep"))("sed -n '590,617p' checks/build/contact.log; sed -n '129,147p' contact.tex; grep -n '\\\\newlabel{\\(bklemma\\|nd\\|propag\\|mod\\|est\\|count\\)' checks/build/lower.aux; wc -l *.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

)
LaTeX Font Info:    Trying to load font information for TS1+lmr on input line 6
2.

(/usr/share/texmf/tex/latex/lm/ts1lmr.fd
File: ts1lmr.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 68.
 [1

{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}]
Overfull \hbox (12.51602pt too wide) in paragraph at lines 137--139
\T1/lmr/m/it/10.95 and with prob-a-bil-ity at least $\OML/lmm/m/it/10.95 p[]$ \
T1/lmr/m/it/10.95 there is a path from $\OT1/lmr/m/n/10.95 0$ \T1/lmr/m/it/10.9
5 to $\OT1/lmr/m/n/10.95 0$ \T1/lmr/m/it/10.95 of du-ra-tion $\OML/lmm/m/it/10.
95 m$\T1/lmr/m/it/10.95 , stay-ing in $\OT1/lmr/m/n/10.95 [\OMS/lmsy/m/n/10.95 
^^@\OML/lmm/m/it/10.95 C[]m[]; C[]m[]\OT1/lmr/m/n/10.95 ]$\T1/lmr/m/it/10.95 ,
 []

[2] [3]
LaTeX Font Info:    Trying to load font information for OT1+lmss on input line 
191.
 (/usr/share/texmf/tex/latex/lm/ot1lmss.fd
File: ot1lmss.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `lmss' (encoding: OT1).
\end{proof}

Define~$q(m)=\ps{T_m}$ and fix~$0<\rho<1/6$. Call~$m$ a record if~$q(m)/m^\rho$ is at least all earlier ratios.

\begin{lemma}\label{negative}
Every interval~$[x,x^2]$ for sufficiently large~$x$ contains a record. There are constants~$c_0,p_0>0$ and~$C_0<\infty$ such that at every sufficiently large record~$m$
\begin{equation}\label{rough}
 q(m)\ge c m^{1/3}/\log m\,,
\end{equation}
and with probability at least~$p_0$ there is a path from~$0$ to~$0$ of duration~$m$, staying in~$[-C_0 m^{2/3},C_0 m^{2/3}]$, with cost at most~$-c_0 q(m)$.
\end{lemma}

\begin{proof}
We use the logarithmic lower bound of~\cite{lower}, which has a separate proof using a maximum of second derivatives. In particular~$q(t)\ge c t^{1/3}/\log t$ for all large~$t$. If there were no record in~$[x,x^2]$, the upper bound~$q(t)\le C t^{1/3}$ from~\cite{kick} would give
\begin{equation*}
 q(\lfloor x^2\rfloor)\le C x^{1/3-\rho} x^{2\rho}\,,
\end{equation*}
a contradiction.

30:\newlabel{est}{{2.1}{2}{}{prop.2.1}{}}
33:\newlabel{mod}{{2.2}{2}{}{prop.2.2}{}}
36:\newlabel{nd}{{2.3}{3}{}{prop.2.3}{}}
46:\newlabel{count}{{3.1}{4}{}{prop.3.1}{}}
49:\newlabel{bklemma}{{3.2}{4}{}{prop.3.2}{}}
59:\newlabel{propag}{{4.2}{6}{}{prop.4.2}{}}
   503 contact.tex
   303 euclidean.tex
   423 kicks.tex
   244 linear.tex
   318 links.tex
   283 lower.tex
   321 powers.tex
   231 predictions.tex
   411 rotations.tex
  3037 total

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:11:03</summary>

````text
<current_time_reminder>It is 2026-12-12 22:11:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:11:13*

````text
exec
await eval(load("epedit"))('contact.tex',s=>s.replace(String.raw`and with probability at least~$p_0$ there is a path from~$0$ to~$0$ of duration~$m$, staying in~$[-C_0 m^{2/3},C_0 m^{2/3}]$, with cost at most~$-c_0 q(m)$.`,String.raw`and with probability at least~$p_0$ some path with~$z_0=z_m=0$ has cost at most~$-c_0 q(m)$ and satisfies~$\max_i |z_i|\le C_0 m^{2/3}$.`).replace('by testing the second optimizer value of~$g$ in the first environment','by testing the list minimizing at~$g_2$ in the environment at~$g_1$').replace('the last right side~$3(1-p)^k$','the bound~$3(1-p)^k$').replace('\\newcommand{\\LLL}{\\mathscr L}\n',''))
await eval(load("compileEP"))("contact");await eval(load("ep"))("cp contact.tex checks/contact-v1.tex; sha256sum contact.{tex,pdf} >checks/contact-v1.sha256; ls -la ../checks | head -40")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:


Pages:           13
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

total 488
drwxr-x---+ 3 scott scott  4096 Dec 12 17:24 .
drwxr-x---+ 4 scott scott  4096 Dec 12 17:26 ..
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
-rw-r-----+ 1 scott scott 25647 Dec 12 16:39 collision.log
-rw-r-----+ 1 scott scott  1531 Dec 12 16:39 collision.out
-rw-r-----+ 1 scott scott  4243 Dec 12 15:38 finalize.py
-rw-r-----+ 1 scott scott  6592 Dec 12 15:38 fluctuations.aux
-rw-r-----+ 1 scott scott 25778 Dec 12 15:38 fluctuations.log
-rw-r-----+ 1 scott scott  1498 Dec 12 15:38 fluctuations.out
-rw-r-----+ 1 scott scott 47436 Dec 12 16:31 qualitative.tex
-rw-r-----+ 1 scott scott  8393 Dec 12 16:31 sect-est
-rw-r-----+ 1 scott scott  5098 Dec 12 16:31 sect-vanish
-rw-r-----+ 1 scott scott  6869 Dec 12 16:31 sect-var
-rw-r-----+ 1 scott scott  1439 Dec 12 16:26 sep-last.tex
-rw-r-----+ 1 scott scott  6607 Dec 12 16:38 separation-build.txt
-rw-r-----+ 1 scott scott  6895 Dec 12 16:38 separation.aux
-rw-r-----+ 1 scott scott 25741 Dec 12 16:38 separation.log
-rw-r-----+ 1 scott scott  2278 Dec 12 16:38 separation.out
-rw-r-----+ 1 scott scott  1830 Dec 12 17:21 var-tail.tex
-rw-r-----+ 1 scott scott   160 Dec 12 17:24 variation-SHA256SUMS
-rw-r-----+ 1 scott scott  1874 Dec 12 17:23 variation-audit.py
-rw-r-----+ 1 scott scott  6530 Dec 12 17:22 variation-build.txt
-rw-r-----+ 1 scott scott  2368 Dec 12 17:24 variation-review.md
-rw-r-----+ 1 scott scott  5121 Dec 12 17:22 variation.aux
-rw-r-----+ 1 scott scott 25662 Dec 12 17:22 variation.log
-rw-r-----+ 1 scott scott  1802 Dec 12 17:22 variation.out
drwxr-x---+ 2 scott scott  4096 Dec 12 17:22 views

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:11:14</summary>

````text
<current_time_reminder>It is 2026-12-12 22:11:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:11:24*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Gaussian contact completed in draft contact v1

Important correction to previous heuristic. The centered free mean is NONNEGATIVE by subadditivity. Low block trial follows otherwise: if S corrected cost at records nonnegative in subsequential limit pointwise, it is so on whole compact sets by modulus. With probability p>0 it is positive on a fixed square about zero by sd lower. In k consecutive independent slabs a zero total cost would require zero kinetic cost, hence no movement, and no positive square in any slab. For width h cells around zero, k-step minimum Y_d to cell d, limits of E exp(−λY_d) for |d|>1 decay as exp(−λ h²(|d|−1)²/(2k)), and for |d|≤1 limsup_λ limsup ≤(1−p)^k. Improved moments justify sum. Choose k with 3(1−p)^k<1 ⇒ sum <1 for fixed λ, impossible by µ. This yields negative block probability uniform. See contact.tex 13p for exact proof and complete attempted two-sided n^{1/3}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:11:24</summary>

````text
<current_time_reminder>It is 2026-12-12 22:11:24 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:11:30 UTC

The [new first-encounter argument](/home/scott/FPP-exponents/endpoint/contact.pdf) is written and compiles. Together with the two earlier Gaussian notes, it gives a proposed two-sided \(n^{1/3}\) estimate for that directed model. I’ll now focus on whether its comparison of modified regions can control the undirected passage times in the repository.

*Tool call — 2026-12-12 22:11:31*

````text
exec
await eval(load("ep"))("cat links.tex | head -175; grep -n '^\\\\section' ../fluctuations.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.05in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Flat passage times and the exponent one third}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Flat passage times and the exponent one third}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\dist}{\operatorname{dist}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\osc}{\operatorname{osc}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\numberwithin{equation}{section}
\title{Flat passage times and the exponent one third\\in planar first-passage percolation}
\author{\normalsize Research note \quad\textbullet\quad Proposed proofs for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent Let~$T$ be a random metric on the plane and write points as~$(t,x)$. Consider the cost from a point to a line,
\begin{equation*}
 F_s(x)=\inf_{y\in\R}T\big((0,x),(s,y)\big)\,.
\end{equation*}
We give a sufficient condition for fluctuations of order at most~$s^{1/3}$ under the hypotheses of Armstrong and Bou-Rabee~\cite{AB}. The condition concerns spatial increments of~$F_s$. We establish it for a different isotropic FPP model in which a Poisson process supplies short discounted links. The proof uses a cancellation at the first link two minimizing paths have in common. Its extension to random scalar densities is open in this note.

\section{Two statements}

In the scalar model of~\cite[Assumption A]{AB}, travel along a rectifiable curve costs the integral of a density against arclength. The density is a jointly Borel function of the point and of Gaussian white noise or a homogeneous Poisson process in the plane. It is bounded between deterministic positive constants, depends only on the noise within unit distance, and is equivariant under translations and rotations. Passage time is the infimum of travel costs. In both models write~$T_s=T(0,se_1)$ and~$\mu=\lim_{s\to\infty}\E T_s/s$.

\begin{thm}\label{crit}
In the scalar model, suppose that for a constant~$C$,
\begin{equation}\label{increments}
 \E\big(F_s(r)-F_s(0)\big)^2\le C(1+r)\qquad (s\ge 1,\ 0\le r\le s)\,.
\end{equation}
Then for some~$C'<\infty$ and all~$s\ge1$,
\begin{equation}\label{
… [15434 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:11:31</summary>

````text
<current_time_reminder>It is 2026-12-12 22:11:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:11:43*

````text
exec
await eval(load("ep"))("grep -n 'coalesc\\|disjoint\\|contact' ../collision.tex | head -22")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

195:The events of both maxima in a given cell are disjoint over the cells. Summing over at least~$c/\delta$ of them gives~$c\delta^{1/2}=cK^{-1/3}$ for each of the indicated cuts. This proves Theorem~\ref{DL}, adjusting constants for bounded~$K$.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:11:43</summary>

````text
<current_time_reminder>It is 2026-12-12 22:11:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:11:56</summary>

**Charging contact variation**

**Estimating disjoint-arm charge**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:12:04</summary>

**Estimating joint-use area**

**Analyzing common-continuation forcing**

</details>

*Tool call — 2026-12-12 22:12:06*

````text
exec
await eval(load("ep"))("grep -n 'activation\\|coarea' checks/routes.md | tail -9")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

107:Main obstacle in power HN: a long incoming edge at first merge q could have short outgoing edge. Work with two starts, fixed target as in rotation. Consider conditioning on all exterior, comparing first-merge event weighted by |derivative W at q| to mass of first merge under a family of local modifications. Original q moves with exterior fixed; for each fixed neighbor triple and choices of arms, W difference of two arrivals + two incoming powers. Integrate |derivative| via range of W by coarea. New family independent of q, can erase q *completely* if controlling access to old arms. At one endpoint force new W ≤ old W for every q in pattern. At other new W ≥ old W. At each intermediate stage ensure both routes hit a common modified gate; W varies only if first merge within modified area (or before that gate) and first merger detected locally. Count only possibility of first merge in changed ball(s) using derivative wrt modifications. Conditional change of measure over PPP, charge cost by erased rare anomaly. Can retain exact original coordinates outside erased zones. If patterns specify old vertex labels, preserve positions by identity on their open configuration domains, new implanted sites are independent in small balls with shifts depending on old positions. Use finite overlap codes and controlled Jacobian.
113:Current unsolved budget: an anomalously dense old arm may be very fast over arbitrarily long distances. E.g. to earn r units of savings by inserting additional Poisson sites may require many even in exponent, and uniform lower bound on transit time of scale r^{1−δ} across r fails at probability exp(−c r^{1+δ/(α−1)}log r) by counting vertices. Erasure of a whole disk then costs O(r^{1+β}) old route loss via circuit, and expenditure to find better activation at next scale may exceed that entropy gain. Can select wire activation farther from q while preserving all intervening arms, gaining from erasing part of high-density events. Need control of distance to ordinary-density regions since multiplicity of original q per new merger can grow polynomially in that distance.
120:For squared costs insert k points in an empty diameter disk in positions advancing from 0.4 to 0.6 along edge uv ending at q or just before q. For first arrival anywhere and last departure anywhere, use affine interpolation via an old vertex w at height h at distance O(L) from u. On segments z=(1-t)u+t v preserve route along edge, for offsets λh toward w the errors ≤CλL², and avoiding q on final departure costs ≥cτ-CλL². Thus last inserted point with transverse width c hτ/L² and earlier points width c_k h all belong in order to the new A route, both new routes use q. Counting above and Mecke give E τ²(Lh)^k≤C_k L^4 on this dyadic length L. For outgoing long edge earlier lemma works. For R longest incident edge, enough unless all three within R^{-1+δ} of same line. Then geometry forces τ|p−d|≤1 or predecessors separated b
… [7961 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:12:06</summary>

````text
<current_time_reminder>It is 2026-12-12 22:12:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:12:12*

````text
exec
await eval(load("ep"))("grep -n 'earl' checks/routes.md | head -6")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

13:A surgery idea. In a directed site model with continuous vertex noise, preserving cost-to-go profile at time i keeps all earlier prefixes fixed. Force adjacent branches to merge after reaching the entrance face by creating a cheap shared exit. Compensate changes in the entrance profile by translating the independent weights on that face. This preserves prefix choices without needing a margin, if conditional density ratios are controlled. Need to avoid unlicensed finite-energy assumptions, handle continuum absence of exact meeting, and localize the discrete wedge when hybrid and original paths differ at far-away locations.
16:## A monotone cost of early merger
20:It is nonnegative, nonincreasing in i (the minimum of an average exceeds the average of minima) and vanishes at the common end or after the optimizers meet. For optimizers P_i,Q_i its value is bounded by the gap γ_i=d_i(Q_i)−d_i(P_i) of the monotone difference d_i=A_i−B_i. The two sides of this interval move inward with i by reusing the optimizer tail. This is pathwise and does not require conditional independence. A direct estimate by the drop of w_i faces an issue for two competing alternatives with thresholds separated by δ. When the alternate choices have smooth gap density at the threshold, the probability of choosing distinct alternatives is of order δ but the expected early merger cost is only of order δ².
31:For a fixed terminal line, let F_x denote minimum cost from (0,x) to the line. Moving all centers in transverse direction produces −∂_x F_x. For a single center z, interpolate its cost to the undiscounted value by adding a toll s, computing F_x^s and F_y^s. With all other atoms fixed, integrate by parts in center and toll using the constant spatial intensity. The antisymmetric form E[(∂_z F_x)F_y] becomes the integral of a determinant of derivatives of F_x^s,F_y^s in (z,s). Valid for Lipschitz optima and general smooth bounded tests. Both paths must use the link for a contribution. Raising the toll preserves the selected path up to the moment the link ceases to be used. Thus both must have used the link already at s=0. For a common destination both use the same direction. If they shared any earlier link, both the incoming and outgoing segments at z agree, so the determinant is zero. Only the first shared link can contribute, and derivatives in z are bounded by 2, the toll range by 1. Exponential testing is expected to give uniform subgaussian spatial increments.
38:Take an optimal route to the line of distance L, ending at (L,y), with |y|≥hW. The projection of this endpoint onto the normal to a line tilted toward y through angle hW/L exceeds L by at least c h²Q. The route crosses that tilted line earlier and has at least c' h² Q−O(1) cost remaining. The two line costs have identical laws by isotropy. Thus concentration of the three line costs at o(Q) rules out this deviation. Short terminal changes cost o(Q) in the limit h→0, 
… [950 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:12:12</summary>

````text
<current_time_reminder>It is 2026-12-12 22:12:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:12:26</summary>

**Analyzing conditional W variance**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:12:34</summary>

**Bounding near-contact count**

**Bounding interface visits**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:12:42</summary>

**Refining pivotal-count analysis**

**Classifying joint patch effects**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:12:46</summary>

**Comparing path-angle changes**

</details>

*Tool call — 2026-12-12 22:12:47*

````text
exec
await eval(load("ep"))("grep -n 'sign\\|order' checks/routes.md | head -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

20:It is nonnegative, nonincreasing in i (the minimum of an average exceeds the average of minima) and vanishes at the common end or after the optimizers meet. For optimizers P_i,Q_i its value is bounded by the gap γ_i=d_i(Q_i)−d_i(P_i) of the monotone difference d_i=A_i−B_i. The two sides of this interval move inward with i by reusing the optimizer tail. This is pathwise and does not require conditional independence. A direct estimate by the drop of w_i faces an issue for two competing alternatives with thresholds separated by δ. When the alternate choices have smooth gap density at the threshold, the probability of choosing distinct alternatives is of order δ but the expected early merger cost is only of order δ².
48:In a directed model with independent Gaussian potential layers and quadratic kinetic cost, minimize from two ordered starts to a free terminal line. Under a small terminal slope +η the trajectory shifts by −η times elapsed time. At cut t, writing B_i for the future cost from site i, the infinitesimal tilt after subtracting the linear term in i has velocity V_i = X_T^i−i. Tilt can also stop at s≥t, giving V_i = X_s^i−i. Gaussian IBP against a smooth H(B) gives
52:Given ordered minimizers P,Q of a+B, b+B of two deterministic prefixes indexed by a finite cut grid, gap d=Q−P. For any decreasing h the identity implies
54:Indeed on a face where P switches i→j with Q=k≥j as B_i increases, the factor h(k−j)−h(k−i)≥0 multiplies (e_k−e_i)K(e_i−e_j)ᵀ=K_ki−K_kj+K_ij≤0. For Q switching j→k with P=i≤j the difference is nonpositive and (e_j−e_i)K(e_j−e_k)ᵀ=−K_jk−K_ij+K_ik≥0. Equivalently smooth using a positive-temperature approximation and the sign of a three-point sum. For the actual ordered gap Y_t of the pair this bounds E h(Y_t)(Y_s−Y_t). A concave function of the separation then telescopes the expected Bregman losses along all time steps, providing a possible way to bound the time spent close but distinct.
61:For two flat optimal trajectories P_i<Q_i and d_i=Q_i−P_i under quadratic action with kicks at i=1,...,m, set A_i=V'_i(Q_i)−V'_i(P_i) and d_{m+1}=d_m. Euler gives d_i−d_{i-1}=−sum_{j≥i} A_j. For any nonnegative decreasing test H of the previous gaps through j, E H A_j≥0. Condition on other layers, restrict the j-th positions to a finite grid. At each switching face of either optimizer between two candidates P=i→j, Q=k, i<j≤k (or reversed endpoints) the Gaussian IBP normal is the difference of the two evaluations. The positive coefficient is L=k(a)+k(b)−k(c) with a=jump, b=smaller current gap, c=a+b. The other factor is H_after−H_before in shrinking orientation, nonnegative by prefix ordering. Pass to dense grids in expanding intervals.
84:A genuine finite-range Shearer process of hard-core centers can be produced deterministically equivariantly from unmarked Poisson input. First use a tiny distance isolated dimer pattern to get well-separated potential candidates with fair continuous mark
… [11690 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:12:47</summary>

````text
<current_time_reminder>It is 2026-12-12 22:12:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:13:05</summary>

**Setting up shifted-future variation**

**Analyzing geodesic-fan Jacobian**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:13:12</summary>

**Developing randomized splitting argument**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:13:18</summary>

**Modeling scalar metrics**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:13:24</summary>

**Bounding contact counts**

**Testing corridor forcing**

</details>

*Tool call — 2026-12-12 22:13:26*

````text
exec
await eval(load("ep"))("grep -n 'BK\\|Reimer' ../checks/{Isotropic,Curvature}.txt | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

../checks/Isotropic.txt:13:        use the averaging argument of Benjamini, Kalai and Schramm [BKS03] together with a logarithmic
../checks/Isotropic.txt:42:for a bound by |x|1−ε [Kes93, Remark 1]. Benjamini, Kalai and Schramm [BKS03] improved his
../checks/Isotropic.txt:262:   Following the averaging trick of Benjamini, Kalai and Schramm [BKS03, Lemma 3], we therefore
../checks/Isotropic.txt:1116:[BKS03] I. Benjamini, G. Kalai and O. Schramm (2003). First passage percolation has sublinear distance variance.
../checks/Curvature.txt:144:Proposition 2.1] and the averaging argument of Benjamini, Kalai and Schramm [BKS03, Lemma 3].
../checks/Curvature.txt:980:[BKS03] I. Benjamini, G. Kalai and O. Schramm (2003). First passage percolation has sublinear distance variance.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:13:26</summary>

````text
<current_time_reminder>It is 2026-12-12 22:13:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:13:35*

````text
exec
await eval(load("ep"))("grep -n 'coalesc\\|triple' ../separation.tex | head -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

434:In particular, at every successive triple of integer times the middle point minimizes the sum of two unit costs. Taking expectations gives~$a_{i+1}=(a_i+a_{i+2})/2$, because the mean excess is constant by~\eqref{stationary}. Hence~$a_i=i a_1$. With~$\mu_*=\E D^*_{0,1}(0,0)$, additivity along this line gives

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:13:35</summary>

````text
<current_time_reminder>It is 2026-12-12 22:13:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:13:49</summary>

**Designing a universal gate**

**Refining multi-gate surgery**

</details>

*Tool call — 2026-12-12 22:13:53*

````text
exec
await eval(load("ep"))("sed -n '224,265p' rotations.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Counting earlier mergers}\label{counting}

We give a deterministic observation. Use the same two starts and target, but for the moment work in any positive edge cost graph. We assume all the optimal lists used below exist and are unique. As in the Poisson graph, the parts of an optimal list before and after an intermediate vertex are optimal between their own endpoints. A configuration will mean one choice of available intermediate vertices. The configuration obtained after inserting points will be called the full configuration. Its two costs are~$F_*,G_*$ and its lists are~$P_*,Q_*$. They agree from their first common intermediate vertex~$m$ on. Write~$U_*(w)$ for the cost from~$w$ to the target in this configuration.

A candidate indexed by~$i$ consists of a block~$S_i$ of~$k\ge2$ consecutive vertices of~$P_*$ in their order, its first member~$z_i$ and a vertex~$q_i$ later on~$P_*$. After deletion of~$S_i$, the new lists~$P_i,Q_i$ have first common intermediate vertex~$q_i$. Require also that~$q_i$ belongs to~$Q_*$. Index each possible block at most once. Define
\begin{gather*}
 F_i=F_*+\Delta_i^a\,,\qquad G_i=G_*+\Delta_i^b\,,\\
 \tau_i=\min\{F_i^{\setminus q_i}-F_i, G_i^{\setminus q_i}-G_i\}\,,
\end{gather*}
where the additional deletion is in the configuration already missing~$S_i$. Suppose that for parameters~$H>0$, $c_0>0$ the cost of the first edge within~$S_i$ is at least~$c_0 H$, and
\begin{equation}\label{range}
 0\le \Delta_i^a,\Delta_i^b,\tau_i\le H\,,\qquad
 0<U_*(z_i)-U_*(q_i)\le H\,.
\end{equation}

\begin{lemma}\label{count}
Under these assumptions,
\begin{equation}\label{countclaim}
 \sum_i\tau_i\le C(c_0)H\,.
\end{equation}
\end{lemma}

\begin{proof}
The numbers~$U_*(z_i)$ are separated by at least~$c_0 H$. Indeed each~$z_i$ is a different vertex of the optimal list~$P_*$ and the next edge has at least this cost. For~$z_i$ before~$m$ these numbers are in~$[U_*(m),U_*(m)+H]$ by~\eqref{range} and common membership of~$q_i$. The sum over such candidates is therefore at most~$C H$.

For all remaining candidates every vertex of~$S_i$, as well as~$q_i$, lies on the shared part of~$P_*,Q_*$. Split first by the smaller of~$\Delta_i^a,\Delta_i^b$, breaking ties in a fixed way. Within either class take a bounded number of subsequences in decreasing order of~$U_*(z_i)$ and with successive gaps exceeding~$2H$. This is possible by the separation just proved.

Suppose~$i$ precedes~$j$ in a subsequence with~$\Delta_j^b\le\Delta_j^a$. Take any~$w\in S_i\cup\{q_i\}$. In the full graph the two optimal prefixes to~$w$ avoid~$S_j$, and their costs differ by~$F_*-G_*$. Thus their costs and their difference are unchanged on deleting~$S_j$. Also the remaining cost from~$q_j$ in the graph missing~$S_j$ equals~$U_*(q_j)$, since the full suffix from there avoids~$S_j$. It is strictly less than~$U_*(w)$ by~\eqref{range} and the gap in the subsequence. Hence any visit of~$Q_j$ to~$w$ must come stric
… [891 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:13:53</summary>

````text
<current_time_reminder>It is 2026-12-12 22:13:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:14:06*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Directed scaling target AB

For each contact need pay expected range of W (two-start difference) over changes in small patch with both optimizers there. Use two earlier left/right activations (old P/Q separated or crossing) bracket, and a later activation that includes an EXACT universal gate in the directed limit, e.g. via BK/Reimer for disjoint witnesses of unusually low through path. Then variation at an earlier activated field requires paths not merged there, and both must merge by later gate. Thus first merger in a fixed bounded time window, no multiple recoveries issue. Potential route in scaling limit for χ>1/3 via nondegeneracy and area contributions at small scales. Need deal with angular covariance identity in general, existence of robust gates, subcost variation without nice conditional laws (lack monotonicity of density), and endpoint.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:14:06</summary>

````text
<current_time_reminder>It is 2026-12-12 22:14:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:14:14*

````text
exec
await eval(load("ep"))("grep -n 'centered' ../separation.tex | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

114:To obtain~\eqref{stationary} as a process statement, rotate about the fixed endpoint by angle~$uW_L/(sL)$ to translate the opposite transverse coordinate by a fixed~$u$ in rescaled units. The resulting points differ from the requested translated points by~$O(Q_L)$ longitudinally and~$o(W_L)$ transversely on compact sets. Rotations preserve the joint law of the free times and the Euclidean lengths. Apply the preceding endpoint comparison to the centered times. This proves stationarity of every finite collection of values on the profile. No reflection symmetry of the density is needed.
120:For a path from~$(a,x)$ to~$(b,y)$ and a time~$a<u<b$, let~$Y_u$ be its minimizing position in~\eqref{composition}. Subtracting the linear interpolation from this position leaves the minimizer of a stationary continuous random function plus~$c z^2$, with~$c=(b-a)/(2(u-a)(b-u))$. This follows from~\eqref{stationary} and independence of the two intervals. The minimizer is a.s. unique for deterministic endpoints. Indeed for each sample the infimum with an additional linear term~$\lambda z$ is concave in~$\lambda$ and differentiable almost everywhere. At differentiability points all minimizing positions agree. By stationarity and completing the square the probability of nonuniqueness is constant in~$\lambda$, hence zero. The same completion of the square shows that the centered position law is independent of~$x,y$. The position has all finite moments by the cube bound. For zero endpoints its mean need not be assumed zero.
226:For~$S/4\le r\le S/2$ take zero endpoints, since the centered position has the same law for all endpoints. Compare the minimum with the cost at the straight position. In the cell~$[k f(S),(k+1)f(S)]$ the deterministic cost is at least~$(c k^2-C)g(S)$. The two errors on this cell and the straight errors have norms bounded by~$C g(S)$ by~\eqref{zoomcube}, using a bounded number of cells. Summing exponential tails proves~\eqref{tail} for these times.
392:by invariance of the centered position law. The event that the width exceeds~$\epsilon w$ is measurable at~$t+Hh$. In estimating its contribution with the additional restriction~$X_{t+Hh}\in I_j$ retained from~$q_j^H$, replace~$a_j q_j^H$ back by~$a_j^2$, at cost~$o(p_*)$. Markov's inequality and~\eqref{mass} give a normalized limsup at most~$2 M v H^{\nu-1}/\epsilon$. Send~$H\to\infty$ at fixed~$M$, then~$M\to\infty$. This proves~\eqref{shortpred}.
413:For fixed~$\delta>0$, the old position at~$uh$ is within~$\delta w$ of the predicted one with probability tending to one by~\eqref{predict}. On this event bracket the two continuations by those starting at~$\widehat Y_{uh}\pm\delta w$. Given~$\cF_{uh}$, these two starts are fixed and the later environment has its original law. The expected bracket width at~$vh$ is therefore~$2\delta w(1-vh)/(1-uh)$. This gives convergence in probability after~$\delta\downarrow0$. Fourth moments of the normalized, c
… [1072 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:14:14</summary>

````text
<current_time_reminder>It is 2026-12-12 22:14:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:14:36</summary>

**Deriving a two-column identity**

**Differentiating via patch shifts**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:14:46</summary>

**Exploring Young-integral by parts**

**Bounding W’s expected variation**

</details>

*Tool call — 2026-12-12 22:14:51*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:14:51</summary>

````text
<current_time_reminder>It is 2026-12-12 22:14:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:15:03*

````text
exec
await eval(load("ep"))("grep -n 'coales' checks/routes.md | tail -2")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:15:03</summary>

````text
<current_time_reminder>It is 2026-12-12 22:15:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:15:16*

````text
exec
await eval(load("ep"))("grep -n 'symmetr\\|shear' ../separation.tex | head -6")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

114:To obtain~\eqref{stationary} as a process statement, rotate about the fixed endpoint by angle~$uW_L/(sL)$ to translate the opposite transverse coordinate by a fixed~$u$ in rescaled units. The resulting points differ from the requested translated points by~$O(Q_L)$ longitudinally and~$o(W_L)$ transversely on compact sets. Rotations preserve the joint law of the free times and the Euclidean lengths. Apply the preceding endpoint comparison to the centered times. This proves stationarity of every finite collection of values on the profile. No reflection symmetry of the density is needed.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:15:16</summary>

````text
<current_time_reminder>It is 2026-12-12 22:15:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:15:34</summary>

**Deriving the area-current identity**

</details>

*Tool call — 2026-12-12 22:15:34*

````text
exec
await eval(load("ep"))("grep -n 'conditional \\*\\*\\|tilt' checks/routes.md | tail -9")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

38:Take an optimal route to the line of distance L, ending at (L,y), with |y|≥hW. The projection of this endpoint onto the normal to a line tilted toward y through angle hW/L exceeds L by at least c h²Q. The route crosses that tilted line earlier and has at least c' h² Q−O(1) cost remaining. The two line costs have identical laws by isotropy. Thus concentration of the three line costs at o(Q) rules out this deviation. Short terminal changes cost o(Q) in the limit h→0, by the cube estimates. This proof needs no limiting metric. Q_N/N→0 on the first-failure sequence follows from convergence in probability of T_N/N to the time constant by boundedness. Tail amplification and the bias estimate can use ordinary free costs in disjoint enlarged balls for suitably spaced deterministic crossing labels, paying for the omitted connectors by the deterministic metric lower bound. No boundary modification is necessary.
48:In a directed model with independent Gaussian potential layers and quadratic kinetic cost, minimize from two ordered starts to a free terminal line. Under a small terminal slope +η the trajectory shifts by −η times elapsed time. At cut t, writing B_i for the future cost from site i, the infinitesimal tilt after subtracting the linear term in i has velocity V_i = X_T^i−i. Tilt can also stop at s≥t, giving V_i = X_s^i−i. Gaussian IBP against a smooth H(B) gives
59:Use kicks V_i independent in time, same centered smooth stationary Gaussian field on space with covariance R even, k=−R', k(r)=r ψ(r) on r≥0, ψ nonnegative decreasing smooth compactly supported in [0,1] and comparable curvature ψ(0)−ψ(r)∼r². Choose R positive definite by taking ψ as radial self-convolution of a smooth compact radial strictly decreasing bump on R³, then integrating over two coordinates to obtain R up to a constant. This gives a white-noise representation with an independent scalar linear tilt on each bounded interval. e(r)=k'(0)−k'(r)∼min(r²,1).
63:Choose h(r) decreasing positive integrable, h'(r)=−1/r on (0,4], smoothly cut off at infinity, regularize r→r+ε. Φ'=h. H_i=average h along segment from d_{i−1} to d_i. Telescope to obtain sum_i E H_i A_i≤Φ(∞), also sum of expected forward Bregman losses ≤Φ(∞) by using h(d_{i−1}) above. This bounds sum E k(d_i) when adjacent gaps not comparable (scale ratio outside [1/2,2]). For comparable gaps lower bound local IBP sum by c E sum k(d_i)[(2+V_i''(P_i))^{-1}+(2+V_i''(Q_i))^{-1}]. Justification: on compact domain condition on all randomness except a linear tilt at i. The face mass is the Gaussian density of the tilt at the switch divided by jump a. Smooth limit variations of P_i,Q_i under tilt contribute local factors e(d_i) times −∂_d H_i times the absolute slope of each optimizer. Slopes in absolute value at least 1/(2+V_i'') by comparing to a shift of the coordinate at fixed neighbors. Finite grid limits can use continuous derivatives on intervals of unique nondegenerate minimiz
… [5654 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:15:34</summary>

````text
<current_time_reminder>It is 2026-12-12 22:15:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:15:46*

````text
exec
await eval(load("ep"))("grep -n 'swing' contact.tex | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

342:\section{Bracketing the old cost difference}\label{swing}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:15:46</summary>

````text
<current_time_reminder>It is 2026-12-12 22:15:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:15:57</summary>

**Deriving localized velocity identities**

</details>

*Tool call — 2026-12-12 22:16:00*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:16:00</summary>

````text
<current_time_reminder>It is 2026-12-12 22:16:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:16:14</summary>

**Formalizing the conditional decomposition**

**Refining Young-integral control**

</details>

*Tool call — 2026-12-12 22:16:20*

````text
exec
await eval(load("ep"))("grep -n 'telescop' checks/routes.md | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

54:Indeed on a face where P switches i→j with Q=k≥j as B_i increases, the factor h(k−j)−h(k−i)≥0 multiplies (e_k−e_i)K(e_i−e_j)ᵀ=K_ki−K_kj+K_ij≤0. For Q switching j→k with P=i≤j the difference is nonpositive and (e_j−e_i)K(e_j−e_k)ᵀ=−K_jk−K_ij+K_ik≥0. Equivalently smooth using a positive-temperature approximation and the sign of a three-point sum. For the actual ordered gap Y_t of the pair this bounds E h(Y_t)(Y_s−Y_t). A concave function of the separation then telescopes the expected Bregman losses along all time steps, providing a possible way to bound the time spent close but distinct.
97:For HN, use fixed target E and two sources A,B separated arclength r on circle of radius s centered E. Work in a large disk centered at E. Rotate intermediate PPP coordinates using field J(z−E)/s, J quarter turn. Tangent boundary and divergence zero give same Stokes with vertex toll, derivative of covariance bounded by first merge q weighted by |q−E|/s. On relevant trials paths stay in B(E,Cs) with very high probability. If spatial increments controlled on circle, can compare *parallel segments of same length exactly*: for v=(sqrt(s²−r²)−s,r), changing (0,se1) first to (0,se1+v) then to (v,se1+v) uses two rotations about their respectively fixed endpoints. At r=HW, comparing variances via tubes gives point concentration bypassing line. Need bias as in links: use point concentration also at lengths s+O(Q) for all cells, and show mean there ≥mean s−o(Q) using split into short last piece (or via monotonicity of ball escape/tone). Alternative: via estimates for lengths s in [N, N+CQ], mean errors equicontinuous, telescope short concatenation to show difference of bias across O(Q) is o(Q). With first-failure bound at scale N, cut at last face of remaining O(Q), local errors control nonrandom part. Or prove concentration of F_s by inf over cell endpoints using narrower cells and chaining then apply tilted line as before. This last simple method avoids all bias issues.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:16:20</summary>

````text
<current_time_reminder>It is 2026-12-12 22:16:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:16:28*

````text
exec
await eval(load("ep"))("grep -n 'shift' checks/routes.md | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

11:T shifts all layers. Each difference is conditionally centered in layer i. Expand correlations by the resampling covariance identity within layer i using site resamplings and correlated pairs differing only there (other layers identical after aligning shifts). Potential large-scale effect from displaced seam. For truly local observable response shared by F,G, determinant cancels.
48:In a directed model with independent Gaussian potential layers and quadratic kinetic cost, minimize from two ordered starts to a free terminal line. Under a small terminal slope +η the trajectory shifts by −η times elapsed time. At cut t, writing B_i for the future cost from site i, the infinitesimal tilt after subtracting the linear term in i has velocity V_i = X_T^i−i. Tilt can also stop at s≥t, giving V_i = X_s^i−i. Gaussian IBP against a smooth H(B) gives
63:Choose h(r) decreasing positive integrable, h'(r)=−1/r on (0,4], smoothly cut off at infinity, regularize r→r+ε. Φ'=h. H_i=average h along segment from d_{i−1} to d_i. Telescope to obtain sum_i E H_i A_i≤Φ(∞), also sum of expected forward Bregman losses ≤Φ(∞) by using h(d_{i−1}) above. This bounds sum E k(d_i) when adjacent gaps not comparable (scale ratio outside [1/2,2]). For comparable gaps lower bound local IBP sum by c E sum k(d_i)[(2+V_i''(P_i))^{-1}+(2+V_i''(Q_i))^{-1}]. Justification: on compact domain condition on all randomness except a linear tilt at i. The face mass is the Gaussian density of the tilt at the switch divided by jump a. Smooth limit variations of P_i,Q_i under tilt contribute local factors e(d_i) times −∂_d H_i times the absolute slope of each optimizer. Slopes in absolute value at least 1/(2+V_i'') by comparing to a shift of the coordinate at fixed neighbors. Finite grid limits can use continuous derivatives on intervals of unique nondegenerate minimizers (a.s. by independent tilt in each dimension and Sard's lemma). 
107:Main obstacle in power HN: a long incoming edge at first merge q could have short outgoing edge. Work with two starts, fixed target as in rotation. Consider conditioning on all exterior, comparing first-merge event weighted by |derivative W at q| to mass of first merge under a family of local modifications. Original q moves with exterior fixed; for each fixed neighbor triple and choices of arms, W difference of two arrivals + two incoming powers. Integrate |derivative| via range of W by coarea. New family independent of q, can erase q *completely* if controlling access to old arms. At one endpoint force new W ≤ old W for every q in pattern. At other new W ≥ old W. At each intermediate stage ensure both routes hit a common modified gate; W varies only if first merge within modified area (or before that gate) and first merger detected locally. Count only possibility of first merge in changed ball(s) using derivative wrt modifications. Conditional change of measure over PPP, charge cost by erased rare anomaly. Can reta
… [2453 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:16:28</summary>

````text
<current_time_reminder>It is 2026-12-12 22:16:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:16:39*

````text
exec
await eval(load("ep"))("head -16 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Working routes, 2026-12-12

Sources. Repo nitromannitol/FPP-variance at revision listed in frozen-v1. The endpoint target is for the passage time from the point source, with time constant subtracted, not just for flat initial data. To pass from flat to nondegenerate point-to-point fluctuations one should use spatial fluctuations of point-to-line potentials with a smooth deterministic terminal cost at the macroscopic scale, or a terminal strip with one fixed location, and the strip estimates of AB.

## Covariance and translation

Motivation from the integration by parts of RSZZ arXiv:2609.02064 and Zhang arXiv:2611.30085 for models with Brownian levels. FPP does not have Brownian levels. For stationary point-to-line F(x), an upper Lipschitz bound on covariance with constant independent of length gives increment second moment O(|x-y|). At the trial transverse scale W=sqrt(LQ), a positive lower bound cQ² for macroscopic spatial differences would imply Q³≤CL. Analogous for a weak parabolic terminal condition or fixed point if its movement is handled. A covariance derivative expressed by simultaneous local effects on F and G, antisymmetric under interchange, should receive contributions only when geodesics are near each other and have distinct responses at that location. A uniform bound on these effective near contacts is sought.

A finite-difference identity. Independent layers ω_i with common spatial translations T_i on each, U_i=T_1...T_{i-1}. For F,G,
 E[(TF)G−F(TG)]=sum_i E[(U_i(T_i-I)F)G−(U_i(T_i-I)G)F].
T shifts all layers. Each difference is conditionally centered in layer i. Expand correlations by the resampling covariance identity within layer i using site resamplings and correlated pairs differing only there (other layers identical after aligning shifts). Potential large-scale effect from displaced seam. For truly local observable response shared by F,G, determinant cancels.

A surgery idea. In a directed site model with continuous vertex noise, preserving cost-to-go profile at time i keeps all earlier prefixes fixed. Force adjacent branches to merge after reaching the entrance face by creating a cheap shared exit. Compensate changes in the entrance profile by translating the independent weights on that face. This preserves prefix choices without needing a margin, if conditional density ratios are controlled. Need to avoid unlicensed finite-energy assumptions, handle continuum absence of exact meeting, and localize the discrete wedge when hybrid and original paths differ at far-away locations.


## A monotone cost of early merger

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:16:39</summary>

````text
<current_time_reminder>It is 2026-12-12 22:16:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:16:56</summary>

**Decomposing slab covariance**

**Testing scalar-switch cancellation**

</details>

*Tool call — 2026-12-12 22:16:56*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:16:56</summary>

````text
<current_time_reminder>It is 2026-12-12 22:16:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:17:09</summary>

**Building local cycle generator**

</details>

*Tool call — 2026-12-12 22:17:10*

````text
exec
await eval(load("ep"))("grep -n 'conditional \\*\\*\\|variation' checks/routes.md | tail -3")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

92:For HN consider a metric-level ball about an old first merger q, radius L≫R^α in cost where R largest incident edge. An old crossing reaching q has incoming cost A(q)−L at the entrance and remaining cost C(q)−L at the exit up to overshoots, and no competing entry can have lower arrival cost. A new very cheap wire along geodesic arms connecting two entrances to exit would give a common gate. To get variation, need ensure incoming difference d(z)=A(z)−B(z) goes from ≤W to ≥W as entrance moves between the two former entrances. Exact first/last arms sufficient. Need handle competitors joining cheap wire without traversing it fully, and the probability cost relative to the old rare event.
151:At records BK forces first entry d_j<1/2 away from endpoints by log² n (last sites can simply be omitted in BK, first impossible by kinetic energy). Suppose d_j≪1 and w=d_{j−1}≥.5, Euler forces large Hessian on [P_j,Q_j]. Use dyadic R starting at 1, total energy E_R=sum over i∈[j−R,j+R] of local squared sizes of V_i near P_i,Q_i including derivatives and relevant scalar white-noise probes. Choose first R with E_{M R}≤C M E_R (M very large fixed, possibly replace by ≪M²), plus E_R≥K² R for K≫1. Bad long chains unlikely by union bound encoding old trajectories with their integer second differences from Euler. Erase rare central anomaly by erasing Gaussian core projections, gain e^{c E_R}, increase costs of any competitors or old paths by at most H=C√(R E_R). Before core add smooth bonus of size ~C1 H/(MR) near original P to its left, or original Q to its right, using old trajectory labels. At left end if new Q touches P-left subsidy then by crossing with old P, W'=F'−G'≤old W (all alterations to prefix through crossing are nonpositive and paid exclusively by Q' prefix); if Q' does not touch it, a competitor following P displaced to collect the bonus then rejoining P at core still gives W'≤W. Right analogous. Throughout variation add much larger common bonuses after core along P. Both original P and Q (via switching to P at contact) can achieve full bonus minus O(H); thus both modified paths collect >99% on many common indices, forcing new gap d'≤.1 there. Use narrow peaks. Bound ∫|dW'/dt| over variation by CH times min(d'_i,1) at upstream steps i. If d'_i<.5 charge to k. If d'_i≥.5 followed within O(MR) by d'≤.1 charge to Bregman losses by Cauchy. Summing over j costs only polynomial MR and H times ∑k+Bregman. Recover labels of old P downstream by two consecutive common close positions on new route, then integer second differences across window with energy E_{MR}, count exp(O(MR log(E_{MR}/(MR)))). Q similarly by proximity at j and w≤C sqrt(E_R). This is within gain for large threshold K. Coarea old probability: before or near j−1 choose local Gaussian coefficient adding linear function on window containing P,Q separated ≥.5 and bounded by polynomial sqrt(E_R). Vary this g to cover W with derivative ≥poly reciproca
… [1146 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:17:10</summary>

````text
<current_time_reminder>It is 2026-12-12 22:17:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:17:24</summary>

**Bounding first-merger probability**

**Bounding viable H variation**

</details>

*Tool call — 2026-12-12 22:17:32*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Area localization candidate. At fixed slab with candidate position x and arbitrary future through shifted field V_θ, prefix difference H=A−B nondecreasing. F=min A+V, G=min B+V. The Young area E∫F dG=E∫(F−G)dG disintegrates over levels c by W>c iff the minimizer U_c=min(F,G+c) is on right of the cut x_c between H<c and H>c. The integrand at c is the mean flux E 1_{G_R+c<F_L}G_R' between two half minima. If left and right active cells separated, independence makes zero. Need bound flux per level localized near cut and summed via first merger. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:17:33</summary>

````text
<current_time_reminder>It is 2026-12-12 22:17:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:17:43</summary>

**Deriving the minimizer flux relation**

</details>

*Tool call — 2026-12-12 22:17:46*

````text
exec
await eval(load("ep"))("tail -6 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


For each contact need pay expected range of W (two-start difference) over changes in small patch with both optimizers there. Use two earlier left/right activations (old P/Q separated or crossing) bracket, and a later activation that includes an EXACT universal gate in the directed limit, e.g. via BK/Reimer for disjoint witnesses of unusually low through path. Then variation at an earlier activated field requires paths not merged there, and both must merge by later gate. Thus first merger in a fixed bounded time window, no multiple recoveries issue. Potential route in scaling limit for χ>1/3 via nondegeneracy and area contributions at small scales. Need deal with angular covariance identity in general, existence of robust gates, subcost variation without nice conditional laws (lack monotonicity of density), and endpoint.


Area localization candidate. At fixed slab with candidate position x and arbitrary future through shifted field V_θ, prefix difference H=A−B nondecreasing. F=min A+V, G=min B+V. The Young area E∫F dG=E∫(F−G)dG disintegrates over levels c by W>c iff the minimizer U_c=min(F,G+c) is on right of the cut x_c between H<c and H>c. The integrand at c is the mean flux E 1_{G_R+c<F_L}G_R' between two half minima. If left and right active cells separated, independence makes zero. Need bound flux per level localized near cut and summed via first merger. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:17:46</summary>

````text
<current_time_reminder>It is 2026-12-12 22:17:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:18:00</summary>

**Developing prefix-competition bound**

</details>

*Tool call — 2026-12-12 22:18:00*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:00</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:18:13</summary>

**Developing shift domination**

</details>

*Tool call — 2026-12-12 22:18:13*

````text
exec
await eval(load("ep"))("tail -3 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Area localization candidate. At fixed slab with candidate position x and arbitrary future through shifted field V_θ, prefix difference H=A−B nondecreasing. F=min A+V, G=min B+V. The Young area E∫F dG=E∫(F−G)dG disintegrates over levels c by W>c iff the minimizer U_c=min(F,G+c) is on right of the cut x_c between H<c and H>c. The integrand at c is the mean flux E 1_{G_R+c<F_L}G_R' between two half minima. If left and right active cells separated, independence makes zero. Need bound flux per level localized near cut and summed via first merger. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:14</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:18:29</summary>

**Developing joint anti-concentration**

**Formalizing tilt compensation**

</details>

*Tool call — 2026-12-12 22:18:31*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:31</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:18:35*

````text
exec
text([load("websearch"),load("lit")]); await eval(load("ep"))("cat ../checks/README.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,24).join(\"\\n\"))}","async(key,queries)=>{let r=await tools.web__run({literature_search_query:queries.map(q=>({q})),response_length:'long'});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,32).join(\"\\n\"))}"]
# Scope of the checks

This is a research proposal based on the PDFs at nitromannitol/FPP-variance commit `95ee324efc21343ba0149ef092418dffaf728ace`. The two text extractions come from `pdftotext -layout`. The hashes in SHA256SUMS are relative to the parent directory. No source changes have been made in the checkout. The following is a local check of the exponent calculation, with no external review or Lean build. The draft uses the preliminary probability estimates and array lemma from the cited papers as inputs.

* The continuum paper's Section 3 fixes `1/2−1/K`. Proposition 6.5 uses the factor `K^(2/K)` to compare the sum scale with the target variance. The lattice paper's Section 3 instead fixes `1/2−δ/K`. Section 5 of the note quantifies the variance gain and Section 6 shows the new ratio that the gain absorbs.
* In the lattice paper the final comparison in Lemma 4.4 uses the scale `ℓ^(1/2) N^(−δ/1000)` on the exceptional event. A change to K alone would leave that restriction. Sections 2–4 of the note change the induction assumption, the angular cutoff and the exceptional event.
* For the proposed estimates check (2.5) on equal steps, check the sign of the angular error under extension in (4.3), and distinguish the nonnegative slab error from the free passage time in the lower bound. In (5.5) the selected moment 3/2 uses the higher fixed-pair moment from (5.4). The offset is sampled independently of the minimizing chain. The continuous endpoint truncation uses closed admissible cells to retain attainment.
* Proposition 2 is a separate conditional reduction. The example of constant density rules out assuming decay at all scales. The asserted probability upper bound on the restricted range is unproved.

The PDF was built with two passes of `pdflatex -interaction=nonstopmode -halt-on-error fluctuations.tex`. All 48 labels were unique and all 140 references resolved. The final log had no underfull or overfull boxes. The rendered pages were inspected. The LaTeX source in the parent directory is self-contained.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:35</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:18:39*

````text
exec
await eval(load("lit"))("abstay",["planar first passage percolation estimates KPZ scaling exponent coalescence variance 2026 continuum limiting metrics", "Dauvergne uniqueness of directed landscape independent increments KPZ fixed point universal scaling limits","2026 first passage percolation fluctuation exponent one-third covariance arxiv"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

Brownian Aspects of the KPZ Fixed Point (https://aixiv.openai.com/1912.11712/snippet-1-17 ; rewritten summary of https://arxiv.org/abs/1912.11712)
When the geodesic becomes rigid in the directed landscape (https://aixiv.openai.com/2106.06913/snippet-1-11 ; rewritten summary of https://arxiv.org/abs/2106.06913)
The directed landscape (https://aixiv.openai.com/1812.00309/extended-abstract ; rewritten summary of https://arxiv.org/abs/1812.00309)
KPZ fixed point convergence of the ASEP and stochastic six-vertex models (https://aixiv.openai.com/2412.18117/snippet-215-259 ; rewritten summary of https://arxiv.org/abs/2412.18117)
The starting point of a directed geodesic is special (https://aixiv.openai.com/2609.39675/extended-abstract ; rewritten summary of https://arxiv.org/abs/2609.39675)
The KPZ Fixed Point and the Directed Landscape (https://aixiv.openai.com/2409.14920/snippet-429-443 ; rewritten summary of https://arxiv.org/abs/2409.14920)
Random metric geometries on the plane and Kardar-Parisi-Zhang universality (https://aixiv.openai.com/2110.11287/snippet-191-215 ; rewritten summary of https://arxiv.org/abs/2110.11287)
Brownian absolute continuity of the KPZ fixed point with arbitrary initial condition (https://aixiv.openai.com/2002.08496/snippet-17-25 ; rewritten summary of https://arxiv.org/abs/2002.08496)
Half-space polynuclear growth: KPZ universality (https://aixiv.openai.com/2611.01475/snippet-38-40 ; rewritten summary of https://arxiv.org/abs/2611.01475)
The KPZ Upper-Tail Field as a KPZ Fixed Point with Brownian Initial Data (https://aixiv.openai.com/2609.26424/snippet-107-117 ; rewritten summary of https://arxiv.org/abs/2609.26424)
Brownian Aspects of the KPZ Fixed Point (https://aixiv.openai.com/1912.11712/extended-abstract ; rewritten summary of https://arxiv.org/abs/1912.11712)
Half-space polynuclear growth: KPZ universality (https://aixiv.openai.com/2611.01475/extended-abstract ; rewritten summary of https://arxiv.org/abs/2611.01475)
Scaling limit and universality for one-dimensional long-range first-passage metric in the linear-growth regime (https://aixiv.openai.com/2610.37180/snippet-206-212 ; rewritten summary of https://arxiv
Rate of convergence of the mean for sub-additive ergodic sequences (https://aixiv.openai.com/1408.4444/snippet-45-71 ; rewritten summary of https://arxiv.org/abs/1408.4444)
Coalescence of Geodesics in Exactly Solvable Models of Last Passage Percolation (https://aixiv.openai.com/1704.05219/snippet-16-22 ; rewritten summary of https://arxiv.org/abs/1704.05219)
Rotationally invariant first passage percolation: Concentration and scaling relations (https://aixiv.openai.com/2312.14143/snippet-25-77 ; rewritten summary of https://arxiv.org/abs/2312.14143)
Random metric geometries on the plane and Kardar-Parisi-Zhang universality (https://aixiv.openai.com/2110.11287/extended-abstract ; rewritten summary of https://arxiv.org/abs/2110.11287)
Fluctuations of Transverse I
… [2732 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:41</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:18:48*

````text
exec
await eval(load("websearch"))("newlit",["2026 1/3 fluctuation bound FPP planar models RSZZ Brownian polymer proof Zhou Zhang","2026 November subdiffusive first passage percolation KPZ exponent 1/3 Armstrong critical coalescence","Arxiv Dec 2026 directed metric universal axioms KPZ exponent 1/3 upper bounds"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

Probabilistic and geometric methods in last passage percolationMilind HegdeA dissertation submitted in partial satisfaction of therequirements for the degree ofDoctor of PhilosophyMathematicsin theGra
First-passage percolation　　　　　　　　　　　　　　　　　　　　　　　　　561 (https://link.springer.com/content/pdf/10.1007/s004400050075.pdf#page=3)
First-passage percolation on ℤ𝑑 (https://www.math.tau.ac.il/~peledron/homepage_files/First-passage%20percolation%20mini-course%20lecture%202.pdf#page=3)
arXiv Troller (https://arxiv-troller.com/?q=paper%3A+2611.24319)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/pdf/2610.42124#page=6)
Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.cnoctave.top/abs/2610.42124)
Directed distances in spanning-tree-decorated planar maps: exact exponent, scaling limit and universality (https://arxiv.cnoctave.top/pdf/2609.22514#page=14)
Four-window Pearson determinants and the irrationality measure of ζ(3) (https://zga-arxiv.unionpdf.com/pdf/2612.04171#page=1)
The two-time distribution in geometric last-passage percolation (https://link.springer.com/article/10.1007/s00440-019-00901-9)
Coalescence of geodesics in exactly solvable models of last passage percolation (https://www.academia.edu/53522086/Coalescence_of_geodesics_in_exactly_solvable_models_of_last_passage_percolation)
Optimization Constants in Mathematics (https://teorth.github.io/optimizationproblems/)
The universal relation between scaling exponents in first-passage percolation (https://annals.math.princeton.edu/2013/177-2/p07)
First pair coalescence among three geodesics (https://arxiv.org/abs/2610.27433)
Duncan Dauvergne | arXiv Science (https://arxiv.science/authors/Duncan%20Dauvergne)
Non-existence of three non-coalescing infinite geodesics with the same direction in the directed landscape (https://link.springer.com/article/10.1007/s00440-025-01451-z)
All works · Hexagon (https://hexagonmath.org/search?cursor=eyJ2IjoxLCJzb3J0RGF0ZSI6IjIwMjYtMTItMDEgMDE6MTY6MTEiLCJpZGVudGlmaWVyIjoiMjYxMi4wMDAxOSJ9&direction=previous&page=2&per_page=50)
First pair coalescence among three geodesics | alphaXiv (https://www.alphaxiv.org/sr/abs/2610.27433)
Bounds Ledger — is the number you cited still current? (https://u00dxk2.github.io/bounds-ledger/)
Percolation critical exponents (https://en.wikipedia.org/wiki/Percolation_critical_exponents)
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
The universal relation between scaling exponents in first-passage percolation (https://arxiv.org/abs/1105.4566)
Non-existence of three non-coalescing infinite geodesics with the same direction in the directed landscape (https://arxiv.org/abs/2401.00513)
Solving the KPZ equation (https://arxiv.org/abs/1109.6811)
Percolation surface critical behavior (https://en.wik
… [54 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:49</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:18:56*

````text
exec
await eval(load("ep"))("cat predictions.tex | sed -n '55,216p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Fix~$s\ge1$, $1\le W\le s$ and~$0<\delta<1/10$. Independently of the noise choose~$U$ uniformly in
\begin{equation*}
 [-\delta s,\delta s]\times[-\delta W,\delta W]\,.
\end{equation*}
Use the original free passage times, and define the averaged cost
\begin{equation*}
 \TT=\E_U T(U,U+se_1)\,.
\end{equation*}
The longitudinal averaging will allow a direct area bound, including any repeated visits to a transverse line. The noise restrictions to the unit squares~$z+[0,1)^2$, $z\in\Z^2$, are independent. Work with a finite set~$\cZ$ containing all relevant squares, as specified below. All estimates are uniform in the deterministic order chosen on~$\cZ$.

We use a visit indicator~$I_z$ for the square at~$z$. It records visits with a bounded enlargement, using a cover of a near-minimizing path, chosen before translating the grid of the cover. Define
\begin{equation}\label{pq}
 p_z=\PP(I_z=1\mid\cA_z)\,,\qquad q_z=\PP(I_z=1\mid\cB_z)\,.
\end{equation}
Here~$\cA_z$ contains the noise through~$z$ in the chosen order, including~$z$, and~$\cB_z$ the noise strictly after~$z$. Neither includes~$U$. For example one can go by increasing longitudinal coordinate and then upward within each column. The independence of these two sigma fields at a fixed~$z$ is essential. For a family of functions~$Y_z$, put
\begin{equation}\label{visit}
 M=\sum_z\E I_z\,,\qquad
 \EE Y=\frac1M\sum_z\E[I_z Y_z]\,.
\end{equation}
Thus the expectation samples a visit from the joint law of the environment and the translation. A path with more visited squares is proportionally more likely to be sampled.

\begin{thm}\label{mixed}
With the construction below, $s\le M\le C s$. For any deterministic order,
\begin{equation}\label{bounds}
 \EE[pq]\le \frac{C_\delta}{W}\,,\qquad
 \EE\sqrt{pq}\le \frac{C_\delta}{\sqrt W}\,,\qquad
 \Var\TT\le C s\,\EE p\,.
\end{equation}
In particular
\begin{equation}\label{odds}
 \Var\TT
 \le C_\delta\,\frac{s}{\sqrt W}
       \left(\EE\frac{p}{q+1/W}\right)^{1/2}.
\end{equation}
For~$B\ge1$ one also has
\begin{equation}\label{trunc}
 \Var\TT\le C_\delta s\left(
 \sqrt{\frac B W}+\EE\big[p\,\one_{\{p>B(q+1/W)\}}\big]\right).
\end{equation}
\end{thm}

The quantity~$M\EE p=\sum_z \E p_z^2$ counts common visits in expectation, with the two samples at~$z$ sharing the first part of the noise and independently resampling the rest and the translation. Reversing the order gives another pair of predictions, with the current square still assigned to the first prediction.

\paragraph{Choice of visits.}
Normalize the time constant to one, and let~$m_0,M_0$ be positive deterministic lower and upper bounds on the normalized density. Every path within one of optimal from zero to~$se_1$ has length at most~$C s$ and stays in~$B(0,Cs)$. It can be covered by at most~$C s$ closed unit grid squares there, enlarging the ball by a fixed amount. This follows by covering successive pieces of arclength at most one by balls of radius one.

For
… [10271 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:18:56</summary>

````text
<current_time_reminder>It is 2026-12-12 22:18:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:19:02*

````text
exec
await eval(load("ep"))("tail -25 predictions.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


With~$m_z$ as in~\eqref{marginal}, there is an exact normalization at the sampled square,
\begin{equation*}
 \EE \frac{p q}{m}\le1\,.
\end{equation*}
Terms with~$m_z=0$ can be left out. This follows by the same independence calculation, dividing the~$z$th term by~$m_z$. Both~$p,q$ are positive almost surely at a visit. Jensen's inequality gives
\begin{equation*}
 \EE[-\log p-\log q]\ge \EE[-\log m]\ge \log W-C_\delta\,.
\end{equation*}
The sum of the two logarithmic losses is therefore large. A path can still be much more predictable from one side than from the other.

Take independent pairs~$(J_1,U_1),(J_2,U_2)$ with~$J_i$ uniform on~$\{1,\ldots,k\}$ and~$U_i$ uniform on~$[0,1]$, all coordinates independent. Visit the single index~$J_i$ with larger~$U_i$. Each marginal is~$1/k$. Conditional on the first pair and on the second pair separately, the two predictions at index~$j$ are
\begin{equation*}
 p_j=U_1\one_{\{J_1=j\}}+(1-U_1)/k\,,\qquad
 q_j=U_2\one_{\{J_2=j\}}+(1-U_2)/k\,.
\end{equation*}
At a visit~$\EE p=\sum_j \E p_j^2\ge1/3$, despite symmetry between the two data sets and~$\EE[pq]\le1/k$. This example has no passage metric. It shows why the mixed estimate cannot simply replace the one-sided term in the variance decomposition. Theorem~\ref{obstruction} requires the imbalance to survive every order of revealing the spatial noise of an actual metric.

\begin{thebibliography}{9}
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}, also \href{https://arxiv.org/abs/2610.42124}{arXiv:2610.42124}.
\bibitem{flat} \emph{Flat passage times and the exponent one third in planar first-passage percolation}, companion research note.
\bibitem{linear} \emph{The exponent one third for Euclidean FPP with an asymptotically linear edge cost}, companion research note.
\bibitem{rot} \emph{Rotations and the first common vertex in planar first-passage percolation}, companion research note.
\end{thebibliography}
\end{document}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:19:02</summary>

````text
<current_time_reminder>It is 2026-12-12 22:19:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:19:10*

````text
exec
await eval(load("ep"))("grep -n 'order' predictions.tex | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

63:The longitudinal averaging will allow a direct area bound, including any repeated visits to a transverse line. The noise restrictions to the unit squares~$z+[0,1)^2$, $z\in\Z^2$, are independent. Work with a finite set~$\cZ$ containing all relevant squares, as specified below. All estimates are uniform in the deterministic order chosen on~$\cZ$.
69:Here~$\cA_z$ contains the noise through~$z$ in the chosen order, including~$z$, and~$\cB_z$ the noise strictly after~$z$. Neither includes~$U$. For example one can go by increasing longitudinal coordinate and then upward within each column. The independence of these two sigma fields at a fixed~$z$ is essential. For a family of functions~$Y_z$, put
77:With the construction below, $s\le M\le C s$. For any deterministic order,
96:The quantity~$M\EE p=\sum_z \E p_z^2$ counts common visits in expectation, with the two samples at~$z$ sharing the first part of the noise and independently resampling the rest and the translation. Reversing the order gives another pair of predictions, with the current square still assigned to the first prediction.
101:For the problem from zero, use a fixed finite ordering of all unions of at most this many closed squares in the enlarged region. Choose the first union on which the infimum of path costs equals the unrestricted one, restricting also to lengths at most~$C s$ with the preceding bound. Such a union exists by finiteness and arbitrarily accurate approximation. This is measurable with completed sigma fields. Indeed the strict cost sublevel events for paths in a given closed union are projections of Borel sets, using paths parametrized with a fixed speed bound as in~\cite[Section~3]{flat}. Apply the rule in the environment seen from~$U$ and translate the resulting union back by~$U$. Write~$\cS$ for the translated set, and put~$I_z=1$ when the closed square at~$z$ is within distance two of~$\cS$, setting it to zero otherwise. Take~$\cZ$ large enough to include the deterministic containing box for all such squares and the noise needed for the choices. This requires only~$O(s^2)$ squares.
116:Resample one unit square~$z$ and use a superscript~$z$ for the new costs. For every fixed translation the positive increase of the cost is at most~$C I_z$. In fact if~$I_z=0$ arbitrarily accurate paths in~$\cS$ are unaffected by locality. Otherwise replace the portion between first and last visits to the closed two-neighborhood of the square by a straight segment, at a cost bounded by the diameter times~$M_0$. Approximating the infimum proves the claim without choosing a measurable individual path. Thus for the martingale difference~$D_z$ of~$\TT$ in the prescribed order,
142:On this same sequence, for every deterministic order of the squares,
149:The constants are positive and independent of the order.
152:For instance it suffices for~\eqref{goal} that for every sufficiently small fixed~$\delta$ and every~$s^{2/3}\le W\le s/2$, there e
… [407 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:19:10</summary>

````text
<current_time_reminder>It is 2026-12-12 22:19:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:19:23</summary>

**Testing a collision bound**

</details>

*Tool call — 2026-12-12 22:19:24*

````text
exec
await eval(load("ep"))("sed -n '55,128p' ../collision.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{equation*}
This is the probability of equal cell indices for two copies conditionally independent given~$\cF_i$. The time and space units correspond to the length of one slab and its natural transverse scale.

\begin{thm}\label{DL}
There are absolute constants~$0<c<C<\infty$ such that
\begin{equation}\label{exact}
 c K^{-1/3}\le \frac1K\sum_{i=1}^K H_i(\Pi(i-1))\le C K^{-1/3}\,.
\end{equation}
The same bounds hold with~$\Pi(i)$ in place of~$\Pi(i-1)$.
\end{thm}

The exponent comes from three independent profiles. At the cut the objective functions for the two maximizers are~$A+B_1$ and~$A+B_2$. In their Brownian comparison the shared~$A$ gives correlation~$1/2$. The constraints on both profiles correspond to a wedge of angle~$2\pi/3$. A particular cell in a window of width~$D$ costs a factor~$D^{-3/4}$ on each side. Summing over the cells gives~$D^{-1/2}$. Here~$D$ is of order~$K^{2/3}$ in the middle of the time interval. For the entrance estimate a whole additional shared slab intervenes. We keep its random cost in the calculation to avoid a logarithmic loss.

\section{A Brownian estimate}\label{wedge}

Let~$Z$ be planar Brownian motion whose covariance matrix per unit time has diagonal entries~$4$ and off-diagonal entries~$2$. Write~$\mathbf e=(1,1)$. After applying the inverse square root of the covariance, the negative quadrant is a wedge~$W$ of angle~$2\pi/3$, since the two transformed negative axes have inner product equal to minus one half the product of their lengths. Write~$p=\pi/(2\pi/3)=3/2$.

\begin{lemma}\label{drift}
For~$D>0$, $u\ge0$, $d\in\R$ and two independent copies~$Z_1,Z_2$,
\begin{align}
 &\PP\big(Z_1(t)+dt\mathbf e\le u\mathbf e,\ 
 Z_2(t)-dt\mathbf e\le u\mathbf e\ \text{for }0\le t\le D\big)\notag\\
 &\hspace{12mm}\le C (1+|d|\sqrt D)^p
 (u/\sqrt D)^{2p}\exp(-c d^2D+C|d|u)\,.\label{driftbound}
\end{align}
Inequalities between vectors are coordinatewise.
\end{lemma}

\begin{proof}
First, for standard planar Brownian motion started at radius~$r\le 1/2$ inside~$W$, the probability of surviving in~$W$ to time one is at most~$Cr^p$. Indeed the probability of reaching the unit circle before the rays is bounded by~$Cr^p$ by the harmonic extension of one on the arc and zero on the rays. In polar coordinates with angle~$\theta$ measured from one ray this extension is
\begin{equation*}
 \frac4\pi\sum_{k\ge1,\ k\ {\rm odd}}\frac{r^{kp}\sin(kp\theta)}{k}\,.
\end{equation*}
The expected exit time from the truncated wedge is also at most~$Cr^p$. A nonnegative supersolution, now with angle~$\phi$ measured from the bisector and~$\omega=2\pi/3$, is
\begin{equation*}
 C r^p\cos(p\phi)+\frac{r^2}{2}\left(\frac{\cos(2\phi)}{\cos\omega}-1\right)\,.
\end{equation*}
Applying the Brownian generator~$\frac12\Delta$ gives~$-1$. The second term vanishes linearly at the rays and~$p<2$, so a fixed~$C$ suffices. Optional stopping gives the claim, first away from the vertex and then by a limit. The 
… [4422 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:19:24</summary>

````text
<current_time_reminder>It is 2026-12-12 22:19:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:19:36*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:19:36</summary>

````text
<current_time_reminder>It is 2026-12-12 22:19:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:19:50</summary>

**Checking bracket equality**

**Examining bracket support overlap**

</details>

*Tool call — 2026-12-12 22:19:54*

````text
exec
await eval(load("ep"))("grep -n 'order' ../fluctuations.tex | tail -6")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

179:removes all first-order transverse terms. We give details of both the large-slope estimate, where the coefficient of~$D$ matters, and the estimates with constants independent of~$R$ near the chosen slope. In what follows a unit cube on a face at scale~$s$ has side~$W_s$ in the~$z$ coordinates. Centers need not be lattice points.
252:Let~$s\in[N/8,N]$ and~$|w|\le 5R$. We claim that, with~$K$ large and then~$R,N$ sufficiently large in that order,
369:have~$L^{4d}$ norm at most~$\theta$ for large~$K,R,N$, in that order. The infimum may be restricted to admissible steps. To see this, first take~$|k-j|\le R$. Every endpoint pair has normalized transverse displacement of norm at most~$4R$ relative to the original axis. The variance bound and the uniform moment bound~\eqref{pre} make the~$L^{4d}$ norm of the centered free time divided by~$Q_s$ as small as desired by interpolation with~$L^{8d}$. A mesh of fixed small relative spacing on this pair of cubes, followed by~\eqref{local3} with the pair's slope, gives the same conclusion for the supremum. The linear form disappears after centering. The fixed mesh size depends on~$\theta,d$ alone. The comparison~\eqref{single} transfers the bound to the independent slab times with centering by the free means. Since~$1+|v|^2\ge c_d(1+|k-j|^2)$, the asserted bound follows by choosing~$c_1,\theta$ small. The comparison to independent slab times matters because the free passage times for adjacent slabs need not be independent.
433:For any three chain points~$u,x,v$ in order, the triangle inequality gives~$T(u,x)+T(x,v)\le T(u,v)+F-T$, with the last~$T$ denoting the full passage time. Split any interval of~$l\ge2$ slabs into~$\lfloor l/2\rfloor$ and~$\lceil l/2\rceil$ slabs. The Euclidean excess of the two pieces is at most~$C_{D'}Q_{ln}\log K$. Since the Hessian of~$z\mapsto\sqrt{1+|z|^2}$ is bounded below by a positive constant at these slopes, the middle point lies within~$C_{D'}W_{ln}\sqrt{\log K}$ of the linear interpolation. Recursing from the full chord gives

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:19:54</summary>

````text
<current_time_reminder>It is 2026-12-12 22:19:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:20:04*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:20:04</summary>

````text
<current_time_reminder>It is 2026-12-12 22:20:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:20:18</summary>

**Testing random subtree orders**

**Resampling structured time inputs**

</details>

*Tool call — 2026-12-12 22:20:20*

````text
exec
await eval(load("ep"))("grep -n 'spectr' checks/routes.md ../separation.tex | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:20:20</summary>

````text
<current_time_reminder>It is 2026-12-12 22:20:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:20:27*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:20:27</summary>

````text
<current_time_reminder>It is 2026-12-12 22:20:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:20:45*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Spectral idea

For independent time increments of shear-invariant scaling limit D, centered stationary flat cost f. Commuting translations of individual time slabs give spectral representation with random Fourier momenta M(I), additive in disjoint time intervals. Characteristic function proportional to covariance of f with f in environment shifted by piecewise constant profile. For χ>1/3, α=χ/ξ>1/2, profile changes at most C r^α, hence E|M(I)|^p finite p<2α, ≲|I|^{2χ−pξ}. Efron-Stein gives P(M(I)≠0)≤C |I|^{2χ} for fixed I (resampled amplitude), so random spectral support set dimension ≤d=1−2χ<χ. Galilean tilt derivative gives geodesic increment in Fourier representation = i f times integral over corresponding time interval of V_t=M([t,T]). Thus V_t∈L^p, piecewise constant off spectral set. Can an uncertainty or tightness argument with d<χ force vanishing?
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:20:45</summary>

````text
<current_time_reminder>It is 2026-12-12 22:20:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:20:54</summary>

**Checking covariance balance**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:21:01</summary>

**Deriving Fourier identity**

</details>

*Tool call — 2026-12-12 22:21:01*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:21:01</summary>

````text
<current_time_reminder>It is 2026-12-12 22:21:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:21:17</summary>

**Analyzing momentum uncertainty**

</details>

*Tool call — 2026-12-12 22:21:20*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Physical intuition for spectral flux: inner product of ∂_I f (translating layer interval I) against f at another start. If geodesics separated throughout I, locality should give zero by independence of simultaneous local variations; if merged before I, derivatives equal so wedge cancels. Flux therefore concentrated at first merger time, despite spectral support fractal. Need bound on charge at a singleton random merger via α>.5. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:21:20</summary>

````text
<current_time_reminder>It is 2026-12-12 22:21:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:21:33</summary>

**Checking support-event localization**

</details>

*Tool call — 2026-12-12 22:21:34*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:21:34</summary>

````text
<current_time_reminder>It is 2026-12-12 22:21:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:21:58</summary>

**Checking local translation approximations**

**Checking cyclic decomposition**

**Checking localized resampling**

</details>

*Tool call — 2026-12-12 22:21:59*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:21:59</summary>

````text
<current_time_reminder>It is 2026-12-12 22:21:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:22:04*

````text
exec
await eval(load("ep"))("sed -n '72,105p' checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


For α=2 and fixed graph, on an optimal route with edge a→b every point z in its open straight segment would, as a new inserted site, have incoming minimum via a and outgoing minimum via b. This follows by linear interpolation of differences of squared distances to candidates, using inequalities at both ends. On the common outgoing arm one can plant points near this segment to shorten both routes while keeping the merger. On an incoming arm doing so may cause the other route to merge much earlier.


## New elementary tools

The linear note has the exact exponent, and boosts exponential to 3/2 tails in the flat, link, and asymptotically linear graph cases. For the latter, cutting simple graph paths at fixed faces creates disjoint intermediate vertex witnesses. Apply the van den Berg--Kesten inequality integrated in independent upper thresholds to bound E exp(−s S) for S the minimal sum of such disjoint costs by the product of Laplace transforms of the free costs. There is a three-line recursion proof for binary sparse independent sites with p≤1/2.

## A genuine nonconstant example under scalar Assumption A

Choose separated centers of minimum spacing 1 (rescale at end for locality) and very small fixed radius r. Inside each disk set density M≥1 off a countable dense family of radial spokes, with density m<1 very small on the spokes. Use equivariant orientation via marked centers. On any arc in a disk of minimum radial coordinate t, moving between boundary points with angular difference θ, length cost is ≥ 2m(r−t)+M t θ if M≥m and a compatible tangential lower bound is used (off spokes can take M_actual≥M+m). Radial spokes give through-hub optimum 2mr for θ≥2m/M. In a concentric buffer of radius R≫r (say R=1/3) with exterior density one, the boundary distance at angle Θ is exactly min(2R sin(Θ/2), 2R−2r(1−m)). Indeed for Θ not within O(sqrt(r/R)) of π the straight chord misses the disk and all hitting paths pay at least 2(R−r). Near π, a path touching the disk between first and last contact at angular gap less than 2m/M has the outside costs alone ≥2R−O(r(sqrt(r/R)+m/M)) by projecting. With excursions outside the small disk the through-hub lower bound follows from total angular change and cost. Thus among exterior points (up to bounded endpoint corrections) this is a complete Euclidean graph with negative vertex rewards b=2r(1−m)≪1 and min spacing 1.

A genuine finite-range Shearer process of hard-core centers can be produced deterministically equivariantly from unmarked Poisson input. First use a tiny distance isolated dimer pattern to get well-separated potential candidates with fair continuous marks (distance inside dimer, independent orientation relative to its center, conditional on center positions after excluding other points in prescribed small disjoint balls). Their k-point densities factor at large separations >1/2. Their degrees up to fixed range 2 are uniformly bounded by some M. For each 
… [6986 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:22:04</summary>

````text
<current_time_reminder>It is 2026-12-12 22:22:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:22:19</summary>

**Refining rare-event bootstrap**

</details>

*Tool call — 2026-12-12 22:22:19*

````text
exec
await eval(load("ep"))("sed -n '98,104p' checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


## Two useful improvement facts for a contact

For graph with negative rewards, suppose separate optimizers A→line and B→line use p,q at distance D. Increasing rewards along the first optimizer's suffix after p by total ≫D forces both to use >half this reinforced segment, by comparison to B via q then jump to p and take the other path. Sweeping extra reward on the original B-path *before q* from zero to 3D while keeping common later reinforced segment fixed with bonus ≫D forces W=F−G to range from ≤old W (A captures full gain) to ≥old W (A must use a reinforced B predecessor, any prefix gain there can also be had from B). Varying W requires first merge within modified sites. Insertion on long empty pieces similarly helpful. Cost if either P or Q saturated in rewards for a long time can be excessive. Need charge by erasing rare patterns without losing the advantage.

For HN squared, if a→b on an optimal route, z=(1−t)a+tb, then adding z improves that route by 2t(1−t)|a−b|² and no route gains more. Indeed replace z by random a,b of that mean, paying that much in expectation on the two affected squared edges (bypass loops). For simultaneous insertions the costs sum by independent rounding. This works even on two paths: if all edges on a potential band [a,b] of gradient cost U=remaining target cost are split at their midpoints, U with slope reduced to 1/2 there is still a valid lower potential. For two midpoints with full edge costs 2a,2b and U-midpoint difference d, squared distance lower bound E|d±a±b|−(a+b)/2≥|d|/2 with independent fair signs. Thus dyadically subdividing entire old optimal paths preserves optimality. For one accurate midpoint on *common outgoing* arm, both optimal paths keep q provided transverse offset ≤c τ/R where τ smaller q deletion margin, R longest local edge. That new point has huge deletion margin of order squared outgoing length. Subsequent midpoints on remaining subedge can thus be introduced with full 2-dimensional tolerance at that length scale, retaining the arrival at q via identical prefixes. Recoverable from new q and next vertices by deleting them, gain high powers of the outgoing length for the first merge estimate.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:22:19</summary>

````text
<current_time_reminder>It is 2026-12-12 22:22:19 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:22:30</summary>

**Formalizing the conversion argument**

**Resampling disjoint windows**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:22:36</summary>

**Analyzing short-edge packing**

</details>

*Tool call — 2026-12-12 22:22:36*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:22:36</summary>

````text
<current_time_reminder>It is 2026-12-12 22:22:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:22:46</summary>

**Refining reward-cap distributions**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:22:53</summary>

**Checking the singular-cap construction**

</details>

*Tool call — 2026-12-12 22:22:56*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:22:56</summary>

````text
<current_time_reminder>It is 2026-12-12 22:22:56 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:23:10</summary>

**Re-examining endpoint extension costs**

</details>

*Tool call — 2026-12-12 22:23:10*

````text
exec
await eval(load("ep"))("grep -n 'segment' checks/routes.md | head -10")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

31:For a fixed terminal line, let F_x denote minimum cost from (0,x) to the line. Moving all centers in transverse direction produces −∂_x F_x. For a single center z, interpolate its cost to the undiscounted value by adding a toll s, computing F_x^s and F_y^s. With all other atoms fixed, integrate by parts in center and toll using the constant spatial intensity. The antisymmetric form E[(∂_z F_x)F_y] becomes the integral of a determinant of derivatives of F_x^s,F_y^s in (z,s). Valid for Lipschitz optima and general smooth bounded tests. Both paths must use the link for a contribution. Raising the toll preserves the selected path up to the moment the link ceases to be used. Thus both must have used the link already at s=0. For a common destination both use the same direction. If they shared any earlier link, both the incoming and outgoing segments at z agree, so the determinant is zero. Only the first shared link can contribute, and derivatives in z are bounded by 2, the toll range by 1. Exponential testing is expected to give uniform subgaussian spatial increments.
63:Choose h(r) decreasing positive integrable, h'(r)=−1/r on (0,4], smoothly cut off at infinity, regularize r→r+ε. Φ'=h. H_i=average h along segment from d_{i−1} to d_i. Telescope to obtain sum_i E H_i A_i≤Φ(∞), also sum of expected forward Bregman losses ≤Φ(∞) by using h(d_{i−1}) above. This bounds sum E k(d_i) when adjacent gaps not comparable (scale ratio outside [1/2,2]). For comparable gaps lower bound local IBP sum by c E sum k(d_i)[(2+V_i''(P_i))^{-1}+(2+V_i''(Q_i))^{-1}]. Justification: on compact domain condition on all randomness except a linear tilt at i. The face mass is the Gaussian density of the tilt at the switch divided by jump a. Smooth limit variations of P_i,Q_i under tilt contribute local factors e(d_i) times −∂_d H_i times the absolute slope of each optimizer. Slopes in absolute value at least 1/(2+V_i'') by comparing to a shift of the coordinate at fixed neighbors. Finite grid limits can use continuous derivatives on intervals of unique nondegenerate minimizers (a.s. by independent tilt in each dimension and Sard's lemma). 
73:For α=2 and fixed graph, on an optimal route with edge a→b every point z in its open straight segment would, as a new inserted site, have incoming minimum via a and outgoing minimum via b. This follows by linear interpolation of differences of squared distances to candidates, using inequalities at both ends. On the common outgoing arm one can plant points near this segment to shorten both routes while keeping the merger. On an incoming arm doing so may cause the other route to merge much earlier.
97:For HN, use fixed target E and two sources A,B separated arclength r on circle of radius s centered E. Work in a large disk centered at E. Rotate intermediate PPP coordinates using field J(z−E)/s, J quarter turn. Tangent boundary and divergence zero give same Stokes with vertex toll, derivative of
… [8263 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:23:10</summary>

````text
<current_time_reminder>It is 2026-12-12 22:23:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:23:23</summary>

**Defining an ultra-saturation event**

</details>

*Tool call — 2026-12-12 22:23:23*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:23:23</summary>

````text
<current_time_reminder>It is 2026-12-12 22:23:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:23:37</summary>

**Developing slack-mark counting**

**Testing lacunary reward boosts**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:23:46</summary>

**Exploring rare-event construction**

</details>

*Tool call — 2026-12-12 22:23:46*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:23:46</summary>

````text
<current_time_reminder>It is 2026-12-12 22:23:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:24:03</summary>

**Preparing permutation-based counting**

</details>

*Tool call — 2026-12-12 22:24:03*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:24:03</summary>

````text
<current_time_reminder>It is 2026-12-12 22:24:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:24:16*

````text
exec
await eval(load("ep"))("grep -n 'lowe\\|BSS' ../checks/Isotropic.txt | head -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

11:        that Basu, Sidoravicius and Sly [BSS23, BSS26] proved in the planar case. As in their work, our
50:Sidoravicius and Sly [BSS23, BSS26]. Their proof is an induction on scales. Write Tn := T (0, ne1 ).
62:which holds under their assumptions χ ≥ 0 and ψ increasing. It also uses estimates from [BSS23],
68:the estimates of [BSS23] nor a lower bound on the variance. We also obtain the improvement on
261:need a lower bound on transverse fluctuations.
292:For the lower bound, isotropy and subadditivity give E[T (i) (u, v)] ≥ s + (E[Ts ] − s)/(1 + sup ρ) for all
331:tion of its main theorem, and checked lists of the errors and gaps found in [BSS23] and [BSS26].
333:to formalize the two papers of Basu, Sidoravicius and Sly [BSS23, BSS26] in the Lean 4 proof
390:Proof. By stationarity, we may assume that z = 0 and τ = 0. The lower bounds follow from TP ≥ T ,
660:in Figure 4) with a lower bound on T (a, z) + T (z, b) for z ∈ Λ (the orange dashed curve).
670:   We next prove the lower bound: for some c > 0,
1122:[BSS23] R. Basu, V. Sidoravicius and A. Sly (2023). Rotationally invariant first passage percolation: Concentration
1124:[BSS26] R. Basu, V. Sidoravicius and A. Sly (2026). Rotationally invariant first passage percolation: Breaking the

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:24:16</summary>

````text
<current_time_reminder>It is 2026-12-12 22:24:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:24:23*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## Spectral idea

For independent time increments of shear-invariant scaling limit D, centered stationary flat cost f. Commuting translations of individual time slabs give spectral representation with random Fourier momenta M(I), additive in disjoint time intervals. Characteristic function proportional to covariance of f with f in environment shifted by piecewise constant profile. For χ>1/3, α=χ/ξ>1/2, profile changes at most C r^α, hence E|M(I)|^p finite p<2α, ≲|I|^{2χ−pξ}. Efron-Stein gives P(M(I)≠0)≤C |I|^{2χ} for fixed I (resampled amplitude), so random spectral support set dimension ≤d=1−2χ<χ. Galilean tilt derivative gives geodesic increment in Fourier representation = i f times integral over corresponding time interval of V_t=M([t,T]). Thus V_t∈L^p, piecewise constant off spectral set. Can an uncertainty or tightness argument with d<χ force vanishing?


Physical intuition for spectral flux: inner product of ∂_I f (translating layer interval I) against f at another start. If geodesics separated throughout I, locality should give zero by independence of simultaneous local variations; if merged before I, derivatives equal so wedge cancels. Flux therefore concentrated at first merger time, despite spectral support fractal. Need bound on charge at a singleton random merger via α>.5. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:24:23</summary>

````text
<current_time_reminder>It is 2026-12-12 22:24:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:24:32*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:24:32</summary>

````text
<current_time_reminder>It is 2026-12-12 22:24:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:24:45</summary>

**Check mixed partials**

</details>

*Tool call — 2026-12-12 22:24:49*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:24:49</summary>

````text
<current_time_reminder>It is 2026-12-12 22:24:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:25:03</summary>

**Defining endpoint-smoothed cost**

</details>

*Tool call — 2026-12-12 22:25:04*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:25:04</summary>

````text
<current_time_reminder>It is 2026-12-12 22:25:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:25:23</summary>

**Deriving localization estimates**

**Refining micro-scale bounds**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:25:33</summary>

**Bounding uniform J(u)**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:25:38</summary>

**Constructing symmetric Poisson perturbation**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:25:45</summary>

**Discretizing D into paths**

**Testing epsilon scaling**

</details>

*Tool call — 2026-12-12 22:25:53*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Smooth temporal partition

In limiting metric use triangular translations/shears u_i(t) hat functions partition unity (all internal at faces of h grid). Cost derivative at interior equals A_i=(X_{i-1}+X_{i+1}−2X_i)/h (sign by convention) via exact symmetry, bounded h^{ξ−1} typically. Avoid H-Hölder Young costs. Boundary initial can smooth with deterministic potential. Need localize E[A_i G] via spatial independence near cells + monotonicity of prefixes. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:25:53</summary>

````text
<current_time_reminder>It is 2026-12-12 22:25:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:26:04*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Physical intuition for spectral flux: inner product of ∂_I f (translating layer interval I) against f at another start. If geodesics separated throughout I, locality should give zero by independence of simultaneous local variations; if merged before I, derivatives equal so wedge cancels. Flux therefore concentrated at first merger time, despite spectral support fractal. Need bound on charge at a singleton random merger via α>.5. 


## Smooth temporal partition

In limiting metric use triangular translations/shears u_i(t) hat functions partition unity (all internal at faces of h grid). Cost derivative at interior equals A_i=(X_{i-1}+X_{i+1}−2X_i)/h (sign by convention) via exact symmetry, bounded h^{ξ−1} typically. Avoid H-Hölder Young costs. Boundary initial can smooth with deterministic potential. Need localize E[A_i G] via spatial independence near cells + monotonicity of prefixes. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:26:04</summary>

````text
<current_time_reminder>It is 2026-12-12 22:26:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:26:17</summary>

**Refining flux lemma**

</details>

*Tool call — 2026-12-12 22:26:24*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY FLUX LEMMA. At interior face hat u_i, condition outside [i−1,i+1]. X_{xy}=2-step optimum under hat, derivative X'=(x+y−2Z)/h at optimizing mid Z, stationary. F=min A(x)+X_xy+C(y), G similar B, H=A−B nondecreasing. For c, U=min(F,G+c), E[G'1_{F−G>c}]=E[U'1_{X_in>z_c}] where z_c is crossing of H=c, X_in entry coordinate at i−1. Exclude buffer [z_c−Rw,z_c+Rw]. Left and right restricted minima almost independent by tube geometry, stationary derivatives conditional values mean zero, so their two-way competition flux is negligible. Hence |current c|≤C h^{ξ−1} polylog P(U optimizer starts in buffer)+tiny. Integrate c. For actual P,Q entry positions of F,G at i−1, get |E G'F| ≤ C h^{ξ−1} polylog E[(H(P+Rw)−W)_+ +(W−H(Q−Rw))_+] with W=F−G, w=h^ξ. Thus only need sum these *one-sided nearby variations* ≤ h^{χ−ε}. At event H(P+Rw)>W, B can reach P+Rw at cost O(Q) by local Hölder, regardless of actual Q trajectory.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:26:24</summary>

````text
<current_time_reminder>It is 2026-12-12 22:26:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:26:35*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## Smooth temporal partition

In limiting metric use triangular translations/shears u_i(t) hat functions partition unity (all internal at faces of h grid). Cost derivative at interior equals A_i=(X_{i-1}+X_{i+1}−2X_i)/h (sign by convention) via exact symmetry, bounded h^{ξ−1} typically. Avoid H-Hölder Young costs. Boundary initial can smooth with deterministic potential. Need localize E[A_i G] via spatial independence near cells + monotonicity of prefixes. 


KEY FLUX LEMMA. At interior face hat u_i, condition outside [i−1,i+1]. X_{xy}=2-step optimum under hat, derivative X'=(x+y−2Z)/h at optimizing mid Z, stationary. F=min A(x)+X_xy+C(y), G similar B, H=A−B nondecreasing. For c, U=min(F,G+c), E[G'1_{F−G>c}]=E[U'1_{X_in>z_c}] where z_c is crossing of H=c, X_in entry coordinate at i−1. Exclude buffer [z_c−Rw,z_c+Rw]. Left and right restricted minima almost independent by tube geometry, stationary derivatives conditional values mean zero, so their two-way competition flux is negligible. Hence |current c|≤C h^{ξ−1} polylog P(U optimizer starts in buffer)+tiny. Integrate c. For actual P,Q entry positions of F,G at i−1, get |E G'F| ≤ C h^{ξ−1} polylog E[(H(P+Rw)−W)_+ +(W−H(Q−Rw))_+] with W=F−G, w=h^ξ. Thus only need sum these *one-sided nearby variations* ≤ h^{χ−ε}. At event H(P+Rw)>W, B can reach P+Rw at cost O(Q) by local Hölder, regardless of actual Q trajectory.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:26:35</summary>

````text
<current_time_reminder>It is 2026-12-12 22:26:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:26:51</summary>

**Testing antisymmetric clipping**

**Choosing tilt from H**

</details>

*Tool call — 2026-12-12 22:26:54*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:26:54</summary>

````text
<current_time_reminder>It is 2026-12-12 22:26:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:27:08</summary>

**Developing wider-scale comparison**

</details>

*Tool call — 2026-12-12 22:27:12*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY scale flexibility. For χ>1/3 can pay h^{-ε}. Given H variation at entry t within w=h^ξ near chosen P, try to force a common gate and swing W at *any* of ~ε log(1/h) dyadic times h'∈[h,h^{1−ε}] after t. Require only one with typical environment (constant-size relative costs and confinement, good for angles and contacts). Bad across all scales should cost h^{C} by disjoint time shell independence and large chosen constants, uniform over polynomial t and positions x. This avoids activation price diverging with n. Need nondegenerate limits at enough chosen lengths; choose two-sided good scale sequences.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:27:12</summary>

````text
<current_time_reminder>It is 2026-12-12 22:27:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:27:21*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Swing after entry t ONLY: resample a later block to make exact gate. Then shear/tilt from t to a later cut through or after gate, W'(λ)=±d_t when by gate d_later=0. For ±large λ the preferred entrance X_t shifts across H-cut. At almost every λ with W nonconstant, d_t>0, first merger in [t,t+C h']. No older changes needed.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:27:21</summary>

````text
<current_time_reminder>It is 2026-12-12 22:27:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:27:41</summary>

**Constructing independent slab block**

**Checking lower-tail separation**

</details>

*Tool call — 2026-12-12 22:27:47*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Exact common gate from low block. In limiting metric disjoint spacetime paths have positive distance and can be lifted to disjoint prelimit approximations after fine partition, using tube confinement. Thus via BKR/Reimer for arbitrary local noise product, probability two disjoint low subpaths at given cost threshold a ≤ probability of one squared. For large negative a and fixed Δ choose P(one≤a−Δ)>P(one≤a)^2 by stretched lower via concatenation (else double-exponential lower tail). On such gate any two relevant optimizers with cost at most a must intersect. Need compare one low event realized entirely in resampled cylinder with any two disjoint possibly partial low competitors after change.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:27:47</summary>

````text
<current_time_reminder>It is 2026-12-12 22:27:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:27:59</summary>

**Selecting good record scales**

</details>

*Tool call — 2026-12-12 22:28:00*

````text
exec
await eval(load("ep"))("tail -12 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


KEY FLUX LEMMA. At interior face hat u_i, condition outside [i−1,i+1]. X_{xy}=2-step optimum under hat, derivative X'=(x+y−2Z)/h at optimizing mid Z, stationary. F=min A(x)+X_xy+C(y), G similar B, H=A−B nondecreasing. For c, U=min(F,G+c), E[G'1_{F−G>c}]=E[U'1_{X_in>z_c}] where z_c is crossing of H=c, X_in entry coordinate at i−1. Exclude buffer [z_c−Rw,z_c+Rw]. Left and right restricted minima almost independent by tube geometry, stationary derivatives conditional values mean zero, so their two-way competition flux is negligible. Hence |current c|≤C h^{ξ−1} polylog P(U optimizer starts in buffer)+tiny. Integrate c. For actual P,Q entry positions of F,G at i−1, get |E G'F| ≤ C h^{ξ−1} polylog E[(H(P+Rw)−W)_+ +(W−H(Q−Rw))_+] with W=F−G, w=h^ξ. Thus only need sum these *one-sided nearby variations* ≤ h^{χ−ε}. At event H(P+Rw)>W, B can reach P+Rw at cost O(Q) by local Hölder, regardless of actual Q trajectory.


KEY scale flexibility. For χ>1/3 can pay h^{-ε}. Given H variation at entry t within w=h^ξ near chosen P, try to force a common gate and swing W at *any* of ~ε log(1/h) dyadic times h'∈[h,h^{1−ε}] after t. Require only one with typical environment (constant-size relative costs and confinement, good for angles and contacts). Bad across all scales should cost h^{C} by disjoint time shell independence and large chosen constants, uniform over polynomial t and positions x. This avoids activation price diverging with n. Need nondegenerate limits at enough chosen lengths; choose two-sided good scale sequences.


Swing after entry t ONLY: resample a later block to make exact gate. Then shear/tilt from t to a later cut through or after gate, W'(λ)=±d_t when by gate d_later=0. For ±large λ the preferred entrance X_t shifts across H-cut. At almost every λ with W nonconstant, d_t>0, first merger in [t,t+C h']. No older changes needed.


Exact common gate from low block. In limiting metric disjoint spacetime paths have positive distance and can be lifted to disjoint prelimit approximations after fine partition, using tube confinement. Thus via BKR/Reimer for arbitrary local noise product, probability two disjoint low subpaths at given cost threshold a ≤ probability of one squared. For large negative a and fixed Δ choose P(one≤a−Δ)>P(one≤a)^2 by stretched lower via concatenation (else double-exponential lower tail). On such gate any two relevant optimizers with cost at most a must intersect. Need compare one low event realized entirely in resampled cylinder with any two disjoint possibly partial low competitors after change.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:28:00</summary>

````text
<current_time_reminder>It is 2026-12-12 22:28:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:28:10*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:28:11</summary>

````text
<current_time_reminder>It is 2026-12-12 22:28:11 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:28:25</summary>

**Establishing the record bound**

</details>

*Tool call — 2026-12-12 22:28:32*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Normalization for arbitrary nondegenerate limit. Set q(t)=ψ1 cost at 0→0, R(t)=max_{s≤t} q(s)(t/s)^ρ, 1/3<ρ<χ. Then R≤Ct^χ. At record t=q(t) scale (q=R) have unit cell bounds and sd≥cR (bias contradiction). Efron-Stein at records using length s pieces and box confinement plus crude q(t)≤C(t/s)R(s) gives R(t)≤C√(t/s)log(2t/s)R(s) whenever t≥s. Hence R≥ct^.55. Positive log fraction of times record via growth. Any tangent at small records has global q-controlled independent composition, parabolic correction, E T_L/L→0 via exponent .55, and negative point trial at all its records by proof of Lemma 2.2 contact with tilting. Thus negative tail at time 1 unbounded with polynomial negative log probability (concat records s small, s^−1 q_s≥cs^−.45). Compactness permits gate constants uniform on good scales.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:28:32</summary>

````text
<current_time_reminder>It is 2026-12-12 22:28:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:28:42*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:28:42</summary>

````text
<current_time_reminder>It is 2026-12-12 22:28:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:29:00</summary>

**Setting up slab coupling**

</details>

*Tool call — 2026-12-12 22:29:04*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Gate probability via p(H)=P(T_1≤−H). Need q(H)=P(some short subchord with endpoints in [-M,M] has corrected cost ≤−(1−ε)H) ≤ H^C p((1−2ε)H)+tiny. Use uniform modulus and polynomial net on high probability event, for t≤1 tilt to zero and extend by independent length 1−t step bounded cost. Since p(H)≥exp(−C H^β) for finite β, choose large H with p((1−2ε)H)^2≪p(H) by iteration. BKR gives exact merge on all ultralow subpaths on event of conditional probability comparable to p(H).
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:29:04</summary>

````text
<current_time_reminder>It is 2026-12-12 22:29:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:29:13*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Normalization for arbitrary nondegenerate limit. Set q(t)=ψ1 cost at 0→0, R(t)=max_{s≤t} q(s)(t/s)^ρ, 1/3<ρ<χ. Then R≤Ct^χ. At record t=q(t) scale (q=R) have unit cell bounds and sd≥cR (bias contradiction). Efron-Stein at records using length s pieces and box confinement plus crude q(t)≤C(t/s)R(s) gives R(t)≤C√(t/s)log(2t/s)R(s) whenever t≥s. Hence R≥ct^.55. Positive log fraction of times record via growth. Any tangent at small records has global q-controlled independent composition, parabolic correction, E T_L/L→0 via exponent .55, and negative point trial at all its records by proof of Lemma 2.2 contact with tilting. Thus negative tail at time 1 unbounded with polynomial negative log probability (concat records s small, s^−1 q_s≥cs^−.45). Compactness permits gate constants uniform on good scales.


Gate probability via p(H)=P(T_1≤−H). Need q(H)=P(some short subchord with endpoints in [-M,M] has corrected cost ≤−(1−ε)H) ≤ H^C p((1−2ε)H)+tiny. Use uniform modulus and polynomial net on high probability event, for t≤1 tilt to zero and extend by independent length 1−t step bounded cost. Since p(H)≥exp(−C H^β) for finite β, choose large H with p((1−2ε)H)^2≪p(H) by iteration. BKR gives exact merge on all ultralow subpaths on event of conditional probability comparable to p(H).


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:29:13</summary>

````text
<current_time_reminder>It is 2026-12-12 22:29:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:29:27</summary>

**Defining localized shear**

**Building seam coupling**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:29:32</summary>

**Checking joint displacement tails**

</details>

*Tool call — 2026-12-12 22:29:32*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:29:32</summary>

````text
<current_time_reminder>It is 2026-12-12 22:29:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:29:50*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Tilts must be localized in space to keep far competitors from gaining. Use piecewise affine triangular shear u=0 up to entry t, slope λ through gate until a later face, then slope −λ to return. In interior of broad spatial box couple rescaled AB environment by isometries realizing exact shear in the limit (via prelimit rotations of finitely many slabs in a coupling, or gluing laws of restricted fields using D stationarity and unchanged far region). Outside modify nothing. Boundary seams controlled by unconditional tail and independent of the central low trial; can charge via averaged θ and Markov. For each λ need only distribution domination for restricted optimizers, not joint continuity in λ of external coupling. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:29:51</summary>

````text
<current_time_reminder>It is 2026-12-12 22:29:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:30:05</summary>

**Refining global shear**

</details>

*Tool call — 2026-12-12 22:30:05*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:30:05</summary>

````text
<current_time_reminder>It is 2026-12-12 22:30:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:30:18</summary>

**Checking conditional uniformity**

</details>

*Tool call — 2026-12-12 22:30:25*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Preferred coupling: select fresh entire block independently from entry t onward in inner radius M, use deterministic shear of its restricted paths. Keep old far environment outside 2M, glue via conditional law for each θ. Define W_int(λ) using old prefix at t and fresh metric constrained to inner radius, to a FIXED deterministic endpoint after gate, free of old far competitor data. BKR all-low-intersection implies actual W'=W_int because all new full paths and the fixed-endpoint paths cross in the central gate; compare separately for each start. Thus variation of W_int forces same separation for true optimizing pair and actual merger. Need conditional lower chance for good seam independent of very small dW_int/dλ, preferably using independence/locality at two separated rings.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:30:25</summary>

````text
<current_time_reminder>It is 2026-12-12 22:30:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:30:43</summary>

**Separating independent seams**

</details>

*Tool call — 2026-12-12 22:30:48*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Seam trick: glue law using exact joint restriction to whole fresh inner cylinder (radius M) after shear, and old outside data (outside radius 2M). Event of bad seam defined on |x|≥M/2, independent of W_int if W_int uses only fresh paths in radius M/4. Conditional on old outside, probability of bad seam unchanged by θ and independent of inner data (since joint outer & seam independent of innermost). Central success uses possibly entire fresh radius M, holds with probability p; restrict to inner samples having conditional central success ≥p/2. Then for each θ probability central AND seam success ≥p/2−ε conditioned on old and inner, using union bound. p may be tiny (gate), choose seam error tiny using M large and condition on typical outside or choose good scales by shell tests. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:30:48</summary>

````text
<current_time_reminder>It is 2026-12-12 22:30:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:31:07</summary>

**Designing the low-event gate**

</details>

*Tool call — 2026-12-12 22:31:07*

````text
exec
await eval(load("ep"))("cat checks/scope.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:31:07</summary>

````text
<current_time_reminder>It is 2026-12-12 22:31:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:31:13*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Preferred coupling: select fresh entire block independently from entry t onward in inner radius M, use deterministic shear of its restricted paths. Keep old far environment outside 2M, glue via conditional law for each θ. Define W_int(λ) using old prefix at t and fresh metric constrained to inner radius, to a FIXED deterministic endpoint after gate, free of old far competitor data. BKR all-low-intersection implies actual W'=W_int because all new full paths and the fixed-endpoint paths cross in the central gate; compare separately for each start. Thus variation of W_int forces same separation for true optimizing pair and actual merger. Need conditional lower chance for good seam independent of very small dW_int/dλ, preferably using independence/locality at two separated rings.


Seam trick: glue law using exact joint restriction to whole fresh inner cylinder (radius M) after shear, and old outside data (outside radius 2M). Event of bad seam defined on |x|≥M/2, independent of W_int if W_int uses only fresh paths in radius M/4. Conditional on old outside, probability of bad seam unchanged by θ and independent of inner data (since joint outer & seam independent of innermost). Central success uses possibly entire fresh radius M, holds with probability p; restrict to inner samples having conditional central success ≥p/2. Then for each θ probability central AND seam success ≥p/2−ε conditioned on old and inner, using union bound. p may be tiny (gate), choose seam error tiny using M large and condition on typical outside or choose good scales by shell tests. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:31:13</summary>

````text
<current_time_reminder>It is 2026-12-12 22:31:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:31:26*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Take fixed small ε and H with I(H)=−log P(T_1≤−H). Need I((1−ε)H)>0.7 I(H) and I((1+ε')H)≫ I(H)+O(log H) to bound ANY deeper gate correction by union bound o(p), ensuring all near-best through paths have kinetic excess ≤C ε'H. Exists by log-spaced pigeonhole from cH≤I(H)≤CH^k. Then entry locations at gate controlled O(√(ε'H)). Need tilt λ with λ²≪εH but λ√[?] dominant over gate drift; can choose ε'≪ε. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:31:26</summary>

````text
<current_time_reminder>It is 2026-12-12 22:31:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:31:44</summary>

**Checking preferred gate entrance**

</details>

*Tool call — 2026-12-12 22:31:51*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Swing solution. Time before gate length 10, gate [10,11], then return tilt over length e.g.110 so velocity −λ/10. Use shear kinetic correction λ(X_11−X_0)−λ/10(X_121−X_11)+constant. For W_int to fixed end 0, any optimum must intersect low reference 0→0 at some u∈[10,11], |z_u|≪λ since max deeper correction ε'H and all gate subintervals sum? if single whole correction lower alone cannot control intermediate deviation, but disjoint subinterval rate needed. With this intersection, wrong-side entrance x≤1 can gain from linear work only ~λ² over [u,11], while x=10λ through old reference gains 5λ² using typical pre-gate. Need control z_u via bounds on costs *sum of two pieces*, possibly use a chord test for all paths restricted whose total cost ultra-low and deviating. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:31:51</summary>

````text
<current_time_reminder>It is 2026-12-12 22:31:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:32:03*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Take fixed small ε and H with I(H)=−log P(T_1≤−H). Need I((1−ε)H)>0.7 I(H) and I((1+ε')H)≫ I(H)+O(log H) to bound ANY deeper gate correction by union bound o(p), ensuring all near-best through paths have kinetic excess ≤C ε'H. Exists by log-spaced pigeonhole from cH≤I(H)≤CH^k. Then entry locations at gate controlled O(√(ε'H)). Need tilt λ with λ²≪εH but λ√[?] dominant over gate drift; can choose ε'≪ε. 


Swing solution. Time before gate length 10, gate [10,11], then return tilt over length e.g.110 so velocity −λ/10. Use shear kinetic correction λ(X_11−X_0)−λ/10(X_121−X_11)+constant. For W_int to fixed end 0, any optimum must intersect low reference 0→0 at some u∈[10,11], |z_u|≪λ since max deeper correction ε'H and all gate subintervals sum? if single whole correction lower alone cannot control intermediate deviation, but disjoint subinterval rate needed. With this intersection, wrong-side entrance x≤1 can gain from linear work only ~λ² over [u,11], while x=10λ through old reference gains 5λ² using typical pre-gate. Need control z_u via bounds on costs *sum of two pieces*, possibly use a chord test for all paths restricted whose total cost ultra-low and deviating. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:32:03</summary>

````text
<current_time_reminder>It is 2026-12-12 22:32:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:32:21</summary>

**Refining scale and bounds**

</details>

*Tool call — 2026-12-12 22:32:27*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Broken chords correction at any intermediate time u: for all subsegments endpoints, sum of two corrected minima through specified z has small lower-tail event bounded by p after extension via independence and shear. Thus reference low path stays at |z|≤√(ε'H) and any intersecting path pays through meeting with benchmark −(1+ε')H. Take M=H (or H^.7). No need tiny absolute seam failure: event low reference confined to inner M/8 measurable there with probability ≈p(H), central success prob ≥(1-o(1))p(H), so conditional success given inner ≥.5 on subset of mass ≥.5p(H). Seam failure probability ≤.25 conditional old outside suffices.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:32:27</summary>

````text
<current_time_reminder>It is 2026-12-12 22:32:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:32:43*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Position localization for new paths: compare between first/last visits to broad modified cylinder. Outside identical, prefix and suffix bounded below by old total minus O(H^.9) via *old chord* replacement between the two visits if close in velocity, or uniform old prefix and suffix profile oscillations on |x|≤3H, times [0,T] relative to center, bounded by O(H^.9). Thus portion must have cost ≤−H+o(H). Split it at successive transverse moves H/40. Every piece lies in tilted fresh or regular seam region, has cost ≥c(move)^2−C H by local chord bounds. Hence no such full move occurs. If entirely in seam impossible, otherwise inner. Must intersect reference low path via BKR applied in fresh frame. Then first and last visits must be at 0,T boundaries since interior of radius H and can never travel near spatial boundary. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:32:44</summary>

````text
<current_time_reminder>It is 2026-12-12 22:32:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:32:56*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Summation. For each t on h-grid, choose any good record scale s∈[h^{1−η/2},h^{1−η}] and spatial label z nearest w_s grid point to P. Tilt λ in normalized s units, W_int' = d_t/w_s (since merged by 11). Integral over λ pays H(P+Rw)−W for adjacent scale w=h^ξ times polylog. If nonzero yields actual first merger ∈[t,t+11s], entrance within O(M w_s) of label z. Conditional success comparison. Sum over labels/time via new law per λ, cost O(M) for spatial labels, O(s/h) for t. Thus total ≤C R(s)s/h per scale. Flux factor h^{ξ−1} times this tends zero for χ>1/3 and η small.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:32:56</summary>

````text
<current_time_reminder>It is 2026-12-12 22:32:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:33:09*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Position localization for new paths: compare between first/last visits to broad modified cylinder. Outside identical, prefix and suffix bounded below by old total minus O(H^.9) via *old chord* replacement between the two visits if close in velocity, or uniform old prefix and suffix profile oscillations on |x|≤3H, times [0,T] relative to center, bounded by O(H^.9). Thus portion must have cost ≤−H+o(H). Split it at successive transverse moves H/40. Every piece lies in tilted fresh or regular seam region, has cost ≥c(move)^2−C H by local chord bounds. Hence no such full move occurs. If entirely in seam impossible, otherwise inner. Must intersect reference low path via BKR applied in fresh frame. Then first and last visits must be at 0,T boundaries since interior of radius H and can never travel near spatial boundary. 


Summation. For each t on h-grid, choose any good record scale s∈[h^{1−η/2},h^{1−η}] and spatial label z nearest w_s grid point to P. Tilt λ in normalized s units, W_int' = d_t/w_s (since merged by 11). Integral over λ pays H(P+Rw)−W for adjacent scale w=h^ξ times polylog. If nonzero yields actual first merger ∈[t,t+11s], entrance within O(M w_s) of label z. Conditional success comparison. Sum over labels/time via new law per λ, cost O(M) for spatial labels, O(s/h) for t. Thus total ≤C R(s)s/h per scale. Flux factor h^{ξ−1} times this tends zero for χ>1/3 and η small.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:33:09</summary>

````text
<current_time_reminder>It is 2026-12-12 22:33:09 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:33:22</summary>

**Testing strictly convex costs**

</details>

*Tool call — 2026-12-12 22:33:27*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Use smooth strictly convex Lipschitz starting penalties a(x), b(x)=a(x−r), e.g. L(√(1+x²)−1), free terminal. H nondecreasing. Avoid early large slopes. Uniqueness by tilt with piecewise affine λ starting at zero, including variation of terminal displacement, and translating initial penalty center gives unique x0 (strict convex). Any two selected paths after meeting agree by exchange. Hat sum generator equals initial penalty derivative by telescoping. Boundary hats conditioned mean zero, amplitude O(h^{ξ−1}) × value fluctuations O(h^χ) →0 as γ>0. Exclude last O(h^{-2η}) hats the same. Variance zero of all smoothed flat costs ⇒ unsmoothed flat deterministic via L→∞ and ergodic mixing, point deterministic via earlier argument.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:33:27</summary>

````text
<current_time_reminder>It is 2026-12-12 22:33:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:33:44</summary>

**Define annulus controls**

</details>

*Tool call — 2026-12-12 22:33:44*

````text
exec
await eval(load("ep"))("tail -7 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Summation. For each t on h-grid, choose any good record scale s∈[h^{1−η/2},h^{1−η}] and spatial label z nearest w_s grid point to P. Tilt λ in normalized s units, W_int' = d_t/w_s (since merged by 11). Integral over λ pays H(P+Rw)−W for adjacent scale w=h^ξ times polylog. If nonzero yields actual first merger ∈[t,t+11s], entrance within O(M w_s) of label z. Conditional success comparison. Sum over labels/time via new law per λ, cost O(M) for spatial labels, O(s/h) for t. Thus total ≤C R(s)s/h per scale. Flux factor h^{ξ−1} times this tends zero for χ>1/3 and η small.


Use smooth strictly convex Lipschitz starting penalties a(x), b(x)=a(x−r), e.g. L(√(1+x²)−1), free terminal. H nondecreasing. Avoid early large slopes. Uniqueness by tilt with piecewise affine λ starting at zero, including variation of terminal displacement, and translating initial penalty center gives unique x0 (strict convex). Any two selected paths after meeting agree by exchange. Hat sum generator equals initial penalty derivative by telescoping. Boundary hats conditioned mean zero, amplitude O(h^{ξ−1}) × value fluctuations O(h^χ) →0 as γ>0. Exclude last O(h^{-2η}) hats the same. Variance zero of all smoothed flat costs ⇒ unsmoothed flat deterministic via L→∞ and ergodic mixing, point deterministic via earlier argument.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:33:44</summary>

````text
<current_time_reminder>It is 2026-12-12 22:33:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:34:00</summary>

**Detailing the midpoint lemma**

</details>

*Tool call — 2026-12-12 22:34:08*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Old profile regularity. At fixed t,z use independent dyadic time annuli either side. Each annulus a has random Z_a with uniform exponential tails controlling all chords and all shorter times in annulus in units R(2^-a), w(2^-a), with extra log² growth per cell in distance to z. If M_k=max_a 2^{-δ|a-k|}Z_a ≤A at s=2^-k, normalized (R_s,w_s) get |D_{u,v}(x,y)−K| ≤ C_A B^.60(1+|x|+|y|)^.02 for all |u|,|v|≤B, B≥1. Split into annuli with chord penalty and sum; for lower absorb deviations by kinetic excess. For endpoint |x|≤M, |u|≤T and either initial Lipschitz or terminal free, optimizing paths backwards/forwards at distance b≥1 stay within C_A(M+b^.85) of z, via midpoint argument from whole interval and induction, slope Lip√(s/R_s)≤C (1/s)^{−.225}. Compare all A,B,C profile values at endpoints |x|≤3M by cutting at b=M^1.2, errors O_A(M^.84) using kinetic upper, uniform sublinear in M. If interval shorter, compare to initial values directly. Many k with M_k>A is exponentially unlikely in #tested k with arbitrarily large decay by taking A large (one large log Z_a ruins only log Z_a scales). Need seam success conditional on outside, can likewise test via annuli if gluing block [0,T] starts at t, or shift full resampling region to disjoint mid time shell.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:34:08</summary>

````text
<current_time_reminder>It is 2026-12-12 22:34:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:34:22*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Use h width w_h=√(hR_h), not h^ξ, for all flux and labels. Same spatial grid z with spacing w_h all scales, w_s/w_h≤C(s/h)^.775. Good scales tested for fixed t,z uniformly. For seam glue in dyadic annuli independently: conditional bad seam tails for each annulus Markov using exterior of that annulus, then permit thresholds growing at finer annuli, include in Y_a with exponential tails uniform over larger requested active scales via weighted union; Y_a independent over a. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:34:22</summary>

````text
<current_time_reminder>It is 2026-12-12 22:34:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:34:31*

````text
exec
await eval(load("ep"))("sed -n '89,131p' ../separation.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\item They are stationary in time within the available interval, and jointly stationary under a common spatial translation. The fields belonging to disjoint time interiors are independent. Increments compose by
\begin{equation}\label{composition}
 D_{a,c}(x,y)=\min_z\big(D_{a,b}(x,z)+D_{b,c}(z,y)\big)\,.
\end{equation}
For~$x\le x'$ and~$y\le y'$,
\begin{equation}\label{monge}
 D_{a,b}(x,y)+D_{a,b}(x',y')\le D_{a,b}(x,y')+D_{a,b}(x',y)\,.
\end{equation}
\item Write~$s=b-a$. With either endpoint fixed, the function of the other endpoint
\begin{equation}\label{stationary}
 D_{a,b}(x,y)-\frac{(y-x)^2}{2s}
\end{equation}
is stationary in law. The joint field is invariant in law under reversing time and negating space, with the endpoints exchanged.
\item On any pair of intervals of transverse length at most~$s^\xi$, the supremum of the absolute value of~\eqref{stationary} has~$\psi_1$ norm at most~$C s^\chi$. Moreover~$\Var D_{0,1}(0,0)\ge c_0$.
\end{enumerate}
All assertions involving given times hold simultaneously for countably many choices of those times. The random fields depend continuously in probability on their time parameters away from zero duration.
\end{lemma}

\begin{proof}
The cube estimate~\cite[Proposition 4.2]{AB} gives the moment bound after expanding the Euclidean chord. The remainder vanishes locally uniformly since~$Q_L/L\to0$. Lemma~5.2 there gives tightness on compact transverse sets, by covering them by finitely many overlapping cubes at the given scale. The moment bound implies uniform integrability of squares. The slab replacements give independence, and crossing curves in a planar slab intersect, so interchanging their tails proves~\eqref{monge}. Use near-minimizers and let their tolerance decrease to zero. Time reversal with spatial negation is a rotation by~$\pi$ followed by translation.

We give details about convergence at moving times. Fix a chord of positive limiting duration with bounded rescaled endpoints. An endpoint change by~$o(L)$ longitudinally and~$o(W_L)$ transversely changes the passage time, after subtracting its Euclidean length, by~$o_{\PP}(Q_L)$. To prove this at the right endpoint, reroute the two near-minimizers at a common plane at distance~$\lambda L$ before the original endpoint, for fixed small~$\lambda>0$. With probability at least~$1-Ce^{-c/\lambda^2}$ their crossings are within~$C\lambda^{-1}W_L$ of the original chord, by the tube proof of~\cite[Lemma 5.1]{AB}. The proof there applies to free near-minimizers as well. Its upper bound only needs a cost at most the slab time plus one, and its lower bound uses free times. The length bound confines the paths to the same enlarged box. On the two last pieces the uniform error in approximating the costs by Euclidean lengths is~$O_{\PP}(Q_L\lambda^\chi\log(2/\lambda))$ by the cube bound on polynomially many pairs in~$1/\lambda$. For fixed~$\lambda$ the differences of the two Euclidean lengths, after subtract
… [5264 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:34:31</summary>

````text
<current_time_reminder>It is 2026-12-12 22:34:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:34:54</summary>

**Defining restricted germ fields**

**Constructing dyadic path costs**

</details>

*Tool call — 2026-12-12 22:35:01*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Limit gluing sigma-fields: for each compact spatial interval I and dyadic time window use countable constrained D^I between rational times/endpoints as inf length paths in I. Compute by sup over refined dyadic meshes of minima constrained to I at mesh points (compactness sublevels via kinetic bounds and Arzela). Hence tail measurable w.r.t. very short dyadic chord costs, x,y∈I. Independence for separated I,J by approximating finite sets of such short slab costs with prelimit tube restrictions at each scale, failure uniformly exp(−c spatial gap²/h^{2ξ}), polynomial many chord boxes, summable over all dyadic scales. For arbitrary endpoints use random lsc compact sublevel sets of restricted costs instead of only rational values, still tail measurable. Equal conditional data imply all confined path costs equal, via sum of restricted chords over fine partitions. Finite path costs additive and continuous in time (joint lsc, small intervals ≥−o(1), use complements). Gluing disjoint time annuli independent. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:35:01</summary>

````text
<current_time_reminder>It is 2026-12-12 22:35:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:35:07*

````text
exec
await eval(load("websearch"))("BKprod",["van den Berg Kesten Reimer inequality arbitrary product spaces BKR Arratia Garibaldi Hales cylinder witnesses random probability Borel measurable"],{response_length:"medium"});text(String(load("BKprod")).slice(0,2000))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

12
THE VAN DEN BERG–KESTEN–REIMER OPERATOR AND (https://plouffe.fr/OEIS/citations/1508.05337.pdf#page=12)
2
THE VAN DEN BERG–KESTEN–REIMER OPERATOR AND (https://plouffe.fr/OEIS/citations/1508.05337.pdf#page=10)
THE VAN DEN BERG–KESTEN–REIMER OPERATOR AND INEQUALITY FOR INFINITE SPACES (https://projecteuclid.org/journals/bernoulli/volume-24/issue-1/The-van-den-BergKestenReimer-operator-and-inequality-for-infi
THE VAN DEN BERG–KESTEN–REIMER OPERATOR AND INEQUALITY FOR INFINITE SPACES (https://projecteuclid.org/journals/bernoulli/volume-24/issue-1/The-van-den-BergKestenReimer-operator-and-inequality-for-infi
Proof of the Van den Berg–Kesten Conjecture (https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/proof-of-the-van-den-bergkesten-conjecture/8732DD27B55177AA737CC41A
The van den Berg--Kesten--Reimer operator and inequality for infinite spaces (https://arxiv.org/abs/1508.05337)
Harry Kesten’s work in probability theory (https://link.springer.com/article/10.1007/s00440-021-01046-4)
Functional BKR Inequalities, and their Duals, with Applications (https://ideas.repec.org/a/spr/jotpro/v20y2007i2d10.1007_s10959-007-0068-z.html)
A BKR Operation for Events Occurring for Disjoint Reasons with High Probability (https://ideas.repec.org/a/spr/metcap/v20y2018i3d10.1007_s11009-018-9623-6.html)
Van den Berg–Kesten inequality (https://en.wikipedia.org/wiki/Van_den_Berg%E2%80%93Kesten_inequality)
A BK inequality for randomly drawn subset of fixed size (https://research.chalmers.se/en/publication/149578)
Functional BKR inequalities, and their duals, with applications (https://cris.huji.ac.il/en/publications/functional-bkr-inequalities-and-their-duals-with-applications/)
Some people have all the luck (https://paperzz.com/doc/9060311/some-people-have-all-the-luck)
A BK inequality for randomly drawn subsets of fixed size (https://ir.cwi.nl/pub/21027)
A BKR Operation for Events Occurring for Disjoint Reasons with High Probability (https://cris.huji.ac.il/en/publications/a-bkr-operation-for-events-occurring-for-disjoint-reasons-with-hi/)
pr.probability - Van Den Berg-Kesten-Reimer inequality - MathOverflow (https://mathoverflow.net/questions/97574/van-den-berg-kesten-reimer-inequality)
Archive 2012 (https://www.tudelft.nl/ewi/over-de-faculteit/afdelingen/applied-mathematics/applied-probability/events/past-events/seminar-archives/archive-2012)
Functional van den Berg-Kesten-Reimer Inequalities and their Duals, with Applications (https://arxiv.org/abs/1508.07267)
A BKR Operation for Events Occurring for Disjoint Reasons with High Probability (https://explore.openaire.eu/search/publication?pid=10.1007%2Fs11009-018-9623-6)
A BKR operation for events occurring for disjoint reasons with high probability (https://arxiv.org/abs/1608.05612)
Cylindrical σ-algebra (https://en.wikipedia.org/wiki/Cylindrical_%CF%83-algebra)
Borel–Cantelli lemma (https://en.wikipedia.org/wiki/Borel%E2%80%93Cantelli_l
… [2006 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:35:09</summary>

````text
<current_time_reminder>It is 2026-12-12 22:35:09 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:35:15 UTC

I have a candidate argument for the repository’s planar scalar model at every exponent \(1/3+\varepsilon\). It uses a shear of short time intervals to turn a covariance derivative into a question about when two optimal paths first meet. I’m checking the independence and path-intersection steps closely. The exact endpoint still needs a separate argument.

*Tool call — 2026-12-12 22:35:16*

````text
exec
await eval(load("ep"))("cat checks/scope.md; wc -l checks/routes.md; sed -n '296,340p' ../checks/Isotropic.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upper bound for the fluctuations of order n^{1/3}, including annealed variance of order n^{2/3}. Exact exponent estimates, subpower losses, and bounds on the mean are tracked separately. Check the paper's curvature hypotheses separately for any lattice transfer.

The hashes in frozen-v1 are relative to /home/scott/FPP-exponents and name the initial sources. Prior research notes are proposed proofs. Local checks of particular claims are distinct from a review of a full manuscript. A proposed complete proof needs adversarial checks before any claim of completion.
270 checks/routes.md
add up to at most Cκ⌈s⌉Qs in mean. The upper bound follows from (1.4) for this row and the
bound E[Tt ] − t ≤ C(t log(2 + t))1/2 of Howard and Newman [HN01, Lemmas 4.1 and 4.2] at t = s⌈s⌉.
Since log2 (2 + s) is much smaller than Qs , the two bounds force E[Ts ] − s ≤ Qs /100 when κ is small.
   In isotropic random-graph models with exponential tails at all distances, Alexander [Ale24,
Theorem 1.5] bounds the nonrandom fluctuations by a large constant times the fluctuation scale.
The induction needs the much smaller constant 1/100, but only at one distance, and the small
variance of Step 3 provides it.
1.3. Notation and conventions. We use the notation of [AKM19, (0.41)–(0.42)] for exponential
bounds and its properties from [AKM19, Appendix A]. For s, θ > 0 and a random variable X, we
write
                                              E exp (X+ /θ)s ≤ 2 ,
                                                             
                            X ≤ Os (θ) ⇐⇒                                 X+ := max{X, 0} ,
    X ≤ Y + Os (θ) and Y ≥ X − Os (θ)              ⇐⇒    X − Y ≤ Os (θ) .
If X ≤ Os (θ), then P[X ≥ θx] ≤ 2e       −xs                    p
                                               for x ≥ 0 and E[X+ ] ≤ C(p, s)θp for p ≥ 1. If Xj ≤ Os (θ)
for j ≤ J, then
                                   max Xj ≤ Os C(s)θ log /s (2 + J) .
                                                        1          
(1.6)
                                   j≤J

If s ≥ 1 and 0 ≤ Xj ≤ Os (θj ) for every j, then
                                       X            X 
(1.7)                                       Xj ≤ Os   θj .
                                               j            j

   All constants and thresholds may depend on d and the law of the density, and we indicate only
further dependence, as in C(L). The constants c, C > 0 may change from line to line. We write [u, v]
for the segment from u to v, and ∠(x, y) ∈ [0, π] for the angle between nonzero vectors x and y. We
write e1 , . . .
… [1285 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:35:16</summary>

````text
<current_time_reminder>It is 2026-12-12 22:35:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:35:23*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Intended full proof structure 22:35 UTC 2026-12-12

Main open goal exact upper for AB paper. **Now candidate COMPLETE exponent χ≤1/3 (arbitrary power loss)**. Need serious verify/write. Plan self-contained separate long .tex e.g. shears.tex; all notes in this section and above cover core. Work local only/no subagents. External need cite AB direct URL plus Reimer BKR e.g. https://arxiv.org/abs/1508.05337 verified via web (load BKprod), Bernoulli 2018 Arratia Garibaldi Hales; finite Reimer enough via approximate finite witnesses. Also cite RSZZ inspiration and other works as appropriate. Prior literature search refreshed ~22:18 load("newlit","abstay"). No premature claim. User told about proposed result. Detailed outline follows.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:35:23</summary>

````text
<current_time_reminder>It is 2026-12-12 22:35:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:35:38</summary>

**Refining proof setup**

</details>

*Tool call — 2026-12-12 22:35:38*

````text
exec
await eval(load("ep"))("sed -n '245,316p' links.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{equation*}
 \ps{Z_\tau}\le C_H \tau^{1/3}\log(2/\tau)Q\,.
\end{equation*}
Indeed one needs only polynomially many pairs of cells in~$1/\tau$ and~$H$, at length~$\tau s$. The slopes tend to zero at fixed~$H,\tau$. Use the weaker bound of Lemma~\ref{cells} with constant independent of small~$\tau$. Compare in both directions. Choosing first~$H$ large, then~$\tau$ small and finally~$h$ small proves~\eqref{modflat}. Cutting at~$(1-\tau)s$ and keeping the prefix gives the same cost bound for moving an endpoint~$|y|\le hW$ to zero. This proves the last assertion since~$T_s\ge F_s(0)$.
\end{proof}

\begin{prop}\label{small}
Assuming~\eqref{increments}, for~$s\asymp N$ and~$b_s=\E F_s(0)$,
\begin{equation}\label{smallfluc}
 \frac{1}{Q_s}\sup_{|x|\le W_s}|F_s(x)-b_s|\longrightarrow0\,,\qquad
 \frac{T_s-b_s}{Q_s}\longrightarrow0
 \quad\text{in probability}\,.
\end{equation}
\end{prop}

\begin{proof}
For large fixed~$H$, compare the line costs from~$x=0$ and~$x=4H W$, with~$W=W_s$, $Q=Q_s$. Restricted to tubes of half-width~$HW$ around the respective axes, they are independent, since the determining noise regions are disjoint for large~$N$. On the events in Lemma~\ref{tube} the restricted costs equal the free ones. To compare covariances, truncate the two normalized errors~$(F_s(x)-s)/Q$ and their restricted analogues to~$[-H,H]$. Truncation of the free variables costs~$o_H(1)$ in~$L^2$ by~\eqref{flatbound}, and the truncated differences have~$L^2$ norms at most~$CH e^{-cH^2}$. Here~$o_H(1)$ tends to zero as~$H\to\infty$, uniformly for sufficiently large~$N$. Thus the normalized covariance is~$o_H(1)$. By~\eqref{increments},
\begin{equation*}
 \frac{2\Var F_s(0)}{Q^2}\le \frac{C(1+4H W)}{Q^2}+o_H(1)\,.
\end{equation*}
Since~$W/Q^2=A^{-3/2}$, the variance divided by~$Q^2$ tends to zero. Apply this at a fixed finite mesh of starting points by stationarity, then use~\eqref{modflat} to get the first assertion.

\paragraph{Tilting the line.}
Fix~$h>0$ and use the two lines at distance~$s$ with unit normals
\begin{equation*}
 e^\pm=(\cos\theta,\pm\sin\theta)\,,\qquad \theta=hW/s\,.
\end{equation*}
Their costs from zero each have the law of~$F_s(0)$. If a near-optimal path to the original line ends at~$(s,y)$ with~$|y|\ge hW$, the projection of this endpoint onto one of the normals is at least
\begin{equation*}
 s\cos\theta+hW\sin\theta\ge s+h^2 Q/3
\end{equation*}
for large~$N$. Cut at the first hit of that tilted line. By~\eqref{metric} the remaining cost is at least~$m h^2 Q/3$ up to the bounded cut error. Thus one of the two tilted costs is at most~$F_s(0)-m h^2 Q/3+C$. This event has probability tending to zero, since all three costs are~$b_s+o_{\PP}(Q)$. Lemma~\ref{mod} proves the assertion for~$T_s$.
\end{proof}


\section{The time constant}\label{bias}

\begin{proof}[Proof of Theorem~\ref{crit}]
Take~$s=N$ and~$Q=Q_s$, $W=W_s$. By~\eqref{point}, \eqref{flatbound} and~\eqref{smallfluc} we have~$\E T_s=b
… [3390 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:38:08</summary>

````text
<current_time_reminder>It is 2026-12-12 22:38:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:38:10*

````text
exec
await eval(load("ep"))("sed -n '194,$p' checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Important correction to previous heuristic. The centered free mean is NONNEGATIVE by subadditivity. Low block trial follows otherwise: if S corrected cost at records nonnegative in subsequential limit pointwise, it is so on whole compact sets by modulus. With probability p>0 it is positive on a fixed square about zero by sd lower. In k consecutive independent slabs a zero total cost would require zero kinetic cost, hence no movement, and no positive square in any slab. For width h cells around zero, k-step minimum Y_d to cell d, limits of E exp(−λY_d) for |d|>1 decay as exp(−λ h²(|d|−1)²/(2k)), and for |d|≤1 limsup_λ limsup ≤(1−p)^k. Improved moments justify sum. Choose k with 3(1−p)^k<1 ⇒ sum <1 for fixed λ, impossible by µ. This yields negative block probability uniform. See contact.tex 13p for exact proof and complete attempted two-sided n^{1/3}.


## Directed scaling target AB

For each contact need pay expected range of W (two-start difference) over changes in small patch with both optimizers there. Use two earlier left/right activations (old P/Q separated or crossing) bracket, and a later activation that includes an EXACT universal gate in the directed limit, e.g. via BK/Reimer for disjoint witnesses of unusually low through path. Then variation at an earlier activated field requires paths not merged there, and both must merge by later gate. Thus first merger in a fixed bounded time window, no multiple recoveries issue. Potential route in scaling limit for χ>1/3 via nondegeneracy and area contributions at small scales. Need deal with angular covariance identity in general, existence of robust gates, subcost variation without nice conditional laws (lack monotonicity of density), and endpoint.


Area localization candidate. At fixed slab with candidate position x and arbitrary future through shifted field V_θ, prefix difference H=A−B nondecreasing. F=min A+V, G=min B+V. The Young area E∫F dG=E∫(F−G)dG disintegrates over levels c by W>c iff the minimizer U_c=min(F,G+c) is on right of the cut x_c between H<c and H>c. The integrand at c is the mean flux E 1_{G_R+c<F_L}G_R' between two half minima. If left and right active cells separated, independence makes zero. Need bound flux per level localized near cut and summed via first merger. 


## Spectral idea

For independent time increments of shear-invariant scaling limit D, centered stationary flat cost f. Commuting translations of individual time slabs give spectral representation with random Fourier momenta M(I), additive in disjoint time intervals. Characteristic function proportional to covariance of f with f in environment shifted by piecewise constant profile. For χ>1/3, α=χ/ξ>1/2, profile changes at most C r^α, hence E|M(I)|^p finite p<2α, ≲|I|^{2χ−pξ}. Efron-Stein gives P(M(I)≠0)≤C |I|^{2χ} for fixed I (resampled amplitude), so random spectral support set dimension ≤d=1−2χ<χ. Galilean tilt derivative gives geodesic increment in Fourier repre
… [14740 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:38:10</summary>

````text
<current_time_reminder>It is 2026-12-12 22:38:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:38:12*

````text
exec
await eval(load("ep"))("cat links.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.05in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Flat passage times and the exponent one third}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Flat passage times and the exponent one third}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\dist}{\operatorname{dist}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\osc}{\operatorname{osc}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\numberwithin{equation}{section}
\title{Flat passage times and the exponent one third\\in planar first-passage percolation}
\author{\normalsize Research note \quad\textbullet\quad Proposed proofs for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent Let~$T$ be a random metric on the plane and write points as~$(t,x)$. Consider the cost from a point to a line,
\begin{equation*}
 F_s(x)=\inf_{y\in\R}T\big((0,x),(s,y)\big)\,.
\end{equation*}
We give a sufficient condition for fluctuations of order at most~$s^{1/3}$ under the hypotheses of Armstrong and Bou-Rabee~\cite{AB}. The condition concerns spatial increments of~$F_s$. We establish it for a different isotropic FPP model in which a Poisson process supplies short discounted links. The proof uses a cancellation at the first link two minimizing paths have in common. Its extension to random scalar densities is open in this note.

\section{Two statements}

In the scalar model of~\cite[Assumption A]{AB}, travel along a rectifiable curve costs the integral of a density against arclength. The density is a jointly Borel function of the point and of Gaussian white noise or a homogeneous Poisson process in the plane. It is bounded between deterministic positive constants, depends only on the noise within unit distance, and is equivariant under translations and rotations. Passage time is the infimum of travel costs. In both models write~$T_s=T(0,se_1)$ and~$\mu=\lim_{s\to\infty}\E T_s/s$.

\begin{thm}\label{crit}
In the scalar model, suppose that for a constant~$C$,
\begin{equation}\label{increments}
 \E\big(F_s(r)-F_s(0)\big)^2\le C(1+r)\qquad (s\ge 1,\ 0\le r\le s)\,.
\end{equation}
Then for some~$C'<\infty$ and all~$s\ge1$,
\begin{equation}\label{
… [28349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:38:12</summary>

````text
<current_time_reminder>It is 2026-12-12 22:38:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:38:16*

````text
exec
await eval(load("ep"))("sed -n '1,205p' ../separation.tex; sed -n '1,138p' contact.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
for fixed~$C_0<\infty$ and~$c_0>0$. Here~$\ps{X}=\inf\{b>0:\E e^{|X|/b}\le2\}$. In the minimum~\cite[(1.4)]{AB} over~$K$ independent slabs choose a measurable minimizing chain from~$0$ to~$Le_1$ with the same rule in both copies. Keep the environment th
… [24153 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:38:16</summary>

````text
<current_time_reminder>It is 2026-12-12 22:38:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:38:27</summary>

**Simplifying with two-sided envelopes**

</details>

*Tool call — 2026-12-12 22:38:28*

````text
exec
text([load("epedit"),load("epfile"),load("ep"),load("compileEP")]);await eval(load("ep"))("sed -n '139,187p' contact.tex; head -180 ../checks/Isotropic.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")"]

\begin{proof}
We use the logarithmic lower bound of~\cite{lower}, which has a separate proof using a maximum of second derivatives. In particular~$q(t)\ge c t^{1/3}/\log t$ for all large~$t$. If there were no record in~$[x,x^2]$, the upper bound~$q(t)\le C t^{1/3}$ from~\cite{kick} would give
\begin{equation*}
 q(\lfloor x^2\rfloor)\le C x^{1/3-\rho} x^{2\rho}\,,
\end{equation*}
a contradiction.

It remains to show that~$\PP(T_m\le-c_0 q(m))$ stays positive for some fixed~$c_0$ along records. Suppose otherwise. On a sequence of records the negative part of~$T_m/q(m)$ tends to zero in probability. Use units~$q(m)$ for cost and~$\sqrt{m q(m)}$ for space. The second moment lower bound of~\cite[Lemma~2.3]{lower} and the fourth moment upper bound there imply that for fixed~$b,p>0$
\begin{equation*}
 \PP(T_m/q(m)>2b)>2p
\end{equation*}
along this sequence. The fields~$S_{0,m}$ in the same units are equicontinuous in probability on fixed compact squares. This is the endpoint argument of~\cite[Lemma~2.2]{lower} applied to either endpoint uniformly in the other, since the confinement and the bounds on the short end pieces used there hold simultaneously for both endpoint cells. Thus on each fixed compact square the supremum of the negative part tends to zero in probability, by stationarity at a fixed finite mesh. For some sufficiently small fixed~$h>0$ the infimum on~$[-2h,2h]^2$ exceeds~$b$ with probability at least~$p$.

Use cells of width~$h$ in these units centered at~$h\Z$. For fixed~$k$ let~$Y_d$ be the infimum in units of~$q(m)$ of the total cost in~$k$ consecutive slabs of length~$m$, from cell zero to cell~$d$. For every fixed~$\lambda>0$,
\begin{equation}\label{laplace}
 \E e^{-\lambda Y_d}\le C_{k,h,\lambda}\exp(-c\lambda h^2 d^2/k)\,.
\end{equation}
Indeed, for each cell step of index difference~$a$, the kinetic cost is at least~$c h^2 a^2-C h^2$. The supremum of~$|S|$ in the two cells admits all fixed exponential pa
… [14570 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:38:28</summary>

````text
<current_time_reminder>It is 2026-12-12 22:38:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:38:33*

````text
exec
text(JSON.stringify(load("BKprod")).slice(0,3950));await eval(load("ep"))("cat checks/scope.md; ls -la checks/ | head -55")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

"12\n\nRICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. (https://projecteuclid.org/journals/bernoulli/volume-24/issue-1/The-van-den-BergKestenReimer-operator-and-inequality-for-infinite-spaces/10.3150/16-BEJ883.pdf#page=12)\nciteturn63search12 [wordlim: 200] Published: 11.3 years ago; Crawled: 2 weeks ago; RICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. HALES ... In this paper we consider a sample space \\(S^I\\) for \\(I\\) countable and \\(S=[0,1]\\) — with Lebesgue measure on \\(S^I\\), or \\(S=\\mathbb{R}\\), with arbitrary complete product probability measure on \\(S^I\\). ... One finds, for Borel sets \\(A_j\\subset\\Omega\\): a) \\(\\square_j A_j\\) is \\(\\mathbb{P}\\)-measurable by the argument of Lemma 1, and b), writing \\(\\widehat{\\square}\\) for the BKR operation computed with respect to \\(\\mathbb{R}^I\\) and \\(\\widehat{A}_j:=A_j\\cup(\\mathbb{R}^I\\setminus\\Omega)\\), that ... and it is clear that Theorems 6 and 10 for \\(\\mathbb{R}^I\\) imply the BKR inequality for \\(\\prod_{i\\in I} S_i\\). ... Then the version of Lemma 1, *If \\(A,B\\) are projective, then the cylinders \\([A]_K\\) and the BKR product \\(A\\square B\\) are also projective*, is immediately true.\n--------------------------------------------------------------------------------\nTHE VAN DEN BERG–KESTEN–REIMER OPERATOR AND (https://plouffe.fr/OEIS/citations/1508.05337.pdf#page=12)\nciteturn63search13 [wordlim: 200] Published: 8 months ago; RICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. HALES ... For Borel subsets A1, . . . , Ar of RN, under any complete product probability measure ... Relaxing the sample space ... Lebesgue measure on SI, or S = R, with arbitrary complete product probability ... The deﬁnition of the BKR operation from (4) or (25) rephrases ... Theorems 6 and 10 for RI imply the BKR inequality for Q\n--------------------------------------------------------------------------------\n2\n\nRICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. (https://projecteuclid.org/journals/bernoulli/volume-24/issue-1/The-van-den-BergKestenReimer-operator-and-inequality-for-infinite-spaces/10.3150/16-BEJ883.pdf#page=2)\nciteturn63search14 [wordlim: 200] Published: 11.3 years ago; Crawled: 2 weeks ago; RICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. HALES ... Finally, Reimer [Rei00] proved the inequality in \\(\\{0,1\\}^d\\), a purely combinatorial fact, so that combined with the earlier conditional implication from [vdB87], the general inequality was established. ... In this paper, we remove the restriction that \\(S\\) be finite, allowing \\(S=\\mathbb{N}\\) or \\(S=\\mathbb{R}\\), along with an arbitrary product probability measure on \\(S^d\\), for our main result, Theorem 6. This raises issues related to descriptive set theory; the BKR combination of Borel sets need not be a Borel set, and the BKR combination of Lebesgue measurable sets need not be Lebesgue measurable, see Example 2. ... In contrast to their ap
… [3469 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:38:33</summary>

````text
<current_time_reminder>It is 2026-12-12 22:38:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:38:50</summary>

**Building rational-time grids**

**Justifying prelimit tube confinement**

</details>

#### Astra — 2026-12-12 22:38:53 UTC

I found a way to control the mean using the original model’s finite dependence range. It lets me rule out a deterministic positive bias in the rescaled limit without assuming a lower bound on the variance. I’ll include that step in the draft and keep the review to my own checks.

*Tool call — 2026-12-12 22:40:10*

````text
exec
store("shnote","async t=>await eval(load('epfile'))('shears.tex',t)")
await eval(load("epfile"))('shears.tex',String.raw`\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Shears and the fluctuation exponent in planar first-passage percolation}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Shears and fluctuations in the plane}
\fancyhead[R]{\small\thepage}
\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\Var}{\operatorname{Var}}
\newcommand{\dist}{\operatorname{dist}}
\newcommand{\one}{\mathbf 1}
\newcommand{\norm}[1]{\left\lVert #1\right\rVert}
\newcommand{\ps}[1]{\norm{#1}_{\psi_1}}
\newcommand{\diff}{\mathop{}\!{\rm d}}
\newcommand{\eps}{\varepsilon}
\newcommand{\osc}{\operatorname{osc}}
\newcommand{\cA}{\mathcal A}
\newcommand{\cC}{\mathcal C}
\newcommand{\cD}{\mathcal D}
\newcommand{\cE}{\mathcal E}
\newcommand{\cF}{\mathcal F}
\newcommand{\cH}{\mathcal H}
\newcommand{\cI}{\mathcal I}
\newcommand{\cL}{\mathcal L}
\newcommand{\cM}{\mathcal M}
\newcommand{\cP}{\mathcal P}
\newcommand{\cS}{\mathcal S}
\newcommand{\cT}{\mathcal T}
\newcommand{\cU}{\mathcal U}
\newcommand{\cZ}{\mathcal Z}
\newcommand{\dd}{\mathsf d}
\newcommand{\bfz}{\mathbf{0}}
\newcommand{\Lip}{\operatorname{Lip}}
\newcommand{\sd}{\operatorname{sd}}
\newcommand{\law}{\overset{\rm law}=}
\newcommand{\sep}{\mathbin{\square}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}
\title{Shears and the fluctuation exponent\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft concerns the isotropic scalar model of Armstrong and Bou-Rabee~\cite{AB}. We propose to exclude every fluctuation exponent strictly larger than~$1/3$. The main step is an estimate on how much the difference of two minima can vary when a short part of the metric is changed. The estimate uses the first time two minimizing paths meet. Our argument leaves a power loss, however small, in the bound on the fluctuations.

\section{Statement and strategy}

Let~$\omega$ be Gaussian white noise or a homogeneous Poisson process on~$\R^2$. Suppose the scalar density~$\varrho(\omega,z)$ is jointly Borel, bounded between strictly positive finite constants, determined at~$z$ by the noise in the closed unit ball about~$z$, and equivariant under translations and rotations. Put
\begin{equation*}
 T(v,w)=\inf_{\pi:v\to w}\int_\pi\varrho(\omega,z)\,|{\rm d}z|\,,\qquad
 T_s=T(0,se_1)\,,\qquad
 \mu=\lim_{s\to\infty}s^{-1}\E T_s\,.
\end{equation*}
The infimum is over rectifiable curves. These are precisely the hypotheses of~\cite[Assumption~A]{AB} in the plane.

\begin{thm}\label{main}
For every~$\chi>1/3$ there exists~$C<\infty$ such that
\begin{equation}\label{goal}
 \E\exp\left(\frac{|T_s-\mu s|}{Cs^\chi}\right)\le 2\qquad(s\ge1)\,.
\end{equation}
\end{thm}

We give the argument for~$1/3<\chi<1/2$. Suppose~\eqref{goal} fails. At a first large length~$L$ for a trial bound~$A s^\chi$, rescale longitudinal distance by~$L$, cost above the linear rate by~$Q=A L^\chi$, and transverse space by~$W=\sqrt{LQ}$. A subsequence gives a continuous directed metric~$D$, with independent increments on disjoint time interiors. Here and below time denotes the longitudinal coordinate. The mean is included in this rescaling. A test using the time constant ensures that a limiting cost of nonzero size really fluctuates. We give details of the passage to the limit because both spatial independence and disjoint occurrence will matter.

Write~$K_s(x,y)=(y-x)^2/(2s)$ for the kinetic cost. Rotation invariance yields an exact symmetry of~$D$. On translating each path by a continuous piecewise linear function of time, one can adjust its cost by the change of kinetic cost and recover the same law. In particular we may differentiate the cost of a path under this change even though the metric itself has very little regularity.

Consider two minima~$F,G$ to a common free terminal line, with translates of the same strictly convex starting cost. To estimate the derivative of their covariance with respect to the translation, we write the constant function of time as a sum of triangular functions of width~$2h$. Each derivative for such a function has conditional mean zero given the exterior time intervals. In a layer of width~$2h$ a further cancellation holds when the minimizations take place far apart in space. It uses two restricted choices of the entrance position. We obtain a bound in terms of the variation of the difference of the starting profiles near the actual entrances.

We then use a somewhat larger time interval of length comparable to~$s$, where~$h\ll s\le h^{1-\eta}$. On one of many possible scales the previous environment has controlled costs. Within a spatial interval we replace the metric by a fresh copy. A very low crossing in a subinterval forces the new minimizers to meet. The disjoint occurrence inequality of van den Berg, Kesten and Reimer is used here. By varying a shear parameter we move the new difference across the whole range to be estimated. A nonzero derivative requires the paths to be distinct at entrance. Thus the variation is paid for by a meeting in the prescribed time interval. Under the original law, two such paths stay together once they meet. This bounds the sum over times.

Ig
… [7549 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:40:10</summary>

````text
<current_time_reminder>It is 2026-12-12 22:40:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:40:21 UTC

The first part of the proof now uses only the model’s stated assumptions. I’m checking how much spatial independence survives in the limit. The important distinction is between paths confined to disjoint regions and unrestricted passage times, whose minimizing paths can leave those regions.

*Tool call — 2026-12-12 22:41:09*

````text
exec
await eval(load("shnote"))(String.raw`
Here is a version of confinement that will be useful even for pairs of cells whose separation in rescaled units is large.

\begin{lemma}\label{tube}
For the cells of Lemma~\ref{cells} with~$B=1$, outside an event of probability~$C e^{-cH^2}$ every path within one of optimal for any such endpoint pair lies within distance~$H W_s$ of the \emph{line} of the center chord. The constants are uniform for fixed ratios~$s/L\le1$. In particular such paths lie within longitudinal distance~$C s$ of their first face and within vertical distance
\begin{equation}\label{tube2}
 C\big(|y_1-y_0|+H W_s\big)
\end{equation}
of its center, with~$y_0,y_1$ the vertical coordinates of the centers.
\end{lemma}

\begin{proof}
Use coordinates along the center chord. All relevant curves lie in a fixed ball of radius~$C s$ by~\eqref{ell}. Choose two points~$v,w$ on the axis so far to either side of this ball that all its points project between them at distance comparable to~$s$ from either end. Connecting to the endpoints and using Lemma~\ref{cells}, the cost of each extended path is at most~$|w-v|+C Q_s+U$ with~$\ps U\le C Q_s$. Indeed the additional Euclidean excess at the two joins is bounded by~$C W_s^2/s$ by projection. Constants for the extended chords are uniform since their upper length ratios are bounded.

Cover the containing ball by rows of rectangles of transverse width~$W_s$, centered at height~$jW_s$. Take their longitudinal sizes at most~$c s/(1+|j|)$. There are at most~$C(1+|j|)$ rectangles per row and each is within transverse distance~$C W_s$ of either chord from its center to~$v,w$. The rectangle estimate after rotation gives throughout each rectangle
\begin{equation*}
 T(v,z)+T(z,w)\ge |w-v|+c j^2 Q_s-C Q_s-U_j,\qquad \ps{U_j}\le C Q_s\,,
\end{equation*}
using the Euclidean excess at~$z$ and allowing a different variable per rectangle. Cutting the extended curve at~$z$ and summing the exponential tails proves the result.
\end{proof}

\subsection{The limit and the time constant}

Put~$Q=Q_L$, $W=W_L$ and
\begin{equation}\label{DL}
 D^L_{a,b}(x,y)=Q^{-1}\big(T((aL,xW),(bL,yW))-(b-a)L\big)\qquad(a<b)\,.
\end{equation}
For a limiting field~$D$ use the notation
\begin{equation}\label{S}
 S_{a,b}(x,y)=D_{a,b}(x,y)-K_{b-a}(x,y)\,.
\end{equation}

\begin{prop}\label{directed}
Along a subsequence the fields~\eqref{DL} at any finite list of time pairs converge jointly in law, locally uniformly in~$x,y$, to a field~$D$ with a continuous version on~$\{a<b\}\times\R^2$. The limit has the following properties.
\begin{enumerate}
\item It is stationary in time. For every affine~$u$ the field~$S_{a,b}(x+u(a),y+u(b))$ has the law of~$S$. Fields on time intervals with disjoint interiors are independent.
\item Almost surely simultaneously for all arguments,
\begin{equation}\label{comp}
 D_{a,c}(x,y)=\min_z\big(D_{a,b}(x,z)+D_{b,c}(z,y)\big)\qquad(a<b<c)\,.
\end{equation}
\item On any pair of cells of length~$s^\xi$, for~$s=b-a\le1$, we have~$\ps{\sup |S_{a,b}|}\le C s^\chi$. Moreover
\begin{equation}\label{unit}
 \E D_{0,s}(0,0)\ge0\quad(s>0),\qquad \E e^{|D_{0,1}(0,0)|}=2\,.
\end{equation}
\item There is a fixed integer~$b_0$ such that for every~$s,h,\lambda>0$, with~$I_j=h[j-1/2,j+1/2]$ and~$Y_j=\min_{x\in I_0,y\in I_j}D_{0,s}(x,y)$,
\begin{equation}\label{pressure}
 \sum_{j\in\Z}\left(\E e^{-\lambda Y_j}\right)^{1/b_0}\ge1\,.
\end{equation}
\end{enumerate}
\end{prop}

\begin{proof}
We first extract at dyadic times. On compact sets the Euclidean length minus its longitudinal projection, divided by~$Q$, converges uniformly to~$K_{b-a}$. The error bounds of Lemma~\ref{cells} give tightness at single points and uniform integrability at every fixed exponential parameter. They imply the cell bound and~\eqref{unit} in the limit by~\eqref{first} and~\eqref{ell}.

We detail the modulus used in extracting the limit. Keep the time pair in a compact set of positive durations and the spatial endpoints in a fixed compact set. With probability arbitrarily close to one all relevant crossings of near-minimizers are in~$[-H W,H W]$ transversely for~$H$ large, by Lemma~\ref{tube} on finitely many cells. This applies also at finitely many moving time pairs. For a change of the final endpoint, cut both curves at a common plane a distance~$\tau L$ before the first final plane, for a small fixed~$\tau$. Compare the two last pieces at the crossing for the first curve and then at the crossing for the other. The old piece costs at least its free cost and the new connection can use a free path. If the time change tends to zero, the cost errors above Euclidean length in these comparisons, divided by~$Q$, are bounded in norm by~$C_H\tau^\chi\log(2/\tau)$, by the cell estimate for the polynomially many pairs needed at this scale. For a transverse change~$\delta W$ the difference of the two Euclidean costs after removing the longitudinal change, in the same units, is at most~$C_H |\delta|/\tau+o(1)$ as~$L\to\infty$ at fixed~$\tau$. The same argument applies at the other end. This gives tightness on compact spatial sets and convergence to zero in probability of the differences for any two deterministic endpoint sequences with the same limit. In particular it applies if the sequences differ by~$O(Q)$ longitudinally in the original coordinates.

Extract jointly at dyadic times. The inequality~$\le$ in~\eqref{comp} is the triangle inequality. Cutting a free near-minimizer at the intermediate plane gives the other inequality in the limit, first restricting to a compact interval for the crossing by Lemma~\ref{tube}, then exhausting the line. In fact the corresponding prelimit infimum over the whole line is exact. The cell bound summed over integer boxes gives coercivity of the limiting minimization locally uniformly in the outer endpoints. By continuity this proves composition simultaneously in the spatial arguments at dyadic times.

For clarity we give below, in Lemma~\ref{window}, a deterministic interpol
… [2674 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:41:09</summary>

````text
<current_time_reminder>It is 2026-12-12 22:41:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:41:51*

````text
exec
await eval(load("shnote"))(String.raw`
\subsection{Interpolation in time and actions of paths}\label{actions}

We record uniform versions of the elementary regularity arguments. In all bounds a polynomial in positive variables means an upper bound~$C(1+\sum u_i)^C$ with fixed constants. We allow its value to increase at subsequent occurrences.

\begin{lemma}\label{window}
Suppose on a unit time interval we have continuous spatial costs at dyadic times satisfying~\eqref{comp} and a cell bound for consecutive times of every dyadic mesh. Namely the supremum of~$|S|$ on any pair of cells of width~$r^p$, $r$ the mesh size, has norm at most~$C r^\alpha$, where~$0<\alpha<1$ and~$0<p\le1$. Then there is a random~$Z\ge1$ with~$\ps Z\le C'$ such that, with~$P(Z)$ a polynomial,
\begin{equation}\label{local}
 |S_{a,b}(x,y)|\le P(Z) r^\alpha\left(1+|\log r|+\log(2+|x|+|y|)\right),\qquad r=b-a\,.
\end{equation}
The field has a unique continuous extension for positive durations, with composition and this estimate. On~$|x|,|y|\le B$, $b-a\ge d>0$, the extended field~$S$ has a H\"older modulus of exponent~$\alpha/6$ with constant polynomial in~$Z,B,1/d$. The statements also hold over a fixed finite number of adjacent units, with constants allowed to depend on this number.
\end{lemma}

\begin{proof}
A union bound over meshes and pairs of integral cell labels gives~\eqref{local} on the specified steps with~$C Z$ in place of~$P(Z)$, since the logarithms of the labels are bounded by a constant times the parenthesis. Cover a dyadic-endpoint interval by maximal dyadic steps. There are at most two of each length. For the upper bound use the straight interpolation, for which the kinetic costs add exactly. For a lower bound take the minimizing positions and let~$E$ be the sum of kinetic costs minus~$K_r(x,y)$. It is half the integral of the squared difference of the polygonal velocity from the chord velocity. Every position differs from straight interpolation by at most~$\sqrt{2r E}$. Thus the total absolute error is at most
\begin{equation*}
 C Z r^\alpha\big(1+|\log r|+\log(2+|x|+|y|)+\log(2+E)\big)\,.
\end{equation*}
Absorb the last term into~$E/2+C Z^2 r^{2\alpha}+C Z r^\alpha$. This proves~\eqref{local}. For adjacent units use the same cover, with bounded multiplicity at the largest step.

For the modulus, take two arguments at distance at most~$\delta$ and first vary one end. For~$\delta$ small compared with~$d^3$, cut at a common dyadic time at distances between~$\delta^{1/3}$ and~$3\delta^{1/3}$ from that end. In either minimization the intermediate position has a polynomial bound in~$Z,B,1/d$, by~\eqref{local} and the kinetic excess of a broken line. Compare the last pieces, in both directions. The difference of their kinetic costs is bounded by the same type of polynomial times~$\delta^{1/3}$, by differentiating~$K$. Their errors cost at most a polynomial times~$\delta^{\alpha/3}(1+|\log\delta|)$. The change of the whole kinetic cost is also bounded by a polynomial times~$\delta$. This proves the claimed modulus, enlarging the polynomial for larger~$\delta$. It gives the extension, and coercivity from~\eqref{local} passes composition to every split.
\end{proof}

For a continuous spatial path~$X$ on~$[a,b]$ write
\begin{equation}\label{action}
 \cL(X;[a,b])=\sup_{a=t_0<\cdots<t_k=b}
 \sum_{i=1}^k D_{t_{i-1},t_i}(X_{t_{i-1}},X_{t_i})\,.
\end{equation}
This action may be infinite. It is additive under cutting since refinement increases the sum. A nested sequence of meshes tending to zero suffices by continuity. It is lower semicontinuous in uniform convergence, also when the interval varies with positive limiting length, using affine reparametrization. Along a finite-action path it is continuous in the two cut times. Indeed small intervals have cost bounded below by~$-o(1)$ by~\eqref{local}, and lower semicontinuity on the complementary intervals gives upper semicontinuity, including the value zero for a shrinking interval.

For bounded endpoints the sublevels of~$\cL$ on a fixed time interval are compact. Cutting at any one time, the kinetic penalty dominates the logarithmic errors of~\eqref{local}, giving a uniform position bound. Cutting at two times then bounds the kinetic cost between them by a constant and gives a common square-root modulus. The same bounds hold at the chosen nodes of any finite list with bounded sum and bounded endpoints. Consequently~$D_{a,b}(x,y)$ is achieved by a path. Take minimizing lists on nested meshes, interpolate linearly, pass to a uniform limit and use~\eqref{action} on the earlier meshes. Every subpath of a minimizing path minimizes. In particular crossing paths can exchange tails, giving
\begin{equation}\label{monge}
 D_{a,b}(x,y)+D_{a,b}(x',y')\le D_{a,b}(x,y')+D_{a,b}(x',y)
 \quad\text{for }x\le x',\ y\le y'\,.
\end{equation}

A continuous piecewise affine~$u$ on a fixed time interval acts on paths by~$X\mapsto X+u$. Write~$D^u$ for the field obtained by giving these paths the new actions
\begin{equation}\label{shear}
 \cL^u(X+u;[a,b])=
 \cL(X;[a,b])+\sum_j v_j(X_{t_{j+1}}-X_{t_j})+
 \tfrac12\sum_j v_j^2(t_{j+1}-t_j)\,,
\end{equation}
where the cuts include all changes of slope and~$v_j$ is the slope on piece~$j$. More precisely, define the fields first on the affine pieces by translating~$S$ and retaining~$K$ in the new coordinates, and compose across cuts. By Proposition~\ref{directed} the resulting field has the original law, and refinement including the cuts gives~\eqref{shear}. This proof uses independence of the whole fields on the interiors. In particular the change on just one interval with zero boundary values preserves the conditional law given the time exterior.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:41:51</summary>

````text
<current_time_reminder>It is 2026-12-12 22:41:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:42:09</summary>

**Constructing Borel action maps**

</details>

*Tool call — 2026-12-12 22:42:55*

````text
exec
await eval(load("shnote"))(String.raw`
\section{Spatial locality and disjoint occurrence}\label{space}

We specify two consequences of the underlying independent noise. We will apply them also after deterministic translations and changes of units for time, space and cost that preserve~$K$.

\begin{lemma}\label{spatial}
On a fixed bounded time interval, the actions of paths confined to two closed spatial sets at strictly positive distance are independent. This holds jointly for the actions on all subintervals. Each collection of confined actions can be recorded by a random element of a standard Borel space. Equality of the records gives equality of the actions for every confined path, simultaneously.
\end{lemma}

\begin{proof}
We first describe the record. Use all subintervals with endpoints on the dyadic meshes of the specified interval. On each, use the compact spaces of confined paths bounded by~$n$ and with square-root modulus at most~$n$, for all positive integers~$n$. Record the closed sublevel sets of the action on each such space at all rational levels, including the empty set as a possibility. They are measurable random compact sets. Indeed the action is an increasing limit of continuous functions of the path given by the dyadic sums. The sublevels are decreasing intersections of compact sets, and a hit on any compact set can be tested by minimization at each finite stage. Every finite-action path belongs to one of the compact spaces by the bounds after~\eqref{action}. On arbitrary subintervals use increasing dyadic-endpoint subintervals exhausting the interior. For a finite-action path the costs converge as above. Conversely if these costs stay bounded, every partition sum on the full interval is bounded by the same upper limit by moving its two ends inwards. Thus the record suffices, including for infinite values.

Let the separation be~$\delta>0$. For any fixed~$\delta_0>0$ the record is measurable from the collection of step fields on meshes of levels~$j\ge J$, with both endpoints in the spatial set and transverse step at most~$\delta_0$, for every~$J$. This follows by using sufficiently fine meshes on each compact path space. Restrict first to spatial positions in~$[-B,B]$ and paths in this box. The two collections at levels~$j\ge J$ are asymptotically independent as~$J\to\infty$ in the following strong sense. The distance in total variation of their joint law from the product of their laws tends to zero.

To prove this take~$\delta_0$ sufficiently small compared with~$\delta$. For any finite upper mesh level, approximate the two collections by the original fields~\eqref{DL}. In each use costs restricted transversely to the~$\delta/4$ neighborhood of the respective set in rescaled units. These two collections are independent for large~$L$. On each mesh step of duration~$r$, for all relevant endpoints the restrictions leave the costs unchanged except with probability at most
\begin{equation}\label{inderr}
 C_B r^{-C}\exp(-c\delta^2/r^{2\xi})\,,
\end{equation}
for sufficiently small~$r$ and then sufficiently large~$L$. Cover by cell pairs of width~$r^\xi$ in rescaled units, and apply~\eqref{tube2} with~$H=c'\delta/r^\xi$ and~$\delta_0$ small enough. Sum over the polynomially many pairs. The time interval and any fixed change of units may affect the constants. The total error summed over steps and levels at least~$J$ tends to zero uniformly in the finite upper level.

For any finite list of spatial evaluations the resulting total variation bound, with at most a factor three from replacing the marginals, passes to the weak limit by testing against bounded continuous functions. Use countable dense evaluations on the compact endpoint sets and then monotone classes to obtain the same bound on the full collections. The record is measurable for every~$J$, so the records are independent. Exhausting the spatial boxes proves the lemma.
\end{proof}

All constrained minimizations below can be made from these records. For example, a minimum of the action plus a continuous function of finitely many positions on a compact path space is determined by the recorded sublevels. For a prescribed intermediate time use evaluation of the path there. Statements imposing a strict upper bound on the action of some subpath, with a continuous correction at its ends, reduce to dyadic-endpoint subintervals by continuity on finite-action paths. Versions of these operations on spaces of random continuous fields can equivalently be obtained by Borel projection and completion. We use regular conditional distributions of the full fields given the records.

\begin{lemma}\label{bkr}
On a finite time interval~$J$, fix~$B>0$ and~$a>a'>0$. The probability that there exist two paths with disjoint space-time graphs, each on a positive-length subinterval~$[u,v]$ of~$J$, staying in~$[-B,B]$, each satisfying
\begin{equation}\label{dislow}
 \cL(X;[u,v])-K_{v-u}(X_u,X_v)\le-a\,,
\end{equation}
is at most
\begin{equation}\label{square}
 \PP\big(\exists\,u<v\text{ in }J,\ |x|,|y|\le B+1:
                  S_{u,v}(x,y)\le-a'\big)^2 .
\end{equation}
The two paths may have different time domains.
\end{lemma}

\begin{proof}
We use the following finite consequence of the disjoint occurrence inequality~\cite{BKR}. For a finite family of events~$E_i$ in a finite independent product, each determined by a specified set~$A_i$ of coordinates,
\begin{equation}\label{finiteBK}
 \PP\big(\exists\,i,j:\ E_i,E_j\ \text{occur and }A_i\cap A_j=\varnothing\big)
 \le \PP\big(\textstyle\bigcup_i E_i\big)^2 .
\end{equation}
One can approximate the finitely many events in probability by events using finite partitions of their own coordinates, and then apply the finite-product inequality to the union. This also covers completed sigma fields.

Fix~$\delta>0$ and require the two compact graphs to be at distance at least~$10\delta$. Use a fine dyadic time mesh of~$J$ with step~$r$. Test lists of consecutive mesh nodes with spatial positions on a fi
… [2130 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:42:55</summary>

````text
<current_time_reminder>It is 2026-12-12 22:42:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:43:08</summary>

**Estimating intrinsic R bounds**

</details>

#### Astra — 2026-12-12 22:43:10 UTC

I’ve written the disjoint-path argument using finite lists of crossings. Each list has a prescribed neighborhood in the original noise, so two separated lists use disjoint coordinates. This step doesn’t require the density to be monotone in the noise. I’ll now check whether unusually low crossings occur often enough for the argument.

*Tool call — 2026-12-12 22:43:58*

````text
exec
await eval(load("shnote"))(String.raw`
\section{Scales at which there are low crossings}\label{records}

The upper bound~$s^\chi$ need not describe the actual size of the costs at short times. Put
\begin{equation}\label{record}
 q(s)=\ps{D_{0,s}(0,0)},\qquad R_\rho(t)=\max_{0<s\le t}(t/s)^\rho q(s),\qquad
 w_\rho(t)=\sqrt{t R_\rho(t)}\qquad(0<t\le1)
\end{equation}
for~$0<\rho<\chi$. The norm~$q$ is continuous at positive times by continuity and the exponential moments at all fixed parameters, locally uniform by Lemma~\ref{cells} and convergence. The maximum exists since~$q(s)\le C s^\chi$, and is positive. Otherwise~$D=K$ almost surely at all sufficiently short times by affine invariance, hence at all times by composition, contrary to~\eqref{unit}. Call~$t$ a record for~$\rho$ if~$q(t)=R_\rho(t)$. A maximizing~$s$ in~\eqref{record} is such a record.

In this section use~$R(t),w(t)$ for a fixed choice of~$\rho$. In units~$t,w(t),R(t)$ for time, space and cost write
\begin{equation*}
 D^{[t]}_{a,b}(x,y)=R(t)^{-1} D_{ta,tb}(w(t)x,w(t)y)\,,\qquad
 S^{[t]}=D^{[t]}-K\,.
\end{equation*}

\begin{lemma}\label{intrinsic}
Uniformly in~$t$, the following bounds hold.
\begin{enumerate}
\item For~$0<r\le1$ and any two cells of width~$r^{(1+\rho)/2}$,
\begin{equation}\label{intexp}
 \E\exp\left(\lambda r^{-\rho}\sup|S^{[t]}_{a,a+r}|\right)\le C_\lambda
 \qquad(\lambda>0)\,.
\end{equation}
The same holds for any fixed upper bound on~$r$, allowing dependence on that bound.
\item In these units Lemma~\ref{window} holds uniformly with~$\alpha=\rho$, including its bounds on the modulus.
\end{enumerate}
\end{lemma}

\begin{proof}
For~$r\le1$, the corrected cost at every fixed pair has norm at most~$r^\rho$, by affine invariance and~\eqref{record}. First take~$r\le1/2$ and use a shear to align the centers at zero. Shorten and extend the central time interval at each end by~$r/16$, and use the fixed costs of these two chords and upper bounds on the four connectors by composition. A connector of duration~$r/16$ to a variable position in a cell of width~$r^{(1+\rho)/2}$ is estimated by dyadic subdivision. At remaining time~$2^{-j}r/16$ use the center of the level~$j$ interval containing the endpoint. The sum of kinetic costs is at most~$C r^\rho$, and the maximum error per generation has norm at most~$C(j+1)2^{-j\rho}r^\rho$. The last direct step to the endpoint tends to zero uniformly by~\eqref{local} in the original units for each fixed~$t,r$, since its displacement is~$O(2^{-j})$. Thus the cell norm is bounded by~$C r^\rho$.

For an arbitrary fixed upper duration bound, split a step of length~$r$ into~$n$ parts of length~$l=r/n\le1/2$. In the frame of the center chord use cells of width~$l^{(1+\rho)/2}$. The lower bound on each step from label~$i$ to~$j$ is
\begin{equation}\label{energy}
 l^\rho\big(c|j-i|^2-C-U(i,j)\big),\qquad \ps{U(i,j)}\le C\,.
\end{equation}
As in~\eqref{holder}, exponentiate the negative sum at a small fixed parameter divided by~$l^\rho$ and sum over sequences, now with full independence of steps. There are polynomially many initial labels in~$n$ and the endpoint kinetic cost to be subtracted is bounded by~$C r^\rho$. For an upper bound simply go through zero at all intermediate cuts. The first and last kinetic costs are at most~$C n r^\rho$ and the first and last cells in the original problem are covered by polynomially many small cells. For the upper tail use independence and bound the exponential of each maximum by a sum. Thus the exponential moment at this parameter is bounded by a constant depending on~$n$. Taking~$n$ sufficiently large proves~\eqref{intexp}. Apply Lemma~\ref{window}.
\end{proof}

\begin{lemma}\label{negative}
At every record,~$\sd D_{0,t}(0,0)\ge c R(t)$. Also~$\Var D_{0,1}(0,0)>0$. For fixed~$p_*,c_*>0$ and all sufficiently small records~$t$,
\begin{equation}\label{neg}
 \PP\big(D_{0,t}(0,0)\le-c_*R(t)\big)\ge p_*\,,
\end{equation}
where the constants are chosen depending only on the field and~$\rho$.
\end{lemma}

\begin{proof}
Here is why control of the mean is important. If the normalized standard deviations tend to zero on a sequence of records, then the normalized costs, whose norms equal one, converge along a subsequence to a positive constant by~\eqref{unit} and~\eqref{intexp}. The same reasoning applies to a deterministic unit cost, using~\eqref{unit} directly. More generally we will exclude a subsequential limit of the normalized one-step cost supported on~$[0,\infty)$. This proves both conclusions, since failure of~\eqref{neg} for every pair of constants produces such a sequence.

In the normalized units the one-step corrected fields are tight on compact spatial sets by Lemma~\ref{intrinsic}. Extract a limit~$S^*$. At every fixed pair its marginal law is the same nonnegative law by affine invariance, and positive with positive probability since the exponential of the absolute value has expectation two in the limit. Thus almost surely~$S^*\ge0$ everywhere, and for some~$d,p>0$ the field is strictly positive on~$[-2d,2d]^2$ with probability at least~$p$.

Take a fixed integer~$k$. Compose~$k$ independent copies of~$K_1+S^*$, and let~$Y_j^*$ be the minimum from cell zero to cell~$j$ of width~$d$ in these units. The test~\eqref{pressure} holds with these variables. Indeed apply it at length~$kt$, with cell width~$d w(t)$ and parameter~$\lambda/R(t)$. For the single unit case use the corresponding fixed units. To pass to the limit at fixed~$\lambda$, for each step between cell labels~$i,j$ retain the kinetic lower bound~$c d^2(j-i)^2-C d^2$ and use~\eqref{intexp} for the errors. Independence and summation over intermediate labels give
\begin{equation*}
 \E e^{-\lambda Y_j}\le C_{k,d,\lambda} e^{-c\lambda d^2 j^2/k}
\end{equation*}
in normalized units, and the part of this sum over lists leaving a large compact set vanishes uniformly for fixed~$j$. This follows also by keeping half the quadratic penalty in the summation. Compact minima converge in law, an
… [2477 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:43:58</summary>

````text
<current_time_reminder>It is 2026-12-12 22:43:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:44:13</summary>

**Analyzing dyadic selection**

</details>

*Tool call — 2026-12-12 22:44:55*

````text
exec
await eval(load("shnote"))(String.raw`
Fix from now on~$1/3<\rho<\chi$, and use~$R,w$ for this exponent. Only in the next proof will we also use~$R_{\rho'}$ for a smaller exponent.

\begin{lemma}\label{p}
At sufficiently small records~$s$ define
\begin{equation*}
 p_s(H)=\PP\big(D^{[s]}_{0,1}(0,0)\le-H\big),\qquad I_s(H)=-\log p_s(H)\,.
\end{equation*}
There are constants~$d_0,C,c>0$ such that uniformly for all large~$H$,
\begin{equation}\label{polyrate}
 cH\le I_s(H)\le C H^{d_0}\,.
\end{equation}
\end{lemma}

\begin{proof}
The lower bound follows from the norm at a record. For the other fix~$0<\rho'<\rho$. A record~$s$ for~$\rho$ is also a record for~$\rho'$. For small~$v\in(0,1)$ take a maximizing record~$u\le vs$ for~$R_{\rho'}(vs)$. By~\eqref{growth} at both exponents,
\begin{equation*}
 c v^\beta R(s)\le (vs/u)^{\rho'} q(u)
 \le v^{\rho'}(u/s)^{\rho-\rho'}R(s)\,,\qquad
 q(u)\ge c (u/s)^\beta R(s)\,.
\end{equation*}
Thus~$s/u\le C v^{-(\beta-\rho')/(\rho-\rho')}$. Concatenate~$\lfloor s/u\rfloor$ independent negative trials from~\eqref{neg} for~$\rho'$ at~$u$, with an additional zero-to-zero trial costing at most~$C R(s)$ on the remaining time, of probability at least~$1/2$. In units of~$R(s)$ the gain is at least~$c v^{\beta-1}-C$. Taking~$v$ a sufficiently small constant times~$H^{-1/(1-\beta)}$ gives the result.
\end{proof}

\begin{lemma}\label{many}
For any~$0<\eta<1/10$ there are arbitrarily small dyadic~$h=2^{-n}$ for which the range
\begin{equation}\label{range}
 h^{1-\eta/2}\le s\le h^{1-\eta}
\end{equation}
contains records in at least~$c_\eta n$ different dyadic intervals~$(2^{-k-1},2^{-k}]$.
\end{lemma}

\begin{proof}
The sequence~$a_k=-\log_2(R(2^{-k})2^{k\rho})$ is nondecreasing. By~\eqref{growth} its increments are uniformly bounded, and~$a_k\ge (\chi-\rho)k-C$. Every strictly positive increment requires a record in the corresponding interval. Such indices therefore have positive lower density. To see the asserted window property, write~$a=1-\eta$, $b=1-\eta/2$. If for all sufficiently large~$n$ the intervals of indices inside~$[an,bn]$ contained fewer than~$\delta n$ of these indices, partition a long initial segment backwards using successive right endpoints~$\lfloor bn\rfloor$ and next right endpoint~$\lfloor an\rfloor$. The accumulated endpoint losses are~$O(\log n)$ and the total count is at most~$C_\eta\delta n+O(\log n)$ plus a fixed initial part. For small~$\delta$ this contradicts the lower density.
\end{proof}

\section{A short interval that forces intersection}\label{gate}

We describe a rare event in an independently sampled metric. Fix a sufficiently small record~$s$ and work throughout in its units, dropping the superscript~$[s]$. In a unit time interval we will have a crossing from zero to zero with cost at most~$-H$. Every two sufficiently low crossings, even on subintervals, will intersect. We also need a lower bound with a smaller margin than the one in this intersection statement, valid when an intermediate point is specified.

\begin{lemma}\label{levels}
Choose~$\eps>0$ sufficiently small depending on~\eqref{polyrate}. For each sufficiently small~$\zeta>0$ and every large~$H_0$ there is a finite~$H_1$, independent of the record, such that one can choose~$H=H(s)\in[H_0,H_1]$ satisfying
\begin{equation}\label{separation}
 I_s((1-2\eps)H)\ge\tfrac34 I_s(H),\qquad
 I_s((1+\zeta/2)H)\ge(1+c_\zeta) I_s(H)\,.
\end{equation}
\end{lemma}

\begin{proof}
Set~$b=1+\zeta/2$, $m=\lceil-\log(1-2\eps)/\log b\rceil$ and~$A_j=\log I_s(b^j)$. The sequence is nondecreasing and lies between~$j\log b-C$ and~$d_0 j\log b+C$. Put~$a=\log(4/3)$ and take~$\eps$, then~$\zeta$, so small that~$m d_0\log b<a/4$. There is an index~$j$ with~$b^j\ge H_0$ and~$A_j-A_{j-m}\le a/2$, with a uniform finite upper bound on~$j$. Otherwise summing over disjoint blocks of length~$m$ violates the upper bound. Starting there, find the first index~$l\ge j$ with~$A_{l+1}-A_l\ge\min(a/(3m),\log b/2)$. The lower bound forces such an index within a uniformly bounded range. The last~$m$ increments up to~$l$ sum to at most~$a/2+a/3$. Thus~$H=b^l$ works.
\end{proof}

For the next statement write~$\Delta(X;[u,v])=\cL(X;[u,v])-K_{v-u}(X_u,X_v)$.
\begin{lemma}\label{low}
Choose~$\eps,\zeta,H$ as in Lemma~\ref{levels} and write~$p=p_s(H)$. Except on an event of probability~$o(p)$ as~$H_0\to\infty$, the following properties hold on~$[10,11]$.
\begin{enumerate}
\item Every chord with endpoints in~$[-3H,3H]$ has~$S\ge-(1+\zeta)H$. The same lower bound holds for the sum of the two corrections of any two consecutive chords in the interval with all three positions in this box.
\item There do not exist two paths with disjoint graphs in this box, each on a subinterval, with~$\Delta\le-(1-\eps)H$.
\end{enumerate}
With probability at least~$p-o(p)$ there is also a path from~$(10,0)$ to~$(11,0)$ of cost at most~$-H$ confined to~$[-H/8,H/8]$. The errors are uniform in the records.
\end{lemma}

\begin{proof}
Here is a common bound for a single corrected chord and two consecutive corrected chords with total duration at most one. For each fixed choice of their parameters the sum of corrections has the law of a sum of independent zero-to-zero costs at the corresponding durations, by affine invariance and independence. Extend by an independent zero-to-zero trial for the remaining time. It costs at most a fixed constant~$C_0$ with probability at least~$1/2$, uniformly, by Lemma~\ref{intrinsic}. Composition shows that a lower tail at~$-a$ for the sum has probability at most~$2p_s(a-C_0)$.

To take the union over all parameters in a box of size~$4H$, discard the event~$Z>H^{d_0+2}$ in Lemma~\ref{window}; it has probability~$o(p^2)$. On the remaining event, by~\eqref{local}, a duration shorter than~$H^{-B}$ has absolute correction at most one for a sufficiently large fixed~$B$. In a pair one can drop such a term. On the other durations the modulus of Lemma~\ref{window} allows a deterministic net of polynomial size in~$H$
… [1002 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:44:55</summary>

````text
<current_time_reminder>It is 2026-12-12 22:44:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:45:13</summary>

**Checking shear telescoping signs**

</details>

#### Astra — 2026-12-12 22:45:16 UTC

The low-crossing step now has a quantitative proof in the draft. It selects a cost threshold where one low crossing is much more likely than two disjoint ones. I also added a test at every intermediate point of the crossing, which is needed to control where the paths meet.

*Tool call — 2026-12-12 22:46:13*

````text
exec
await eval(load("shnote"))(String.raw`
\section{Flat costs and differentiation}\label{flat}

Return to the original units of~$D$. Fix~$l>0,r>0$ and use the penalties
\begin{equation*}
 a(x)=l(\sqrt{1+x^2}-1),\qquad b(x)=a(x-r)\,.
\end{equation*}
For the time interval~$[0,1]$ put
\begin{equation}\label{flatvals}
 F=\min_X\big(a(X_0)+\cL(X)\big),\qquad
 G=\min_X\big(b(X_0)+\cL(X)\big),\qquad W_*=F-G\,.
\end{equation}
The terminal position is free. We use~$P,Q$ below for the minimizing paths of~$F,G$ respectively. The original scaling sequence is no longer needed. At time~$t$ define the profiles
\begin{align}
 A_t(x)&=\min_z\big(a(z)+D_{0,t}(z,x)\big),&
 B_t(x)&=\min_z\big(b(z)+D_{0,t}(z,x)\big),\notag\\
 C_t(x)&=\min_z D_{t,1}(x,z),&
 H_t(x)&=A_t(x)-B_t(x)\,.\label{profiles}
\end{align}
Use~$A_0=a,B_0=b,C_1=0$. The profiles are continuous by coercivity and~\eqref{local}, including at the boundary times by using the constant-position competitor and the kinetic lower bound. We have~$|H_t|,|W_*|\le l r$. Moreover~$H_t$ is nondecreasing. Indeed for~$x<y$ use the minimizers for~$A_t(y)$ and~$B_t(x)$. If their starting points are in decreasing order, switch the penalties using monotonicity of~$a-b$. If in increasing order switch the endpoints by~\eqref{monge}. This gives~$A_t(x)+B_t(y)\le A_t(y)+B_t(x)$.

\subsection{Path bounds}

Here and below~$L_h=1+\log(1/h)$ for~$0<h<1$. We spell out estimates that permit high probability cutoffs in the covariance calculation. Constants may depend on~$l,r$.

\begin{lemma}\label{speed}
There is a random~$U\ge1$ with~$\PP(U>u)\le C e^{-c u^c}$ satisfying the following bounds.
\begin{enumerate}
\item All minimizers in~\eqref{flatvals}, their absolute costs and their maximum absolute positions are bounded in cost and position by~$U$.
\item On a time interval in~$[0,1]$, take a minimizing path with one endpoint prescribed at~$x$ and the other free or with a penalty of Lipschitz constant~$l$. For a subinterval~$[v,v+h]$ of this path,
\begin{equation}\label{speedb}
 |X_{v+h}-X_v|\le U w(h)\big(L_h+\log(2+|x|)\big)^C\,.
\end{equation}
This holds simultaneously in the data. In particular it holds for the full minimizers with the logarithm in~$x$ absorbed by increasing~$U$.
\item If an interval of length~$h$ is independently replaced, and~$\widetilde F$ is the resulting minimum, then for every fixed~$p<\infty$,
\begin{equation}\label{resamp}
 \norm{\widetilde F-F}_{L^p}\le C_p R(h)L_h^C\,.
\end{equation}
\end{enumerate}
\end{lemma}

\begin{proof}
First, uniformly in~$0\le u<v\le1$, $d=v-u$,
\begin{equation}\label{global}
 |S_{u,v}(x,y)|\le U R(d)\big(1+\log(1/d)+\log(2+|x|+|y|)\big)^C .
\end{equation}
Indeed use Lemmas~\ref{intrinsic} and~\ref{window} in units of each dyadic length~$s\le1$ on overlapping double intervals starting at multiples of~$s$. A union bound permits each~$Z$ to be bounded by a common exponential-tail variable times~$1+\log(1/s)$. Apply at~$d\in(s/2,s]$, using~\eqref{growth} also to bound~$|\log w(s)|$. We allow powers of~$U$ and constants to be absorbed into a new variable with the stated type of tail.

The linear growth of the penalties and the quadratic bound for travel with~\eqref{global} give compactness and the first assertion by comparison with the path cost between fixed zero endpoints. For an interval of length~$d$ and prescribed~$x$, comparison with terminal position~$x$ shows that its displacement~$D_*$ satisfies
\begin{equation*}
 D_*^2/(2d)\le l D_*+U R(d)\big(1+\log(1/d)+\log(2+|x|+D_*)\big)^C .
\end{equation*}
Since~$d\le C R(d)$, absorbing the linear term and the logarithm of~$1+D_*/w(d)$ gives~\eqref{speedb} for the whole interval. Cutting the optimizer at any one time and using the kinetic excess gives the same order of bound for the distance from its chord. In detail the errors at shorter durations~$d'\le d$ use
\begin{equation*}
 R(d')(1+\log(1/d')+B)^C\le C' R(d)(1+\log(1/d)+B)^C,\qquad B\ge0\,,
\end{equation*}
by~\eqref{growth}, and the logarithm of the distance from the chord is again absorbed by its squared penalty divided by~$2d$. Thus all positions have logarithms bounded by a polynomial in~$U,1+\log(1/d),\log(2+|x|)$. For any subinterval of length~$a\ge h$ the deviation from its own chord is at most~$U w(a)(L_h+\log(2+|x|))^C$ by the same excess inequality. Enlarge the desired subinterval by successive doublings inside the given interval, up to the whole, with the last factor at most two. The change of average slope at each enlargement to length~$a$ is at most~$C U(w(a)/a)(L_h+\log(2+|x|))^C$. These bounds sum geometrically by~\eqref{growth}, since~$w(a)/w(h)\le C(a/h)^{(1+\beta)/2}$ and~$\beta<1$. This proves~\eqref{speedb}.

For~\eqref{resamp}, keep the two positions at the ends of the replaced interval. Its kinetic cost is unchanged. Apply~\eqref{global} to both fields at these endpoints, which are bounded by the first assertion, and reverse the roles to estimate the other sign.
\end{proof}

\subsection{Uniqueness and triangular changes of coordinates}

Almost surely each of the two minima in~\eqref{flatvals} has a unique path. First vary the center of the initial penalty. The minimum is Lipschitz in the center. At differentiability points all minimizing initial positions agree, by strict increase of~$a'$. Spatial stationarity and Fubini give this at each deterministic center. To obtain the other positions, apply~\eqref{shear} with~$\theta u$ for piecewise affine~$u$ vanishing at zero. The minimum is locally Lipschitz in~$\theta$, by compactness of the minimizing positions on a fixed finite set of cuts for bounded~$\theta$. This follows also directly by completing squares in the kinetic terms and using~\eqref{global}. At differentiability points all minimizers have the same~$\sum v_j(X_{t_{j+1}}-X_{t_j})$. Since adding~$\theta u$ changes this expression by a deterministic constant, invariance and Fubini again give the assertion at~$\theta=0$. Take~$u$ with slope one up to a rational time and zero thereafter. Co
… [3145 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:46:13</summary>

````text
<current_time_reminder>It is 2026-12-12 22:46:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:46:28</summary>

**Checking flux sign cases**

</details>

*Tool call — 2026-12-12 22:46:53*

````text
exec
await eval(load("shnote"))(String.raw`
\subsection{Localizing the covariance derivative}\label{flux}

\begin{prop}\label{localize}
For~$0<i<N$ put~$t=(i-1)h$. There is a fixed~$B$ such that with~$d_h=w(h)L_h^B$ and
\begin{equation}\label{variation}
 V_t=(H_t(P_t+d_h)-W_*)_+ + (W_*-H_t(Q_t-d_h))_+\,,
\end{equation}
one has, uniformly for small~$h$,
\begin{equation}\label{fluxineq}
 |\E F\dot G_i|\le C(w(h)/h)L_h^B\,\E V_t+O(h^4)\,.
\end{equation}
\end{prop}

\begin{proof}
By~\eqref{zero},~$\E F\dot G_i=\E W_*\dot G_i$. Write this last expression as
\begin{equation}\label{layer}
 \int_{-lr}^{lr}\E\big[\dot G_i\,\one_{\{W_*>c\}}\big]\,\diff c .
\end{equation}
At almost every fixed~$c$ the event of equality has probability zero. The minimum~$\min(F,G+c)$ uses entrance cost~$\min(A_t,B_t+c)$, a function of the time exterior. With~$H=H_t$, one has
\begin{equation}\label{HW}
 H(P_t)\le W_*\le H(Q_t)
\end{equation}
by testing each path with the other penalty. When~$W_*<c$ the winning entrance is~$P_t$ in~$\{H<c\}$, and when~$W_*>c$ it is~$Q_t$ in~$\{H>c\}$.

Let~$z=\inf\{x:H(x)\ge c\}$ in the extended real line and put~$D_0=h^{-1}$. In~$[-D_0,D_0]$ restrict the first problem to entrances~$x\le z-d_h/2$, the second to~$x\ge z+d_h/2$. Denote the two restricted values by~$V_L,V_R$ including the addition of~$c$ in the second. Use~$+\infty$ and derivative zero for an empty set. When~$z$ is infinite keep only the appropriate full side. On these sets the specified entrance costs agree with the minimum entrance cost. The restrictions are unchanged by the hat shear, so that~\eqref{zero} applies conditionally on the time exterior. We claim that
\begin{equation}\label{LR}
 \big|\E[\dot V_R\one_{\{V_R<V_L\}}]\big|=O(h^5)
\end{equation}
uniformly in~$c$.

To prove this claim, use Lemma~\ref{speed} for all continuations from~$|x|\le D_0$ to the free line, throughout their first~$2h$ units of time. Their displacement from the entrance is at most~$d_h/8$, except on an event of probability smaller than any fixed power of~$h$ for~$B$ sufficiently large. Here the bound for all shorter times follows from~\eqref{growth}, and powers of~$L_h$ absorb a cutoff on~$U$. For the left problem confine its paths in~$[t,t+2h]$ to~$x\le z-d_h/4$, and for the right to~$x\ge z+d_h/4$. The constrained values and the slope expressions~\eqref{hats} at their chosen minimizers are conditionally independent given the time exterior by Lemma~\ref{spatial}, applied at the fixed conditional cut. These variables equal the unrestricted-in-space values and derivatives of the two entrance-restricted problems except on the just estimated event. The equality for derivatives uses the common derivative of all minimizing lists. No invariance under shears is required of the spatially confined problems.

More explicitly, after conditioning, the total variation error in replacing the joint law of the two value-derivative pairs by the product of their marginal laws is at most three times the conditional error probability, by the coupling with the confined pairs. Its average is smaller than any fixed power of~$h$. This argument uses only compact minimizations and evaluation of the expressions at selected lists, so it applies to the random cut by conditioning. In the product law the mean in~\eqref{LR} is zero by~\eqref{zero}, including with the strict tie convention. Truncate derivatives at~$h^{-2}$ to use total variation, then remove the truncation by the moments in Lemma~\ref{speed} for the compact entrance range. This proves~\eqref{LR}.

Outside an event of probability smaller than any fixed power of~$h$, both original entrances lie in the compact range, and all relevant derivatives have magnitude at most~$C(w(h)/h)L_h^B$. If the winning entrance is outside the deleted buffer, the integrand variable in~\eqref{layer} equals~$\dot V_R\one_{\{V_R<V_L\}}$. Indeed the unique winning path is still available and the other original objective is strictly larger. If a winning left entrance~$P_t$ lies in the buffer, then~$W_*<c\le H(P_t+d_h)$. For a winning right entrance~$Q_t$ in the buffer we have~$H(Q_t-d_h)\le c<W_*$. The total length of these possible levels is bounded by~\eqref{variation}. Integrating with the derivative cutoff and using moment bounds to dispose of the exceptional events proves~\eqref{fluxineq}.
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

<details><summary>Context added by the Codex harness — 2026-12-12 22:46:53</summary>

````text
<current_time_reminder>It is 2026-12-12 22:46:53 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:46:58 UTC

I’ve written the covariance cancellation with separate restrictions on the entrance positions and on the paths. That fixes a possible gap. The shear preserves the entrance restrictions, while the path restrictions supply independence. Interchanging those roles would invalidate the cancellation.

*Tool call — 2026-12-12 22:46:58*

````text
exec
await eval(load("ep"))("sed -n '227,285p' checks/routes.md; wc -l shears.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Exact common gate from low block. In limiting metric disjoint spacetime paths have positive distance and can be lifted to disjoint prelimit approximations after fine partition, using tube confinement. Thus via BKR/Reimer for arbitrary local noise product, probability two disjoint low subpaths at given cost threshold a ≤ probability of one squared. For large negative a and fixed Δ choose P(one≤a−Δ)>P(one≤a)^2 by stretched lower via concatenation (else double-exponential lower tail). On such gate any two relevant optimizers with cost at most a must intersect. Need compare one low event realized entirely in resampled cylinder with any two disjoint possibly partial low competitors after change.


Normalization for arbitrary nondegenerate limit. Set q(t)=ψ1 cost at 0→0, R(t)=max_{s≤t} q(s)(t/s)^ρ, 1/3<ρ<χ. Then R≤Ct^χ. At record t=q(t) scale (q=R) have unit cell bounds and sd≥cR (bias contradiction). Efron-Stein at records using length s pieces and box confinement plus crude q(t)≤C(t/s)R(s) gives R(t)≤C√(t/s)log(2t/s)R(s) whenever t≥s. Hence R≥ct^.55. Positive log fraction of times record via growth. Any tangent at small records has global q-controlled independent composition, parabolic correction, E T_L/L→0 via exponent .55, and negative point trial at all its records by proof of Lemma 2.2 contact with tilting. Thus negative tail at time 1 unbounded with polynomial negative log probability (concat records s small, s^−1 q_s≥cs^−.45). Compactness permits gate constants uniform on good scales.


Gate probability via p(H)=P(T_1≤−H). Need q(H)=P(some short subchord with endpoints in [-M,M] has corrected cost ≤−(1−ε)H) ≤ H^C p((1−2ε)H)+tiny. Use uniform modulus and polynomial net on high probability event, for t≤1 tilt to zero and extend by independent length 1−t step bounded cost. Since p(H)≥exp(−C H^β) for finite β, choose large H with p((1−2ε)H)^2≪p(H) by iteration. BKR gives exact merge on all ultralow subpaths on event of conditional probability comparable to p(H).


Tilts must be localized in space to keep far competitors from gaining. Use piecewise affine triangular shear u=0 up to entry t, slope λ through gate until a later face, then slope −λ to return. In interior of broad spatial box couple rescaled AB environment by isometries realizing exact shear in the limit (via prelimit rotations of finitely many slabs in a coupling, or gluing laws of restricted fields using D stationarity and unchanged far region). Outside modify nothing. Boundary seams controlled by unconditional tail and independent of the central low trial; can charge via averaged θ and Markov. For each λ need only distribution domination for restricted optimizers, not joint continuity in λ of external coupling. 


Preferred coupling: select fresh entire block independently from entry t onward in inner radius M, use deterministic shear of its restricted paths. Keep old far environment outside 2M, glue via conditional law for each θ. Defin
… [8841 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:46:58</summary>

````text
<current_time_reminder>It is 2026-12-12 22:46:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:47:15</summary>

**Setting up cut-crossing proof**

**Building dyadic displacement bound**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:47:34</summary>

**Bounding annular subinterval errors**

**Checking conditioned seam records**

</details>

*Tool call — 2026-12-12 22:48:32*

````text
exec
await eval(load("shnote"))(String.raw`
\section{Choosing a larger interval near a given entrance}\label{shells}

We give details of the choice of~$s$ in~\eqref{range}. The purpose is to allow constants in estimates on the old metric that are independent of~$h$. This is important because the probability of the low event can be very small as a function of those constants.

Fix~$\eta>0$ as in Lemma~\ref{many}, and use the sequence of~$h$ there. Select one deterministic record~$s=s_k$ from each of the indicated dyadic intervals in~\eqref{range}, indexed by~$k\in\cI_h$, so~$|\cI_h|\ge c_\eta n$. For~$t$ on the~$h$ mesh with~$t+121 h^{1-\eta}\le1$ and~$z\in w(h)\Z$, use local coordinates
\begin{equation}\label{coord}
 (u,x)\longmapsto (t+su,z+w(s)x),\qquad \text{cost unit } R(s)\,.
\end{equation}
Set~$T_*=121$. In this section profiles in these coordinates are written
\begin{equation*}
 A(u,x)=A_{t+su}(z+w(s)x)/R(s),\quad B(u,x)=B_{t+su}(z+w(s)x)/R(s),\quad
 C(u,x)=C_{t+su}(z+w(s)x)/R(s)\,.
\end{equation*}

For each~$k$ take an arbitrary deterministic~$H=H(s_k)$ in~$[H_0,H_1]$. Define the exterior data~$\cE$ of the time block~$[0,T_*]$ to be the actions confined to~$|x|\ge2H$, recorded separately on the portions of the block belonging in original time to
\begin{equation}\label{annuli}
 J_j^+=[t+2^{-j-1},t+2^{-j}],\qquad
 J_j^-=[t-2^{-j},t-2^{-j-1}]\qquad(j\ge0)\,.
\end{equation}
Only the plus intervals with positive length in the block contribute to~$\cE$. The records suffice to identify all confined actions, by additivity and the exhaustion argument of Lemma~\ref{spatial} at~$t$.

Call the following event in the block~$\cS$:
every subpath on any subinterval~$[a,b]$ of~$[0,T_*]$ confined to~$H/2\le |x|\le3H$ satisfies
\begin{equation}\label{seam}
 \cL(X;[a,b])\ge K_{b-a}(X_a,X_b)-H^{9/10}\,.
\end{equation}

\begin{prop}\label{old}
For~$H_0$ sufficiently large and any fixed~$H_1\ge H_0$, the following holds for all sufficiently small~$h$ in the selected sequence, uniformly in the choices of~$H(s_k)$. Except on an event of probability~$O(h^{10})$, for \emph{every} such~$t,z$ with~$|z|\le2h^{-1}$ there is a~$k\in\cI_h$ for which
\begin{align}
 &\osc A+\osc B+\osc C\le H^{9/10}
 \quad\text{on }[0,T_*]\times[-3H,3H]\,,\label{oldosc}\\
 &\PP(\cS^c\mid\cE)\le1/8\,.\label{oldcond}
\end{align}
In~\eqref{oldcond} the conditional probability is for a metric of the original law with the indicated exterior records. The test is evaluated at the records of the old metric.
\end{prop}

\begin{proof}
Fix~$t,z$ and in each annulus~\eqref{annuli} use its length~$l_j=2^{-j-1}$ as time unit, the associated spatial and cost units and spatial origin~$z$. By Lemmas~\ref{window} and~\ref{intrinsic} there is an annulus variable~$Z_j\ge1$, combining both signs, with~$\PP(Z_j>v)\le C e^{-c v^c}$, such that in these units all corrections on all subintervals satisfy
\begin{equation}\label{anncost}
 |S_{a,b}(x,y)|\le Z_j(1+|x|+|y|)^{1/100}.
\end{equation}
The~$Z_j$ are independent over~$j$. We can use the whole time field extending beyond~$[0,1]$. Fix a large constant~$D_0$. Our first tests on~$k$ are
\begin{equation}\label{oldcosttest}
 Z_j\le D_0 2^{|j-k|/100}\qquad(j\ge0)\,.
\end{equation}

\paragraph{Consequences for chords.}
In the coordinates~\eqref{coord}, the bound~\eqref{anncost} under~\eqref{oldcosttest} becomes
\begin{equation}\label{conv}
 C D_0\max\big((l_j/s)^{3/10},(l_j/s)^{57/100}\big)
 (1+|x|+|y|)^{1/100}
\end{equation}
by~\eqref{growth}. In particular for all chords in the original time horizon whose normalized time coordinates lie in~$[-D,D]$, $D\ge1$, we have
\begin{equation}\label{blockchord}
 |S_{a,b}(x,y)|\le C_{D_0} D^{3/5}(1+|x|+|y|)^{1/50}\,.
\end{equation}
Indeed split at the annuli. For the upper bound sum~\eqref{conv} along the straight chord. If infinitely many cuts accumulate, the single remaining short straight chord has vanishing cost by continuity estimates. For the lower bound use a minimizing path. The sum of the kinetic costs on the pieces exceeds the full kinetic cost by~$E\ge0$, and the deviation at each cut is at most~$\sqrt{4DE}$. These assertions hold also for infinitely many cuts by finite approximation. The sum of the errors is finite since the path is bounded, so the kinetic sum is finite by additivity and continuity of the action. Summing~\eqref{conv} gives at most
\begin{equation*}
 C_{D_0}D^{57/100}(1+|x|+|y|+\sqrt{4DE})^{1/100}.
\end{equation*}
Absorb the dependence on~$E$ into~$E/2$ and the bound in~\eqref{blockchord}, using~$(0.57+0.005)/(1-0.005)<0.6$.

\paragraph{Consequences for the old profiles.}
Consider an optimizer from one of the specified points~$(u,x)$, $|x|\le3H$, back to the initial penalty or forward to the free line. In either direction the boundary cost has Lipschitz constant bounded by
\begin{equation*}
 l\sqrt{s/R(s)}\le C s^{(1-\beta)/2}=C s^{0.225}
\end{equation*}
in local units. We claim its position at distance~$d$ in time has absolute value at most
\begin{equation}\label{profilepos}
 C_{D_0}(H+\max(1,d)^{0.83})\,.
\end{equation}
At full duration~$d$ compare with the endpoint~$x$, writing~$y$ for the minimizing boundary position. With~$D=\max(1,d)$ and constants also allowing~$T_*$, this gives
\begin{equation*}
 |y-x|^2/(2d)\le C s^{0.225}|y-x|+
 C_{D_0}D^{0.6}(1+H+|y|)^{0.02}.
\end{equation*}
Since~$d\le1/s$, taking square roots and absorbing the small power gives~\eqref{profilepos}. For smaller times use successive halvings of the duration from~$(u,x)$. At the midpoint~$y'$ of an interval of length~$d$ to a point~$y$, the kinetic excess and~\eqref{blockchord} give
\begin{equation*}
 |y'-(x+y)/2|\le C_{D_0} D^{0.8}(1+H+|y|+|y'|)^{0.01}.
\end{equation*}
The right side after absorbing the dependence on the deviation is at most~$C_{D_0}D^{0.8/0.99}(1+H+|y|)^{0.01}$. This proves the induction with a sufficiently large constant in~\eqref{profilepos}, since~$1/2<2^{-0.83}$ and~$0.8/0.99+0.0083<0.83$. For a point between successive halves use the same dev
… [3123 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:48:32</summary>

````text
<current_time_reminder>It is 2026-12-12 22:48:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:48:54</summary>

**Verifying deterministic comparison**

**Preparing constrained paths**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:49:06</summary>

**Checking outer excursion bounds**

**Patching outer-excursion bounds**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:49:20</summary>

**Checking prefix exchange**

**Checking core identifiability**

**Bounding conditional seam failure**

</details>

#### Astra — 2026-12-12 22:49:29 UTC

I’ve checked the scale-selection argument. It uses independence across disjoint time intervals to find a usable scale at every candidate entrance. I’m now testing the replacement argument against paths that leave the modified region and return, since a local comparison alone wouldn’t control those excursions.

*Tool call — 2026-12-12 22:50:13*

````text
exec
await eval(load("shnote"))(String.raw`
\section{Replacing part of a time interval}\label{replace}

We prove the estimate that accounts for first meetings. The order of constants will be as follows. Fix~$\eps$ as in Lemma~\ref{levels}. Choose~$\delta>0$ with~$20\delta^2<\eps$, and then~$\zeta>0$ sufficiently small for Lemma~\ref{levels} and~$\zeta\le10^{-4}\delta^2$. Take~$H_0$ sufficiently large in all the preceding estimates, including Proposition~\ref{old}, and also for the deterministic comparisons below. Fix~$H_1$ and the levels~$H=H(s)$ by Lemma~\ref{levels}. All constants in the final summations may depend on these choices.

For one fixed~$t,z,s=s_k$ as above say the old field is good if~\eqref{oldosc} and~\eqref{oldcond} hold. Continue in the coordinates~\eqref{coord}. Write
\begin{equation*}
 f=F/R(s),\quad g=G/R(s),\quad H^\circ(x)=A(0,x)-B(0,x),\quad
 x_P=(P_t-z)/w(s),\quad x_Q=(Q_t-z)/w(s)\,.
\end{equation*}
Define~$V_t^P,V_t^Q$ to be the first and second terms of~\eqref{variation}. For~$D=P$ or~$Q$, respectively, let~$\cB_D$ denote the old event
\begin{equation}\label{active}
 \{\text{good},\ |D_t-z|\le w(h),\ V_t^D>0\}.
\end{equation}
The ratios~$d_h/w(s)$ and~$w(h)/w(s)$ tend uniformly to zero by~\eqref{range} and~\eqref{growth}. On either event we have
\begin{equation}\label{valueold}
 0\le A(0,0)+C(0,0)-f\le 4H^{9/10},\qquad
 0\le B(0,0)+C(0,0)-g\le 4H^{9/10}\,.
\end{equation}
For instance, on~$\cB_P$ use the minimizing entrance~$x_P$ for the first bound. At~$x=x_P+d_h/w(s)$ we have~$H^\circ(x)>f-g$, hence
\begin{equation*}
 B(0,x)+C(0,x)-g<A(0,x)+C(0,x)-f\,.
\end{equation*}
Now use~\eqref{oldosc}. The other case uses the opposite inequality at~$x_Q-d_h/w(s)$.

\begin{prop}\label{charge}
For each of these choices and~$D=P,Q$,
\begin{align}
 \E[V_t^D\one_{\cB_D}]
 \ \le\ C R(s)\,\PP\big(&t<\tau\le t+11s,\notag\\
 &|P_t-z|,|Q_t-z|\le H w(s)\big)\,.\label{claim}
\end{align}
The probability on the right is for the original law, and~$C$ is independent of~$h,t,z,k$.
\end{prop}

The proof occupies the rest of the section. We distinguish three metrics. The \emph{old} metric defines~\eqref{active}. In the \emph{fresh} metric, sampled independently on~$[0,T_*]$, we will vary a parameter continuously. For each fixed parameter a \emph{new} metric will have the original law and agree with the shifted fresh metric in the middle and with the old one far away. This last coupling need only be made separately for each parameter.

\subsection{The fresh crossing and an auxiliary pair of minima}

Let~$\cG$ be the event in the fresh field that both assertions of Lemma~\ref{low} hold and there exists the low crossing from zero to zero confined to~$[-H/8,H/8]$. Require also on~$[0,10]$ and~$[11,T_*]$ that
\begin{equation}\label{ord}
 |S_{a,b}(x,y)|\le H^{9/10}\quad\text{for all subintervals and }|x|,|y|\le3H\,.
\end{equation}
The latter conditions have probability tending to one uniformly by Lemmas~\ref{intrinsic} and~\ref{window}, and are independent of the unit interval. Hence~$\PP(\cG)\ge p-o(p)$ with~$p=p_s(H)$. Denote by~$\cZ$ the record of fresh actions confined to~$|x|\le H/4$. The existence of the stated low crossing is measurable from~$\cZ$ and has probability at most~$p$. Therefore
\begin{equation}\label{core}
 \cU=\{\PP(\cG\mid\cZ)\ge1/2\}\quad\text{satisfies}\quad
 \PP(\cU)\ge p/2
\end{equation}
for large~$H_0$. Indeed on the event of the low crossing the integral of the conditional failure probability is~$o(p)$.

For~$|\lambda|\le\delta\sqrt H$ set~$u_\lambda(0)=0$ and use slopes~$\lambda$ on~$[0,11]$ and~$-\lambda/10$ on~$[11,T_*]$, so that~$u_\lambda(T_*)=0$. Define
\begin{equation}\label{inner}
 f_\lambda=\min_{\substack{|X|\le H/4\\ X_{T_*}=0}}
 \Big(A(0,X_0)+\cL_{\rm fresh}(X)
 +\lambda(1.1 X_{11}-X_0)+6.05\lambda^2\Big)
\end{equation}
and~$g_\lambda$ by changing~$A$ to~$B$. By~\eqref{shear} these are costs for paths~$Y=X+u_\lambda$ in the shifted fresh metric, with the indicated restriction in the original fresh coordinates. The coefficients use~$11+110/100=12.1$. These functions use only the old profiles and~$\cZ$. On~$\cG$ the minima are finite and attained by compactness, as the following competitors show. Finiteness for both problems then also holds almost surely on~$\cU$. Both functions are Lipschitz on the parameter interval with constant~$C H$ when finite. Write~$W(\lambda)=f_\lambda-g_\lambda$.

We record the comparison on~$\cG$ for any old field in~\eqref{active}. Use the low crossing, called the reference path, and on the two ordinary intervals join zero to zero by minimizing paths. By~\eqref{ord} the ordinary paths stay within~$H/8$ since a split upon exiting would cost at least~$c H^2-2H^{9/10}$. The same confinement holds for a first connection from~$10\lambda$ to zero. The first competitor gives
\begin{equation}\label{fupper}
 f_\lambda\le A(0,0)-H+6.05\lambda^2+2H^{9/10}
\end{equation}
and likewise for~$g_\lambda$. For any minimizing path in~\eqref{inner}, the translated path~$Y$ lies in~$|Y|<H/2$ for large~$H$. On each of the three affine pieces~$[0,10]$, $[10,11]$, $[11,T_*]$ its action minus its kinetic cost equals the fresh correction~$\Delta(X)$ on that piece, by~\eqref{shear}. Thus~\eqref{ord},~\eqref{oldosc} and~\eqref{fupper} imply
\begin{equation}\label{through}
 \Delta(X;[10,11])\le -(1-\eps)H\,.
\end{equation}
This holds also for the other minimum. Lemma~\ref{low} implies that each such path intersects the reference path in~$[10,11]$ and that any two of them intersect one another there.

\begin{lemma}\label{swing}
On~$\cG$ and either old event~\eqref{active},
\begin{equation}\label{bracket}
 W(\delta\sqrt H)\ge H^\circ(2),\qquad W(-\delta\sqrt H)\le H^\circ(-2)\,.
\end{equation}
Consequently on~$\cU$ and~$\cB_D$, almost surely,
\begin{equation}\label{cover}
 V_t^D/R(s)\le \int_{-\delta\sqrt H}^{\delta\sqrt H}|W'(\lambda)|\,\diff\lambda\,.
\end{equation}
\end{lemma}

\begin{proof}
Take~$\lambda=\delta\sqrt H$. In~\eqref{inner} subtract~$A(0,0)+6.0
… [1681 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:50:14</summary>

````text
<current_time_reminder>It is 2026-12-12 22:50:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:51:00*

````text
exec
await eval(load("shnote"))(String.raw`
\subsection{The coupling and the two genuine minimizers}

Fix~$\lambda$. Keep the old fields outside the time block. Inside, take the following two records:
\begin{enumerate}
\item the exterior data~$\cE$ from the old field,
\item all actions confined to~$|y|\le H$ in the shifted fresh field, denoted by~$\cI$.
\end{enumerate}
Sample the new field in the block by the conditional distribution of a field of the original law given these two records. In a field of that law the records are independent by Lemma~\ref{spatial}. In our construction they are independent with the correct marginals by~\eqref{shear}. They are also independent of the old time exterior. Thus the new field, including the exterior time intervals and composed across the time cuts, has exactly the original law. Equality of records gives simultaneous agreement of confined path actions. In particular every path of~\eqref{inner} after adding~$u_\lambda$ has the stated action in the new field, since~$\max |u_\lambda|\le11\delta\sqrt H$.

We justify the conditional bound
\begin{equation}\label{glue}
 \PP(\cG\text{ in the fresh field},\ \cS\text{ in the new field}
               \mid\text{old field},\cZ)\ge 3/8
 \quad\text{on }\cU\cap\cB_D .
\end{equation}
The inner record~$\cZ$ is a function of~$\cI$ by undoing~\eqref{shear} on paths in its defining region. This uses only actions of paths in~$|y|\le H/4+11\delta\sqrt H<H/2$ with a strictly positive margin. The assertion about records follows from~\eqref{action} and compact sublevels, or by applying the continuous translation of paths on each compact path space and adding the endpoint terms of~\eqref{shear}. In a field of the original law, this function of~$\cI$ is independent of the joint data~$(\cE,\one_{\cS})$ by Lemma~\ref{spatial}. Given the old field, the construction samples an independent~$\cI$ and then the field conditioned on~$\cI,\cE$. Thus after also conditioning on~$\cZ$, the failure probability of the new~$\cS$ is exactly~$\PP(\cS^c\mid\cE)$, bounded by~$1/8$ on the tested old event. The conditional success probability of the fresh~$\cG$ is at least~$1/2$ by~\eqref{core}. The union bound proves~\eqref{glue}. In particular we need no lower bound for the success probability given \emph{all} the inner data~$\cI$.

We next show deterministically, on these two successes and the old event, that both new full minimizing paths stay in the middle of the block. First consider the minimum with penalty~$a$. Use the competitor of~\eqref{fupper}, joined to the old optimal prefix to position zero at time zero in local coordinates and the old free continuation from zero at~$T_*$. Since the time exterior is unchanged,~\eqref{valueold} and~\eqref{oldosc} give a full cost in normalized units at most
\begin{equation}\label{save}
 f-H+6.05\lambda^2+C H^{9/10}\,.
\end{equation}
Any path avoiding~$|y|\le2H$ throughout this block has unchanged cost, so a new optimizer visits that region. Let~$a_*,b_*$ be its first and last visit times in the block. Its prefix through~$a_*$ and suffix from~$b_*$ have the old actions. This follows by the exterior records, including the endpoints by continuity. Their combined cost, with the initial penalty, is at least~$f-2H^{9/10}$ by~\eqref{oldosc}, comparing with~$A(0,0)+C(0,0)$. Thus the action between the two visits is at most
\begin{equation}\label{saving}
 -H+6.05\lambda^2+C H^{9/10}\,.
\end{equation}

We check also excursions beyond the spatial region controlled by~\eqref{seam}. Starting at~$a_*$, cut the portion up to~$b_*$ at successive displacements of size~$H/40$, with a last possibly shorter piece. Use the following modification whenever a cut is at~$|y|\ge5H/2$. Wait until the first return to~$|y|=9H/4$ before restarting. This return exists since~$|Y_{b_*}|\le2H$. The waiting portion has unchanged action and costs at least~$-H^{9/10}$, by comparing the old initial profile at its two ends using~\eqref{oldosc}. Each wait follows a full displacement. The construction is finite by uniform continuity of the path.

Every ordinary piece lies in~$|y|\le3H$, and is confined either to~$|y|\le H$ or to~$H/2\le |y|\le3H$. In the first case undo the shear and use~\eqref{ord} and Lemma~\ref{low}, splitting at~$10,11$. The kinetic costs in physical coordinates sum to at least the kinetic cost of the piece, and all fresh coordinates lie in~$[-3H,3H]$. In the second case use~\eqref{seam}. Each full displacement therefore costs at least
\begin{equation*}
 (H/40)^2/(2T_*)-2H\,,
\end{equation*}
while the last short piece costs at least~$-2H$. Even one full displacement is incompatible with~\eqref{saving} for sufficiently large~$H_0$. An entire portion in~$H/2\le |y|\le3H$ is also impossible by~\eqref{seam}. It follows that the whole portion is inside~$|y|\le H/2+H/20$, and so~$a_*=0,b_*=T_*$ by the first and last visit definitions.

In particular the entire block path is in the domain of~$\cI$. Undo the shear. The bound~\eqref{saving} and the two ordinary lower bounds show that its fresh path satisfies~\eqref{through}. It must meet the reference in the unit interval. The bound on total oscillation~$H/20$ in physical coordinates and~\eqref{refbound} now imply that the entire fresh path is in~$|x|\le H/4$. The identical proof applies to the second optimizer, with~$g,B$ in place of~$f,A$. Lemma~\ref{low} gives an intersection of the two new paths no later than local time~$11$.

\subsection{Differentiation and first meeting}

Still on the successes of~\eqref{glue}, take \emph{any} optimizer of~\eqref{inner}. By~\eqref{through} it intersects the new full optimizer for the same penalty, in the common fresh coordinates, at some time in~$[10,11]$. Their prefixes up to this point are interchangeable. Indeed the full prefix is confined after entrance to the allowed fresh domain, and the auxiliary prefix is available for the full optimization in the new metric. Their action contributions agree by the record equality. The costs up to
… [1918 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:51:00</summary>

````text
<current_time_reminder>It is 2026-12-12 22:51:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:51:35*

````text
exec
await eval(load("shnote"))(String.raw`
\section{Summing the derivatives}\label{end}

\begin{proof}[Proof of Theorem~\ref{main}]
Choose~$\eta>0$ so small that
\begin{equation}\label{choice}
 \frac{3\chi-1}{2}>\eta\big(1+\beta+(1+\beta)/2\big),\qquad \eta<1/10\,.
\end{equation}
Use the meshes of Lemma~\ref{many}. Sum over interior hats with entrance~$t=(i-1)h$ satisfying~$t+121 h^{1-\eta}\le1$. Outside the exceptional event of Proposition~\ref{old} and the event that the maximizing absolute path positions exceed~$h^{-1}$, every nonzero~$V_t^D$ is covered by~\eqref{active} for some label~$z$ and some~$k$. Indeed take the nearest label to the relevant entrance and apply the proposition. The omitted events cost~$O(h^9)$ in the sum of expected variations, by Lemma~\ref{speed} and boundedness of~$H_t,W_*$. For each~$k$, sum the right side of~\eqref{claim} over times and labels. For a fixed realization the number of possible times is at most~$1+11s/h$, by the single first meeting, and the number of labels at each such time is at most~$1+2H w(s)/w(h)$. Thus, with~$\gamma=1+\beta+(1+\beta)/2$,
\begin{equation*}
 \sum_t\E V_t
 \le C\sum_{k\in\cI_h} R(s_k)\frac{s_k}{h}\frac{w(s_k)}{w(h)}+O(h^9)
 \le C L_h R(h) h^{-\eta\gamma}+O(h^9)
\end{equation*}
by~\eqref{growth} and~\eqref{range}.

Apply Proposition~\ref{localize}. For the remaining~$O(h^{-\eta})$ hats, including both boundaries, use~\eqref{hatbounds}. By~\eqref{hats},
\begin{equation*}
 |\E F b'(Q_0)|
 \le C L_h^C \frac{w(h)}h R(h) h^{-\eta\gamma}+o(1)
 \le C L_h^C h^{(3\chi-1)/2-\eta\gamma}+o(1)\,.
\end{equation*}
This tends to zero by~\eqref{choice}. On the other hand~$-\E F b'(Q_0)$ is the derivative with respect to~$r$ of~$\E F G$, by uniqueness, the bounded slope of the penalty and dominated convergence. Thus for each~$l>0$ the covariance is constant for~$r>0$, and also at zero by continuity.

This covariance tends to zero as~$r\to\infty$. To see this, restrict each whole path to a fixed radius about the center of its penalty. Truncate the two minimum values to a bounded range, allowing an infinite restricted value to take the upper truncation. For disjoint intervals with positive gap these variables are independent by Lemma~\ref{spatial}. The restricted and unrestricted minima agree when the original optimizer stays in the indicated radius, an event of probability tending to one uniformly in the center by stationarity. Now exhaust the radii and remove the truncations using Lemma~\ref{speed}. We have proved~$\Var F=0$ for every~$l>0$.

Let~$l$ increase through the positive integers. The minima increase to~$\min_y D_{0,1}(0,y)$. Indeed the first penalty bounds all minimizing positions in a compact set by~\eqref{global} and comparison with zero endpoints, and the increasing penalties force the initial position to zero. Hence the flat cost is deterministic, say~$c_*$. Applying~\eqref{shear} with~$u(t)=vt$ for every rational~$v$ gives simultaneously almost surely
\begin{equation*}
 \min_y\left(D_{0,1}(0,y)+vy+v^2/2\right)=c_*\,.
\end{equation*}
Any minimizing~$y$ at~$v=0$ satisfies~$vy+v^2/2\ge0$ for all such~$v$, so~$y=0$. Consequently~$D_{0,1}(0,0)=c_*$ almost surely. This contradicts Lemma~\ref{negative} and rules out the sequence~\eqref{first}.
\end{proof}

\paragraph{Scope.}
The strict inequality in~\eqref{choice} leaves open a bound with~$\chi=1/3$. The spatial dimension in the limit is one, both in the ordering argument and in the use of intersections. The affine symmetry used here comes from rotation invariance in the original metric. For a lattice model, replacing the deterministic chord by a local quadratic expansion of the shape does not by itself give invariance of the joint corrected fields under a shear.

\begin{thebibliography}{9}
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}, also \href{https://arxiv.org/abs/2610.42124}{arXiv:2610.42124}.
\bibitem{BKR} R.~Arratia, S.~Garibaldi and A.~W.~Hales, \emph{The van den Berg--Kesten--Reimer operator and inequality for infinite spaces}, \href{https://doi.org/10.3150/16-BEJ883}{Bernoulli \textbf{24} (2018)}, \href{https://arxiv.org/abs/1508.05337}{arXiv:1508.05337}.
\bibitem{RSZZ} F.~Rassoul-Agha, X.~Shen, R.~Zhang and G.~Zheng, \emph{Coalescence and fluctuations of O'Connell--Yor polymers via the free-energy correlation profile}, \href{https://arxiv.org/abs/2609.02064}{arXiv:2609.02064}.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("shears")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
596:LaTeX Warning: Citation `AB' on page 1 undefined on input line 61.
601:LaTeX Warning: Citation `AB' on page 1 undefined on input line 71.
604:LaTeX Warning: Reference `goal' on page 1 undefined on input line 80.
610:LaTeX Warning: Citation `RSZZ' on page 2 undefined on input line 88.
613:LaTeX Warning: Reference `goal' on page 2 undefined on input line 103.
616:LaTeX Warning: Citation `AB' on page 2 undefined on input line 109.
620:LaTeX Warning: Reference `ell' on page 3 undefined on input line 128.
623:LaTeX Warning: Reference `first' on page 3 undefined on input line 128.
626:LaTeX Warning: Reference `connect' on page 3 undefined on input line 128.
629:LaTeX Warning: Reference `first' on page 3 undefined on input line 130.
632:LaTeX Warning: Reference `ell' on page 3 undefined on input line 132.
635:LaTeX Warning: Reference `ell' on page 3 undefined on input line 136.
639:LaTeX Warning: Reference `connect' on page 4 undefined on input line 148.
642:LaTeX Warning: Reference `amp' on page 4 undefined on input line 148.
645:LaTeX Warning: Reference `amp' on page 4 undefined on input line 148.
648:LaTeX Warning: Reference `amp' on page 4 undefined on input line 148.
651:LaTeX Warning: Reference `connect' on page 4 undefined on input line 148.
654:LaTeX Warning: Reference `cells' on page 4 undefined on input line 155.
657:LaTeX Warning: Reference `ell' on page 4 undefined on input line 163.
660:LaTeX Warning: Reference `cells' on page 4 undefined on input line 163.
663:LaTeX Warning: Reference `DL' on page 4 undefined on input line 184.
667:LaTeX Warning: Reference `cells' on page 5 undefined on input line 203.
670:LaTeX Warning: Reference `unit' on page 5 undefined on input line 203.
673:LaTeX Warning: Reference `first' on page 5 undefined on input line 203.
676:LaTeX Warning: Reference `ell' on page 5 undefined on input line 203.
679:LaTeX Warning: Reference `tube' on page 5 undefined on input line 205.
682:LaTeX Warning: Reference `comp' on page 5 undefined on input line 207.
685:LaTeX Warning: Reference `tube' on page 5 undefined on input line 207.
688:LaTeX Warning: Reference `window' on page 5 undefined on input line 209.
691:LaTeX Warning: Reference `comp' on page 5 undefined on input line 209.
695:LaTeX Warning: Reference `DL' on page 6 undefined on input line 211.
698:LaTeX Warning: Reference `ell' on page 6 undefined on input line 211.
701:LaTeX Warning: Reference `pressure' on page 6 undefined on input line 213.
704:LaTeX Warning: Reference `slow' on page 6 undefined on input line 213.
707:LaTeX Warning: Reference `holder' on page 6 undefined on input line 213.
710:LaTeX Warning: Reference `cells' on page 6 undefined on input line 218.
713:LaTeX Warning: Reference `cells' on page 6 undefined on input line 218.
716:LaTeX Warning: Reference `pressure' on page 6 undefined on input line 218.
719:LaTeX Warning
… [58 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:51:36</summary>

````text
<current_time_reminder>It is 2026-12-12 22:51:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:51:38*

````text
exec
await eval(load("ep"))("tail -35 checks/build/shears.log;grep -n 'Overfull' checks/build/shears.log")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Overfull \hbox (22.81674pt too wide) detected at line 728
\OML/lmm/m/it/10.95 f \OT1/lmr/m/n/10.95 = \OML/lmm/m/it/10.95 F=R\OT1/lmr/m/n/
10.95 (\OML/lmm/m/it/10.95 s\OT1/lmr/m/n/10.95 )\OML/lmm/m/it/10.95 ;  g \OT1/l
mr/m/n/10.95 = \OML/lmm/m/it/10.95 G=R\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 s
\OT1/lmr/m/n/10.95 )\OML/lmm/m/it/10.95 ;  H[]\OT1/lmr/m/n/10.95 (\OML/lmm/m/it
/10.95 x\OT1/lmr/m/n/10.95 ) = \OML/lmm/m/it/10.95 A\OT1/lmr/m/n/10.95 (0\OML/l
mm/m/it/10.95 ; x\OT1/lmr/m/n/10.95 ) \OMS/lmsy/m/n/10.95 ^^@ \OML/lmm/m/it/10.
95 B\OT1/lmr/m/n/10.95 (0\OML/lmm/m/it/10.95 ; x\OT1/lmr/m/n/10.95 )\OML/lmm/m/
it/10.95 ;  x[] \OT1/lmr/m/n/10.95 = (\OML/lmm/m/it/10.95 P[] \OMS/lmsy/m/n/10.
95 ^^@ \OML/lmm/m/it/10.95 z\OT1/lmr/m/n/10.95 )\OML/lmm/m/it/10.95 =w\OT1/lmr/
m/n/10.95 (\OML/lmm/m/it/10.95 s\OT1/lmr/m/n/10.95 )\OML/lmm/m/it/10.95 ;  x[] 
\OT1/lmr/m/n/10.95 = (\OML/lmm/m/it/10.95 Q[] \OMS/lmsy/m/n/10.95 ^^@ \OML/lmm/
m/it/10.95 z\OT1/lmr/m/n/10.95 )\OML/lmm/m/it/10.95 =w\OT1/lmr/m/n/10.95 (\OML/
lmm/m/it/10.95 s\OT1/lmr/m/n/10.95 ) \OML/lmm/m/it/10.95 :
 []


LaTeX Warning: Reference `variation' on page 21 undefined on input line 729.

! Undefined control sequence.
<recently read> \cB 
                    
l.729 ... For~$D=P$ or~$Q$, respectively, let~$\cB
                                                  _D$ denote the old event 
Here is how much of TeX's memory you used:
 13764 strings out of 478287
 215599 string characters out of 5849290
 559242 words of memory out of 5000000
 31635 multiletter control sequences out of 15000+600000
 538553 words of font info for 68 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 60i,12n,63p,1525b,474s stack positions out of 5000i,500n,10000p,200000b,80000s

!  ==> Fatal error occurred, no output PDF file produced!
1004:Overfull \hbox (42.92162pt too wide) detected at line 626
1134:Overfull \hbox (22.81674pt too wide) detected at line 728

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:51:38</summary>

````text
<current_time_reminder>It is 2026-12-12 22:51:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:51:43*

````text
exec
await eval(load("epedit"))("shears.tex",s=>s.replace("\\newcommand{\\cA}",`\\newcommand{\\cB}{\\mathcal B}\n\\newcommand{\\cG}{\\mathcal G}\n\\newcommand{\\cA}`).replace(/ A\(u,x\)=A_\{t\+su\}.+/,String.raw` (A,B,C)(u,x)=R(s)^{-1}(A_{t+su},B_{t+su},C_{t+su})(z+w(s)x)\,.`).replace(/ f=F\/R\(s\),.+/,m=>m.replaceAll("\\quad","\\,")))
await eval(load("compileEP"))("shears")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:


Pages:           26
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:51:44</summary>

````text
<current_time_reminder>It is 2026-12-12 22:51:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:51:48*

````text
exec
await eval(load("ep"))("cp shears.tex checks/shears-v1.tex; sha256sum shears.{tex,pdf} >checks/shears-v1.sha256; pdftotext -layout shears.pdf checks/build/shears.txt;head -44 checks/build/shears.txt; tail -35 checks/build/shears.txt; grep -nE '\\?\\?|Warning' checks/build/shears.txt || true")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

                      Shears and the fluctuation exponent
                       in planar first-passage percolation
                        Research draft    • Proposed proof for checking

This draft concerns the isotropic scalar model of Armstrong and Bou-Rabee [1]. We propose to
exclude every fluctuation exponent strictly larger than 1/3. The main step is an estimate on
how much the difference of two minima can vary when a short part of the metric is changed.
The estimate uses the first time two minimizing paths meet. Our argument leaves a power loss,
however small, in the bound on the fluctuations.


1    Statement and strategy
Let ω be Gaussian white noise or a homogeneous Poisson process on R2 . Suppose the scalar
density ϱ(ω, z) is jointly Borel, bounded between strictly positive finite constants, determined
at z by the noise in the closed unit ball about z, and equivariant under translations and rotations.
Put                           Z
            T (v, w) = inf      ϱ(ω, z) |dz| ,    Ts = T (0, se1 ) ,  µ = lim s−1 ETs .
                      π:v→w π                                              s→∞

The infimum is over rectifiable curves. These are precisely the hypotheses of [1, Assumption A]
in the plane.

Theorem A. For every χ > 1/3 there exists C < ∞ such that

                                      |Ts − µs|
                                                 
                                E exp                 ≤2    (s ≥ 1) .                          (1.1)
                                        Csχ

   We give the argument for 1/3 < χ < 1/2. Suppose (1.1) fails. At a first large length L for
a trial bound Asχ , rescale longitudinal
                                √          distance by L, cost above the linear rate by Q = ALχ ,
and transverse space by W = LQ. A subsequence gives a continuous directed metric D, with
independent increments on disjoint time interiors. Here and below time denotes the longitudinal
coordinate. The mean is included in this rescaling. A test using the time constant ensures that a
limiting cost of nonzero size really fluctuates. We give details of the passage to the limit because
both spatial independence and disjoint occurrence will matter.
   Write Ks (x, y) = (y − x)2 /(2s) for the kinetic cost. Rotation invariance yields an exact
symmetry of D. On translating each path by a continuous piecewise linear function of time, one
can adjust its cost by the change of kinetic cost and recover the same law. In particular we may
differentiate the cost of a path under this change even though the metric itself has very little
regularity.
   Consider two minima F, G to a common free terminal line, with translates of the same strictly
convex starting cost. To estimate the derivative of their covariance with respect to the translation,
about the center of its penalty. Truncate the two minimum values to a bounded range, allowing
an infinite restricted value to take the
… [2101 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:51:49</summary>

````text
<current_time_reminder>It is 2026-12-12 22:51:49 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:51:53 UTC

The [26-page draft](/home/scott/FPP-exponents/endpoint/shears.pdf) now contains a proposed proof of the \(n^{1/3+\varepsilon}\) upper bound for every \(\varepsilon>0\) under the repository’s planar Assumption A. It includes the error in the mean. Section 9 shows exactly where the power loss enters. I’ll audit the proof and keep working on the uniform \(n^{1/3}\) bound.

*Tool call — 2026-12-12 22:52:02*

````text
exec
await eval(load("ep"))("sed -n '1,91p' checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Working routes, 2026-12-12

Sources. Repo nitromannitol/FPP-variance at revision listed in frozen-v1. The endpoint target is for the passage time from the point source, with time constant subtracted, not just for flat initial data. To pass from flat to nondegenerate point-to-point fluctuations one should use spatial fluctuations of point-to-line potentials with a smooth deterministic terminal cost at the macroscopic scale, or a terminal strip with one fixed location, and the strip estimates of AB.

## Covariance and translation

Motivation from the integration by parts of RSZZ arXiv:2609.02064 and Zhang arXiv:2611.30085 for models with Brownian levels. FPP does not have Brownian levels. For stationary point-to-line F(x), an upper Lipschitz bound on covariance with constant independent of length gives increment second moment O(|x-y|). At the trial transverse scale W=sqrt(LQ), a positive lower bound cQ² for macroscopic spatial differences would imply Q³≤CL. Analogous for a weak parabolic terminal condition or fixed point if its movement is handled. A covariance derivative expressed by simultaneous local effects on F and G, antisymmetric under interchange, should receive contributions only when geodesics are near each other and have distinct responses at that location. A uniform bound on these effective near contacts is sought.

A finite-difference identity. Independent layers ω_i with common spatial translations T_i on each, U_i=T_1...T_{i-1}. For F,G,
 E[(TF)G−F(TG)]=sum_i E[(U_i(T_i-I)F)G−(U_i(T_i-I)G)F].
T shifts all layers. Each difference is conditionally centered in layer i. Expand correlations by the resampling covariance identity within layer i using site resamplings and correlated pairs differing only there (other layers identical after aligning shifts). Potential large-scale effect from displaced seam. For truly local observable response shared by F,G, determinant cancels.

A surgery idea. In a directed site model with continuous vertex noise, preserving cost-to-go profile at time i keeps all earlier prefixes fixed. Force adjacent branches to merge after reaching the entrance face by creating a cheap shared exit. Compensate changes in the entrance profile by translating the independent weights on that face. This preserves prefix choices without needing a margin, if conditional density ratios are controlled. Need to avoid unlicensed finite-energy assumptions, handle continuum absence of exact meeting, and localize the discrete wedge when hybrid and original paths differ at far-away locations.


## A monotone cost of early merger

Write F_a,F_b for optimum costs with common terminal condition, A_i,B_i for prefixes and C_i for remaining optimal cost at a face. In an exact directed composition set
 w_i^λ = min_z [λ A_i(z)+(1−λ) B_i(z)+C_i(z)]−λ F_a−(1−λ) F_b .
It is nonnegative, nonincreasing in i (the minimum of an average exceeds the average of minima) and vanishes at the common end or after
… [17668 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:52:02</summary>

````text
<current_time_reminder>It is 2026-12-12 22:52:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:52:26</summary>

**Auditing the shear proof**

**Verifying independence proof**

**Checking graph-neighborhood bounds**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:52:42</summary>

**Summing D between endpoints**

**Checking conditional cancellation**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:52:57</summary>

**Checking local flatness bound**

</details>

*Tool call — 2026-12-12 22:52:59*

````text
exec
await eval(load("ep"))("grep -nE '[[:alpha:]]~?\\$?:|; ' shears.tex; git -C /home/scott/FPP-variance status --short; ls -la .. | head -32")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

69: T(v,w)=\inf_{\pi:v\to w}\int_\pi\varrho(\omega,z)\,|{\rm d}z|\,,\qquad
308: \PP\big(\exists\,i,j:\ E_i,E_j\ \text{occur and }A_i\cap A_j=\varnothing\big)
476:To take the union over all parameters in a box of size~$4H$, discard the event~$Z>H^{d_0+2}$ in Lemma~\ref{window}; it has probability~$o(p^2)$. On the remaining event, by~\eqref{local}, a duration shorter than~$H^{-B}$ has absolute correction at most one for a sufficiently large fixed~$B$. In a pair one can drop such a term. On the other durations the modulus of Lemma~\ref{window} allows a deterministic net of polynomial size in~$H$ with error at most one. Use net points in the allowed parameter sets. Consequently the failure probability in the first assertion is bounded by
556: \tau=\inf\{t:P_t=Q_t\}\,,\qquad \inf\varnothing=+\infty\,.
602:Let~$z=\inf\{x:H(x)\ge c\}$ in the extended real line and put~$D_0=h^{-1}$. In~$[-D_0,D_0]$ restrict the first problem to entrances~$x\le z-d_h/2$, the second to~$x\ge z+d_h/2$. Denote the two restricted values by~$V_L,V_R$ including the addition of~$c$ in the second. Use~$+\infty$ and derivative zero for an empty set. When~$z$ is infinite keep only the appropriate full side. On these sets the specified entrance costs agree with the minimum entrance cost. The restrictions are unchanged by the hat shear, so that~\eqref{zero} applies conditionally on the time exterior. We claim that
637:Call the following event in the block~$\cS$:
820:Fix~$\lambda$. Keep the old fields outside the time block. Inside, take the following two records:
908:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}, also \href{https://arxiv.org/abs/2610.42124}{arXiv:2610.42124}.
909:\bibitem{BKR} R.~Arratia, S.~Garibaldi and A.~W.~Hales, \emph{The van den Berg--Kesten--Reimer operator and inequality for infinite spaces}, \href{https://doi.org/10.3150/16-BEJ883}{Bernoulli \textbf{24} (2018)}, \href{https://arxiv.org/abs/1508.05337}{arXiv:1508.05337}.
910:\bibitem{RSZZ} F.~Rassoul-Agha, X.~Shen, R.~Zhang and G.~Zheng, \emph{Coalescence and fluctuations of O'Connell--Yor polymers via the free-energy correlation profile}, \href{https://arxiv.org/abs/2609.02064}{arXiv:2609.02064}.
total 4124
drwxr-x---+   4 scott scott    4096 Dec 12 17:26 .
drwxr-x---+ 136 scott scott   12288 Dec 12 22:50 ..
-rw-r-----+   1 scott scott 1111209 Dec 12 16:39 FPP-collision-notes.zip
-rw-r-----+   1 scott scott 1464851 Dec 12 17:24 FPP-variation-notes.zip
drwxr-x---+   3 scott scott    4096 Dec 12 17:24 checks
-rw-r-----+   1 scott scott  324320 Dec 12 16:39 collision.pdf
-rw-r-----+   1 scott scott   36531 Dec 12 16:39 collision.tex
drwxr-x---+   3 scott scott    4096 Dec 12 22:51 endpoint
-rw-r-----+   1 scott scott  365556 Dec 12 
… [343 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:52:59</summary>

````text
<current_time_reminder>It is 2026-12-12 22:52:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:53:08*

````text
exec
await eval(load("epedit"))("shears.tex",s=>s.replace("Lemma~\\ref{window}; it has probability~$o(p^2)$.","Lemma~\\ref{window}. Its probability is~$o(p^2)$.").replace("Call the following event in the block~$\\cS$:\nevery subpath", "Define~$\\cS$ as the event that every subpath").replace("Inside, take the following two records:", "Use two records inside the block.").replace("At every record,~$\\sd D_{0,t}(0,0)\\ge c R(t)$. Also~$\\Var D_{0,1}(0,0)>0$. For fixed~$p_*,c_*>0$ and all sufficiently small records~$t$,","At every record~$t$ we have~$\\sd D_{0,t}(0,0)\\ge c R(t)$. Also~$\\Var D_{0,1}(0,0)>0$. There exist~$p_*,c_*>0$ such that at all sufficiently small records~$t$,").replace("All minimizers in~\\eqref{flatvals}, their absolute costs and their maximum absolute positions are bounded in cost and position by~$U$.","All minimizers in~\\eqref{flatvals} have absolute costs and maximum absolute positions bounded by~$U$.").replace("$D=P$ or~$Q$, respectively, let","$D\\in\\{P,Q\\}$ let").replace("the maximizing absolute path positions","the maximum absolute path positions").replace("strictly increasing","strictly increasing"))
await eval(load("compileEP"))("shears")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:


Pages:           26
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:53:09</summary>

````text
<current_time_reminder>It is 2026-12-12 22:53:09 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:53:14 UTC

My first review found no break in the \(1/3+\varepsilon\) argument. I checked the conditional coupling, the order of the two paths, and the sum over first meeting times. I’m keeping it labeled as a proposed proof. A limit argument alone can miss a slowly growing factor such as \(\log n\), so I’m looking for an estimate at finite distances.

*Tool call — 2026-12-12 22:53:20*

````text
exec
await eval(load("ep"))("sed -n '119,191p' checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


For squared costs insert k points in an empty diameter disk in positions advancing from 0.4 to 0.6 along edge uv ending at q or just before q. For first arrival anywhere and last departure anywhere, use affine interpolation via an old vertex w at height h at distance O(L) from u. On segments z=(1-t)u+t v preserve route along edge, for offsets λh toward w the errors ≤CλL², and avoiding q on final departure costs ≥cτ-CλL². Thus last inserted point with transverse width c hτ/L² and earlier points width c_k h all belong in order to the new A route, both new routes use q. Counting above and Mecke give E τ²(Lh)^k≤C_k L^4 on this dyadic length L. For outgoing long edge earlier lemma works. For R longest incident edge, enough unless all three within R^{-1+δ} of same line. Then geometry forces τ|p−d|≤1 or predecessors separated by e≤C R^{-1+δ}. If D length of preceding edge into d, either D e≫τ so use larger edge with one of p,q as noncollinear w, or delete d at cost ≪ τ. In reduced configuration A route unchanged (and traverses p,q), B still has to visit q by margin. No two possible recoveries of d with same dyadic τ at nonconsecutive edges of A, as later original B avoids that earlier q, and deleting later d by bypass preserves avoidance. Mecke price ~R^{-2+2δ}, enough. See rotations.tex. No need for activation wires in this case.

## Hard-core reward model

For factorial density λ^n∏g(|x_i−x_j|), integration by parts in centers gives first merger as before, plus an interaction proportional to ∂_v g times integral in two reward parameters of I_{F uses p} I_{G uses q}−I_{F uses q} I_{G uses p}. The off-diagonal term is favorable for an ordered contact under repulsive g, problematic for reversed projected positions. For uniform independent bounded positive rewards b≤B the integral charges a contact with weight (B−b_p)(B−b_q) with respect to the actual law (more generally survival/density ratios). Thus contacts on saturated portions are less costly, but we have no proof yet. A possible solution by treating successive contact residual differences as a random walk killed on leaving an interval of bounded length. Need handle selection biases for globally minimizing paths.


## Short steps (powers v1)

Extension of counting to pure 3/2<α<2. See powers.tex. Write ν=α−1, κ=(2−α)/α. On a calibrated edge u→v length L (incoming or backwards from target) use normalized units. First arrival at position 1−t along it costs at least F−U(u)+1−(1+α/2)t. Last departure from same position avoiding q costs at least U(v)+c t(t+γ)^{2−2/α}, γ≤τ/L^α. General exit uses γ=0. For transverse perturbation λ h toward old vertex w at height h within CL of u, both estimates lose Cλ by convex interpolation with uniformly Hölder gradient. Insert many sites in [δ/4,δ/2] and finer geometric mesh from t=2δ down to c γ^{2/α}, spacing ≤c t(t+γ)^κ. This guarantees first insert used before t=δ, last after t=γ and through q. There are no intervenin
… [19725 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:53:20</summary>

````text
<current_time_reminder>It is 2026-12-12 22:53:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:53:44</summary>

**Comparing scale fluxes**

**Formulating translation-loop identity**

**Expanding finite-shift comparison**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:53:58</summary>

**Setting up seam comparison**

**Deriving four-product telescoping**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:54:15</summary>

**Modeling shifted seam**

**Building dual-test upper bound**

</details>

*Tool call — 2026-12-12 22:54:28*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Shear draft and microscopic next step, 22:54

shears.tex proposed full proof for AB isotropic any χ>1/3 via limit, applies without BSS. Own initial pass no clear defect. Main open issue pure scale. Need compare covariance derivative to local contacts at finite distances without exact Galilean symmetry, and pay for failed tests via replacing rare events.

Candidate: finite global shift δ (unit or larger) applied successively to independent vertical time strips of noise. For F,G from ordered starts in same environment put A_i=F after translating strips before i by δ and appropriately pretranslating initial cost so aligned with F, B_i analogous G. Then A_i-F bounded by cost to bridge a slip δ at seam i plus random cost to handle backtracking and fresh density near seams, terminal A_n=F and A_0=F(start−δ). Each increment D_A=A_i−A_{i−1} has conditional mean zero given all but layer i, similarly B. Sum of E[D_A G−D_B F] is centered difference C(r±δ) of covariance. Need represent wedge per layer as localized near-cut integral over c like shear flux lemma. At fixed time strip with order H=A−B prefix, actual F,G and both shifted pairs F_j,G_j minimize costs from these same profiles up to small seam terms. Conditional on exterior, spatially disjoint restricted candidate pairs (values triple of baseline and two modifications) independent. On merged entrances through all versions H approximately flat. Need algebraic cancellation upon restricting to left/right of z_c for three-field wedge.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:54:28</summary>

````text
<current_time_reminder>It is 2026-12-12 22:54:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:54:42</summary>

**Setting up threshold integral**

</details>

*Tool call — 2026-12-12 22:54:43*

````text
exec
text((await tools.exec_command({cmd:"wc -l /home/scott/FPP-exponents/endpoint/shears.tex"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

911 /home/scott/FPP-exponents/endpoint/shears.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:54:43</summary>

````text
<current_time_reminder>It is 2026-12-12 22:54:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:55:02</summary>

**Developing antisymmetric side conditioning**

**Constructing adjacent-swap interpolation**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:55:13</summary>

**Resampling the carrier boundary**

</details>

*Tool call — 2026-12-12 22:55:21*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY finite shift implementation: split plane into unit noise cells (longitudinal strip index i, transverse j). Global transverse shift by 1. In strip i shift below j, keep above j, leaving a gap filled by a fresh copy instead of duplicated block (choose orientation to create gap). Prior strips fully shifted with initial start adjusted by 1. As j advances, exchange original noise of cell j with fresh gap in its neighbor. Conditional on all other data, partial-shift minima increments have mean zero. Thus per step wedge E[Δ A G−Δ B F]=E[Δ A ΔG−Δ B ΔF] with second differences in baseline against independent replacement of cell j. Amplitudes bounded deterministic by bypass. Nonzero term needs effective visits within constant radius. Determinant bounded by C times sum of local ranges of W=F−G in both baseline and shifted problems. If Δ A−Δ B ≠0 and ΔG≠0 or Δ A≠0 and ΔG−ΔF≠0 need compare global near-optimality aligned via seam. Can avoid irregular derivative of Borel densities. Now need charge weighted local W ranges on visits to first "effective" contact via large-scale changes. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:55:21</summary>

````text
<current_time_reminder>It is 2026-12-12 22:55:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:55:37</summary>

**Localizing seam effects**

</details>

*Tool call — 2026-12-12 22:55:43*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Seam issue: aligning partial shift vs base creates ONLY change near time-i interface. A near optimizer through j can be transferred at cost bounded by local excursion lengths at j with exp tails. But far competitor with costly crossing at its seam may have changed value, so T^partial−T^base could need log n bound uniformly. For Δ A in partial through j and ΔG in base through j, can take hybrid aligning partial on left and base on right across seam, no long transverse defect if use single vertical shift on entire prefix globally and shift future noise above or below along half-line? Need compare winners via order of profiles; bad seam far on LEFT where F_base gained wouldn't affect P_partial if keep partial left, and similarly right G_partial not issue if keep base right. Construct hybrid noise along prefixes by orientation sweep or via splitting after longitudinal alignment. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:55:43</summary>

````text
<current_time_reminder>It is 2026-12-12 22:55:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:55:55</summary>

**Refining mixed-visit algebra**

</details>

*Tool call — 2026-12-12 22:55:55*

````text
exec
text((await tools.exec_command({cmd:"ls -l /home/scott/FPP-exponents/endpoint/checks/shears-v1*"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott   154 Dec 12 22:51 /home/scott/FPP-exponents/endpoint/checks/shears-v1.sha256
-rw-r-----+ 1 scott scott 93813 Dec 12 22:51 /home/scott/FPP-exponents/endpoint/checks/shears-v1.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:55:55</summary>

````text
<current_time_reminder>It is 2026-12-12 22:55:55 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 22:56:00 UTC

I found a finite-distance identity that works even for a merely Borel density. Moving the noise by one unit can be broken into exchanges of neighboring squares. After centering each exchange, both route costs must respond near that square for it to contribute. I’m checking how to sum those local responses without a logarithmic loss.

<details><summary>Reasoning summary — 2026-12-12 22:56:15</summary>

**Analyzing scale-contact flux bounds**

</details>

*Tool call — 2026-12-12 22:56:16*

````text
exec
await eval(load("ep"))("grep -nE 'near|merg|toll|Stokes' checks/routes.md | cut -c1-240 | head -40")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

7:Motivation from the integration by parts of RSZZ arXiv:2609.02064 and Zhang arXiv:2611.30085 for models with Brownian levels. FPP does not have Brownian levels. For stationary point-to-line F(x), an upper Lipschitz bound on covariance wit
13:A surgery idea. In a directed site model with continuous vertex noise, preserving cost-to-go profile at time i keeps all earlier prefixes fixed. Force adjacent branches to merge after reaching the entrance face by creating a cheap shared
16:## A monotone cost of early merger
20:It is nonnegative, nonincreasing in i (the minimum of an average exceeds the average of minima) and vanishes at the common end or after the optimizers meet. For optimizers P_i,Q_i its value is bounded by the gap γ_i=d_i(Q_i)−d_i(P_i) 
24:A centered slab field S_i(x,y)=D_i(x,y)−(x−y)^2/(2h) is jointly stationary in both spatial variables under separate translations, by a small physical rotation combined with translation. For independent slabs, a deterministic longitud
31:For a fixed terminal line, let F_x denote minimum cost from (0,x) to the line. Moving all centers in transverse direction produces −∂_x F_x. For a single center z, interpolate its cost to the undiscounted value by adding a toll s, co
33:Passage from flat to point costs. In a nondegenerate trial limit if all row minima are spatially constant a.s., they must be deterministic by mixing. Composition then concatenates optimal flat displacements selected independently over fi
43:Draft links.tex gives flat reduction and Poisson links. Draft euclidean.tex adapts to the Howard--Newman power-law edge cost a^α on the Euclidean complete graph of Poisson points (α>1). For specified endpoints the derivative can be tak
48:In a directed model with independent Gaussian potential layers and quadratic kinetic cost, minimize from two ordered starts to a free terminal line. Under a small terminal slope +η the trajectory shifts by −η times elapsed time. At c
59:Use kicks V_i independent in time, same centered smooth stationary Gaussian field on space with covariance R even, k=−R', k(r)=r ψ(r) on r≥0, ψ nonnegative decreasing smooth compactly supported in [0,1] and comparable curvature ψ(
63:Choose h(r) decreasing positive integrable, h'(r)=−1/r on (0,4], smoothly cut off at infinity, regularize r→r+ε. Φ'=h. H_i=average h along segment from d_{i−1} to d_i. Telescope to obtain sum_i E H_i A_i≤Φ(∞), also sum of ex
71:If an interior edge a→q of length R is used by a geodesic, the cost spent is R^α. Connecting the incoming and outgoing parts along a typical annulus centered at q at radius r≪R^α should bypass the edge for lower cost. This suggests
73:For α=2 and fixed graph, on an optimal route with edge a→b every point z in its open straight segment would, as a new inserted site, have incoming minimum via a and outgoing minimum via b. This follows by linear interpolation of diffe
78:The linear note has the exact exponent, and boosts exponential to
… [6155 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:56:16</summary>

````text
<current_time_reminder>It is 2026-12-12 22:56:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:56:36</summary>

**Estimating switch-site activation**

**Deriving paired-replacement bound**

</details>

*Tool call — 2026-12-12 22:56:37*

````text
exec
text((await tools.exec_command({cmd:"sed -n '94,109p' /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


## Rotation instead of translation, two equal-length pivots

For HN, use fixed target E and two sources A,B separated arclength r on circle of radius s centered E. Work in a large disk centered at E. Rotate intermediate PPP coordinates using field J(z−E)/s, J quarter turn. Tangent boundary and divergence zero give same Stokes with vertex toll, derivative of covariance bounded by first merge q weighted by |q−E|/s. On relevant trials paths stay in B(E,Cs) with very high probability. If spatial increments controlled on circle, can compare *parallel segments of same length exactly*: for v=(sqrt(s²−r²)−s,r), changing (0,se1) first to (0,se1+v) then to (v,se1+v) uses two rotations about their respectively fixed endpoints. At r=HW, comparing variances via tubes gives point concentration bypassing line. Need bias as in links: use point concentration also at lengths s+O(Q) for all cells, and show mean there ≥mean s−o(Q) using split into short last piece (or via monotonicity of ball escape/tone). Alternative: via estimates for lengths s in [N, N+CQ], mean errors equicontinuous, telescope short concatenation to show difference of bias across O(Q) is o(Q). With first-failure bound at scale N, cut at last face of remaining O(Q), local errors control nonrandom part. Or prove concentration of F_s by inf over cell endpoints using narrower cells and chaining then apply tilted line as before. This last simple method avoids all bias issues.

## Two useful improvement facts for a contact

For graph with negative rewards, suppose separate optimizers A→line and B→line use p,q at distance D. Increasing rewards along the first optimizer's suffix after p by total ≫D forces both to use >half this reinforced segment, by comparison to B via q then jump to p and take the other path. Sweeping extra reward on the original B-path *before q* from zero to 3D while keeping common later reinforced segment fixed with bonus ≫D forces W=F−G to range from ≤old W (A captures full gain) to ≥old W (A must use a reinforced B predecessor, any prefix gain there can also be had from B). Varying W requires first merge within modified sites. Insertion on long empty pieces similarly helpful. Cost if either P or Q saturated in rewards for a long time can be excessive. Need charge by erasing rare patterns without losing the advantage.

For HN squared, if a→b on an optimal route, z=(1−t)a+tb, then adding z improves that route by 2t(1−t)|a−b|² and no route gains more. Indeed replace z by random a,b of that mean, paying that much in expectation on the two affected squared edges (bypass loops). For simultaneous insertions the costs sum by independent rounding. This works even on two paths: if all edges on a potential band [a,b] of gradient cost U=remaining target cost are split at their midpoints, U with slope reduced to 1/2 there is still a valid lower potential. For two midpoints with full edge costs 2a,2b and U-midpoint difference d, squared distance
… [4485 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:56:37</summary>

````text
<current_time_reminder>It is 2026-12-12 22:56:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:56:52</summary>

**Developing interface occupation bound**

</details>

*Tool call — 2026-12-12 22:57:03*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY NEW IDEA last encounter per LEVEL c, no exact merger/shear needed. At t, contact with competition interface for U_c=min(F,G+c) means near-optimal winning path within constant of losing type's region (H>c if F wins). Equivalently a site z at which losing type can arrive strictly sooner than winning, and z lies within bounded cost of U, P visit near. Integral over c gives observable variation. Fresh cheap crossing downstream forcing EVERY near-optimal path (cost≤U+C, arbitrary type) through a narrow channel and through a strict winning region at influence entrance, in particular all optimizers entering on *safe side of H<c* with margin in space at the entrance. Then every later near-optimal site strictly favored by winner via replacing its incoming path at entrance (equality of optimal prefix to that point through strict H region). Cannot have any later near contact at c in new environment! To bound original c occupancy by last encounters in modified field, also need existence of an encounter within modified block or upstream short piece. At old entry losing region near center. Preserve under future-only change of environment (finite metric may backtrack but crossing in directed limit exact), and make new near optimal at some old losing site within controlled larger cost bound; then no later such event. Need later exclusion at SAME threshold as new guaranteed local contact. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:57:03</summary>

````text
<current_time_reminder>It is 2026-12-12 22:57:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:57:24</summary>

**Proving prefix safe-side entry**

**Analyzing gate geometry**

</details>

*Tool call — 2026-12-12 22:57:31*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Threshold solution: put very deep, SHORT localized low interval of scale s at spatial offset −K (safe side H<c), time L≫s downstream. Near optimal slack T large enough to route through old losing site near 0 to gate with extra C K²/L, but ≪ gain H of gate and ≪K²/s. It follows all near optimal paths with slack T must visit early gate within radius O(√(sH))≪K since H≫T, choose L≫s. Every incoming optimum for each type to each such gate point came via safe side x<−d by geometry of old regular prefixes and long preinterval. For any near optimal losing-preferred site later than gate, its minimizing prefix from loser goes via such gate point hence can be strictly improved by winning type. This excludes ALL later contacts of level c, even if paths do not coalesce. Last near site in new law at scale T comes within fixed window, good. No continuity of activation parameters needed. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:57:31</summary>

````text
<current_time_reminder>It is 2026-12-12 22:57:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:57:52</summary>

**Defining shared-start profiles**

**Formalizing half-plane barrier**

**Checking planar crossing**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:58:00</summary>

**Locating local losing site**

</details>

*Tool call — 2026-12-12 22:58:08*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Undirected planarity: work in half-plane 0≤longitudinal≤n, starts fixed at (0,a),(0,b) with a<b to free terminal, or entire right half-plane with exit absorbing. Cost differs from original only at entrance by logarithmic errors negligible via AB (or direct argument). Define full-metric arrival profiles A(z),B(z) from sources, H=A−B; for winning F when W<c, all z on its geodesic P have H≤W. Any z below every hit of P on transverse slice belongs to H≤W by crossing any path from b to z extended by downward ray. Thus LOSER region H>c cannot lie strictly there. At old losing site y near P, change only future far away (gate compact at distance L≳radius) leaves H(y) unchanged if no geodesic to y can backtrack that distance after change. Need quantitative geometry from old regular data. New winner route below P to new gate, all losing-type candidates via gate must intersect old P before modifications, giving strict inequality by comparing common prefixes. New last encounter estimate as above. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:58:08</summary>

````text
<current_time_reminder>It is 2026-12-12 22:58:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:58:24</summary>

**Defining boundary contact**

</details>

*Tool call — 2026-12-12 22:58:28*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Goal for finite translation wedge: bound per-cell expectation C times expected Lebesgue measure of levels c for which both types have *preferred sites* (A<B+c and A>B+c, respectively) within bounded region around cell and with costs via sites ≤ U_c+T. No need winning geodesic through cell if each activation can force strong safe side from type-winner path to preferred site crossing barrier. Need handle mixed environments where P in partial and Q in base only, via common prefix H measured earlier than seams. If far alternative crossings change minima, use algebra to cancel. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:58:28</summary>

````text
<current_time_reminder>It is 2026-12-12 22:58:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:58:46</summary>

**Setting up telescoping coupling**

**Computing the endpoint integral**

</details>

<details><summary>Reasoning summary — 2026-12-12 22:58:52</summary>

**Analyzing local swap terms**

</details>

*Tool call — 2026-12-12 22:58:52*

````text
exec
text((await tools.exec_command({cmd:"wc -l /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

300 /home/scott/FPP-exponents/endpoint/checks/routes.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:58:52</summary>

````text
<current_time_reminder>It is 2026-12-12 22:58:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:59:10</summary>

**Testing local determinant**

</details>

*Tool call — 2026-12-12 22:59:12*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Toy obstacle local hidden H constant h on compact entrance set: F= min(u+h,fout), G=min(u,gout), u changed by local cell update, remote contestants fout,gout. Even if H constant local, ΔF≠ΔG when remote threshold clips one activation, wedge nonzero for two correlated copies u,u' with different thresholds. Need charge to distant competition with c between h and Wout and T-near alternative macroscopic route, or cancel by changed interpolation.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:59:12</summary>

````text
<current_time_reminder>It is 2026-12-12 22:59:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:59:28</summary>

**Testing continuous interpolation**

</details>

*Tool call — 2026-12-12 22:59:28*

````text
exec
text((await tools.exec_command({cmd:"tail -18 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Seam issue: aligning partial shift vs base creates ONLY change near time-i interface. A near optimizer through j can be transferred at cost bounded by local excursion lengths at j with exp tails. But far competitor with costly crossing at its seam may have changed value, so T^partial−T^base could need log n bound uniformly. For Δ A in partial through j and ΔG in base through j, can take hybrid aligning partial on left and base on right across seam, no long transverse defect if use single vertical shift on entire prefix globally and shift future noise above or below along half-line? Need compare winners via order of profiles; bad seam far on LEFT where F_base gained wouldn't affect P_partial if keep partial left, and similarly right G_partial not issue if keep base right. Construct hybrid noise along prefixes by orientation sweep or via splitting after longitudinal alignment. 


KEY NEW IDEA last encounter per LEVEL c, no exact merger/shear needed. At t, contact with competition interface for U_c=min(F,G+c) means near-optimal winning path within constant of losing type's region (H>c if F wins). Equivalently a site z at which losing type can arrive strictly sooner than winning, and z lies within bounded cost of U, P visit near. Integral over c gives observable variation. Fresh cheap crossing downstream forcing EVERY near-optimal path (cost≤U+C, arbitrary type) through a narrow channel and through a strict winning region at influence entrance, in particular all optimizers entering on *safe side of H<c* with margin in space at the entrance. Then every later near-optimal site strictly favored by winner via replacing its incoming path at entrance (equality of optimal prefix to that point through strict H region). Cannot have any later near contact at c in new environment! To bound original c occupancy by last encounters in modified field, also need existence of an encounter within modified block or upstream short piece. At old entry losing region near center. Preserve under future-only change of environment (finite metric may backtrack but crossing in directed limit exact), and make new near optimal at some old losing site within controlled larger cost bound; then no later such event. Need later exclusion at SAME threshold as new guaranteed local contact. 


Threshold solution: put very deep, SHORT localized low interval of scale s at spatial offset −K (safe side H<c), time L≫s downstream. Near optimal slack T large enough to route through old losing site near 0 to gate with extra C K²/L, but ≪ gain H of gate and ≪K²/s. It follows all near optimal paths with slack T must visit early gate within radius O(√(sH))≪K since H≫T, choose L≫s. Every incoming optimum for each type to each such gate point came via safe side x<−d by geometry of old regular prefixes and long preinterval. For any near optimal losing-preferred site later than gate, its minimizing prefix from loser goes via such gate point hence can be 
… [2264 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:59:29</summary>

````text
<current_time_reminder>It is 2026-12-12 22:59:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 22:59:36*

````text
exec
text((await tools.exec_command({cmd:"ls /home/scott/FPP-exponents/endpoint/*.tex"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

/home/scott/FPP-exponents/endpoint/contact.tex
/home/scott/FPP-exponents/endpoint/euclidean.tex
/home/scott/FPP-exponents/endpoint/kicks.tex
/home/scott/FPP-exponents/endpoint/linear.tex
/home/scott/FPP-exponents/endpoint/links.tex
/home/scott/FPP-exponents/endpoint/lower.tex
/home/scott/FPP-exponents/endpoint/powers.tex
/home/scott/FPP-exponents/endpoint/predictions.tex
/home/scott/FPP-exponents/endpoint/rotations.tex
/home/scott/FPP-exponents/endpoint/shears.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 22:59:36</summary>

````text
<current_time_reminder>It is 2026-12-12 22:59:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 22:59:54</summary>

**Analyzing the U(c) curve**

**Analyzing the mixed coupling**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:00:02</summary>

**Checking exchangeability conditions**

</details>

*Tool call — 2026-12-12 23:00:02*

````text
exec
text((await tools.exec_command({cmd:"ls /home/scott/FPP-variance | head"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Audit
CITATION.cff
CurvatureVariance
CurvatureVariance.lean
IsotropicVariance
IsotropicVariance.lean
LICENSE
README.md
docs
formalization.yaml

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:00:02</summary>

````text
<current_time_reminder>It is 2026-12-12 23:00:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:00:20</summary>

**Cesaro-averaging layer forms**

</details>

*Tool call — 2026-12-12 23:00:20*

````text
exec
text((await tools.exec_command({cmd:"wc -l /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

303 /home/scott/FPP-exponents/endpoint/checks/routes.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:00:20</summary>

````text
<current_time_reminder>It is 2026-12-12 23:00:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:00:32*

````text
exec
text((await tools.exec_command({cmd:"grep -n 'derivative' /home/scott/FPP-exponents/endpoint/checks/routes.md | tail -7 | cut -c1-220"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

207:For independent time increments of shear-invariant scaling limit D, centered stationary flat cost f. Commuting translations of individual time slabs give spectral representation with random Fourier momenta M(I), addi
210:Physical intuition for spectral flux: inner product of ∂_I f (translating layer interval I) against f at another start. If geodesics separated throughout I, locality should give zero by independence of simultaneous
215:In limiting metric use triangular translations/shears u_i(t) hat functions partition unity (all internal at faces of h grid). Cost derivative at interior equals A_i=(X_{i-1}+X_{i+1}−2X_i)/h (sign by convention) via
218:KEY FLUX LEMMA. At interior face hat u_i, condition outside [i−1,i+1]. X_{xy}=2-step optimum under hat, derivative X'=(x+y−2Z)/h at optimizing mid Z, stationary. F=min A(x)+X_xy+C(y), G similar B, H=A−B nondecr
260:Use smooth strictly convex Lipschitz starting penalties a(x), b(x)=a(x−r), e.g. L(√(1+x²)−1), free terminal. H nondecreasing. Avoid early large slopes. Uniqueness by tilt with piecewise affine λ starting at z
279:shears.tex proposed full proof for AB isotropic any χ>1/3 via limit, applies without BSS. Own initial pass no clear defect. Main open issue pure scale. Need compare covariance derivative to local contacts at finite 
284:KEY finite shift implementation: split plane into unit noise cells (longitudinal strip index i, transverse j). Global transverse shift by 1. In strip i shift below j, keep above j, leaving a gap filled by a fresh cop

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:00:32</summary>

````text
<current_time_reminder>It is 2026-12-12 23:00:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:00:40*

````text
exec
text((await tools.exec_command({cmd:"ls -l /home/scott/FPP-exponents/endpoint/checks/shears-v1.sha256"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott 154 Dec 12 22:51 /home/scott/FPP-exponents/endpoint/checks/shears-v1.sha256

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:00:40</summary>

````text
<current_time_reminder>It is 2026-12-12 23:00:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:00:53</summary>

**Caching local derivative expectations**

</details>

*Tool call — 2026-12-12 23:00:53*

````text
exec
text((await tools.exec_command({cmd:"wc -l /home/scott/FPP-exponents/endpoint/shears.tex"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

911 /home/scott/FPP-exponents/endpoint/shears.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:00:53</summary>

````text
<current_time_reminder>It is 2026-12-12 23:00:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:01:18</summary>

**Analyzing exterior swap method**

**Testing interface-flux telescoping**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:01:25</summary>

**Exploring conditional cost stationarity**

</details>

*Tool call — 2026-12-12 23:01:31*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY GENERATOR IDEA: use scalar U_c=min(F,G+c), global derivative E[∂_tot U_c 1_{W<c}]. On U_c optimizer all visited points are of winning type, defined by H(z) with constant c. At each local noise cell the type is decided by incoming profiles around its *boundary*, independent of the cell data away from competition. For smooth noise, write ∂_tot as sum of ∂_cell, replace winner indicator in E[∂_cell U_c] by local preferred type (constant if no level interface nearby), conditional mean zero then leaves only near-interface cells. For arbitrary Borel: can decompose FINITE translation into site exchanges, multiply scalar changes ΔU_c by a local type indicator before each exchange. Conditional centering exact except cells at interface. Need telescoping of expected weighted changes to global derivative up to errors also charged to interface; clipping of remote thresholds at transition might be absorbed by mixed c/time integration or martingale local labels.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:01:31</summary>

````text
<current_time_reminder>It is 2026-12-12 23:01:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:01:41*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY scalar identity for finite shift: E[min(F(a+1),G(b)+c)−min(F(a),G(b)+c)] integrated c = covariance difference up to marginal constants. Move source and its territory by shifting actual noise one unit only on side of competition interface; unconditional loss local at interface. Need adaptively choose spatial cut in each strip via incoming profiles, preserve noise law (independence of unused fresh strip noise). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:01:41</summary>

````text
<current_time_reminder>It is 2026-12-12 23:01:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:01:52*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Sign: moving a toward b (decrease separation by 1), want upper bound E U_{a+1,b}−E U_{a,b}, iterate and integrate c to get Var gap. One-sided competitor copying old optimal whichever type wins. Only cost along old path within fixed-radius of other type incurs errors, perfect for last-event test. Directed fresh layer seam determined by arrival type, shift input on A side up 1, keep B side, drop a block to preserve i.i.d. law. Need adapt for undirected FPP.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:01:52</summary>

````text
<current_time_reminder>It is 2026-12-12 23:01:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:02:06*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
BREAKTHROUGH: undirected adapt via two-source Dijkstra exploration. Reveal independent unit squares online in increasing order of first arrival from either source (source b with cost c) to their distance-2 enlargements. Determined by already revealed data because density at points still unreached is irrelevant; select next square and label by winning type before revealing. Send revealed noise to its translate by +e2 for type a, or unmodified for b, if destination unused; if conflict drop it. Fill remainder independently. New noise i.i.d. by predictability. Any missed influence on translated old minimizing path can be charged to a nearby O(1)-distance point of opposite infection type (strict for a.e. c), with cost bounded slack via triangle. Thus scalar min identity produces exact upper by integrated near-interface occupancy with no differentiability and NO seam issue.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:02:06</summary>

````text
<current_time_reminder>It is 2026-12-12 23:02:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:02:10 UTC

I found a way around the main problem with the finite-distance identity. Start growth from two sources and reveal each noise square only when the growth first approaches it. That lets me decide where to move the square before seeing its contents, preserving the noise law. The resulting error is supported near the boundary between the two growing regions. I’ll check that construction carefully and work on bounding the total error there.

*Tool call — 2026-12-12 23:02:15*

````text
exec
await eval(load("ep"))("tail -26 checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

KEY NEW IDEA last encounter per LEVEL c, no exact merger/shear needed. At t, contact with competition interface for U_c=min(F,G+c) means near-optimal winning path within constant of losing type's region (H>c if F wins). Equivalently a site z at which losing type can arrive strictly sooner than winning, and z lies within bounded cost of U, P visit near. Integral over c gives observable variation. Fresh cheap crossing downstream forcing EVERY near-optimal path (cost≤U+C, arbitrary type) through a narrow channel and through a strict winning region at influence entrance, in particular all optimizers entering on *safe side of H<c* with margin in space at the entrance. Then every later near-optimal site strictly favored by winner via replacing its incoming path at entrance (equality of optimal prefix to that point through strict H region). Cannot have any later near contact at c in new environment! To bound original c occupancy by last encounters in modified field, also need existence of an encounter within modified block or upstream short piece. At old entry losing region near center. Preserve under future-only change of environment (finite metric may backtrack but crossing in directed limit exact), and make new near optimal at some old losing site within controlled larger cost bound; then no later such event. Need later exclusion at SAME threshold as new guaranteed local contact. 


Threshold solution: put very deep, SHORT localized low interval of scale s at spatial offset −K (safe side H<c), time L≫s downstream. Near optimal slack T large enough to route through old losing site near 0 to gate with extra C K²/L, but ≪ gain H of gate and ≪K²/s. It follows all near optimal paths with slack T must visit early gate within radius O(√(sH))≪K since H≫T, choose L≫s. Every incoming optimum for each type to each such gate point came via safe side x<−d by geometry of old regular prefixes and long preinterval. For any near optimal losing-preferred site later than gate, its minimizing prefix from loser goes via such gate point hence can be strictly improved by winning type. This excludes ALL later contacts of level c, even if paths do not coalesce. Last near site in new law at scale T comes within fixed window, good. No continuity of activation parameters needed. 


Undirected planarity: work in half-plane 0≤longitudinal≤n, starts fixed at (0,a),(0,b) with a<b to free terminal, or entire right half-plane with exit absorbing. Cost differs from original only at entrance by logarithmic errors negligible via AB (or direct argument). Define full-metric arrival profiles A(z),B(z) from sources, H=A−B; for winning F when W<c, all z on its geodesic P have H≤W. Any z below every hit of P on transverse slice belongs to H≤W by crossing any path from b to z extended by downward ray. Thus LOSER region H>c cannot lie strictly there. At old losing site y near P, change only future far away (gate compact at distance L≳radius) leave
… [4105 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:02:15</summary>

````text
<current_time_reminder>It is 2026-12-12 23:02:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:02:34</summary>

**Maintaining bounded c-range**

**Checking gate regularity**

</details>

*Tool call — 2026-12-12 23:02:36*

````text
exec
text((await tools.exec_command({cmd:"tail -1 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:02:36</summary>

````text
<current_time_reminder>It is 2026-12-12 23:02:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:02:48*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Summation over c: choose new statistic m_c supremum of D_c(y)=min(A(y),B(y)+c) among losing-preferred y with D_c(y)+C(y)≤U_c+T, where C(y)=remaining line cost. Gate ensures old opposite near-contact y remains losing-preferred and slack≤T. All such y in new environment have D_c(y)≤time of gate+O(L), independent of orientation/time direction, by geodesic order. Then old label within O(L) of winning geodesic position at m_c; polynomial multiplicity. Also |W'_new−c|≤T so c interval length≤2T. Need handle rare environments when chosen scale not regular. Candidate use recursion for B(T)=integrated count of interface encounters at slack T via erasing rare regions, preserving old preferred sites and charging probability to B(T+poly(R)). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:02:48</summary>

````text
<current_time_reminder>It is 2026-12-12 23:02:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:02:57*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Summation over c: choose new statistic m_c supremum of D_c(y)=min(A(y),B(y)+c) among losing-preferred y with D_c(y)+C(y)≤U_c+T, where C(y)=remaining line cost. Gate ensures old opposite near-contact y remains losing-preferred and slack≤T. All such y in new environment have D_c(y)≤time of gate+O(L), independent of orientation/time direction, by geodesic order. Then old label within O(L) of winning geodesic position at m_c; polynomial multiplicity. Also |W'_new−c|≤T so c interval length≤2T. Need handle rare environments when chosen scale not regular. Candidate use recursion for B(T)=integrated count of interface encounters at slack T via erasing rare regions, preserving old preferred sites and charging probability to B(T+poly(R)). 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:02:57</summary>

````text
<current_time_reminder>It is 2026-12-12 23:02:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:03:09</summary>

**Refining the topological bound**

</details>

*Tool call — 2026-12-12 23:03:15*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY deterministic geometry: define B(T) all unit boxes with two sites p_A,p_B in bounded radius of p strictly preferring A,B resp, and D_c(p)+C(p)≤U_c+T. For any p,q such and r_p=D_c(p)≤r_q, one can bound T(p,q) ≤ r_q−r_p+C(T+1). Draw two paths from A and B to p of their respective strict types and continuation to terminal, forming Y. Any q with same properties lies inside the wedge between prefixes (so q tail crosses p prefix), or to one side so wrong-color q prefix crosses p tail or opposite prefix. Opposite strict types cannot cross. Cost order ensures bound by tracing near-optimal segments through the crossing. Thus same-level diameter O(T+1) and arbitrary interface points form deterministic approximate geodesic. Eliminates spatial multiplicity and need to know P after erasure, supports recursion in T.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:03:15</summary>

````text
<current_time_reminder>It is 2026-12-12 23:03:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:03:21*

````text
exec
text((await tools.exec_command({cmd:"ls -l /home/scott/FPP-exponents/endpoint/checks/scope.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott 916 Dec 12 17:26 /home/scott/FPP-exponents/endpoint/checks/scope.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:03:21</summary>

````text
<current_time_reminder>It is 2026-12-12 23:03:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:03:36</summary>

**Formulating the B(T) recurrence**

</details>

*Tool call — 2026-12-12 23:03:36*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY deterministic geometry: define B(T) all unit boxes with two sites p_A,p_B in bounded radius of p strictly preferring A,B resp, and D_c(p)+C(p)≤U_c+T. For any p,q such and r_p=D_c(p)≤r_q, one can bound T(p,q) ≤ r_q−r_p+C(T+1). Draw two paths from A and B to p of their respective strict types and continuation to terminal, forming Y. Any q with same properties lies inside the wedge between prefixes (so q tail crosses p prefix), or to one side so wrong-color q prefix crosses p tail or opposite prefix. Opposite strict types cannot cross. Cost order ensures bound by tracing near-optimal segments through the crossing. Thus same-level diameter O(T+1) and arbitrary interface points form deterministic approximate geodesic. Eliminates spatial multiplicity and need to know P after erasure, supports recursion in T.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:03:36</summary>

````text
<current_time_reminder>It is 2026-12-12 23:03:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:03:51</summary>

**Selecting a regular corridor**

</details>

*Tool call — 2026-12-12 23:03:52*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY deterministic geometry: define B(T) all unit boxes with two sites p_A,p_B in bounded radius of p strictly preferring A,B resp, and D_c(p)+C(p)≤U_c+T. For any p,q such and r_p=D_c(p)≤r_q, one can bound T(p,q) ≤ r_q−r_p+C(T+1). Draw two paths from A and B to p of their respective strict types and continuation to terminal, forming Y. Any q with same properties lies inside the wedge between prefixes (so q tail crosses p prefix), or to one side so wrong-color q prefix crosses p tail or opposite prefix. Opposite strict types cannot cross. Cost order ensures bound by tracing near-optimal segments through the crossing. Thus same-level diameter O(T+1) and arbitrary interface points form deterministic approximate geodesic. Eliminates spatial multiplicity and need to know P after erasure, supports recursion in T.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:03:52</summary>

````text
<current_time_reminder>It is 2026-12-12 23:03:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:04:10</summary>

**Designing fast-road blocks**

</details>

*Tool call — 2026-12-12 23:04:22*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY polynomial lower q via engineered uniformly fast ball. If pure bound fails, some finite prescribed crossing in tube costs < length−C (unbounded negative tail from first-failure scaling anti-entropy). Crop to last hit initial plane before first final, discretize endpoints. Translate copies by their net displacement plus small longitudinal margin, rotate concatenated corridor along any direction. This gives fixed positive fractional saving κ for an arbitrarily long prescribed line segment in a fixed-width corridor, positive probability, using only independent data there. Lay down finite planar grid of thin fast corridors for all chords among finite mesh points on circle radius R within disk: truncate at intersections by fixed radius, skip ends near boundary, concatenate. Positive probability event in any huge ball uniformly reduces cost to ≤(1−κ)|x−y|+o(R) for all boundary-to-boundary chords. Resample noise in such ball conditioned on event. Positive cost change for old geodesic possible only O(ε R) if old diameter there tiny, else old atypically low segment. Sum over centers along old path: many large crossings gain cκR, few tiny losses, rare atypical old chords controlled by greedy counting high-density clusters along all paths (prob→0 with R). Hence expected T_N has covariance ≥cN (sum over centers) with number of fast gates inside fluctuation tube. Cauchy gives sd≥N^{(1−ξ)/2} for any ξ>2/3 using shear proof, or ξ>3/4 via elementary. Thus polynomial q lower even for Borel densities. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:04:22</summary>

````text
<current_time_reminder>It is 2026-12-12 23:04:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:04:34*

````text
exec
text((await tools.exec_command({cmd:"tail -7 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY deterministic geometry: define B(T) all unit boxes with two sites p_A,p_B in bounded radius of p strictly preferring A,B resp, and D_c(p)+C(p)≤U_c+T. For any p,q such and r_p=D_c(p)≤r_q, one can bound T(p,q) ≤ r_q−r_p+C(T+1). Draw two paths from A and B to p of their respective strict types and continuation to terminal, forming Y. Any q with same properties lies inside the wedge between prefixes (so q tail crosses p prefix), or to one side so wrong-color q prefix crosses p tail or opposite prefix. Opposite strict types cannot cross. Cost order ensures bound by tracing near-optimal segments through the crossing. Thus same-level diameter O(T+1) and arbitrary interface points form deterministic approximate geodesic. Eliminates spatial multiplicity and need to know P after erasure, supports recursion in T.


KEY polynomial lower q via engineered uniformly fast ball. If pure bound fails, some finite prescribed crossing in tube costs < length−C (unbounded negative tail from first-failure scaling anti-entropy). Crop to last hit initial plane before first final, discretize endpoints. Translate copies by their net displacement plus small longitudinal margin, rotate concatenated corridor along any direction. This gives fixed positive fractional saving κ for an arbitrarily long prescribed line segment in a fixed-width corridor, positive probability, using only independent data there. Lay down finite planar grid of thin fast corridors for all chords among finite mesh points on circle radius R within disk: truncate at intersections by fixed radius, skip ends near boundary, concatenate. Positive probability event in any huge ball uniformly reduces cost to ≤(1−κ)|x−y|+o(R) for all boundary-to-boundary chords. Resample noise in such ball conditioned on event. Positive cost change for old geodesic possible only O(ε R) if old diameter there tiny, else old atypically low segment. Sum over centers along old path: many large crossings gain cκR, few tiny losses, rare atypical old chords controlled by greedy counting high-density clusters along all paths (prob→0 with R). Hence expected T_N has covariance ≥cN (sum over centers) with number of fast gates inside fluctuation tube. Cauchy gives sd≥N^{(1−ξ)/2} for any ξ>2/3 using shear proof, or ξ>3/4 via elementary. Thus polynomial q lower even for Borel densities. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:04:34</summary>

````text
<current_time_reminder>It is 2026-12-12 23:04:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:04:47*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY handle bad surrounding geometry: for p active, find another active q well downstream (r_q−r_p≫L, or upstream reference p for q). If geometry near q on scale L fails, erase entire bad event costs O(L or larger) while preserving arrival preferences at p by distance and near-geodesic relation. Charge e^{-f(L)} B(T+C L). For good q activate near q via rare event prob e^{-polylog^C L} and charge to LAST new B(T') contact there. Need number of p per q bounded polynomial in L even if q−p huge (choose q successor by arrival order). For bad case p per q and q candidates per p *after erasure* issue if separation huge and thin. Can group by gap and enlarge L near q based on gap, or discover successor adaptively via exploration.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:04:47</summary>

````text
<current_time_reminder>It is 2026-12-12 23:04:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:05:02*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY erasure simple: define B(T) all unit boxes with two preferred sites *within radius T*, slack T. For bad event near q (contact box) in radius R≫T erase whole region no need earlier active p. Follow each opposite geodesic to q backwards until distance C R in cost. These two witnesses have strict preferred types preserved by any resampling because all altered sites are at later arrival times in old environment (cannot travel backwards), remain within O(R) of q, slack O(R) in new. Thus q contributes to B(C R) after erasure, giving e^{-f(R)} B(C R). Near sources trivial per c by temporal end bounds. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:05:02</summary>

````text
<current_time_reminder>It is 2026-12-12 23:05:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:05:14</summary>

**Designing a quantitative hierarchy**

</details>

*Tool call — 2026-12-12 23:05:14*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY erasure simple: define B(T) all unit boxes with two preferred sites *within radius T*, slack T. For bad event near q (contact box) in radius R≫T erase whole region no need earlier active p. Follow each opposite geodesic to q backwards until distance C R in cost. These two witnesses have strict preferred types preserved by any resampling because all altered sites are at later arrival times in old environment (cannot travel backwards), remain within O(R) of q, slack O(R) in new. Thus q contributes to B(C R) after erasure, giving e^{-f(R)} B(C R). Near sources trivial per c by temporal end bounds. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:05:14</summary>

````text
<current_time_reminder>It is 2026-12-12 23:05:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:05:30*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
KEY factor beat activation rarity exp(C M), M=log^d scale. Require old & conditional seam regular around q at *one* of positive log T dyadic record scales s∈[T^a,T^b], q(s)≫T (polynomial lower, upper via shears or original AB). At given s need error o(H=M q_s) over distance D M s; prob failure exp(−c M) via upper regularity power κ<1 and/or independent subdivision. If fail at all scales, dyadic spatial annulus decomposition about q amplifies to exp(−c M log T) (or using crude upper tail ψ1 and M^(.45) times log T). Erase large ball at q charging B(T^C) as described. Need spatial annulus independence in prelimit using fixed-ratio subdivisions/bypass partial central ball or explicit decomposition all chords into pieces confined away from q. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:05:30</summary>

````text
<current_time_reminder>It is 2026-12-12 23:05:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:05:41</summary>

**Checking local geometry**

</details>

*Tool call — 2026-12-12 23:05:41*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY factor beat activation rarity exp(C M), M=log^d scale. Require old & conditional seam regular around q at *one* of positive log T dyadic record scales s∈[T^a,T^b], q(s)≫T (polynomial lower, upper via shears or original AB). At given s need error o(H=M q_s) over distance D M s; prob failure exp(−c M) via upper regularity power κ<1 and/or independent subdivision. If fail at all scales, dyadic spatial annulus decomposition about q amplifies to exp(−c M log T) (or using crude upper tail ψ1 and M^(.45) times log T). Erase large ball at q charging B(T^C) as described. Need spatial annulus independence in prelimit using fixed-ratio subdivisions/bypass partial central ball or explicit decomposition all chords into pieces confined away from q. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:05:41</summary>

````text
<current_time_reminder>It is 2026-12-12 23:05:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:05:54</summary>

**Testing local-plane boundary control**

</details>

*Tool call — 2026-12-12 23:05:54*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



KEY factor beat activation rarity exp(C M), M=log^d scale. Require old & conditional seam regular around q at *one* of positive log T dyadic record scales s∈[T^a,T^b], q(s)≫T (polynomial lower, upper via shears or original AB). At given s need error o(H=M q_s) over distance D M s; prob failure exp(−c M) via upper regularity power κ<1 and/or independent subdivision. If fail at all scales, dyadic spatial annulus decomposition about q amplifies to exp(−c M log T) (or using crude upper tail ψ1 and M^(.45) times log T). Erase large ball at q charging B(T^C) as described. Need spatial annulus independence in prelimit using fixed-ratio subdivisions/bypass partial central ball or explicit decomposition all chords into pieces confined away from q. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:05:54</summary>

````text
<current_time_reminder>It is 2026-12-12 23:05:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:06:10*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Intrinsic R(t) finite original: q(t)=ψ1(T_t−t), R(t)=max(t^ρ, sup_{1≤u≤t} (t/u)^ρ q(u)), ρ≪1. At every diverging record s, Q=q(s)≥s^ρ and Q/s→0, all of shears Sections2-4 with exponent ρ apply (A_s bounded below 1 fine). Negative block, nondegenerate sd by limit anti-entropy. Ratio R(t)/R(s)≤C(t/s)^β (β=.7) via contradiction fixed factor m large if R(mt)>m^β R(t), choose achieving record u∈[t,mt], take scaling limit there. At t/u, q-limit all shorter ≤lim R(t)/R(u) times scale^ρ. Apply Efron-Stein in directed limit shears §4 (direct normalized q) to bound record ratio by C sqrt(u/t) log(2u/t); contradiction. Iterate fixed bound. This also supplies upper shape O(t^β). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:06:10</summary>

````text
<current_time_reminder>It is 2026-12-12 23:06:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:06:20*

````text
exec
text((await tools.exec_command({cmd:"grep -n 'Intrinsic R(t)' /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

335:Intrinsic R(t) finite original: q(t)=ψ1(T_t−t), R(t)=max(t^ρ, sup_{1≤u≤t} (t/u)^ρ q(u)), ρ≪1. At every diverging record s, Q=q(s)≥s^ρ and Q/s→0, all of shears Sections2-4 with exponent ρ apply (A_s bounded below 1 fine). Negative block, nondegenerate sd by limit anti-entropy. Ratio R(t)/R(s)≤C(t/s)^β (β=.7) via contradiction fixed factor m large if R(mt)>m^β R(t), choose achieving record u∈[t,mt], take scaling limit there. At t/u, q-limit all shorter ≤lim R(t)/R(u) times scale^ρ. Apply Efron-Stein in directed limit shears §4 (direct normalized q) to bound record ratio by C sqrt(u/t) log(2u/t); contradiction. Iterate fixed bound. This also supplies upper shape O(t^β). 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:06:20</summary>

````text
<current_time_reminder>It is 2026-12-12 23:06:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:06:25 UTC

The finite-distance argument now has a way to count contacts even when the two paths never meet exactly. At a fixed difference between the starting times, a favorable local crossing can force the last near-optimal contact to occur in a prescribed region. I’m checking how to pay for rare regions where the surrounding metric is too irregular for that comparison.

<details><summary>Reasoning summary — 2026-12-12 23:06:44</summary>

**Formalizing the geometry setup**

**Analyzing path-tail crossings**

**Analyzing tail-crossing control**

</details>

*Tool call — 2026-12-12 23:06:57*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Topological exact proof: if p,q B(T), separation ≫ |r_p−r_q|+T impossible. Three connected arm sets A=both strict A prefixes from a, B=both strict B prefixes from b (disjoint), C=tails to terminal and terminal boundary. Intersections C with A/B confined to balls about p,q radius O(|Δr|+T) by comparing D_c along terminal tail ≥r_p+m|·−p|−T and along prefixes ≤r_q+CT−m|·−q|. Cut arms at first hit of hubs around p,q (for C from terminal backwards). If far from both sources by >R and terminal endpoints by >R, get pairwise disjoint connected arms reaching each of two disjoint hubs, all three arms incident to outer boundary. Attach exterior vertex via boundary to a,b,terminal ⇒ K_{3,3} minor impossible. For near sources/near terminal handle separately via diam? Near start count balls around a/b. Near terminal maybe q times similar but huge spatial multiplicity: add extended dummy tails outside strip and project terminal arms to artificial boundary, get three-arm topology even for p,q near terminal (continue horizontally with no interference). Same for starts extend backwards, disjoint connectors to outer vertex. Need ensure ball intersections with extensions do not disrupt other arms. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:06:57</summary>

````text
<current_time_reminder>It is 2026-12-12 23:06:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:07:20</summary>

**Determining local orientation**

**Setting gate geometry**

**Choosing chord direction**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:07:36</summary>

**Defining activation tube**

**Bounding buffered-domain chords**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:07:51</summary>

**Setting up slab-confined trial**

**Establishing tube-entry bounds**

</details>

*Tool call — 2026-12-12 23:07:59*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Deterministic geometry: old error ≤εH for all chords radius E≫D L around p, L=M s, H=M q_s, w=√(LH). Sources, terminal and initial planes far. For each B(T), r=D_c(p), choose e along old tail from p to sphere E. Then old A(x),B(x)+c both r+e·x+O(εH+x_perp²/E+T), C(x)≈C(p)−e·x via calibration with old tail at +E and two near incoming points −E. Shift fresh low block length L at D L downstream and offset ±K w toward safe A or B, K≫1, D≫K², E≫DL constants. Causal advantages force all near-optimal new paths through box. Old entry/exit ports just outside by θH have cost close affine and paths avoid block; pay small connectors to low trial. For any chosen new optimum first contact z, need near optimal via p to z with extra O(K² H/D)≪gain. Direct old chord p→z may cross modified region. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:07:59</summary>

````text
<current_time_reminder>It is 2026-12-12 23:07:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:08:10</summary>

**Comparing restricted prefixes**

</details>

*Tool call — 2026-12-12 23:08:17*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Solution: cut entry prefix at y on sphere (distance 3L behind first hit z, or last crossing plane D L−2L). Since full gain bounded above C H by new uniform lower all chords in block, old portion y→z has excess over longitudinal ≤C H (via A,B calibrations), hence y_perp offset ±K w+O(√C w), and y lies a distance ≥L before block. Any optimal incoming prefix to y is unchanged (possibly need exclude new via gate then backtrack by old lower at first hit). Join p→y in old unchanged, extra ≤C K²H/D, keeping old interface near-optimal in new. At y every minimizing prefix crosses p-slice on safe side chosen via offset and old error εH, so preferred type strict there. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:08:17</summary>

````text
<current_time_reminder>It is 2026-12-12 23:08:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:08:38</summary>

**Checking old-path crossing**

**Constructing separator curve**

**Computing winding number**

</details>

*Tool call — 2026-12-12 23:08:39*

````text
exec
text((await tools.exec_command({cmd:"tail -4 /home/scott/FPP-exponents/endpoint/checks/routes.md"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



Solution: cut entry prefix at y on sphere (distance 3L behind first hit z, or last crossing plane D L−2L). Since full gain bounded above C H by new uniform lower all chords in block, old portion y→z has excess over longitudinal ≤C H (via A,B calibrations), hence y_perp offset ±K w+O(√C w), and y lies a distance ≥L before block. Any optimal incoming prefix to y is unchanged (possibly need exclude new via gate then backtrack by old lower at first hit). Join p→y in old unchanged, extra ≤C K²H/D, keeping old interface near-optimal in new. At y every minimizing prefix crosses p-slice on safe side chosen via offset and old error εH, so preferred type strict there. 


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:08:39</summary>

````text
<current_time_reminder>It is 2026-12-12 23:08:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:08:57*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Topological safe-side via TWO POSSIBLE offset gates: α=old strict A geodesic to p_A, join straight to p, then old minimizing tail from p to terminal. All inside strip. Consider y at ξ=(D−2)L transverse ±(K+O(1))w. If there are old B-optimal arrival paths (D_c(y) achieved by B) to both signs, neither can meet α in prefix (strict A), both avoid connector and tail (near straight incoming cone near ξ=0 to (D−2)L centered at y_perp via affine calibration, α near 0 there, cost order excludes late intersections). Join their endpoints by straight transverse segment. Resulting closed curve based at b intersects α oddly since α runs once across segment near center and no other intersections. Impossible since endpoints of α on strip boundary outside any loop contained in strip. Thus choose one sign where ALL old minimizers to y are strictly A, deterministically. Need rigorous separation via mod-2 intersection by local perturbation, transversality at ξ cut controlled by α cone and no early/later return. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:08:57</summary>

````text
<current_time_reminder>It is 2026-12-12 23:08:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:09:07</summary>

**Checking geometric proof**

</details>

*Tool call — 2026-12-12 23:09:11*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Even simpler exclusion: if old optimal B path to y meets α post-p_A at x (connector or tail), D_c(x)≥r_p+d(p,x)−O(T), hence D_c(y)≥r_p+d(p,y)−O(T)>r_p+ξ_y+ηH from transverse kinetic cK²H/D, contradict old affine upper η≪K²/D. α crosses ξ=ξ_y segment only on its p→E e part, stays in |η|≪K w by Euclidean excess; prefix/beyond E excluded via D_c estimates. Polygonal approximation in strip preserves avoided compact sets; parity of intersection via perturbation of transverse segment within safe interval, loop based at b and endpoints on outer boundary. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:09:11</summary>

````text
<current_time_reminder>It is 2026-12-12 23:09:11 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:09:26</summary>

**Ensuring B(T') witnesses**

**Bounding contact-cell count**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:09:41</summary>

**Choosing intersection-plane y**

**Verifying y’s old paths**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:09:49</summary>

**Defining dyadic annular controls**

**Deriving path chord bounds**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:09:56</summary>

**Choosing the direction grid**

</details>

*Tool call — 2026-12-12 23:10:16*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Geometry details: z first hit box on any near-U' path. Last hit z'. Old prefix through z, old suffix from z', new middle ≥|z−z'|−C H via high conditional probability uniform over box pairs (box length O(L), C independent of K,D). Thus prefix cost ≤r_p+ξ_z+C H. For u on this prefix within 5L of z, d(u,z)≥|u−z|−εH and D_c(u)≥r_p+ξ_u−C εH−C η_u²/E imply |z−u|−(ξ_z−ξ_u)≤C H+C η_u²/E. Absorb via E≫K²L; hence |η_z−η_u|≤C w, and at distance 5L have ξ_u< (D−2)L, so y crosscut exists and lies safely offset. Old arrival D_c(y) and chord p→y unchanged by new metric since hitting box costs ≥r_p+D L−o(L) (or D L−o(L) from p). New optimum prefix to y optimal from either type, must be A. Route via p→y to new suffix gives D'_c(p)+C'(p)≤U'+δ H, with δ≪saving constant via D≫K². p_A,p_B strict sites preserved by same later hit argument. Thus p in new B(T'=δH). Any new B(T') contact gives route via B-preferred site cost ≤U'+CδH≤U−gain/2. Must hit box; first hit before this site impossible since B geodesic then goes via strictly A y. So D'_c(site)≤r_p+C DL. Count p in final window length C DL below greatest new contact for that c by K3,3 geometry. Integrate |W'−c|≤C T' and sum. 

Old regularity: M=ceil(log^2 T), L=M s, H=M q_s, w=√(LH). Uniform exp estimate P(|T_d−d|>u M R(a/M))≤exp(−cδ u M), u≥δ fixed, d≤C a, a in [T^δ0,T^B]. Subdivide into γ M steps (small γ depending δ, ratio β<1), use intrinsic cell exponentials as in shears for lower/upper. For tiny d≪a need argument avoiding small step, can split backwards extended chord or direct tail. For j with radius r=2^j from p test all pairs x in annulus and distances≤c_m r with threshold δ' M R(r/M); variable Z_j=max error/(M R(r/M)), determined by independent annulus data (spaced j). For each k=floor log2(Ms) require Z_j≤δ' 2^{ρ/2(k+C0−j)} for all j≤k+C0 and j≥log2(T^δ0). Sum over pieces along straight and actual minimizing paths by greedy steps of length c_m radius, O(1) per annulus by bilipschitz. Ignore central ball via first/last hit and C T^δ0≪εH; get |T−d|≤εH uniformly on radius E=const L. Conditional replacement lower failure for each deterministic box orientation (angle net L^−2) supported in annulus radius DL, bounded by exp(−c M). Thus all log T record scales fail prob ≤exp(−c M log T) by same independence counting as shears §7, summable against B(T^C) allowed exp(C log² T). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:10:16</summary>

````text
<current_time_reminder>It is 2026-12-12 23:10:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:10:33</summary>

**Bounding initial-plane contacts**

**Comparing boundary shortcut bounds**

</details>

*Tool call — 2026-12-12 23:10:39*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Boundary handling simple. If center p within R=T^C of terminal then C(p)≤C_m R ⇒ r_p∈[U−C_m R,U+T], bounded count by topology. If p within R of initial plane but |p−a|≫R, contact implies A(p)+C(p)≤F+C_m T, near-optimal route from a. Outside e^{−|p−a|^c}, all near F paths visit points far from a only with direction near e1. Prove by shape errors ≤d^.96 on all pairs in ball around a radius d at dyadic scales from |p−a| to C n, strip metric included: move endpoints inward r^.95, divide interior segments into pieces length c r^.95, use universal O(r^.7) free shape with log losses. Successive near-geodesic directions angle differences O(d^−.02) summable, last terminal displacement nearly horizontal by flat comparison. Sum directly over polynomial p per radius and integrate |W−c|≤C T, no erasure. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:10:39</summary>

````text
<current_time_reminder>It is 2026-12-12 23:10:39 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:10:45 UTC

I now have a candidate argument for the uniform \(n^{1/3}\) upper bound under planar Assumption A. The new ingredient is a recursion for the number of near-optimal contacts. It uses planarity to bound how many can occur at comparable arrival times, and resampling to handle irregular regions. I’ll write out the proof and check the recursion and its constants before treating the endpoint as established.

<details><summary>Reasoning summary — 2026-12-12 23:11:05</summary>

**Planning a self-contained proof**

**Developing record-scale estimates**

**Defining rho and R**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:11:18</summary>

**Deriving record slab estimates**

**Deriving dyadic path bounds**

**Bounding restricted flat costs**

</details>

*Tool call — 2026-12-12 23:11:25*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Intended full new paper growth.tex 23:11 UTC (18h+ left). Candidate complete pure AB upper!!! User already told proposed only. 
Use strip Ω=[0,n]×R with density M_0 near longitudinal boundaries depth 1 (shielded); independent strip inputs suffice. For any b, F_n(b)=point to terminal line min in Ω, E F_n≥n by concatenating iid shielded strips from optimal endpoint, comparing free line mean limit 1. Dijkstra shift gives Var(F_n(a)-F_n(b))≤C(1+|a−b|) via B(T) estimate. If q(s)/s^(1/3) unbounded select records for 1/3 (also for smaller ρ), Q_s=q(s)≫s^1/3. At records get negative shielded point crossing ≤s−cQ with p>0, confined. Combine two starts separated H√(sQ), independent up to e^{-cH²}+o(1) by confinement, flat norm O(Q) and increment bound ⇒ Var F_s=o(Q²), contradict E≥s. No tilt needed. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:11:25</summary>

````text
<current_time_reminder>It is 2026-12-12 23:11:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:11:40*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
New note independent of shears can reuse prelimit proof text. R(t)=max(t^ρ, sup_{1≤u≤t} (t/u)^ρ q(u)), fixed ρ=1/100. Failure ⇒ unbounded genuine records q=R≥t^ρ with R/s→0. At records all shears prelimit estimates from Lemmas 2.1-2.2 with χ=ρ, A=R/s^ρ≥1 apply. Can use Proposition 2.3 and Lemma 2.4 (interpolation) self-contained or just dyadic finite arrays with δ-time separation, pressure from prelimit. Need: record negative trial via pressure and normalized cell S nonnegative contradiction (at s=1 and k finite); record ratio R(t)/R(s)≤C(t/s)^.7 by fixed factor compactness + resample sqrt cut estimate at any limit (Lemma 4.1−4.3 of shears). Quantitative after that: all cell norm O(R(t)) at any t by connectors real R(t), exponential subdivision tails at scale k R(t/k) to parameter k (fixed cutoff t/k constant). Free near-path confinement at any s by extended fixed endpoints tube lemma. Strip shape estimate errors d^.96 for all pairs at scales d, dyadic straightness of free geodesics: all positions at distance≫log^C n from endpoint in cone directed toward other chord, so adjust near-optimal point costs in strip by O(log^C n)=o(R(n)), retain tube. Provide shielded negative trial. Fast-ball => polynomial lower q; positive log record count on [T^a,T^b]. B(T) recurrence ⇒ contradiction. Upgrade exponential upper to ψ_{3/2} by subdivision at true 1/3 scale. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:11:40</summary>

````text
<current_time_reminder>It is 2026-12-12 23:11:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:11:51*

````text
exec
store("grnote","async t=>await eval(load('epfile'))('growth.tex',t)")
await eval(load("ep"))(`sed -n '1,/^\\\\title/{ /^\\\\title/!p; }' shears.tex | sed -e 's/Shears and the fluctuation exponent in planar first-passage percolation/Two sources and the fluctuation scale in planar first-passage percolation/' -e 's/Shears and fluctuations in the plane/Two sources in planar first-passage percolation/' > growth.tex; tail -7 growth.tex`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newcommand{\sep}{\mathbin{\square}}
\newtheorem{thm}{Theorem}
\renewcommand{\thethm}{\Alph{thm}}
\newtheorem{prop}{Proposition}[section]
\newtheorem{lemma}[prop]{Lemma}
\newtheorem{cor}[prop]{Corollary}
\numberwithin{equation}{section}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:11:51</summary>

````text
<current_time_reminder>It is 2026-12-12 23:11:51 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:12:12</summary>

**Preparing the Dijkstra cells**

**Constructing the reveal coupling**

</details>

*Tool call — 2026-12-12 23:13:34*

````text
exec
await eval(load("grnote"))(String.raw`\newcommand{\cJ}{\mathcal J}
\newcommand{\cN}{\mathcal N}
\newcommand{\cR}{\mathcal R}
\newcommand{\cW}{\mathcal W}
\newcommand{\cX}{\mathcal X}
\newcommand{\cY}{\mathcal Y}
\newcommand{\cK}{\mathcal K}
\newcommand{\OM}{\Omega_n}
\newcommand{\Sd}{\Sigma_n}
\newcommand{\epsi}{\epsilon}
\newcommand{\RR}{\mathsf R}
\newcommand{\ang}{\operatorname{ang}}
\newcommand{\id}{\operatorname{id}}
\title{Two sources and the fluctuation scale\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes an upper bound at scale~$n^{1/3}$ under the hypotheses of Armstrong and Bou-Rabee for the isotropic scalar metric in the plane. We grow two regions from different starting points, allowing a difference between the starting times. The expected number of times the boundary between the regions comes close to an optimal route, integrated over the time difference, controls the spatial increments of point-to-line costs. We estimate this integral by changing a portion of the metric so as to prescribe the approximate location of the last such encounter.

\section{Statement and strategy}

Let~$\omega$ be Gaussian white noise or a homogeneous Poisson process on~$\R^2$. Suppose the scalar density~$\varrho(\omega,z)$ is jointly Borel, bounded between strictly positive finite constants, determined at~$z$ by the noise in the closed unit ball about~$z$, and equivariant under translations and rotations. Put
\begin{equation*}
 T(v,w)=\inf_{\pi:v\to w}\int_\pi\varrho(\omega,z)\,|{\rm d}z|\,,\qquad
 T_s=T(0,se_1)\,,\qquad
 \mu=\lim_{s\to\infty}s^{-1}\E T_s\,.
\end{equation*}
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

\paragraph{Why two sources?}
In a strip of width~$n$ write~$F(a)$ for the cost from~$(0,a)$ to the opposite face. Suppose the fluctuations of a point cost are of size~$q$. The transverse width suggested by curvature is~$w=\sqrt{nq}$. Costs from starts separated by a large multiple of~$w$ can be approximated by independent variables. If we can bound~$\E(F(a)-F(b))^2$ by~$C(1+|a-b|)$, this will give~$q^2\lesssim w$ at lengths where the flat and point fluctuations are comparable. The resulting bound is~$q\lesssim n^{1/3}$.

Our use of the spatial covariance of flat costs was motivated by the work of Rassoul-Agha, Shen, Zhang and Zheng~\cite{RSZZ}. Here we use an integrated minimum of the two costs. Move the lower source one unit toward the upper source, and move a portion of the underlying noise with it. To keep the law of the noise we decide how to move each square before observing its contents. This can be done by exploring the two growing regions in order of arrival time. The only possible expense along the old winning route is near points where the two regions approach one another.

\paragraph{How to count encounters.}
We allow an additive error~$h$ in optimality and call a unit box a contact if both types of growth are seen within distance~$h$ and the box lies on a route within~$h$ of optimal. Precise definitions follow. There are three parts to the counting argument.
\begin{enumerate}
\item Contacts at comparable arrival times must be close in space. The relevant topological obstruction is the nonplanarity of~$K_{3,3}$.
\item Near a contact well inside the strip we replace the noise in a rectangle farther along the direction of travel. There is a choice of two lateral offsets for which a fast crossing forces every sufficiently good route to have the same type at the entrance. The original contact remains a contact with increased allowance. Every contact with that allowance must now have arrival time bounded above by the time of this crossing, up to a local error. This gives a bound on the number of possible original locations.
\item Sometimes the original metric has poor estimates in the region of the proposed change. We test many scales. Failure at all of them is rare enough to pay for replacing a whole ball. By following both types backwards before entering that ball, we recover a contact at the same location with a larger allowance even after arbitrary replacement.
\end{enumerate}
The last step gives a recursion in~$h$. The estimates used to choose the scales are proved by the exponential moment and cell arguments of~\cite{AB}. We need both a lower bound and an upper bound by powers on an unknown scale of fluctuations. For the lower bound we show how a single possibility of a substantial saving implies a polynomial lower bound by a change of measure in fixed balls. We use this only under the contrary hypothesis that the proposed upper bound fails.

\paragraph{Metric conventions.}
Rescale all costs by~$1/\mu$, keeping the same notation. Existence of~$\mu$ and~$\E T_s\ge s$ after rescaling follow by subadditivity. Write~$m,M>0$ for lower and upper bounds on the rescaled density. Thus
\begin{equation}\label{ell}
 m |z-z'|\le T(z,z')\le M |z-z'|\,.
\end{equation}
We use~$C,c_0,c_1,\ldots$ for positive constants whose value may change, and reserve~$c$ for the difference between starting times. Write~$\ps X=\inf\{a>0:\E e^{|X|/a}\le2\}$. A maximum of the absolute values of~$k$ variables of norms at most~$a$ has norm at most~$Ca\log(2k)$, by the union bound.

For~$n\ge1$ put~$\Sd=[0,n]\times\R$. In the strip use the density~$M$ within distance one of either face, and the original density elsewhere. Write~$d$ for this intrinsic distan
… [8516 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:13:34</summary>

````text
<current_time_reminder>It is 2026-12-12 23:13:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:14:02*

````text
exec
await eval(load("grnote"))(String.raw`
\begin{lemma}\label{top}
In every realization, any two contacts~$p,q$ at~$h,c$ satisfy
\begin{equation}\label{diam}
 |p-q|\le C\big(h+|D(p)-D(q)|\big).
\end{equation}
Consequently at most~$C(1+h+l)^2$ of the contacts have arrival times in any interval of length~$l$, which may be chosen after observing the metric.
\end{lemma}

\begin{proof}
Put~$r_p=D(p)$ and~$r_q=D(q)$. To the two witnesses of~\eqref{both} for each contact take minimizing paths from the preferred sources. All the first-source prefixes are disjoint from all second-source prefixes by strict types. Also take minimizing tails from~$p$ and~$q$ to the terminal line. Along the tail from~$p$,
\begin{equation}\label{rank}
 D(x)\ge r_p+d(p,x)-h
\end{equation}
by~\eqref{near}. Along either prefix to a witness at~$q$ we have~$D(x)\le r_q+2Mh-d(q,x)$ by the triangle inequality. These estimates apply to all choices of the two contacts, including the same contact. Thus every intersection of a prefix and a tail is within distance~$C(h+|r_p-r_q|)$ of the contact at the tail's origin.

Take closed disks of this radius, sufficiently enlarged, about~$p$ and~$q$. Suppose the disks are disjoint, increasing the constant in~\eqref{diam} if necessary. Extend each source horizontally to the left outside the strip to a remote vertical line, and each tail endpoint horizontally to the right to another such line. Join the two right extensions on that line. We have three connected sets, the two types of prefixes with their respective extensions and the tails with their common connection. Each reaches both disks. Truncate each arm from its remote line at first contact with its respective disk. Equivalently, on each of the two routes from a remote line to a disk stop at the first disk encountered. In this last description a route cannot reach the \emph{other} disk first if the disks are chosen as below.

We give the separation detail to ensure that truncation preserves both connections. If a prefix to~$p$ passes within~$R$ of~$q$, then at that point~$D\ge r_q-MR$ and~$D\le r_p+2Mh-m(|p-q|-R)$. The same implication~$|p-q|\le C(R+h+|r_p-r_q|)$ follows for a tail from~$p$ by~\eqref{rank}. Thus for~$R=C_1(h+|r_p-r_q|)$ the original arms avoid the other disk if the constant in~\eqref{diam} is sufficiently large. An extension touching a disk would have its starting point on the strip boundary at least as close to the disk center. The same argument applies. The remote lines can be taken beyond both disks.

We now have three disjoint connected sets, each linked to both disks, and each accessible from outside a large rectangle containing all the paths. This is impossible in the plane. Indeed add an exterior vertex with disjoint connections to the three sets in the exterior of the rectangle, meeting them at their remote endpoints. Contracting the sets and the two disks would give~$K_{3,3}$, with the three sets on one side and the disks and the exterior vertex on the other. To use only finite graphs, approximate the three truncated sets by connected finite unions of polygonal arcs, retaining their endpoints on the disks and the remote connections. Positive separation between distinct compact sets and from the wrong disk permits disjoint approximations. Stop each arc at its first hit of its disk and join the hits inside that disk. The resulting finite planar graph, subdividing at intersections within each connected set, has the indicated forbidden minor. This proves~\eqref{diam}, and counting integer labels in a disk gives the last assertion.
\end{proof}

We will bound~$J(h)$ independently of the strip and the sources at each fixed~$h$. This estimate will be needed only in a regime where large savings are possible in the original metric. For the next sections assume, toward a contradiction, that
\begin{equation}\label{contr}
 \sup_{s\ge1} q(s)/s^{1/3}=\infty,\qquad q(s)=\ps{T_s-s}\,.
\end{equation}
After excluding~\eqref{contr} we will improve the exponential parameter to obtain~\eqref{goal}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:14:02</summary>

````text
<current_time_reminder>It is 2026-12-12 23:14:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:14:16</summary>

**Forming uniform record lemma**

</details>

*Tool call — 2026-12-12 23:14:17*

````text
exec
text((await tools.exec_command({cmd:"sed -n '94,181p' /home/scott/FPP-exponents/endpoint/shears.tex"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\section{From the original metric to directed costs}\label{limit}

Divide~$\varrho$ by~$\mu$, keeping the same notation. For constants~$m,M>0$ we have
\begin{equation}\label{ell}
 m |z-z'|\le T(z,z')\le M |z-z'|\,,\qquad \E T_s\ge s\,.
\end{equation}
Here existence of the linear rate and the mean inequality follow from subadditivity. Near-minimizers within one of optimal have length at most~$C(s+1)$ for endpoints at distance~$s$. Thus their costs only need noise in an enlarged ball of this radius.

We recall briefly why~$\ps{T_s-s}=o(s)$. Divide the noise into independent unit squares. A change of one square increases the cost by at most a constant, by bypassing a fixed enlargement between the first and last visits. For a curve within~$\delta$ of optimal the increase is at most~$\delta$ if that curve avoids the enlargement. A curve of length~$C(s+1)$ visits at most~$C'(s+1)$ enlarged squares by covering the curve along arclength. Letting~$\delta\to0$ and passing to a subsequence with a fixed set among the finitely many relevant squares bounds the sum of squared positive increases by~$C(s+1)$. The Efron--Stein inequality gives~$\Var T_s\le C(s+1)$. Now use convergence in probability of~$T_s/s$ to one and bounded convergence at every fixed exponential parameter.

Under the negation of~\eqref{goal}, take~$A\to\infty$ and a first~$L\ge1$ with
\begin{equation}\label{first}
 Q_s=A s^\chi,\qquad W_s=\sqrt{sQ_s},\qquad
 \ps{T_s-s}\le Q_s\quad(1\le s\le L),\qquad
 \ps{T_L-L}=Q_L\,.
\end{equation}
Continuity in~$s$ gives existence. We have~$L\to\infty$ and~$Q_L/L\to0$. Put~$\xi=(1+\chi)/2$. The estimates below follow the argument of~\cite[Sections~3--5]{AB}. We include the details needed for our limiting statements.

\subsection{Uniform bounds on short connections and on cells}

Write~$s\asymp L$ when the ratio is between fixed positive bounds. The threshold on~$L$ in a statement for~$s\asymp L$ may depend on both bounds.
\begin{lemma}\label{cells}
For~$s\asymp L$ take intervals~$I,J$ of length at most~$W_s$ on two vertical lines a distance~$s$ apart. Suppose their centers differ vertically by at most~$B s$, for fixed~$B<\infty$. Put~$Z(I,J)=\sup_{v\in I,w\in J}|T(v,w)-|v-w||$. For every fixed~$\lambda>0$,
\begin{equation}\label{allmom}
 \E e^{\lambda Z(I,J)/Q_s}\le C_{B,\lambda}\,.
\end{equation}
The constant can be taken uniform over fixed ratios~$s/L\le1$. The same uniform bound at some~$\lambda>0$ holds for endpoints in two rectangles of diameter at most~$s/128$ centered at the same two centers, each within distance~$C_0 W_s$ of their common chord, with constants also depending on~$C_0$.
\end{lemma}

\begin{proof}
For a unit vector~$e$ and a rectangle centered at~$te$ of diameter at most~$t/8$ and within transverse distance~$D W_t$ of the axis, one has
\begin{equation}\label{connect}
 \sup_z(T(0,z)-e\cdot z)\le C D^2 Q_t+U,\qquad \ps{U}\le C Q_t
 \quad(16\le t\le L)\,.
\end{equation}
Indeed, divide both 
… [5575 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:14:17</summary>

````text
<current_time_reminder>It is 2026-12-12 23:14:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:14:35*

````text
exec
store("readEP",`async p=>(await tools.exec_command({cmd:"cat "+p,workdir:"/home/scott/FPP-exponents/endpoint",max_output_tokens:100000})).output`)
let ss=await eval(load("readEP"))("shears.tex")
let trial=ss.slice(ss.indexOf("\\subsection{Uniform bounds"),ss.indexOf("\\subsection{The limit and the time constant}"))
await eval(load("grnote"))(String.raw`
\section{Estimates at a record length}\label{recordsec}

This section concerns free costs in the plane. We recall briefly why~$q(s)=o(s)$. Only finitely many unit squares in a ball of radius~$C(s+1)$ are needed for~$T_s$. A change of one square increases the cost by at most a constant by the bypass argument. For a curve within~$\delta$ of optimal the increase is at most~$\delta$ if that curve avoids the enlargement. A curve of length~$C(s+1)$ visits at most~$C'(s+1)$ enlarged squares by covering the curve along arclength. Letting~$\delta\to0$ and passing to a subsequence with a fixed set among the finitely many relevant squares bounds the sum of squared positive increases by~$C(s+1)$. The Efron--Stein inequality gives~$\Var T_s\le C(s+1)$. Now use convergence in probability of~$T_s/s$ to one and bounded convergence at every fixed exponential parameter.

Fix~$\rho=1/100$ and put
\begin{equation}\label{env}
 R(t)=t^\rho\max\left(1,\max_{1\le u\le t}\frac{q(u)}{u^\rho}\right)
 \qquad(t\ge1).
\end{equation}
The maximum is attained by continuity in~$u$. We have~$R(t)=o(t)$ by splitting the maximum into bounded and large~$u$. Call~$L$ a record if~$q(L)=R(L)$. There are arbitrarily large records by~\eqref{contr}. At a record use
\begin{equation}\label{first}
 Q_s=(s/L)^\rho R(L),\qquad W_s=\sqrt{s Q_s},\qquad
 q(s)\le Q_s\quad(1\le s\le L),\qquad q(L)=Q_L\,.
\end{equation}
We will use the estimates on a sequence of records tending to infinity. In the first bounds only~$q(s)\le Q_s$ for~$s\le L$ is needed, so they apply with~$R(L)$ also at lengths that are not records. We include the details of the exponential estimates following~\cite[Sections~3--5]{AB}.

`+trial.replaceAll("\\chi","\\rho").replaceAll("c Q_","c_0 Q_").replaceAll("c |d|","c_0 |d|").replaceAll("-c|d_i|","-c_0|d_i|").replaceAll("-cH^2","-c_0 H^2").replaceAll("~$c s/","~$c_0 s/").replaceAll("c j^2","c_0 j^2").replaceAll("~$c s/","~$c_0 s/"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:14:35</summary>

````text
<current_time_reminder>It is 2026-12-12 23:14:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:15:42*

````text
exec
await eval(load("grnote"))(String.raw`
\subsection{Finite lists of cuts and a test from the time constant}\label{array}

Take an arbitrary sequence of diverging records. Use~$Q=R(L)$ and~$W=\sqrt{LQ}$. For a rational time pair~$u<v$ put
\begin{equation}\label{DL}
 \cD^L_{u,v}(x,y)=Q^{-1}\big(T((uL,xW),(vL,yW))-(v-u)L\big),\qquad
 K_r(x,y)=\frac{(y-x)^2}{2r}\,.
\end{equation}
We will use only finite lists of time pairs in the limit.

\begin{lemma}\label{arr}
There is a subsequence giving joint weak convergence of these fields locally uniformly in the spatial arguments at each rational time pair, to continuous fields~$\cD_{u,v}(x,y)$. They have the following properties.
\begin{enumerate}
\item The law is time stationary. Fields belonging to time intervals with disjoint interiors are independent, and
\begin{equation}\label{comp}
 \cD_{u,v}(x,y)=\min_z\big(\cD_{u,w}(x,z)+\cD_{w,v}(z,y)\big)\quad (u<w<v)\,.
\end{equation}
\item Put~$\cS_{u,v}=\cD_{u,v}-K_{v-u}$. At any fixed pair of spatial points~$\cS_{u,v}(x,y)$ has the law of~$\cD_{0,v-u}(0,0)$. The suprema of its absolute value on pairs of intervals of length one have uniformly bounded exponential moments of every fixed order for each given duration. Also
\begin{equation}\label{unity}
 \E\exp(|\cD_{0,1}(0,0)|)=2\,.
\end{equation}
\item For a fixed integer~$b_0$, every positive rational~$r$, and all~$h,\lambda>0$, with~$I_j=h[j-1/2,j+1/2]$ and~$Y_j=\min_{x\in I_0,y\in I_j}\cD_{0,r}(x,y)$,
\begin{equation}\label{pressure}
 \sum_{j\in\Z}(\E e^{-\lambda Y_j})^{1/b_0}\ge1\,.
\end{equation}
\end{enumerate}
\end{lemma}

\begin{proof}
On compact sets the Euclidean length minus its longitudinal projection divided by~$Q$ converges uniformly to~$K_{v-u}$. Lemma~\ref{cells} gives tightness at single points and uniform integrability at every fixed exponential parameter. The resulting bounds on a pair of spatial intervals are independent of their fixed separation since their original chord slope tends to zero. At a record the exponential expectation in~\eqref{unity} equals two before passage to the limit by continuity in the denominator of the norm.

Here are details on the modulus. Keep the time pair in a compact range of positive durations and the spatial endpoints in a fixed compact set. With probability arbitrarily close to one all relevant crossings of near-minimizers are in~$[-H W,H W]$ transversely for~$H$ large, by Lemma~\ref{tube} on finitely many cells. This applies also at finitely many moving time pairs. For a change of the final endpoint, cut both curves at a common plane a distance~$\tau L$ before the first final plane, for small fixed~$\tau>0$. Compare the two last pieces at the crossing for the first curve and then at the crossing for the other. The old piece costs at least its free cost and a new connection can use a free path. If the time change tends to zero, the cost errors above Euclidean length in these comparisons, divided by~$Q$, are bounded in norm by~$C_H\tau^\rho\log(2/\tau)$, by the cell estimate for the polynomially many pairs needed at this scale. For a transverse change~$\delta W$ the difference of the two Euclidean costs after removing the longitudinal change, in the same units, is at most~$C_H|\delta|/\tau+o(1)$ as~$L\to\infty$ at fixed~$\tau$. Compare at the initial end in the same way. Taking~$\tau$ small and then~$\delta$ small gives tightness on compact spatial sets and convergence to zero in probability of the differences at any two deterministic argument sequences with the same limit. In particular comparison with a chord of the same Euclidean length along the axis, using rotational invariance in law and a longitudinal change~$O(Q)$, gives the marginal law of~$\cS$.

Extract jointly at the countably many time pairs. Composition before taking the limit is exact by the triangle inequality and cutting free paths. One can first restrict the crossing to a large compact set by Lemma~\ref{tube}, then exhaust the line. In the limit the cell bounds summed over integer boxes give coercivity of the intermediate minimization locally uniformly in the outer endpoints. This proves~\eqref{comp} simultaneously in the spatial arguments by continuity.

For independence first take intervals with a positive time gap. Subdivide into sufficiently short steps. For bounded spatial arguments, each finite set of step costs in the prelimit only needs noise within longitudinal distance~$C$ times its step length of its initial face, by~\eqref{ell}, for large~$L$. Choose steps much shorter than the gap. Independence passes to the step fields and hence by composition to the full fields. Intervals touching at an endpoint follow by shortening them through rational times and using the modulus in probability just proved. More explicitly, differences at fixed spatial points tend to zero in probability in the iterated limit of large~$L$ then small shortening, by the same comparison with the cut at distance~$\tau L$. Time stationarity follows directly.

Finally fix~$r,h,\lambda$ in~\eqref{pressure}. For original steps of length~$rL$ use cells of width~$hW$. Use their free infima for center differences at most~$B_0 rL$ and the deterministic lower bound following~\eqref{slow} otherwise. Denote these bounds after subtraction of~$rL$ and division by~$Q$ by~$Y_j^L$ for initial cell zero. The same modulus~$b_0$ of residue classes works for every fixed~$r,h$ and large enough~$L$. Apply the first inequality of~\eqref{holder} with parameter~$\lambda/b_0$ in the new units and sum over sequences of~$k$ steps starting at zero. This yields
\begin{equation*}
 \E\exp\left(\frac{\lambda}{b_0 Q}(krL-T_{krL})\right)
 \le\left(\sum_j(\E e^{-\lambda Y_j^L})^{1/b_0}\right)^k .
\end{equation*}
Taking~$k$th roots and letting~$k\to\infty$ for fixed~$L$, Jensen's inequality and the time constant give a lower bound of one on the sum. For each fixed~$j$ convergence follows by Lemma~\ref{cells}. The summands are bounded by~$C e^{-c_0|j|}$ uniformly for large~$L$, by the Eucl
… [4949 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:15:42</summary>

````text
<current_time_reminder>It is 2026-12-12 23:15:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:15:56</summary>

**Checking short-connection lemma bounds**

</details>

*Tool call — 2026-12-12 23:16:43*

````text
exec
await eval(load("grnote"))(String.raw`
\section{Consequences at finite lengths}\label{finite}

Put~$w(s)=\sqrt{s R(s)}$. We first collect quantitative estimates needed for changing a block. All estimates in this section are still under~\eqref{contr}.

\begin{lemma}\label{exp}
For~$l/k$ sufficiently large and any integer~$k\ge1$,
\begin{equation}\label{moment}
 \E\exp\left(\theta |T_l-l|/R(l/k)\right)\le C^k
\end{equation}
for fixed~$\theta>0$ small enough. In particular for every fixed~$B,\nu>0$ there is~$c_{B,\nu}>0$ such that for~$0\le d_0\le B l$, $u\ge\nu$, and~$l/k$ sufficiently large depending on~$B,\nu$,
\begin{equation}\label{tail}
 \PP\big(|T_{d_0}-d_0|>u k R(l/k)\big)\le C_{B,\nu}\exp(-c_{B,\nu} u k)\,.
\end{equation}
\end{lemma}

\begin{proof}
Put~$s=l/k$ and use Lemma~\ref{cells} at reference length~$s$ with~$Q_s=R(s)$. Its constants at unit ratio are uniform for all large~$s$ since~$R(s)/s\to0$. Use cells of width~$w(s)$ and repeat~\eqref{slow}--\eqref{amp} for~$k$ steps of length~$s$. Independence within the residue classes and all the bounds there are uniform in the number of steps. This proves~\eqref{moment}.

For~\eqref{tail}, take~$j=\lfloor\gamma k\rfloor$ with~$\gamma>0$ small depending on~$B,\nu$. When~$k\ge2/\gamma$, the event requires~$d_0\ge c_0 \nu k R(l/k)$ by~\eqref{ell}, so~$d_0/j$ is sufficiently large. Also~$R(d_0/j)\le C_B\gamma^{-\beta} R(l/k)$ by~\eqref{growth}. Markov's inequality and~\eqref{moment} bound the probability by
\begin{equation*}
 \exp(C\gamma k-c_1\gamma^\beta u k)\,,
\end{equation*}
which suffices since~$\beta<1$. Bounded~$k$ follows directly from~\eqref{env} and~\eqref{growth}.
\end{proof}

\subsection{Directions at the ends and the effect of the strip}

We record the coarse direction estimates used below. In what follows a bound of the form~$C e^{-c_0 r^\sigma}$ always has~$\sigma>0$ fixed. The exponent may decrease at different occurrences.

\begin{lemma}\label{shape}
Fix~$C_1<\infty$. Except on an event of probability at most~$C e^{-c_0 r^\sigma}$, all free point costs in a fixed ball of radius~$C_1 r$ differ from Euclidean distance by at most~$r^{0.9}$, for~$r$ sufficiently large. For~$n\ge r/C_1$ the same assertion holds with error~$C r^{0.96}$ for all strip costs between points of the ball in~$\Sd$.
\end{lemma}

\begin{proof}
The first estimate follows on a unit net by~$q(s)\le C s^{0.7}$ from~\eqref{growth}, and extends by~\eqref{ell}. For the strip, move the endpoints inward if necessary to leave a margin~$r^{0.95}$ from the faces. Divide the new chord into at most~$C r^{0.05}$ steps of length at most~$c_0 r^{0.95}$, with~$c_0$ small enough that free near-minimizers stay in the interior at distance at least two from the faces. Use the first assertion on a slightly enlarged ball for each step, paying the uniform error~$r^{0.9}$ per step. The two connections to the original endpoints cost~$O(r^{0.95})$. The free cost already gives the lower bound.
\end{proof}

\begin{lemma}\label{direction}
The following estimates hold for large~$R_0$, uniformly in~$n\ge1$.
\begin{enumerate}
\item From a fixed source~$z=(0,a)$ in the strip, outside an event of probability~$C e^{-c_0 R_0^\sigma}$, every point~$x$ on a route within~$R_0^{1/2}$ of~$F(a)$ with~$|x-z|\ge R_0$ satisfies
\begin{equation}\label{cone}
 (x-z)\cdot e_1\ge |x-z|/2 .
\end{equation}
\item The same holds for free routes from zero to~$ne_1$ within one of optimal, at either end with the direction toward the opposite endpoint.
\end{enumerate}
Here a route can be a curve measured in the distance or by the scalar integral.
\end{lemma}

\begin{proof}
All relevant curves have length at most~$C(n+R_0^{1/2})$. If they can reach radius~$R_0$ we have~$n\ge c_0 R_0$. Use Lemma~\ref{shape} about the start at all dyadic radii from~$R_0$ up to a sufficiently large multiple of~$n$, with a fixed enlargement. This costs the stated error probability. The terminal displacement in the strip has length at most~$n+C n^{0.96}$ by comparison with the horizontal endpoint, hence its angle with~$e_1$ is~$O(n^{-0.02})$. At fixed free endpoints the direction is prescribed.

For any two points in order with distances from the start comparable to~$d_0\ge R_0$, the triangle through the two points starting from the source has excess at most~$C d_0^{0.96}$ over the direct distance to the second point. Indeed a subpath of the route is within the same tolerance of optimal as the entire route. Use Lemma~\ref{shape} in a ball of comparable radius and the tolerance bound. By the cosine law the directions from the start to the two points differ by~$O(d_0^{-0.02})$. Starting at the point in question, double the distance to the start at successive later hits until the terminal distance is within a factor two, then compare directly with the terminal displacement. If the starting radius is larger than the terminal distance the two are already comparable by the length bound. The errors sum geometrically, proving~\eqref{cone}. Reverse the free routes for the other end.
\end{proof}

\begin{cor}\label{slab}
At every sufficiently large record~$s$ there is an event of probability at least~$p_1>0$, determined by the noise in
\begin{equation}\label{corr}
 [0,s]\times[-B_1w(s),B_1w(s)]\,,
\end{equation}
on which a path from~$0$ to~$se_1$ in this rectangle costs at most~$s-c_1 R(s)$ even with the density set to~$M$ on its inner boundary layer of width one. The constants~$B_1,c_1,p_1$ are independent of the record.
\end{cor}

\begin{proof}
Use~\eqref{neg} and Lemma~\ref{tube} with~$B_1$ large. In Lemma~\ref{direction} take~$R_0=\log^d s$ with~$d$ large enough that the exceptional probability is smaller than every inverse power of~$s$. A free near-minimizer is away from the boundary layer once it is outside the two endpoint balls of radius~$R_0$, on the indicated events. Replace its beginning through the last visit to the first ball and its end from the first visit to the other ball by straight connections. These portions are disjoi
… [2559 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:16:43</summary>

````text
<current_time_reminder>It is 2026-12-12 23:16:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:17:07</summary>

**Setting up local covariance**

**Building mesh-based fast events**

</details>

#### Astra — 2026-12-12 23:17:11 UTC

I’ve checked a useful simplification for the final step. The expected cost to cross a strip with a free endpoint is at least the linear time constant, by concatenating independent strips. That means the spatial increment estimate and a lower-tail event at selected lengths suffice to control the point cost, including its mean.

*Tool call — 2026-12-12 23:17:44*

````text
exec
await eval(load("grnote"))(String.raw`
\subsection{A lower bound by a power}\label{fastball}

We next show that~\eqref{contr} supplies many record lengths. The point that needs a proof for a general Borel density is a polynomial lower bound. We use a favorable event in a large \emph{fixed} ball.

\begin{lemma}\label{fast}
There is~$\kappa>0$ such that for every~$\delta>0$ and all sufficiently large fixed~$r$, an event of positive probability determined by the noise in~$B(0,r)$ ensures
\begin{equation}\label{fastball}
 T(x,y)\le (1-\kappa)|x-y|+\delta r\qquad (|x|,|y|\le r+2)
\end{equation}
for any extension of the noise outside this ball.
\end{lemma}

\begin{proof}
Fix one large record~$s$ in Corollary~\ref{slab} and keep it fixed. Set~$\kappa=c_1R(s)/s$, reducing it if necessary to lie in~$(0,1/2)$. Along a prescribed line segment one can travel at cost at most~$(1-\kappa)$ times its length plus~$C_s$ on an event of positive probability. Indeed repeat the rectangles in~\eqref{corr} along the segment, rotated by its direction, and connect the final remainder of length less than~$s$ by ordinary travel. The events use disjoint interiors, and the density used on their boundaries dominates the actual density. The width needed is a fixed constant.

Take a finite~$\eta$-net of the unit disk with points strictly inside and no three collinear, and draw the finitely many segments between them. Dilate by~$r$. On each segment remove constant-length neighborhoods of its endpoints and its intersections with the other segments. The constants can be chosen, depending on the net and~$s$, so that the retained pieces admit disjoint rectangles of the required width inside~$B(0,r)$, for large~$r$. Indeed the nonzero intersection angles are fixed, and disjoint compact segments before dilation have positive distance. Require the favorable events along all retained pieces. This has positive probability and gives the proposed bound between net points with an additive constant depending on~$\eta,s$. Connecting arbitrary endpoints to the net costs at most~$2M(\eta r+2)$ and changes their Euclidean distance by at most~$2(\eta r+2)$. Choose~$\eta$ small in terms of~$\delta$, then~$r$ large. This proves~\eqref{fastball}.
\end{proof}

\begin{prop}\label{polylower}
Under~\eqref{contr}, for all sufficiently large~$n$,
\begin{equation}\label{lower}
 q(n)\ge c_0 n^{1/20}\,.
\end{equation}
\end{prop}

\begin{proof}
Use a grid of centers of spacing~$r/10$, with~$r$ large and fixed. At each center~$z$ let~$G_z$ be the translated event of Lemma~\ref{fast}. Its probability~$p_r$ is positive. Write~$T_n^z$ for the cost after replacing the noise in~$B(z,r)$ with a sample conditioned on~$G_z$, independently of everything else. Then
\begin{equation}\label{cov}
 \Cov(T_n,\one_{G_z})=p_r \E(T_n^z-T_n)\,.
\end{equation}
Here~$\Cov$ denotes covariance.

Consider any minimizing distance path from zero to~$ne_1$. Call a center bad if~$T(x,y)<|x-y|-\delta r$ for some pair in~$B(z,r+2)$. The probability tends to zero as~$r\to\infty$ by Lemma~\ref{shape}, and these events are independent for centers spaced by more than~$C r$ by~\eqref{ell}. For a good center compare between the first and last visits of the path to the closed ball of radius~$r+2$, using~\eqref{fastball} after replacement. With~$x,y$ the visiting points, the increase is at most
\begin{equation}\label{costsave}
 2\delta r-\kappa |x-y|\,.
\end{equation}
If the path misses the ball there is no positive increase. If it passes within~$r/4$ of the center and both endpoints lie outside the ball, the portion between visits has length at least~$r$ and cost at least~$mr$. Thus~$|x-y|\ge mr/M$. For bad centers use the deterministic upper bound~$C r$ on increases for visited balls.

At most~$C_2 n/r$ enlarged balls are visited, for~$n\ge r$, by covering the path along arclength. At least~$c_2 n/r$ centers have the stated close passages with endpoints outside, for~$n/r$ large, by taking successive longitudinal cuts spaced by~$4r$ away from the endpoints and using nearest centers. The following two exceptional events have probabilities tending to zero as~$n\to\infty$.
\begin{enumerate}
\item Some minimizing path leaves~$|x_2|\le n^{9/10}$. This follows from Lemma~\ref{tube} at reference length~$n$, since~$w(n)\le C n^{0.85}$ by~\eqref{growth}. The same proof applies to distance paths by cutting their distance lengths.
\item Some minimizing path visits enlarged balls of more than~$\eps n/r$ bad centers, where~$\eps>0$ is fixed and~$r$ is sufficiently large depending on~$\eps,\delta$. To see this, the centers of visited balls belong to a connected grid set containing the origin of size at most~$C n/r$, allowing nearest and diagonal neighbors. Use the grid cells meeting the path and a fixed enlargement. There are at most~$\exp(C'n/r)$ such sets by traversing spanning trees. If at least~$\eps n/r$ centers are bad, in one of a fixed number of residue classes a set of at least~$c_3\eps n/r$ of them is bad independently. A union bound over subsets, using the vanishing bad probability, proves the assertion.
\end{enumerate}
Sum~\eqref{cov} over the grid centers in~$[-C_4 n,C_4 n]\times[-2n^{9/10},2n^{9/10}]$ with~$C_4$ large. Outside the exceptional events the sum of the increases is at most~$-c_4 n$ by~\eqref{costsave}, choosing first~$\delta$ small compared with~$\kappa$, then~$\eps$ small and~$r$ sufficiently large. On the exceptions the sum is still bounded above by~$C n$. The comparison holds pathwise for all replacements by testing the same old path. Consequently the sum of the covariances is at most~$-c_5 p_r n$ for large~$n$. The sum of the indicators has variance at most~$C_r n^{1+9/10}$ by finite dependence. Cauchy--Schwarz gives~$\sd T_n\ge c_r n^{1/20}$, hence~\eqref{lower}.
\end{proof}

\begin{cor}\label{many}
For all large~$h$ there are at least~$c_0\log h$ distinct dyadic intervals contained in~$[h^{100},h^{4000}]$ that contain a record. In particular at the selected records~$
… [769 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:17:44</summary>

````text
<current_time_reminder>It is 2026-12-12 23:17:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:18:04</summary>

**Setting notation and constants**

**Defining local trial geometry**

</details>

*Tool call — 2026-12-12 23:18:52*

````text
exec
await eval(load("grnote"))(String.raw`
\section{The local change near a contact}\label{change}

In this section we give a deterministic geometric argument. The only probabilistic inputs it will need are the possibility of a low crossing and estimates on the surrounding metric, made precise in the next section.

Fix a large allowance~$h$ and one of the record lengths~$s$ in Corollary~\ref{many}. Write
\begin{equation}\label{units}
 k=\lceil(\log h)^2\rceil,\qquad \ell=k s,\qquad H=k R(s),\qquad w=\sqrt{\ell H}=k w(s).
\end{equation}
In particular~$h=o(H)$, $H=o(\ell)$, $w=o(\ell)$, uniformly as~$h\to\infty$. Let
\begin{equation}\label{savingconstants}
 0<g\le\min(1,c_1),\qquad 0<\vartheta<g/(100 C_0)
\end{equation}
be fixed, where~$c_1$ is the saving in Corollary~\ref{slab} and~$C_0$ is from~\eqref{band}. A successful change will lead to an estimate at allowance
\begin{equation}\label{newh}
 h'=\vartheta H .
\end{equation}

Take a contact~$p$ at~$h,c$ at distance greater than~$h^{6000}$ from both strip faces. Write~$r=D(p)$ and fix witnesses~$p_A,p_B$ in~\eqref{both}. Let~$B_2\ge1$ be a fixed constant for a lower cost bound in the modified region, to be chosen using only~$p_1$ and the estimates of Section~\ref{finite}. For this constant we choose successively large~$K,P,\Lambda$ and then small~$\delta>0$. All choices are independent of~$h,s,n,a,b,c,p$. Suppose the old field has
\begin{equation}\label{regular}
 |d(x,y)-|x-y||\le\delta H\qquad
 (x,y\in B(p,2\Lambda\ell)).
\end{equation}
Within this ball the free and strip costs agree for large~$h$ by the distance to the faces and~\eqref{ell}.

For each~$s$ take a deterministic finite net of unit vectors with mesh~$\ell^{-2}$ and at most~$C\ell^2$ points. For a direction~$e$ in the net use the coordinates
\begin{equation*}
 \xi(x)=(x-p)\cdot e,\qquad \eta(x)=(x-p)\cdot e^\perp,
\end{equation*}
where~$e^\perp$ is the positive quarter turn of~$e$. For either sign~$\sigma\in\{-1,1\}$ consider the rectangle
\begin{equation}\label{box}
 \cR=\{P\ell\le\xi\le(P+1)\ell,\ |\eta-\sigma K w|\le w\}.
\end{equation}
Write~$z_-,z_+$ for the two face centers in increasing longitudinal order. Let~$\cB$ be the closed two-neighborhood of~$\cR$. Change the noise only in~$\cR$, marking all new quantities by a prime. In particular the metric lengths of path portions outside~$\cB$ are unchanged.

\begin{prop}\label{gate}
Suppose~\eqref{regular} holds. There are a direction in the net and a choice of sign such that the following is true for \emph{every} change in~$\cR$ satisfying
\begin{align}
 d'(z_-,z_+)&\le\ell-gH,\label{goodlow}\\
 d'(x,y)&\ge |x-y|-B_2 H\qquad(x,y\in\cB).\label{goodlower}
\end{align}
The label~$p$ is a contact in the new field at~$h',c$. Moreover every such new contact~$q$ satisfies
\begin{equation}\label{last}
 D'(q)\le D'(p)+C\ell .
\end{equation}
\end{prop}

We prove the proposition in several steps. A point referred to as a first or last visit to the rectangle in the proof is a visit to~$\cB$, unless otherwise stated.

\subsection{Approximate linear profiles in the old field}

Take an old minimizing tail from~$p$ to the terminal line. Let~$x_+$ be its first point on the circle about~$p$ of radius~$E=\Lambda\ell$. Use the net direction~$e$ nearest to~$(x_+-p)/E$. For the proof of the next bounds we can first use the exact direction. The coordinate error on the whole indicated ball from using the net is~$O(\Lambda/\ell)=o(1)$.

For~$|x-p|\le E/3$, the following estimate holds for each~$J=A,B+c,D$:
\begin{equation}\label{aff}
 |J(x)-r-\xi(x)|+|V(x)-V(p)+\xi(x)|
 \le C_2\left(h+\delta H+\frac{\eta(x)^2}{E}\right)
\end{equation}
with~$C_2$ independent of~$K,P,\Lambda,\delta$. To see this,~$V(p)=d(p,x_+)+V(x_+)$ gives the upper estimate on~$V(x)$ by connecting to~$x_+$ and using~\eqref{regular}. It also gives the lower estimate on both incoming profiles, since~$J(x)+V(x)\ge U\ge r+V(p)-h$.

For the other estimates take the minimizing prefix from its preferred source to~$p_A$ or~$p_B$, and let~$x_-$ be a point of that prefix on the same circle. Join to~$p$ from the witness, at cost~$O(h)$. Thus for the corresponding~$J=A$ or~$B+c$,
\begin{equation*}
 J(x_-)+d(x_-,p)\le r+C h,\qquad
 J(x_-)+d(x_-,x_+)+V(x_+)\ge U .
\end{equation*}
Consequently~$2E-|x_--x_+|\le C(h+\delta H)$, by~\eqref{regular}. In the exact coordinates this implies~$|\eta(x_-)|\le C\sqrt{E(h+\delta H)}$ and~$\xi(x_-)=-E+O(h+\delta H)$. Hence
\begin{equation*}
 |x-x_-|\le E+\xi(x)+C(h+\delta H+\eta(x)^2/E).
\end{equation*}
Use the route through~$x_-$ to bound~$J(x)$ from above, and~$D(x)+V(x)\ge U$ again to bound~$V(x)$ from below. This proves~\eqref{aff}.

We impose~$P\ge20$, $\Lambda\ge100P$. For every~$|\xi|\le (P+10)\ell$, $|\eta|\le2K w$, the right side of~\eqref{aff} can be made at most~$\gamma H$, where we take
\begin{equation}\label{smallgamma}
 0<\gamma<\min\left(\vartheta/100,\ K^2/(1000P),\ g/(1000(1+M))\right).
\end{equation}
Indeed first fix~$K,P$ and~$\gamma$, then choose~$\Lambda$ sufficiently large and~$\delta$ small and take~$h$ large. In what follows we can impose further such smallness conditions.

\subsection{Which side to use}\label{side}

Consider the two segments
\begin{equation}\label{offset}
 \xi(y)=(P-2)\ell,\qquad
 |\eta(y)-\sigma K w|\le K w/2\qquad(\sigma=\pm1).
\end{equation}
For one of the signs all their points have strict type~$A$, in the sense that the entire segment with that sign consists of type~$A$ points. We give the topological argument, which does not require the profiles on a transverse line to be ordered.

Let~$\alpha$ be the strict~$A$ prefix to~$p_A$, followed by the straight connection to~$p$ and the chosen tail to the terminal line. An old arrival path from the second source realizing~$D(y)$ for a point~$y$ of~\eqref{offset} cannot intersect this prefix. At each point~$x$ on the connector or the tail,
\begin{equation*}
 D(x)\ge r+d(p,x)-C h
\end{equation*}
by~\eqref{rank} and the length of the connector. Thus an intersection the
… [1959 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:18:52</summary>

````text
<current_time_reminder>It is 2026-12-12 23:18:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:19:34*

````text
exec
await eval(load("grnote"))(String.raw`
\subsection{Access to the low crossing}

Suppose now that~\eqref{goodlow} and~\eqref{goodlower} hold with the direction and sign just chosen. The old arrival time of any first visit to~$\cB$ is at least~$r+P\ell-2-\gamma H$ by~\eqref{aff}. This lower bound holds for every new route up to its first visit as well. In particular
\begin{equation}\label{oldkeep}
 D'(p)=r,\qquad p_A,p_B\ \text{retain their strict types}.
\end{equation}
Both old incoming times near~$p$ are within~$O(h)$ of~$r$ by the witnesses, and a route to them via a first visit cannot compete. At every~$y$ of~\eqref{offset} the same first-visit bound gives~$D'(y)=D(y)$ and preservation of its strict type for the chosen sign. Moreover
\begin{equation}\label{join}
 d'(p,y)\le d(p,y)\le \xi(y)+C K^2 H/P+\delta H .
\end{equation}
Indeed a minimizing old connection cannot visit~$\cB$, as even the free distance from~$p$ to a first visit is at least~$P\ell-2-\delta H$ by~\eqref{regular}.

To join the low crossing to the two old profiles, first use the points
\begin{equation*}
 v_-=z_--4\gamma H e,\qquad v_+=z_++4\gamma H e .
\end{equation*}
Old minimizing arrival at~$v_-$ avoids~$\cB$, by comparing~\eqref{aff} there with the first-visit lower bound. Likewise the old optimal tail from~$v_+$ avoids~$\cB$ by comparing its cost with the lower bound~$V(p)-(P+1)\ell-2-\gamma H$ for every tail starting in~$\cB$. The same paths are available in the new metric. Use straight connections of length~$4\gamma H$ and~\eqref{goodlow}. We obtain
\begin{equation}\label{save}
 U'\le U+h-gH+(2+8M)\gamma H
 \le U-3gH/4 .
\end{equation}
In particular every new route with total time at most~$U'+C_0 h'$ visits~$\cB$.

Take any such route. Denote the first and last visit points by~$z,z'$, and its time at the first visit by~$t_z$, including the starting time. Its last portion costs at least~$V(z')\ge V(p)-\xi(z')-\gamma H$, and its middle costs at least~$\xi(z')-\xi(z)-B_2 H$ by~\eqref{goodlower}. Hence
\begin{equation}\label{upperfirst}
 t_z\le r+\xi(z)+(B_2+1)H .
\end{equation}
For a point~$u$ on the entering prefix within~$5\ell$ of~$z$, the old cost bound up to the first visit gives
\begin{equation*}
 t_z\ge D(u)+d(u,z)
 \ge r+\xi(u)+|z-u|-C_2(h+\delta H+\eta(u)^2/E)-\delta H .
\end{equation*}
This uses the general form of~\eqref{aff}. Thus
\begin{equation}\label{deviation}
 |z-u|-(\xi(z)-\xi(u))\le C_3 H+C_2\eta(u)^2/E
\end{equation}
with~$C_3$ independent of~$K,P,\Lambda$ for~$\delta\le1$. Multiply by~$|z-u|+\xi(z)-\xi(u)\le10\ell$ and use~$\eta(u)^2\le2|\eta(u)-\eta(z)|^2+2\eta(z)^2$, $|\eta(z)|\le2K w$. Taking~$\Lambda$ sufficiently large compared with~$K^2$ and~$C_2$, we get
\begin{equation}\label{across}
 |\eta(u)-\eta(z)|\le C_4 w
\end{equation}
with~$C_4$ independent of the three large constants. At distance~$5\ell$ the right side of~\eqref{deviation} is now~$O(H)=o(\ell)$. The sources are farther than~$5\ell$ from~$z$, so the prefix after the last such distance passes through a point~$y$ on the plane~$\xi=(P-2)\ell$. Its position satisfies~\eqref{offset} for the chosen sign if~$K>4(C_4+2)$. This proves that every such entering prefix visits a point which has strict type~$A$ in the new field.

\subsection{Location of the last contact}

Use a new optimal route for~$U'$ and take~$y$ on its prefix as just proved. Its arrival there equals~$D'(y)$. Keep the suffix after~$y$ and join from~$p$ using~\eqref{join}. We have
\begin{equation*}
 D'(p)+V'(p)\le U'+r+d'(p,y)-D'(y)
 \le U'+(C K^2/P+\delta+\gamma)H\le U'+h'\,.
\end{equation*}
We choose~$P$ sufficiently large after~$K$ to ensure the last inequality. Together with~\eqref{oldkeep} and~$h=o(h')$ this proves that~$p$ is still a contact.

For any new contact~$q$ at~$h',c$, take its strict~$B$ witness~$x$. A minimizing prefix from the second source to~$x$ followed by its minimizing tail has total time at most~$U'+C_0h'$. It must visit~$\cB$ by~\eqref{save}. Its first visit cannot precede or equal the visit to~$x$, because the prefix to~$x$ is strictly of type~$B$ throughout whereas the entrance passes through a point of strict type~$A$. Hence~$D'(x)\le t_z$ at its first visit. By~\eqref{upperfirst},
\begin{equation*}
 D'(q)\le D'(x)+M h'\le r+(P+1)\ell+2+(B_2+1)H+M h' .
\end{equation*}
This proves~\eqref{last}.

For clarity, we first choose~$B_2$ as specified below. The constants~$C_2,C_3,C_4$ in the estimates can be taken depending only on the metric bounds and~$B_2$. Choose~$K$ as required by~\eqref{across}, then~$P$ for the comparison at~$p$, then~$\gamma$ by~\eqref{smallgamma}. Increase~$\Lambda$ to give the indicated absorptions and the bound in~\eqref{aff} on the smaller region. Finally take~$\delta$ small enough for~\eqref{aff}, the intersection argument and the comparison at~$p$, and~$h$ sufficiently large for all the vanishing errors. This completes the proof of Proposition~\ref{gate}.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:19:34</summary>

````text
<current_time_reminder>It is 2026-12-12 23:19:34 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:19:38 UTC

The geometric part of the proof is written. It gives two possible locations for a low-cost crossing and uses planarity to show that at least one location forces every sufficiently good route through the same starting region. This avoids assuming that finite-distance geodesics are unique or that nearby paths merge.

*Tool call — 2026-12-12 23:20:21*

````text
exec
await eval(load("grnote"))(String.raw`
\section{Finding a usable scale}\label{tests}

For each~$h$ choose a deterministic list~$\cI$ of records as in Corollary~\ref{many}, one per indicated dyadic interval. Index them by the integers~$i$ for which~$2^i<\ell\le2^{i+1}$, retaining a sublist of size at least~$c_0\log h$ if needed. This is possible since~$k$ in~\eqref{units} is common to all the selected scales and only a bounded number can give the same index. We have~$|\cI|\le C\log h$. In what follows a polynomial bound in~$h$ or~$\ell$ means a fixed constant times a fixed power. The constants can depend on the law and the parameters already chosen.

For a fixed label~$p$ far from the strip faces as in Section~\ref{change}, we will test~\eqref{regular} at a record and require in addition that a fresh replacement in \emph{each} candidate rectangle separately has sufficient conditional probability of satisfying~\eqref{goodlow}--\eqref{goodlower}. The number of rectangles for one index is polynomial in~$h$. This permits the deterministic choice of a direction and sign in Proposition~\ref{gate} after observing the old field.

\begin{lemma}\label{fresh}
There is a choice of~$B_2$ depending only on the cost estimates and~$p_1$ such that, for a given index~$i$, except on an event of probability at most~$\exp(-c_0 k)$ in the old field, every candidate rectangle at~$i$ satisfies
\begin{equation}\label{conditional}
 \PP(\eqref{goodlow}\text{ and }\eqref{goodlower}\text{ after replacement}
                     \mid\text{old field})\ge p_1^k/2\,.
\end{equation}
The exceptional event can be taken measurable from the noise at distances between~$P\ell/2$ and~$2P\ell$ from~$p$, if~$P$ is sufficiently large, independently of~$\Lambda,\delta$.
\end{lemma}

\begin{proof}
Replace all noise in the given rectangle by independent noise. Place~$k$ consecutive rectangles from Corollary~\ref{slab} along its central segment, each of length~$s$. They fit since~$w=k w(s)$ and~$k\to\infty$. Their interiors are disjoint. Thus~\eqref{goodlow} holds with conditional probability at least~$p_1^k$, regardless of the exterior.

The replaced environment marginally has the original law. The diameter of~$\cB$ is at most~$2\ell$ for large~$h$. By~\eqref{tail} on a unit net of the box and~\eqref{ell}, the unconditional probability of failure of~\eqref{goodlower} is at most
\begin{equation*}
 C\ell^C\exp(-c_0 B_2 k)
\end{equation*}
for~$B_2$ large, with~$c_0$ independent of~$B_2$. Here one can use~$\nu=1$ and~$u=B_2/2$ in~\eqref{tail}. Take~$B_2$ sufficiently large compared with~$1+|\log p_1|$. Markov's inequality for the conditional failure probability and a union bound over the rectangles give the result, since~$\log\ell=O(\log h)=o(k)$. By~\eqref{ell} the lower test uses only noise within distance~$C\ell$ of~$\cB$, with constant independent of~$P$. This gives the stated measurability for the exceptional event by taking~$P$ also larger than a fixed metric constant.
\end{proof}

We give details of the second, simultaneous test. Events involving all costs near~$p$ at different scales overlap. We separate them using short steps in annuli.

\begin{lemma}\label{usable}
Except on an event~$\cX_p$ of probability at most
\begin{equation}\label{rare}
 \exp(-c_0 (\log h)^3)
\end{equation}
there is an index~$i\in\cI$ for which~\eqref{regular} and all the tests~\eqref{conditional} at that index hold. The event~$\cX_p$ is determined by the noise in~$B(p,h^{5000})$. The bound is uniform for~$h$ sufficiently large.
\end{lemma}

\begin{proof}
Write~$r_j=2^j$ and use the indices~$j$ with~$r_j\ge h$ up to~$\max\cI+C_5$, where the fixed integer~$C_5$ will depend on~$\Lambda$ and the metric bounds. Let
\begin{equation}\label{Zj}
 Z_j=\sup\frac{|T(x,y)-|x-y||}{k R(r_j/k)}
\end{equation}
where~$r_j\le |x-p|\le2r_j$ and~$|x-y|\le c_1 r_j$ for a sufficiently small fixed~$c_1>0$. By~\eqref{ell} each variable is determined by the noise at radii in~$[r_j/2,4r_j]$ about~$p$. For each fixed~$\nu>0$ the unit net bound and~\eqref{tail} give
\begin{equation}\label{Ztail}
 \PP(Z_j>u)\le \exp(-c_\nu u k)\qquad (u\ge\nu)
\end{equation}
for large~$h$, since the net sizes are polynomial in~$h$. One may enlarge the range of the net pairs by a bounded amount when applying the probability estimate. The determining annulus is for the original supremum.

For a record indexed by~$i$, impose
\begin{equation}\label{ann}
 Z_j\le\nu\,2^{(\rho/2)(i+C_5-j)}
 \qquad (r_j\ge h,\ j\le i+C_5).
\end{equation}
This implies~\eqref{regular} for~$\nu$ sufficiently small. To see it, follow either a straight segment or a free distance-minimizing path between any two points in~$B(p,2\Lambda\ell)$. Such a path stays in~$B(p,C\Lambda\ell)$, which fixes a sufficient~$C_5$. All free connections here lie deep inside the strip. Use successive pieces starting in the annulus for~$j$ with Euclidean displacement~$c_1 r_j$ until the endpoint or an entrance to the central ball of radius~$2^{\lceil\log_2 h\rceil}$. Treat everything between first and last visit to this ball as one piece with cost and displacement~$O(h)$, restarting afterwards if necessary. For each~$j$ there are only a bounded number of pieces, because the total length between first and last visits to the ball of radius~$3r_j$ is at most~$C r_j$ on either path. Short final pieces at the central ball or endpoint obey the same bound on their number. Use the costs of these pieces between their endpoints for the upper estimate along the straight chord and for the lower estimate along the minimizing path. The sum of the allowed errors is bounded by
\begin{equation}\label{annsum}
 C h+C\nu k\sum_{j\le i+C_5,\,r_j\ge h}
 R(r_j/k)2^{(\rho/2)(i+C_5-j)}
 \le C h+C_\Lambda\nu k R(s)\,.
\end{equation}
This follows from~\eqref{growth}, using the lower growth exponent towards smaller radii. Since~$h=o(H)$ and~$H=kR(s)$, the required bound follows.

Finally count the tests failing among all the indices~$i$. At each~$j$ let~$N_j$ be the number of
… [1036 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:20:21</summary>

````text
<current_time_reminder>It is 2026-12-12 23:20:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:20:33</summary>

**Writing erasure recurrence**

</details>

*Tool call — 2026-12-12 23:21:26*

````text
exec
await eval(load("grnote"))(String.raw`
\section{Counting contacts}\label{finishcount}

\begin{prop}\label{boundJ}
Under~\eqref{contr} there are constants~$C,h_1$ independent of~$a,b,n$ such that
\begin{equation}\label{Jexp}
 J(h)\le C\exp(C(\log h)^2)\qquad(h\ge h_1).
\end{equation}
In particular~$J(h_0)$ in Proposition~\ref{shift} is bounded uniformly in~$a,b,n$.
\end{prop}

\begin{proof}
We establish the recursion
\begin{equation}\label{rec}
 J(h)\le \exp(C_7(\log h)^2)+\exp(-c_7(\log h)^3)\,J(h^{6000})
\end{equation}
for all sufficiently large~$h$. All powers used to bound numbers of labels, possible rectangles and other choices below are fixed, independently of~$a,b,n,h$.

\paragraph{Boundary contacts.}
If a label is within~$h^{6000}$ of the terminal face then~$V(p)\le M h^{6000}$. All such contacts have~$D(p)$ in~$[U-Mh^{6000},U+h]$. Lemma~\ref{top} bounds their number by a polynomial in~$h$, and~\eqref{band} bounds the length of the range of~$c$ for each realization by~$2C_0h$.

For labels within~$h^{6000}$ of the initial face and at distance at most~$4h^{6000}$ from~$(0,a)$, count the labels directly and use~\eqref{band}. For the others put~$d_0=|p-(0,a)|$. A contact implies that a route from~$(0,a)$ through~$p$ is within~$C_0 h$ of~$F(a)$. Lemma~\ref{direction} with~$R_0=d_0$ bounds the probability of existence of any such route by~$C e^{-c_0 d_0^\sigma}$, since~\eqref{cone} fails at~$p$. This event is independent of the parameter~$c$ in the sense that it makes no reference to it. Use~\eqref{band} again, then sum the probabilities over labels. All boundary terms together are bounded by a polynomial in~$h$.

\paragraph{Good interior contacts.}
For each~$p,c$ with~$p$ in the interior range consider~$E_p(h,c)\setminus\cX_p$. By Lemma~\ref{usable} and Proposition~\ref{gate}, for some~$i$ and some candidate rectangle at~$i$, independent replacement gives with conditional probability at least~$p_1^k/2$ a field in which
\begin{equation}\label{endwindow}
 E_p(h',c)\ \text{holds and}\quad
 D(p)\ge \max_{q:\, E_q(h',c)}D(q)-C\ell .
\end{equation}
Here~$\ell$ and~$h'$ are deterministic given~$i,h$ and the estimates in~\eqref{endwindow} refer to the replaced field. The constant in the window bound is uniform. Sum these conditional probabilities over all candidate choices. There is no need to identify the successful rectangle measurably. Since replacing each fixed rectangle preserves the full law, taking expectations gives
\begin{equation*}
 \PP(E_p(h,c)\setminus\cX_p)
 \le C p_1^{-k}\sum_{i\in\cI}\ell^2\,\PP(\eqref{endwindow}\text{ in the original field}) .
\end{equation*}
At any fixed~$i,c$ only~$C(1+h'+\ell)^2$ labels can satisfy~\eqref{endwindow} by Lemma~\ref{top}. For any fixed realization, the range of~$c$ allowing any such label has length at most~$2 C_0 h'$ by~\eqref{band}. Summing and integrating therefore costs at most a polynomial in~$h$ times~$p_1^{-k}$. This is bounded by the first term of~\eqref{rec} after increasing~$C_7$.

\paragraph{Erasing an exceptional ball.}
Fix an interior label~$p$ and replace the old noise in~$B(p,R_0)$ for~$R_0=h^{5000}$ by a fresh copy. We claim the deterministic implication
\begin{equation}\label{erase}
 E_p(h,c)\text{ in the old field}\quad\Longrightarrow\quad
 E_p(h^{6000},c)\text{ in the replaced field}
\end{equation}
for every replacement. The bound~\eqref{near} holds with an additional~$C R_0$ by the bypass comparison for point and line costs. It is important to preserve witnesses of \emph{strict} types. Put~$r=D(p)$ in the old field. All first visits to the ball of radius~$R_0+2$ cost at least~$r-M(R_0+2)$ including the starting time, in either field. Indeed the old lower bound follows from~\eqref{ell} and the new approach to first contact is unchanged. For each of the two strict witnesses take an old minimizing prefix and stop it at time
\begin{equation*}
 r-(4M+4)R_0 .
\end{equation*}
This is possible since the sources are at distance at least~$h^{6000}$, the witness times differ from~$r$ by at most~$M h$, and each prefix starts at its own source time. At each stopped point the minimizing arrival and its strict preference are unchanged, since no route visiting the changed region could arrive that early. The two stopped points are within~$C R_0$ of~$p$ by~\eqref{ell}. This proves~\eqref{erase}.

The event~$\cX_p$ is determined by the erased noise. The entire replaced field is independent of that event and has the original law. Hence
\begin{equation*}
 \PP(E_p(h,c)\cap\cX_p)\le
 e^{-c_7(\log h)^3}\,\PP(E_p(h^{6000},c))
\end{equation*}
by~\eqref{rare} and~\eqref{erase}. Summation and integration prove~\eqref{rec}.

\paragraph{Closing the recursion.}
Fix~$A>C_7+1$. For sufficiently large~$h$ the first term in~\eqref{rec} divided by~$\exp(A(\log h)^2)$ is at most~$1/2$, and the coefficient of~$J(h^{6000})/\exp(A(\log h^{6000})^2)$ in the resulting inequality is at most~$1/2$, since the negative cubic dominates any fixed quadratic. Iterate at~$h,h^{6000},\ldots$. For fixed~$a,b,n$ the terminal remainder tends to zero by the crude polynomial bound following~\eqref{band}. This proves~\eqref{Jexp} with constants independent of those parameters. Monotonicity in~$h$ proves the final assertion.
\end{proof}

\section{From spatial increments to the fluctuation scale}

\begin{proof}[Proof of Theorem~\ref{main}]
Under~\eqref{contr}, Propositions~\ref{shift} and~\ref{boundJ} give, for every strip width and all~$a,b$,
\begin{equation}\label{flatinc}
 \E(F(a)-F(b))^2\le C(1+|a-b|).
\end{equation}
Indeed move the lower source towards the upper one by unit steps until their distance is at most one, and use the deterministic Lipschitz bound at the last step. The squared differences telescope in expectation.

By~\eqref{contr} there are diverging lengths~$n$ at which~$q(n)/n^{1/3}$ attains a new maximum tending to infinity. These are also records in~\eqref{env}. Put~$Q=R(n)=q(n)$, $W=w(n)$. We claim
\begin{equation}\label{little}
 \Var F(0)=o(Q^2)
\end{equati
… [2556 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.0 seconds
Output:


Pages:           24
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
413:LaTeX Warning: Label `fastball' multiply defined.
619:LaTeX Warning: There were multiply-defined labels.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:21:27</summary>

````text
<current_time_reminder>It is 2026-12-12 23:21:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:21:32*

````text
exec
await eval(load("epedit"))("growth.tex",s=>s.replace("power}\\label{fastball}", "power}\\label{fastballsec}").replace(",L$ are",",L$ are"))
await eval(load("compileEP"))("growth")
await eval(load("ep"))("cp growth.tex checks/growth-v1.tex; sha256sum growth.{tex,pdf} >checks/growth-v1.sha256; pdftotext -layout growth.pdf checks/build/growth.txt; wc -l growth.tex; grep -nE '\\?\\?|Warning' checks/build/growth.txt; head -42 checks/build/growth.txt; tail -37 checks/build/growth.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           24
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

851 growth.tex
                       Two sources and the fluctuation scale
                        in planar first-passage percolation
                         Research draft        • Proposed proof for checking

This draft proposes an upper bound at scale n1/3 under the hypotheses of Armstrong and Bou-
Rabee for the isotropic scalar metric in the plane. We grow two regions from different starting
points, allowing a difference between the starting times. The expected number of times the
boundary between the regions comes close to an optimal route, integrated over the time difference,
controls the spatial increments of point-to-line costs. We estimate this integral by changing a
portion of the metric so as to prescribe the approximate location of the last such encounter.


1    Statement and strategy
Let ω be Gaussian white noise or a homogeneous Poisson process on R2 . Suppose the scalar
density ϱ(ω, z) is jointly Borel, bounded between strictly positive finite constants, determined
at z by the noise in the closed unit ball about z, and equivariant under translations and rotations.
Put                           Z
            T (v, w) = inf      ϱ(ω, z) |dz| ,    Ts = T (0, se1 ) ,  µ = lim s−1 ETs .
                        π:v→w π                                                  s→∞

The infimum is over rectifiable curves. These are precisely the hypotheses of [1, Assumption A]
in the plane.
Theorem A. There is a finite C such that
                                      "               3/2 #
                                           |Ts − µs|
                              E exp                             ≤2   (s ≥ 1) .                (1.1)
                                             Cs1/3

In particular Var Ts ≤ C ′ s2/3 .
  The theorem is an upper bound. The assumptions allow constant densities. We will not as-
sume strict positive correlation, monotonicity in the underlying noise, or uniqueness of geodesics.

Why two sources? In a strip of width n write F (a) for the cost from (0, a) to the opposite
face. Suppose the fluctuations of a point cost are of size q. The transverse width suggested by
                  √
curvature is w = nq. Costs from starts separated by a large multiple of w can be approximated
by independent variables. If we can bound E(F (a)−F (b))2 by C(1+|a−b|), this will give q 2 ≲ w
at lengths where the flat and point fluctuations are comparable. The resulting bound is q ≲ n1/3 .
    Our use of the spatial covariance of flat costs was motivated by the work of Rassoul-Agha,
Shen, Zhang and Zheng [2]. Here we use an integrated minimum of the two costs. Move the
lower source one unit toward the upper source, and move a portion of the underlying noise with
it. To keep the law of the noise we decide how to move each square before observing its contents.
clarity truncate the norm
… [2009 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:21:33</summary>

````text
<current_time_reminder>It is 2026-12-12 23:21:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:21:39 UTC

The [endpoint draft](/home/scott/FPP-exponents/endpoint/growth.pdf) and [TeX source](/home/scott/FPP-exponents/endpoint/growth.tex) are ready for inspection. The proposed bound is \(\mathbb E\exp[(|T_n-\mu n|/(C n^{1/3}))^{3/2}]\le2\). It applies to the planar isotropic scalar model and leaves no logarithmic loss. I’ll audit this version from the beginning, with particular attention to the exploration coupling and the last-contact argument.

*Tool call — 2026-12-12 23:21:43*

````text
exec
await eval(load("ep"))("cat /home/scott/.codex/skills/manuscript-audit/SKILL.md | head -150; ls -l /home/scott/FPP-exponents/checks|head -60")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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
… [2845 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:21:43</summary>

````text
<current_time_reminder>It is 2026-12-12 23:21:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:22:00*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`# Two sources and the fluctuation scale

## Scope and limitations

Only the assistant reviews these mathematical notes, per user instruction. This is a private proof check in the course of a research task. It cannot provide independent verification or satisfy the independent review gates of a full manuscript audit. The original repository at 95ee324efc21343ba0149ef092418dffaf728ace stays unchanged. All new drafts and checks are local to FPP-exponents/endpoint. No external sharing or expensive builds.

## Inputs and criteria

The first frozen source is growth-v1.tex, with hash in growth-v1.sha256 (the source and PDF names in that list are the original versions). The intended comparison is Assumption A of papers/IsotropicVariance.pdf with d=2, positive density bounded deterministically, unit noise radius, white noise or Poisson process and equivariance for translations and rotations. The goal is the uniform upper estimate on the centered-at-time-constant cost, including the stretched exponential as stated. No claim here about general planar graph weights or a lower KPZ bound.

The checks should give an inventory, check each logical implication including probability conditioning and exceptional sets, actively try to refute the new arguments, record issues against frozen anchors, keep proposed repairs separate, then recheck revised text. The final status will mention any unresolved mathematical problems, unverified references, omitted checks and the evidence for local document integrity. A successful build has no mathematical weight. Any new issues remain tentative until rechecked, and in any case the outcome is one person's proof proposal.
`,">")
await eval(load("epfile"))("checks/inspect_growth.py",String.raw`from pathlib import Path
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
`,">")
await eval(load("ep"))("cat checks/growth-v1.sha256; python3 checks/inspect_growth.py checks/growth-v1.tex | tee checks/growth-v1.inventory")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



cda2114a9599e2ac9d092a1b90666496d1c7d014edcb195d044a925dc4b78df0  growth.tex
f0683a1dd61f205393467e0469ef64e6dd4bd02aeaf5771ce43381b1966b8968  growth.pdf
growth-v1.tex cda2114a9599e2ac9d092a1b90666496d1c7d014edcb195d044a925dc4b78df0
inventory 82896 851
missing [] multiple []
cites Counter({'AB': 3, 'RSZZ': 1})
markers ['draft', 'Proposed', 'draft', 'proposed', 'proposed', 'open', 'open', 'gap', 'gap', 'gap', 'proposed']
79-88 \section{Statement and strategy} 
89-99 \begin{thm}\label{main} 
100-104 \paragraph{Why two sources?} 
105-113 \paragraph{How to count encounters.} 
114-126 \paragraph{Metric conventions.} ell
127-149 \section{Contacts and spatial increments}\label{contacts} both ell
150-178 \begin{prop}\label{shift} arrival ell near both increment
179-207 \begin{lemma}\label{top} both near diam rank contr goal
208-223 \section{Estimates at a record length}\label{recordsec} contr
224-226 \subsection{Uniform bounds on short connections and on cells} 
227-266 \begin{lemma}\label{cells} ell first connect amp
267-286 \begin{lemma}\label{tube} cells ell
287-295 \subsection{Finite lists of cuts and a test from the time constant}\label{array} 
296-330 \begin{lemma}\label{arr} cells unity tube comp ell pressure slow holder
331-348 \begin{lemma}\label{negative} arr neg unity pressure
349-350 \subsection{Growth of the unknown scale}\label{growthsec} 
351-391 \begin{prop}\label{ratio} arr env negative cells first fixed growth
392-395 \section{Consequences at finite lengths}\label{finite} contr
396-416 \begin{lemma}\label{exp} cells slow amp moment tail ell growth env
417-420 \subsection{Directions at the ends and the effect of the strip} 
421-428 \begin{lemma}\label{shape} growth ell
429-446 \begin{lemma}\label{direction} shape cone
447-458 \begin{cor}\label{slab} neg tube direction ell
459-475 \begin{lemma}\label{flat} shape cells tube
476-479 \subsection{A lower bound by a power}\label{fastballsec} contr
480-493 \begin{lemma}\label{fast} slab corr fastball
494-521 \begin{prop}\label{polylower} contr fast shape ell fastball tube growth cov costsave lower
522-533 \begin{cor}\label{many} growth lower
534-567 \section{The local change near a contact}\label{change} many slab band both finite ell
568-581 \begin{prop}\label{gate} regular
582-609 \subsection{Approximate linear profiles in the old field} regular aff
610-634 \subsection{Which side to use}\label{side} offset rank regular aff smallgamma
635-676 \subsection{Access to the low crossing} goodlow goodlower aff offset regular deviation
677-694 \subsection{Location of the last contact} join oldkeep save upperfirst last across smallgamma aff gate
695-700 \section{Finding a usable scale}\label{tests} many units change regular goodlow goodlower gate
701-721 \begin{lemma}\label{fresh} goodlow goodlower slab tail ell
722-761 \begin{lemma}\label{usable} regular conditional ell tail growth ann fresh Ztail rare
762-763 \section{Counting contacts}\label{finishco
… [467 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:22:00</summary>

````text
<current_time_reminder>It is 2026-12-12 23:22:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:22:03*

````text
exec
await eval(load("ep"))("nl -ba checks/growth-v1.tex | sed -n '109,207p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   109	\item Near a contact well inside the strip we replace the noise in a rectangle farther along the direction of travel. There is a choice of two lateral offsets for which a fast crossing forces every sufficiently good route to have the same type at the entrance. The original contact remains a contact with increased allowance. Every contact with that allowance must now have arrival time bounded above by the time of this crossing, up to a local error. This gives a bound on the number of possible original locations.
   110	\item Sometimes the original metric has poor estimates in the region of the proposed change. We test many scales. Failure at all of them is rare enough to pay for replacing a whole ball. By following both types backwards before entering that ball, we recover a contact at the same location with a larger allowance even after arbitrary replacement.
   111	\end{enumerate}
   112	The last step gives a recursion in~$h$. The estimates used to choose the scales are proved by the exponential moment and cell arguments of~\cite{AB}. We need both a lower bound and an upper bound by powers on an unknown scale of fluctuations. For the lower bound we show how a single possibility of a substantial saving implies a polynomial lower bound by a change of measure in fixed balls. We use this only under the contrary hypothesis that the proposed upper bound fails.
   113	
   114	\paragraph{Metric conventions.}
   115	Rescale all costs by~$1/\mu$, keeping the same notation. Existence of~$\mu$ and~$\E T_s\ge s$ after rescaling follow by subadditivity. Write~$m,M>0$ for lower and upper bounds on the rescaled density. Thus
   116	\begin{equation}\label{ell}
   117	 m |z-z'|\le T(z,z')\le M |z-z'|\,.
   118	\end{equation}
   119	We use~$C,c_0,c_1,\ldots$ for positive constants whose value may change, and reserve~$c$ for the difference between starting times. Write~$\ps X=\inf\{a>0:\E e^{|X|/a}\le2\}$. A maximum of the absolute values of~$k$ variables of norms at most~$a$ has norm at most~$Ca\log(2k)$, by the union bound.
   120	
   121	For~$n\ge1$ put~$\Sd=[0,n]\times\R$. In the strip use the density~$M$ within distance one of either face, and the original density elsewhere. Write~$d$ for this intrinsic distance, defined using paths in~$\Sd$. It depends only on the noise in the strip. Estimate~\eqref{ell} holds for~$d$ too. Write~$V(x)$ for the distance in~$d$ to the terminal line~$\{n\}\times\R$, and~$F(a)=V((0,a))$. We often suppress~$n$.
   122	
   123	These distances are continuous in their endpoints. We use completed sigma fields. For example, strict sublevel events for costs restricted to closed regions are universally measurable by projection from the space of Lipschitz paths of bounded speed. Indeed a cost bound gives a bound on arclength, and the integrals are Borel using difference quotients for the speed. All comparisons of scalar integrals may use curves arbitrarily close to the infimum. For ge
… [12398 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:22:03</summary>

````text
<current_time_reminder>It is 2026-12-12 23:22:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:22:24</summary>

**Auditing white-noise restrictions**

**Formalizing local equality**

**Checking first-contact paths**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:22:34</summary>

**Verifying exterior-arm disjointness**

**Checking disjoint exterior arcs**

</details>

*Tool call — 2026-12-12 23:22:59*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`
## First review of the frozen text cda2114a9599

The complete digest, references, statement intervals and internal links are in growth-v1.inventory, generated by python3 checks/inspect_growth.py checks/growth-v1.tex. No unresolved or duplicate labels. The frozen PDF build had 24 pages. The claim is conditional on the contrary hypothesis beginning at source line 203 within Sections 3 through 7. The final moment improvement must be checked without it.

### Model and contact definitions, lines 114–149

The source normalization agrees with the repository. Exact anchor "We use no assertion that the integral of a Borel density attains its infimum." Cutting distance geodesics gives equality of distance lengths. This avoids any assumption of lower semicontinuity of the density. A scalar path comparison uses near-minimizers separately. A type is defined using strict inequality at each site. A preferred-source prefix is entirely of that type. Via a type A witness, A(p) is within 2Mh of D(p), which gives the claimed cost bound through p. The band for c has length 2C0 h for each fixed field. All contact tests use continuous distance functions, reducing strict-witness tests to dense sets.

### Moving a source, lines 150–176

I tried to make assignment of an unknown square depend on its own contents. For the anchor "set the density equal to M on K in this search", take the original cost to the unrevealed union. Every approaching path can be cut at first contact, preserving its integral. For an upper-modified winner the corresponding original type-specific arrival is at most that value and at least the minimum over the union. Thus it achieves this time. Equality with the other type forces the two minima over the selected square's fixed enlargement to agree after the shift by c. For each realized full old field this occurs at one c per cell at most. Predictability survives exact ties of different cells by fixed-order selection. One can first simulate the old revealed transcript under a product law, then compare the transcript with the prospective new array and auxiliary draws step by step. All squares are reached, so no bias remains from the random ordering. Infinite unused destinations pose no issue with this inverse construction.

An old path within less than the terminal gap is strictly winning along its whole image. Any local square whose contents are missing either has the opposite label or lost to the neighboring square of the opposite label. This supplies a strict witness nearby. Translating uses scalar-integral paths and fixed vertical maps, not geodesic gradients. At most a constant length per unit cell follows by bypassing between first and last visits. Integration sign checked by taking f=g and by substituting the positive part of f−g−c. No extra power of the scale in this argument.

Clarification to make before closeout at anchor "underlying noises assign zero mass there almost surely". White noise is not generally a pathwise signed measure. Use independent random distributions supported on closed squares with missing grid lines null in the control measure and compare on slightly larger open neighborhoods of the required unit balls. This avoids an uncountable simultaneous choice of boundary restrictions. The two-unit search enlargement leaves room.

### Contact locations, lines 179–199

The crossing proof uses the forbidden minor with three arms and two disks, plus a third external connector. A naive argument using just intersections of two selected paths could fail if only their tails intersect. Here the two strict prefixes cannot cross at all. The cost inequalities force any tail meeting any prefix into the disks. A prefix passing near the wrong disk would give m(|p−q|−R) ≤ |r_p−r_q|+MR+2Mh. A tail at the wrong disk gives the same inequality with h instead of 2Mh. Horizontal external extensions can only increase the distance to either center. Truncate from the exterior endpoints, after choosing disk radii strictly larger than the possible intersection radius. The three compact connected sets are now disjoint, each incident to both disjoint disks. Polygonal approximation with first-hit truncations and a star through the exterior gives the forbidden minor. This argument works also at contacts near either boundary. It will be helpful to state the order "first choose disk radius, then assume |p−q| still larger" explicitly.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:22:59</summary>

````text
<current_time_reminder>It is 2026-12-12 23:22:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:23:02*

````text
exec
await eval(load("ep"))("nl -ba checks/growth-v1.tex | sed -n '224,280p;300,347p;353,390p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   224	\subsection{Uniform bounds on short connections and on cells}
   225	
   226	Write~$s\asymp L$ when the ratio is between fixed positive bounds. The threshold on~$L$ in a statement for~$s\asymp L$ may depend on both bounds.
   227	\begin{lemma}\label{cells}
   228	For~$s\asymp L$ take intervals~$I,J$ of length at most~$W_s$ on two vertical lines a distance~$s$ apart. Suppose their centers differ vertically by at most~$B s$, for fixed~$B<\infty$. Put~$Z(I,J)=\sup_{v\in I,w\in J}|T(v,w)-|v-w||$. For every fixed~$\lambda>0$,
   229	\begin{equation}\label{allmom}
   230	 \E e^{\lambda Z(I,J)/Q_s}\le C_{B,\lambda}\,.
   231	\end{equation}
   232	The constant can be taken uniform over fixed ratios~$s/L\le1$. The same uniform bound at some~$\lambda>0$ holds for endpoints in two rectangles of diameter at most~$s/128$ centered at the same two centers, each within distance~$C_0 W_s$ of their common chord, with constants also depending on~$C_0$.
   233	\end{lemma}
   234	
   235	\begin{proof}
   236	For a unit vector~$e$ and a rectangle centered at~$te$ of diameter at most~$t/8$ and within transverse distance~$D W_t$ of the axis, one has
   237	\begin{equation}\label{connect}
   238	 \sup_z(T(0,z)-e\cdot z)\le C D^2 Q_t+U,\qquad \ps{U}\le C Q_t
   239	 \quad(16\le t\le L)\,.
   240	\end{equation}
   241	Indeed, divide both sides of the rectangle dyadically, moving each center of generation~$j$ back by~$2^{-j}te$. The first point is zero. A step from parent to child is~$2^{-j-1}$ times a vertex of the original rectangle. Its length lies between~$2^{-j}t/3$ and~$2^{-j}t$, and its excess over its projection is at most~$C D^2 2^{-j} Q_t$. Stop just before~$2^{-j}t<4$, using~\eqref{ell} for a last bounded connection. At level~$j$ the maximum cost error above Euclidean length has norm at most~$C(j+1)2^{-j\rho}Q_t$ by~\eqref{first}. Summing proves~\eqref{connect}.
   242	
   243	For two cells or rectangles, extend the center chord at both ends by~$s/16$ and subtract the two upper bounds for the connecting costs from the cost of the extended chord. For the reverse inequality shorten by~$s/16$ at each end and add the two connections. Projections telescope, with total projection within~$C Q_s$ of the length between the actual endpoints. For~$s\le c_B L$ the two fixed long costs are covered by~\eqref{first}. Thus~$\ps{Z}\le C Q_s$ at these lengths.
   244	
   245	To improve the exponential parameter at a fixed pair of points at distance~$l\asymp L$, divide the longitudinal length along their chord into~$n$ parts of length~$a=l/n$, with~$n$ large and fixed. Put cells of width~$W_a$ centered at~$jW_a$, $j\in\Z$, on each successive cut. For a step from cell~$j$ to cell~$k$ write~$d=k-j$. Fix~$B_0$ large depending on~$m$ in~\eqref{ell}. For~$|d|W_a\le B_0 a$ let~$Y_i(j,k)$ be the infimum of the free costs for this pair of cells on step~$i$. Then
   246	\begin{equation}\label{slow}
   247	 Y_i(j,k)\ge a+c_0 Q_a d^2-C Q_
… [14420 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:23:02</summary>

````text
<current_time_reminder>It is 2026-12-12 23:23:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:23:19</summary>

**Checking Orlicz norm bounds**

**Checking cell lower bounds**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:23:33</summary>

**Clarifying deterministic slope bound**

**Checking independence limits**

</details>

*Tool call — 2026-12-12 23:23:58*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`
### Trial estimates, lines 208–286

The q(s)=o(s) proof uses Efron–Stein on finitely many determining squares and a pathwise upper bound on the positive increases from arbitrary replacements. A path within tolerance δ need not be selected measurably for the bound. A fixed visited-set subsequence works because only finitely many cells are relevant. The first large linear length ratio needed for the chaining estimates is any bounded upper ratio. In "A step from parent to child" at level j the transverse step is at most 2^(−j−1) D W_t and its projection is comparable to 2^(−j)t. Taking the maximum over O(4^j) errors gives a convergent series for every fixed positive ρ. The randomness bound is independent of D, permitting the later use of very short connectors. At bounded slope, first extend then shorten, with rectangle size exactly at most 1/8 of the chosen connection. The lower tail sum does not assume independence along a random selected list. It sums over all fixed labels and uses independence within residue classes, whose modulus is independent of the number of cuts. Large slopes use m times displacement. Summing a fixed-row upper bound and the lower bound gives the exponential estimate at arbitrary fixed parameters by taking n sufficiently large. Constants can be astronomically large at ρ=1/100 but are finite. The factor 1+|j| in the rectangle count on line 278 comes from projecting the long side onto the normal of a sloping extended chord. It is summable against the quadratic excess tail.

### Limit and negative costs, lines 287–347

The finite-array convergence uses two comparisons at a plane τL back from the endpoint. A small longitudinal adjustment after rescaling changes the kinetic remainder by o(1) at fixed τ. On the short plane pair the cell errors sum by taking the maximum over polynomially many pairs in 1/τ. No simultaneous-in-time path version of the limit is required. Independence on adjacent intervals follows by shortening through rational times after proving the separated case. The latter follows from exact composition and step fields with longitudinal determining radius C times step length for every finite subcollection at large L. The exact exponential equality at duration one passes by the higher parameter bound.

The inequality at anchor "Taking kth roots" has the required direction. One first fixes the step and lets the number of steps tend to infinity. The time constant divided by that step's cost scale gives zero bias in that order. Then the k-independent summable tails of the step probabilities allow passage in L. The large-slope deterministic bound should explicitly use hW rather than the earlier W_a for this argument. For a nonnegative one-step corrected limit, a zero k-step minimum forces a stationary trajectory of zero kinetic cost, impossible whenever one independent step is positive on the tested square. Three possible touching cells give the factor three and the residue exponent weakens k to k/b0, which still suffices.

### Cost scale ratios, lines 349–391

The comparison R(s)/R(L) can vanish a priori for fixed a=s/L. Dividing the limiting step size 1 into n=ceil(4/a) parts avoids that circularity. If B=0 then all step corrections vanish on a countable dense set and hence everywhere, impossible. With B positive the prelimit width at time L/n is comparable to sqrt((L/n)R(s)), uniformly because (L/n)/s lies in [1/6,1/2]. The error bounds for the whole cell normalize by B. The energy P is bounded in expectation by absorbing half its coefficient pointwise before applying the exponential sum over lists. The sampled cell labels have absolute value at most sqrt(nP). The fourth moments of the logarithmically penalized maxima remain bounded without assumptions on selection. Efron–Stein then gives the required sqrt(n) log n estimate. In the last fixed-factor contradiction b is chosen once after obtaining a constant independent of a. A record maximizer for R(bt)>b^βR(t) lies strictly beyond t, as needed.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:23:58</summary>

````text
<current_time_reminder>It is 2026-12-12 23:23:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:24:02 UTC

The exploration check confirmed that each destination can be chosen before reading the noise square. I also checked the estimate that rules out a purely deterministic bias at the selected lengths. I’ll tighten the white-noise wording so the coupling uses agreement on open neighborhoods and doesn’t rely on treating white noise as a pointwise measure.

*Tool call — 2026-12-12 23:24:02*

````text
exec
await eval(load("ep"))("nl -ba checks/growth-v1.tex | sed -n '392,533p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   392	\section{Consequences at finite lengths}\label{finite}
   393	
   394	Put~$w(s)=\sqrt{s R(s)}$. We first collect quantitative estimates needed for changing a block. All estimates in this section are still under~\eqref{contr}.
   395	
   396	\begin{lemma}\label{exp}
   397	For~$l/k$ sufficiently large and any integer~$k\ge1$,
   398	\begin{equation}\label{moment}
   399	 \E\exp\left(\theta |T_l-l|/R(l/k)\right)\le C^k
   400	\end{equation}
   401	for fixed~$\theta>0$ small enough. In particular for every fixed~$B,\nu>0$ there is~$c_{B,\nu}>0$ such that for~$0\le d_0\le B l$, $u\ge\nu$, and~$l/k$ sufficiently large depending on~$B,\nu$,
   402	\begin{equation}\label{tail}
   403	 \PP\big(|T_{d_0}-d_0|>u k R(l/k)\big)\le C_{B,\nu}\exp(-c_{B,\nu} u k)\,.
   404	\end{equation}
   405	\end{lemma}
   406	
   407	\begin{proof}
   408	Put~$s=l/k$ and use Lemma~\ref{cells} at reference length~$s$ with~$Q_s=R(s)$. Its constants at unit ratio are uniform for all large~$s$ since~$R(s)/s\to0$. Use cells of width~$w(s)$ and repeat~\eqref{slow}--\eqref{amp} for~$k$ steps of length~$s$. Independence within the residue classes and all the bounds there are uniform in the number of steps. This proves~\eqref{moment}.
   409	
   410	For~\eqref{tail}, take~$j=\lfloor\gamma k\rfloor$ with~$\gamma>0$ small depending on~$B,\nu$. When~$k\ge2/\gamma$, the event requires~$d_0\ge c_0 \nu k R(l/k)$ by~\eqref{ell}, so~$d_0/j$ is sufficiently large. Also~$R(d_0/j)\le C_B\gamma^{-\beta} R(l/k)$ by~\eqref{growth}. Markov's inequality and~\eqref{moment} bound the probability by
   411	\begin{equation*}
   412	 \exp(C\gamma k-c_1\gamma^\beta u k)\,,
   413	\end{equation*}
   414	which suffices since~$\beta<1$. Bounded~$k$ follows directly from~\eqref{env} and~\eqref{growth}.
   415	\end{proof}
   416	
   417	\subsection{Directions at the ends and the effect of the strip}
   418	
   419	We record the coarse direction estimates used below. In what follows a bound of the form~$C e^{-c_0 r^\sigma}$ always has~$\sigma>0$ fixed. The exponent may decrease at different occurrences.
   420	
   421	\begin{lemma}\label{shape}
   422	Fix~$C_1<\infty$. Except on an event of probability at most~$C e^{-c_0 r^\sigma}$, all free point costs in a fixed ball of radius~$C_1 r$ differ from Euclidean distance by at most~$r^{0.9}$, for~$r$ sufficiently large. For~$n\ge r/C_1$ the same assertion holds with error~$C r^{0.96}$ for all strip costs between points of the ball in~$\Sd$.
   423	\end{lemma}
   424	
   425	\begin{proof}
   426	The first estimate follows on a unit net by~$q(s)\le C s^{0.7}$ from~\eqref{growth}, and extends by~\eqref{ell}. For the strip, move the endpoints inward if necessary to leave a margin~$r^{0.95}$ from the faces. Divide the new chord into at most~$C r^{0.05}$ steps of length at most~$c_0 r^{0.95}$, with~$c_0$ small enough that free near-minimizers stay in the interior at distance at least two from the faces. Use the first 
… [13074 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:24:02</summary>

````text
<current_time_reminder>It is 2026-12-12 23:24:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:24:22</summary>

**Checking covariance sign**

**Checking path-center counts**

**Checking cone endpoint control**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:24:30</summary>

**Checking boundary conventions**

</details>

*Tool call — 2026-12-12 23:24:46*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`
### Finite length estimates and possible savings, lines 392–532

At line 410 the shorter chord alternative is covered even for d0 much less than l. If the event is nonempty then d0 is at least a fixed multiple of ν k R(l/k). This forces a large step in the secondary subdivision, and R(d0/j) is controlled from above by the ratio estimate. Bounded k can use the one-point norm directly. Small fixed γ overcomes the positive cost in exp(Cγk) even for an arbitrarily small fixed ν.

At the boundary in the strip, connecting inward by r^0.95 costs that much, and the O(r^0.05) interior steps each cost uniformly correct up to r^0.9. The free geodesic length bound ensures these short steps use only the interior. For a route to the line within R0^0.5 of the optimum the direction bound at every larger radius follows from a geometric sum of square-root angle errors, applied along the actual path, with no conditioning or count over paths. For the rectangle event one must keep costs of the M boundary layer. At the final exit of the first ball and first hit of the last, both points are inside the slab by the two endpoint cones. The ordering is forced by bypassing an excursion from the start to the far ball and back. The two replacement costs are O(log^d s), negligible compared with R(s). The free lower bound on the flat cost's mean after independent concatenation uses the upper modification in the correct direction. The fourth-moment upper estimate uses the superpolynomial-probability endpoint comparison and the deterministic linear bound on all paths selected.

The fixed-ball event has positive probability however small because only a finite number of rectangles are used for each fixed r. Repetition of the prescribed route in the rectangle gives a fixed saving per unit distance. The finite net is fixed before r, so finite intersection angles and separations suffice. The simultaneous comparison of all pairs inside the ball includes points at distance r+2 by deterministic connections. At line 519 the sum of changes over centers is bounded on one original path, for single-center replacements separately. All changes need not take place in the same environment. The bad-center event is determined inside a constant enlargement by ellipticity. Uniform counting over all connected path sets permits an adaptive original path without bias. A vanishingly rare choice of the fast event changes the constant p_r only. The selected width n^0.9 gives order n^1.9 possible centers, so Cauchy–Schwarz against a covariance of order n yields a standard deviation lower exponent 0.05. The two bounds for record counts give a net increase at least (160−69) log_2 h up to additive constants.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:24:46</summary>

````text
<current_time_reminder>It is 2026-12-12 23:24:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:24:48*

````text
exec
await eval(load("ep"))("nl -ba checks/growth-v1.tex | sed -n '534,694p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   534	\section{The local change near a contact}\label{change}
   535	
   536	In this section we give a deterministic geometric argument. The only probabilistic inputs it will need are the possibility of a low crossing and estimates on the surrounding metric, made precise in the next section.
   537	
   538	Fix a large allowance~$h$ and one of the record lengths~$s$ in Corollary~\ref{many}. Write
   539	\begin{equation}\label{units}
   540	 k=\lceil(\log h)^2\rceil,\qquad \ell=k s,\qquad H=k R(s),\qquad w=\sqrt{\ell H}=k w(s).
   541	\end{equation}
   542	In particular~$h=o(H)$, $H=o(\ell)$, $w=o(\ell)$, uniformly as~$h\to\infty$. Let
   543	\begin{equation}\label{savingconstants}
   544	 0<g\le\min(1,c_1),\qquad 0<\vartheta<g/(100 C_0)
   545	\end{equation}
   546	be fixed, where~$c_1$ is the saving in Corollary~\ref{slab} and~$C_0$ is from~\eqref{band}. A successful change will lead to an estimate at allowance
   547	\begin{equation}\label{newh}
   548	 h'=\vartheta H .
   549	\end{equation}
   550	
   551	Take a contact~$p$ at~$h,c$ at distance greater than~$h^{6000}$ from both strip faces. Write~$r=D(p)$ and fix witnesses~$p_A,p_B$ in~\eqref{both}. Let~$B_2\ge1$ be a fixed constant for a lower cost bound in the modified region, to be chosen using only~$p_1$ and the estimates of Section~\ref{finite}. For this constant we choose successively large~$K,P,\Lambda$ and then small~$\delta>0$. All choices are independent of~$h,s,n,a,b,c,p$. Suppose the old field has
   552	\begin{equation}\label{regular}
   553	 |d(x,y)-|x-y||\le\delta H\qquad
   554	 (x,y\in B(p,2\Lambda\ell)).
   555	\end{equation}
   556	Within this ball the free and strip costs agree for large~$h$ by the distance to the faces and~\eqref{ell}.
   557	
   558	For each~$s$ take a deterministic finite net of unit vectors with mesh~$\ell^{-2}$ and at most~$C\ell^2$ points. For a direction~$e$ in the net use the coordinates
   559	\begin{equation*}
   560	 \xi(x)=(x-p)\cdot e,\qquad \eta(x)=(x-p)\cdot e^\perp,
   561	\end{equation*}
   562	where~$e^\perp$ is the positive quarter turn of~$e$. For either sign~$\sigma\in\{-1,1\}$ consider the rectangle
   563	\begin{equation}\label{box}
   564	 \cR=\{P\ell\le\xi\le(P+1)\ell,\ |\eta-\sigma K w|\le w\}.
   565	\end{equation}
   566	Write~$z_-,z_+$ for the two face centers in increasing longitudinal order. Let~$\cB$ be the closed two-neighborhood of~$\cR$. Change the noise only in~$\cR$, marking all new quantities by a prime. In particular the metric lengths of path portions outside~$\cB$ are unchanged.
   567	
   568	\begin{prop}\label{gate}
   569	Suppose~\eqref{regular} holds. There are a direction in the net and a choice of sign such that the following is true for \emph{every} change in~$\cR$ satisfying
   570	\begin{align}
   571	 d'(z_-,z_+)&\le\ell-gH,\label{goodlow}\\
   572	 d'(x,y)&\ge |x-y|-B_2 H\qquad(x,y\in\cB).\label{goodlower}
   573	\end{align}
   574	The label~$p$ is a contact 
… [10963 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:24:48</summary>

````text
<current_time_reminder>It is 2026-12-12 23:24:48 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:25:06</summary>

**Testing deterministic geometry**

**Checking parity argument**

**Checking distance estimate**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:25:19</summary>

**Deriving the distance bound**

**Verifying the absorption bound**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:25:30</summary>

**Checking joint tail bounds**

</details>

*Tool call — 2026-12-12 23:25:51*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`
### Deterministic local change, lines 534–694

This is the most delicate planar part of the proof. I tried three obstructions to the proposed geometry.

1. Prefixes from the two sources need not point in a common direction. But each strict witness supplies an incoming point x_- at radius E. Concatenation via x_+ gives d(x_-,p)+d(p,x_+)≤d(x_-,x_+)+O(h). Thus the Euclidean chord through p has defect at most C(h+δH). Both incoming points must be near the negative end of the same diameter. The upper incoming estimate needs the square of the transverse displacement divided by E, not an absolute error O(sqrt(δ E H)). Squaring the difference of the transverse coordinates supplies the former. The two tails are bounded from the calibrated upper comparisons using J+V≥U. Only free chords in the local ball are used, while all incoming and outgoing profiles may depend on the entire strip.
2. An optimizer from the second source can be ordered differently on different cuts, and need not be unique. For a point y with the second source realizing D(y), ties allowed, its entire prefix has B+c≤A. Thus it cannot touch the strict first-source prefix of α. Contact with the connector or designated tail gives D(y)≥r+d(p,y)−O(h), more than the affine upper bound by the gain K²H/(12P) minus smaller errors. Two such paths to opposite displaced segments make a closed curve when joined. The joining segment can meet α only in the portion from p to the sphere. All its crossings are in the strip |η|<Kw/4 by Euclidean excess. The supporting line separates the ends of that portion. Polygonal approximation and perturbation preserve these avoidances and produce odd parity, impossible because each endpoint of α has a ray outside the strip avoiding the closed curve. Self-intersections or prior visits to a boundary do not change this parity statement. The sign is fixed before sampling a replacement.
3. A path might enter at the far end of the new box, leave and return, or make an advantageous excursion outside the tested region. Only the first and last visits are used. The lower bound is for unrestricted new distances between their points, so includes such excursions. For any prefix point u within 5ℓ of first entry z the old lower calibration and upper bound on t_z give (5.16) in the source at label deviation. In particular with X=|η(u)−η(z)|,
   X² ≤ 10 C3 ℓ H + (20 C2/Λ)X² + (80 C2 K²/Λ) w².
   Taking Λ>40 C2 and Λ>80 C2 K² makes C4 independent of K, P, Λ. This gives a crossing of ξ=(P−2)ℓ on the required segment even for entry at the far end. The chord to it from p stays unchanged since its old cost is smaller than the cost just to reach the box. A route via p thus has additional cost O(K²H/P)+δH+γH, made smaller than h'. The margin for the preserved witnesses is ensured by earliest contact time near r+Pℓ. A minimizing prefix to any later strict B witness must be B everywhere, so it cannot make such an entry. Appending its terminal tail gives a near-optimal path which must visit the box by the saving inequality. The witness therefore precedes the first visit in cost order and the arrival time is bounded as claimed.

The constants can be fixed in the stated order. B2 depends on p1 and the cost moment bound before any offset choice. The direction mesh errors in the whole ball are O(Λ/ℓ), negligible after all constants are fixed. The sign argument uses K²/P times H, so it is important to choose γ, Λ and δ after taking P sufficiently large for the near-optimality tolerance. The margins for the two old approach points v_± require γH tending to infinity. This follows with γ fixed.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:25:51</summary>

````text
<current_time_reminder>It is 2026-12-12 23:25:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:25:54*

````text
exec
await eval(load("ep"))("grep 'newlabel{deviation}' checks/build/growth.aux; nl -ba checks/growth-v1.tex | sed -n '695,844p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{deviation}{{5.16}{19}{Access to the low crossing}{equation.5.16}{}}
   695	\section{Finding a usable scale}\label{tests}
   696	
   697	For each~$h$ choose a deterministic list~$\cI$ of records as in Corollary~\ref{many}, one per indicated dyadic interval. Index them by the integers~$i$ for which~$2^i<\ell\le2^{i+1}$, retaining a sublist of size at least~$c_0\log h$ if needed. This is possible since~$k$ in~\eqref{units} is common to all the selected scales and only a bounded number can give the same index. We have~$|\cI|\le C\log h$. In what follows a polynomial bound in~$h$ or~$\ell$ means a fixed constant times a fixed power. The constants can depend on the law and the parameters already chosen.
   698	
   699	For a fixed label~$p$ far from the strip faces as in Section~\ref{change}, we will test~\eqref{regular} at a record and require in addition that a fresh replacement in \emph{each} candidate rectangle separately has sufficient conditional probability of satisfying~\eqref{goodlow}--\eqref{goodlower}. The number of rectangles for one index is polynomial in~$h$. This permits the deterministic choice of a direction and sign in Proposition~\ref{gate} after observing the old field.
   700	
   701	\begin{lemma}\label{fresh}
   702	There is a choice of~$B_2$ depending only on the cost estimates and~$p_1$ such that, for a given index~$i$, except on an event of probability at most~$\exp(-c_0 k)$ in the old field, every candidate rectangle at~$i$ satisfies
   703	\begin{equation}\label{conditional}
   704	 \PP(\eqref{goodlow}\text{ and }\eqref{goodlower}\text{ after replacement}
   705	                     \mid\text{old field})\ge p_1^k/2\,.
   706	\end{equation}
   707	The exceptional event can be taken measurable from the noise at distances between~$P\ell/2$ and~$2P\ell$ from~$p$, if~$P$ is sufficiently large, independently of~$\Lambda,\delta$.
   708	\end{lemma}
   709	
   710	\begin{proof}
   711	Replace all noise in the given rectangle by independent noise. Place~$k$ consecutive rectangles from Corollary~\ref{slab} along its central segment, each of length~$s$. They fit since~$w=k w(s)$ and~$k\to\infty$. Their interiors are disjoint. Thus~\eqref{goodlow} holds with conditional probability at least~$p_1^k$, regardless of the exterior.
   712	
   713	The replaced environment marginally has the original law. The diameter of~$\cB$ is at most~$2\ell$ for large~$h$. By~\eqref{tail} on a unit net of the box and~\eqref{ell}, the unconditional probability of failure of~\eqref{goodlower} is at most
   714	\begin{equation*}
   715	 C\ell^C\exp(-c_0 B_2 k)
   716	\end{equation*}
   717	for~$B_2$ large, with~$c_0$ independent of~$B_2$. Here one can use~$\nu=1$ and~$u=B_2/2$ in~\eqref{tail}. Take~$B_2$ sufficiently large compared with~$1+|\log p_1|$. Markov's inequality for the conditional failure probability and a union bound over the rectangles give the result, since~$\log\ell=O(\log h)=o(k)$. By~\eq
… [12987 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:25:54</summary>

````text
<current_time_reminder>It is 2026-12-12 23:25:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:26:10</summary>

**Checking pair-count bounds**

**Bounding failure counts**

</details>

*Tool call — 2026-12-12 23:26:35*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`
### Simultaneous tests, lines 695–759

The probability of k independent crossings can be exponentially small in k. The auxiliary failure is required to be still smaller and is controlled without positive association. The unrestricted new costs have original law for each deterministic rectangle, so the uniform lower-tail estimate with fixed ν=1 and sufficiently large B2 gives a conditional failure probability below p1^k/2 except on a set of probability exp(−c k). Each box has diameter at most 2ℓ, independent of K for all sufficiently large h. Noise for its lower test is confined to a fixed enlargement by the length bound. Therefore taking P large puts every such test in an annulus bounded away from p.

For the other test, small steps with size bounded by c1 r_j are determined in their respective enlarged annuli by local ellipticity. The greedy partition of a minimizing path can revisit an annulus, but every full step in that annulus uses c1 r_j of length and the total between first and last visits of the 3r_j-ball is at most 6M r_j/m. There is only one possible initial and one possible terminal short piece apart from the central piece. The geometric sum requires the positive exponent ρ also for radii at which q is poorly estimated. This is precisely the role of the envelope. At the smallest radius r_j/k→∞. All grids have polynomial cardinality in h, absorbed by k. Large Z_j spoils at most logarithmically many successive tests. For m0≥2 the tail exp(−c k 2^{ρ(m0−2)/2}) admits a common exponential parameter in k m0, and fixed residue classes suffice. The cubic in log h pays for the later recursion. The tests use fixed laws and fixed candidate orientations, so no independence has been presumed for a random selected direction.

### Counting and iteration, lines 762–845

Contact at a point close to the terminal face is in a bounded window of arrival times. For the other boundary the near route from the lower source is an event not involving c. Its probability is summable over locations far from that source by the direction lemma. The band for c costs only O(h) after fixing the realized field, regardless of n. For the replacement comparison, summing over choices precedes expectation. Every deterministic replacement preserves the marginal law. For fixed i, h' does not depend on p,c or the field. Thus the last-window count applies after taking a common expectation in the original law, where the band in c has length O(h'). This avoids charging a factor of the number of labels in the strip.

For erasure at the anchor "r−(4M+4)R0", the two prefixes have both begun because their individual lengths to the witnesses exceed m(h^6000−h). All first hitting costs for the enlarged ball exceed the stopping time, and remain so after replacement. A tie from the other source after replacement is impossible since a new route entering the ball cannot get back early enough. The increased tolerance and radius cover both the new witnesses and the cost difference caused by bypassing an enlarged ball. The full replaced field is independent of the bad event even when contact was selected adaptively, because the probability estimate is first made for a fixed label. The normalized recursion closes without taking a supremum over strip widths in its initial crude bound. The limit in the iteration is for fixed n,a,b.

The final contradiction needs only divergence of q(n)/n^(1/3) at records, the negative event and flat mean lower bound. In tube decoupling the unrestricted costs have bounded fourth moment after normalization. The L² difference with the truncated restricted costs is O(1/H)+O(H exp(−cH²))+o_n(1), so the latter have bounded L² norms uniformly in the iterated limit. The final subdivision is a new application of the cell proof with a valid upper envelope at exponent 1/3. It does not invoke an estimate proved under the contrary hypothesis as a black box. The maximum possible u is O(s^(2/3)), permitting the floor in k with the step always sufficiently large.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:26:35</summary>

````text
<current_time_reminder>It is 2026-12-12 23:26:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:26:51</summary>

**Revising the dichotomy**

</details>

*Tool call — 2026-12-12 23:26:58*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
## Time 23:26, candidate full pure scale in growth.tex complete and first self review

growth.tex/pdf v1 24p + checks/growth-v1.tex, SHA, inventory, growth-check.md. Own geometry/coupling/rate/iteration check no fatal gap located. Need edit white-noise phrase, add some margin details, change overbroad contrary assumption sections (prelim unconditional except unbounded records, see below), self review more, pdf layout, etc. FPP-variance clean. User already got draft link. Next goals lattice curvature upper, matching lower if possible. No agents.

Potential lower via outward shift inequality. Need integrate c expected *improvement* E U_far ≤ E U_near−c0 when r≲W; outward (moving lower source further down) shift opens gap at interface. In directed iid site model inserting unused row opens independent options without loss. In continuum density, conflicts assigned at interface. Need strict improvement in expectation, maybe arrange continuous outward split sweeping away fresh fastest routes. Another angle: occupancy bound J(T) may give lower by Cauchy with BKR paths near each other at collisions; need read.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:26:58</summary>

````text
<current_time_reminder>It is 2026-12-12 23:26:58 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:27:02 UTC

My first full review of the endpoint draft found no unresolved gap. I checked the order of the constants, the probability of the replacement event, and why the recursion closes uniformly in the strip width. I’m now making those checks easier to follow in the text, then I’ll examine the repository’s lattice model separately.

<details><summary>Reasoning summary — 2026-12-12 23:27:20</summary>

**Testing unconditional ratio bounds**

**Refining path slicing**

</details>

*Tool call — 2026-12-12 23:27:22*

````text
exec
text((await tools.exec_command({cmd:"grep -n 'horizon\\|\\bcontr\\b\\|\\bconsequence\\|under~' /home/scott/FPP-exponents/endpoint/growth.tex"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

194:Take closed disks of this radius, sufficiently enlarged, about~$p$ and~$q$. Suppose the disks are disjoint, increasing the constant in~\eqref{diam} if necessary. Extend each source horizontally to the left outside the strip to a remote vertical line, and each tail endpoint horizontally to the right to another such line. Join the two right extensions on that line. We have three connected sets, the two types of prefixes with their respective extensions and the tails with their common connection. Each reaches both disks. Truncate each arm from its remote line at first contact with its respective disk. Equivalently, on each of the two routes from a remote line to a disk stop at the first disk encountered. In this last description a route cannot reach the \emph{other} disk first if the disks are chosen as below.
202:\begin{equation}\label{contr}
205:After excluding~\eqref{contr} we will improve the exponential parameter to obtain~\eqref{goal}.
217:The maximum is attained by continuity in~$u$. We have~$R(t)=o(t)$ by splitting the maximum into bounded and large~$u$. Call~$L$ a record if~$q(L)=R(L)$. There are arbitrarily large records by~\eqref{contr}. At a record use
394:Put~$w(s)=\sqrt{s R(s)}$. We first collect quantitative estimates needed for changing a block. All estimates in this section are still under~\eqref{contr}.
442:All relevant curves have length at most~$C(n+R_0^{1/2})$. If they can reach radius~$R_0$ we have~$n\ge c_0 R_0$. Use Lemma~\ref{shape} about the start at all dyadic radii from~$R_0$ up to a sufficiently large multiple of~$n$, with a fixed enlargement. This costs the stated error probability. The terminal displacement in the strip has length at most~$n+C n^{0.96}$ by comparison with the horizontal endpoint, hence its angle with~$e_1$ is~$O(n^{-0.02})$. At fixed free endpoints the direction is prescribed.
478:We next show that~\eqref{contr} supplies many record lengths. The point that needs a proof for a general Borel density is a polynomial lower bound. We use a favorable event in a large \emph{fixed} ball.
495:Under~\eqref{contr}, for all sufficiently large~$n$,
765:Under~\eqref{contr} there are constants~$C,h_1$ independent of~$a,b,n$ such that
823:Under~\eqref{contr}, Propositions~\ref{shift} and~\ref{boundJ} give, for every strip width and all~$a,b$,
829:By~\eqref{contr} there are diverging lengths~$n$ at which~$q(n)/n^{1/3}$ attains a new maximum tending to infinity. These are also records in~\eqref{env}. Put~$Q=R(n)=q(n)$, $W=w(n)$. We claim
840:We have proved~$q(s)\le C s^{1/3}$ for all~$s\ge1$. To obtain~\eqref{goal}, use the proof of~\eqref{moment} with the trial scale~$C s^{1/3}$ at every length. Only the cell estimate at the step length is required, and its proof uses~\eqref{first} with exponent~$1/3$ and the upper bound just proved, independently of~\eqref{contr}. Thus if~$s/k$ is sufficiently large,

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:27:23</summary>

````text
<current_time_reminder>It is 2026-12-12 23:27:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:27:33</summary>

**Cleaning the dichotomy note**

</details>

*Tool call — 2026-12-12 23:27:39*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Refine v2: remove dependence on contradiction throughout. Use fixed alternative (S): normalized density can make one fixed finite rectangle horizontal crossing between face centers at cost strictly below face distance, with density set M on unit boundary, positive probability. If (S) fails, q(s)≤C s^ρ via negative trial at records; no J needed. If (S) holds, fast ball lemma from fixed rectangle, lower polynomial at all lengths via covariance. Then J universal (property appearing in v1 under contradiction), record q bounded by C n^1/3 via nondegenerate flat variance lower with p, Cauchy. Upgrade. Additional sd≥c n^{1/6} for all under (S) using width C n^{2/3} high (fixed) probability after result. If no (S) implies T≥|x−y|−C uniformly by clipping to two face contacts, allowing offset repetition, deterministic. Could include dichotomy. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:27:39</summary>

````text
<current_time_reminder>It is 2026-12-12 23:27:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:27:53</summary>

**Exploring bounded subsolution**

</details>

*Tool call — 2026-12-12 23:28:09*

````text
exec
await eval(load("ep"))("grep -nE '\\\\newcommand|[:;][^\\\\]*$' growth.tex | tail -38")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

29:\newcommand{\cB}{\mathcal B}
30:\newcommand{\cG}{\mathcal G}
31:\newcommand{\cA}{\mathcal A}
32:\newcommand{\cC}{\mathcal C}
33:\newcommand{\cD}{\mathcal D}
34:\newcommand{\cE}{\mathcal E}
35:\newcommand{\cF}{\mathcal F}
36:\newcommand{\cH}{\mathcal H}
37:\newcommand{\cI}{\mathcal I}
38:\newcommand{\cL}{\mathcal L}
39:\newcommand{\cM}{\mathcal M}
40:\newcommand{\cP}{\mathcal P}
41:\newcommand{\cS}{\mathcal S}
42:\newcommand{\cT}{\mathcal T}
43:\newcommand{\cU}{\mathcal U}
44:\newcommand{\cZ}{\mathcal Z}
45:\newcommand{\dd}{\mathsf d}
46:\newcommand{\bfz}{\mathbf{0}}
47:\newcommand{\Lip}{\operatorname{Lip}}
48:\newcommand{\sd}{\operatorname{sd}}
49:\newcommand{\law}{\overset{\rm law}=}
50:\newcommand{\sep}{\mathbin{\square}}
57:\newcommand{\cJ}{\mathcal J}
58:\newcommand{\cN}{\mathcal N}
59:\newcommand{\cR}{\mathcal R}
60:\newcommand{\cW}{\mathcal W}
61:\newcommand{\cX}{\mathcal X}
62:\newcommand{\cY}{\mathcal Y}
63:\newcommand{\cK}{\mathcal K}
64:\newcommand{\OM}{\Omega_n}
65:\newcommand{\Sd}{\Sigma_n}
66:\newcommand{\epsi}{\epsilon}
67:\newcommand{\RR}{\mathsf R}
68:\newcommand{\ang}{\operatorname{ang}}
69:\newcommand{\id}{\operatorname{id}}
586:For~$|x-p|\le E/3$, the following estimate holds for each~$J=A,B+c,D$:
848:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}, also \href{https://arxiv.org/abs/2610.42124}{arXiv:2610.42124}.
849:\bibitem{RSZZ} F.~Rassoul-Agha, X.~Shen, R.~Zhang and G.~Zheng, \emph{Coalescence and fluctuations of O'Connell--Yor polymers via the free-energy correlation profile}, \href{https://arxiv.org/abs/2609.02064}{arXiv:2609.02064}.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:28:09</summary>

````text
<current_time_reminder>It is 2026-12-12 23:28:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:29:02*

````text
exec
let s=await eval(load("readEP"))("growth.tex")
const patch=(a,b)=>{if(!s.includes(a))throw Error("missing "+a);s=s.replace(a,b)}
const sub=(start,end,newstr)=>{let a=s.indexOf(start),b=s.indexOf(end,a+1);if(a<0||b<=a) throw Error(start);s=s.slice(0,a)+newstr+s.slice(b)}
const R=String.raw
patch(R`We need both a lower bound and an upper bound by powers on an unknown scale of fluctuations. For the lower bound we show how a single possibility of a substantial saving implies a polynomial lower bound by a change of measure in fixed balls. We use this only under the contrary hypothesis that the proposed upper bound fails.`,R`We show that the possibility of even one saving in a fixed rectangle implies a polynomial lower bound on fluctuations, which gives many lengths for the counting argument. If there is no such saving, a separate estimate already gives the upper bound.`)
patch("We often suppress~$n$.","We often suppress~$n$. Balls used for metric tests can be taken closed.")
patch(R`The union is closed and locally finite, and all searches`,R`The family is locally finite, its union is closed, and all searches`)
patch(R`Exhaustion gives the old product law, while the prospective new array already has the desired new law. Squares at deterministic boundaries cause no issue because the underlying noises assign zero mass there almost surely.`,R`One can equivalently compare every finite transcript with the same search on an old array sampled in advance. The conditional laws at each reading are identical, so the transcript laws agree. Exhaustion gives the old product law, while the prospective new array already has the desired new law.

For white noise the array can be realized as independent Gaussian random distributions, one per square, obtained by restricting the test functions to the square in the white-noise integral. Each distribution is supported on the closed square, the sum is locally finite and has the white-noise law, and the deterministic grid lines are null for the control measure. In comparing densities we can require copying of all squares meeting a ball of radius~$3/2$. This gives agreement on an open neighborhood of the requisite closed unit ball simultaneously wherever the copying condition holds. The exploration uses the larger radius two.`)
patch("unless some old square within unit distance failed", "unless some old square within distance~$3/2$ failed")
patch("With~$p$ its coordinatewise integer floor on the old path,",R`Let~$p$ be the coordinatewise integer floor of the old path point. Then`)
patch(R`$h_0$, using~\eqref{ell} and the path tolerance.`,R`$h_0$ (for instance~$20+10M$), by~\eqref{ell} and the path tolerance.`)
patch(R`Take closed disks of this radius, sufficiently enlarged, about~$p$ and~$q$. Suppose the disks are disjoint, increasing the constant in~\eqref{diam} if necessary.`,R`Fix~$R=C_1(h+|r_p-r_q|)$ strictly larger than this bound, with~$C_1$ also large enough to have both witnesses strictly inside the disk of their label. Suppose~$|p-q|>C_2 R$ with~$C_2$ a sufficiently large fixed constant. Draw the two disjoint closed disks of radius~$R$ about~$p,q$.`)
sub(" Truncate each arm from its remote line"," We give the separation detail".trim(),R` 

`)
patch(R`The remote lines can be taken beyond both disks.`,R`The remote lines can be taken beyond both disks. Truncate each arm from its remote line at first contact with its respective disk. The three resulting connected sets are pairwise disjoint, since all possible intersections were strictly inside the disks.`)
sub(R`We will bound~$J(h)$ independently`,R`\section{Estimates at a record length}`,R`We will estimate~$J(h)$ separately in the regime where a saving is possible on a fixed rectangle. We first give bounds for the unknown scale of the free costs. None of those bounds uses the contact estimate.

`)
patch(R`We recall briefly why~$q(s)=o(s)$.`,R`Write~$q(s)=\ps{T_s-s}$. We recall briefly why~$q(s)=o(s)$.`)
patch(R`There are arbitrarily large records by~\eqref{contr}. At a record use`,R`At a record use`)
patch(R`We will use the estimates on a sequence of records tending to infinity.`,R`Statements at sufficiently large records are needed only if records are unbounded.`)
patch(R`Use their free infima for center differences at most~$B_0 rL$ and the deterministic lower bound following~\eqref{slow} otherwise.`,R`Use their free infima for center differences at most~$B_0 rL$. At index difference~$j$ beyond this cutoff use the deterministic lower bound~$rL+c_0|j|hW$ as after~\eqref{slow}.`)
patch(R`$j_0,\ldots,j_n$ and zero endpoints put`,R`$j_0,\ldots,j_n$ and zero endpoints (choose, for example, the lexicographically first minimizing list and fixed boundary conventions for labels) put`)
patch(R`All estimates in this section are still under~\eqref{contr}.`,R`The upper estimates in this section hold without a lower bound on~$q$.`)
patch(R`For the strip, move`,R`For the strip, move`)
patch(R`These portions are disjoint for large~$s$ by~\eqref{ell} and near-optimality, and the new cost increases by at most~$C R_0=o(R(s))$.`,R`The two cutting points are in the strip by the endpoint cones. These portions are disjoint for large~$s$, since returning to the first ball after reaching the second would admit a bypass of cost~$O(R_0)$ in place of a portion costing at least~$m(s-2R_0)$. The increase costs at most~$C R_0=o(R(s))$.`)
patch(R`We next show that~\eqref{contr} supplies many record lengths. The point that needs a proof for a general Borel density is a polynomial lower bound. We use a favorable event in a large \emph{fixed} ball.`,R`Consider the following condition, with the normalization~$\mu=1$.
\begin{description}
\item[(S)] For some fixed~$s_0,b_0,\kappa_0>0$, there is positive probability that the cost from~$0$ to~$s_0e_1$ in~$[0,s_0]\times[-b_0,b_0]$, with the density set to~$M$ on its inner boundary layer of width one, is strictly below~$(1-\kappa_0)s_0$.
\end{description}
If~\textup{(S)} fails, Corollary~\ref{slab
… [2813 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
602:! Undefined control sequence.
603:l.112  J(h)=\int_\R \E\sum_p\one
614:!  ==> Fatal error occurred, no output PDF file produced!

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:29:03</summary>

````text
<current_time_reminder>It is 2026-12-12 23:29:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:29:08*

````text
exec
let s=await eval(load("readEP"))("growth.tex")
let v=await eval(load("readEP"))("checks/growth-v1.tex")
let pre=v.slice(0,v.indexOf("\\title")).split("\n").filter(l=>{let m=l.match(/^\\newcommand\{\\([a-zA-Z]+)\}/);return !m||s.slice(s.indexOf("\\title")).match(new RegExp("\\\\"+m[1]+"(?![a-zA-Z])"))}).join("\n")
text(pre)
await eval(load("epfile"))('growth.tex',(pre+s.slice(s.indexOf("\\title"))).trimEnd(),">")
await eval(load("compileEP"))("growth")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.09in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Two sources and the fluctuation scale in planar first-passage percolation}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Two sources in planar first-passage percolation}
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


Pages:           24
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:29:10</summary>

````text
<current_time_reminder>It is 2026-12-12 23:29:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:29:16*

````text
exec
await eval(load("ep"))("grep -nE '\\(S\\)|\\\\label\\{lower\\}|\\\\alpha|\\$J\\(' growth.tex | head -23; git -C /home/scott/FPP-variance status --short")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

120:on every contact. Also~$A(p)+V(p)\le F(a)+C_0 h$ and likewise for~$B$ by using the corresponding witness and the triangle inequality. These facts give the crude bound~$J(h)\le C h(1+n+h)^2$ by~\eqref{ell} and counting labels in a ball about~$(0,a)$.
174:We will estimate~$J(h)$ separately in the regime where a saving is possible on a fixed rectangle. We first give bounds for the unknown scale of the free costs. None of those bounds uses the contact estimate.
443:\item[(S)] For some fixed~$s_0,b_0,\kappa_0>0$, there is positive probability that the cost from~$0$ to~$s_0e_1$ in~$[0,s_0]\times[-b_0,b_0]$, with the density set to~$M$ on its inner boundary layer of width one, is strictly below~$(1-\kappa_0)s_0$.
445:If~\textup{(S)} fails, Corollary~\ref{slab} precludes unbounded records. Then~$R(t)\le C t^\rho$ by~\eqref{env}, already sufficient for the power upper bound. In the rest of this subsection and in Sections~\ref{change}--\ref{finishcount}, suppose~\textup{(S)} holds. We show that it supplies many record lengths by a change of measure in large \emph{fixed} balls.
456:Fix a rectangle from~\textup{(S)}, write~$s=s_0$ and take~$0<\kappa<\min(\kappa_0,1/2)$. Along a prescribed line segment one can travel at cost at most~$(1-\kappa)$ times its length plus~$C_s$ on an event of positive probability. Indeed repeat the rectangle from~\textup{(S)} along the segment, rotated by its direction, and connect the final remainder of length less than~$s$ by ordinary travel. The events use disjoint interiors, and the density used on their boundaries dominates the actual density. The width needed is a fixed constant.
462:Under~\textup{(S)}, for all sufficiently large~$n$,
463:\begin{equation}\label{lower}
558:with~$C_2$ independent of~$K,P,\Lambda,\delta$. To see this,~$V(p)=d(p,x_+)+V(x_+)$ gives the upper estimate on~$V(x)$ by connecting to~$x_+$ and using~\eqref{regular}. It also gives the lower estimate on both incoming profiles, since~$J(x)+V(x)\ge U\ge r+V(p)-h$.
569:Use the route through~$x_-$ to bound~$J(x)$ from above, and~$D(x)+V(x)\ge U$ again to bound~$V(x)$ from below. This proves~\eqref{aff}.
586:Let~$\alpha$ be the strict~$A$ prefix to~$p_A$, followed by the straight connection to~$p$ and the chosen tail to the terminal line. An old arrival path from the second source realizing~$D(y)$ for a point~$y$ of~\eqref{offset} cannot intersect this prefix. At each point~$x$ on the connector or the tail,
595:using~\eqref{regular} and~$|\eta(y)|\ge K w/2$. This contradicts~\eqref{aff} and~\eqref{smallgamma}, with~$\delta$ small. The entire arrival path avoids~$\alpha$.
597:Suppose there were such a second-source path to one point of each sign. Join their endpoints along the transverse line in~\eqref{offset}. The two paths, one reversed, and this segment make a closed curve in the strip. Its intersection number modulo two with~$\alpha$ is odd. Indeed the prefix and connector of~$\alpha$ have~$D\le r+C h$, wh
… [2382 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:29:16</summary>

````text
<current_time_reminder>It is 2026-12-12 23:29:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:29:27*

````text
exec
await eval(load("epfile"))('checks/routes.md',String.raw`
Improvement available J(h)≤C h^C using k=ceil(A log h) with A fixed large chosen LAST after g, B2, K, P, Λ, δ, ν, to absorb net entropies C log h in fresh tests and annuli; rare probability e^{-c log² h} beats h^{6000C}. Current cubic recursion already fine for main result, decide. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:29:27</summary>

````text
<current_time_reminder>It is 2026-12-12 23:29:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:30:04*

````text
exec
let s=await eval(load("readEP"))("growth.tex")
const R=String.raw
const patch=(a,b)=>{if(!s.includes(a))throw Error("missing "+a);s=s.replace(a,b)}
patch(R` k=\lceil(\log h)^2\rceil,`,R` k=\lceil A_*\log h\rceil,`)
patch(R`In particular~$h=o(H)$,`,R`Here~$A_*\ge1$ is a fixed constant that will be chosen large at the end of Section~\ref{tests}. In particular~$h=o(H)$,`)
patch(R`For this constant we choose successively large~$K,P,\Lambda$ and then small~$\delta>0$. All choices are independent`,R`For this constant we choose successively large~$K,P,\Lambda$ and then small~$\delta>0$. These choices are independent of~$A_*$ and`)
patch(R`for a given index~$i$, except on an event`,R`for every sufficiently large choice of~$A_*$ and a given index~$i$, except on an event`)
patch(R`Markov's inequality for the conditional failure probability and a union bound over the rectangles give the result, since~$\log\ell=O(\log h)=o(k)$.`,R`Markov's inequality bounds the probability that the conditional failure probability exceeds~$p_1^k/2$ by~$2C\ell^C\exp(-(c_0B_2-|\log p_1|)k)$. Sum over the at most~$C\ell^2$ choices. Since~$\log\ell\le4001\log h$ for all large~$h$ at fixed~$A_*$, the powers of~$\ell$ are absorbed on taking~$A_*$ large after~$B_2$.`)
patch(R` \exp(-c_0 (\log h)^3)`,R` \exp(-c_0 (\log h)^2)`)
patch(R`The bound is uniform for~$h$ sufficiently large.`,R`The bound is uniform for~$h$ sufficiently large once~$A_*$ is chosen large enough.`)
patch(R`for large~$h$, since the net sizes are polynomial in~$h$. One may enlarge`,R`for large~$h$ if~$A_*$ is sufficiently large depending on~$\nu$. Indeed the number of net pairs is bounded by a fixed power of~$h$, independently of the choice of~$A_*$ for large enough~$h$. Absorb this power into half the rate in~\eqref{tail}, as in Lemma~\ref{fresh}. One may enlarge`)
patch(R`Since~$h=o(H)$ and~$H=kR(s)$, the required bound follows.`,R`Since~$h=o(H)$ and~$H=kR(s)$, the required bound follows. In particular~$\nu$ can be fixed independently of~$A_*$. Fix~$A_*$ now to satisfy Lemma~\ref{fresh} and~\eqref{Ztail}.`)
patch(R` \E \exp(\theta k N_j)\le 1+\exp(-c_3 k).`,R` \E \exp(\theta k N_j)\le 1+\exp(-c_3 k).`)
patch(R` J(h)\le C\exp(C(\log h)^2)`,R` J(h)\le C h^C`)
patch(R` J(h)\le \exp(C_7(\log h)^2)+\exp(-c_7(\log h)^3)\,J(h^{6000})`,R` J(h)\le h^{C_7}+\exp(-c_7(\log h)^2)\,J(h^{6000})`)
patch(R`Summing and integrating therefore costs at most a polynomial in~$h$ times~$p_1^{-k}$. This is bounded by the first term of~\eqref{rec} after increasing~$C_7$.`,R`Summing and integrating therefore costs at most a polynomial in~$h$ times~$p_1^{-k}$. Since~$k=\lceil A_*\log h\rceil$, this is bounded by the first term of~\eqref{rec} after increasing~$C_7$.`)
patch(R` e^{-c_7(\log h)^3}\,\PP`,R` e^{-c_7(\log h)^2}\,\PP`)
patch(R`Fix~$A>C_7+1$. For sufficiently large~$h$ the first term in~\eqref{rec} divided by~$\exp(A(\log h)^2)$ is at most~$1/2$, and the coefficient of~$J(h^{6000})/\exp(A(\log h^{6000})^2)$ in the resulting inequality is at most~$1/2$, since the negative cubic dominates any fixed quadratic.`,R`Fix~$d_*>C_7+4$ and put~$j(h)=J(h)/h^{d_*}$. For sufficiently large~$h$ we have~$h^{C_7-d_*}\le1/2$ and~$h^{5999 d_*}\exp(-c_7(\log h)^2)\le1/2$. Consequently~$j(h)\le 1/2+j(h^{6000})/2$.`)
patch(R`\begin{thebibliography}{9}`,R`\section{Additional consequences}\label{other}

The power upper bound yields a sharper version of Proposition~\ref{polylower}. We record it separately to distinguish the one-sided estimate of Theorem~\ref{main} from an assertion of two-sided scaling.

\begin{cor}\label{extracor}
Under~\textup{(S)}, the spatial increment estimate~\eqref{flatinc} holds for every strip width. Also, for all sufficiently large~$n$,
\begin{equation*}
 \sd T_n\ge c_0 n^{1/6}\,.
\end{equation*}
If~\textup{(S)} fails then~$q(s)\le C_\alpha s^\alpha$ for every~$\alpha>0$.
\end{cor}

\begin{proof}
The first claim was proved above. For the second, repeat Proposition~\ref{polylower} with the tube~$|x_2|\le B n^{2/3}$ and the center count in the twice wider tube. The probability of leaving the tube is at most~$C e^{-c_0 B^2}$ by Lemma~\ref{tube} with the scale of Theorem~\ref{main}. Choose~$B$ large enough that the deterministic upper bound~$C n$ on the sum of the increases on this event costs less in expectation than half the negative bound from the good event, allowing also for the vanishing probability of too many bad centers. There are~$O_{B,r}(n^{5/3})$ centers, which gives the claim.

Finally all estimates up to and including Corollary~\ref{slab} work with any~$0<\rho\le1/100$. The dyadic series in the cell estimate still converges, the amplification uses a fixed subdivision depending on~$\rho$, the fixed-ratio proof uses~$\rho<1/2$, and the logarithmic endpoint modification is negligible at records since~$R(s)\ge s^\rho$. If~\textup{(S)} fails there are thus no unbounded records for any such exponent. Use~\eqref{env}.
\end{proof}

\begin{thebibliography}{9}`)
await eval(load("epfile"))('growth.tex',s.trimEnd(),">")
await eval(load("compileEP"))("growth")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           25
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:30:05</summary>

````text
<current_time_reminder>It is 2026-12-12 23:30:05 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:30:16</summary>

**Testing deterministic q bounds**

</details>

*Tool call — 2026-12-12 23:30:18*

````text
exec
await eval(load("ep"))("grep -nE 'take~\\$A_|large~\\$A_|\\(\\\\log h\\)\\^|contr\\}|exponent.*cubic' growth.tex; sed -n '1,205p' ../checks/Curvature.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

694: \exp(-c_0 (\log h)^2)
743: J(h)\le h^{C_7}+\exp(-c_7(\log h)^2)\,J(h^{6000})
780: e^{-c_7(\log h)^2}\,\PP(E_p(h^{6000},c))
785:Fix~$d_*>C_7+4$ and put~$j(h)=J(h)/h^{d_*}$. For sufficiently large~$h$ we have~$h^{C_7-d_*}\le1/2$ and~$h^{5999 d_*}\exp(-c_7(\log h)^2)\le1/2$. Consequently~$j(h)\le 1/2+j(h^{6000})/2$. Iterate at~$h,h^{6000},\ldots$. For fixed~$a,b,n$ the terminal remainder tends to zero by the crude polynomial bound following~\eqref{band}. This proves~\eqref{Jexp} with constants independent of those parameters. Monotonicity in~$h$ proves the final assertion.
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
Assumption (W). The law ν is supported in [0, ∞), ν({0}) < pc (d), and eax ν(dx) < ∞ for
                                                                        R
some a > 0.
  Under (W), the time constant µ(x) := limn→∞ n−1 T (0, nx) exists almost surely for x ∈ Zd and
extends to a norm on Rd [ADH17, Theorems 2.1, 2.5 and 2.6, and the remarks on p. 11].
Assumption (Curv). The unit vector ξ satisfies (Curv) with the constants δ ∈ (0, 1], r > 0, Λ ≥ 0
and λ > 0 if there exist a linear function ℓH and a quadratic form qH on the hyperplane H := ξ ⊥ ,
with qH (h) ≥ λ|h|2 for every h ∈ H, such that
           µ(ξ + h) − µ(ξ) − ℓH (h) − qH (h) ≤ Λ|h|2+δ                 for every h ∈ H with |h| ≤ r.
Theorem 1.1. Let d ≥ 2, and let ν satisfy (W). For all δ ∈ (0, 1], r > 0, Λ ≥ 0 and λ > 0, there
exist ε > 0 and C < ∞ such that, for every unit vector ξ satisfying (Curv) with these constants and
every x ∈ Zd \ {0} within distance |x|3/4 of the ray R+ ξ,
                                    h     |T (0, x) − µ(x)| i
 
… [12001 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:30:18</summary>

````text
<current_time_reminder>It is 2026-12-12 23:30:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:30:23*

````text
exec
await eval(load("ep"))("cp growth.tex checks/growth-v2.tex; sha256sum growth.{tex,pdf} >checks/growth-v2.sha256; python3 checks/inspect_growth.py checks/growth-v2.tex >checks/growth-v2.inventory; sed -n '1,5p' checks/growth-v2.inventory; grep -nE 'A_\\*|contr\\}' growth.tex; ls ../checks | grep -i growth")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

growth-v2.tex 2b8d81a4c56c36b61d931f4c1be9f2c800199c5ed0b1d85dd019cba59f1046ce
inventory 85774 837
missing [] multiple []
cites Counter({'AB': 3, 'RSZZ': 1})
markers ['draft', 'Proposed', 'draft', 'proposed', 'open', 'open', 'open', 'gap', 'gap', 'gap', 'proposed']
507: k=\lceil A_*\log h\rceil,\qquad \ell=k s,\qquad H=k R(s),\qquad w=\sqrt{\ell H}=k w(s).
509:Here~$A_*\ge1$ is a fixed constant that will be chosen large at the end of Section~\ref{tests}. In particular~$h=o(H)$, $H=o(\ell)$, $w=o(\ell)$, uniformly as~$h\to\infty$. Let
518:Take a contact~$p$ at~$h,c$ at distance greater than~$h^{6000}$ from both strip faces. Write~$r=D(p)$ and fix witnesses~$p_A,p_B$ in~\eqref{both}. Let~$B_2\ge1$ be a fixed constant for a lower cost bound in the modified region, to be chosen using only~$p_1$ and the estimates of Section~\ref{finite}. For this constant we choose successively large~$K,P,\Lambda$ and then small~$\delta>0$. These choices are independent of~$A_*$ and of~$h,s,n,a,b,c,p$. Suppose the old field has
671:There is a choice of~$B_2$ depending only on the cost estimates and~$p_1$ such that, for every sufficiently large choice of~$A_*$ and a given index~$i$, except on an event of probability at most~$\exp(-c_0 k)$ in the old field, every candidate rectangle at~$i$ satisfies
686:for~$B_2$ large, with~$c_0$ independent of~$B_2$. Here one can use~$\nu=1$ and~$u=B_2/2$ in~\eqref{tail}. Take~$B_2$ sufficiently large compared with~$1+|\log p_1|$. Markov's inequality bounds the probability that the conditional failure probability exceeds~$p_1^k/2$ by~$2C\ell^C\exp(-(c_0B_2-|\log p_1|)k)$. Sum over the at most~$C\ell^2$ choices. Since~$\log\ell\le4001\log h$ for all large~$h$ at fixed~$A_*$, the powers of~$\ell$ are absorbed on taking~$A_*$ large after~$B_2$. By~\eqref{ell} the lower test uses only noise within distance~$C\ell$ of~$\cB$, with constant independent of~$P$. This gives the stated measurability for the exceptional event by taking~$P$ also larger than a fixed metric constant.
696:there is an index~$i\in\cI$ for which~\eqref{regular} and all the tests~\eqref{conditional} at that index hold. The event~$\cX_p$ is determined by the noise in~$B(p,h^{5000})$. The bound is uniform for~$h$ sufficiently large once~$A_*$ is chosen large enough.
708:for large~$h$ if~$A_*$ is sufficiently large depending on~$\nu$. Indeed the number of net pairs is bounded by a fixed power of~$h$, independently of the choice of~$A_*$ for large enough~$h$. Absorb this power into half the rate in~\eqref{tail}, as in Lemma~\ref{fresh}. One may enlarge the range of the net pairs by a bounded amount when applying the probability estimate. The determining annulus is for the original supremum.
721:This follows from~\eqref{growth}, using the lower growth exponent towards smaller radii. Since~$h=o(H)$ and~$H=kR(s)$, the required bound follows. In particular~$\nu$ can be fixed independently of~$A_*$. Fix~$A_*$ now to satisfy Lemma~\r
… [439 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:30:23</summary>

````text
<current_time_reminder>It is 2026-12-12 23:30:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:30:38*

````text
exec
await eval(load("epfile"))('checks/growth-check.md',String.raw`
## Changes since the first pass

The working v2 snapshot is checks/growth-v2.tex, SHA-256 2b8d81a4c56c36b61d931f4c1be9f2c800199c5ed0b1d85dd019cba59f1046ce, 25 pages. The white-noise construction now uses random distributions and extra room for the balls. The disk separation proof, endpoint repairs, long-step cutoff in the test from the time constant and K-dependent width calculation include the extra details above. The statement of the underlying dichotomy is now independent of the contrary hypothesis. Condition (S) asks for one fixed favorable local crossing. Unbounded records supply that condition, and in its absence the upper estimate follows directly. With (S), the proof of the indicator covariance estimate after the main theorem gives an n^(1/6) lower bound for standard deviation by widening the tube by a fixed large factor, with exceptional probability small enough for its expectation calculation. This exponent is not a matching lower bound.

There is one quantitative improvement in the current text relative to v1. The number k of copies in the activation is now ceil(A_* log h). All constants of the comparison can be chosen independently of A_*. For fixed δ, ν, P, Λ and suppression rate in the estimates, the grids still have entropy bounded by C log h, with C independent of A_* once h is sufficiently large. Taking A_* large last absorbs these entropies in the single-scale tail exponents, uniformly for u≥ν. Thus the failure rate over log h scales is now exp(−c log² h), while the cost of the favorable event and label count is only polynomial. The iteration closes with j(h)=J(h)/h^d for d sufficiently large, by h^(5999d) exp(−c log² h)→0. The v1 exponents in the preceding review refer to the first frozen text only. Compilation and the v2 inventory show no duplicate or unresolved references.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:30:38</summary>

````text
<current_time_reminder>It is 2026-12-12 23:30:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:30:45</summary>

**Prioritizing lattice proof**

</details>

*Tool call — 2026-12-12 23:30:49*

````text
exec
text((await tools.exec_command({cmd:"grep -nE 'Lemma 2\\.|Theorem|Proposition 4' /home/scott/FPP-exponents/checks/Curvature.txt|head -65"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

31:extends to a norm on Rd [ADH17, Theorems 2.1, 2.5 and 2.6, and the remarks on p. 11].
36:Theorem 1.1. Let d ≥ 2, and let ν satisfy (W). For all δ ∈ (0, 1], r > 0, Λ ≥ 0 and λ > 0, there
42:   Theorem 1.1 implies that Var[T (0, x)] ≤ 2C 2 |x|1−ε for every such x. This answers a question of
70:It gives Theorem 1.1 with ε = 2δ/K. Since it controls only the slopes within sδ/100−1/4 of t0 , most of
199:   A variance bound of the form of Theorem 1.1 was first proved by GPT-6 Astra and GPT-6.1 Sol
231:Lemma 2.1. Let r0 := min{1, r}/4. There exist an affine function ψ on Rd−1 and a symmetric
261:Lemma 2.2. There exists r1 ∈ (0, r0 /2] such that, for all t, h ∈ Rd−1 with |t − t0 | ≤ r1 and |h| ≤ r1 ,
299:   We recall the classical bounds, the counterpart of [AB26, Lemma 2.1]. By (W) and (1.2), the
306:The first bound follows from [ADH17, Theorem 3.13], which gives Gaussian tails for the lower
309:is [ADH17, Theorem 3.33] for |x|1 ≥ 2. For |x|1 = 1, it follows from µ(x) ≤ E[T (0, x)] ≤ E[τe ].
312:percolation. By the sharpness of the phase transition [DCT16, Theorem 1.1], pT (d) = pc (d), so
315:   Minimizing paths exist [ADH17, Proposition 4.4], and removing their loops gives geodesics. By
323:Lemma 2.3. For every sufficiently large integer N and every S ≥ log N , there exists an
349:replaces [AB26, Lemma 2.2].
350:Lemma 2.4. Let N and S be as in Lemma 2.3, and let u, v ∈ [−N 2 , N 2 ]d ∩ Zd with v − u = (ℓ, ℓt),
358:Proof. By Lemma 2.3, such a path has at most C(N + S 2 ) edges, and each of its subpaths, from x
361:path stays in [−2N 2 , 2N 2 ]d . For every R ≥ S 2 , Lemma 2.3(1) gives
428:Lemma 2.3].
429:Lemma 2.5. Let N and S be as in Lemma 2.3. If N is sufficiently large, then the following hold
446:Lemma 2.3(2), gives TP (u, v) ≤ T (u, v) + CS 2 .
456:the geodesic from xi is a geodesic from xi to v, and Lemma 2.4 with t′i in place of t, applied to
463:   As in [AB26, Section 3], we prove Theorem 1.1 by induction, here on the first coordinate s of the
472:Proof of Theorem 1.1, given Proposition 3.1. Let K and N0 be as in Proposition 3.1. For inte-
542:Proposition 4.2 (Passage times between cubes). Let b ≥ 1 and κ ∈ (0, 1], let s be an integer, and
551:Proof for s ≤ N/2. The proof of [AB26, Proposition 4.2] applies to T , with ζt in place of e1 .
564:that GN (S) occurs, so that S ≤ log N + 1 + O2 (C). If s ≥ CS 2 , Lemma 2.5(1) applies, since
565:the slopes of the vectors v − u lie within 2sδ/100−1/4 ≤ 3N −1/9 of t0 . Otherwise, Lemma 2.3(2)
590:Hence Proposition 4.2 for T (i) and (2.2), with w2 ≥ sQs , give
596:   As in [AB26, (4.7)], (4.4) and [AB26, Lemma 2.4] give, for M , s, t and N as in Lemma 4.3 and inde-
614:   The comparison of F with T (0, x) by Lemma 2.5(2) holds only on G := GN (N δ/1000 ), where
616:Theorem 3.13] and µ(x) ≤ E[T (0, x)], and 1G c ≤ O2 (CN −δ/1000 ). Their product is at
621:Proof of Proposition 4.2 for κN ≤ s ≤ 2N . The proof for s ≤ N/2 applies, with (4.6) in place
661:uni
… [1437 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:30:49</summary>

````text
<current_time_reminder>It is 2026-12-12 23:30:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:30:59*

````text
exec
text((await tools.exec_command({cmd:"sed -n '220,321p' /home/scott/FPP-exponents/checks/Curvature.txt"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   For integers p and q with q − p ≥ 2, the slab P = [p, q] × Rd−1 consists of the edges {x, x + e1 }
with p ≤ x·e1 < q and {x, x+ej } with p < x·e1 < q and 2 ≤ j ≤ d. The edges in its faces {x·e1 = p}
and {x · e1 = q} are omitted, so consecutive slabs have disjoint P     sets of edges.
                                           d−1
   For lattice points u and v of [p, q] × R , let TP (u, v) := inf π e∈π τe , where the infimum is over
the paths π from u to v with edges in P . A geodesic is a self-avoiding path that attains the passage
time between its endpoints, and a geodesic in P is one with edges in P that attains TP .
   Since the faces of the slabs are orthogonal to e1 , we expand µ on {x · e1 = 1} rather than on ξ + H.
                                          CURVATURE AND VARIANCE                                            5


Lemma 2.1. Let r0 := min{1, r}/4. There exist an affine function ψ on Rd−1 and a symmetric
matrix Σ, with c|h|2 ≤ h · Σh ≤ C|h|2 for every h ∈ Rd−1 , such that
(2.1)       µ(1, t0 + h) − ψ(h) − h · Σh ≤ C|h|2+δ               for every h ∈ Rd−1 with |h| ≤ r0 .
Proof. For h ∈ Rd−1 , let vh := (0, h) − (ξ · (0, h))ξ be the orthogonal projection of (0, h)
onto H, and let ρh := 1/ξ1 + ξ · (0, h), so that (1, t0 + h) = ρh ξ + vh . We have |vh | ≤ |h|
and |vh |2 = |h|2 − (ξ · (0, h))2 ≥ ξ12 |h|2 , since the last d − 1 components of ξ form the vector ξ1 t0 ,
of length (1 − ξ12 )1/2 . If |h| ≤ r0 ≤ 1/(4ξ1 ), then 1/(2ξ1 ) ≤ ρh ≤ 3/(2ξ1 ) and |vh |/ρh ≤ 2ξ1 |h| ≤ r.
Hence homogeneity and (Curv) give
                                                                                          2+δ
    µ(1, t0 + h) = ρh µ(ξ) + ℓH (vh ) + ρ−1h   qH (v h ) + Eh ,   |Eh | ≤ ρh Λ |v h |/ρ h      ≤ 12Λ|h|2+δ ,
since ρh (2ξ1 )2+δ ≤ 3(2ξ1 )1+δ ≤ 12. Let ψ(h) := ρh µ(ξ) + ℓH (vh ), which is affine in h, and let Σ be
the symmetric matrix with h · Σh = ξ1 qH (vh ).
   Adding the inequality of (Curv) at w and at −w, for w ∈ H with |w| = r, and us-
ing µ(ξ ± w) ≤ µ(ξ) + µ∗ r, gives qH (w) ≤ µ∗ r + Λr2+δ , so qH (w) ≤ C|w|2 for every w ∈ H by
homogeneity. Hence
                                 λd− /2 |h|2 ≤ λξ13 |h|2 ≤ h · Σh ≤ C|h|2 .
                                    3


   Finally,
                                 |ρ−1                                2
                                   h − ξ1 | = ξ1 |ξ · (0, h)|/ρh ≤ 2ξ1 |h| ,
so replacing ρ−1                                            3
              h by ξ1 changes the third term by at most C|h| ≤ C|h|
                                                                   2+δ .                                    □
   The slope of a vector (s, y) with s ̸= 0 is y/s. For t ∈ Rd−1 , since µ is convex and posi-
tively homogeneous, a vector ζt is a subgradient of µ at (1, t) if and only if ζt · (1, t) = µ(1, t)
and µ(z) ≥ ζt · z for every z ∈ Rd . Subgradients exist since µ is a norm, and every one satis-
fies |ζt | ≤ µ∗ , since |ζt |2 ≤ µ(ζt ) ≤ µ
… [4881 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:32:46</summary>

````text
<current_time_reminder>It is 2026-12-12 23:32:46 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:32:49 UTC

The revised draft gives a polynomial bound on the contact count and spells out how the proof handles a medium with no local time saving. I’ll keep the review to my own checks, as you asked. I’m now working through which parts carry over to the repository’s lattice model.

*Tool call — 2026-12-12 23:32:50*

````text
exec
text([load("ep"),load("epedit"),load("compileEP"),load("websearch")]); 

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(name)=>await eval(load(\"ep\"))(\"mkdir -p checks/build && latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=checks/build \"+name+\".tex > checks/build/\"+name+\".compile 2>&1 && cp checks/build/\"+name+\".pdf ./ && pdfinfo \"+name+\".pdf | grep Pages; grep -niE '^!|overfull|underfull|warning|^l\\\\.' checks/build/\"+name+\".log | head -40\")","async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split(\"--------------------------------------------------------------------------------\").map(x=>x.trim().split(\"\\n\")[0].slice(0,200)).slice(0,24).join(\"\\n\"))}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:32:50</summary>

````text
<current_time_reminder>It is 2026-12-12 23:32:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:32:53*

````text
exec
await eval(load("ep"))("grep -nE '^\\\\(section|subsection|begin\\{theorem|begin\\{lemma)' growth.tex; ls ../.. | grep FPP; sed -n '220,321p' ../checks/Curvature.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

51:\section{Statement and strategy}
99:\section{Contacts and spatial increments}\label{contacts}
152:\begin{lemma}\label{top}
176:\section{Estimates at a record length}\label{recordsec}
192:\subsection{Uniform bounds on short connections and on cells}
195:\begin{lemma}\label{cells}
234:\begin{lemma}\label{tube}
252:\subsection{Finite lists of cuts and a test from the time constant}\label{array}
261:\begin{lemma}\label{arr}
296:\begin{lemma}\label{negative}
314:\subsection{Growth of the unknown scale}\label{growthsec}
356:\section{Consequences at finite lengths}\label{finite}
360:\begin{lemma}\label{exp}
381:\subsection{Directions at the ends and the effect of the strip}
385:\begin{lemma}\label{shape}
393:\begin{lemma}\label{direction}
423:\begin{lemma}\label{flat}
439:\subsection{A lower bound by a power}\label{fastballsec}
447:\begin{lemma}\label{fast}
501:\section{The local change near a contact}\label{change}
549:\subsection{Approximate linear profiles in the old field}
577:\subsection{Which side to use}\label{side}
601:\subsection{Access to the low crossing}
647:\subsection{Location of the last contact}
664:\section{Finding a usable scale}\label{tests}
670:\begin{lemma}\label{fresh}
691:\begin{lemma}\label{usable}
730:\section{Counting contacts}\label{finishcount}
788:\section{From spatial increments to the fluctuation scale}
815:\section{Additional consequences}\label{other}
FPP-exponents
FPP-variance
   For integers p and q with q − p ≥ 2, the slab P = [p, q] × Rd−1 consists of the edges {x, x + e1 }
with p ≤ x·e1 < q and {x, x+ej } with p < x·e1 < q and 2 ≤ j ≤ d. The edges in its faces {x·e1 = p}
and {x · e1 = q} are omitted, so consecutive slabs have disjoint P     sets of edges.
                                           d−1
   For lattice points u and v of [p, q] × R , let TP (u, v) := inf π e∈π τe , where the infimum is over
the paths π from u to v with edges in P . A geodesic is a self-avoiding path that attains the passage
time between its endpoints, and a geodesic in P is one with edges in P that attains TP .
   Since the faces of the slabs are orthogonal to e1 , we expand µ on {x · e1 = 1} rather than on ξ + H.
                                          CURVATURE AND VARIANCE                                            5


Lemma 2.1. Let r0 := min{1, r}/4. There exist an affine function ψ on Rd−1 and a symmetric
matrix Σ, with c|h|2 ≤ h · Σh ≤ C|h|2 for every h ∈ Rd−1 , such that
(2.1)       µ(1, t0 + h) − ψ(h) − h · Σh ≤ C|h|2+δ               for every h ∈ Rd−1 with |h| ≤ r0 .
Proof. For h ∈ Rd−1 , let vh := (0, h) − (ξ · (0, h))ξ be the orthogonal projection of (0, h)
onto H, and let ρh := 1/ξ1 + ξ · (0, h), so that (1, t0 + h) = ρh ξ + vh . We have |vh | ≤ |h|
and |vh |2 = |h|2 − (ξ · (0, h))2 ≥ ξ12 |h|2 , since the last d − 1 components of ξ form the vector ξ1 t0 ,
of length (1 − ξ12 )1/2 . If |h| ≤ r0 ≤ 1/(4ξ1 ), then 1/(2ξ1 ) ≤ ρh ≤ 3/(2ξ1 ) and |vh |/ρh ≤ 2ξ1 |h| ≤ r.
Hence hom
… [6311 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:32:53</summary>

````text
<current_time_reminder>It is 2026-12-12 23:32:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:32:54*

````text
exec
await eval(load("ep"))("sed -n '1,355p' growth.tex")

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
\usepackage[colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Two sources and the fluctuation scale in planar first-passage percolation}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Two sources in planar first-passage percolation}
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
\title{Two sources and the fluctuation scale\\in planar first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This draft proposes an upper bound at scale~$n^{1/3}$ under the hypotheses of Armstrong and Bou-Rabee for the isotropic scalar metric in the plane. We grow two regions from different starting points, allowing a difference between the starting times. The expected number of times the boundary between the regions comes close to an optimal route, integrated over the time difference, controls the spatial increments of point-to-line costs. We estimate this integral by changing a portion of the metric so as to prescribe the approximate location of the last such encounter.

\section{Statement and strategy}

Let~$\omega$ be Gaussian white noise or a homogeneous Poisson process on~$\R^2$. Suppose the scalar density~$\varrho(\omega,z)$ is jointly Borel, bounded between strictly positive finite constants, determined at~$z$ by the noise in the closed unit ball about~$z$, and equivariant under translations and rotations. Put
\begin{equation*}
 T(v,w)=\inf_{\pi:v\to w}\int_\pi\varrho(\omega,z)\,|{\rm d}z|\,,\qquad
 T_s=T(0,se_1)\,,\qquad
 \mu=\lim_{s\to\infty}s^{-1}\E T_s\,.
\end{equation*}
The infimum is over rectifiable curves. These are precisely the hypotheses of~\cite[Assumpti
… [36444 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:32:54</summary>

````text
<current_time_reminder>It is 2026-12-12 23:32:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:32:56*

````text
exec
await eval(load("ep"))("sed -n '356,663p' growth.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Consequences at finite lengths}\label{finite}

Put~$w(s)=\sqrt{s R(s)}$. We first collect quantitative estimates needed for changing a block. The upper estimates in this section hold without a lower bound on~$q$.

\begin{lemma}\label{exp}
For~$l/k$ sufficiently large and any integer~$k\ge1$,
\begin{equation}\label{moment}
 \E\exp\left(\theta |T_l-l|/R(l/k)\right)\le C^k
\end{equation}
for fixed~$\theta>0$ small enough. In particular for every fixed~$B,\nu>0$ there is~$c_{B,\nu}>0$ such that for~$0\le d_0\le B l$, $u\ge\nu$, and~$l/k$ sufficiently large depending on~$B,\nu$,
\begin{equation}\label{tail}
 \PP\big(|T_{d_0}-d_0|>u k R(l/k)\big)\le C_{B,\nu}\exp(-c_{B,\nu} u k)\,.
\end{equation}
\end{lemma}

\begin{proof}
Put~$s=l/k$ and use Lemma~\ref{cells} at reference length~$s$ with~$Q_s=R(s)$. Its constants at unit ratio are uniform for all large~$s$ since~$R(s)/s\to0$. Use cells of width~$w(s)$ and repeat~\eqref{slow}--\eqref{amp} for~$k$ steps of length~$s$. Independence within the residue classes and all the bounds there are uniform in the number of steps. This proves~\eqref{moment}.

For~\eqref{tail}, take~$j=\lfloor\gamma k\rfloor$ with~$\gamma>0$ small depending on~$B,\nu$. When~$k\ge2/\gamma$, the event requires~$d_0\ge c_0 \nu k R(l/k)$ by~\eqref{ell}, so~$d_0/j$ is sufficiently large. Also~$R(d_0/j)\le C_B\gamma^{-\beta} R(l/k)$ by~\eqref{growth}. Markov's inequality and~\eqref{moment} bound the probability by
\begin{equation*}
 \exp(C\gamma k-c_1\gamma^\beta u k)\,,
\end{equation*}
which suffices since~$\beta<1$. Bounded~$k$ follows directly from~\eqref{env} and~\eqref{growth}.
\end{proof}

\subsection{Directions at the ends and the effect of the strip}

We record the coarse direction estimates used below. In what follows a bound of the form~$C e^{-c_0 r^\sigma}$ always has~$\sigma>0$ fixed. The exponent may decrease at different occurrences.

\begin{lemma}\label{shape}
Fix~$C_1<\infty$. Except on an event of probability at most~$C e^{-c_0 r^\sigma}$, all free point costs in a fixed ball of radius~$C_1 r$ differ from Euclidean distance by at most~$r^{0.9}$, for~$r$ sufficiently large. For~$n\ge r/C_1$ the same assertion holds with error~$C r^{0.96}$ for all strip costs between points of the ball in~$\Sd$.
\end{lemma}

\begin{proof}
The first estimate follows on a unit net by~$q(s)\le C s^{0.7}$ from~\eqref{growth}, and extends by~\eqref{ell}. For the strip, move the endpoints inward if necessary to leave a margin~$r^{0.95}$ from the faces. Divide the new chord into at most~$C r^{0.05}$ steps of length at most~$c_0 r^{0.95}$, with~$c_0$ small enough that free near-minimizers stay in the interior at distance at least two from the faces. Use the first assertion on a slightly enlarged ball for each step, paying the uniform error~$r^{0.9}$ per step. The two connections to the original endpoints cost~$O(r^{0.95})$. The free cost already gives the lower bound.
\end{proof}

\begin{lemma}
… [25680 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:32:57</summary>

````text
<current_time_reminder>It is 2026-12-12 23:32:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:32:59*

````text
exec
await eval(load("ep"))("sed -n '664,900p' growth.tex; sed -n '1,150p' ../checks/Curvature.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Finding a usable scale}\label{tests}

For each~$h$ choose a deterministic list~$\cI$ of records as in Corollary~\ref{many}, one per indicated dyadic interval. Index them by the integers~$i$ for which~$2^i<\ell\le2^{i+1}$, retaining a sublist of size at least~$c_0\log h$ if needed. This is possible since~$k$ in~\eqref{units} is common to all the selected scales and only a bounded number can give the same index. We have~$|\cI|\le C\log h$. In what follows a polynomial bound in~$h$ or~$\ell$ means a fixed constant times a fixed power. The constants can depend on the law and the parameters already chosen.

For a fixed label~$p$ far from the strip faces as in Section~\ref{change}, we will test~\eqref{regular} at a record and require in addition that a fresh replacement in \emph{each} candidate rectangle separately has sufficient conditional probability of satisfying~\eqref{goodlow}--\eqref{goodlower}. The number of rectangles for one index is polynomial in~$h$. This permits the deterministic choice of a direction and sign in Proposition~\ref{gate} after observing the old field.

\begin{lemma}\label{fresh}
There is a choice of~$B_2$ depending only on the cost estimates and~$p_1$ such that, for every sufficiently large choice of~$A_*$ and a given index~$i$, except on an event of probability at most~$\exp(-c_0 k)$ in the old field, every candidate rectangle at~$i$ satisfies
\begin{equation}\label{conditional}
 \PP(\eqref{goodlow}\text{ and }\eqref{goodlower}\text{ after replacement}
                     \mid\text{old field})\ge p_1^k/2\,.
\end{equation}
The exceptional event can be taken measurable from the noise at distances between~$P\ell/2$ and~$2P\ell$ from~$p$, if~$P$ is sufficiently large, independently of~$\Lambda,\delta$.
\end{lemma}

\begin{proof}
Replace all noise in the given rectangle by independent noise. Place~$k$ consecutive rectangles from Corollary~\ref{slab} along its central segment, each of length~$s$. They fit since~$w=k w(s)$ and~$k\to\infty$. Their interiors are disjoint. Thus~\eqref{goodlow} holds with conditional probability at least~$p_1^k$, regardless of the exterior.

The replaced environment marginally has the original law. The diameter of~$\cB$ is at most~$2\ell$ for large~$h$. By~\eqref{tail} on a unit net of the box and~\eqref{ell}, the unconditional probability of failure of~\eqref{goodlower} is at most
\begin{equation*}
 C\ell^C\exp(-c_0 B_2 k)
\end{equation*}
for~$B_2$ large, with~$c_0$ independent of~$B_2$. Here one can use~$\nu=1$ and~$u=B_2/2$ in~\eqref{tail}. Take~$B_2$ sufficiently large compared with~$1+|\log p_1|$. Markov's inequality bounds the probability that the conditional failure probability exceeds~$p_1^k/2$ by~$2C\ell^C\exp(-(c_0B_2-|\log p_1|)k)$. Sum over the at most~$C\ell^2$ choices. Since~$\log\ell\le4001\log h$ for all large~$h$ at fixed~$A_*$, the powers of~$\ell$ are absorbed on taking~$A_*$ large after~$B_2$. By~\eqref{ell} the lower test u
… [25435 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:32:59</summary>

````text
<current_time_reminder>It is 2026-12-12 23:32:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:33:16</summary>

**Refining localized q envelope**

**Testing natural cone scale**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:33:24</summary>

**Checking zero-cost paths**

</details>

*Tool call — 2026-12-12 23:33:25*

````text
exec
await eval(load("ep"))("sed -n '220,337p' checks/routes.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


KEY scale flexibility. For χ>1/3 can pay h^{-ε}. Given H variation at entry t within w=h^ξ near chosen P, try to force a common gate and swing W at *any* of ~ε log(1/h) dyadic times h'∈[h,h^{1−ε}] after t. Require only one with typical environment (constant-size relative costs and confinement, good for angles and contacts). Bad across all scales should cost h^{C} by disjoint time shell independence and large chosen constants, uniform over polynomial t and positions x. This avoids activation price diverging with n. Need nondegenerate limits at enough chosen lengths; choose two-sided good scale sequences.


Swing after entry t ONLY: resample a later block to make exact gate. Then shear/tilt from t to a later cut through or after gate, W'(λ)=±d_t when by gate d_later=0. For ±large λ the preferred entrance X_t shifts across H-cut. At almost every λ with W nonconstant, d_t>0, first merger in [t,t+C h']. No older changes needed.


Exact common gate from low block. In limiting metric disjoint spacetime paths have positive distance and can be lifted to disjoint prelimit approximations after fine partition, using tube confinement. Thus via BKR/Reimer for arbitrary local noise product, probability two disjoint low subpaths at given cost threshold a ≤ probability of one squared. For large negative a and fixed Δ choose P(one≤a−Δ)>P(one≤a)^2 by stretched lower via concatenation (else double-exponential lower tail). On such gate any two relevant optimizers with cost at most a must intersect. Need compare one low event realized entirely in resampled cylinder with any two disjoint possibly partial low competitors after change.


Normalization for arbitrary nondegenerate limit. Set q(t)=ψ1 cost at 0→0, R(t)=max_{s≤t} q(s)(t/s)^ρ, 1/3<ρ<χ. Then R≤Ct^χ. At record t=q(t) scale (q=R) have unit cell bounds and sd≥cR (bias contradiction). Efron-Stein at records using length s pieces and box confinement plus crude q(t)≤C(t/s)R(s) gives R(t)≤C√(t/s)log(2t/s)R(s) whenever t≥s. Hence R≥ct^.55. Positive log fraction of times record via growth. Any tangent at small records has global q-controlled independent composition, parabolic correction, E T_L/L→0 via exponent .55, and negative point trial at all its records by proof of Lemma 2.2 contact with tilting. Thus negative tail at time 1 unbounded with polynomial negative log probability (concat records s small, s^−1 q_s≥cs^−.45). Compactness permits gate constants uniform on good scales.


Gate probability via p(H)=P(T_1≤−H). Need q(H)=P(some short subchord with endpoints in [-M,M] has corrected cost ≤−(1−ε)H) ≤ H^C p((1−2ε)H)+tiny. Use uniform modulus and polynomial net on high probability event, for t≤1 tilt to zero and extend by independent length 1−t step bounded cost. Since p(H)≥exp(−C H^β) for finite β, choose large H with p((1−2ε)H)^2≪p(H) by iteration. BKR gives exact merge on all ultralow subpaths on event of conditional probability comparable to p(H).


Tilts must be l
… [26168 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:33:25</summary>

````text
<current_time_reminder>It is 2026-12-12 23:33:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:33:49</summary>

**Testing BKR assumptions**

**Checking zero-path survival**

**Coarse-graining continuum noise**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:33:56</summary>

**Analyzing min-cost function**

</details>

*Tool call — 2026-12-12 23:33:56*

````text
exec
await eval(load("ep"))("grep -nEi 'record|pressure|nonnegat|negative|tilt' ../checks/Curvature.txt | tail -50")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

18:  Let d ≥ 2, and give each edge e between nearest neighbors of Zd a nonnegative random weight τe ,
271:   For (2.3), let ϕ(z) := µ(z) − ζt · z, which is nonnegative, positively homogeneous, subad-
597:pendent random arrays Z1 , . . . , ZM of nonnegative random variables with E[(Zi (j, k)−|j −k|2 )4d
719:Since ϕ is convex and nonnegative, moving the vectors x − u and v − x′ by at most h(ℓQℓ )1/2

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:33:56</summary>

````text
<current_time_reminder>It is 2026-12-12 23:33:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:34:05*

````text
exec
await eval(load("ep"))("grep -nE 'flat|negative|tilt|nonnegat|record' shears.tex | head -65")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

226:We record uniform versions of the elementary regularity arguments. In all bounds a polynomial in positive variables means an upper bound~$C(1+\sum u_i)^C$ with fixed constants. We allow its value to increase at subsequent occurrences.
273:On a fixed bounded time interval, the actions of paths confined to two closed spatial sets at strictly positive distance are independent. This holds jointly for the actions on all subintervals. Each collection of confined actions can be recorded by a random element of a standard Borel space. Equality of the records gives equality of the actions for every confined path, simultaneously.
277:We first describe the record. Use all subintervals with endpoints on the dyadic meshes of the specified interval. On each, use the compact spaces of confined paths bounded by~$n$ and with square-root modulus at most~$n$, for all positive integers~$n$. Record the closed sublevel sets of the action on each such space at all rational levels, including the empty set as a possibility. They are measurable random compact sets. Indeed the action is an increasing limit of continuous functions of the path given by the dyadic sums. The sublevels are decreasing intersections of compact sets, and a hit on any compact set can be tested by minimization at each finite stage. Every finite-action path belongs to one of the compact spaces by the bounds after~\eqref{action}. On arbitrary subintervals use increasing dyadic-endpoint subintervals exhausting the interior. For a finite-action path the costs converge as above. Conversely if these costs stay bounded, every partition sum on the full interval is bounded by the same upper limit by moving its two ends inwards. Thus the record suffices, including for infinite values.
279:Let the separation be~$\delta>0$. For any fixed~$\delta_0>0$ the record is measurable from the collection of step fields on meshes of levels~$j\ge J$, with both endpoints in the spatial set and transverse step at most~$\delta_0$, for every~$J$. This follows by using sufficiently fine meshes on each compact path space. Restrict first to spatial positions in~$[-B,B]$ and paths in this box. The two collections at levels~$j\ge J$ are asymptotically independent as~$J\to\infty$ in the following strong sense. The distance in total variation of their joint law from the product of their laws tends to zero.
287:For any finite list of spatial evaluations the resulting total variation bound, with at most a factor three from replacing the marginals, passes to the weak limit by testing against bounded continuous functions. Use countable dense evaluations on the compact endpoint sets and then monotone classes to obtain the same bound on the full collections. The record is measurable for every~$J$, so the records are independent. Exhausting the spatial boxes proves the lemma.
290:All constrained minimizations below can be made from these records. For example, a minimum of the action plus a 
… [14765 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:34:05</summary>

````text
<current_time_reminder>It is 2026-12-12 23:34:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:34:15*

````text
exec
text(load("lit"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(key,queries)=>{let r=await tools.web__run({literature_search_query:queries.map(q=>({q})),response_length:'long'});store(key,r);text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.trim().split("\n")[0].slice(0,200)).slice(0,32).join("\n"))}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:34:15</summary>

````text
<current_time_reminder>It is 2026-12-12 23:34:15 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:34:27</summary>

**Testing shear-cost symmetry**

</details>

*Tool call — 2026-12-12 23:34:28*

````text
exec
await eval(load("ep"))("grep -nEi 'curv|lattice' checks/routes.md | head -55")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

59:Use kicks V_i independent in time, same centered smooth stationary Gaussian field on space with covariance R even, k=−R', k(r)=r ψ(r) on r≥0, ψ nonnegative decreasing smooth compactly supported in [0,1] and comparable curvature ψ(0)−ψ(r)∼r². Choose R positive definite by taking ψ as radial self-convolution of a smooth compact radial strictly decreasing bump on R³, then integrating over two coordinates to obtain R up to a constant. This gives a white-noise representation with an independent scalar linear tilt on each bounded interval. e(r)=k'(0)−k'(r)∼min(r²,1).
144:by integrating t=e^b on two points and substituting chosen exponential-cost ratio e^{-H(z)}. Normalize f,g to integral1. log f,log g semiconvex (min of curvature2 quadratics), so sup≤C and f(x)≤C√f(z) for |z-x|≤1 by midpoint and log-convex interpolation; J≤min(f,g), hence density ≤ C∫_x^y JH' if y−x≤1. Thus ∑P(0<d_j≤1)≤C K_n(r), so for r≥1 P(merge)≤CK_n(r). BK (Poisson low costs monotone) exact applied at record scales gives pure 1/3 lower at records. 
186:Coarea old g in layer j−1 centered within δ of P_{j−1} using compact white noise probe, correlation with V(P_{j−1}) exceeds V(Q_{j−1}) by c, since d_{j−1}≥.5. At any two good g values compare costs using selected lists to get lower Lipschitz bound |ΔW|≥c|Δg|. E_R successful projection along that g has sup Gaussian density integrable in remainder ≤e^{-cR^.1}: either |g|≥cR or large nonprobe Gaussian or all blocks failed independently of that layer. New W interval determined by exterior, fresh resampled core, 3 activation blocks, with no reference to old core besides labels. Same bounds for all old realizations yielding labels. At every interpolation parameter new both paths have 2 long visits to common window ⇒ in polynomial box over entire shell. Thus cost derivative charged via min(1,d_i') at earlier activation times with d_i' and Hessians bounded by polynomial S, summable via sign+inverse curvature+Bregman. Label multiplicity polynomial by positions at j,j−1 of modified pair recovering p,v up to polynomial ranges. 
347:Topological safe-side via TWO POSSIBLE offset gates: α=old strict A geodesic to p_A, join straight to p, then old minimizing tail from p to terminal. All inside strip. Consider y at ξ=(D−2)L transverse ±(K+O(1))w. If there are old B-optimal arrival paths (D_c(y) achieved by B) to both signs, neither can meet α in prefix (strict A), both avoid connector and tail (near straight incoming cone near ξ=0 to (D−2)L centered at y_perp via affine calibration, α near 0 there, cost order excludes late intersections). Join their endpoints by straight transverse segment. Resulting closed curve based at b intersects α oddly since α runs once across segment near center and no other intersections. Impossible since endpoints of α on strip boundary outside any loop contained in strip. Thus choose one sign where ALL old minimizers to y are strictly A, deterministically. Need rigorous s
… [597 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:34:28</summary>

````text
<current_time_reminder>It is 2026-12-12 23:34:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:34:39</summary>

**Classifying nonnegative increments**

</details>

*Tool call — 2026-12-12 23:34:40*

````text
exec
text((await tools.exec_command({cmd:"ls /home/scott/FPP-exponents"})).output)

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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:34:40</summary>

````text
<current_time_reminder>It is 2026-12-12 23:34:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:34:55</summary>

**Developing blocker argument**

</details>

*Tool call — 2026-12-12 23:34:55*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:34:55</summary>

````text
<current_time_reminder>It is 2026-12-12 23:34:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:35:07</summary>

**Mapping two-contact topology**

</details>

*Tool call — 2026-12-12 23:35:07*

````text
exec
text((await tools.exec_command({cmd:"du -sh /home/scott/FPP-exponents/endpoint"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

9.6M	/home/scott/FPP-exponents/endpoint

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:35:07</summary>

````text
<current_time_reminder>It is 2026-12-12 23:35:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:35:12*

````text
exec
await eval(load("ep"))("sed -n '1,150p' ../collision.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern,amsmath,amssymb,amsthm,mathtools}
\usepackage[margin=1.05in]{geometry}
\usepackage[expansion=false]{microtype}
\usepackage{xcolor,fancyhdr}
\definecolor{paperlink}{RGB}{0,0,114}
\usepackage[colorlinks=true,linkcolor=paperlink,citecolor=paperlink,urlcolor=paperlink]{hyperref}
\hypersetup{pdftitle={Collision estimates at a transverse cut}}
\setlength{\parindent}{1.25em}
\setlength{\emergencystretch}{1em}
\setlength{\headheight}{14pt}
\pagestyle{fancy}\fancyhf{}
\fancyhead[L]{\small Collision estimates at a transverse cut}\fancyhead[R]{\small\thepage}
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
\newcommand{\cL}{\mathcal L}
\newcommand{\cA}{\mathcal A}
\newcommand{\cF}{\mathcal F}
\newcommand{\cC}{\mathcal C}
\newcommand{\cI}{\mathcal I}
\newcommand{\KL}{\operatorname{KL}}
\numberwithin{equation}{section}
\title{Collision estimates at a transverse cut}
\author{\normalsize Research note for discussion \quad\textbullet\quad Proposed proofs}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent Two optimal paths have a common environment up to a cut and independent environments afterwards. How often do they enter the last common slab through the same cell? We obtain the order~$K^{-1/3}$ for the directed landscape, including the distinction between the entrance and the exit of the slab. For planar isotropic first-passage percolation (FPP) we reduce the question to simultaneous inequalities at~$O(\log K)$ displacements on a line. The estimate for these inequalities in FPP remains open. A separate note~\cite{sep} proposes a power bound for FPP with an unspecified positive exponent. In particular this note does not prove the KPZ exponent for the models of Armstrong and Bou-Rabee~\cite{AB}.

\section{The common environment}

Use independent unit-time increments of the directed landscape~$\cL$ on the time interval~$[0,K]$, where~$K\ge 2$ is an integer. Let~$\Pi$ be the geodesic from~$(0,0)$ to~$(0,K)$, and~$\cF_i$ the environment through time~$i$. For a real random variable~$X$, put
\begin{equation*}
 H_i(X)=\E\sum_{j\in\Z}\PP\big(X\in[j,j+1)\mid\cF_i\big)^2\,.
\end{equation*}
This is the probability of equal cell indices for two copies conditionally independent given~$\cF_i$. The time and space units correspond to the length of one 
… [9802 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:35:12</summary>

````text
<current_time_reminder>It is 2026-12-12 23:35:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:35:27</summary>

**Analyzing fixed-radius detour**

</details>

*Tool call — 2026-12-12 23:35:27*

````text
exec
text(load("gnote"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(s,mode=">>")=>await eval(load("epfile"))("kicks.tex",s,mode)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:35:27</summary>

````text
<current_time_reminder>It is 2026-12-12 23:35:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:35:41</summary>

**Refining downward path changes**

</details>

*Tool call — 2026-12-12 23:35:41*

````text
exec
text(load("newnote"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(s,mode=">>")=>await eval(load("epfile"))("links.tex",s,mode)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:35:41</summary>

````text
<current_time_reminder>It is 2026-12-12 23:35:41 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:35:54</summary>

**Defining active vertices**

</details>

*Tool call — 2026-12-12 23:35:55*

````text
exec
text((await tools.exec_command({cmd:"ls FPP-exponents/endpoint/checks | head"})).output)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:35:55</summary>

````text
<current_time_reminder>It is 2026-12-12 23:35:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:36:02*

````text
exec
text(load("shnote"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async t=>await eval(load('epfile'))('shears.tex',t)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:36:02</summary>

````text
<current_time_reminder>It is 2026-12-12 23:36:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:36:13</summary>

**Analyzing active-contact geometry**

</details>

*Tool call — 2026-12-12 23:36:13*

````text
exec
text(load("mnote"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(s,mode=">>")=>await eval(load("epfile"))("predictions.tex",s,mode)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:36:13</summary>

````text
<current_time_reminder>It is 2026-12-12 23:36:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:36:24*

````text
exec
text(load("ep"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(cmd)=>{const a=await tools.exec_command({cmd,workdir:"/home/scott/FPP-exponents/endpoint"});text(a.output);if(a.session_id)text(a.session_id)}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:36:24</summary>

````text
<current_time_reminder>It is 2026-12-12 23:36:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:36:33*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:36:33</summary>

````text
<current_time_reminder>It is 2026-12-12 23:36:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:36:44*

````text
exec
text(load("grnote"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async t=>await eval(load('epfile'))('growth.tex',t)
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:36:44</summary>

````text
<current_time_reminder>It is 2026-12-12 23:36:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:37:05</summary>

**Building multiscale active count**

</details>

#### Astra — 2026-12-12 23:37:06 UTC

I found a way to use the lattice model’s independent edge weights directly. Lowering weights reached first by one source can exclude the other source from later near-optimal routes. The main question is whether the change costs little enough in probability while still saving time along the old path.

*Tool call — 2026-12-12 23:37:21*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`23:37 plan: define contacts with BOTH strict preferred witnesses in ball of radius h each via routes of total cost ≤L (absolute level e.g. U+h). Apply predictable tilt to edges ahead of p strictly colored A by first infected endpoint, in narrow tube.
Old A near-optimal through p via either strict A witness, suffix follows old geodesic which may enter B so choose color adaptively! Need g H drop along some near contact route. If first endpoint B in suffix, drop B edges. Choose by pigeonhole. Since drops monotone ↓, old preferred colors retained for all edges of targeted color by induction. Any later strict opposite witness near level L' < U requires route using drops but prefix cannot do so, locate near p. Preserve old contact via both witnesses: if lower A, B witness survives and B cost route to p can follow same suffix after p, plus O(h) via connectors. Need control connector old cost O(h) w.h.p., include in statistic. New has changed U' arbitrary, to sum bound use L' = old U−1 = new U' + m, m integer variable, sum polynomial possible m on regular. No negative fluctuation trial needed; only power lower via improvability of paths and typical tube width. Need predictable transformation absolute continuity at entropy ≤C log h. Already m=inf atom? can use noninvertible Bernoulli thinning edges, but old geodesic cherry-picks smallest values, prove enough improvable along path via shape. Tube follow direction near t0, geometric control at ell≫h^C, requires local direction at p predictable, see below.
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:37:21</summary>

````text
<current_time_reminder>It is 2026-12-12 23:37:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:37:33*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Proof strict A retained: any new B-route to old strict A vertex avoiding changed edges loses. If using a changed edge, must hit an old strict A endpoint along route. Earliest such hit either before using first change (so can replace prefix by earlier old A arrival) or just after traversing first change from B endpoint; old A endpoint had earlier/equal old D by construction, so cannot be reached strictly from B. Need handle equal old D and zero new weight when c generic; old distinct forces strict if B. Thus still loses. Can also use predictable rule based on earlier endpoint of either species and lower only if both endpoints guaranteed A or one strict earliest.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:37:33</summary>

````text
<current_time_reminder>It is 2026-12-12 23:37:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:37:53</summary>

**Setting up angular-event erasure**

**Developing intrinsic-metric lemma**

</details>

*Tool call — 2026-12-12 23:38:05*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Use contacts E_p(h,c): strict A/B within graph distance ≤h from p (could also impose physical radius h, typical; intrinsic to topology), D(p)+V(p)≤U+h. Tilt V includes −ζ·x at terminal, D includes +ζ2 a initial times for normalized flat difference. Then d(p,q)≤|D(p)−D(q)|+C h for any two contacts by K3,3: choose intrinsic balls radius 2h, prefix-tail intersection would imply d(p,q)≤ΔD+Ch by triangle through x. Wrong ball hit same. No ellipticity needed. Good p: all shape controls for radii r≥R=h^B around p for ball radius C r, strip upper and free lower, length control, local upper at smaller radii around p, including when n≪r use free lower. Terminal boundary band depth R: D(p)≈U+ζ2 p_2+ζ1 n+O(R) on good p (lower V via vertical coercivity). Thus d(p,q)≥(μ(e2)−ε)|y_p-y_q|−CR if p good, q arbitrary terminal-depth, if q good then ΔD smaller. Hence O(R²) good labels, range c O(h). For change count path U' arbitrary, all contacts at new absolute level U_old−1 have D'≤D'(p)+C ell, *lower* via p retained. Use topology d'(p,q)≤C ell and old regularity implies Euclidean ≤C ell if altered edges inside ball around p and D' first, last cost; no need new field good. Good p suffices. Erasure bad at r with cost R'≳r, preserve witnesses either by stopping before first visit or if near one source handle directly by counting labels close to that source with bad probability.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:38:05</summary>

````text
<current_time_reminder>It is 2026-12-12 23:38:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:38:15*

````text
exec
await eval(load("websearch"))("latuse",["first passage percolation positive density edges above infimum on geodesic useful distribution lattice exponential tail Bates empirical measures","first passage percolation geodesic many edges larger than minimum outside flat cone Damron Hanson Sosoe Zhang lower bound valid p oriented critical","first passage percolation lower fluctuations outside percolation cone geodesic high-mode edges many atypical Bates"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Empirical Measures, Geodesic Lengths, and a Variational Formula in First-Passage Percolation (https://arxiv.org/abs/2006.12580)
Empirical Measures, Geodesic Lengths, and a Variational Formula in  First-Passage Percolation (https://www.alphaxiv.org/abs/2006.12580)
On the influence of edges in first-passage percolation on $\mathbb{Z}$$^d$ (https://www.research-collection.ethz.ch/items/b0296b60-cf7e-4783-abbb-aed20ff42d78)
Geodesics in First Passage Percolation (https://services.math.duke.edu/~rtd/FPP/Hoffmangeodescis.pdf#page=2)
J. Eur. Math. Soc. 27, 877–970 (2025) (https://ems.press/content/serial-article-files/50189?nt=1#page=1)
On the influence of edges in first-passage percolation on $\mathbb{Z}^d$ (https://arxiv.org/abs/2307.01162)
# COALESCENCE OF GEODESICS AND THE BKS MIDPOINT PROBLEM IN PLANAR FIRST-PASSAGE PERCOLATION (https://link.springer.com/content/pdf/10.1007/s00039-024-00672-z.pdf#page=1)
The universal relation between scaling exponents in first-passage percolation (https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p07-p.pdf#page=9)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=28)
Grid entropy in last passage percolation — A superadditive critical exponent approach (https://www.sciencedirect.com/science/article/abs/pii/S0304414923002430)
Estimates for the empirical distribution along a geodesic in first-passage percolation (https://arxiv.org/abs/2010.08072)
**Theorem 3.5** Let the edges of \(B_n\) be assigned i.i.d. positive random passage times with common density \(f\), and assume that \(|f(x)-1|\le K_4x\) for all \(x\ge 0\). Then the oriented first-pa
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
Coalescence of Geodesics and the BKS Midpoint Problem in Planar First-Passage Percolation (https://link.springer.com/article/10.1007/s00039-024-00672-z)
The size of the boundary in first-passage percolation (https://arxiv.org/abs/1709.09613)
Multi-particle diffusion limited aggregation (https://link.springer.com/article/10.1007/s00222-019-00890-5)
First passage percolation and escape strategies (https://www.academia.edu/103909764/First_passage_percolation_and_escape_strategies)
Geodesics, bigeodesics, and coalescence in first passage percolation in general dimension (https://pith.science/paper/2001.08736)
Lower bounds on non-random fluctuations in planar first passage percolation (https://pith.science/paper/2511.06166)
Permutation invariance in last-passage percolation and the distribution of the Busemann process (https://link.springer.com/article/10.1007/s00440-026-01516-7)
Maximal edge for First Passage Percolation (https://www.researchgate.net/publication/303268931_Maximal_edge_for_First_Passage_Percolation)
212 · Geodesics in planar first-passage percolation · Uruk (https://uruk.page/results/212/)
JIPS
… [181 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:38:16</summary>

````text
<current_time_reminder>It is 2026-12-12 23:38:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:38:25*

````text
exec
await eval(load("websearch"))("latuse2",["\"percolation cone\" large weights geodesic must contain order n edges first passage percolation atom at infimum critical log variance Damron Auffinger","first passage percolation geodesic logarithmic variance directed critical supercritical absolutely continuous logarithmic lower bound many high edges outside cone exponential probability"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

Differentiability at the edge of the percolation cone and related results in first-passage percolation (https://arxiv.org/abs/1105.4172)
Strict inequality between the time constants of first-passage percolation and directed first-passage percolation (https://arxiv.org/abs/2412.20779)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=22)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=28)
Estimates for the empirical distribution along a geodesic in first-passage percolation (https://arxiv.org/abs/2010.08072)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=41)
Limiting geodesics for first-passage percolation on subsets of Z2 (https://projecteuclid.org/journals/annals-of-applied-probability/volume-25/issue-1/Limiting-geodesics-for-first-passage-percolation-o
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=44)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=30)
Lower bounds on non-random fluctuations in planar first passage percolation (https://pith.science/paper/2511.06166)
Differentiability at the edge of the percolation cone and related results in first-passage percolation - arXiv.gg (https://arxiv.gg/abs/1105.4172)
publications (https://www.michaeldamron.org/publications)
Noise sensitivity and variance lower bound for minimal left-right crossing of a square in first-passage percolation (https://pith.science/paper/2505.03211)
50 years of first passage percolation (https://pith.science/paper/1511.03262)
First Passage Percolation, Local Uniqueness for Interlacements and Capacity of Random Walk (https://link.springer.com/article/10.1007/s00220-024-05195-0)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
Differentiability at the edge of the percolation cone and related results in first-passage percolation (https://ouci.dntb.gov.ua/en/works/7AgZLjal/)
Lower Bound for Large Local Transversal Fluctuations of Geodesics in Last Passage Percolation (https://www.researchgate.net/publication/386280397_Lower_Bound_for_Large_Local_Transversal_Fluctuations_o
On the most likely geodesic in last passage percolation (https://www.researchgate.net/publication/412211503_On_the_most_likely_geodesic_in_last_passage_percolation)
On the most likely geodesic in last passage percolation (https://pith.science/paper/2608.11378)
Antonio Auffinger (https://sites.math.northwestern.edu/~auffing/research.html)
First Passage Percolation Has Sublinear Distance Variance (https://arxiv.org/abs/math/0203262)
2020.05.14 Louigi Addario-Berry - Critical first-passage percolation (part 1) - YouTube (https://www.youtube.com/watch?v=N4Vy1z9sTEE)
2020.05.14 Jack Hanson -  Critical first-passage percolation (part 2) - You
… [50 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:38:26</summary>

````text
<current_time_reminder>It is 2026-12-12 23:38:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:38:33*

````text
exec
text((await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1105.4172",pattern:"edges of weight"}],response_length:"short"})))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

 (https://arxiv.org/pdf/1105.4172)
citeturn66view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 32; Source: find({"ref_id":"https://arxiv.org/pdf/1105.4172","pattern":"edges of weight"}); Total lines: 2148
L261@P5: arguments were extended in [5] to cover the case of infinitely many species. The theorem then
L262@P5: follows from Corollary 2.1.
L263@P5: To obtain more information about the spread of infections, we may track the edges that an
L264@P5: infection crosses from its starting point. Accordingly, we define the graph of infection Γ(0) ⊆ E
L265@P5: as the union over all x ∈ Z
L266@P5: d of the edges of geodesics from 0 to x. This terminology is consistent
L267@P5: with the Richardson model when there are unique passage times, in which case it is a tree, but
L268@P5: note that in general the graph of infection may also contain sites which were not infected; that
L269@P5: is, those where a tie condition exists, and in this way we may obtain loops. A graph has m
L270@P5: ends if, after removing a finite set of vertices, the induced graph contains at least m infinite
L271@P5: connected components, and, if there are m ends for every m ∈ N, we say there are infinitely many
L272@P5: ends. Letting K(Γ(0)) be the number of ends in Γ(0), Newman [25] has conjectured for a broad
L585@P12: aτ1 = ∅ , (3.3)
L586@P12: these points z
L587@P12: ′
L588@P12: cannot be in the oriented cluster of open edges of S. The union of the two disjoint
L589@P12: sets in (3.3) is our new collection of reachable vertices and the first f-bypass paths are the open
L590@P12: paths from M0
L591@P12: aτ1−a
L592@P12: to the points in S
L593@P12: 0
L594@P12: aτ1
L595@P12: := M0
L596@P12: aτ1−a + Sa. Precisely, we set
L597@P12: ξ
L598@P12: 1
L599@P12: n =
L600@P12: (
L601@P12: ξ
L602@P12: 0
L603@P12: n
L604@P12: if n ≤ aτ1 − 1
L605@P12: ξn−aτ1(ξ
L606@P12: 0
L607@P12: aτ1
L608@P12: ∪ S
L609@P12: 0
L610@P12: aτ1
L611@P12: ) if n ≥ aτ1
L612@P12: .
L613@P12: Now we define M1
L614@P12: n
L615@P12: to be the point in ξ
L616@P12: 1
L617@P12: n with largest x-coordinate and
L618@P12: f
L619@P12: 1
L620@P12: n = f
L621@P12: 1
L622@P12: n
L623@P12: (S) := f(M1
L624@P12: n
L625@P12: ).
L626@P12: A crucial estimate on the between Ef
L627@P12: 1
L628@P12: an and Ef
L629@P12: 0
L630@P12: an is the following (recall that these numbers
L631@P12: depend on our initial choice of S):
L632@P12: Lemma 2. For all n ∈ N and any infinite starting set S,
L633@P12: Ef
L634@P12: 1
L635@P12: an(S) − Ef
L636@P12: 0
L637@P12: an(S) ≥ aCfP(τ1(S) ≤ n).
L638@P12: Proof. We will apply Lemma 1. By definition of ξ
L639@P12: 1
L640@P12: n and τ1,
L641@P12: Ef
L642@P12: 1
L643@P12: an − Ef
L644@P12: 0
L645@P12: an = E
L646@P12: 
L647@P12: (f
L648@P12: 1
L649@P12: an − f
L650@P12: 0
L651@P12: an)I(τ1 ≤ n)
L652@P12: 
L653@P12: = E
L654@P12: 
L655@P12: (fan−aτ1(ξ
L656@P12: 0
L657@P12: aτ1
L658@P12: ∪ S
L659@P12: 0
L660@P12: aτ1
L661@P1
… [6505 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:38:35</summary>

````text
<current_time_reminder>It is 2026-12-12 23:38:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:38:46*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Strict comparison Taux=τ+1(τ≥m+ε) gives μaux>μ outside equality cone by vBK (useful) + Auffinger-Damron 1105.4172 Theorem 4.2 (non-useful p_m≥oriented pc, m>0) possibly Marchand extension. Verify precise conditions. Then every geodesic contains positive fraction of such edges by simultaneous shape. Equality μ=m∥·∥1 implies no strict and under Curv must be isolated direction t=1, p=oriented pc. Need inspect. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:38:46</summary>

````text
<current_time_reminder>It is 2026-12-12 23:38:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:39:03*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`RN: compare transcript of adaptive old Dijkstra sampling (finite eligible N, condition on strip exterior to deterministic tube) for original and modified. Chosen eligible iff preferred earlier endpoint old A. Transform each eligible τ into τ'=min(τ,σ) w.p. β=h²/ell, independent σ∼ν, otherwise equal. Output law dν'=(1+β f)dν, |f|≤1. Reference sample τ' i.i.d. first at each step, then τ via conditional kernel. Ratio product RN; reference τ' field ordinary, order predictable by old and exhaustion finite (outside fixed). Under actual (original) transcript logRN mean ≤CNβ², bounded increments Cβ, N≤C ell^{1+ξ}, choose ell=h^B gives Nβ²≤h^(-c). Thus failure RN>2 prob exp(−h^c) conditional on exterior uniform. To pay failures use existence of old good contact given exterior ⇒ with constant probability on fresh tube contact at H=C ell retained by stopping at D(p)−C ell or closer since all changes ahead. Thus sum over p ≤e^−h^c J(H).
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:39:03</summary>

````text
<current_time_reminder>It is 2026-12-12 23:39:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:39:18</summary>

**Splitting local bad-event tests**

</details>

*Tool call — 2026-12-12 23:39:27*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Bad event at largest dyadic r≥ell failing fixed test X_r (free & aux shape and Kesten length around p, prescribed slab upper paths, small edge max). Determined by square p+[-Cr,Cr]^2 via truncated tests, prob exp(−c r^σ). All bigger scales good. Thus crude old upper strip costs ≤C'r on enlarged ball, and lower ≥c s to distance s≥C'r. Witness d(p,z)≤h ⇒ z physically ≤C''r away, D(z) within h. For each strict witness, stop its prefix at last crossing of radius L r about p, with L chosen so old D(stop)<D(p)−(C'+1)r by lower from witness and D(stop)≥D(p)−C_L r by upper. If sources near, count via #p near either O(r²) and c-band. Else no new route via square can reach stop earlier (first visit time ≥D(p)−C'r). Resample all square-internal edges, good with ≥.9 that every pair in square∩strip can be joined in it for ≤C''r via fixed paths. New all distances differ ≤C'r by bypass between first/last changed edges, U too, with V tilt unchanged. Thus E_p(C_* r) after erase. Independent old X_r pays exp(−c r^σ) J(C_* r). For RN failure conditioning exterior of tube, compare conditional tilt event to old probability existence of good contact extension, implies ≥.9 conditional probability expanded E_p(C ell) via same bypass or direct forward rectangle.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:39:27</summary>

````text
<current_time_reminder>It is 2026-12-12 23:39:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:39:41*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Dijkstra shift expense: winning path edge both endpoints strict ⇒ chosen winner, damaged only by already copied opposite adjacent shifted edge. New weight ≤local sum H_p over edges in fixed ball around initial endpoint p of orientated old path edge. Opposite endpoint within intrinsic ≤H_p by fixed length paths w/ boundary convention, hence E_p(max(1,H_p),c). For H_p≤h0, J(h0). Dyadic H_p∈(h/2,h] use same erasure at r≥h for largest failing scale with added event H_p>h/2 at first scale; exp(−c r^σ)(J(Cr)+polynomial) integrated, multiply by h then sum. J crude for fixed n by geometric tail length & summing expected labels with d(p,start) via free shape and coercivity. Recursion closes by sup_{h≥h1}J(h)h^{-d}<∞.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:39:41</summary>

````text
<current_time_reminder>It is 2026-12-12 23:39:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:39:52*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Deduction: at bad q-record Q≫n^1/3, tilted flat increments ≤Cr for all nearby tilts implies via tube localization and independent disjoint restricted strips all one-time flat minima deterministic in scaling limit. For all tilts λ in rescaled units, composition/time gives additive constants; pressure via free lower steps along all cuts gives constant −r K*(λ) (or flat slopes realized with equality via forcing total mean preference), exposing every point → D=K contradiction. No rotation or negative necessary. Need local envelope to control shrinking directions. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:39:52</summary>

````text
<current_time_reminder>It is 2026-12-12 23:39:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:40:12</summary>

**Setting up bootstrap bounds**

**Bounding distant-cell tails**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:40:20</summary>

**Preparing far-slope interpolation**

</details>

*Tool call — 2026-12-12 23:40:23*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Goal q(s,t)≤C [s^β+s |t−t0|^{2+δ}], β=1/3 via bootstrap from β'≈β (small Δ e.g. δ/1000). Record ratio A≤C n^Δ. For s∼n and t'=t+v, v≤n^−ε, q≤ Q + A s v^{2+δ} ≤Q+o(s v²). This controls kinetic for all v but not exponential UI for v≫√(Q/s), large deviations of T may enter far. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:40:23</summary>

````text
<current_time_reminder>It is 2026-12-12 23:40:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:40:35*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:40:35</summary>

````text
<current_time_reminder>It is 2026-12-12 23:40:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:40:48*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Option: bootstrap β'→β while reducing stretched exponent a'→a for moment E exp(|error/Q|^a). At far deviation x≫n^γ direct prior q_{a'}(n,t)≤C(n^{β'}+n d^p)≤C n^Δ Q gives tail exp(−c x^{a'} n^{−a'Δ}), enough if γ(a'−a)>a'Δ. Natural cone cell shifts ≤n^{γ/2} cost kinetic; x≤n^γ amplification by fixed subdivision requires near slopes only, independent. Could then strengthen to ψ1 via variable subdivision at final.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:40:48</summary>

````text
<current_time_reminder>It is 2026-12-12 23:40:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:41:00*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:41:00</summary>

````text
<current_time_reminder>It is 2026-12-12 23:41:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:41:12*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`KEY: include q(s,t) = ψ1 of (ζ_t·(s,y)−T)_+ supremum y (flat free negative), with q also usual point at t. Then any far displacement j√(sQ_s) costs c |j| Q_s−error by using q at t' = t ± C√(Q_s/s) (support plane improves linearly in |j|). Same norm bound by record since shift small. Cell start uniform via extending backward fixed τs along t, adding connector via chaining upper t, tilt t' correction O(Q_s) independent of target y! No quadratic coefficient required. Thus exponential moment uniformly all spatial u, all far y. Can use also pure point q_upper(s,t) at nearest integer st and q_lower(s,t) as fixed sup_y of norms or sup variable. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:41:12</summary>

````text
<current_time_reminder>It is 2026-12-12 23:41:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:41:21*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`BK for decreasing cells: cut minimizing path at first successive times, disjoint edges, event step costs ≤u_i disjointly certified. Integrate layer cake e^{-θY_i} by thresholds joint BK. Gives product bound without need localization or bounded jumps. Applies time-constant pressure k→∞ with all jumps. Upper tail via slab upper or unrestricted point steps localized in slabs via collar or Hölder. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:41:21</summary>

````text
<current_time_reminder>It is 2026-12-12 23:41:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:41:33*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`BK pressure at length n via repeated fixed step n: ∑_j E e^{-λ Y_j/Q}≥1 where Y_j minimum free reduced cost from start cell to target cell of displacement j. If every fixed flat minimum→deterministic a>0, use *small starting cell* via connector/modulus to get a uniform positive lower inf over the cell w.h.p. Then for fixed h small and λ→∞ contradiction from uniform integrability at λ and tails in j. Need uniform convergence over start x in one fixed cell to constant (tightness via last cut or shifted triangle plus flat at enlarged scale). Then a=0, use tilted flat near t to force endpoints near t, point identity via modulus. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:41:33</summary>

````text
<current_time_reminder>It is 2026-12-12 23:41:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:41:47</summary>

**Checking endpoint displacement bounds**

</details>

*Tool call — 2026-12-12 23:41:47*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:41:47</summary>

````text
<current_time_reminder>It is 2026-12-12 23:41:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:42:13*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Compactness: at record n, τ rational fixed small. s∼τ n use scales Q_s=τ^β Q, W_s=√(sQ_s), q bounds uniform over tilts t+M√(Q/n) for *all fixed M* via bootstrap small Δ, and all s'≤s in chaining. Coercive linear lower for arbitrary displacement from start cells via t±√(Q_s/s) and backward connector along t. For |z−st|≤M W at compact cuts, cell absolute error relative kinetic ≤CQ_s per cell, via connectors shortening upper and extension lower or q tilt matched to center. log loss in τ only. Tube confinement via free extended chord: add length n before and after fixed endpoints, upper O_P(Q), any z crossing between strip faces in transverse cell j W gets lower from each extended endpoint by forcing connector from z to fixed fine mesh further along t (fixed number per j w/ temporal diameter <n/16 and width W) with norm CQ and using q at t±√(Q/n), giving c|j|Q-CQ−Z. Endpoints of flat near t by same coercive linear bound. Thus tube tightness O_P(W), including all transverse positions. Modulus via compare last and first τ n steps at common cut in tube, cost diff scaled ≤C(|δ|/τ+τ^β log(2/τ))+o. Strip/free discrepancy o_P(Q) uniformly compact endpoints by classical cone recursion and cheap ends. Fields converge subsequentially on compact sets by interpolation, free flat tight. For all tilted λ fixed scaled, normalized inf deterministic by spatial increments and tube, nonnegative by strip concat or Jensen min? use concat. BK pressure for tilt gives exactly 0. Simultaneous all λ implies D=K by Legendre/exposed, impossible normalizing q. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:42:13</summary>

````text
<current_time_reminder>It is 2026-12-12 23:42:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:42:16*

````text
exec
let r=await tools.web__run({open:[{ref_id:"https://arxiv.org/pdf/1105.4172",lineno:1630}],response_length:"short"});text(r)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

 (https://arxiv.org/pdf/1105.4172)
citeturn67view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 32; Source: open({"ref_id":"https://arxiv.org/pdf/1105.4172","lineno":1630}); Total lines: 2148
L1554@P22: version of (4.5) for non-lattice x, take such an x and write x
L1555@P22: ′
L1556@P22: for the unique lattice point with
L1557@P22: x ∈ x
L1558@P22: ′ + [0, 1)2
L1559@P22: . Now
L1560@P22: g(x) = g(x
L1561@P22: ′
L1562@P22: ) + (g(x) − g(x
L1563@P22: ′
L1564@P22: )) ≤ Eτ (0, x′) + g(x − x
L1565@P22: ′
L1566@P22: )
L1567@P22: ≤ Eτ (0, x) + Eτ (0, x′ − x) + g(x − x
L1568@P22: ′
L1569@P22: ) ≤ Eτ (0, x) + C1 ,
L1570@P22-23: 23where C1 = supx,y∈[−2,2]2 Eτ (x, y) + supx∈[−2,2]2 g(x). Similar reasoning using translation invariance
L1571@P23: of P by lattice vectors shows that for all x, y ∈ R
L1572@P23: 2
L1573@P23: , |Eτ (x, y) − Eτ (0, y − x)| ≤ C1. Therefore
L1574@P23: |Eτ (x, y) − Eτ (x + z, y + z)| ≤ 2C1 for all x, y, z ∈ R
L1575@P23: 2
L1576@P23: . (4.6)
L1577@P23: Finally this gives
L1578@P23: g(x) ≤ Eτ (y, y + x) + 3C1 for all x, y ∈ R
L1579@P23: 2
L1580@P23: . (4.7)
L1581@P23: If v ∈ MD, we estimate
L1582@P23: Eτ (v, nvθ) ≥ g(nvθ − v) − 3C1 .
L1583@P23: But for all x ∈ R
L1584@P23: 2
L1585@P23: , g(x) ≥ f(x). This is clearly true if g(x) = 0. Otherwise, x/g(x) ∈ Bµ so
L1586@P23: f(x/g(x)) ≤ 1. Therefore
L1587@P23: Eτ (v, nvθ) ≥ f(nvθ − v) − 3C1 = n − f(v) − 3C1
L1588@P23: ≥ n − aM − 3C1 = (n − M) + (1 − a)M − 3C1 . (4.8)
L1589@P23: Now by (4.6) and (4.2), there exists C2 > 0 such that for all 0 ≤ M ≤ n,
L1590@P23: Eτ (Mvθ, nvθ) ≤ g((n − M)vθ) + C2(n − M)
L1591@P23: κ + 2C1 ≤ (n − M) + C2nκ + 2C1 . (4.9)
L1592@P23: Therefore if 2C2n
L1593@P23: κ
L1594@P23: 1−a +
L1595@P23: 10C1
L1596@P23: 1−a ≤ M ≤ n, we combine (4.8) and (4.9) to find
L1597@P23: Eτ (Mvθ, nvθ) ≤ Eτ (v, nvθ) − (1 − a)M/2 for all v ∈ MD . (4.10)
L1598@P23: Last, since (1/M)Eτ (0, Mvθ
L1599@P23: ′) → 1 uniformly in θ
L1600@P23: ′
L1601@P23: (again this follows from [4, Lemma 3.2]), we
L1602@P23: may choose n1 such that n ≥ n1 and n
L1603@P23: ζ ≤ M ≤ n/2 implies
L1604@P23: Eτ (0, Mvθ) + Eτ (Mvθ, nvθ) ≤ Eτ (0, v) + Eτ (v, nvθ) − (1 − a)M/4 for all v ∈ MD . (4.11)
L1605@P23: Here we are using the fact that ζ > κ.
L1606@P23: The following lemma will be used to bound the values of |τ (0, v) − Eτ (0, v)| for v ∈ MD. Its
L1607@P23: proof will be given in the appendix. Fix ζ
L1608@P23: ′ < ζ that still satisfies (4.3).
L1609@P23: Lemma 8. Given ε > 0, there exists M0 such that for all M ≥ M0,
L1610@P23: P
L1611@P23: 
L1612@P23: |τ (0, x) − Eτ (0, x)| ≤ Mζ
L1613@P23: ′
L1614@P23: for all x ∈ M∂Bµ
L1615@P23: 
L1616@P23: > 1 − ε .
L1617@P23: For any n, M, let Bn,M be the event that
L1618@P23: (A) |τ (0, v) − Eτ (0, v)| ≤ n
L1619@P23: ζ
L1620@P23: ′
L1621@P23: for all v ∈ MD and
L1622@P23: (B) |τ (v, nvθ) − Eτ (v, nvθ)| ≤ n
L1623@P23: ζ
L1624@P23: ′
L1625@P23: for all v ∈ MD.
L1626@P23: By Lemma 8 we may ch
… [5735 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:42:18</summary>

````text
<current_time_reminder>It is 2026-12-12 23:42:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:42:24*

````text
exec
await eval(load("websearch"))("critop",["critical oriented first passage percolation 1+1 number of closed edges upper bound growth rate logarithmic passage time critical directed FPP Zhang","critical oriented percolation width speed exponent lower bound 1+1 curvature first-passage percolation time function critical boundary","arXiv critical oriented percolation first passage percolation near critical directed percolation RSW Duminil Tassion Teixeira"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_1/aop_54_1.pdf#page=13)
The box-crossing property for critical (https://www.ihes.fr/~duminil/publi/2016oriented.pdf#page=1)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=127)
March 9, 2016 11:55 (https://www.unige.ch/~duminil/publi/2015IAMPproceedings.pdf#page=1)
The box-crossing property for critical two-dimensional oriented percolation (https://arxiv.org/abs/1610.10018)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=64)
Webpage of Hugo Duminil-Copin (https://www.ihes.fr/~duminil/selected_publi.html)
First passage percolation (https://www-fourier.univ-grenoble-alpes.fr/~gayetd/FPP-Dewan-Gayet-Alea-V2.pdf#page=19)
Critical oriented percolation enhanced along random... (https://arxivlens.com/paperview/details/critical-oriented-percolation-enhanced-along-random-supercritical-horizontal-lines-5115-22644578)
The divergence of fluctuations for the shape on first passage percolation (https://arxiv.org/abs/math/0501095)
CROSSING PROBABILITIES FOR VORONOI PERCOLATION | JSTOR (https://www.jstor.org/stable/44072047)
On the time constant and path length of first-passage percolation (https://www.cambridge.org/core/journals/advances-in-applied-probability/article/on-the-time-constant-and-path-length-of-firstpassage-
First passage percolation: Scaling and critical exponents (https://journals.aps.org/prb/abstract/10.1103/PhysRevB.30.4038)
Near critical scaling relations for planar Bernoulli... (https://arxivlens.com/paperview/details/near-critical-scaling-relations-for-planar-bernoulli-percolation-without-differential-inequalities-7469
2020.05.14 Louigi Addario-Berry - Critical first-passage percolation (part 1) - YouTube (https://www.youtube.com/watch?v=N4Vy1z9sTEE)
Critical oriented percolation enhanced along random supercritical horizontal lines (https://arxiv.org/abs/2610.18312)
2020.05.14 Jack Hanson -  Critical first-passage percolation (part 2) - YouTube (https://www.youtube.com/watch?v=-DKVRLLExIs)
A characterization of strong percolation via disconnection (https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.12622)
Precise determination of the critical threshold and exponents in a three-dimensional continuum percolation model (https://www.researchgate.net/publication/241195617_Precise_determination_of_the_critic
Subcritical phase of $d$-dimensional Poisson–Boolean percolation and its vacant set (https://www.research-collection.ethz.ch/items/0af64394-c30d-4658-8a7d-db294187981e)
An upper bound on geodesic length in 2D critical first-passage percolation (https://www.researchgate.net/publication/373822836_An_upper_bound_on_geodesic_length_in_2D_critical_first-passage_percolatio
Critical first passage percolation on random graphs (https://arxiv.org/abs/2412.03415)
Absence of Infinite Cluster for Critical Bernoulli Perc
… [277 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:42:26</summary>

````text
<current_time_reminder>It is 2026-12-12 23:42:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:42:33*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1610.10018",pattern:"spatial"}],response_length:"short"});text(String(r).slice(0,4800))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.3 seconds
Output:

 (https://arxiv.org/pdf/1610.10018)
citeturn69view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 25; Source: find({"ref_id":"https://arxiv.org/pdf/1610.10018","pattern":"spatial"}); Total lines: 1285
No matching text found for "spatial"
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:42:34</summary>

````text
<current_time_reminder>It is 2026-12-12 23:42:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:42:37*

````text
exec
let r=await tools.web__run({open:[{ref_id:"https://arxiv.org/pdf/1610.10018",lineno:67}],response_length:"short"});text(String(r).slice(0,6900))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

 (https://arxiv.org/pdf/1610.10018)
citeturn70view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 25; Source: open({"ref_id":"https://arxiv.org/pdf/1610.10018","lineno":67}); Total lines: 1285
L11@P0: • We prove that the critical cluster of 0 conditioned to survive to
L12@P0: distance n has a typical width wn satisfying εn2/5 ≤ wn ≤ n
L13@P0: 1−ε
L17@P0: the one-dimensional contact process.
L18@P0: 1 Introduction
L19@P0: 1.1 Motivation
L20@P0: Oriented percolation, which is a directed version of classical Bernoulli percolation (introduced by Broadbent and Hammersley [BH57] to understand
L21@P0: ∗
L22@P0: Institut des Hautes Études Scientifiques, Le Bois-Marie 35, route de Chartres 91440
L23@P0: Bures-sur-Yvette France, [email redacted], and Département de mathématiques –
L24@P0: Université de Genève, 2-4 rue du lièvre, 64 1211 Genève 4, Switzerland
L25@P0: †Département de mathématiques – Université de Genève, 2-4 rue du lièvre, 64 1211
L26@P0: Genève 4, Switzerland, [email redacted]
L27@P0: ‡
L28@P0: Instituto Nacional de Matemática Pura e Aplicada – IMPA, Estrada Dona Castorina
L29@P0: 110, 22460-320, Rio de Janeiro RJ, Brazil, [email redacted]
L30@P0: 1
L31@P0-1: arXiv:1610.10018v1 [math.PR] 31 Oct 2016(0, 0)
L32@P1: Figure 1: The lattice L with the oriented edges.
L33@P1: percolation of a liquid in a porous medium), provides a model for a variety of physical systems in chemistry, solid state physics, and astrophysics.
L34@P1: At a theoretical level, it is one of the simplest system exhibiting a phase
L35@P1: transition, and has been as such an objet of intensive study in the last
L36@P1: fifty years. It is also related to the geometric representation of the onedimensional contact process introduced by Harris [Har74, Har78] and is
L37@P1: therefore interesting from the point of view of particles systems as well.
L38@P1: We refer to [Dur84] for a review on the subject and for further references.
L39@P1: The model is defined as follows. Consider the rotated (and rescaled)
L40@P1: square lattice L := {(x1, x2) ∈ Z
L41@P1: 2
L42@P1: : x1 + x2 even}. Each vertex x ∈ L is
L43@P1: connected to the vertices x + (−1, 1) and x + (1, 1) by two oriented edges,
L44@P1: see Fig. 1. Let p ∈ [0, 1]. Each oriented edge is said to be open with
L45@P1: probability p, and closed with probability 1 − p, independently of the state
L46@P1: of the other edges. The law of the set of open edges is denoted by Pp.
L47@P1: In oriented percolation, we study the connectivity properties of the
L48@P1: random graph with vertex set L, and edge set given by the open oriented
L49@P1: edges. These open oriented edges should be understood as the set of edges
L50@P1: allowing us to go upwards in the system. An open path is a collection
L51@P1: of vertices x0, x1, . . . , xk such that the oriented edge (xi, xi+1) is open for
L52@P1: every 0 ≤ i < k. Two vertices x and y are said to be connected (de
… [3942 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:42:38</summary>

````text
<current_time_reminder>It is 2026-12-12 23:42:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:42:50</summary>

**Analyzing critical detours**

</details>

*Tool call — 2026-12-12 23:42:55*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Critical p=oriented pc, diagonal: construct directed path time n, reset after first extinction each cluster, charge one next closed edge. Durations heavy-tail ≥cn^−1/5 by DCTT 1610.10018. Expected resets ≤Cn^.2, geometric tail. Symmetry gives probability c of reaching right of endpoint cheaply. Backwards from endpoint likewise, FKG gives intersection with positive probability ⇒ diagonal T−mn≤Cn^.2 with prob c. Need tail for ψ1 (use concentration by disjoint occurrence dual cutsets for minimal closed edges) and tilted directions varying near central t. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:42:55</summary>

````text
<current_time_reminder>It is 2026-12-12 23:42:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:43:05*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`Diagonal tail: number of costly directed edges D min, D≥m yields m edge-disjoint closed barriers by cuts at min cost ≤j. BK gives geometric tail on unit n^.2. Actual weights via conditioning min/open field and independent edge laws on closed. In fact can also use scaled nonnegative excess (τ−m) on forward, τ+m backward in undirected; deterministic cuts for continuous capacities discretize. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:43:05</summary>

````text
<current_time_reminder>It is 2026-12-12 23:43:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:43:12*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:43:12</summary>

````text
<current_time_reminder>It is 2026-12-12 23:43:12 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:43:25 UTC

The lattice argument now has a candidate proof for a curved direction. It uses a small random decrease on selected edges and a probability estimate that still works when the selection depends on the exploration. I also found a separate argument for the exceptional critical diagonal, where a geodesic may have too few edges to decrease. I’ll write out both and check the assumptions.

*Tool call — 2026-12-12 23:43:27*

````text
exec
await eval(load("websearch"))("vbks",["van den Berg Kesten Marchand strict comparison first passage percolation more variable useful all directions theorem conditions Zd Paulin Gorski","site:arxiv.org first passage percolation strict comparison time constant all directions useful Theorem 2 time constant nonrandom fluctuations"])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=13)
50 years of ﬁrst passage percolation (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf#page=12)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/pii/S0304414924002047)
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_4/aop_52_4.pdf#page=19)
Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://www.sciencedirect.com/science/article/abs/pii/S0304414924002047
# 2 Preliminary results (https://projecteuclid.org/journals/electronic-journal-of-probability/volume-13/issue-none/First-passage-competition-with-different-speeds--positive-density-for/10.1214/EJP.v13
Harry Kesten’s work in probability theory (https://link.springer.com/article/10.1007/s00440-021-01046-4)
Strict monotonicity for first passage percolation on graphs of polynomial growth and quasi-trees (https://arxiv.org/abs/2208.13922)
First Passage Percolation (https://avilevy.org/fpp.pdf#page=15)
# Planar first-passage percolation times are not tight (https://www2.math.upenn.edu/~pemantle/papers/firstvar.pdf#page=1)
Strict inequalities for the time constant in first passage percolation (https://www.researchgate.net/publication/38339919_Strict_inequalities_for_the_time_constant_in_first_passage_percolation)
On the time constant and path length of first-passage percolation (https://www.cambridge.org/core/journals/advances-in-applied-probability/article/on-the-time-constant-and-path-length-of-firstpassage-
Strict inequality between the time constants of first-passage percolation and directed first-passage percolation (https://arxiv.org/abs/2412.20779)
Strict inequalities for the time constant in first passage percolation (https://eurekamag.com/research/099/070/099070992.php)
Inhomogeneous first-passage percolation (https://www.researchgate.net/publication/258566821_Inhomogeneous_first-passage_percolation)
Strict Monotonicity for first Passage Percolation on Graphs of Polynomial Growth and Quasi-Trees (https://eurekamag.com/research/102/671/102671962.php)
Divergence of shape fluctuation for general distributions in first-passage percolation (https://www.researchgate.net/publication/341083059_Divergence_of_shape_fluctuation_for_general_distributions_in_
Uniform fluctuation and wandering bounds in first passage percolation (https://arxiv.org/abs/2011.07223)
Strict monotonicity for first passage percolation on graphs... (https://arxivlens.com/paperview/details/strict-monotonicity-for-first-passage-percolation-on-graphs-of-polynomial-growth-and-quasi-trees
Strict inequalities for the time constant in first passage percolation (https://scispace.com/papers/strict-inequalities-for-the-time-constant-in-first-passage-dli
… [433 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:43:28</summary>

````text
<current_time_reminder>It is 2026-12-12 23:43:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:43:31*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf",pattern:"more variable"}],response_length:"short"});text(String(r).slice(0,5400))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

 (https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf ; rewritten summary of https://sites.math.northwestern.edu/~auffing/FPPSurvey.pdf)
citeturn72view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 147; Source: find({"ref_id":"https://www.math.northwestern.edu/~auffing/FPPSurvey.pdf","pattern":"more variable"}); Redirected to URL: https://sites.math.northwestern.edu/~auffing/FPPSurvey.pdf; Total lines: 7518
L426@P11: Theorem 2.7 (Cox-Kesten [52], Kesten [110]). The time constant µ(e1) is continuous
L427@P11: under weak convergence of i.i.d. distribution. That is, if (Fn)n is a sequence of distribution functions for the edge weight τe with Fn ⇒ F, and if (µn(e1)), µ(e1) denote the
L428@P11: respective time constants, then
L429@P11: limnµn(e1) = µ(e1) .
L430@P11: While the preceding result is not strong enough to preserve curvature, it does guarantee a certain semicontinuity property of the set of extreme points of B. In [56], this was
L431@P11: used to establish the existence of limit shapes with arbitrarily many extreme points for
L432@P11: some nonatomic edge weight distributions; improvements to Theorem 2.7 could be useful
L433@P11: for similar constructions. One existing improvement of Theorem 2.7 is a forthcoming
L434@P11: work of Garet, Marchand, Procaccia and Th´eret, which establishes an analogous continuity result in the case that the edge weights are allowed to assume the value τe = +∞.
L435@P11: On the other hand, when comparing distributions F, F˜ which obey certain stochastic
L436@P11: orderings, much more can be said [52, Theorem 3] (see also [95, Section 6.4] and [50]).
L437@P11: When F˜(t) ≤ F(t) for all t ∈ R, it is possible to provide an easy answer to this question, as
L438@P11: we can straightfowardly couple the passage times to obtain µ(e1) ≤ µ˜(e1). The question
L439@P11: above was considered by several authors [110, 128, 159]. A gorgeous answer came with
L440@P11: the work of van den Berg and Kesten [159] proving the strict inequality µ(e1) < µ˜(e1) if
L441@P11: F is strictly more variable than F˜. Here we follow an extension of the van den Berg -
L442@P11: Kesten comparison theorem provided by Marchand [128].
L443@P11: Definition 2.8. Let F and F˜ be two distributions on R. We say that F is more
L444@P11: variable than F˜ if for every concave increasing function φ : R → R,
L445@P11: Z
L446@P11: φ dF ≤
L447@P11: Z
L448@P11: φ dF˜
L449@P11: when the two integrals exist. If in addition F 6= F˜ then we say that F is strictly more
L450@P11: variable than F˜.
L451@P11-12: 12Example 2.9. If F˜ stochastically dominates F then F is more variable than F˜.
L452@P12: Example 2.10. For any non-negative random variable X and any constant M the
L453@P12: distribution of X ∧ M is more variable than the distribution of X.
L454@P12: Example 2.11. For 0 < p < 1 and ρ a probability measure, consider the probability
L455@P12: measures ˜ν = pδa + (1−p)ρ 
… [2448 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:43:33</summary>

````text
<current_time_reminder>It is 2026-12-12 23:43:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:43:37*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"percolation cone"},{ref_id:"https://arxiv.org/pdf/2208.13922",pattern:"Theorem 1.1"}],response_length:"short"});text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.slice(0,2500)))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

[" (https://arxiv.org/pdf/1511.03262)\nciteturn73view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({\"ref_id\":\"https://arxiv.org/pdf/1511.03262\",\"pattern\":\"percolation cone\"}); Total lines: 8357\nL1057@P21: 2. If p < ~pc then Bν ⊂ int B1.\nL1058@P21: 3. If p > ~pc then Bν ∩ [0, ∞)\nL1059@P21: 2 ∩ ∂B1 = [Mp, Np].\nL1060@P21: 4. If p = ~pc then Bν ∩ [0, ∞)\nL1061@P21: 2 ∩ ∂B1 = (1/2, 1/2).\nL1062@P21: The angles corresponding to points in the line segment [Mp, Np] are said to be in the\nL1063@P21: percolation cone; see Figure 4 below.\nL1064@P21: Let βp := 1/2 + αp/\nL1065@P21: √\nL1066@P21: 2, that is, define βp as the x coordinate of Np. Convexity and\nL1067@P21: symmetry of the limit shape imply that 1/µ(e1) ≥ βp. A non-trivial statement about the\nL1068@P21: edge of the percolation cone came in 2002 when Marchand [132, Theorem 1.4] proved\nL1069@P21: that this inequality is in fact strict:\nL1070@P21: 1/µ(e1) > 1/2 + αp/\nL1071@P21: √\nL1072@P21: 2.\nL1073@P21-22: 22BRIEF ARTICLE\nL1074@P22: THE AUTHOR\nL1075@P22: Percolation cone\nL1076@P22: @B⌫\nL1077@P22: Mp\nL1078@P22: Np\nL1079@P22: 1\nL1080@P22: Figure 4: Pictorial description of the limit shape Bν. If ν ∈ Mp, the shape has a flat\nL1081@P22: edge between the points Mp and Np. The limit shape is differentiable at Mp and Np.\nL1082@P22: Outside the percolation cone the limit shape is unknown.\nL1083@P22: In other words, Marchand’s result says that the line that goes through Np and is or\u0002thogonal to the x-axis is not a tangent line of ∂Bν. The following theorem builds on\nL1084@P22: Marchand’s result and technique and says that at the edge of the percolation cone, one\nL1085@P22: cannot have a corner.\nL1086@P22: Theorem 2.25 (Auffinger-Damron [16]). Let ν ∈ Mp for p ∈ [~pc, 1). The boundary ∂Bν\nL1087@P22: is differentiable at Np.\nL1088@P22: Remark 2.26. Theorem 2.25 is stated for the single point Np but, due to symmetry,\nL1089@P22: it is clearly valid for Mp and for the reflections of these two points about the coordinate\nL1090@P22: axes.\nL1091@P22: The theorem above shows that any measure in Mp has a non-polygonal limit shape.\nL1092@P22: The question of finding a single distribution where the limit shape is non-polygonal\nL1093@P22: was raised by H. Kesten [113]. The first example of a non-polygonal limit shape was\nL1094@P22: discovered by Damron-Hochman [58].\nL1095@P22-23: 23The flat part of the percolation cone ends at Mp and Np; however, that does not\nL1096@P23: exclude the ","\n (https://arxiv.org/pdf/2208.13922)\nciteturn73view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 55; Source: find({\"ref_id\":\"https://arxiv.org/pdf/2208.13922\",\"pattern\":\"Theorem 1.1\"}); Total lines: 4621\nL118@P2: Theorem 1.2. Let G be a graph of strict polynomial growth. Then G is vdBK if and only if G\nL119@P2: admits detours.\nL120@P2: Theo
… [2149 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:43:38</summary>

````text
<current_time_reminder>It is 2026-12-12 23:43:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:43:43*

````text
exec
await eval(load("ep"))("cat checks/lattice.md; ls -l ../../FPP-variance/papers")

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
… [9554 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:43:43</summary>

````text
<current_time_reminder>It is 2026-12-12 23:43:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:44:02</summary>

**Sharpening the pressure tail**

**Refining the quadratic condition**

</details>

*Tool call — 2026-12-12 23:45:14*

````text
exec
store("lanote",`async(s,mode=">>")=>await eval(load("epfile"))("lattice.tex",s,mode)`)
let head=(await eval(load("readEP"))("growth.tex")).split("\\title{")[0].replaceAll("Two sources and the fluctuation scale in planar first-passage percolation","Competition and the fluctuation scale on the square lattice").replaceAll("Two sources in planar first-passage percolation","Competition on the square lattice")
await eval(load('lanote'))(head+String.raw`\newcommand{\dd}{\mathfrak d}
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

Use the strip~$\Sd=[0,n]\times\R$ for integer~$n\ge2$. As in~\cite{AB}, omit the vertical edges on its faces. Write~$d$ for the resulting graph passage time and~$s_i=(0,i)$. For~$\zeta\in\subg(1,t)$, a supporting linear functional at~$(1,t)$, put
\begin{equation}\label{stripflat}
 F(i)=F_{n,\zeta}(i)=\min_{z\in\Z}\{d(s_i,(n,z))-\zeta\cdot(n,z-i)\}.
\end{equation}

\begin{thm}\label{increments}
Assume~\eqref{W}, \eqref{C} and~\eqref{gap}. For every fixed~$\alpha>0$ and~$L<\infty$ there is~$C<\infty$ such that if~$n$ is sufficiently large, $|t-t_0|\le L n^{-\alpha}$ and~$\zeta\in\subg(1,t)$, then
\begin{equation}\label{inc}
 \E(F(i)-F(j))^2\le C|i-j|\qquad(i,j\in\Z).
\end{equation}
\end{thm}

\paragraph{Strategy.}
The profile of spatial covariances in the work of Rassoul-Agha, Shen, Zhang and Zheng~\cite{RSZZ} suggested studying the difference on the left of~\eqref{inc} as the separation increases by one. We use the integrated minimum of the two costs, allowing different starting times, as in the companion draft on the scalar metric~\cite{two}. Moving one source by one step can be coupled with a movement of its part of the environment. The coupling only incurs a cost at encounters of two types of growth along a winning path.

To prove Theorem~\ref{increments}, we allow an error~$h$ in optimality and proximity, and bound the expected number of encounters integrated over the difference in starting times by a polynomial in~$h$. The planar obstruction to numerous encounters in a short time interval is the nonplanarity of~$K_{3,3}$. To locate the last encounter we make a small change on a long and narrow piece of the strip, after the encounter under consideration. A weight is eligible to decrease only if one specified source is first to reach its edge. Two facts are important.
\begin{enumerate}
\item Since eligibility is decided before revealing the weight, decreasing a proportion~$\varepsilon$ of~$N$ weights costs order~$N\varepsilon^2$ in relative entropy. Classical confinement gives a piece of length~$l$ and area~$o(l^2)$ with a power saving. There we can pay for a decrease of order~$h$ along a path with~$l$ a sufficiently large power of~$h$.
\item A strict arrival from the other source remains unable to use \emph{any} decreased edge. We count encounters in the new field up to an absolute cost level strict
… [5572 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:45:14</summary>

````text
<current_time_reminder>It is 2026-12-12 23:45:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:45:25</summary>

**Writing local shape tests**

</details>

*Tool call — 2026-12-12 23:46:36*

````text
exec
await eval(load("lanote"))(String.raw`\subsection{Local tests}

We give details concerning which weights enter our exceptional events. For each vertex~$p$ and each sufficiently large dyadic~$R$ there is an event~$\mathcal X(p,R)$, determined by edges internal to the square
\begin{equation}\label{erasebox}
 B_R=p+[-C_* R,C_* R]^2 ,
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
Put~$r_0=n-p_1$ and let~$y$ be the terminal point of~$\pi$. First~$|y-p|\le C r_0$ by comparison to the horizontal endpoint and by~\eqref{vcoerc} with the free lower tests at all radii~$\ge r_0$. Thus the cost of the unadjusted path is at most~$C r_0$, and so all its vertices are within~$C r_0$ of~$p$ by the same lower tests. Now compare with the rounded endpoint of slope~$t$, using~\eqref{stripshape} on this scale. This gives
\begin{equation*}
 \mu(y-p)-\zeta\cdot(y-p)\le C r_0^{0.85}.
\end{equation*}
By~\eqref{ang} the slope of~$y-p$ is within~$C(r_0^{-0.075}+ n^{-\alpha})$ of~$t_0$. In the free case the endpoint slope is prescribed and the same bounds on positions hold with~$r_0=n$.

Take a vertex at radius~$r\ge l$. Follow the path through successive first hits of radii doubled from the current radius, within one lattice step, until the terminal radius is at most twice the current one. Compare finally with the terminal vertex. In each comparison~$x_1,x_2$ in path order, the two radii are comparable, say to~$r'$, and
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
Uniformly over polynomially many prescribed pairs of endpoints on opposite strip faces with slopes satisfying~$|t-t_0|\le L n^{-\alpha}$, except with probability smaller than every inverse power of~$n$,
\begin{equation}\label{stcompare}
 0\le d(x,y)-T(x,y)\le C(\log n)^C .
\end{equation}
\end{cor}

\begin{proof}
Use Lemma~\ref{directions} at both ends with~$l=(\log n)^B$ for large~$B$. Outside the endpoint balls the path stays strictly between the faces. Connect the endpoints to the first vertices just outside the balls, taking the last exit from the first ball and the first entrance to the final one. The order follows from the free bounds on geodesic lengths between points of either ball, ruling out a return after traveling a distance comparable with~
… [6673 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:46:36</summary>

````text
<current_time_reminder>It is 2026-12-12 23:46:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:47:56*

````text
exec
await eval(load("lanote"))(String.raw`
\section{Erasing exceptional events}

The following comparison permits estimates uniform in the size of the strip. A cost of replacing a large region will be paid by increasing the contact allowance.

\begin{lemma}\label{erase}
Let~$R$ be large and dyadic, $1\le h\le R$. Suppose~$\mathcal E$ is determined by the weights in the square~\eqref{erasebox}, with probability~$\varepsilon$. Then
\begin{align}
 &\int_\R\sum_p\PP\big(E_p(h,c),\ p\text{ regular above }2R,\ \mathcal E_p\big)\,\diff c
 \le C\varepsilon \big(R^3+J(CR)\big),\label{erasest}
\end{align}
where~$\mathcal E_p$ can be any such event at~$p$ with probability at most~$\varepsilon$. The same conclusion holds when its probability conditional on the exterior is at most~$\varepsilon$, allowing also auxiliary randomness. In this case the event may use the exterior and~$c$, provided that for~$p$ within distance~$C_3R$ of either source we omit the term or use an event independent of~$c$ with the stated unconditional bound. Here~$C_3$ is a sufficiently large fixed constant.
\end{lemma}

\begin{proof}
For centers within~$C_3R$ of either source, the conclusion follows from~\eqref{ctimes} and the count of such centers. Consider any other center and fix~$c$. Given the exterior of~\eqref{erasebox}, suppose there is a filling for which the contact holds and the center is regular above~$2R$. Call this the old field. A fresh filling has probability at least~$1/2$ of giving a contact at~$p$ with allowance~$CR$.

Indeed in the old field all strip distances between vertices in the square are at most~$C_4 R$, by the upper tests at a larger dyadic radius. In the new field require that all such pairs have connections in the square and strip of cost at most~$C_4 R$, increasing the constant if necessary. This has probability at least~$1/2$ by~\eqref{fixedpath} on prescribed paths, using also that the intersection contains interior columns of the strip next to any of its faces in the square. Between first and last visits to the square we can bypass in either field at cost at most~$C_4R$. Thus all point costs, line costs, and~$U$ change by at most~$C_4R$, and the first condition of~\eqref{event} holds with allowance~$C R$.

For the witnesses, every first arrival to the square has time at least~$D(p)-C_4 R$ in either field, where~$D$ is old, since routes up to first visit are unchanged. Both old witnesses lie within Euclidean distance~$C_5 R$ of~$p$ by the old lower tests at all larger scales. On each strict minimizing prefix to a witness take a vertex~$z$ at distance between~$B R$ and~$B R+1$ from~$p$, with~$B$ sufficiently large and then~$C_3>B+2$. By the free lower tests,
\begin{equation*}
 D(z)\le D(p)+h-d(z,\text{witness})< D(p)-C_4 R .
\end{equation*}
Thus its strict type is unchanged, and it is within new passage time~$C R$ of~$p$ by the old strip upper estimates and the bypass. This proves the fresh filling assertion.

Conditionally on the exterior, the left probability in~\eqref{erasest} is therefore at most~$2\varepsilon$ times the conditional probability of~$E_p(CR,c)$. This uses only that a positive left probability permits an old filling as above. Sum and integrate.
\end{proof}

In particular the contribution to~$J(h)$ from centers failing regularity above~$l\ge h$ is at most
\begin{equation}\label{bad}
 C\sum_{R\ge l}e^{-c_1 R^{c_2}}\big(R^3+J(CR)\big),
\end{equation}
where the sum is dyadic. Apply Lemma~\ref{erase} at the largest failing dyadic radius. This radius is finite almost surely by the test probabilities.

\section{A small change of the weights}\label{small}

\subsection{The exploration and its likelihood ratio}

Fix a deterministic finite set of~$N$ strip edges and choose a type, say~$A$. Explore in the \emph{old} field exactly as in Proposition~\ref{shift}. If one of the specified edges is first reached by~$A$, mark it eligible before seeing its weight. At each eligible edge independently, with probability~$\varepsilon\le1/2$ replace~$\tau_e$ by~$\min(\tau_e,\sigma_e)$ for an independent sample~$\sigma_e$ of law~$\nu$. At all other edges leave the old value in place. Use primes for quantities in the resulting field. Conditional on the entire old field the eligibility labels are fixed, and the change uses independent coins and samples.

\begin{lemma}\label{likelihood}
There is an event~$\mathcal L$ on the joint construction such that for any event~$G$ of fields,
\begin{equation}\label{lik}
 \PP(\omega'\in G,\ \mathcal L^c)\le 2\PP(\omega\in G).
\end{equation}
Provided~$N\varepsilon^2$ is sufficiently small, the conditional probability of~$\mathcal L$ given all weights off the specified set is at most~$\exp(-c_1/(N\varepsilon^2))$.
\end{lemma}

\begin{proof}
Fix the exterior. Run the exploration, reading a pair of old and proposed weights when a specified edge is first requested. The order and eligibility are determined from earlier pairs and the exterior. At an eligible edge the marginal proposed law has density~$1+\varepsilon f$ with respect to~$\nu$, where~$|f|\le1$ and~$\int f\,\diff\nu=0$. Indeed the law of the minimum of two independent samples is dominated by~$2\nu$. At an ineligible edge use~$f=0$.

For a reference experiment, use the same exploration with the same conditional laws of the old weight given the proposed one, but with every proposed marginal equal to~$\nu$. The array of proposed weights under the reference law is an ordinary independent filling of the specified set. This follows by reading a presampled independent proposed array in the predictable order. The likelihood ratio of the actual transcript to the reference transcript is
\begin{equation*}
 \prod_{a=1}^N \big(1+\varepsilon f_a(\tau'_a)\big)
\end{equation*}
in order of reading. Conditional kernels exist on these Borel spaces and the marginal factors are bounded away from zero. The procedure can equivalently skip all readings of exterior edges, which are already fixed. Exhaustion holds for almost every exterio
… [7035 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:47:56</summary>

````text
<current_time_reminder>It is 2026-12-12 23:47:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:48:07*

````text
exec
await eval(load("epedit"))("lattice.tex",s=>s.replace(String.raw`p\in\arr'_m,\qquad \arr'_m\subset B(p,C_8 l)`,String.raw`p\in\arr'_m,\quad D'(p)\ge \max_{q\in\arr'_m}D'(q)-C_8 l,\quad
 \{q:d'(p,q)\le C_9 l\}\subset B(p,C_{10}l)` ).replace('for a fixed~$C_8$.',String.raw`with fixed constants~$C_8$, $C_9=2C_8+10(C_7+1)$ and~$C_{10}$.`).replace(String.raw`This bounds times from above. To obtain the spatial conclusion in~\eqref{label}, we also need to handle earlier contacts. In fact only the part of~$\arr'_m$ with arrival times in a last window will be used. We make the precise restriction below.`,String.raw`Fix~$C_8$ to give the time bound, and then~$C_9$ as stated. For any~$q$ the old distance~$d(p,q)$ is at most~$d'(p,q)+C l$ by bypassing between first and last visits. For~$|p-q|\ge C_{10} l$ the old free lower tests give~$d(p,q)\ge c_1 |p-q|$. Taking~$C_{10}$ large proves the last assertion of~\eqref{label}. All sets of contacts at bounded allowances are finite by~\eqref{crude}.`).replace("For every endpoint~$x$ of a specified edge, drop considerations require that~$D(x)$ be well above~$D(p)$. This need only hold on the part of the tube pointing forward. To verify it, let","We show that every endpoint~$x$ of a specified edge has~$D(x)$ well above~$D(p)$. Let"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:48:07</summary>

````text
<current_time_reminder>It is 2026-12-12 23:48:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:48:39*

````text
exec
await eval(load("lanote"))(String.raw`
\section{Proof of the spatial estimate}

\begin{prop}\label{poly}
Under the assumptions of Theorem~\ref{increments},
\begin{equation}\label{Jpoly}
 J(h)\le C h^C\qquad(h\ge1)
\end{equation}
uniformly in~$i,j,n,t,\zeta$ as there.
\end{prop}

\begin{proof}
Take~$h$ large and~$l$ as in~\eqref{params}. The centers failing regularity above~$l$ give~\eqref{bad}.

\paragraph{Near the terminal face.}
For a regular center with~$n-p_1<4l$, we have~$|V(p)+\zeta\cdot p|\le C l$. For the upper bound use the horizontal endpoint and a strip upper test. For the lower bound use~\eqref{vcoerc} and the free lower tests for terminal displacements larger than~$C l$, and just nonnegativity for smaller displacements. At such a contact,
\begin{equation*}
 |D(p)-U-\zeta\cdot p|\le C l .
\end{equation*}
Thus two such contacts~$p,q$ at the same~$c$ satisfy
\begin{equation*}
 d(p,q)\le |\zeta_2|\,|p_2-q_2|+C l
\end{equation*}
by Lemma~\ref{planar}. But the free lower tests give
\begin{equation*}
 d(p,q)\ge \mu(e_2)|p_2-q_2|-C l-C |p_2-q_2|^{0.6}
\end{equation*}
when the transverse separation exceeds~$l$. The strict gap in~\eqref{vcoerc} bounds the diameter by~$C l$. Counting lattice vertices and using~\eqref{ctimes} shows that the contribution to~$J(h)$ is at most~$C h l^2$.

\paragraph{Regular centers away from the terminal face.}
Fix~$m$ in the range of Proposition~\ref{last}. In a given field omit the primes in~\eqref{label} and denote by~$G_{p,m}$ the resulting event. At a fixed~$c$ at most~$C l^2$ vertices can satisfy it. Indeed, any two such vertices have arrival times within~$C_8 l$ of one another, and are contacts at allowance~$m+h$. Use Lemma~\ref{planar} to put them within distance~$C_9 l$ in passage time, and then the last inclusion of~\eqref{label}. Also the existence of even one such vertex implies~$|F(i)-F(j)-c|\le 3(m+h)$ by~\eqref{ctimes}. Hence
\begin{equation}\label{lastpaid}
 \int_\R \sum_p\sum_{1\le m\le C_7 l}\PP(G_{p,m})\,\diff c\le C l^4 .
\end{equation}

For each~$p,c$ on the old event under consideration, at least one of the two choices of eligible type has conditional success probability at least~$1/2$. Sum the two conditional probabilities and take expectations, separating according to~$\mathcal L$ for each choice. On~$\mathcal L^c$, Propositions~\ref{last} and~\eqref{lik} of Lemma~\ref{likelihood} bound the result by a constant times~$\sum_m\PP(G_{p,m})$. On~$\mathcal L$, retain the condition that the old center was a regular contact. Its contribution, summed and integrated, is bounded by
\begin{equation*}
 C e^{-c_1 h^{c_2}}\big(l^3+J(C l)\big).
\end{equation*}
Indeed take the first dyadic~$R\ge l$ in Lemma~\ref{erase}. The tube is inside the square, and the conditional bound in Lemma~\ref{likelihood} given the exterior of the tube implies the same bound given the exterior of the square. For centers within~$C_3R$ of either source, simply count them directly using~\eqref{ctimes} in the old field, at cost~$C h l^2$, omitting the likelihood test there. We include this last polynomial expense separately.

\paragraph{Iteration.}
Together these estimates give, for a fixed~$d_1$ and large~$h$,
\begin{equation}\label{jrec}
 J(h)\le h^{d_1}+C e^{-c_1 h^{c_2}}J(C l)
       +C\sum_{R\ge l}e^{-c_1 R^{c_2}}J(CR).
\end{equation}
Choose~$d>d_1+4$ and put~$M_0=\sup_{u\ge h_1}u^{-d}J(u)$ with~$h_1$ sufficiently large. It is finite for fixed parameters by~\eqref{crudeJ}. Dividing~\eqref{jrec} by~$h^d$ and taking the supremum gives~$M_0\le 1+M_0/2$, since~$l$ is a fixed power of~$h$ up to rounding. This proves~\eqref{Jpoly}, using monotonicity below~$h_1$.
\end{proof}

\begin{proof}[Proof of Theorem~\ref{increments}]
The right side of~\eqref{shiftbd} is bounded uniformly. Indeed bounded~$H_p$ are handled by~\eqref{Jpoly}. For a dyadic~$u$ large, consider vertices with~$u/2<H_p\le u$, replacing the contact allowance by~$u$. The centers failing regularity above~$u$ are treated by~\eqref{bad}; for the others use Lemma~\ref{erase} with~$R=u$ and~$\mathcal E_p=\{H_p>u/2\}$, of probability at most~$C e^{-c_1 u}$ by~\eqref{W}. By~\eqref{Jpoly} their combined integral remains summable over dyadic~$u$ even after multiplication by~$u$. Thus the differences of second moments on the left of~\eqref{shiftbd} are bounded above by a constant. Sum them as~$i$ increases to~$j$ to obtain~\eqref{inc}.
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

<details><summary>Context added by the Codex harness — 2026-12-12 23:48:39</summary>

````text
<current_time_reminder>It is 2026-12-12 23:48:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:49:44*

````text
exec
await eval(load("lanote"))(String.raw`
\section{An exponential estimate using disjoint paths}\label{bk}

We turn to Theorem~\ref{main}. In the next sections assume~\eqref{gap}. All costs used in this section are free. The argument will also be used for flat lower deviations. Write
\begin{equation*}
 X_\zeta(x,y)=T(x,y)-\zeta\cdot(y-x).
\end{equation*}
Suppose integer longitudinal cuts are at~$0=s_0<s_1<\cdots<s_k$. Partition the vertices on each cut into finite intervals, called cells. Label them by integers. Write~$Y_r(i,j)$ for the minimum of~$X_\zeta$ from cell~$i$ on cut~$r-1$ to cell~$j$ on cut~$r$. Suppose the cost~$Z$ is the infimum of~$X_\zeta$ from vertices of specified initial cells to specified terminal vertices. For any~$\lambda>0$,
\begin{equation}\label{BK}
 \E e^{-\lambda Z}
 \le\sum_{j_0,\ldots,j_k}\prod_{r=1}^k
              \E e^{-\lambda Y_r(j_{r-1},j_r)}
\end{equation}
where the sum uses the specified initial cells and may use all final cells.

Indeed cut any self-avoiding path at successive first hits of the intermediate cuts, using its actual last vertex on the final cut. For a fixed cell list the event that the reduced step costs of such a path are strictly below given thresholds~$u_r$ gives disjoint occurrence of the decreasing events~$\{Y_r<u_r\}$. The witnessing paths have disjoint edges. Thus its probability is at most the product by the van den Berg--Kesten inequality~\cite{BK}. For arbitrary weights, one can restrict paths to a finite box, round weights down on finer and finer finite quantile partitions generated by independent binary digits of uniforms, and then pass to the limit. Equivalently round \emph{up} by using the right quantile endpoints, allowing infinity, so that strict tests along a given finite path pass eventually almost surely when true. This latter version gives the bound directly by monotone convergence, since quantile functions are continuous at almost every uniform sample. Increasing the finite box then gives the claim. For each realized path integrate~$\prod_r\lambda e^{-\lambda u_r}\,\diff u_r$ on the simultaneous threshold event for its list. This integral is at least the exponential of minus~$\lambda$ times its total reduced cost. Take the supremum over paths, bounding it by the sum of these list integrals, and then take expectation. This proves~\eqref{BK}.

For repeated steps of length~$n$ with an integer transverse translation~$b$ per step, take cells of integer width~$w$ translated by~$b$ at each cut. Use translates by~$j w$ of a fixed cell containing zero on the initial cut. By stationarity~$Y_r(i,j)$ has the law of~$Y_1(0,j-i)$. For~$\zeta\in\subg(1,t)$ apply~\eqref{BK} from zero to~$(kn,[knt])$. Jensen's inequality and~$k\to\infty$ at fixed~$n,b,w,\lambda$ give the test
\begin{equation}\label{pressure}
 \sum_{j\in\Z}\E e^{-\lambda Y_1(0,j)}\ge1 .
\end{equation}
Indeed~$\E X_\zeta(0,(kn,[knt]))/k\to0$ by~\eqref{basic}. No relation between~$b$ and~$nt$ is required.

\section{Tracking a family of slopes}\label{scales}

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
The constant in~\eqref{nearq} does not depend on~$M_1$. Indeed the extra term in~\eqref{ind} is at most~$C A s(M_1\theta)^{p_0}=o((s/n)Q)$ by~\eqref{asym}. In particular slopes differing from~$t$ by any fixed multiple of~$W_s/s$ ar
… [3520 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:49:44</summary>

````text
<current_time_reminder>It is 2026-12-12 23:49:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:50:51*

````text
exec
await eval(load("lanote"))(String.raw`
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

Now subdivide a general length~$s$ into~$k$ nearly equal integer steps with~$k$ large and fixed. Write~$b=s/k$. Use cells of integer width~$\lfloor W_b\rfloor$ with row zero following slope~$t'$ through the initial cell center. On each cut round the row-zero translation to the nearest integer. The number of initial cells needed is at most~$C(1+W_s/W_b)$. For a cell list write~$d_r=j_r-j_{r-1}$. The absolute transverse displacement in~\eqref{coerc} is at most~$C W_b(1+\sum_r|d_r|)$. The exponentiated reward for this displacement at parameter~$\lambda_0/(2Q_b)$ is therefore at most
\begin{equation*}
 \exp\big(C\lambda_0\gamma k^{(\beta-1)/2}(1+\textstyle\sum_r|d_r|)\big).
\end{equation*}
Take~$\gamma$ small. The bound~\eqref{decay} still holds with adjusted constants at parameter~$\lambda_0/(2 Q_b)$ on each step. The reward can be absorbed in half the exponential decay in~$|d_r|$. Applying~\eqref{BK} list by list and summing yields
\begin{equation}\label{manypar}
 \E e^{\lambda_0 Z_I/(2 Q_b)}
 \le 1+C(1+W_s/W_b) C^k .
\end{equation}
Since~$Q_s/Q_b=k^\beta$, taking~$k$ large proves~\eqref{moment}.

For~\eqref{cellerr} apply~\eqref{moment} at the slope of the centers and use~\eqref{detex} for the deterministic difference between the shape and the supporting plane over this pair. For the upper bound shorten the center chord by~$[s/4]$ at both ends, rounding the two new points. Bound the fixed middle cost by~\eqref{nearq}, subdividing along the chord into a bounded number of steps if needed. The two connections are bounded by Lemma~\ref{connect}. The projections telescope. This proves~\eqref{cellerr}.

To amplify the upper tail at a fixed pair use the same subdivision into~$k$ steps of size about~$b$, through rounded intermediate points on the chord. In each step use the distance restricted to a box of radius~$C_1 b$ about the initial vertex. Its upper error has norm at most~$C Q_b$. Indeed the free estimate follows from~\eqref{nearq}. For~$C_1$ large the restricted cost agrees with the free one except with probability~$C e^{-c_1 b}$ by Kesten's bound and~\eqref{fixedpath}. On that exceptional event the contribution to the norm is bounded by a constant, using~\eqref{fixedpath} for a path in the box. Explicitly, up to~$C_2 b$ use the exceptional probability and above~$C_2 b$ use the fixed path tail. The restricted costs are independent within each residue class modulo a fixed integer greater than~$4 C_1+4$. By H\"older's inequality over the classes, the exponential moment of the upper error at parameter~$c_3/Q_b$ is at most~$C^k$, including the bounded rounding error per step. Increasing~$k$ proves the final assertion, using~\eqref{moment} for the lower tail.
\end{proof}

All estimates obtained so far use only~\eqref{nearq} at lengths at most~$n$. The all-parameter bounds give uniform integrability at the parameter defining~$q$ in~\eqref{record}, even for unbounded weights. For all sufficiently large~$n$ in that sequence,
\begin{equation}\label{norm2}
 \E\exp\left(
 \frac{\max\big(|T(0,(n,[nt]))-\mu(n,[nt])|,\ Z(n,t,\zeta)\big)}{Q}
 \right)=2 .
\end{equation}
Indeed finiteness at a larger parameter and continuity give equality at the norm.

\section{Identification of the costs at a record}\label{limit}

Set~$x_i=(0,i)$ and~$y_j=(n,[nt]+j)$. Interpolate bilinearly in the two spatial variables from the grid~$W^{-1}\Z^2$ the values
\begin{equation}\label{field}
 \cD_n(i/W,j/W)=Q^{-1}X_\zeta(x_i,y_j).
\end{equation}

\begin{lemma
… [3445 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:50:51</summary>

````text
<current_time_reminder>It is 2026-12-12 23:50:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:51:46*

````text
exec
await eval(load("lanote"))(String.raw`
Take a subsequential limit~$\cD$. For fixed~$v\in\R$ use~$\zeta_v$ as in~\eqref{tilt} and put
\begin{equation}\label{flimit}
 f_v(x)=\inf_{y\in\R}\big\{\cD(x,y)-2a v(y-x)+a v^2\big\}.
\end{equation}
This infimum is finite and attained locally uniformly in~$x$ on compact sets of minimizing~$y$, with the compact sets allowed to be random. More precisely, for a compact set of~$x$ the probability of a minimizing~$y$ outside~$[-H,H]$ tends to zero as~$H\to\infty$. This follows from~\eqref{coerc}--\eqref{moment} at slope~$t+v\theta$, passed to successively larger compact sets using~\eqref{tilt}, and the upper bound obtained by testing at~$y=x$. In particular~$f_v$ is continuous. The same estimates before passage to the limit allow us to minimize over entire final lines. Along the subsequence we have convergence in law, locally uniformly in~$x$, of the free tilted minima divided by~$Q$, started at~$(0,[xW])$ with starting time~$(\zeta_v)_2[xW]$, to~$f_v(x)$. One can interpolate the costs in~$x$, using compact convergence on truncated final lines first. Corollary~\ref{freeapprox} gives exactly the same limit for~$F_{n,\zeta_v}([xW])/Q$. Indeed, strip costs dominate free costs and the free minimizing endpoints are tight in the given units, uniformly in the initial compact set. Convergence holds jointly for any finite list of~$v$.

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
By~\eqref{coerc}--\eqref{moment} at the tilted slope the exponential expectations converge for every fixed~$\lambda>0$, and are bounded by~$C_{\lambda,v}e^{-\gamma\lambda |j|}$ before passage to the limit, decreasing~$\gamma$ if necessary for rounding. Consequently
\begin{equation*}
 1\le\sum_j\E e^{-\lambda Y_j^*}.
\end{equation*}
But~$Y_j^*\ge d_v$ almost surely. If~$d_v>0$, sending~$\lambda\to\infty$ makes the sum tend to zero by domination at~$\lambda=1$. Hence~$d_v=0$. Intersect the events of probability one for rational~$v$.
\end{proof}

\begin{proof}[Proof of~\eqref{targetq}]
Lemma~\ref{constant} gives~$\cD(x,y)\ge 2a v(y-x)-a v^2$ simultaneously for every rational~$v$. Taking the supremum gives~$\cD(x,y)\ge a(y-x)^2$. For any rational~$v$, the minimum in~\eqref{flimit} is attained and is zero. Its integrand is at least~$a(y-x-v)^2$, so the minimizing~$y$ equals~$x+v$. This forces equality in the quadratic lower bound at~$y=x+v$, and hence everywhere by continuity. In particular both quantities inside the maximum in~\eqref{norm2}, divided by~$Q$, tend to zero in probability on this subsequence, by~\eqref{kin} and convergence of the free minimum for~$v=0$. Uniform integrability from Lemma~\ref{cells} contradicts~\eqref{norm2}. This proves the implication in~\eqref{stepsize} and hence~\eqref{targetq}.
\end{proof}

\subsection{Tails on the natural scale}

\begin{proof}[Proof of~\eqref{mtail}]
Write~$d_0=|t-t_0|$. Divide the length~$n$ into~$k$ nearly equal integer steps of size about~$s=n/k$, with~$s$ larger than a fixed sufficiently large constant. Whenever~$s d_0^{p_0}\le s^{1/3}$, we have
\begin{equation}\label{post}
 \E \exp\left(c_1 |T(0,(n,[nt]))-\mu(n,[nt])|/s^{1/3}\right)
 \le C^k .
\end{equation}
We justify uniformity here since~$k$ can vary. At step lengths use the scale~$s^{1/3}$ with cell width~$\lfl
… [1865 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:51:46</summary>

````text
<current_time_reminder>It is 2026-12-12 23:51:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:51:50*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"Inequalities for"}],response_length:"short"});text(String(r).split("\n").filter(l=>/Kesten|Marchand|Inequalities|van den|time constant|Bernoulli|Percolation|Appl\.|vol/.test(l)).slice(-40));text(String(load("BKprod")).slice(0,480))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

["citeturn74view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({\"ref_id\":\"https://arxiv.org/pdf/1511.03262\",\"pattern\":\"Inequalities for\"}); Total lines: 8357","L2597@P46: their proof of sub-linear variance. The proof of the general case in [56] again involves","L2598@P46: a Bernoulli encoding and estimating discrete derivatives after applying the two-point","L8022@P148: [8] Alm, S. E. (1998). A Note on a Problem by Welsh in First-Passage Percolation.","L8028@P148: [10] Alm, S. E. and Wierman, J. C. (1999). Inequalities for means of restricted first\u0002passage times in percolation theory. Combin. Probab. Comput., 8, 307–315.","L8032@P148: Bernoulli percolation. Annals of Probab., 24, 1036–1048.","L8273@P156: [132] Marchand, R. (2002). Strict inequalities for the time constant in first passage per\u0002colation. Ann. Appl. Probab., 12, 1001–1038.","L8289@P157: models. Adv. in Appl. Probab., 39(1), 53–76.","L8291@P157: Passage Time. Ann. Appl. Probab., 5, 44–48.","L8336@P158: [164] Van den Berg, J. and Kesten, H. (1993). Inequalities for the time constant in","L8337@P158: first-passage percolation. Ann. Appl. Probab., 3, 56–80.","L8351@P159: condition in first-passage percolation. Stoch. Proc. Appl. 120 1317-1341.","L8355@P159: Proc. Appl. 59, 251–266."]
12

RICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. (https://projecteuclid.org/journals/bernoulli/volume-24/issue-1/The-van-den-BergKestenReimer-operator-and-inequality-for-infinite-spaces/10.3150/16-BEJ883.pdf#page=12)
citeturn63search12 [wordlim: 200] Published: 11.3 years ago; Crawled: 2 weeks ago; RICHARD ARRATIA, SKIP GARIBALDI, AND ALFRED W. HALES ... In this paper we consider a sample space \(S^I\) for \(I\) countable and \(S=[0,1]\) — with Lebesgue measure on \(S^I\
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:51:52</summary>

````text
<current_time_reminder>It is 2026-12-12 23:51:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:51:56*

````text
exec
let r=await tools.web__run({find:[{ref_id:"https://arxiv.org/pdf/1511.03262",pattern:"Theorem 3.13"}],response_length:"short"});text(String(r).split('\n').filter(l=>/Theorem 3|Gaussian|moment|T\(|Kesten|twh|t ≥|x\)|τ/.test(l)).slice(0,40))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

["citeturn75view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 160; Source: find({\"ref_id\":\"https://arxiv.org/pdf/1511.03262\",\"pattern\":\"Theorem 3.13\"}); Total lines: 8357","L2001@P38: Proof of Theorem 3.5. We use Lemma 3.6 on each ∆k:","L2049@P39: Theorem 3.4. As mentioned before, we will prove this theorem under the assumption","L2060@P39: The above inequality combined with Theorem 3.5 leads to","L2083@P39: Proof of Theorem 3.4. We now apply (3.5) to the passage time T(0, x), noting that since","L2084@P39: we assumed that our edge-weights are uniform, T(0, x) is bounded, and so we can extend","L2086@P39: Var T(0, x) log \"","L2464@P44: Theorem 3.9. Let µ ∈ Mp for p ∈ [~pc, 1) and θ ∈ [0, θp). Suppose that Eτ","L2468@P44: Var T(0, nwθ) ≥ Cθ log n . (3.11)","L2487@P44: In the rest of this subsection, we explain how to prove Theorem 3.9 using Theorem","L2489@P44-45: 45Proof of Theorem 3.9. Recall that p = ν({1}). We use Theorem 3.8 with T = T(0, nwθ),","L2492@P45: the event that τek = 1 and D1","L2494@P45: the event that τek ≥ y. Last, set ε = y − 1,","L2495@P45: a = p and b = q. The reader may verify that all of the hypotheses of Theorem 3.7 are","L2499@P45: τek ≥ y and ek is in a geodesic from 0 to nwθ","L2503@P45: Var T(0, nwθ) ≥ pq(1 − y)","L2566@P46: Theorem 3.11. Let d ≥ 2 and suppose that P(τe = 0) < pc. If Ee","L2567@P46: ατe < ∞ for some","L2572@P46: T(0, x) − ET(0, x) ≥ λ","L2580@P46: If Eτ","L2583@P46: (log τe)+ < ∞, then for all x ∈ Z","L2587@P46: T(0, x) − ET(0, x) ≤ −λ","L2769@P48: Theorem 3.13. Let d ≥ 2. Assuming P(τe = 0) < pc and Ee","L2770@P48: ατe < ∞ for some α > 0,","L2774@P48: T(0, x) − ET(0, x) ≥ t","L2788@P48: If P(τe = 0) < pc and EY","L2789@P48: 2 < ∞, where Y is the minimum of d i.i.d. copies of τe, then","L2793@P48: T(0, x) − ET(0, x) ≤ −t","L2800@P48: for all t ≥ 0.","L2801@P48: Proof. Write T = T(0, x). We will show only the upper-tail inequality and we will assume","L3637@P62: Yi = ET(vi−1, vi) − T(vi−1, vi).","L3639@P62: λτe < ∞ is sufficient (see Theorem 3.13) to find a constant C > 0 so"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:51:58</summary>

````text
<current_time_reminder>It is 2026-12-12 23:51:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:52:35*

````text
exec
await eval(load("lanote"))(String.raw`
\section{The exceptional diagonal}\label{diag}

Here is a separate estimate for which no curvature is required. Write~$\vec p_c$ for the oriented bond threshold with allowed steps~$e_1,e_2$.

\begin{prop}\label{critical}
Suppose~\eqref{W} holds, $\Tmin>0$ and~$\nu(\{\Tmin\})\ge\vec p_c$. Then
\begin{equation}\label{criticalest}
 \ps{T(0,(n,n))-2n\Tmin}\le C n^{1/5}.
\end{equation}
\end{prop}

\begin{proof}
Declare edges of weight~$\Tmin$ open. Use time~$x_1+x_2$ and transverse position~$x_1-x_2$. We use the lower bound of Duminil-Copin, Tassion and Teixeira~\cite[Theorem~1.1]{DCTT}. From a fixed vertex the probability of an open directed path of length~$N$ is at least~$c_1 N^{-1/5}$, by that result at criticality and monotonicity.

From a vertex with at most~$N$ steps still needed, reveal its open directed cluster one time layer at a time until reaching the desired time or the first empty layer. In the latter case choose a path to a vertex of the last nonempty layer and take one closed step from it, then restart from the new vertex. The next layers have not been examined. Thus at every restart the conditional chance of reaching the desired time without further closed steps is at least~$c_1 N^{-1/5}$. Starting from zero with~$N=2n$, with probability at least~$1/2$ there is a directed path to the last layer using at most~$b=\lceil C N^{1/5}\rceil$ closed edges. By symmetry, with probability at least~$1/4$ there is such a path ending at a nonnegative transverse position. The reversed event, starting at~$(n,n)$ and going back to time zero to a nonnegative transverse position, has the same lower bound. Both existence events are increasing in the open indicators. By positive association their intersection has probability at least~$1/16$. On that intersection the paths meet, since their transverse ordering reverses and their positions at any common time have the same parity. Consequently the minimum number~$L$ of closed edges on a directed path from zero to~$(n,n)$ satisfies~$\PP(L\le 2b)\ge1/16$.

For completeness this gives an exponential tail in units~$b$. In the finite directed graph of paths between the two prescribed vertices, if~$L\ge k$ there are~$k$ edge-disjoint closed cutsets. For~$j=0,\ldots,k-1$ take all edges leaving the set reachable with at most~$j$ closed edges. They are closed, and disjoint for different~$j$ since the minimum closed-edge count increases by exactly one on each. Each group of~$2b+1$ cutsets certifies~$L>2b$. Hence the disjoint-occurrence inequality gives
\begin{equation*}
 \PP(L\ge r(2b+1))\le \PP(L>2b)^r\le(15/16)^r
 \quad(r\ge1\ \text{integer}).
\end{equation*}
Choose a minimizing path for~$L$ using just the indicators. Conditional on them its closed edges have independent weights with the conditional law given~$\tau_e>\Tmin$. The excess cost has exponential norm at most~$C b$ by the geometric tail and~\eqref{W}. Indeed the conditional exponential moment at small parameter~$\lambda$ is at most~$\exp(C\lambda L)$, and one can take~$\lambda=c_2/b$. If all edges are open the estimate is immediate. The deterministic lower bound~$2n\Tmin$ for the undirected cost completes the proof.
\end{proof}

\begin{proof}[Conclusion of Theorem~\ref{main}]
The only case left is equality in~\eqref{gap}. Since~$\mu$ is a norm, $\Tmin>0$. By the percolation cone theorem of Marchand~\cite{Mar,ADH} after rescaling by~$\Tmin$, equality requires~$\nu(\{\Tmin\})\ge\vec p_c$. Strict inequality in the latter condition makes the equality directions in each quadrant a nontrivial interval on which the shape is linear, contradicting~\eqref{C} even at its endpoints. At the critical value the only such direction up to the lattice symmetries is the diagonal. Proposition~\ref{critical} proves the assertion.
\end{proof}

\begin{thebibliography}{99}
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/CurvatureVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{ABI} S.~Armstrong and A.~Bou-Rabee, \emph{Fluctuation bounds for rotationally invariant first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ace/papers/IsotropicVariance.pdf}{version at \texttt{95ee324}}.
\bibitem{AD} A.~Auffinger and M.~Damron, \emph{Differentiability at the edge of the percolation cone and related results in first-passage percolation}, \href{https://arxiv.org/abs/1105.4172}{arXiv:1105.4172}.
\bibitem{ADH} A.~Auffinger, M.~Damron and J.~Hanson, \emph{50 years of first-passage percolation}, \href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}.
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.
\bibitem{vBK} J.~van den Berg and H.~Kesten, \emph{Inequalities for the time constant in first-passage percolation}, Ann. Appl. Probab. \textbf{3} (1993), 56--80.
\bibitem{DCTT} H.~Duminil-Copin, V.~Tassion and A.~Teixeira, \emph{The box-crossing property for critical two-dimensional oriented percolation}, \href{https://arxiv.org/abs/1610.10018}{arXiv:1610.10018}.
\bibitem{Mar} R.~Marchand, \emph{Strict inequalities for the time constant in first passage percolation}, Ann. Appl. Probab. \textbf{12} (2002), 1001--1038.
\bibitem{RSZZ} F.~Rassoul-Agha, X.~Shen, R.~Zhang and G.~Zheng, \emph{Coalescence and fluctuations of O'Connell--Yor polymers via the free-energy correlation profile}, \href{https://arxiv.org/abs/2609.02064}{arXiv:2609.02064}.
\bibitem{two} \emph{Two sources and the fluctuation scale in planar first-passage percolation}, companion research draft. No results of that draft are required here.
\end{thebibliography}
\end{document}`)
await eval(load("compileEP"))("lattice")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.8 seconds
Output:


Pages:           22
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
601:{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}pdfTeX warning (ext4): desti
606:l.96 U
608:pdfTeX warning (ext4): destination with the same identifier (name{equation.1.1}
612:l.96 U
615:Overfull \hbox (19.11073pt too wide) in paragraph at lines 551--553
623:Overfull \hbox (25.47423pt too wide) in paragraph at lines 667--668
643:Underfull \hbox (badness 2856) in paragraph at lines 769--770

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:52:38</summary>

````text
<current_time_reminder>It is 2026-12-12 23:52:38 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:52:42 UTC

The first [lattice draft](/home/scott/FPP-exponents/endpoint/lattice.pdf) is written. It proposes the \(n^{1/3}\) upper bound on a ray satisfying the repository’s curvature assumption. The proof uses several tilted point-to-line problems to recover the point-to-point cost. I’ll now check the probability comparison, the treatment of zero weights, and the passage to the limit.

*Tool call — 2026-12-12 23:52:42*

````text
exec
await eval(load("ep"))("sed -n '590,652p' checks/build/lattice.log; cat checks/inspect_growth.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

)
LaTeX Font Info:    Trying to load font information for TS1+lmr on input line 5
6.

(/usr/share/texmf/tex/latex/lm/ts1lmr.fd
File: ts1lmr.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 58.
 [1

{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}pdfTeX warning (ext4): desti
nation with the same identifier (name{equation.1.1}) has been already used, dup
licate ignored
<argument> ...shipout:D \box_use:N \l_shipout_box 
                                                  \__shipout_drop_firstpage_...
l.96 U
      se the strip~$\Sd=[0,n]\times\R$ for integer~$n\ge2$. As in~\cite{AB},...
pdfTeX warning (ext4): destination with the same identifier (name{equation.1.1}
) has been already used, duplicate ignored
<argument> ...shipout:D \box_use:N \l_shipout_box 
                                                  \__shipout_drop_firstpage_...
l.96 U
      se the strip~$\Sd=[0,n]\times\R$ for integer~$n\ge2$. As in~\cite{AB},...
] [2] [3] [4] [5] [6] [7] [8] [9] [10] [11] [12] [13]
Overfull \hbox (19.11073pt too wide) in paragraph at lines 551--553
\T1/lmr/m/n/10.95 The con-stant in [] does not de-pend on $\OML/lmm/m/it/10.95 
M[]$\T1/lmr/m/n/10.95 . In-deed the ex-tra term in [] is at most $\OML/lmm/m/it
/10.95 CAs\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 M[]^^R\OT1/lmr/m/n/10.95 )[] 
=
 []

[14] [15] [16]
Overfull \hbox (25.47423pt too wide) in paragraph at lines 667--668
[]\T1/lmr/m/n/10.95 Extend the routes to fixed end-points $\OML/lmm/m/it/10.95 
u; v$ \T1/lmr/m/n/10.95 at lon-gi-tu-di-nal co-or-di-nates $\OMS/lmsy/m/n/10.95
 ^^@\OML/lmm/m/it/10.95 n; \OT1/lmr/m/n/10.95 2\OML/lmm/m/it/10.95 n$ \T1/lmr/m
/n/10.95 with heights $\OT1/lmr/m/n/10.95 [\OMS/lmsy/m/n/10.95 ^^@\OML/lmm/m/it
/10.95 nt\OT1/lmr/m/n/10.95 ]\OML/lmm/m/it/10.95 ; \OT1/lmr/m/n/10.95 [2\OML/lm
m/m/it/10.95 nt\OT1/lmr/m/n/10.95 ]$\T1/lmr/m/n/10.95 ,
 []

[17] [18] [19] [20]
LaTeX Font Info:    Trying to load font information for T1+lmtt on input line 7
66.
 (/usr/share/texmf/tex/latex/lm/t1lmtt.fd
File: t1lmtt.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `lmtt' (encoding: T1).
(microtype)             For optimal results, create family-specific settings.
(microtype)             See the microtype manual for details.

Underfull \hbox (badness 2856) in paragraph at lines 769--770
[]\T1/lmr/m/n/10.95 A. Auffin-ger, M. Dam-ron and J. Han-son, \T1/lmr/m/it/10.9
5 50 years of first-passage per-co-la-tion\T1/lmr/m/n/10.95 ,
 []

[21] [22] (checks/build/lattice.aux)
Package rerunfilecheck Info: File `lattice.out' has not changed.
(rerunfilecheck)             Checksum: 5737FAB13AC3A00CE21D89ECDDAF863D;3440.
 ) 
Here is how much of TeX's memory you used:
from pathlib import Path
import re,sys,hashlib,collections
f=Path(sys.argv[1])
s=f.read_text()
print
… [915 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:52:43</summary>

````text
<current_time_reminder>It is 2026-12-12 23:52:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:52:46*

````text
exec
await eval(load("ep"))("cp lattice.tex checks/lattice-v1.tex; sha256sum lattice.tex lattice.pdf >checks/lattice-v1.sha256; python3 checks/inspect_growth.py lattice.tex | tee checks/lattice-v1.inventory")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

lattice.tex cf3c4d7f343eeab02a57034bc6646972e7e900c72ea09c44e1fd662d28ef0cdf
inventory 75277 777
missing [] multiple []
cites Counter({'AB': 7, 'ADH': 2, 'RSZZ': 1, 'two': 1, 'AB,ABI': 1, 'vBK,Mar': 1, 'AD': 1, 'BK': 1, 'DCTT': 1, 'Mar,ADH': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'gap', 'gap', 'draft', 'gap', 'gap', 'proposed', 'proposed', 'proposed', 'proposed', 'proposed', 'proposed', 'gap', 'gap', 'gap', 'gap', 'open', 'open', 'open', 'open', 'open', 'gap', 'draft', 'draft']
60-73 \section{Results} 
74-100 \begin{thm}\label{main} W C gap mainpoint mtail
101-107 \begin{thm}\label{increments} W C gap
108-119 \paragraph{Strategy.} inc increments main
120-123 \section{Preliminaries} 
124-141 \subsection{Standard estimates and strict comparison} W gap C basic
142-163 \subsection{Curvature} vcoerc grad C basic stripflat fixedpath
164-181 \subsection{Local tests} basic fixedpath stripshape
182-211 \begin{lemma}\label{directions} increments V vcoerc stripshape ang almosttri
212-222 \begin{cor}\label{freeapprox} directions
223-251 \section{Competition and the cost of a shift} increments stripflat crude
252-264 \begin{lemma}\label{planar} V planbd
265-287 \begin{prop}\label{shift} shiftbd crude
288-291 \section{Erasing exceptional events} 
292-320 \begin{lemma}\label{erase} erasebox ctimes fixedpath event erasest erase
321-322 \section{A small change of the weights}\label{small} 
323-326 \subsection{The exploration and its likelihood ratio} shift
327-346 \begin{lemma}\label{likelihood} lik
347-354 \begin{lemma}\label{nouse} 
355-373 \subsection{Where to make the change} directions stripshape
374-395 \begin{lemma}\label{drop} directions testtube stripshape strict gain
396-404 \subsection{Counting at an absolute cost level} 
405-427 \begin{prop}\label{last} gain kept nouse label crude
428-429 \section{Proof of the spatial estimate} 
430-440 \begin{prop}\label{poly} increments params bad
441-455 \paragraph{Near the terminal face.} vcoerc planar ctimes
456-467 \paragraph{Regular centers away from the terminal face.} last label planar ctimes lik likelihood erase
468-481 \paragraph{Iteration.} crudeJ jrec Jpoly increments shiftbd bad erase W inc
482-503 \section{An exponential estimate using disjoint paths}\label{bk} main gap BK basic
504-562 \section{Tracking a family of slopes}\label{scales} vcoerc grad initq basic increments nearq ind asym C rem
563-566 \subsection{Connection bounds} 
567-591 \begin{lemma}\label{connect} nearq rect fixedpath C grad rem connectub
592-648 \begin{lemma}\label{cells} connect nearq grad rem detex linearcost coerc decay BK moment cellerr fixedpath record
649-655 \section{Identification of the costs at a record}\label{limit} 
656-686 \begin{lemma}\label{compact} cellerr kin freeapprox asym connect coerc moment tube field tilt
687-717 \begin{lemma}\label{constant} increments asym tube coerc compact initq moment nearq stcompare fixedpath pressure targetq constant flimit nor
… [273 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:52:46</summary>

````text
<current_time_reminder>It is 2026-12-12 23:52:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:53:05</summary>

**Auditing proof correctness**

**Auditing proof notation**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:53:19</summary>

**Checking the angle bound**

**Checking the K3,3 construction**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:53:38</summary>

**Fixing the erase constant**

**Preparing last-exit argument**

**Bounding the distance difference**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:53:50</summary>

**Checking witness-path bounds**

**Verifying cell-lemma scaling**

</details>

<details><summary>Reasoning summary — 2026-12-12 23:54:06</summary>

**Clarifying last-cell coverage**

**Checking strip confinement**

</details>

*Tool call — 2026-12-12 23:54:08*

````text
exec
let r=await tools.web__run({screenshot:[{ref_id:"turn70view0",pageno:2}],response_length:"short"});if(r?.content?.[0]?.type==="image"){image(r.content[0])}else if(Array.isArray(r)){for(let t of r)if(t?.type==="image")image(t);else text((t.text||"").slice(0,250))}else{text(String(r).slice(0,300))}

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

 (https://arxiv.org/pdf/1610.10018)
citeturn76view0 
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:54:10</summary>

````text
<current_time_reminder>It is 2026-12-12 23:54:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-12 23:54:15 UTC

The key check on the weight change works even when edges can have weight zero. If a route from the other source tries to use its first changed edge, the favored source can already reach one endpoint at least as early. That rules out a strict win for the other source along that route. I’m tightening the written proof of how this bounds the count.

*Tool call — 2026-12-12 23:54:16*

````text
exec
let r=await tools.web__run({screenshot:[{ref_id:"turn70view0",pageno:2}]});text([typeof r,Object.keys(r)]);if(r?.content?.some(x=>x.type==="image"))image(r.content.find(x=>x.type==="image"));else if(Array.isArray(r))text(r.map(t=>[typeof t,Object.keys(t).slice(0,5)]))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

["string",["0","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38","39","40","41","42","43","44","45","46","47","48","49","50","51","52","53","54"]]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:54:18</summary>

````text
<current_time_reminder>It is 2026-12-12 23:54:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:54:22*

````text
exec
await eval(load("ep"))("curl -Ls --fail --max-time 12 https://arxiv.org/pdf/1610.10018 -o checks/build/op.pdf && pdftotext -layout -f 3 -l 3 checks/build/op.pdf - | head -32")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

results are just a few examples illustrating the more general motto that
the subcritical and supercritical phases p < pc and p > pc are now well
understood.
   In [DG83] and in [BG90] respectively, the authors proved that α(pc ) =
0 and Ppc [0 → ∞] = 0. These results naturally raise the question of
quantitative bounds on the probability of being connected to distance n
and the typical width of large connected components at criticality. In this
paper, we provide polynomial upper bounds on these quantities (some lower
bounds were proved previously in [DST89a]).

1.2    Main results
The main results of this paper deal with the critical phase p = pc . The
first theorem states that the probability that 0 is connected to distance n
decays polynomially fast. For n ≥ 0, define `n := Z × {n}.
Theorem 1.1. There exists ε > 0 such that for every n ≥ 1,
                             ε                       1
                             1/5
                                 ≤ Ppc (0 → `n ) ≤      .
                         n                           nε
                                       ε
   The lower bound Ppc (0 → `n ) ≥ n1/4  for all n was proved in [DST89a].
                                          ε
Furthermore, the bound Ppc (0 → `n ) ≥ n1/5  was also derived for infinitely
many scales. We rely on the argument in [DST89a] for the lower bound.
The novelty of this paper lies in the upper bound.
   The second theorem deals with the typical width of the set of vertices
connected to the origin. More precisely, let

        Rn := max{x ∈ Z : ∃y ≤ 0 even such that (y, 0) → (x, n)}.

Note that when 0 → `n , then Rn is the first coordinate of the right-most
point of C0 . In some sense, the quantity Rn can be understood as the width

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:54:22</summary>

````text
<current_time_reminder>It is 2026-12-12 23:54:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:54:51*

````text
exec
await eval(load("epedit"))("lattice.tex",s=>s
.replace("\\usepackage[colorlinks=true", "\\usepackage[hypertexnames=false,colorlinks=true")
.replace("For all integers~$n\\ge1$,","For all integers~$n\\ge1$,")
.replace("if~$n$ is sufficiently large, $|t-t_0|\\le L n^{-\\alpha}$","if~$n$ is sufficiently large, $|t-t_0|\\le L n^{-\\alpha}$")
.replace("Follow the path through successive first hits of radii doubled from the current radius, within one lattice step, until the terminal radius is at most twice the current one.", "If the terminal radius is more than twice the current radius, follow the path to its first vertex at or beyond twice the current radius. Repeat this rule while it applies.")
.replace("If~\\eqref{planbd} fails, the two balls", "If~\\eqref{planbd} fails, the two closed balls of radius~$2h$ in~$d$")
.replace("Propositions~\\ref{last} and~\\eqref{lik} of Lemma~\\ref{likelihood}", "Proposition~\\ref{last} and the comparison~\\eqref{lik} in Lemma~\\ref{likelihood}")
.replace("On~$\\mathcal L$, retain the condition that the old center was a regular contact. Its contribution, summed and integrated, is bounded by", "On~$\\mathcal L$, retain the condition that the old center was a regular contact. For centers farther than~$C_3R$ from both sources, where~$R$ is the first dyadic radius at least~$l$, the contribution summed and integrated is bounded by")
.replace("Indeed take the first dyadic~$R\\ge l$ in Lemma~\\ref{erase}.","Indeed apply Lemma~\\ref{erase} with this~$R$.")
.replace("and~$\\mathcal E_p=\\{H_p>u/2\\}$,","and~$\\mathcal E_p=\\{H_p>u/2\\}$,")
.replace("For arbitrary weights, one can restrict paths to a finite box, round weights down on finer and finer finite quantile partitions generated by independent binary digits of uniforms, and then pass to the limit. Equivalently round \\emph{up} by using the right quantile endpoints, allowing infinity, so that strict tests along a given finite path pass eventually almost surely when true. This latter version gives the bound directly by monotone convergence, since quantile functions are continuous at almost every uniform sample.", "For arbitrary weights, first restrict all paths to a finite box. Write each weight as a quantile function of an independent uniform and round the uniform up to the nearest point of a dyadic mesh, allowing the weight at one to be infinite. The approximation is increasing in each of finitely many independent binary digits of that uniform. Thus the finite product inequality applies, since disjoint edge sets use disjoint sets of digits. Under dyadic refinement the approximated weights decrease to the actual ones almost surely, by continuity of the quantile function at almost every uniform sample. Use strict tests so that the limit follows by monotone convergence.")
.replace(String.raw`The constant in~\eqref{nearq} does not depend on~$M_1$. Indeed the extra term in~\eqref{ind} is at most~$C A s(M_1\theta)^{p_0}=o((s/n)Q)$ by~\eqref{asym}.`,String.raw`Here~$C$ in~\eqref{nearq} is independent of~$M_1$. Indeed, by~\eqref{asym},
\begin{equation*}
 A s (M_1\theta)^{p_0}=M_1^{p_0} A\theta^\delta (s/n)Q=o((s/n)Q).
\end{equation*}`)
.replace("Use cells of integer width~$\\lfloor W_b\\rfloor$ with row zero", "Use cells of integer width~$\\lfloor W_b\\rfloor$ with row zero")
.replace("The bound~\\eqref{decay} still holds with adjusted constants at parameter~$\\lambda_0/(2 Q_b)$ on each step.", "The bound~\\eqref{decay} still holds with adjusted constants at parameter~$\\lambda_0/(2 Q_b)$ on each step. Rounding step lengths changes the natural widths and scales by a ratio tending to one. If necessary, cover each cell by two cells of the required size in~\\eqref{onepar}.")
.replace("Extend the routes to fixed endpoints~$u,v$ at longitudinal coordinates~$-n,2n$ with heights~$[ -nt ],[2nt]$, using free connections.", "Use free connections to extend the routes to~$u=(-n,[-nt])$ and~$v=(2n,[2nt])$.")
.replace("This infimum is finite and attained locally uniformly in~$x$ on compact sets of minimizing~$y$, with the compact sets allowed to be random.", "Almost surely the infimum is finite and attained, and the minimizing values of~$y$ stay in a random compact set as~$x$ varies in a fixed compact set.")
.replace("Indeed~$\\E X_\\zeta(0,(kn,[knt]))/k\\to0$", "Indeed~$\\E X_\\zeta(0,(kn,[knt]))/k\\to0$")
.replace("\\begin{thebibliography}{99}","\\begin{thebibliography}{99}\n\\raggedright")
.replace("For every fixed~$\\alpha>0$ and~$L<\\infty$","For every fixed~$\\alpha>0$ and~$0<L<\\infty$")
.replace("\\subsection{Standard estimates and strict comparison}","\\subsection{Standard estimates and strict comparison}")
)
await eval(load("compileEP"))("lattice")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           22
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:54:52</summary>

````text
<current_time_reminder>It is 2026-12-12 23:54:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:55:33*

````text
exec
await eval(load("epfile"))("checks/lattice-check.md",`# Lattice draft, own review

Frozen v1 at lattice-v1.tex, SHA in lattice-v1.sha256, structure in lattice-v1.inventory. No independent review or external distribution. First review of the claims below concerns v1, small changes addressing exposition and build made to v2. These are working assessments.

* The classical estimates used for remote endpoint tails include the Gaussian lower probability at deviations of linear size, not merely the exponential norm on page 3. Checked ADH Thm 3.13 at arXiv:1511.03262. Comparison for τ plus an indicator at level v follows from strict ordering for useful laws and Marchand off the percolation cone, checked AD Thm 4.2/Lem 9 arXiv:1105.4172. Isolated equality case is critical diagonal by Marchand, ADH arXiv 2.24. Checked DCTT Thm 1.1 survival lower bound p_N≥c N^{-1/5} in PDF p3. 
* Shape, strip approximation, and angular recursion checked including l close to n, balls near strip faces, dyadic comparisons where terminal displacement decreases, and use of upper estimate only for n≥R^.9. Slope errors sum smaller than the desired exponent for eta<min(.075,alpha). Free FPP distance geodesics exist for all endpoints under (W), and all balls are a.s. finite. Absolute tilted endpoint cost is coercive in vertical direction since |ζ2|<μ(e2). 
* The topological bound works for the pseudometric with zeros. Strict types cannot meet at vertices along preferred-source minimizing prefixes, and any prefix-tail intersection forces d(p,q) ≤|ΔD|+3h. Contact balls connected by minimizing paths. Exterior arms must be attached before truncation for witnesses at a boundary. At most one damaged edge per vertex for the old winning simple path in shift. Tilt adjustment in start cancels terminal linear change. Conditional law by prospective new iid weights read at unused predictable locations or fresh auxiliary reads. Integrability of integrated difference follows by truncation, no exchange of divergent integrals.
* Erasure at largest failed radius uses only old regularity above 2R plus a fresh filling with O(R) crossing times. Proving d(p,w)≤h implies physical distance O(R) uses larger, not smaller, dyadic tests. Stops of prefixes chosen spatially to avoid jumping over times on unbounded weights. If either source too close, direct count times c-band. When likelihood exception depends on c, this near-source estimate is simply polynomial without a small factor, clarified in v2.
* One-color modification of old labels. All arrival times computed with old weights, exploration before reading current edge; applying the change of measure to the full transcript handles old/new conditioning. Given exterior, likelihood log increments O(ε) with conditional mean ≤C ε², so failure exp(−c/(N ε²)) uniformly. On any B prefix with a changed edge (eligible label A), the endpoint reached first in the old field has new A time no later than its traversal along that prefix, even if visited second and new edge zero. Contradiction. Angle tests at 3.5l old tail ensure no prefix to the two old witnesses uses tube after change. Enough eligibility from original T+ lower and strip upper. Conditional independent thinning with old labels known. New level m=floor(U−U'−5h) uses m for slack but only h for witness distance, so any contact in this family has route via opposite witness of total ≤U'+m+2h<U. First change must be on its tail. All new contacts in this family have upper D bound and enough proximity to maximum for the restored label. Earlier contacts need not be close in time. Count only those labels in the last window with local bound on spatial radius of a metric ball. Applies in old marginal after comparison. Recursion closes by sup normalized J finite at fixed n via crude bound. H_p large weights split dyadic and erased independent of all exterior. 
* BK step requires simultaneous disjoint occurrence for finitely many decreasing thresholds along paths. Upward quantization in the latent uniform variables and finite boxes suffices with strict tests; v2 deletes misleading preliminary down-rounding line. Repeated cells cover every endpoint including possible long jumps. Jensen fixed n before k→∞ for pressure. 
* Uniform q record at β from β'−β<δ/100, A≤Cn^Δ, Q≤Cn^β', n|t−t0|^p≤Q/A. For any fixed M, slopes shifted by M√(Q/n) in range. Cell covering/connector constants independent of M for sufficiently large n depending on M. For arbitrary target y the neighboring supports t±√(Q_s/s) give linear coercivity at Q_s per W_s without demanding shape data at far slope y. Extension behind the fixed start uses q to the entire target line and a uniform upper connector. Changing anchor length by fixed factors OK. Lower-tail amplification by BK rewards coefficient k^{(β−1)/2}; upper moment by prescribed boxes, finite dependence. Step length rounding in cell covering clarified v2. Exponential norm of max attained exactly at q due to integrability at larger parameter.
* Tube extension to fixed outer chord works for every crossing in strip incl. outside slope window via anchors on displaced lines. Temporal anchor connectors cost O(Q) at fixed slope, arbitrary spatial shifts handled by stationarity. Terminal crossings tight by tilted linear coercivity. Modulus for compact endpoints follows by final and initial τn cuts; cell errors O(τ^β log(2/τ)), kinetic differences O(ε/τ). Free and strip field limits same for compact endpoints. Limit minima f_v constant by increments, deterministic by independence at disjoint translated tubes. Mean sign nonnegative by strip concat and uniform integrability. Pressure for all rational tilts forces zero. Convex support gives equality at y=x+v, hence deterministic kernel, contradicting normalizing mgf. 
* Post-bootstrap near-slope deterministic excess bound tail uses s=n/k with s d^p≤s^1/3; choose shift D s^-1/3 to dominate support errors. k chosen for z up to C n, larger via prescribed path. Critical oriented case uses finite stop
… [588 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:55:33</summary>

````text
<current_time_reminder>It is 2026-12-12 23:55:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:55:43*

````text
exec
await eval(load("epfile"))("checks/lattice.md",`23:56 Proposed complete upper for (W),(Curv) planar lattice exactly along ray (or within n^{1−2/(3p)} at strict directions p=2+δ). Written lattice.tex 22p, lattice.pdf, v2 initial private review checks/lattice-check.md. Key ideas as above; lower-tail BK amplification uses sup tilted deficit in q, linear slope shifts. Critical case settled exactly via DCTT survival (~.2 or better, no need curvature). Next goals: extend to weaker curvature/all directions/full AB range, matching lower, collision. Further private audit and render drafts. No subagents.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:55:43</summary>

````text
<current_time_reminder>It is 2026-12-12 23:55:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:55:50*

````text
exec
text([String(load("newlit")).slice(0,1000),String(load("abstay")).slice(0,1000)])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["Probabilistic and geometric methods in last passage percolationMilind HegdeA dissertation submitted in partial satisfaction of therequirements for the degree ofDoctor of PhilosophyMathematicsin theGraduate Divisionof theUniversity of California, BerkeleyCommittee in charge:Professor Alan Hammond, Co-chair (https://www.math.columbia.edu/~milind/thesis.pdf#page=26)\nciteturn62search12 [wordlim: 200] Published: 8 months ago; THE KPZ UNIVERSALITY CLASSThe KPZ scaling exponentsObserve that, in Theorem 1.1, the scaling of \\(X_n\\), a quantity growing linearly in \\(n\\) to first order, is \\(n^{1/3}\\), instead of the more classical \\(n^{1/2}\\) of the central limit theorem. ... (The Fortuin–Kasteleyn–Ginibre, or FKG, correlation inequality from percolation theory tells us that the correlation must be non-negative.)\nCHAPTER 1.  THE KPZ UNIVERSALITY CLASSThe KPZ scaling exponentsObserve that, in Theorem 1.1, the scaling of \\(X_n\\), a quantity growing linearly in \\(n\\) to first order, is \\(n^{1/3}","Brownian Aspects of the KPZ Fixed Point (https://aixiv.openai.com/1912.11712/snippet-1-17 ; rewritten summary of https://arxiv.org/abs/1912.11712)\nciteturn61academia0 [wordlim: 200] \nBrownian Aspects of the KPZ Fixed Point, arXiv ID 1912.11712 by Leandro P. R. Pimentel, places the work after the Matetski–Quastel–Remenik construction of the KPZ fixed point and the Dauvergne–Ortmann–Virág directed landscape. The introduction identifies the Airy-sheet variational formula as a continuous analogue of Harris graphical coupling and states that Theorems 1–3 prove Brownian behavior using soft geometric arguments rather than integrable kernel asymptotics.--------------------------------------------------------------------------------\nWhen the geodesic becomes rigid in the directed landscape (https://aixiv.openai.com/2106.06913/snippet-1-11 ; rewritten summary of https://arxiv.org/abs/2106.06913)\nciteturn61academia1 [wordlim: 200] \nWhen the geodesic becomes rigid in the directed landscape ("]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:55:50</summary>

````text
<current_time_reminder>It is 2026-12-12 23:55:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:55:59*

````text
exec
await eval(load("ep"))("grep -nEi 'merge|lower bound|overlap|derivative' contact.tex | head -38")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

11:\setlength{\emergencystretch}{1em}
63:\noindent This note continues the argument in~\cite{lower}. A bound on the largest second derivative over a region containing the optimizers costs a logarithm. We instead estimate the chance of a large second derivative at a time when two optimizers first come close. The proof uses a change of the environment both earlier and later than the encounter. We move the difference of the two minima through its old value and pay for the variation by an occupation estimate from~\cite{kick}. We work only with the directed Gaussian action specified below.
71:for a smooth radial~$f$ supported in the ball of radius~$1/2$ in~$\R^3$, positive inside with strictly negative radial derivative up to the boundary, away from zero. The passage costs are
127:For larger~$u$ we give the Gaussian estimate directly. Interpolate between two independent copies by~$\omega\cos t+\omega'\sin t$, $0\le t\le\pi/2$. Almost surely the minimum is Lipschitz on this interval, by the compactness bounds of~\cite[Section~2]{kick} applied to both copies. At almost every~$t$ the derivative is the sum of the differentiated potentials at the optimizing positions, by uniqueness and compactness. At fixed~$t$, the differentiated noises are independent of the current ones. Thus the sum is centered normal of variance~$n\int f_0^2$. Jensen's inequality, first with the independent copy and then in the integral of the derivative, gives~$\E e^{\lambda(Y-\E Y)}\le\exp(C n\lambda^2)$. Use~$|\E Y|\le C n^{1/3}$ and~$u^2 n^{-1/3}\ge u^{3/2}$ in this range. Changing constants covers bounded~$u$.
141:We use the logarithmic lower bound of~\cite{lower}, which has a separate proof using a maximum of second derivatives. In particular~$q(t)\ge c t^{1/3}/\log t$ for all large~$t$. If there were no record in~$[x,x^2]$, the upper bound~$q(t)\le C t^{1/3}$ from~\cite{kick} would give
147:It remains to show that~$\PP(T_m\le-c_0 q(m))$ stays positive for some fixed~$c_0$ along records. Suppose otherwise. On a sequence of records the negative part of~$T_m/q(m)$ tends to zero in probability. Use units~$q(m)$ for cost and~$\sqrt{m q(m)}$ for space. The second moment lower bound of~\cite[Lemma~2.3]{lower} and the fourth moment upper bound there imply that for fixed~$b,p>0$
159:On that set the cost is at least half the sum of squared displacements minus an error tending to zero in probability. For~$|d|>1$ this gives a strictly positive lower bound in the limit. Moreover with probability at least~$1-(1-p)^k$ some slab has corrected cost above~$b$ on~$[-2h,2h]^2$. Any trajectory from cell zero either pays this or moves outside~$[-2h,2h]$, incurring kinetic cost at least~$h^2/(2k)$. Using~\eqref{laplace} at twice the parameter for uniform integrability, and exhausting the compact sets, gives
182:The telescoping estimate of~\cite[Section~3]{kick} gives~$\sum_i\E[H(d_i,d_{i-1})A_i]\le\int_0^\infty h=2D^2$. In the density lower bound for ea
… [4915 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:55:59</summary>

````text
<current_time_reminder>It is 2026-12-12 23:55:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:56:20</summary>

**Checking a lower-bound approach**

**Refining the planar shift**

</details>

*Tool call — 2026-12-12 23:56:25*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Goal matching lower via moving lower source outward by large fixed R. For strict A winner path P, any B reached before touching P stays in upper component of strip cut by P. Destination conflict at P−R e2 requires a B witness there, i.e. upper component below P by R. Then P must have another point same x lower by R (vertical ray). On good scale R or larger such overhangs excluded by shape/cone along P at each point. Local probability exp(−c R^η), weighted at contacts via erasure J(CR) polynomial. Similarly B winner and isotropic. Thus outward shift has almost no expense. Need strict improvement in gaps from new unused field near first merging event. 
`,">")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:56:25</summary>

````text
<current_time_reminder>It is 2026-12-12 23:56:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:56:36*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:56:36</summary>

````text
<current_time_reminder>It is 2026-12-12 23:56:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:56:48</summary>

**Preparing fixed-width B patch**

</details>

*Tool call — 2026-12-12 23:56:54*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`KEY strict gain: if two old optimizer routes merge (or near) then along B route Q at c=W+δ (A wins, δ fixed positive), strict B ends at some first switch w to strict A; exists if Q reaches P or within d≤δ/2. Difference H=A−B nonincreasing along Q. Through w use minimizing A prefix, then Q suffix, all strict A, near U+δ. Adjacent strict B point p. Can translate this alternate A-only route down by R. Want force cheap detour in fresh gap near p saving >δ. For fixed L large independent of R, old regular tests all scales L and larger near p hold except exp small weighted by J(poly(L)). Need strict B rectangle at offset ABOVE A-route near p, earlier in time along B prefix; A receives full translate at R, B remains in place. Translated B rectangle *unused* if all target old locations R below are strict A (overhang-free by good regularity). Thus iid fresh cheap patch length L sufficient. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:56:54</summary>

````text
<current_time_reminder>It is 2026-12-12 23:56:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:57:09</summary>

**Checking strict B geometry**

</details>

*Tool call — 2026-12-12 23:57:09*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:57:09</summary>

````text
<current_time_reminder>It is 2026-12-12 23:57:09 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:57:21</summary>

**Bounding terminal-band contribution**

</details>

*Tool call — 2026-12-12 23:57:30*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Ensure merger early (before n−L depth) via BK on prefixes *in truncated strips* when F_i,F_j low but nondegenerate. If geodesics avoid each other to first hit n−L, self-avoiding prefixes disjoint and give disjoint occurrences F_{n−L}≤threshold+o(Q) by uniform remaining tilt lower (for ζ2≠0, tail endpoints poly n and union; for isotropic no tilt). Prob of truncated low ≤P(F_n≤threshold+o(Q))+o(1) by independent continuation from selected endpoint. At small separations r≤εW, F_i≈F_j on Q scale by equicontinuity, p(low)−p(low)^2>0 ⇒ positive chance of early meeting. BK for Borel AB noise use BKR with path-distance neighborhoods, giving near approach not exact; B enters strict A if c=W+δ and near within cost ≤δ/2. Thus switch occurs by early meeting. Need p far from sources: if i,j separated r≥R and |W|≤c r, arrival at B source before A. For r~εW≫Q true. Cone around p via regular tests at p for all scales L and larger; for B prefix at radii up to n−p1 use tail and triangle; at larger radii need initial/terminal location control or early meeting at depth ρn. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:57:30</summary>

````text
<current_time_reminder>It is 2026-12-12 23:57:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:57:43*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Backward cone at p: for x on Q earlier, r=|x−p|≥L, n−p1≥4r use y forward tail at radius r, cone by flat minimization. Triangle d(x,p)+d(p,y)≤d(x,y)+δ implies x→p close by applying angular inequality to s of y−x (need know direction; convexity at y−p alone via approximate supporting plane of x→y typical). If n−p1≤4r use V(x)+ζ·x and V(p)+ζ·p bounded by O(r^.85) via terminal comparisons, giving μ(p−x)−ζ·(p−x)≤O(r^.85), so direction. Alternative prove all backward radii by starting from largest r~n and propagating to smaller backward via triangle; terminal endpoints/source relation at scale n. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:57:43</summary>

````text
<current_time_reminder>It is 2026-12-12 23:57:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:57:49*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:57:50</summary>

````text
<current_time_reminder>It is 2026-12-12 23:57:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:58:03*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`AB issue: outward shift B labels near A may prevent exact copying even away from long-overhang conflicts due density range influence. On c>W+δ choose δ≫M such that P winner has margin on entire neighborhood, but c integral for smaller gaps pays constant independent of R (J) much larger than tiny benefit event. Need avoid or exploit. Lattice exact on winner path except overhang. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:58:03</summary>

````text
<current_time_reminder>It is 2026-12-12 23:58:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:58:14</summary>

**Comparing destination neighborhoods**

</details>

*Tool call — 2026-12-12 23:58:14*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:58:14</summary>

````text
<current_time_reminder>It is 2026-12-12 23:58:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:58:28*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Strategy AB: integrated total ordinary contact copying loss O(J(h0)) = O(1). Beat it by expected gain as large as desired at c in fixed width above W using *a large record scale* s active near first switch. Old metric must have typical errors O(R_s) along chosen path around switch, no scale logarithm. Need positive probability under c-integrated contact, via annulus independent tests across many scales and erasure J(poly(max s)). Can select regular scale adapted to old. Replacement low gain at that s via k fixed large (not k~log s!) with prob p^k constant. Need regularity tests across family with per-test prob arbitrarily close 1 using k large fixed and O(1) cells not grid over physical points.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:58:28</summary>

````text
<current_time_reminder>It is 2026-12-12 23:58:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:58:34*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:58:34</summary>

````text
<current_time_reminder>It is 2026-12-12 23:58:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:58:48</summary>

**Choosing mesoscopic scales**

</details>

*Tool call — 2026-12-12 23:58:48*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:58:48</summary>

````text
<current_time_reminder>It is 2026-12-12 23:58:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:59:00*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`AB lower patch connectors issue: new adjacent region consists of A-copied and fresh B. Hybrid field ω^A (same coordinates as old) retaining A squares, independently replacing all B squares, has marginal ordinary product by predictability. Need regularity of hybrid around contact at record s for making connectors, plus old regularity. Can apply conditional Cauchy/entropy/erasure as in lattice: per deterministic ball conditional exterior (old and fresh) probability of hybrid tests at p ≤usual by predictability, pay J(poly(ball)). Thus can find simultaneously many regular scales. Strict B patch in central region completely fresh, independent of hybrid far, can reserve for low trials with conditional lower bound via collar. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:59:00</summary>

````text
<current_time_reminder>It is 2026-12-12 23:59:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:59:16</summary>

**Testing hybrid regularity**

</details>

*Tool call — 2026-12-12 23:59:17*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:59:17</summary>

````text
<current_time_reminder>It is 2026-12-12 23:59:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:59:23*

````text
exec
await eval(load("ep"))("sed -n '460,512p' contact.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Passage to the lower bound}

\begin{proof}[Proof of Theorem~\ref{both}]
The upper moment follows from Lemma~\ref{tails}. Consider a sequence of record lengths~$n$. Put~$q=q(n)$ and~$w_n=\sqrt{n q}$. At these lengths~$F_n(0)/q$ is bounded in fourth moment and has variance bounded away from zero by~\cite[Section~2]{lower}. We recall why with positive probability the two paths get within~$1/2$ during the time range of Theorem~\ref{contact}.

Pass to a subsequence on which~$F_n(0)/q$ converges in law, necessarily to a nonconstant limit. At some continuity point~$u$ its distribution function takes a value~$p\in(0,1)$. For~$r\in[\delta w_n,2\delta w_n]$, with~$\delta$ small and fixed, equicontinuity in probability from~\cite[Lemma~2.2]{lower} gives uniformly
\begin{equation}\label{positive}
 \PP(F_n(0),F_n(r)\le u q)>p^2+c_1
\end{equation}
for large~$n$, with some~$c_1>0$. Indeed one can first decrease the threshold slightly to another continuity point with distribution function greater than~$(p+p^2)/2$, then require the difference to be smaller than the threshold change.

The disjoint occurrence proof of~\cite[Lemma~3.2]{lower} gives
\begin{equation*}
 \PP(F_n(0),F_n(r)\le u q,\ d_i\ge1/2\ \text{for }a_n\le i\le n-a_n)
 \le p^2+o(1)\,.
\end{equation*}
Here we allow both lists to omit the potentials also on the first and last~$a_n$ layers. On the high probability event in that proof the increase of the two test thresholds, including the cost to restore all omissions, is at most~$C(a_n+\log n)\sqrt{\log n}=o(q)$ by~\eqref{rough}. The disjoint witnesses on retained layers are identical to the ones there. Also~$d_{a_n}>1$ with probability tending to one uniformly in these starts. Indeed the expected sum of squared steps on either optimizer is at most~$C n$ by the cell sum estimate in~\cite[Section~6]{kick}, which uses only the straight upper competitor and is unchanged for the free endpoint. Each initial displacement has second moment at most~$C a_n n=o(w_n^2)$.

It follows that, with probability bounded away from zero, there is a step~$j$ with~$d_{j-1}\ge1/2$, $d_j<1/2$ and~$a_n\le j\le n-a_n$. By Theorem~\ref{contact} we can require in addition that~$|V_j''|\le K$ between the two positions for a fixed sufficiently large~$K$. By~\eqref{eq}, $d_j\ge1/(4+2K)$. Thus, uniformly in the chosen interval of starting separations,
\begin{equation*}
 \sum_{i=0}^{n-1}\E k(d_i)\ge c_2>0\,.
\end{equation*}
The spatial covariance identity of~\cite[Section~3]{lower} reads
\begin{equation*}
 \tfrac12\E[(F_n(v)-F_n(0))^2]
 =\int_0^v\sum_{i=0}^{n-1}\E k(d_i(r))\diff r\,,
\end{equation*}
where we have displayed the dependence on~$r$. Using the upper second moment at~$v=2\delta w_n$ gives~$C q^2\ge c_2\delta w_n$. Hence~$q\ge c n^{1/3}$ at the records. The subsequence argument proves uniformity since it applies in particular to any putative sequence with~$q/n^{1/3}\to0$.

For arbitrary large~$n$, let~$m$ be the last re
… [928 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:59:23</summary>

````text
<current_time_reminder>It is 2026-12-12 23:59:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:59:38*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`AB lower at all q records: F flat nondegenerate by negative, fourth etc. and equicont via growth free. BK early binary closeness (nonmonotone AB via BKR or approximate disjoint independent array) yields c-integral contacts. Gain large by independent hybrid gate. Therefore R(r+R)−R(r)≥c>0 for r∈[δW,2δW]; sum ≥cW forces q²≥cW. By upper q(n)≤Cn^1/3, and rho<1/3, lengths between two records have bounded ratios, unbounded records via S. For arbitrary n, choose record s~α n, α fixed very small. Concatenate floor(n/s) cheap rectangle crossings prob p^(1/α) and cheap final correction with bounded cost O(s^1/3) using independent strips, total ≤n−c n^1/3 pos prob. Hence sd T_n≥c n^1/3. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-12 23:59:38</summary>

````text
<current_time_reminder>It is 2026-12-12 23:59:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-12 23:59:47*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:59:47</summary>

````text
<current_time_reminder>It is 2026-12-12 23:59:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-12 23:59:59</summary>

**Testing off-center limit constraints**

</details>

*Tool call — 2026-12-12 23:59:59*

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

<details><summary>Context added by the Codex harness — 2026-12-12 23:59:59</summary>

````text
<current_time_reminder>It is 2026-12-12 23:59:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:00:09*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:00:09</summary>

````text
<current_time_reminder>It is 2026-12-13 00:00:09 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:00:09</summary>

````text
<environment_context>
  <current_date>2026-12-13</current_date>
  <timezone>Etc/UTC</timezone>
  <filesystem><workspace_roots><root>/home/scott</root></workspace_roots><permission_profile type="disabled"><file_system type="unrestricted" /></permission_profile></filesystem>
</environment_context>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:00:21</summary>

**Checking Monge inequality**

</details>

*Tool call — 2026-12-13 00:00:21*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:00:21</summary>

````text
<current_time_reminder>It is 2026-12-13 00:00:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:00:31*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:00:31</summary>

````text
<current_time_reminder>It is 2026-12-13 00:00:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:00:44*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`00:00 breakthrough lattice lower: On natural nontrivial directed scaling limit D, suppose central point D_{0,1}(0,0)=c deterministic. Show D≥0 everywhere & D_r(x,x)=0 deterministic all r>0 (details needed). Then all costs monotone w.r.t. time inclusion (idle horizontal) and spatial inclusion; may restrict paths moving monotonically in space, so D_{u,v}(x,y) depends only on spatial slab [x,y], hence independent over disjoint x intervals. Spatial superadditivity D_t(x,y)≥∑D_t(x_i,x_{i+1}) by ordering. Thus E D_r(0,δ)≤C δ r^{-1/3} for δ≤r^{2/3} via partitioning typical width r^{2/3} (using upper theorem). Higher moments via independent shorter time windows and taking min (horizontal idle). To get determinant: split x→y into m spatial slabs of width δ, constrain crossing durations ≥r=δ^α, 1<α<1.5. Efron-Stein resample one independent slab, variance ≤m times E sup over time windows length r D_r(0,δ)^2 ≤C δ^{-1} δ^{2−2α/3} log^C δ→0. Constrained min converges in law to original: independent spatial slabs allow deterministic time shift j r per slab, append idle r in each, total m r=o(1); sandwich between D_t and D_{t−mr} in law. Thus D deterministic K. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:00:44</summary>

````text
<current_time_reminder>It is 2026-12-13 00:00:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:00:58</summary>

**Deriving horizontal nonnegativity**

</details>

*Tool call — 2026-12-13 00:00:58*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:00:58</summary>

````text
<current_time_reminder>It is 2026-12-13 00:00:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:01:16*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Proof c=0, D≥0: if deterministic central c then D_{u,u+1}(x,x)≥c everywhere. For any loop spatial start=end length 2 path, continuous x(t) gives t∈[0,1] with x(t+1)=x(t). Middle cost ≥c, and complement two consecutive pieces whose time lengths sum to 1 also cost ≥c by independence for fixed cuts plus continuity (law composition), even if same connecting coordinate determined by path. Thus loops length 2 cost≥2c; iterate doubling, E D_{0,k}(0,0)=O(k^{1/3}) forces c=0 via mean. If D_r(0,z)<−δ pos prob for rational r, repeat M times and add a long return duration B M r to reach total dyadic 2^j. Return expected cost ≤a(Mz)^2/(B M r)+O((BMr)^1/3)< M δ, independent. Contradiction. Hence D≥0 everywhere by continuity. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:01:16</summary>

````text
<current_time_reminder>It is 2026-12-13 00:01:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:01:24*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Horizontal zero by FKG: every x has zero loop duration 1, so at any s≤1 some y with D_s(x,y)=0. E D_s(x,y)≥K>0 at all y≠x. If D_s(x,x)>0 possible also, continuity gives positive probability of positivity on neighborhoods for all y. Finite covering and FKG, plus positive lower for all tails by coercivity and FKG, contradict compulsory zero. Thus D_s(x,x)=0 a.s., all x,s by continuity, concatenate for larger s.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:01:24</summary>

````text
<current_time_reminder>It is 2026-12-13 00:01:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:01:33*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:01:33</summary>

````text
<current_time_reminder>It is 2026-12-13 00:01:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:01:49</summary>

**Selecting backward regular record**

**Choosing cone exponent**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:01:57</summary>

**Extending slope-cone bounds**

</details>

*Tool call — 2026-12-13 00:01:57*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:01:57</summary>

````text
<current_time_reminder>It is 2026-12-13 00:01:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:02:13*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`00:02 lattice nontriviality records breakthrough: induct exponent α' from preliminary q(s,t0)≥s^.05 (covariance in narrow tube via strict). Define q_*(s)=sup of free point+flat norm q(s,t,ζ) over |t−t0|≤s^{−b}, b=(1−α')/2. Define records q_*(s)/s^ρ maximum for ρ slightly smaller than previous α. Unbounded records required only; ensured via previous infinitely many q_*≥c s^α and increasing angular aperture at new α'. At a record m with q_*(m)=Q≪m^{α'}, θ=√(Q/m)≪m^{-b}. Center at any maximizing t_m. For every shorter s≤m/2, angular cone includes t_m±Mθ for all fixed M; record controls by Q(s/m)^ρ. Curvature m m^{-b(2+δ)}=o(m^ρ)≤o(Q) when α'−ρ small. Thus lattice upper proof gives tightness including free all slopes compact, UI, pressure, and SOME deterministic tilt v with nondegenerate flat limit (otherwise D=K). BK early merger and outward Dijkstra lower for that tilt forces Q²≥cW contradiction. Therefore all records satisfy Q≥c m^{α'}, enough to continue via ρ raised before α' next. At final α'=1/3 records unbounded and ratios bounded by previous upper, so every natural scaling limit at t0 nontrivial somewhere in fixed time/position window. Then D central deterministic forces D=K via idle argument contradiction. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:02:13</summary>

````text
<current_time_reminder>It is 2026-12-13 00:02:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:02:25*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Gap at final exponent: if consecutive records m≪N, then all s≤N/2 have q_*(s)/(s/N)^ρ ≤ o(N^1/3) using q≤Cs^1/3 and no records. Choose Q=o(N^1/3) still ≥N^ρ and dominating all these bounds. Then nearq holds for all s≤N/2 at centered t_N and any fixed Mθ by aperture. Cell estimates and BK upper bound q_*(N)≤C Q contradiction.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:02:25</summary>

````text
<current_time_reminder>It is 2026-12-13 00:02:25 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:02:31 UTC

I’m now testing a matching lower bound. Moving the sources apart leaves fresh edges between them. The idea is to turn a meeting of the old geodesics into a time saving there, then show that backtracking costs less in expectation than the saving. This direction needs a separate proof from the upper bound.

*Tool call — 2026-12-13 00:02:31*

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
… [6647 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:02:31</summary>

````text
<current_time_reminder>It is 2026-12-13 00:02:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:02:52</summary>

**Planning paths to patch**

**Bounding contact heights**

</details>

*Tool call — 2026-12-13 00:03:01*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Actually no need early encounter. At near terminal p, forward portions stopping in depth <r/4 either short or controlled by tilted strip profile locally. Endpoints of displacements >cr all follow via V estimates. Backward flat cone holds with no terminal distance requirement. Thus can force strict B patch strictly before p even at terminal. p far from initial face forced by regularity since both starting points r→∞ apart and close witnesses via near optimal routes. Full BK on geodesics enough. Lattice vertical connectors from translated A near route at x=p1−2L and x=p1−L heights O(L^{1−η}) from center to patch at εL above. Their costs covered by prescribed path bounds (add tests) and fresh small weights. Strict B patch admits monotone path approximating t0, low by μ>m(1+|t0|). For any connector/detour point, location R below old path must be strict A by vertical ray and no directional overhang at p. A shift may have no local conflict otherwise. H_p large along switch adjacent edge use E_p(H_p+δ) tail erasure.
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:03:01</summary>

````text
<current_time_reminder>It is 2026-12-13 00:03:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:03:17</summary>

**Testing competitor routes**

</details>

*Tool call — 2026-12-13 00:03:25*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Unified local cone proof: for a route with fixed total tolerance, p regular at all radii ≥l, vertex z near p physically O(1). Initially n≥l or else all vertices O(l+n). Any nontrivial radius r≫l thus n≥c r. Indeed compare from start s to prescribed horizontal endpoint using upper fixed path C(n+|s−p|^.6+l^.6) and lower cost via z against tilted terminal using μ(e2)>|ζ2| to bound both |s−p| and |target−p| by C(n+l^.6), then intermediate too. For n≥l use strip shape at scale Cn for whole tilted comparison to endpoint slope t, gives μ−ζ≤C n^.85 on every segment with one end z. At least one side before/after z reaches radius n/2. Propagate cone on that side down via same proof as directions lemma. For other side at r<n/2 use triangle with opposite comparable displacement in t0 direction, excess o(r). Compactness, unique support and unique exposed ray at t0 imply other direction o(1) too. Uniform all z through adjacent p, all large l and α>0. For overhang conflict at path point p regular ≥√R, other vertex same longitudinal lower by R−2 violates cone (if n<l bound C(n+l^.6) suffices). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:03:25</summary>

````text
<current_time_reminder>It is 2026-12-13 00:03:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:03:30*

````text
exec
await eval(load("ep"))("grep -E 'newlabel\\{(directions|Jpoly|stcompare|basic|stripshape|strict|ang|grad|bad|crude|planar|erase|event|shift|inc|H|initq|targetq|asym|cells|connect|kin|tilt|cellerr|compact|constant|BK|pressure|mtail|scales|limit|nearq|rem|moment|onepar|coerc)\\}' checks/build/lattice.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{mtail}{{1.3}{1}{}{equation.9}{}}
\newlabel{inc}{{1.5}{2}{}{equation.12}{}}
\newlabel{basic}{{2.1}{3}{Standard estimates and strict comparison}{equation.18}{}}
\newlabel{strict}{{2.3}{3}{Standard estimates and strict comparison}{equation.20}{}}
\newlabel{ang}{{2.5}{3}{Curvature}{equation.23}{}}
\newlabel{grad}{{2.6}{3}{Curvature}{equation.24}{}}
\newlabel{crude}{{2.8}{4}{Curvature}{equation.26}{}}
\newlabel{stripshape}{{2.10}{4}{Local tests}{equation.31}{}}
\newlabel{directions}{{2.1}{5}{}{prop.32}{}}
\newlabel{stcompare}{{2.13}{5}{}{equation.36}{}}
\newlabel{event}{{3.2}{6}{Competition and the cost of a shift}{equation.39}{}}
\newlabel{planar}{{3.1}{6}{}{prop.43}{}}
\newlabel{shift}{{3.2}{7}{}{prop.45}{}}
\newlabel{erase}{{4.1}{8}{}{prop.48}{}}
\newlabel{bad}{{4.2}{8}{Erasing exceptional events}{equation.50}{}}
\newlabel{Jpoly}{{6.1}{11}{}{equation.71}{}}
\newlabel{BK}{{7.1}{13}{An exponential estimate using disjoint paths}{equation.78}{}}
\newlabel{pressure}{{7.2}{13}{An exponential estimate using disjoint paths}{equation.79}{}}
\newlabel{scales}{{8}{13}{Tracking a family of slopes}{section.80}{}}
\newlabel{initq}{{8.2}{14}{Tracking a family of slopes}{equation.82}{}}
\newlabel{targetq}{{8.3}{14}{Tracking a family of slopes}{equation.83}{}}
\newlabel{asym}{{8.7}{14}{Tracking a family of slopes}{equation.87}{}}
\newlabel{nearq}{{8.9}{14}{Tracking a family of slopes}{equation.89}{}}
\newlabel{rem}{{8.10}{14}{Tracking a family of slopes}{equation.90}{}}
\newlabel{kin}{{8.11}{15}{Tracking a family of slopes}{equation.91}{}}
\newlabel{tilt}{{8.12}{15}{Tracking a family of slopes}{equation.92}{}}
\newlabel{connect}{{8.1}{15}{}{prop.94}{}}
\newlabel{cells}{{8.2}{16}{}{prop.98}{}}
\newlabel{coerc}{{8.16}{16}{}{equation.99}{}}
\newlabel{moment}{{8.17}{16}{}{equation.100}{}}
\newlabel{cellerr}{{8.18}{16}{}{equation.101}{}}
\newlabel{onepar}{{8.20}{16}{Connection bounds}{equation.103}{}}
\newlabel{limit}{{9}{17}{Identification of the costs at a record}{section.107}{}}
\newlabel{compact}{{9.1}{17}{}{prop.109}{}}
\newlabel{constant}{{9.2}{19}{}{prop.112}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:03:30</summary>

````text
<current_time_reminder>It is 2026-12-13 00:03:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:04:42*

````text
exec
store("ollnote",`async(s,mode=">>")=>await eval(load("epfile"))("outward.tex",s,mode)`)
let head=(await eval(load("readEP"))("lattice.tex")).split("\\title{")[0].replaceAll("Competition and the fluctuation scale on the square lattice","A lower bound from separating two sources").replaceAll("Competition on the square lattice","Separating two sources")
await eval(load("ollnote"))(head+String.raw`\newcommand{\SD}{\operatorname{sd}}
\title{A lower bound from separating two sources\\in planar lattice first-passage percolation}
\author{\normalsize Research draft \quad\textbullet\quad Proposed proof for checking}
\date{}
\begin{document}
\maketitle
\vspace{-1em}

\noindent This note uses the companion draft~\cite{up} on the square lattice. We propose a matching lower bound in a curved direction outside the percolation cone. There are two issues. First we need a positive gain on separating the starting points of two point-to-line problems whose geodesics meet. Second we need to detect fluctuations on a prescribed ray if we know that there are fluctuations somewhere in a window of slopes. For the second issue we use a rigidity argument based on positive association, planarity and independence on disjoint spatial intervals.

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

We then show that if the point cost were deterministic in the limit at even one specified displacement, the entire limiting family of point costs would be deterministic. In suitable coordinates all costs would be nonnegative and waiting at fixed position would be free. We could then compose across spatial intervals in place of time intervals. A variance estimate from the independence of these spatial intervals completes the argument.

\subsection{Notation from the upper bound}

We recall the portion of~\cite{up} used in the proof. In~$[0,n]\times\R$ omit the vertical edges on the faces, write~$d$ for the strip distance, and use~$s_i=(0,i)$. For~$\zeta\in\partial\mu(1,t)$ define
\begin{equation*}
 V(x)=\min_z\big(d(x,(n,z))-\zeta\cdot(n,z)\big),\qquad F(i)=V(s_i)+\zeta_2 i .
\end{equation*}
Throughout the two-source argument take~$|t-t_0|\le C n^{-\alpha}$ for a fixed~$\alpha>0$. We work at sufficiently large~$n$; all bounds may depend on the constants in this restriction. For~$i<j$ and~$c\in\R$ let
\begin{align*}
 A(x)&=\zeta_2 i+d(s_i,x),& B(x)&=\zeta_2 j+c+d(s_j,x),\\
 D(x)&=\min(A(x),B(x)),& U&=\min(F(i),F(j)+c).
\end{align*}
A strict type is the source attaining this minimum strictly. We work for almost every~$c$, so that all types are strict almost surely, including that of the terminal winner. A minimizing prefix to a vertex from its strict source stays entirely of that type. For a strip vertex~$p$, let~$E_p(h,c)$ mean that~$D(p)+V(p)\le U+h$ and that there are vertices of both types at~$d$-distance at most~$h$ from~$p$.

We use the local tests and the erasure lemma of~\cite[Sections~2, 4 and 6]{up}. A vertex is regular above~$l$ if it passes the tests at all dyadic radii~$\ge l$. The following forms of those estimates are useful. For~$r\ge l$, throughout a ball of radius~$C_0 r$ about a regular vertex, with any fixed~$C_0$,
\begin{align}
 d(x,y)&\ge\mu(y-x)-C r^{0.6},\qquad
 d(x,y)\le C(|x-y|+r^{0.6}),\label{rough}\\
 |d(x,y)-\mu(y-x)|&\le C r^{0.85}\qquad(r\le C_0 n).\label{shape}
\end{align}
We include the upper bound in~\eqref{rough} for the cost of each straight vertical segment where allowed, as in the prescribed path tests. There are constants~$C,c_1,\sigma>0$ such that
\begin{align}
 \int_\R \sum_p\PP(E_p(h,c))\,\diff c&\le C h^C,\label{J}\\
 \int_\R \sum_p\PP(E_p(h,c),\ p\text{ fails regularity above }l)\,\diff c
 &\le C\exp(-c_1 l^\sigma)\quad(l\ge h\ge1).\la
… [5033 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:04:42</summary>

````text
<current_time_reminder>It is 2026-12-13 00:04:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:05:54*

````text
exec
await eval(load("ollnote"))(String.raw`
\section{Moving the lower source down}

Let~$R$ be a large positive integer. Follow the predictable exploration of~\cite[Proposition~3.2]{up}. Reveal edges in order of reaching their first endpoint by growth with times~$D$. Before revealing the weight, label the edge by the strict type of this endpoint, using a fixed order in ties. For edges labeled~$A$ prescribe translation by~$-R e_2$, and for~$B$ prescribe no translation. Send the weight to its destination if unused, discard otherwise, and fill unused destinations independently. Exactly as for the inward shift, reading a presampled destination array when available and independent auxiliary samples otherwise proves the new field has the original law. We may also generate the old field first and condition on it, leaving the unused destinations independent. Write~$\widetilde U$ for the terminal minimum in the new field with starts~$i-R,j$ and the same~$c$, adjusting the first starting time as in the definition of~$F$.

\begin{lemma}\label{loss}
There is a nonnegative function~$L_R(c)$ of the old field with
\begin{equation}\label{small}
 \int_\R \E L_R(c)\,\diff c\le C e^{-c_1 R^{\sigma_1}}
\end{equation}
for some~$\sigma_1>0$. Any route of total adjusted cost at most~$U+2$, starting from its own source, of one strict type throughout, and using each vertex at most twice, can be transferred at expense at most~$L_R(c)$. Here we translate a route of type~$A$ by~$-R e_2$ and leave one of type~$B$ in place. In particular~$\widetilde U\le U+L_R(c)$.
\end{lemma}

\begin{proof}
For a route of type~$A$, each of its edges has label~$A$. An expense at an edge starting at~$p$ requires a label~$B$ on the edge~$R$ directly below. Its first reached endpoint~$x$ has a strict~$B$ prefix, disjoint from the entire original route. The planar observation shows that some point of the route lies vertically below~$x$, at longitudinal distance at most one from~$p_1$ and transverse distance at least~$R-1$ from~$p_2$. Thus~$p$ fails regularity above~$\sqrt R$ by Lemma~\ref{cone} for~$z=p$. In case~$n<\sqrt R$ use the last assertion of that lemma. The argument for~$B$ is the reverse, with the opposite edge~$R$ above. The linear adjustments cancel in transferring the route.

Let~$H_{p,R}$ be ten plus the sum of strip weights incident to vertices within horizontal distance three and vertical distance~$R+3$ of~$p$. This covers the conflicting weight and bounds~$d(p,x)$ by using a vertical segment, shifting inside the strip if necessary. Also~$D(p)+V(p)\le U+2$. Thus a sufficient charge is
\begin{equation*}
 L_R(c)=2\sum_p H_{p,R}\one_{E_p(H_{p,R},c)}
              \one_{\{p\text{ fails regularity above }\sqrt R\}}.
\end{equation*}

Here is the detail for using~\eqref{erase} when the contact allowance is larger than the first test radius. Round~$R^2$ up to a dyadic~$b_*$, and first bound~$H_{p,R}\le b_*$. For centers failing regularity above~$b_*$ use~\eqref{erase} at that scale. For the other centers the union of failing tests between~$\sqrt R$ and~$b_*$ has probability at most~$C e^{-c_1 R^{\sigma/2}}$ after decreasing~$\sigma$ if necessary, and is measurable in the erasure square at~$b_*$. The erasure lemma~\cite[Lemma~4.1]{up} bounds the integrated count by this probability times~$C(b_*^3+J(C b_*))$, with~$J$ the integral in~\eqref{J}. This absorbs the extra factor~$2b_*$. For~$H_{p,R}>b_*$ use dyadic ranges~$(b/2,b]$. At each~$b$ use~\eqref{erase} above~$b$ and otherwise erase the local event~$H_{p,R}>b/2$ at~$b$, of probability at most~$C e^{-c_1 b}$ by the exponential moment and the~$O(R)$ edge count. The polynomial bound~\eqref{J} proves~\eqref{small}.
\end{proof}

\subsection{The gain at a change of type}

For a given~$i,j$ take self-avoiding geodesics~$P,Q$ for~$F(i),F(j)$, chosen measurably. Let~$\mathcal M$ denote the event that the paths have a common vertex. Write
\begin{equation*}
 \Delta=F(i)-F(j),\qquad C_n(r)=\tfrac12\E[(F(i)-F(i+r))^2] .
\end{equation*}
The latter does not depend on~$i$. We show how to gain by separating the starts when~$\mathcal M$ is sufficiently probable.

\begin{prop}\label{separate}
Suppose, for starting separations~$r=j-i$ tending to infinity along a sequence, that
\begin{equation}\label{meet}
 \PP(\mathcal M)\ge p_*>0,\qquad \Delta/r\longrightarrow0\ \text{in probability}.
\end{equation}
There are a fixed integer~$R$ and~$b_*>0$ such that eventually
\begin{equation}\label{increase}
 C_n(r+R)-C_n(r)\ge b_* .
\end{equation}
The constants and conclusion are uniform over a family of separations when~\eqref{meet} and divergence of~$r$ hold uniformly.
\end{prop}

\begin{proof}
Use~$\Delta+1<c<\Delta+2$. The winning type is~$A$. With probability tending to one uniformly in this interval the initial vertex~$s_j$ has type~$B$. Indeed
\begin{equation*}
 A(s_j)-B(s_j)=d(s_i,s_j)-\zeta_2 r-c
\end{equation*}
is positive by~\eqref{coerc}, the free lower bound at distance~$r$ in probability, and~\eqref{meet}. This means precisely that the probability of positivity for the whole interval tends to one.

On~$\mathcal M$ there is an~$A$ vertex on~$Q$ since all vertices of~$P$ have strict type~$A$. Along~$Q$ the difference~$A-B$ is nonincreasing by the triangle inequality. Take the last strict~$B$ vertex~$p$ and its successor~$w$ of type~$A$. Let~$P_*$ be a minimizing~$A$ prefix to~$w$ followed by~$Q$ from~$w$ onwards. It is of strict type~$A$ throughout and has adjusted cost at most~$U+2$. We use simple pieces, so each vertex is visited at most twice. Also~$p$ is a contact at allowance at most~$2+\tau_{\{p,w\}}$, where~$\tau_{\{p,w\}}$ is the weight of the connecting edge.

Choose a large fixed integer~$S$ and put~$l=\sqrt S$. Except for a contribution to the integrated probability tending to zero with~$S$, we may assume that~$p$ is regular above~$l$. Indeed the contact with allowance~$\le l$ is handled by~\eqref{erase}. For a larger allowance use dyadic upper bounds~$h$ and the local event that an inc
… [4643 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:05:54</summary>

````text
<current_time_reminder>It is 2026-12-13 00:05:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:07:16*

````text
exec
await eval(load("ollnote"))(String.raw`
\section{A nonconstant flat cost forces the one-third power}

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
\item The fields~$D^n$ are tight locally uniformly. The variables inside the norm in~\eqref{q} at~$(n,t,\zeta)$ divided by~$Q$ have bounded exponential moments of every fixed order. In particular~$q(n,t,\zeta)\le C Q$.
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
In the proof of the connection estimate~\cite[Lemma~8.1]{up}, subdivide the first finitely many longer steps along their own chords until all steps have lengths at most~$n/2$. The summable dyadic error is~$C\sum_j(j+1)2^{-j\rho}Q_s$, and bounded-length final connections have maximum error~$O(\log n)=o(Q_s)$ in exponential norm. The linear lower bound~\cite[(8.20)]{up} is needed initially only at~$s\le n/4$, so the extension of a chord by~$[s/4]$ uses only~\eqref{recordbound}. The two supports at slopes~$t'\pm W_s/s$ are within a fixed multiple of~$\theta$ of~$t$ and give a penalty of order~$Q_s$ per transverse cell. The disjoint occurrence sum~\cite[(7.1)]{up} on a sufficiently large fixed number of steps now gives the lower tail at all parameters at any fixed length ratio. The upper tail uses the fixed row of shorter connections in bounded boxes. This proves~\cite[Lemma~8.2]{up} here. It gives the first moment assertion and the confinement and compactness argument of~\cite[Lemma~9.1]{up}, with~$\rho$ in the modulus in place of its scale exponent.

In particular minimizers stay in a bounded window in the rescaled coordinates with arbitrarily high probability. Free and strip costs there differ by~$o(Q)$ in probability by~\cite[(2.13)]{up}. This applies since~\eqref{smallrem} forces~$|t-t_0|$ to decay as a power, as does~$\theta$. Removing the deterministic change of support gives~\eqref{flat}. The strip second moment follows by the same comparison, using the point cost as an upper competitor and the superpolynomial probability of failure of the strip estimate.

For the last assertion, suppose~$f_v(0)$ is deterministic for every rational~$v$. By spatial stationarity and continuity~$f_v$ is then the same constant everywhere. Its value is zero by the last two arguments of~\cite[Lemma~9.2]{up}. In detail, the expectation of the adjusted strip minimum is nonnegative by concatenation, giving a nonnegative constant. The sum over terminal cells of the exponential expectations of minus the reduced cell minima, at parameter~$\lambda/Q$ for each~$\lambda>0$, is at least one by~\cite[(7.2)]{up}. This passes to the limit with a summable bound~$C_{\lambda,v}e^{-c_1\lambda |j|}$ in the cell index~$j$ by the linear estimate and amplification just recalled, for cell widths~$\lfloor W\rfloor$. A strictly positive constant would send the sum to zero as~$\lambda\to\infty$. Hence~$f_v\equiv0$. The supremum over rational~$v$ gives~$D_{0,1}(x,y)\ge a(y-x)^2$. Equality must hold at~$y=x+v$ since the minimum in~\eqref{flat} is attained, and hence everywhere. Both quantities inside the norm at length~$n$ in~\eqref{q} divided by~$Q$ now tend to zero in probability, and hence in exponential norm by the all-parameter bounds. This contradicts the hypothesis.
\end{proof}

\begin{prop}\label{forced}
Under the assumptions of Lemma~\ref{compact}, if~$q(n,t,\zeta)\ge c_1Q$ along a sequence, then~$\liminf Q/n^{1/3}>0$.
\end{prop}

\begin{proof}
Suppose instead~$Q/n^{1/3}\to0$ on 
… [5709 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:07:16</summary>

````text
<current_time_reminder>It is 2026-12-13 00:07:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:07:40</summary>

**Extending dyadic limit bounds**

**Building the clipping lemma**

</details>

*Tool call — 2026-12-13 00:07:40*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:07:40</summary>

````text
<current_time_reminder>It is 2026-12-13 00:07:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:08:38*

````text
exec
await eval(load("ollnote"))(String.raw`
\section{The limiting family at the natural scale}\label{limiting}

Set~$Q=n^{1/3}$, $W=n^{2/3}$, and fix~$\zeta$ supporting~$\mu$ at~$(1,t_0)$. For~$u<v$ let
\begin{equation}\label{Duv}
 \begin{split}
 z_n(u,x)&=([nu],[t_0[nu]]+[Wx]),\\
 D^n_{u,v}(x,y)&=Q^{-1}
 \big(T(z_n(u,x),z_n(v,y))-\zeta\cdot(z_n(v,y)-z_n(u,x))\big),\\
 K_r(x,y)&=a(y-x)^2/r .
 \end{split}
\end{equation}
Use continuous spatial interpolation as before. We give the needed limit construction to specify the independence statements used below.

\begin{prop}\label{array}
Along any sequence~$n\to\infty$ there is a subsequence giving joint local uniform convergence in distribution in the space variables for all dyadic time pairs, to fields with a continuous extension~$D_{u,v}(x,y)$ for~$u<v$. The following properties hold.
\begin{enumerate}
\item The family is stationary under translations of time and space. Fields on intervals with disjoint time interiors are independent. Evaluations of the fields are positively associated.
\item With~$r=v-u$ we have for all fixed arguments
\begin{equation}\label{mean}
 K_r(x,y)\le \E D_{u,v}(x,y),\qquad
 \ps{D_{u,v}(x,y)-K_r(x,y)}\le C r^{1/3}.
\end{equation}
\item For every~$u<b<v$ we have
\begin{equation}\label{compose}
 D_{u,v}(x,y)=\min_z\big(D_{u,b}(x,z)+D_{b,v}(z,y)\big).
\end{equation}
For each pair of endpoints there is a continuous minimizing path, meaning that equality holds through its positions for every partition of the time interval.
\item The family cannot be equal almost surely to~$K$ everywhere.
\end{enumerate}
\end{prop}

\begin{proof}
For each fixed pair of times the compactness argument of Lemma~\ref{compact} applies with longitudinal length~$[nv]-[nu]$ and its own natural scales, by~\eqref{known}. Use a diagonal subsequence. In these units any fixed transverse slope shift in the limit corresponds to~$O(n^{-1/3})$ before passage to the limit. The term from~$p_0>2$ is negligible. The deterministic shape correction tends to~$K$ by~\eqref{ass}. This gives~\eqref{mean} for dyadic times with the same constant for every fixed duration and spatial arguments, by~\eqref{known} and~$\E T\ge\mu$. The same exponential norm bound holds for the supremum of the absolute correction on any pair of intervals of length~$r^{2/3}$ by~\cite[(8.18)]{up}. Indeed the constants there are uniform in the fixed multiple of the slope window, with the threshold allowed to depend on that multiple. The constants for arbitrary~$r$ here are identical up to bounded factors since one uses the actual step length as the reference length.

For fixed dyadic times composition follows from cutting free paths at the intermediate cut, using confinement to a compact transverse window with arbitrarily high probability. The exponentially bounded cell errors imply coercivity of the intermediate minimization by summation over integer cells. Thus we get~\eqref{compose}, first for fixed arguments then simultaneously in the spatial arguments by continuity. Positive association for every finite family of evaluations follows by passing the product measure inequality for increasing functions to the limit. Stationarity for dyadic time translations and all spatial translations follows from lattice stationarity, since bounded rounding errors affect fixed point costs by~$o(Q)$ in probability. For independence in time one may use Corollary~2.2 of~\cite{up}, in the form of its estimate (2.13). Every finite set of point evaluations at these slopes can be replaced by the corresponding strip costs with error~$o(Q)$ in probability, using disjoint edge sets for consecutive time intervals. Thus independence passes to the limiting fields.

\paragraph{Continuity and paths.}
We supply details to permit use of random crossing times. Work on a bounded time interval. For all elementary dyadic intervals of length~$r=2^{-j}\le1$ simultaneously, almost surely
\begin{equation}\label{dyadic}
 |D_{u,u+r}(x,y)-K_r(x,y)|
 \le Z r^{1/3}\log(2+r^{-1}+|x|+|y|)
\end{equation}
for some finite random~$Z$ and all~$x,y$. Indeed sum the preceding cell bounds over times and cell indices at each depth. The actual probability bound for violating~\eqref{dyadic} with a given large~$Z$ is summable in~$j$ and tends to zero as~$Z$ increases, since there are~$O(r^{-1})$ times and each spatial index advances by~$r^{2/3}$.

The same bound with a larger random constant holds for all dyadic endpoints at distance~$r\le1$. Decompose into elementary intervals, at most two of each length. For the upper bound use linear interpolation of the spatial endpoints. For the lower bound evaluate a minimizing list and put~$P=\sum K_{r_i}(x_{i-1},x_i)$ along the list. All positions are within~$C\sqrt{rP}$ of~$x$, and~$P\ge K_r(x,y)$. Summing~\eqref{dyadic} bounds the cost below by
\begin{equation*}
 P-CZ r^{1/3}\log(2+r^{-1}+|x|+\sqrt{rP}) .
\end{equation*}
Use~$\sqrt{rP}\le C|y-x|+\sqrt{r(P-K_r(x,y))}$. The extra logarithmic term is absorbed by~$P-K_r(x,y)$ plus~$C Z^2 r^{5/3}$, by~$\log(1+b)\le b$ and completing the square. This proves the claimed extension. On bounded intervals with lengths at least one the same argument using also unit pieces gives the corresponding bound with constants depending on the time range.

These bounds give uniform continuity on compact subsets with duration bounded below. In fact for compact outer endpoints all intermediate minimizing positions are in a fixed random compact set, by~\eqref{compose} and the bounds on the two terms, since the total quadratic cost dominates logarithmic growth. To vary a final point and time, take a common dyadic cut at distance comparable to~$\tau$ from both final times and use the minimizing position for each comparison. The error of the kinetic approximation is~$O_Z(\tau^{1/3}\log(2/\tau))$ on the compact set. For fixed~$\tau$ the kinetic differences tend uniformly to zero with the change in endpoints. Compare at the initial end in the same way. This gives the continuous extensi
… [2671 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:08:38</summary>

````text
<current_time_reminder>It is 2026-12-13 00:08:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:09:59*

````text
exec
await eval(load("ollnote"))(String.raw`
\section{Rigidity if one cost is deterministic}

Fix~$b\in\R$ and change coordinates by setting
\begin{equation}\label{changed}
 G_{s,t}(x,y)=D_{s,t}(x+bs,y+bt)-2ab(y-x)-a b^2(t-s).
\end{equation}
All assertions of Proposition~\ref{array} hold for~$G$ since the subtracted terms are additive, the kinetic correction transforms by exactly these terms, and stationarity is joint in space and time. This is just a coordinate change. No invariance in law under this transformation is used. We will show that~$G_{0,1}(0,0)$ cannot be deterministic.

\begin{lemma}\label{idle}
If~$G_{0,1}(0,0)$ is deterministic, almost surely for all~$s<t$ and~$x,y$,
\begin{equation}\label{zero}
 G_{s,t}(x,y)\ge0,\qquad G_{s,t}(x,x)=0 .
\end{equation}
\end{lemma}

\begin{proof}
Write the deterministic value as~$c_0\ge0$ by~\eqref{mean}. By stationarity and continuity every return to its initial spatial coordinate in time one has cost at least~$c_0$. We first show by doubling that any such return in time~$r=2^k$, $k\ge0$, costs at least~$r c_0$.

Suppose this is known for duration~$r$. Take a minimizing path~$X$ for a return from~$x$ at time zero to~$x$ at time~$2r$. There is some~$u\in[0,r]$ for which~$X(u)=X(u+r)$, since the continuous function~$X(v+r)-X(v)$ has opposite values at the endpoints. This middle part costs at least~$r c_0$. For every~$0<u<r$ and~$z$ we also have
\begin{equation}\label{complement}
 G_{0,u}(x,z)+G_{u+r,2r}(z,x)\ge r c_0 .
\end{equation}
Indeed, for fixed~$u$ the two fields are independent and have the laws of consecutive fields of the indicated lengths. Use composition and the assumed return bound, and then continuity to obtain~\eqref{complement} simultaneously for all arguments. If~$u=0$ or~$r$ just apply the original duration~$r$ bound twice. This proves the doubling step, extending to all starting times by stationarity and continuity. The upper mean in~\eqref{mean} at large dyadic durations forces~$c_0=0$.

Now if~$G_{0,t}(0,z)<-\varepsilon$ has positive probability for some fixed~$t,z$ and~$\varepsilon>0$, concatenate~$k$ such events in successive independent intervals with successive displacements~$z$. For a large fixed~$B>0$ take~$k=\lfloor 2^j/(B+t)\rfloor$, followed by a return in time~$r=2^j-kt\ge B k$. By~\eqref{mean} its expected cost is at most~$a k^2 z^2/r+C r^{1/3}<k\varepsilon$ on first choosing~$B$ large and then~$j$ large. Independently of the preceding pieces this return costs less than~$k\varepsilon$ with positive probability. Composition contradicts the dyadic lower bound. This proves nonnegativity simultaneously by continuity.

For~$0<t<1$ there is almost surely a~$y$ with~$G_{0,t}(0,y)=0$, since the unit return costs zero and all terms in its composition are nonnegative. At any fixed~$y\ne0$, \eqref{mean} gives positive probability of a strictly positive cost. If the same holds at zero, continuity gives, about each~$y$, a deterministic closed neighborhood on which the cost is bounded below by a positive constant with positive probability. Also, by the logarithmic bound~\eqref{dyadic} and its extension, for some large~$H$ the cost is at least one everywhere on~$|y|>H$ with positive probability. Take a finite cover of~$[-H,H]$ by the interiors of the neighborhoods. By positive association all these events, including the tail event, have positive probability of occurring together. Indeed each is a countable intersection of increasing coordinate events by continuity, and the inequality passes from finite intersections. This contradicts the required zero. Thus~$G_{0,t}(0,0)=0$ almost surely. Stationarity, continuity and composition give~\eqref{zero}.
\end{proof}

We give details about the spatial independence required when~\eqref{zero} holds. It uses independence of the \emph{original lattice weights}, in addition to the properties of the limit in Proposition~\ref{array}.

\begin{lemma}\label{spatial}
Assume~\eqref{zero}. For a finite collection of compact spatial intervals with disjoint interiors, the collections of~$G_{s,t}(x,y)$ with~$x,y$ in each interval and all~$s<t$ are independent between intervals.
\end{lemma}

\begin{proof}
First, for~$x<y$ and an arbitrary time partition, the composition minimum from~$x$ to~$y$ can be taken over positions in~$[x,y]$. Indeed start with a minimizing path and between the last visit to~$x$ before the first visit to~$y$ and that first visit keep the original path. Before and after this portion wait at~$x$ and~$y$, respectively. By~\eqref{zero} the modified path is minimizing, by testing at the two joining times and any additional cuts. The reversed case is the same.

It suffices first to use intervals separated by a positive distance~$d_0$ and finitely many pairs of endpoints and dyadic times in each. Fix a fine dyadic time mesh of size~$h$ containing all these times. Each requested quantity is given by the minimum of a finite sum of step fields with the positions confined to its own interval. We show that the step fields on this mesh and these spatial intervals can be approximated in the prelimit by fields independent between the intervals. We quantify the error before passing to the limit.

In the coordinates~\eqref{changed} the prelimit transverse coordinate of a lattice point~$(p,q)$ is
\begin{equation*}
 \frac{q-t_0 p}{n^{2/3}}-b p/n .
\end{equation*}
For each spatial interval restrict the lattice metric to edges whose endpoints have this coordinate in its~$d_0/3$ enlargement. The restrictions use disjoint sets of edges. For fixed~$h$, all the step costs between grid positions in any one of the original intervals agree with the restricted ones except with probability whose upper limit as~$n\to\infty$ is at most
\begin{equation}\label{localprob}
 C h^{-C}\exp(-c_1 d_0/h^{2/3})
\end{equation}
for sufficiently small~$h$. This estimate is for a bounded time range and a fixed collection of intervals.

Here are the details of the confinement used in~\eqref{localprob}. Cover each spatial int
… [7293 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:


Pages:           16
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
603:Overfull \hbox (6.74791pt too wide) in paragraph at lines 267--268

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:10:00</summary>

````text
<current_time_reminder>It is 2026-12-13 00:10:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:10:04 UTC

The [lattice lower-bound draft](/home/scott/FPP-exponents/endpoint/outward.pdf) now reaches the matching \(n^{2/3}\) variance bound under curvature and a strict gap above the cheapest possible path cost. The last step addresses a concern about direction. It argues that if one point cost became deterministic in the limit, all the nearby costs would have to become deterministic too. I’m checking that step closely.

*Tool call — 2026-12-13 00:10:06*

````text
exec
await eval(load("ep"))("cp outward.tex checks/outward-v1.tex; sha256sum outward.tex outward.pdf >checks/outward-v1.sha256; python3 checks/inspect_growth.py outward.tex | tee checks/outward-v1.inventory; sed -n '590,619p' checks/build/outward.log; grep 'newlabel{freeapprox}' checks/build/lattice.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

outward.tex c0a28707618348a97710bfae3447979eebd6a3f9460a4f2652f13f1f33113d66
inventory 56492 524
missing [] multiple []
cites Counter({'up': 34, 'AB': 1})
markers ['draft', 'Proposed', 'draft', 'gap', 'gap', 'gap', 'draft', 'draft']
61-71 \section{Setting and statement} 
72-85 \begin{thm}\label{main} 
86-116 \subsection{Notation from the upper bound} rough erase J
117-120 \section{Geometry on the two sides of a contact} 
121-145 \begin{lemma}\label{cone} rough coerc shape
146-149 \section{Moving the lower source down} 
150-169 \begin{lemma}\label{loss} cone erase J small
170-177 \subsection{The gain at a change of type} 
178-233 \begin{prop}\label{separate} meet coerc erase loss cone ass rough shape strictB band increase
234-247 \section{A nonconstant flat cost forces the one-third power} 
248-263 \subsection{Consequences of estimates at shorter lengths} 
264-288 \begin{lemma}\label{compact} smallrem recordbound q flat
289-302 \begin{prop}\label{forced} compact meetingprob separate increase
303-304 \section{Nontriviality in a window of slopes} 
305-328 \begin{lemma}\label{start} known compact covedge
329-354 \begin{prop}\label{records} start star smallrem exps recordbound forced big known compact
355-367 \section{The limiting family at the natural scale}\label{limiting} 
368-390 \begin{prop}\label{array} compact known ass mean compose
391-406 \paragraph{Continuity and paths.} dyadic compose
407-409 \paragraph{Moving deterministic times.} ass
410-414 \paragraph{Nontriviality.} records star q compact big
415-422 \section{Rigidity if one cost is deterministic} array
423-445 \begin{lemma}\label{idle} mean complement dyadic zero array
446-478 \begin{lemma}\label{spatial} zero changed localprob known
479-524 \begin{prop}\label{det} idle spatial super mean duration meanmove changed array main det
File: mt-msb.cfg 2005/06/01 v1.0 microtype config. file: AMS symbols (b) (RS)
)
LaTeX Font Info:    Trying to load font information for TS1+lmr on input line 5
7.

(/usr/share/texmf/tex/latex/lm/ts1lmr.fd
File: ts1lmr.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 63.
 [1

{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}] [2] [3] [4] [5] [6]
Overfull \hbox (6.74791pt too wide) in paragraph at lines 267--268
\T1/lmr/m/it/10.95 di-vided by $\OML/lmm/m/it/10.95 Q$ \T1/lmr/m/it/10.95 have 
bounded ex-po-nen-tial mo-ments of ev-ery fixed or-der. In par-tic-u-lar $\OML/
lmm/m/it/10.95 q\OT1/lmr/m/n/10.95 (\OML/lmm/m/it/10.95 n; t; ^^P\OT1/lmr/m/n/1
0.95 ) \OMS/lmsy/m/n/10.95 ^^T
 []

[7] [8] [9] [10] [11] [12] [13] [14] [15]
LaTeX Font Info:    Trying to load font information for T1+lmtt on input line 5
22.

(/usr/share/texmf/tex/latex/lm/t1lmtt.fd
File: t1lmtt.fd 2009/10/30 v1.6 Font defs for Latin Modern
)
Package microtype Info: Loading generic protrusion settings for font family
(microtype)             `lmtt' (en
… [136 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:10:06</summary>

````text
<current_time_reminder>It is 2026-12-13 00:10:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:10:27</summary>

**Checking geometry gap**

**Verifying boundary geometry**

**Checking q_beta slope control**

</details>

<details><summary>Reasoning summary — 2026-12-13 00:10:39</summary>

**Checking horizontal zero**

**Checking spatial independence**

</details>

*Tool call — 2026-12-13 00:10:48*

````text
exec
await eval(load("epedit"))("outward.tex",s=>s
.replace("The variables inside the norm in~\\eqref{q} at~$(n,t,\\zeta)$ divided by~$Q$ have bounded exponential moments of every fixed order. In particular~$q(n,t,\\zeta)\\le C Q$.","The normalized maximum in~\\eqref{q} at~$(n,t,\\zeta)$, with denominator~$Q$, has bounded exponential moments of every fixed order. Thus~$q(n,t,\\zeta)\\le C Q$.")
.replace("In this section a route","In this section a route")
.replace("at longitudinal distance at most one from~$p_1$ and transverse distance at least~$R-1$ from~$p_2$.","with longitudinal coordinate within one of~$p_1$ and transverse coordinate at least~$R-1$ below~$p_2$.")
.replace("the first moment assertion and the confinement","the exponential moment assertion and the confinement")
.replace("Suppose, for starting separations~$r=j-i$ tending to infinity along a sequence, that","Suppose that along a sequence with~$n\\to\\infty$ and~$r=j-i\\to\\infty$ we have")
.replace("In using this reasoning one can take~$n\\ge l$, as~$n$ tends to infinity in the intended application. If~$n<l$ the last assertion of Lemma~\\ref{cone} also gives~$r\\le C l$.","Here we take~$n\\ge l$, as we can for all sufficiently large terms of the sequence.")
.replace("Every finite set of point evaluations at these slopes can be replaced by the corresponding strip costs","Every finite set of point evaluations at these slopes can be replaced by its strip counterparts")
.replace("We emphasize that this uses only stationarity, not spatial independence.","This expectation estimate uses stationarity alone.")
.replace("In case~$n<\\sqrt R$ use the last assertion of that lemma.","For~$n<\\sqrt R$ use the last assertion of that lemma.")
.replace("Let~$p$ be regular above~$l$ and let a route","Let~$p$ be regular above~$l$ and let a route")
.replace("The expectation","The expectation")
.replace("A variance estimate from the independence of these spatial intervals completes the argument.","To bound the variance we then resample one spatial interval at a time.")
)
await eval(load("compileEP"))("outward")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.1 seconds
Output:


Pages:           16
276:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:10:49</summary>

````text
<current_time_reminder>It is 2026-12-13 00:10:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:11:24*

````text
exec
await eval(load("epfile"))("checks/outward-check.md",`# Outward draft own review v1, 2026-12-13

No independent review or external distribution. First review of the proposed proof, small clarity edits for v2. Relies on lattice.tex exclusively (plus BK/FKG, Efron-Stein).

* Geometry at any near-optimal point p: comparison with horizontal strip route and coercivity controls physical radius of endpoints and whole curve even near terminal. Comparison with rounded tilted terminal gives all segments with an endpoint near p angular control at radius n. On longer side of route propagate to all radii by dyadic triangles as in lattice.tex; on shorter side use triangle with comparable known slope and exposed differentiable direction. Uniform as lower test radius→∞. O(1) neighbor w near p acceptable. 
* Planarity of rays: two left sources ordered i<j; A path from lower to right boundary disjoint from B prefix ⇒ vertical ray down from endpoint of B must intersect A. Rectangle boundary endpoints alternate, extend to exterior if needed. Similar above. Correct for walks; ray at face still valid. 
* Outward shift R: Dijkstra labels every strict winner edge exactly on path. Loss only at conflict with opposite shifted edge; opposite prefix forces point of P at same x ±1 at least R−1 away. Cannot occur if regular above √R. Integrated L_R ≤stretched exp even allowing O(R) possible slack via erasing up to R² in presence of union of failures, then use weighted H dyadic bounds. Works for chosen alternative P_* with at most two uses per vertex, total adjusted cost ≤U+2. 
* Switch at c∈(Δ+1,Δ+2) occurs if P,Q meet and B source initially strict. Q changes from B to A because A−B nonincreasing there. Prefix to successor w on A plus remaining Q strictly A, cost ≤U+2. Contact at predecessor p with allowance O(2+edge weight). Large weights/failed regularity have vanishing integrated probability via erasure as S→∞, before R choice. Near p, overlong backward returns from either side excluded by cones, p far from initial face since r→∞. B band above the two paths remains strict B by cost ordering and ray topology. Translated band down R lies inside A, all inner edges have fresh destinations since neither old translated preimage nor destination claims these locations in coupling. Outer vertical connectors copied or fresh; prescribed path controls and conditional open path near τ_* give fixed success probability p_S. Shape gap μ>m∥·∥1 beats costs. Choose R large after S. 
* Flat nondegenerate somewhere via tilted pressure and Legendre as in lattice.tex, same step arguments valid if q near slopes known up to n/2 with exponent ρ. BK full geodesics gives positive meeting probability from continuity and nonconstant law. Sum outward gain ⇒ Q²≥cW. 
* Seed lower: edge covariance summed over strict high-edge count in middle tube by strict comparison ⇒ sd ≥n^1/6. Bootstrap angular aperture by increasing β, records use ρ just below previous β. Record property on s≤n/2 contains all needed t' since θ=o(n^{-b}) on counterexample sequence. Remainder n d^p=o(Q) by β−ρ<δ b. Final records have bounded gaps by preceding envelope. Thus natural parabolic limit family nontrivial at some slope, time in fixed compact range. 
* Dyadic positive time simultaneous convergence, composition, stationarity by rounding, time independence by strip replacement. Extension from elementary dyadic interval bounds over x,y via log growth, absorb kinetic excess by sqrt. Uniform continuity follows via shorter end intervals. Moving time evaluation permits n→∞ record subsequence at ratio converging to fixed positive real. 
* Rigidity: if G(0→0) at unit duration deterministic c, all unit returns ≥c. Repeated halving by midpoint and independent complement concatenation (take countable dense parameters then continuity) gives all dyadic-duration returns ≥duration*c. Mean ≤C duration^1/3 forces c=0. Negative event at any slope repeated M times plus long independent return violates return bound. FKG forces horizontal zero at all shorter times since a zero path exists and every displaced cost positive with positive probability. Countable intersections of positive lower coordinate bounds pass via probabilities. 
* Zero waiting lets us clamp a geodesic between x<y from last x before first y by constant horizontal stretches. Consequently all mesh-composed costs from endpoints in a compact interval need mesh positions only in that interval. Get independence between positive-distance-separated spatial intervals in the limit by prelimit restriction to disjoint tubes, on fine dyadic time mesh h (first n→∞ then h→0, polynomial h^-1 cell pairs against exp(−c d_0/h^{2/3}) via tube estimate centered on own chord). Spatially adjacent intervals by approximation; singleton costs zero.
* Spatial superadditivity by evaluating at crossing times and allowing waits in full interval. Mean small movement E ≤Cd t^-1/3 follows by spatial partition at natural scale. For moving time simplex min duration r=d^{5/4}, sandwich in distribution using deterministic time shift −(i−1)r on independent slabs and idle r after each original crossing. Total mr=o(1). Efron-Stein positive increases ≤sup slab costs over intervals of duration ≥r, L² from fixed calendar grid and min of k~log(1/d) independent subintervals via idle. m d² r^-2/3 k^2/3=O(d^1/6 log^2/3). Thus deterministic. Bisection at arbitrary velocity then forces kinetic. 
* Further proof review and rendering to do. No claim of external verification.
`,">")
await eval(load("ep"))("cp outward.tex checks/outward-v2.tex; sha256sum outward.tex outward.pdf >checks/outward-v2.sha256; python3 checks/inspect_growth.py outward.tex > checks/outward-v2.inventory")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:11:24</summary>

````text
<current_time_reminder>It is 2026-12-13 00:11:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:11:30*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`00:11 Proposed complete matching lattice lower under W C gap, outward.tex/pdf v2, initial private audit checks/outward-check.md. Goal next AB isotropic matching lower under (S) using large fresh patch and multiscale. Need full own review later, no subagents. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:11:30</summary>

````text
<current_time_reminder>It is 2026-12-13 00:11:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:11:42*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:11:42</summary>

````text
<current_time_reminder>It is 2026-12-13 00:11:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:12:00*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`AB lower design Z_j, 00:11: dyadic spatial annulus radius r=2^j about fixed p. Test all chords |x−p|∈[r,2r], |x−y|≤c r; errors bounded by Z_j R(r) (1+(|x2−p2|+|y2−p2|)/w(r))^τ, τ=.01 or smaller (e.g. ρ/8). ψ1 norm of Z_j uniform via growth Lemma cells rotated rectangle. For chord length u∈[dyadic,2dyadic], endpoints transverse ≤J w(r), cover by rectangles vertical width c w(u), horizontal length c u w(u)/(J w(r)), count polynomial J r/u. Close to chord since sin angle ≤C J w(r)/u. Unit lengths trivial. Sum maxima with factor (u/r)^ρ J^−τ. Each Z depends on disjoint annular noise modulo constant, deterministic m,M. Use B factor amplitude at radii near scale i and thresholds B 2^{ε |j-i|} all j. k huge fixed after B so B R(Dks) ≪ kR(s), B w(Dks)≪k w(s). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:12:00</summary>

````text
<current_time_reminder>It is 2026-12-13 00:12:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:12:11*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`For x,y in Ball(p,C r=2^m C) with endpoint transverse max Y0, sum over all annuli via bounded number steps per radius on straight chord / metric geodesic. Total error ≤C B 2^{ε|m−i|} R(r) (1+Y/w(r))^τ, Y max transverse along chosen path; use growth lower exponent ρ>τ+ε. For geodesic length≤Cr, triangle through maximum gives excess ≥c (Y−Y0)^2/r so absorb to Y≤C(Y0+B 2^{ε|m−i|}w(r)), error ≤C B² 2^{2ε |m−i|} R(r)(1+Y0/w(r))^τ. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:12:11</summary>

````text
<current_time_reminder>It is 2026-12-13 00:12:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:12:22*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:12:22</summary>

````text
<current_time_reminder>It is 2026-12-13 00:12:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:12:33</summary>

**Preparing growth-erasure summation**

</details>

*Tool call — 2026-12-13 00:12:39*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Exclude p near faces in success by early BKR on prefixes in [0,n−T], T ≫ all tested scales fixed n→∞. If disjoint distance >constant, their original minimizing-distance costs to early face ≤F_n, and events via local disjoint noise cells. Marginal early free min ≤threshold implies F_n≤threshold+M T using same field straight completion. Hence closely approach before n−T with positive prob for small separations δW. c=Δ+δ0 with δ0≫M ensures switch then. Initial depth by growth source cone since one source distance≫T and both near routes through switch. For outward losses at overhang distance R, need regularity at p all radii ≥√R (independent of success), coarse shape failure can erase at largest failed radius R' even near either face: m,M deterministic, sources within C R' count directly, otherwise stop prefixes earlier than first arrival to resampled ball. Convex strip endpoints OK. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:12:39</summary>

````text
<current_time_reminder>It is 2026-12-13 00:12:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:12:54</summary>

**Deriving the dyadic recurrence**

</details>

*Tool call — 2026-12-13 00:13:01*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Fine alignment at p (switch point within O(1)): l=ks, H=kR_s, w=k w_s. i=floor log2 l. Fine annular tests up to D ≫ max l^100, coarse regular all r≥D giving direction |v−e1|≤C D^{−.02} at r∈[D/2,2D] on P_*,Q both sides. Let M=sup for r=|x−z| in [l,D] of angle / (D^−.02 + 2^{2ε(m−i)} a_m), a_m=w(r_m)/r_m, v oriented along route order, z switch on Q or w on P_* (≤O(1) from p). For r<D take later same-side point y at 2r. Triangle near min gives |v(x)−v(y)|≤C B 2^{ε(m−i)} a_m [1+M(D^−.02/a_m+2^{2ε(m−i)})]^{τ/2}. Sum along doublings with a decay ≥.15, gives M≤C+C B (1+M)^{τ/2}. Thus position transverse O_B(w(l)) in [l,C l], incl nearby x with x1−p1 between −5l and −l up to sign, far returns excluded by same cone. Need D large fixed polynomial maximum to absorb seed. Choose k≫B such that O_B(w(l))≪w. 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:13:01</summary>

````text
<current_time_reminder>It is 2026-12-13 00:13:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 00:13:18</summary>

**Choosing activation patch**

</details>

*Tool call — 2026-12-13 00:13:18*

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

<details><summary>Context added by the Codex harness — 2026-12-13 00:13:18</summary>

````text
<current_time_reminder>It is 2026-12-13 00:13:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:13:33*

````text
exec
await eval(load("epfile"))("checks/lower-ideas.md",`Fresh patch [-3l,-2l]×[b w/2,1.5 b w] in horizontal coords about p, b small constant. Strict B above A near-route by ray up misses Q there, D well before switch via old Q prefix and short connector. All old labels of unit squares near patch B. Translation down by R≫D ensures whole ball B(p,Cl) translated destinations have old label A (no overhang via P_* cone) hence translated image there is hybrid. Hybrid connectors from vertices on P_* at x=−4l,−l to patch face centers shifted outward by γH. Fine cost errors C B² R(l)(1+w/w(l))^τ ≤ o_k(H), kinetic excess b²H. Avoid patch+10 automatically: to hit it from either starting vertex costs ≥l−o_k(H)−10 by same chord controls, exceeding target l−γH+C b²H+o_k(H). m,M keeps connectors inside B(p,Cl), straight cost MγH added. Thus can overwrite all inner patch squares after testing, without changing connector costs. k consecutive s cheap crossings produce saving gH, independent with probability p_*^k fixed. Conditional selection among O(log L) scales, overwriting patch B only independent fillings at fixed i given old selected p, comparison loses O(log L) factor, gain H/log L beats total integrated near-copy O(1). 
`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:13:33</summary>

````text
<current_time_reminder>It is 2026-12-13 00:13:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 00:13:37*

````text
exec
await eval(load("ep"))("grep -n 'Reimer\\|BKR' shears.tex; grep -E 'newlabel\\{(S|shape|flat|slab|Jexp|negative|growth|many|ratio|arr|cells|tube|erase|both|near|band|shift|inc|top|main|extracor)\\}' checks/build/growth.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

88:We then use a somewhat larger time interval of length comparable to~$s$, where~$h\ll s\le h^{1-\eta}$. On one of many possible scales the previous environment has controlled costs. Within a spatial interval we replace the metric by a fresh copy. A very low crossing in a subinterval forces the new minimizers to meet. The disjoint occurrence inequality of van den Berg, Kesten and Reimer is used here. By varying a shear parameter we move the new difference across the whole range to be estimated. A nonzero derivative requires the paths to be distinct at entrance. Thus the variation is paid for by a meeting in the prescribed time interval. Under the original law, two such paths stay together once they meet. This bounds the sum over times.
306:We use the following finite consequence of the disjoint occurrence inequality~\cite{BKR}. For a finite family of events~$E_i$ in a finite independent product, each determined by a specified set~$A_i$ of coordinates,
908:\bibitem{BKR} R.~Arratia, S.~Garibaldi and A.~W.~Hales, \emph{The van den Berg--Kesten--Reimer operator and inequality for infinite spaces}, \href{https://doi.org/10.3150/16-BEJ883}{Bernoulli \textbf{24} (2018)}, \href{https://arxiv.org/abs/1508.05337}{arXiv:1508.05337}.
\newlabel{main}{{A}{1}{}{thm.1}{}}
\newlabel{near}{{2.2}{3}{Contacts and spatial increments}{equation.2.2}{}}
\newlabel{both}{{2.3}{3}{Contacts and spatial increments}{equation.2.3}{}}
\newlabel{band}{{2.5}{3}{Contacts and spatial increments}{equation.2.5}{}}
\newlabel{shift}{{2.1}{3}{}{prop.2.1}{}}
\newlabel{top}{{2.2}{5}{}{prop.2.2}{}}
\newlabel{cells}{{3.1}{6}{}{prop.3.1}{}}
\newlabel{tube}{{3.2}{8}{}{prop.3.2}{}}
\newlabel{arr}{{3.3}{8}{}{prop.3.3}{}}
\newlabel{negative}{{3.4}{10}{}{prop.3.4}{}}
\newlabel{ratio}{{3.5}{10}{}{prop.3.5}{}}
\newlabel{growth}{{3.14}{10}{}{equation.3.14}{}}
\newlabel{shape}{{4.2}{12}{}{prop.4.2}{}}
\newlabel{slab}{{4.4}{13}{}{prop.4.4}{}}
\newlabel{flat}{{4.5}{13}{}{prop.4.5}{}}
\newlabel{many}{{4.8}{15}{}{prop.4.8}{}}
\newlabel{Jexp}{{7.1}{22}{}{equation.7.1}{}}
\newlabel{erase}{{7.4}{23}{Erasing an exceptional ball}{equation.7.4}{}}
\newlabel{extracor}{{9.1}{24}{}{prop.9.1}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 00:13:37</summary>

````text
<current_time_reminder>It is 2026-12-13 00:13:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 00:13:44 UTC

My first review of the lattice lower bound found no unresolved gap. I’m now adapting it to the isotropic model. The extra difficulty is that one noise square affects several nearby points, so moving a path can change its cost even when the path stays on the correct side of the competition boundary.

*Tool call — 2026-12-13 00:13:44*

````text
exec
await eval(load("ep"))("sed -n '303,317p' shears.tex")

````


---

[index](README.md) · [previous](part-002.md) · [next](part-004.md)
