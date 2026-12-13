# Astra session, part 11 of 15 (2026-12-13 13:15:55 – 2026-12-13 14:23:44 UTC)

[index](README.md) · [previous](part-010.md) · [next](part-012.md)
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Wrote 35 sections to edit/preview
edit/preview/balance.tex:140: \min\big(\varphi_1(X-a+\xi),\,\varphi_1(X-a-\xi)+2\xi \upsilon\big)\,,
edit/preview/balance.tex:141: \qquad |\upsilon|\le M_0+1\,.
edit/preview/balance.tex:143:For an independent uniform~$\upsilon$ in this interval let~$X_\upsilon,Y_\upsilon$ minimize and~$A_\upsilon$ denote a first-offer win. Jointly with the cost function and~$\upsilon$,
edit/preview/balance.tex:145: \big(\varphi'_1(X_\upsilon-a),\varphi'_2(Y_\upsilon-b)\big)
edit/preview/balance.tex:150: -s\varphi'_1(X_\upsilon-a)-t'\varphi'_2(Y_\upsilon-b)+C(s^2+(t')^2)+C\xi\,.
edit/preview/balance.tex:152:In any joint subsequential limit pass this bound at rational~$s,t'$ and use differentiability. This identifies the limiting derivatives, independent of~$\upsilon$. The difference quotient in~\eqref{u:two} without the lag differs from~$\varphi'_1(X_\upsilon-a)$ by~$O(\xi)$, so jointly
edit/preview/balance.tex:154: \one_{A_\upsilon}\ \Longrightarrow\ \one_{\{P_1<\upsilon\}}\,,
edit/preview/balance.tex:156:as~$\PP(P_1=\upsilon)=0$.
edit/preview/balance.tex:159:In physical units take~$c=2\xi Q \upsilon$ and
edit/preview/balance.tex:167: \frac{\epsilon Q}{w'}\big(\varphi'_1(X_\upsilon-a+\xi)+\varphi'_2(Y_\upsilon-b)\big)
edit/preview/balance.tex:170:Truncate old starts to~$[-L,L]$, allowing all starts in the new field. Subtract the truncated expectation from the new unrestricted one, integrate in~$\upsilon$ and send~$L\to\infty$ at fixed~$n$. The difference tends to zero by equality of laws and monotone convergence using Lemma~\ref{u:tight} and the bounded perturbation. Minimizers stabilize with a fixed tie rule. The integrated loss in~$c$ is bounded uniformly in~$L$ by~\eqref{c:integrable}. Changing to~$\upsilon$, dividing by~$Q/w'$ and using both signs gives
edit/preview/balance.tex:172: \left|\int_{-M_0-1}^{M_0+1}\E\left[\one_{A_\upsilon}
edit/preview/balance.tex:173:   \big(\varphi'_1(X_\upsilon-a+\xi)+\varphi'_2(Y_\upsilon-b)\big)\right]\diff \upsilon\right|
edit/preview/marks.tex:80:Given~$\vartheta>0$ there is~$h_\vartheta>0$ depending only on the law and~$\vartheta$ such that outside probability~$C n^{-h_\vartheta}$ the following hold for all walks of slack~$n^{-\vartheta}Q_N'$ for these prices.
edit/preview/marks.tex:82:\item Their heights at each cut in~$[N n^{-h_\vartheta}, N-N n^{-h_\vartheta}]$ have diameter at most~$n^{-h_\vartheta}W_N'$.
edit/preview/marks.tex:88:Proposition~\ref{l:whole} with~$s_0=N$ gives cost and terminal displacement bounds in primed units up to polylogarithmic factors, since slack for the given start is no greater. Split at any visit and use~\eqref{l:lin} for the same position bound there. Apply Lemma~\ref{o:cylinder} with~$D=\infty$, $H=n^{h_\vartheta}$ and~$\Gamma_0 h_\vartheta<\min(\vartheta,1/20)$, since~$N/L\ge n^{1/20}$.
edit/preview/marks.tex:93:Choose~$0<h_0<10^{-4}$ less than the exponent~$h_\vartheta$ of Corollary~\ref{m:long} at~$\varthe
… [1384 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:15:55</summary>

````text
<current_time_reminder>It is 2026-12-13 13:15:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:06*

````text
exec
store("vs",`async(regex,ls="1-5208",w=50,max=1800,preview=false)=>{await eval(load("b"))("python3 - <<'PY'\\nfrom pathlib import Path\\nimport re, json\\n"+(preview?"exec(Path('edit/notation.py').read_text())\\n":"L=['']+Path('audit/v1/planar.tex').read_text().splitlines()\\n")+"pat=re.compile("+JSON.stringify(regex)+")\\n"+'for s in '+JSON.stringify(ls)+'.split():\\n i,j=map(int,s.split("-"))\\n for k in range(i,j+1):\\n  string=L[k] or ""\\n  chunk=[]\\n  for m in pat.finditer(string):\\n   a,b=max(0,m.start()-'+w+'),m.end()+'+w+'\\n   if chunk and chunk[-1][1]>=a:chunk[-1][-1]=b\\n   else:chunk.append([a,b])\\n  if chunk:print(k," • ".join(string[a:b] for a,b in chunk))\\nPY',max)}`)
const vs=eval(load('vs'))
await vs(String.raw`(?<![A-Z\\a-z])(?:T|Tr|T_r|T_0)(?![A-Za-z])|(?<!\\)\bXi`, "4110-4240 4925-5170",27,1900)
await vs(String.raw`(?<![A-Z\\a-z])e(?![A-Za-z_^])|(?<![A-Z\\a-z])(?:D|g|L_a)\b|F_\{?i\b`,"1420-1627",22)
await vs(String.raw`D\(|\\gamma|T_0`, "1912-2127",13,1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

4140 Take~$T=T_0+2$. For~$r\in\mathcal D$
4146 mathcal C_z=\{v:|v_1-u|\le T r,\ |P_z(v)|\le D W_r\}
4148 in these layers, with~$D>10T$ fixed below. Use~$E_z(C_0)\cap G_z$ at length~$Tr$. Its box lies inside~$\mathcal C_z$ by~$W_{Tr}\le T W_r$. Packing and end dist
4153 \item On~$[u-30Tr,u+30Tr]$ encounter witnesses have
4154 \item On~$[u-Tr,u+Tr]$ walks in~\eqref{o:walks}
4156 tions from any site at~$u-2Tr$ in the range of item~1 to • ce to any such site at~$u+2Tr$, of cost at most~$C_D Q_r
4162 gment in the layers of~$[u-Tr,u+Tr]$ between two sites in~$\m • s for segments between~$u-2Tr$ and~$u+2Tr$ with endpoint offsets at 
4178 spective prices, up to~$u-2Tr$ and from~$u+2Tr$. By the old portion bound
4182 -(ii) and item~1 since~$u-4Tr\le o_1$. To restore any ol • join to the witness at~$u+2Tr$. This costs at most~$r_J+
4197  [u-(T_0+1)r,u+(T_0+1)r]
4203 deed the units at length~$2Tr$ are comparable by~\eqref{
4213 he interval, by at most~$(2T+5)r'$. The motion bound in
4936 \item The \emph{change}~$T_r$ of Proposition~\ref{y:m
4938  \PP(T_r\in B)\le C_T\PP(B)
4940 nder product law, writing~$T_r$ also for the output.
5002 osition~\ref{m:good} with~$T_0=4$, range~$D_0$, $\tau=1 • oosing~$\eta$ below fixes~$T_r,p_*$.
5009  earlier inner tests that~$T_r$ can affect.
5014  P_r\,,\qquad \PP_T(P_r\text{ fails after }T_r)\le p_*/2\,.
5016 Here~$\PP_T$ uses only the fresh rando
5020 r the change is at most~$C_T\PP(P_r^c)$. Use Markov's i
5025 \item[(a)] after~$T_r$ the tests~$G_r^0$ and~$
5026 the exterior arrays after~$T_r$ match its exterior arra
5028 Since~$T_r$ and the arrays use no data in the holes, $\PP_T(K_r)$ is~$\mathcal F_r$-me
5030 r\cap B_r\cap P_r\cap\{\PP_T(K_r)\ge p_*/2\}\,.
5046 xponent~$P_0$. With~$p_*,C_T$ fixed repeat for~\eqref{x
5048 tioning, hence also after~$T_r$ by~\eqref{x:density}.
5054  least~$p_*/2$ the change~$T_r$ has the following conse
5090 ine] at (-2.32,0) {change $T_r$};
5092 line] at (2.32,0) {change $T_r$};
5103 <j}\one_{L_{r_i}}\,,\qquad T=a_{j_*}\,.
5105 Thus~$T$ counts available changes 
5110  \mathfrak m(w^T)\le 2\mathfrak m(1)+C n^{-
5119  \le (2C_T/p_*)\,\mathfrak m\big(\one
5121 s weight on the output of~$T_{r_j}$, use~\eqref{x:densi
5123 frak m(\one_{\mathcal U}(w^T-1))/(w-1)$. The events on  • e disjoint, and there~$a_j=T$. Hence
5125  \mathfrak m(w^T)\le\mathfrak m(1)+(w-1)(2C_T/p_*)\mathfrak m(w^T)
5137 a_{J+1}\ge J/2\}$ we have~$T\ge J/2$. Apply Lemma~\ref{

1441  U'\le U+e+L_m(c)-2\,.
1448 For fixed~$D$ the switch lies more
1455 There are constants~$D<\infty$ and~$c_*>0$ w • a replacement in~$B(z,D S)$ consisting of thr
1466 imiting displacement~$e$. For either route, t • s and equals~$q=\zeta(e)$. Use in turn one un
1468 of~$\zeta(1,t)$ with~$g'(t)=p$ in~\eqref{s:te
1515 For~$i=2$ this gives~$D(x)\le D(z)-S/2$ throughout th • or the suffix, where~$D\ge D(z)-3$ by the cost bou
1524 tay in~$B(z,DS)$ for~$D$ a large multiple of~
1528  There are at most~$C_D
… [1526 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:06</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:09*

````text
exec
await eval(load("vls"))("1430-1448 1542-1578 1580-1587 1600-1626 2090-2111 5100-5136",3200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  1430	 E_z(3+\tau_{\{z,z'\}},c)\quad\text{holds.}
  1431	\end{equation}
  1432	Write~$\mathcal S(c)$ for~\eqref{s:interval} with such a switch and starting heights separated by at least~$m\log n$.
  1433	
  1434	\begin{proposition}[Saving at a switch]\label{s:save}
  1435	For each~$\epsilon>0$ there is~$p_*>0$ with the following property, for all sufficiently large~$n$ and, in the constant case, all sufficiently large fixed~$m$. There are events~$\mathcal S_0(c)\subseteq\mathcal S(c)$ in the old field with
  1436	\begin{equation}\label{s:except}
  1437	 \int_\R\PP(\mathcal S(c)\setminus\mathcal S_0(c))\,\diff c\le\epsilon\,.
  1438	\end{equation}
  1439	On~$\mathcal S_0(c)$, conditionally on the old field, with probability at least~$p_*$,
  1440	\begin{equation}\label{s:saving}
  1441	 U'\le U+e+L_m(c)-2\,.
  1442	\end{equation}
  1443	The constant~$p_*$ is independent of~$m$ above the cutoff.
  1444	\end{proposition}
  1445	
  1446	Choose paths measurably. Fix a large integer~$S$. By~\eqref{s:contact},~\eqref{s:bad} and~\eqref{s:big}, imposing~$\mathcal L_z(\sqrt S)$ costs~$o(1)$ in integrated probability as~$S\to\infty$. Use three plus the sum of incident weights for the allowance, splitting at~$C\sqrt S$ and summing over~$z$. Imposing~$\mathcal G_n$ costs~$o(1)$ as~$n\to\infty$ since the lag interval has length one.
  1447	
  1448	For fixed~$D$ the switch lies more than~$DS$ from the initial face for large~$n$. Indeed one incoming displacement has length at least~$(m\log n-1)/2$. Apply Lemma~\ref{s:orientlem} at~$z$ or~$z'$, with~$m/100\ge\sqrt S$. For~$m$ a sufficiently large multiple of~$DS$, every strip vertex in~$B(z,DS)$ translated down by~$m$ has strict type~$1$. The downward ray from the translate has horizontal displacement from~$z'$ at most~$DS+1$ and vertical distance at least~$m-DS-1$, so cannot meet~$\pi_1$. Apply the ray argument of Lemma~\ref{s:losslem}. Thus every translated edge there either carries its own old weight or has an unused destination. The latter is certain if both original endpoints have strict type~$2$.
  1542	\end{equation}
  1543	For an arbitrary deterministic centering~$b_0$ let
  1544	\begin{equation}\label{p:pin}
  1545	 F_i(a)=\min_{y\in\Z}\{D_n(i,y)-p(y-i)+\lambda|y-a|\}-b_0\,,
  1546	 \qquad \lambda=(\log n)^{-3}\,.
  1547	\end{equation}
  1548	
  1549	\begin{proposition}\label{p:small}
  1550	Use either choice of~$m$ in Section~\ref{s:m}, fixing one sufficiently large constant in the second choice. Suppose~$H\to\infty$, $H=o(l)$ and
  1551	\begin{equation}\label{p:hyp}
  1552	 \PP(|F_i(a)|\le H/4)\ge0.95
  1553	 \qquad\text{for all }|i|\le l\,,\quad |a-a_0|\le l
  1554	\end{equation}
  1555	with integer~$i,a$. Then for all sufficiently large~$n$,
  1556	\begin{equation}\label{p:concl}
  1557	 H^2\ge c l/m\,.
  1558	\end{equation}
  1559	The constant is uniform in~$l,a_0,p,b_0$ in the indicated ranges.
  1560	\end{proposition}
  1561	
  1562	\begin{lemma}\la
… [8787 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:09</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:17*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`\\Phi|\\phi|q_0|\\beta|\\gamma|(?<!\\)\b[FD]_[ijk0]\(|F_\{i-m\}|\\delta_[012]|\\lambda_0`, "1530-1808 1908-2127",14)
await vs(String.raw`(?<![A-Z\\a-z])e(?![A-Za-z_^])|\+e\b|\\epsilon`, "1370-1427 1450-1453 1517-1537",30)
await vs(String.raw`\bK\(|f,g|f-g|\b[fFgG]_?\d?\b`, "209-211 300-360",18,900)
await vs(String.raw`T_r|C_T|T_\{|\\Xi|T_0`, "4540-4924",14,700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

1545  F_i(a)=\min_{y\in\
1552  \PP(|F_i(a)|\le H/4)\ge
1563 l vertex for~$F_i(a)$ can be used for~$F_j(a)$ at additio
1604 The event~$|F_i(a)|,|F_0(a)|\le H/4$ ha •  with~$\Delta=F_i(a)-F_0(a)$. With prob
1606 ding event~$U=F_i(a)$ is at leas
1612  \E K(F_{i-m}(a-m),F_0(a))\le \E K(F_i(a),F_0(a))-b_*\,.
1618 a\big(\clip_H(F_k(a-m))-\clip_H(F_k(a))\big)+O(\la
1620 H}^{H}\one_{\{F_k(a)\le F_0(a)+c\}}\,\diff
1622 Indeed~$|F_k(a-m)-F_k(a)|\le\lambda 
1624 the penalty, $F_k(a)-F_0(a)$ is nondecr
1677 give~$X-CL\le F_i(a)\le X$ with 
1770 s. For fixed~$\gamma,K>0$ and unit
1772 cdot e\le s^{-\gamma}
1776 within~$C s^{-\gamma/5}$. By stric • ial} with~$l=(\gamma/6)\log s$.
1787 :angle} with~$\gamma=1/10$, $K>M+2
1935 eterministic~$\gamma\in[-1,1]$ suc
1937 =\COST_h(x,y)-\gamma(y-x)\ge0
1955 ,1]$. Choose~$\gamma$ there and us
1960 COST^n_h(x,y)-\gamma(y-x)$. This l • nt to~$p'=p_*+\gamma/Q$, using~$W=
1977  (M-|\gamma|)(|i_1|+|i_2|
2066 _1^{(j)}(x,y)-\gamma(y-x)$. With p
2072 tripbd}. The~$\gamma$ terms telesc
2078 ed the total~$\gamma$ term vanishe
2108  p'=p_*+\gamma/Q\,,\qquad
2116  \PP(|F_i(a)|\le C_2 r Q

1395 ding the old ones by at most~$e\ge0$ in total. Denote the min
1400  twice. In particular~$U'\le U+e+L_m(c)$ for almost every lag,
1528 se~$S$ with exceptions below~$\epsilon$ and~$c_* S>6$, then~$m$ larg

210 ithout delay are~$f,g$, the winning cost is~$\min(f,g+c)$. Its graph ha • single bend at~$c=f-g$. Integrating in~
321  F_{N,q}(i)=\min_j\{D
328  \E\big(F_{N,q}(i)-F_{N,q}(j)\big)^2\le
334 Let~$f,g$ be the flat cost
336  \int_{-M}^M\min(f,g+c)\,\diff c
337  =M(f+g)-\frac{M^2}2-\frac{(f-g)^2}2
338    +\frac{\big(|f-g|-M\big)_+^2}2\,.
340 by one and write~$f'=F_{N,q}(i+1)$. By st
343  \big(\E\min(f',g+c)-\E\min(f,g+c)\big)\,\diff c\
344  =\frac12\E(f-g)^2-\frac12\E(f'-g)^2\,.
350 s_i$ two offers, $G_1(i)$ and~$G_2(i)+c$, and each~$ •  additional cost~$f_0(j)$. Require
352  \max\{\Lip G_1,\Lip G_2,\Lip f_0\}\le\mv-\kappa\,,
353  \qquad G_1-G_2\ \text{strictly i
355 e restriction on~$f_0$. Write~$I_1=I_2=
359 j\in\Z}\{d(x,z_j)+f_0(j)\}\,,&


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:18</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:25*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`(?<![A-Z\\a-z])(?:F_|T_|C_T)|\\Xi|\\hat F|\\widetilde F`,"1626-1721 1810-2234 4924-5167",16)
await vs(String.raw`(?<![A-Z\\a-z])(?:T|Tr)(?![A-Za-z])|(?<!\\)\bXi`, "4111-4142 4214-4237",20,600)
await vs(String.raw`(?<![\\A-Za-z])(?:f|g)(?![a-zA-Z])`, "340-491",19,800)
await eval(load("b"))("sed -n '35,58p' edit/preview/contact.tex; head -20 edit/preview/encounters.tex; cat edit/preview/natural.tex|tail -11")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

1677 e give~$X-CL\le F_i(a)\le X$ with 
1815 R(n,t)\asymp\sd T_{n,t}\,.
1819  \PP\big(T_{n,t}<ng(t)-\eta
1828 particular~$\sd T_{n,t}\asymp n^{1
1833  \PP\big(T_{[hn],t}<[hn]g(t
2116  \PP(|F_i(a)|\le C_2 r Q
2163 e passage time~$T_*=T_{kN,t}$, taking~ • dpoints. Write~$T_j$ for the cost 
2170  T_j-\ell_L(v_j)\ge
2180  \frac{T_j-\ell_L(v_j)}{Q
2210 ovariance with~$T_*$ is its mean d
2214  k Q_L\le -\Cov(T_*,X)
2215 k^{1/2+\rho}\sd T_*\,.
2217 ail} gives~$\sd T_*\le C k^\rho Q_
2224 ivity gives~$\E T_{N,t}\ge N g(t)-
4936  \emph{change}~$T_r$ of Propositio
4938  \PP(T_r\in B)\le C_T\PP(B)
4940 t law, writing~$T_r$ also for the 
4977 Let~$\mathcal F_r$ be the sigma 
4985 r^c\mid\mathcal F_r)=0\right\}\,,
4995  maps~$\mathcal F_r$ to itself, he
5002 f{m:good} with~$T_0=4$, range~$D_0 • a$ below fixes~$T_r,p_*$.
5009 ner tests that~$T_r$ can affect.
5014 t{ fails after }T_r)\le p_*/2\,.
5020 nge is at most~$C_T\PP(P_r^c)$. Use
5025 tem[(a)] after~$T_r$ the tests~$G_
5026 r arrays after~$T_r$ match its ext
5028 Since~$T_r$ and the array • )$ is~$\mathcal F_r$-measurable. T
5046 P_0$. With~$p_*,C_T$ fixed repeat f
5048 nce also after~$T_r$ by~\eqref{x:d
5054 /2$ the change~$T_r$ has the follo
5065  Thus~$\mathcal F_s$ is untouched.
5090 .32,0) {change $T_r$};
5092 .32,0) {change $T_r$};
5119  \le (2C_T/p_*)\,\mathfrak
5121  the output of~$T_{r_j}$, use~\eqr
5125 rak m(1)+(w-1)(2C_T/p_*)\mathfrak m

4140 Take~$T=T_0+2$. For~$r\in\mat

340  by one and write~$f'=F_{N,q}(i+1)$. By
343  \big(\E\min(f',g+c)-\E\min(f,g+c)\big)\,\diff c\\
344  =\frac12\E(f-g)^2-\frac12\E(f'-g)^2\,.
350 n additional cost~$f_0(j)$. Require
352  G_1,\Lip G_2,\Lip f_0\}\le\mv-\kappa\,
355 he restriction on~$f_0$. Write~$I_1=I_2
359 {j\in\Z}\{d(x,z_j)+f_0(j)\}\,,&
477 1(i+\sigma)-G_1(i)+f_0(j+\sigma)-f_0(j)\big)\,.\label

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
Call~$x$ of strict type~$i$ if~$A_i(x)$ is strictly smaller. Every minimizing prefix to
… [3732 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:25</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:39*

````text
exec
await eval(load("npadd"))(String.raw`# Distinguish the old endpoint excess, the pinned minimum and the delay integral.
patch(1395,'$e\\ge0$',r'$\epsilon_{\rm end}\ge0$')
pair(1396,1441,('U+e+L_m',r'U+\epsilon_{\rm end}+L_m'))
sub(1538,2126,r'(?<![A-Za-z\\])F_(?=(?:[ikj0]|\{i-m\})\()',r'\widehat F_')
rep(1618,1624,'L_a',r'\Lambda_a')
rep(1582,1585,'D','R')
for k,j in [(210,210),(334,344),(1601,1602)]:
 for n,x in enumerate(('f','g'),1):
  sub(k,j,r'(?<![a-zA-Z\\])'+x+r'(?![a-zA-Z])','u_'+str(n))
patch(357,r'A_i(x)&=\min_{j\in I_i}\big\{G_i(j)+d(s_j,x)\big\}+c\one_{\{i=2\}}',r'A_k(x)&=\min_{i\in I_k}\big\{G_k(i)+d(s_i,x)\big\}+c\one_{\{k=2\}}')
rep(1935,2108,r'\gamma','q_0')
rep(2095,2097,'D',r'\Phi')
# From the cylinder to the changes of environment in the final proof.
sub(4140,4213,r'(?<![\\A-Za-z])T(?!_|[A-Za-qst-z])',r'\overline T')
pair(4925,5167,('T_r',r'\Xi_r'),('T_{r_j}',r'\Xi_{r_j}'),('_T',r'_\Xi'))
patch(5103,r'\,,\qquad T=a_{j_*}','')
rep(5105,5137,'w^T','w^{a_{j_*}}')
patch(5105,'$T$','$a_{j_*}$')
patch(5123,'a_j=T','a_j=a_{j_*}')
patch(5137,'$T\\ge',r'$a_{j_*}\ge')`,
"sed -n '16,35p' edit/preview/contact.tex; grep -onE '.{0,14}overline T.{0,14}' edit/preview/encounters.tex; grep -onE '.{0,20}(Xi|a_\\{j_\\*\\}).{0,22}' edit/preview/exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Wrote 35 sections to edit/preview

\subsection{Integration over the starting time}\label{c:integration}

Let~$u_1,u_2$ be the flat costs at~$i<j$. Delay the second start by~$c$. The winning time carries information about the \emph{square} of the difference, since
\begin{equation}\label{c:int}
 \int_{-M}^M\min(u_1,u_2+c)\,\diff c
 =M(u_1+u_2)-\frac{M^2}2-\frac{(u_1-u_2)^2}2
   +\frac{\big(|u_1-u_2|-M\big)_+^2}2\,.
\end{equation}
Raise the first start by one and write~$u_1'=F_{N,q}(i+1)$. By stationarity and square integrability,
\begin{multline}\label{c:onediff}
 \lim_{M\to\infty}\int_{-M}^M
 \big(\E\min(u_1',u_2+c)-\E\min(u_1,u_2+c)\big)\,\diff c\\
 =\frac12\E[(u_1-u_2)^2]-\frac12\E[(u_1'-u_2)^2]\,.
\end{multline}
We need only bound the integral from above by a constant and telescope. To compare the minima, we grow both populations in order of arrival, translating the weights discovered by the first. The expense comes from edges where the two populations compete near an optimal path.

\subsection{Offers and contacts}\label{c:def}

It will be useful to move a whole interval of starts. On a finite integer interval~$I$ give each~$s_i$ two offers, $G_1(i)$ and~$G_2(i)+c$, and each~$z_j$ an additional cost~$f_0(j)$. Require
142:Take~$\overline T=T_0+2$. For~$
148:v:|v_1-u|\le \overline T r,\ |P_z(v)|\
150:s, with~$D>10\overline T$ fixed below.
150:$ at length~$\overline Tr$. Its box li
150: C_z$ by~$W_{\overline Tr}\le \overlin
155:tem On~$[u-30\overline Tr,u+30\overlin
156:\item On~$[u-\overline Tr,u+\overline 
158: site at~$u-2\overline Tr$ in the rang
158: site at~$u+2\overline Tr$, of cost at
164:ayers of~$[u-\overline Tr,u+\overline 
164: between~$u-2\overline Tr$ and~$u+2\ov
180:s, up to~$u-2\overline Tr$ and from~$u
180:+2\overline Tr$. By the old
184:~1 since~$u-4\overline Tr\le o_1$. To 
184:tness at~$u+2\overline Tr$. This costs
205: at length~$2\overline Tr$ are compara
215:y at most~$(2\overline T+5)r'$. The mo
12:The \emph{change}~$\Xi_r$ of Proposition~\re
14: \PP(\Xi_r\in B)\le C_\Xi\PP(B
16:duct law, writing~$\Xi_r$ also for the outpu
78:\eta$ below fixes~$\Xi_r,p_*$.
85: inner tests that~$\Xi_r$ can affect.
90: P_r\,,\qquad \PP_\Xi(P_r\text{ fails after
90: }\Xi_r)\le p_*/2\,.
92:Here~$\PP_\Xi$ uses only the fresh 
96:ange is at most~$C_\Xi\PP(P_r^c)$. Use Marko
101:\item[(a)] after~$\Xi_r$ the tests~$G_r^0$ 
102:rior arrays after~$\Xi_r$ match its exterior
104:Since~$\Xi_r$ and the arrays use
104:in the holes, $\PP_\Xi(K_r)$ is~$\mathcal F_
106:r\cap P_r\cap\{\PP_\Xi(K_r)\ge p_*/2\}\,.
122:~$D'$. With~$p_*,C_\Xi$ fixed repeat for~\eq
124: hence also after~$\Xi_r$ by~\eqref{x:densit
130:p_*/2$ the change~$\Xi_r$ has the following 
166:(-2.32,0) {change $\Xi_r$};
168: (2.32,0) {change $\Xi_r$};
181:Thus~$a_{j_*}$ counts available cha
186: \mathfrak m(w^{a_{j_*}})\le 2\mathfrak m(1)+
195: \le (2C_\Xi/p_*)\,\mathfrak m\big
197: on the output of~$\Xi_{r_j}$, use~\eqref{x:
199:one_{\mathcal 
… [217 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:39</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:47*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`\\omega|o\(1\)|\\varepsilon_n|\\epsilon_n|\\tau\^|e,f|\^e|\^f|\{e,f\}|_e\b|_f\b`, "4135-4194 4622-5168",28,2200)
await vs(String.raw`\bB_[xy]\b|\\cal B|B_d`, "395-440",28)
await vs(String.raw`\\mathcal [HRBQ]|\\mathfrak [HQ]`, "2750-2850 3807-4214",10,850)
await eval(load('b'))('cat assemble.py; head -30 edit/preview/channels.tex; grep -onE ".{0,26}\\\\\\\\Gamma.{0,30}" edit/preview/{road,response,smoothing,identity}.tex|head -25')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

4165 ements. At fixed~$o$ write~$\omega_r$ for the field after repl
4167 chi(h_I,r)^{-\lambda/2} Z_I(\omega_r)\,.
4169 ent~$\lambda/2$, since~$Z_r(\omega_r)\le\max_I \chi(h_I,r)^{-\
4644 The \emph{assignment}~$(e,f)$, $e,f\in\{1,2\}$, uses sample~$e$
4652 relevant walks since~$d/W_r=o(1)$ and cutoffs translate with
4658 \item[(i)] The assignment~$(e,f)$ is confined and its ordin
4660  |M_J^{ef}-(M_J^e-S_*)|\le1\,,\qquad J=A,B\,,
4677 equire the following, with~$o(1)$ here a fixed polylogarithm
4679 on minima are at least~$M_J-o(1)$ for the corresponding clas
4686 for each problem, of slack~$o(1)$, with~$|y|=o(1)$ at the central transition 
4711 Then~$0\le x_J(u)+z_J(u)=o(1)$ and~$z_B(0)=o(1)$. Indeed exchange the suffi • ef{l:compact} and~$|y_J(0)|=o(1)$ each suffix is available t • ther problem at extra cost~$o(1)$, since terminal prices agr
4722 so each new walk has slack~$o(1)$. The new walk for~$A$ foll
4766  1 & $[-2,-1]$ & $(y_J^e(-2),s_J)$ & $-x_J^e(-2)$\\
4767  2 & $[-1,-1/2]$ & $(s_J,y_J^f(-1/2))$ & $x_J^f(-1/2)$\\
4768  3 & $[1/2,1]$ & $(y_A^f(1/2),0)$ & $z_A^f(1/2)$\\
4769  4 & $[1,2]$ & $(0,y_A^e(2))$ & $-z_A^e(2)$\\
4772  crossings for assignment~$(e,f)$, near the central height.
4779 Write~$\omega$ for bounds of the form
4781  C(h+\epsilon+L/r)^\beta+o(1)
4787 Fix~$(e,f)$ and any admissible comple •  for~$J$ by subtracting~$M_J^e-c_0^e$ and suffixes by subtracting~$c_0^e$, with superscripts denotin
4792  M_J^e-S_*+\omega\,.
4794 holds with error~$C b^\beta+\omega$.
4798 Use~$\pi_J^e$ to~$-2$, the two incoming  • wo outgoing ones, and~$\pi_A^e$ from time~2. By the offset
4800  -x_J^f(-1/2)-z_A^f(1/2)+C b^\beta+\omega\,.
4802 n~$f$ the portions of~$\pi_J^f$ from~$-1/2$ to zero and~$\pi_A^f$ from zero to~$1/2$ have the desired total cost up to~$o(1)$ by the suffix comparison.  • $ at cost increase at most~$\omega$ by~\eqref{l:short}. Adjust • the endpoints by at most~$b+\omega$ using Proposition~\ref{l:c
4807  M_J^e-S_*+1\,.
4817 mark in sample~$e$ to~$\pi_J^e$ at time~3 and continue. Its suffix costs~$c_0^e+O(1)$ by~\eqref{y:bounds} a • g option costs at least~$M_J^e-o(1)$. For the reverse comparison connect from~$\pi_J^e$ at~$-3$. Both connections  •  endpoint by at most~$d/W_r=o(1)$. Unused options may be dro
4821 sverse changes are at most~$\omega$ and costs at least~$-\omega$ by Proposition~\ref{l:comp
4831  x_l^e(-2)+(\xi/2)\one_{\{l\ne J\}}-\omega\,,\qquad z_A^e(2)-\omega\,.
4836 ilon$ and height~$C\epsilon+o(1)$ of the anchor of~$\pi_l^e$ at~$-2$. In~$e$ connect to~$\pi_l^e$ at~$-3/2$, at most~$\omega$ above its cost between~$-2 •  At the resulting cut~$\pi_l^e$ is within~$\omega$ by motion. Use the endpoin
4838 Continuing on~$\pi_l^e$ gives value at least~$M_J^e$. If~$l\ne J$ the value exceeds~$M_J^e+\xi$. Otherwise the visit n • r shares no edge with~$\pi_J^e$ in~$[-5/4,-1]$, contradict • e second connect from~$\pi_A^e$ at~$3/2$ to the last site 
4847 walk from the site of~$\pi_
… [8362 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:16:55*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`\\kappa(?![A-Za-z])|\bB_?[xy]\b|\bB_?[xiby]\b|B_\{[xy]|\\mathcal [HRBQ](?![A-Za-z])`, "387-445 2750-2975 3546-3830 4208-5210".replace("5210","5208"),15,1450,true)
await vs(String.raw`(?<![A-Z\\a-z])(?:e|f|ef|ee|ff)(?![A-ZA-Za-z])|(?<![A-Z\\a-z])(?:k|k')\b|\\varepsilon|\\eta[\^_ ]|\\delta[\^_ ]`,"4622-5010",10,1450)
await eval(load('vls'))('4671-4689 4777-4787 4872-4885 4897-4907',1350)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Wrote 35 sections to edit/preview
392 can depend on~$\kappa$ and the law.
398 at least~$(\mv-\kappa/2)r-CN$ before
413 he other ball~$B_y=\{d(y,\cdot)\le2h\}$ or~$B_x$. A prefix and
2814  \mathcal R=\{d\le z_1\le 
2834 } that fit in~$\mathcal R$. They use dis
2852 $ and~$y_*=0$. By~\eqref{g:compa
2914 By~\eqref{g:compa
2957 By Lemma~\ref{a:d
2972 \asymp\theta^{-\kappa}$ for small fixed~$\kappa>0$. Extract cr • _s$ for small~$\kappa$. Proposition~
3676 ref{g:jensen}. By~\eqref{d:power
3707  height~$M_0$. By~\eqref{l:lin} 
3711 e l\le vr+2L$. By~\eqref{l:lin} 
3759 at this scale. By~\eqref{l:shape
3787 e radius~$2s$. By~\eqref{g:upper
3793 s at most~$B$. By~\eqref{l:itera
3819  \mathcal B_z=\{v:u\le v_1
3828 y site~$v$ of~$\mathcal B_z$ and from~$v
4208 w\one_{B_z}\mid\mathcal H_w]\ge1/2\,.
4222 }\E[D_{z,w}\mid\mathcal H_z]
4225 project} with~$\mathcal H=\mathcal H_z$, $B=B_z$ an •  then back on~$\mathcal H_z$. The same e
4344 /4$ and~$N/3$. By Corollary~\ref
4373 n~\ref{i:tel}. By~\eqref{m:unifo
4408 ref{l:coords}. By~\eqref{m:close
4457 for large~$n$. By~\eqref{w:growt
4491  new}(\pi)\ge -B_i Q_s
4493 ost~$C e^{-c_3 B_i}$ by~\eqref{d:
4495 (C_2 H_i^2-c_3 B_i)
4509  -(B_i+C_4 P_K) Q_s\l
4516  is at least~$-B_i Q_s$ by~\eqref
4607 intervals~$m$. By~\eqref{v:total
4638  \mathcal H_r=\{|u|\le h,\
4644 weights. Call~$\mathcal H_r$ the hole. W
4711  on~$[0,1/2]$. By Proposition~\r •  prices agree. By optimality and
4798 $ from time~2. By the offsets in
4821 endent of~$D$. By~\eqref{y:comp}
4869  small errors. By test (b) the r
4872  continuation. By Lemma~\ref{y:u
4927 hysical costs. By independence a
4936 ves the holes~$\mathcal H_r$ intact. It 
4977 the two holes~$\mathcal H_r$, including 
5020 ormly to zero. By~\eqref{x:densi
5044 sitive weight. By the two applic
5050 er the change. By~\eqref{x:safe}
5065 es are inside~$\mathcal H_s$ by~$2^{1-B}
5089 (-3.19,1.42) {$\mathcal H_s$};
5094 at (0,-1.24) {$\mathcal H_r$};
5096 ions, outside~$\mathcal H_r$ and inside~$\mathcal H_s$. For an ear

4644 gnment}~$(e,f)$, $e,f\in\{1,2\} • s sample~$e$ with the • m sample~$f$, includi
4658 ignment~$(e,f)$ is conf
4660  |M_J^{ef}-(M_J^e-S_*)|\le1
4662 f sample~$e$ before a
4663 f sample~$f$.
4665 th fixed~$f$ have ide • or fixed~$e$ their va
4718 -y_A(u)\ge\delta_1>0$, where~$\delta_1$ can dep
4727 m sample~$e$. The inn • n sample~$f$.
4744  in {-1.5/e,-.75/f,0/f,.75/f,1.5/e}
4766 $ & $(y_J^e(-2),s_J)$ & $-x_J^e(-2)$\\
4767 $(s_J,y_J^f(-1/2))$ & $x_J^f(-1/2)$\\
4768 $ & $(y_A^f(1/2),0)$ & $z_A^f(1/2)$\\
4769 & $(0,y_A^e(2))$ & $-z_A^e(2)$\\
4772 ignment~$(e,f)$, near t
4775 ion~$\min(\delta_1,1/2)$. A
4787 Fix~$(e,f)$ and any • ting~$M_J^e-c_0^e$ and suff • ting~$c_0^e$, with su
4792  M_J^e-S_*+\omeg
4798 se~$\pi_J^e$ to~$-2$, • nd~$\pi_A^e$ from tim
4800  -x_J^f(-1/2)-z_A^f(1/2)+C b^
4802 tion. In~$f$ the port • of~$\pi_J^f$ from~$-1 • nd~$\pi_A^f$ from zer
4807  M_J^e-S_*+1\,.
4815 ption in~$e$ has both
4817 n samp
… [6818 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:16:55</summary>

````text
<current_time_reminder>It is 2026-12-13 13:16:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:17:06*

````text
exec
await eval(load("vls"))("403-435 4642-4646 4690-4696 4739-4749 4777-4785 4914-4920 5070-5097")
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

   403	In a common field, at the same lag and allowance, any two contacts~$x,y$ satisfy
   404	\begin{equation}\label{c:plan}
   405	 d(x,y)\le |D(x)-D(y)|+10h\,.
   406	\end{equation}
   407	\end{lemma}
   408	\begin{proof}
   409	At~$x$ take minimizing prefixes to the two witnesses and a minimizing tail from~$x$. At~$z$ on these arms, respectively,
   410	\begin{equation*}
   411	 D(z)\le D(x)+2h-d(x,z)\,,\qquad D(z)\ge D(x)+d(x,z)-h\,,
   412	\end{equation*}
   413	by optimality and~$D+V\ge U$. If~\eqref{c:plan} fails, no prefix meets the other contact's tail, and each arm misses the other ball~$B_y=\{d(y,\cdot)\le2h\}$ or~$B_x$. A prefix and tail of the same contact can meet only inside its ball. Opposite prefixes are disjoint by strictness.
   414	
   415	Extend the starts to the left and join the two starts of each type outside the strip. Their order keeps the two joins disjoint. Join the terminal ends to the right. Stopping the arms at first entrance into their balls from outside leaves three disjoint connected sets, each adjacent to both balls and accessible from the outer face. Add an exterior vertex adjacent to all three. Contracting the sets and the two disjoint connected balls gives a~$K_{3,3}$ minor of a finite planar graph, impossible.
   416	\end{proof}
   417	
   418	\begin{figure}[ht]
   419	\centering
   420	\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
   421	 \coordinate (x) at (-3.35,0);
   422	 \coordinate (y) at (3.35,0);
   423	 \draw[pathA] (x) .. controls (-2.5,1.04) and (-1.7,1.15) .. (0,1.15)
   424	                    .. controls (1.7,1.15) and (2.5,1.04) .. (y);
   425	 \draw[pathB] (x) .. controls (-2.5,-1.04) and (-1.7,-1.15) .. (0,-1.15)
   426	                    .. controls (1.7,-1.15) and (2.5,-1.04) .. (y);
   427	 \draw[line width=1.1pt] (x) -- (y);
   428	 \foreach \i in {x,y}{\node[draw,circle,fill=window,minimum size=8mm,inner sep=.3mm] at (\i) {$B_{\i}$};}
   429	 \foreach \i in {-1.15,0,1.15}{\node[markpoint,inner sep=2pt] at (0,\i) {};}
   430	 \node[above=2pt] at (0,0) {enclosed};
   431	 \node[above=2pt] at (0,1.15) {outer face};
   432	 \node[below=2pt] at (0,-1.15) {outer face};
   433	\end{tikzpicture}
   434	\caption{The graph after contraction, before adding the exterior vertex. Each black dot represents a pair of arms joined outside the strip. In any planar drawing one of the three dots is separated from the outer face.}\label{fig:arms}
   435	\end{figure}
  4642	Dyadic times are cuts for large~$n$. Round heights to nearest sites. Use edge midpoints for membership, including in the auxiliary field.
  4643	
  4644	The \emph{assignment}~$(e,f)$, $e,f\in\{1,2\}$, uses sample~$e$ with the weights in~$\mathcal C_r$ taken from sample~$f$, including secondary and auxiliary weights. Call~$\mathcal H_r$ the hole. We allow replacements of both holes, called completions, before making assignments.
  4645	
  4646	Call an assignment \emph{confined} if every walk
… [5570 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:17:06</summary>

````text
<current_time_reminder>It is 2026-12-13 13:17:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:17:14*

````text
exec
await eval(load("vls"))("4650-4666 4701-4714 4930-4941")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  4650	 (X_o,X_o^{\rm abs},Y_o,\Lambda_o)
  4651	\end{equation}
  4652	in physical units. Indeed all modified costs also agree on the relevant walks since~$d/W_r=o(1)$ and cutoffs translate with the centers. We use almost sure uniqueness of the selected walks.
  4653	
  4654	\subsection{The required change}
  4655	
  4656	We change weights outside the holes before making assignments, seeking the following for all four assignments and every admissible completion.
  4657	\begin{enumerate}
  4658	\item[(i)] The assignment~$(e,f)$ is confined and its ordinary minima satisfy
  4659	\begin{equation}\label{y:drop}
  4660	 |M_J^{ef}-(M_J^e-S_*)|\le1\,,\qquad J=A,B\,,
  4661	\end{equation}
  4662	for a common~$S_*$. The values on the right are those of sample~$e$ before any changes or completions.
  4663	\item[(ii)] Its exterior arrays match the original ones of sample~$f$.
  4664	\end{enumerate}
  4665	Thus assignments with fixed~$f$ have identical holes and matching arrays. For fixed~$e$ their values of~$\Delta$ differ by at most four scaled units.
  4666	
  4701	
  4702	The change is a uniform choice from a fixed finite list. Each uses only primary weights on these intervals and fresh randomness, changes only primary weights in~$|y|<D-1$ and has bounded density. The tests can use both samples on each interval. The constants are uniform for large~$n$, with~$S_*$ deterministic given~$r,t$ and the fixed parameters. We may further decrease~$h$ before choosing the changes.
  4703	
  4704	\subsection{Which curves and which costs?}
  4705	
  4706	Work first in either original sample, suppressing the sample index. Write~$y_J(u)$ for the height of~$\pi_J$ at a cut. Let~$c_0$ be the cost of the suffix of~$\pi_A$ from time zero with terminal price. Define on the two witnesses
  4707	\begin{align*}
  4708	 x_J(u)&=\text{prefix cost to }u\text{ including price} - M_J+c_0\,,\\
  4709	 z_J(u)&=\text{suffix cost from }u\text{ including price} - c_0\,.
  4710	\end{align*}
  4711	Then~$0\le x_J(u)+z_J(u)=o(1)$ and~$z_B(0)=o(1)$. Indeed exchange the suffixes from~$1/2$ onward, adjusting the starting heights on~$[0,1/2]$. By Proposition~\ref{l:compact} and~$|y_J(0)|=o(1)$ each suffix is available to the other problem at extra cost~$o(1)$, since terminal prices agree. By optimality and the estimates with~$D_1$,
  4712	\begin{equation}\label{y:bounds}
  4713	 |y_J(u)|+|x_J(u)|+|z_J(u)|\le C_1\quad (|u|\le3)
  4714	\end{equation}
  4930	       \E[\Lambda_o\bar\Lambda_{\bar o} F(o,\bar o,\text{samples})]\,,\qquad
  4931	 \mathfrak m(1)\le C_\epsilon n^\epsilon\quad(\epsilon>0)\,.
  4932	\end{equation}
  4933	For a \emph{fixed} pair of sites we use two operations.
  4934	\begin{enumerate}
  4935	\item The \emph{swap}~$\sigma_r$ interchanges all edge data in~$\mathcal C_r$ of~\eqref{y:regions}, using the same identification as in Section~\ref{y:sec}. This fixed permutation preserves the law and is its own inverse. It permutes the 
… [492 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:17:14</summary>

````text
<current_time_reminder>It is 2026-12-13 13:17:14 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:17:21 UTC

The notation pass turned up a point worth clarifying in the last part of the proof. Two errors were both written as \(o(1)\). One measures cost and the other measures height. I’ll give their bounds separately so readers can see which estimate each step uses.

*Tool call — 2026-12-13 13:17:38*

````text
exec
await eval(load("npadd"))(String.raw`# Names for local boxes, information, and samples.
patch(413,r"no prefix meets the other contact's tail, and each arm misses the other ball~$B_y=\{d(y,\cdot)\le2h\}$ or~$B_x$.",r"no prefix meets the other contact's tail. Each arm from~$x$ misses the closed ball~$B_d(y,2h)$, and each arm from~$y$ misses~$B_d(x,2h)$.")
patch(415,'gives a~$K_{3,3}$ minor',r'gives a~$K_{3,3}$ minor (Figure~\ref{fig:arms})')
patch(428,r'$B_{\i}$',r'$\i$')
patch(434,r'Each black dot',r'The vertices~$x,y$ represent the two balls. Each black dot')
rep(2814,2834,r'\mathcal R',r'\mathcal Q')
rep(3819,3955,r'\mathcal B_z',r'\mathcal Q_z')
rep(3988,4234,r'\mathcal H',r'\mathcal F')
rep(4165,4169,r'\omega_r',r'\tau^{(r)}')
rep(4140,4213,r'\overline Tr',r'\overline T r')
# Ordered pairs of sample indices and corresponding arrays.
pair(4644,4981,('^{ef}',"^{k,k'}"),('_{ef}',"_{k,k'}"),('^f',"^{k'}"),('_f^', " _{k'}^"),('s_f',"s_{k'}"))
sub(4644,4981,r'(?<![A-Za-z\\])e(?![A-Za-z])','k')
sub(4644,4981,r'(?<![A-Za-z\\])f(?![A-Za-z])',"k'")
patch(4677,r'Require the following, with~$o(1)$ here a fixed polylogarithmic multiple of~$Q_L/Q_r$ or~$W_L/W_r$.',r'For a sufficiently large fixed~$C_*$ put~$\varepsilon_n=(\log n)^{C_*} Q_L/Q_r$ and~$\eta_n=(\log n)^{C_*}W_L/W_r$. Both tend to zero uniformly over the allowed radii by~\eqref{w:growth}. We require the following.')
patch(4679,'M_J-o(1)',r'M_J-\varepsilon_n')
patch(4686,'of slack~$o(1)$, with~$|y|=o(1)$',r'of slack at most~$\varepsilon_n$, with~$|y|\le\eta_n$')
patch(4711,'0\\le x_J(u)+z_J(u)=o(1)',r'0\le x_J(u)+z_J(u)\le\varepsilon_n')
patch(4711,'|y_J(0)|=o(1)',r'|y_J(0)|\le\eta_n')
patch(4817,'-o(1)',r'-\varepsilon_n')
rep(4779,4920,r'\omega',r'\delta_r')
patch(4779,r'Write~$\delta_r$ for bounds of the form',r'We collect the approximation errors in a bound')
patch(4781,r'C(h+\epsilon+L/r)^\beta+o(1)',r'\delta_r=C(h+\epsilon+L/r)^\beta+o(1)\,,')
patch(4783,'These bounds and constants',r'The constant~$C$ may increase a bounded number of times. The~$o(1)$ is uniform in~$r$. These bounds and constants')
rep(5085,5086,'hs',r'h\,s')`,
"grep -onE \".{0,16}(k'|delta_r|eta_n).{0,17}\" edit/preview/match.tex|tail -26; grep -onE \"(F_\\{r\\}|F_z|F_z\\^|mathcal [FQ]_)\" edit/preview/encounters.tex|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Wrote 35 sections to edit/preview
232: cost at most~$\delta_r$.
235:efix of~$\pi_l^{k'}$ and suffix of~
235:$\pi_A^{k'}$ to the walk in
235:ore}. Write~$s_{k'}\ge0$ for the re
235:~$l$ in sample~$k'$. Then
237: s_{k'}\le x_l^{k'}(-1/2)+\mathcal 
237:A(\pi_0)+z_A^{k'}(1/2)+\delta_r\,
243:_J^k-S_*)\ge s_{k'}+(\xi/2)\one_{\{
243:l\ne J\}}-\delta_r\,.
248:p} with error~$\delta_r$. Walks in~\eqre
248:o~$l=J$ and~$s_{k'}\le\xi'$ for sma
248:that of~$\pi_J^{k'}$. Lemma~\ref{y:
248:s within~$b/10+\delta_r$ of zero. This a
251:ost~$C b^\beta+\delta_r$. For this small
251:n~$\xi/4$ and~$\delta_r$ small,~\eqref{y
251: most~$\xi$ in~$k'$. The prefix agr
253:In~$k'$ ordinary minima
253:t at most~$M_J^{k'}+C b^\beta+\delt
253: Adjust~$\pi_J^{k'}$ between~$-1/2,
253:ere is within~$\delta_r$ of zero. All su
256:imal prefix in~$k'$ to any~$w'\in\m
258: D_{k,k'}^J(w')+D _{k'}^J
259:{\rm lex}\ D_{k,k'}^J(w)+D _{k'}^J(
279:at (0,-.8) {$(k,k')$};
280:ne] at (0,.8) {$k'$};
299:so the errors~$\delta_r$ total less than
150:mathcal F_
189:mathcal F_
195:mathcal F_
203:mathcal F_
210:mathcal F_
224:mathcal F_
227:mathcal F_
227:mathcal F_

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:17:38</summary>

````text
<current_time_reminder>It is 2026-12-13 13:17:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:17:48*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`(?<![A-Z\\a-z])(?:Q|W)(?![A-Za-z_])|t_j|c_j|\\theta|\\varphi|\\Lambda|c_1|[tb]_1\b`, "4431-4621",23,1300)
await vs(String.raw`\\mathcal [FQBHR]|\\mathcal [XLT]_\w|\\mathfrak [FQL]|\\mathsf [FQL]`, "2750-2855 3807-4214",14,650)
await vs(String.raw`(?<![A-Za-z\\])(?:H_[si]|s_j|z_j|\bU\b|V_0\(|A\(p|A_\w|\\partial_\w A|\\log A|\\gamma|\\theta)\b`, "2478-2505 2695-2740 3241-3333",14,800)
await vs(String.raw`(?<![A-Za-z\\])\b(?:D|g|Z_n)\b|\\delta|\\gamma`, "794-837 1099-1109",16,810)
await vs(String.raw`\\(?:E|Var|Cov)(?![A-Za-z\[\}]|\\(?:big|Big|left)\[)`, "1-5208",18,2050,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

4455  Q=Q_r\,,\quad W=W_r\,.
4459  Q_s/Q\le C K^{-\rho}\,,\qquad K Q_s/Q\ge\sqrt{\alpha K}\,.
4467 interval is at most~$D W/K\le2D w$ in physical units and~$w/W\to0$.
4475  A(\pi)\ge c_1|\Delta P|/Q_{ms}-P_K Q
4525  S=4B_1 K Q_s/Q\,,\qquad t_j^{(l)}=(-S+b_l)Q\,j/K\,.
4529  |U_j-t_j^{(l)}|\le 3 B_2 Q_s\,.
4553 t] at (-.04,.63) {$U_j-t_j^{(l)}$};
4565  in tube~$l$, let~$a_j,c_j$ be its first and last
4567  U_{c_j}-U_{a_j-1}-2P_K Q_s
4568  \ge (-S+b_l)Q\,\frac{c_j-a_j+1}{K}-C_6 B_2 Q_s\
4572 -c_J$ and~$m_j=a_{j+1}-c_j-1$ internally, allowin
4574  \sum_{j=1}^J (c_j-a_j+1)+\sum_{j=0}^J m_
4580 c_4 B_1 K^{3/4} Q_s\gg Q$ by~\eqref{v:rat}.
4585  G_j\ge A_K Q\,,\qquad A_K\longright
4590 nge at least~$\delta_0 W/2$ since~$h/r\le K^{-1 • ion at least~$\delta_0 W/20$. Apply~\eqref{v:ol
4592  G_j\ge c_5\delta_0 W/Q_h-2P_K Q_h-4B_1 Q_s\
4594 Now~$Q_h/Q\le C K^{-\rho/4}$ and~$W=Q^2$. The conclusion fol
4600 A_{\rm new}(\pi)\ge -S Q-J(D Q+C_6 B_2 Q_s)+\sum_{j=0
4602 or cost at most~$(-S+H)Q$, Lemma~\ref{v:switch} • $K$ since~$B_2 Q_s=o_K(Q)$. Both ends have~$m_j
4604 m new}(\pi)\ge (-S+b_l)Q-o_K(Q)\,.
4609 +4B_1 m Q_s\le C_{D,H} Q\,.
4611 st is at most~$C'_{D,H}Q$ since~$m\ge-1$.
4615  C_{D,H}' Q Q_h+C P_K Q_h^2=o_K(W)\,,

2814  \mathcal R=\{d\le z_1\le
2834  that fit in~$\mathcal R$. They use di
3819  \mathcal B_z=\{v:u\le v_
3828  site~$v$ of~$\mathcal B_z$ and from~$
3834 y weights of~$\mathcal B_z$, such that
3906 nary edge in~$\mathcal B_z$.
3927  (.75,2.54) {$\mathcal B_z$};
3955 ix ending in~$\mathcal B_z$ costs at l
3988 ill use. Let~$\mathcal H$ represent ex •  and suppose~$\mathcal H_z\supset\mathcal H$. For an even
3990  G_z\cap B\mid\mathcal H_z)\ge\theta\}
3994 m_z\PP(D_z\mid\mathcal H)
3995 {-1} \PP(B\mid\mathcal H)^{1/2}\,.
3997 \E[Z\one_B\mid\mathcal H]$. Use Cauchy
4148 formation by~$\mathcal H_z$.
4187 I_{z_r(o)}\mid\mathcal H_{z_r(o)}]\ge 
4193 Given~$\mathcal H_z$ price cros
4201  \PP(B_z\mid\mathcal H_z)\le\xi
4208 \one_{B_z}\mid\mathcal H_w]\ge1/2\,.

2480 ares of side~$\theta a$, giving~$O • htly smaller~$\theta$. For the upp
2484 $2+|i|+B\le C H_s(x,y)$.
2488 psilon(z+\log H_s) Q_s$ by nonn
2712 mn locations~$s_j$. For a cross • ~$\pi$ write~$z_j$ for its firs • it to column~$s_j$, $\pi_j$ for • $z_{j-1}$ to~$z_j$, and~$h_j=\lfloor P(z_j)/W_l\rfloor$.
2740  |P(z_j)-P(z_{j-1})|\
3265 ing location~$U$ in~$D_R(x)$  • s~$J_R'(x)=\E U$ by bounded c • ~$J_R''(x)=\E[U Z_R]$ by the 
3271 zer in ties,~$U$ is nondecrea
3273 remainder by~$V_0(Y)$. With prob
3276  V_0(Y_+),\,V_0(Y_-)\ge-C_0\,,
3278 n this event~$U>1/2$ for~$G_I\ge M_0$ and~$U<-1/2$ for~$G_
3286  A(p,\lambda)=
3300  \frac{A(p,r\lambda)}{n/
3306 eft|\log\frac{A(p,r\lambda)}{A(p,\lambda)}\rig
3313  |A(p,\lambda)-A_0(p)|\le C\lamb
3314  0<c_2\le A_0(p)\le C\,.
3316  proves that~$A_0$ is H\"older  •  of exponent~$\gamma=b_0/(2+b_0)$.
3318  obtain~$-h''=A_0$ in distribut • s derivative~$A_0$ bounded abov

814 For~$D=|t'-t|$,
816 A(s,t)+A\sqrt
… [2692 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:17:48</summary>

````text
<current_time_reminder>It is 2026-12-13 13:17:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:17:54*

````text
exec
await eval(load("vls"))("811-830 1097-1101 2449-2459 2710-2719 3265-3280 3285-3319 4450-4459 4572-4581",2300)
await eval(load("vs"))(String.raw`(?:z_\{?j|s_\{?j|X_j|x_j|L_j|\\Delta s|\\Delta z|\bH_s|\bH_\{|\\mathcal [HL])`, "2433-2524 2705-2809",17,820)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2410)
Total output lines: 117

   811	\end{proof}
   812	
   813	\begin{lemma}\label{u:shift}
   814	For~$D=|t'-t|$,
   815	\begin{equation}\label{u:change}
   816	 B_A(s,t')\le C\big(B_A(s,t)+A\sqrt{s D}\big)\,,\qquad
   817	 B_A(s,t)\asymp B_A(s,1/t)\,.
   818	\end{equation}
   819	Both comparisons hold also for~$R_A$.
   820	\end{lemma}
   821	
   822	\begin{proof}
   823	For~$u\ge5D$ one has
   824	\begin{equation}\label{u:changed}
   825	 \dd_{t'}(u)\ge\tfrac23\dd_t(u-D)\,.
   826	\end{equation}
   827	Subtract a support at~$t$ to leave a nonnegative remainder. The sum at~$t'\pm u$ is at least~$2\dd_t(u-D)$ and one term is at least six times the remainder at~$t'$ by convexity along the ray through~$t'$. This gives~\eqref{u:changed}. Test~$kR_A(s,t)=C_0(R_A(s,t)+A\sqrt{sD})$ in~\eqref{u:RA} at~$t'$. For large~$C_0$ the argument is at least~$5D$ and the left side at least~$(8/15)k^2 R_A(s,t)$.
   828	
   829	For the reciprocal comparison take~$t>0$. If~$L$ supports~$g$ at~$t$, $vL(1/v)$ supports it at~$1/t$ since~$g(v)=v g(1/v)$ for~$v>0$. For small~$u$, the reciprocals of~$1/t\pm u$ lie on opposite sides of~$t$ at distances~$\ge cu$. By monotonicity of the remainders~$\dd_{1/t}(Cu)\ge c\dd_t(u)$. This extends to all~$u$ by enlarging~$C$ and using linear growth at infinity. Test fixed multiples of~$R_A$ in both directions. All comparisons pass to~$B_A$.
   830	\end{proof}
  1097	\begin{equation}\label{u:collapse}
  1098	 (M-\tfrac14)(|X|+|Y|)\le 2M\lambda+M/w'+Z_n
  1099	\end{equation}
  1100	with~$Z_n$ bounded in probability independently of~$M,\lambda$, taking~$n\to\infty$ first. Under~\eqref{u:asympen} replace~$M-1/4$ by~$1/4$ and~$2M\lambda+M/w'$ by~$C\lambda+C/w'$ independently of~$\delta,\lambda$. Shifting centers by~$O(1/w')$ changes only rounding constants. On compact sets~\eqref{u:global} bounds the endpoints in probability and cutting at visits bounds all path positions.
  1101	\end{proof}
  2449	\end{equation}
  2450	Indeed on the enlarged slope interval~$|e_t'|$ is bounded by~$C_{C_0}\dd_t(B u_s)/(B u_s)$, by the secant estimate just used and~\eqref{d:both}--\eqref{d:power}.
  2451	
  2452	A uniform stretched exponential tail means~$\PP(Z>v)\le C e^{-c v^\omega}$ for~$v\ge1$ and fixed~$C,c,\omega>0$. We may decrease~$\omega$ at different uses. Write~$D(a,b)$ for the strip cost between~$a,b$ on opposite faces, $l=b_1-a_1\ge2$.
  2453	
  2454	\begin{lemma}\label{g:strip}
  2455	Uniformly over pairs with bounded physical slope, the difference~$D(a,b)-T(a,b)$ has a uniform stretched exponential tail.
  2456	\end{lemma}
  2457	
  2458	\begin{proof}
  2459	For~$l\ge C_1 v$ repeat Lemma~\ref{s:strip} from radius~$v$ at both ends. Sum~\eqref{s:fail} over dyadic~$r\ge c v$ at~$\delta=r^{-1/10}$. A return across distance~$l-2v$ would violate the upper bound~$O(v)$ between visits to the same ball for large~$C_1$. Prescribed end connections cost~$O
… [6720 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:17:55</summary>

````text
<current_time_reminder>It is 2026-12-13 13:17:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:18:04*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`(?<![A-Z\\a-z])(?:H_s|z_\{?j|s_\{?j|z_0|z_m|z_l|\bU\b|V_0|A\(p|A_\w|Z_n|t_j|c_j|a_j|U_j|t_\w|\bQ\b|Q\^|\bW\b|\bW\^)`, "968-1130 2460-2660 2712-2790 3264-3328 4500-4575",8,850,true)
await vs(String.raw`\\mathcal [LF]|\\mathfrak [FL]|\\mathsf [IL]|\\log|\\cts`, "3110-3113 3200-3208 3271-3272 1277-1291",13,350,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Wrote 35 sections to edit/preview
975 t most~$Q|y_i|$. 
990 e with~$Q/w\to d_
1001 p_0|\le Q/w\le m/
1044  Since~$Q/w'\le C • epsilon Q(|Y_1|+| • nd and~$Q\ge c n^
1054 ),j-i)}{Q}\,.
1067 frac{w}{Q}\left((
1070 -|p|\ge Q/w$, for
1074 +\tfrac{Q}{w'}\va
1075 +\tfrac{Q}{w'}\va
1085 og n)^2/Q)$. Free
1098 da+M/w'+Z_n
1100 with~$Z_n$ bounde
1121 w'/(\xi Q^2)\to0$
2464  H_s(x,y)=2+
2472 (Z+\log H_s(x,y)\bi
2484 +B\le C H_s(x,y)$.
2488 (z+\log H_s) Q_s$ b
2506 quad g'(t_p)=p\,,\q • si'(p)=-t_p\,.
2508  Let~$t=t_p$. Consi
2635 mathcal A_i$ of wal
2637 mathcal A_i\\\text{
2638 mathcal A_i} f_i(\p
2645 at cut~$s_j$. Recor
2712 ations~$s_j$. For a •  write~$z_j$ for it • column~$s_j$, $\pi_ • e from~$z_{j-1}$ to~$z_j$, and~$ • floor P(z_j)/W_l\rf
2715 ith~$|P(z_0)|\le m^
2740  |P(z_j)-P(z_{j-1})|\le
2748 nd put~$Q=Q_n$, $W=W_n$. T • )|\le D W$, allow
2750  U=\min_{a
2751 \pi)\le U+\epsilon Q\}\,.
2758 \PP\big(U\in[u,u+ • epsilon Q]\big)
2764 {-1})^c W
2776 )|\le H W\,,\qqua • i)\le H Q\,.
2780 \le C H W$. Every • st~$C H Q$. If~$|
2782 ^{-\rho}W\,.
2787 c|P(z)|/Q-C H Q$. Add t
3265 cation~$U$ in~$D_ • '(x)=\E U$ by bou • '(x)=\E[U Z_R]$ b
3271  ties,~$U$ is non
3273 der by~$V_0(Y)$. Wi
3275 [-R,R]} V_0\le C_0\
3276  V_0(Y_+),\,V_0(Y_-)\ge
3278  event~$U>1/2$ fo • 0$ and~$U<-1/2$ f
3286  A(p,\lambda
3300  \frac{A(p,r\lambda)}{n/Q^3}
3306 og\frac{A(p,r\lambda)}{A(p,\lambda
3313  |A(p,\lambda)-A_0(p)|\le 
3314 <c_2\le A_0(p)\le C
3316 s that~$A_0$ is H\"
3318 -\psi''=A_0$ in dis • }$ and~$A_0$ is bou • frac{1}{A_0(g'(t))}
4504  write~$U_j$ for th
4509  Q_s\le U_j-U_{j-1}
4525 1 K Q_s/Q\,,\qquad t_j^{(l)}=(-S+b_l)Q\,j/K\,.
4529  |U_j-t_j^{(l)}|\
4553 ,.63) {$U_j-t_j^{(l)}$}
4565 $, let~$a_j,c_j$ be its
4567  U_{c_j}-U_{a_j-1}-2P_K
4568 (-S+b_l)Q\,\frac{c_j-a_j+1}{K}-C
4572 a_{j+1}-c_j-1$ inte
4574 j=1}^J (c_j-a_j+1)+\sum

Wrote 35 sections to edit/preview

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:18:04</summary>

````text
<current_time_reminder>It is 2026-12-13 13:18:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:18:09*

````text
exec
await eval(load("vs"))(String.raw`(?:\bs_\{?j|\bs_0|\bs_m|\bz_\{|H_s(?:$|[ (\\$])|\\mathcal K\(|t_\{|\\mathsf [IF])`, "2433-2750 4431-4621",14,580)
await eval(load('vls'))('3269-3273 3111 4524-4532')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2464  H_s(x,y)=2+(|Y(x)|
2472 on\big(Z+\log H_s(x,y)\big)^{C_\
2484 $2+|i|+B\le C H_s(x,y)$.
2643 at columns~$0=s_0<\cdots<s_m=s$ with spaci
2645 g~$i$ at cut~$s_j$. Record
2712 mn locations~$s_j$. For a cross • it to column~$s_j$, $\pi_j$ for • e piece from~$z_{j-1}$ to~$z_j$
2740  |P(z_j)-P(z_{j-1})|\le B W_
4527 r~$U_{j-1}\le t_{j-1}^{(l)}$, s

  3111	For each successive interval add an independent centered normal of standard deviation~$\epsilon Q$, $\epsilon=n^{-3\beta}$, to all prices on its right. This costs at most~$C j\epsilon Q$ in either expectation. Keep each noise attached to its interval.
  3269	 \frac{\sigma}{\sqrt{|I|}}\int_0^Y \one_I(s)\,\diff s\,.
  3270	\end{equation*}
  3271	This is nondecreasing. Taking the largest maximizer in ties,~$U$ is nondecreasing in~$G_I$ by comparison of the two optimizers. The conditional covariance with~$G_I$ is therefore nonnegative.
  3272	
  3273	For~$I=[-1,1]$ the coefficient equals~$\sigma\max(-1,\min(Y,1))/\sqrt2$. Remove this term times~$G_I$ from the objective and denote the remainder by~$V_0(Y)$. With probability at least~$1/2$ over the remaining variables, uniformly in all parameters, one has
  4524	\begin{equation}\label{v:S}
  4525	 S=4B_1 K Q_s/Q\,,\qquad t_j^{(l)}=(-S+b_l)Q\,j/K\,.
  4526	\end{equation}
  4527	Choose strength~1 for~$U_{j-1}\le t_{j-1}^{(l)}$, strength~2 otherwise. The target saving lies in~$[3B_1 Q_s,5B_1 Q_s]$ by~\eqref{v:rat}. The weaker step saves at most~$2B_1 Q_s$, the stronger at least~$10B_1 Q_s$. Thus the error moves toward zero until a sign change. Bounding the overshoot by~\eqref{v:increment} gives (Figure~\ref{fig:target})
  4528	\begin{equation}\label{v:target}
  4529	 |U_j-t_j^{(l)}|\le 3 B_2 Q_s\,.
  4530	\end{equation}
  4531	
  4532	\begin{figure}[tb]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:18:09</summary>

````text
<current_time_reminder>It is 2026-12-13 13:18:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:18:23*

````text
exec
await eval(load("npadd"))(String.raw`# Names used across statements, proofs and diagrams.
rep(814,827,'D',r'\delta')
rep(1098,1100,'Z_n',"J_n'")
rep(2464,2488,'H_s','H^{(s)}')
pair(2643,2712,('s_0','L_0'),('s_j','L_j'),('s_m','L_m'))
pair(2712,2740,('z_0','x_0'),('z_j','x_j'),('z_{j-1}','x_{j-1}'))
patch(3111,r'centered normal of standard deviation~$\epsilon Q$',r'centered normal of variance~$\epsilon^2 Q^2$')
sub(3265,3278,r'(?<![A-Za-z\\])U(?![A-Za-z])','Y^*')
rep(3273,3276,'V_0',r'\widetilde V')
pair(3286,3318,(r'A(p,\lambda)',r'a_\lambda(p)'),(r'A(p,r\lambda)',r'a_{r\lambda}(p)'),('A_0','a_0'),('$A$',r'$a_\lambda$'))
put(4454,4455,r's=\alpha r/K\,,\qquad w=W_s\,.')
sub(4459,4621,r'(?<![A-Za-z\\])([QW])(?![A-Za-z_])',lambda g:g[1]+'_r')
patch(4594,'Q_r^2','Q_r^2') 
pair(4525,4553,(r't_j^{(l)}',r'\theta_j^{(l)}'),(r't_{j-1}^{(l)}',r'\theta_{j-1}^{(l)}'))
pair(4565,4574,('c_j',"a_j'"),('c_J',"a_J'"))
rep(4879,4880,'D _','D_')`,"grep -inE 'L_[mj0]|H\\^\\{\\(s\\)|theta_\\{?j' edit/preview/{crossings,channels}.tex|cut -c1-170; grep -onE '.{0,14}Q_r.{0,9}' edit/preview/channels.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Traceback (most recent call last):
  File "/home/scott/FPP-exponents/endpoint/checks/book/edit/notation.py", line 166, in <module>
    patch(3111,r'centered normal of standard deviation~$\epsilon Q$',r'centered normal of variance~$\epsilon^2 Q^2$')
    ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/scott/FPP-exponents/endpoint/checks/book/edit/notation.py", line 14, in patch
    assert before in L[k],(k,before,L[k])
           ^^^^^^^^^^^^^^
AssertionError: (3111, 'centered normal of standard deviation~$\\epsilon Q$', 'For each successive interval add an independent centered normal of variance~$\\epsilon^2 Q^2$, $\\epsilon=n^{-3\\beta}$, to all prices on its right. This costs at most~$C j\\epsilon Q$ in either expectation. Keep each noise attached to its interval.')
edit/preview/crossings.tex:116:For one path we will use a second counting argument which allows an initial interval wider than~$W_s$. Let~$m$ be a large integer with~$l=\
edit/preview/crossings.tex:128:For a full-plane path segment~$\pi'$ of displacement~$z$ between columns at one of the distances~$l_j$, set
8:A(\pi)=A(\pi)/Q_r\,.
41: Q=Q_r\,,\quad 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:18:23</summary>

````text
<current_time_reminder>It is 2026-12-13 13:18:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:18:29*

````text
exec
await eval(load("npfix"))(d=>d.replace(/^patch\(3111,.*\n/m,'').replace(/^patch\(4594,.*\n/m,''),"grep -onE '.{0,14}Q_r.{0,9}' edit/preview/channels.tex; grep -onE '.{0,18}(a_0|a_\\\\lambda).{0,24}' edit/preview/smoothing.tex")
await eval(load("vs"))(String.raw`\\E(?![A-Za-z])`, "2617-2619 2637-2639 3103-3106 3151-3153 3426-3429 3527-3529 4035-4040 4356-4359",108,1300,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Wrote 35 sections to edit/preview
8:A(\pi)=A(\pi)/Q_r\,.
44: Q_s/Q_r\le C K^{
44:,\qquad K Q_s/Q_r\ge\sqrt{
110: S=4B_1 K Q_s/Q_r\,,\qquad
110:{(l)}=(-S+b_l)Q_r\,j/K\,.
153: \ge (-S+b_l)Q_r\,\frac{a
165:^{3/4} Q_s\gg Q_r$ by~\eqr
170: G_j\ge A_K Q_r\,,\qquad
179:Now~$Q_h/Q_r\le C K^{
179:/4}$ and~$W_r=Q_r^2$. The 
185:w}(\pi)\ge -S Q_r-J(D Q_r+
187:t most~$(-S+H)Q_r$, Lemma~
187:~$B_2 Q_s=o_K(Q_r)$. Both 
189:i)\ge (-S+b_l)Q_r-o_K(Q_r)
194:_s\le C_{D,H} Q_r\,.
196:most~$C'_{D,H}Q_r$ since~$
200: C_{D,H}' Q_r Q_h+C P_
146: a_\lambda(p)=
166:{a_{r\lambda}(p)}{a_\lambda(p)}\right|
171:By compactness~$a_\lambda$ is bounded above and a
171:mall range~$\lambda_0/2\le\lambda\le\lambda_0
173: |a_\lambda(p)-a_0(p)|\le C\lambda^{b_0}\,
174: 0<c_2\le a_0(p)\le C\,.
176:0)}$ proves that~$a_0$ is H\"older continuous
178:o obtain~$-\psi''=a_0$ in distributions. Inte
178:'=(g')^{-1}$ and~$a_0$ is bounded above and a
180: g''(t)=\frac{1}{a_0(g'(t))}\,,\qquad 0<c\le

Wrote 35 sections to edit/preview
2617  \E\exp\left(-\lambda\inf_\pi
2637  \E\sup_{\substack{\pi_i\in\mathcal A_i\\\text{edge-disjoint}}}\prod_i f_i(\pi_i)
2638  \le\prod_i\E\sup_{\pi\in\mathcal A_i} f_i(\pi)\,,
3103  \left|\E\min_i\{u_i+F(y_i)-F(0)\}
3104    -\E\min_i\{u_i+\sqrt{2\Gamma}\,\Bw(y_i)\}\right|\\
3151  J_R(x,B)&=-\E\min_{Y\in\mathcal G_W,\ |Y|\le R}
3426  \E\int_{-n^4}^{n^4}\phi((b-\delta d)/Q)V_i^*(b)\,\diff b\right|
3527  \E\phi(\Delta/Q)&=\sum_{o\in\mathcal O}\E[Y_o\phi(\Delta/Q)]+O(n^{-c_1})\,,\label{i:sumY}\\
3528  \sum_{o\in\mathcal O}\E\Lambda_o&\le C_\epsilon n^\epsilon\qquad\text{for every }\epsilon>0\,.\label{i:mass}
4035  \E\#\{o\in\mathcal E:\text{more than }\delta|\mathcal D|\text{ radii fail at }o\}
4356  \E\sum_{o\text{ outside the retained time range}}\Lambda_o\le C n^{-c_4}\,.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:18:30</summary>

````text
<current_time_reminder>It is 2026-12-13 13:18:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:18:37*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nexec(open('edit/notation.py').read())\nfor i in [248,261,264,266,467,1612,2028,2101,2271,2617,2618,2619,3050,3122,3151,3152,3153,3425,3426,4031,4035,4036,4092,4221,4356,4375,5134,5139]:print(i,L[i])\nfor i,l in enumerate(L):\n if not l:continue\n for m in re.finditer(r'\\[[^][,]{1,14}\\]',l):\n  if re.fullmatch(r'\\[(?:[a-z]{1,4}|[A-Z]{1,4}|\\([0-9+\\\\a-z]+\\)[a-z]+)\\]',m[0]):print(i,l[max(0,m.start()-11):m.end()+6])\nPY",1400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Wrote 35 sections to edit/preview
248 Thus almost surely there are only finitely many paths of bounded cost from each site. A geodesic, a path attaining minimum cost, exists also in any connected subgraph. Subadditivity of~$a(z)=\E T(0,z)$, the bound~$a(z)\le|z|_1\E\tau_e$ and~\eqref{b:length} give the norm~$\mu$ in Section~\ref{intro}, with~$c|z|\le\mu(z)\le a(z)$ and all the symmetries of the square.
261  \E[Z\log Z]-\E Z\log\E Z
264  \le C n\lambda^2\E Z
266 for~$|\lambda|\le b/2$. Indeed an increase requires~$e$ on the old minimizer~$\pi$ and is bounded by the independent~$\tau'_e$. Integrating the derivative of~$\lambda^{-1}\log\E e^{\pm\lambda Y}$ from zero gives~$\log\E e^{\pm\lambda(Y-\E Y)}\le C n\lambda^2$. This gives~\eqref{b:tail} for~$Y$. By~\eqref{b:length} and~\eqref{b:pres} the restriction changes the answer with exponentially small probability for large~$C_0$, hence changes the mean exponentially little by Cauchy--Schwarz. This suffices for~$u\le c_1 n$, and a prescribed path suffices above that range.
467  \int_\R\E\sum_x H_x\one_{E_x(H_x,c)}\,\diff c\le C\,.
1612  \E K(\widehat F_{i-m}(a-m),\widehat F_0(a))\le \E K(\widehat F_i(a),\widehat F_0(a))-b_*\,.
2028  0<\PP(\mathcal Z_Y\cap I_0=\varnothing)\le 1/\E N_k\,.
2101  \E\mathcal A_1(x,x+v+\sigma r)\le C r\qquad (0<r<d_0/2)\,.
2271  0\le \E X_s\,,\qquad \E (X_s)_+\le C Q_s\,.
2617  \E\exp\left(-\lambda\inf_\pi
2618      \left\{\frac{A(\pi)}{Q_l}-\eta\frac{|P(z)|}{W_l}\right\}\right)\le e^{-b}\,.
2619 \end{equation}
3050  \mathcal R(1)=\frac{\E\Delta_d^2-\E\Delta^2}{2d}\,.
3122 The distributional second derivative of~$V_0$ is~$-\operatorname{Law}(\Delta)$. Thus~$V_0*\varrho$ has second derivative~$-\E\varrho(\,\cdot-\Delta)$ and fourth derivative bounded by~$\|\varrho''\|_\infty\le C(\epsilon Q)^{-3}$. Evaluate at the fresh normal instead of zero. Taylor expansion through order three and symmetry give the change
3151  J_R(x,B)&=-\E\min_{Y\in\mathcal G_W,\ |Y|\le R}
3152            \big\{\mathcal K(Y)-xY+B(Y)\big\}\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
3153  \mathcal H_n(x)&=\frac nQ\left(\psi(p)-\psi(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
3425  \left|\mathcal R(\phi)-\frac1d\sum_{i=0}^{m-1}
3426  \E\int_{-n^4}^{n^4}\phi((b-\delta d)/Q)V_i^*(b)\,\diff b\right|
4031  \E|\mathcal E|^j\le C_{j,\epsilon} n^\epsilon\,.
4035  \E\#\{o\in\mathcal E:\text{more than }\delta|\mathcal D|\text{ radii fail at }o\}
4036        \le C n^{-c_1}\,.
4092  \left(\E|\mathcal E|^j\right)^{1/j}
4221  \sum_z\E D_z\le C_3\,,\qquad
4356  \E\sum_{o\text{ outside the retained time range}}\Lambda_o\le C n^{-c_4}\,.
4375  \left(\frac{b_L}Q+\frac dW\right)\sum_{o\in\mathcal O}\E X_o^{\rm abs}\,.
5134  \E_*\mathfrak m(a_{J+1}< J/2)
5139  \E_*\mathfrak m(j_*=J+1)\le C n^{-c_4}
36 \fancyhead[L]{\smal
37 \fancyhead[R]{\smal
160 gin{figure}[htb]
169   \node[left] at (0
418 gin{figure}[ht]
1025 gin{figure}[ht]
1481 gin{figure}[ht]
2889 gin{figure}[tb]
3391
… [291 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:18:37</summary>

````text
<current_time_reminder>It is 2026-12-13 13:18:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:19:03*

````text
exec
await eval(load("npadd"))(String.raw`# Expected values and second moments.
def expect(k,j,x,bracket='',pre=''):
 lhs=r'\E'+pre+(' ' if x[:1].isalpha() else '')+x
 if x==' (X_s)_+':x=x[1:]
 rhs=r'\E'+pre+bracket+'['+x+bracket+']'
 rep(k,j,lhs,rhs)
for k,j,x in [
(221,3027,r'\min(U_A,U_B+c)'),(3027,3027,r'\min(U_A^d,U_B+c)'),
(224,224,r'\phi((U_A-U_B)/Q)'),(248,248,'T(0,z)'),(248,248,r'\tau_e'),
(261,264,'Z'),(266,266,'Y'),(266,266,r'e^{\pm\lambda Y}'),(266,266,r'e^{\pm\lambda(Y-\E[Y])}'),
(343,343,r"\min(u_1',u_2+c)"),(343,343,r"\min(u_1,u_2+c)"),
(1188,1188,'Y_k'),(1402,1986,'L_m(c)'),(1588,1588,'D_n(0,y)'),
(1612,1612,r'K(\widehat F_{i-m}(a-m),\widehat F_0(a))'),(1612,1612,r'K(\widehat F_i(a),\widehat F_0(a))'),
(1673,1673,'|X|'),(1675,1675,'X_+'),(1675,1675,'X'),(2026,2028,'N_k'),
(2101,2101,r'\mathcal A_1(x,x+v+\sigma r)'),(2208,2208,'X^2'),(2224,2224,'T_{N,t}'),
(2271,2414,'X_s'),(2271,2271,' (X_s)_+'),(2403,2403,'|X_s|^l'),
(2628,2628,r'Z_\eta'),(2628,2628,'Z_0'),(3037,3543,r'\phi(\Delta/Q)'),
(3050,3050,r'\Delta_d^2'),(3050,3050,r'\Delta^2'),
(3117,3124,r'\varrho(\Delta)'),(3122,3122,r'\varrho(\,\cdot-\Delta)'),
(3182,3182,'F_{s,q}(0)'),(3194,3194,'V_N^*'),(3236,3236,'F_{n,p}(0)'),
(3265,3265,'Y^*'),(3528,3528,r'\Lambda_o'),(3541,3541,r'\bar X_{\bar o}'),
(3659,3659,'e^{aV_I}'),(3981,3981,'Z^j'),(4031,4092,r'|\mathcal E|^j'),
(4221,4221,'D_z'),(4375,4375,r'X_o^{\rm abs}')]:
 expect(k,j,x)
patch(1985,r"\E(U'-U)",r"\E[U'-U]")
patch(2414,r"\E(H-X_{ks})",r"\E[H-X_{ks}]")
expect(467,467,r'\sum_x H_x\one_{E_x(H_x,c)}',r'\Big')
expect(2637,2637,r'\sup_{\substack{\pi_i\in\mathcal A_i\\\text{edge-disjoint}}}\prod_i f_i(\pi_i)',r'\Big')
expect(2638,2638,r'\sup_{\pi\in\mathcal A_i} f_i(\pi)',r'\Big')
expect(3103,3103,r'\min_i\{u_i+F(y_i)-F(0)\}',r'\big')
expect(3104,3104,r'\min_i\{u_i+\sqrt{2\Gamma}\,\Bw(y_i)\}',r'\big')
expect(3426,3426,r'\int_{-n^4}^{n^4}\phi((b-\delta d)/Q)V_i^*(b)\,\diff b',r'\Big')
expect(4035,4035,r'\#\{o\in\mathcal E:\text{more than }\delta|\mathcal D|\text{ radii fail at }o\}',r'\big')
expect(4356,4356,r'\sum_{o\text{ outside the retained time range}}\Lambda_o',r'\Big')
expect(5134,5134,r'\mathfrak m(a_{J+1}< J/2)',r'\big','_*')
expect(5139,5139,r'\mathfrak m(j_*=J+1)',r'\big','_*')
patch(2617,r'\E\exp',r'\E\left[\exp')
patch(2618,r'\right)\le',r'\right)\right]\le')
patch(3151,r'\E\min',r'\E\Big[\min')
patch(3152,r'\big\}\,,',r'\big\}\Big]\,,')`,
"grep -onE '.{0,16}\\\\E\\[.{0,32}' edit/preview/{basic,contact}.tex|head -18")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Wrote 35 sections to edit/preview
edit/preview/basic.tex:13:tivity of~$a(z)=\E[T(0,z)]$, the bound~$a(z)\le|z|_
edit/preview/basic.tex:13:1\E[\tau_e]$ and~\eqref{b:length} gi
edit/preview/basic.tex:26: \E[Z\log Z]-\E[Z]\log\E[Z]
edit/preview/basic.tex:27: &\le\sum_e\E[\one_{\{Y'>Y\}}(e^{\lambda Y'}-Z
edit/preview/basic.tex:28: \lambda^2\sum_e\E[Z\one_{\{e\in\pi\}}(\tau'_e)^2 e
edit/preview/basic.tex:29:\le C n\lambda^2\E[Z]
edit/preview/basic.tex:31:\lambda^{-1}\log\E[e^{\pm\lambda Y}]$ from zero giv
edit/preview/basic.tex:31:es~$\log\E[e^{\pm\lambda(Y-\E[Y])}]\le C n\
edit/preview/contact.tex:28: \big(\E[\min(u_1',u_2+c)]-\E[\min(u_1,u_
edit/preview/contact.tex:29: =\frac12\E[(u_1-u_2)^2]-\frac12\E[(u_1'-u_2

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:03</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:19:09*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`\\(?:E|Var|Cov)(?![A-Za-z\[\}]|\\(?:big|Big|left)\[|[_])`, "1-5208",18,405,true)
await vs(String.raw`(?<=.)e\^(?!\{)|(?<=[a-zA-Z])e\^\{|\bexp\(|\bexp\^\{`, "1-5208",11,840,true)
await eval(load("b"))("ls -la edit; cat edit/preview/front.tex; cat edit/preview/natural.tex|sed -n '83,91p'");await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

Wrote 35 sections to edit/preview

Wrote 35 sections to edit/preview
107 ag{U}
 \E[\exp(b\tau_e)]<\ • 3}\big)\le\exp(-v)\,.
\end
525  at most~$\exp(C(n/l)\log(
537 , giving~$\exp(Cn/l)$ list
551  at most~$\exp(V\alpha^2)$
553 ge\tfrac14\exp(-2H-V\alpha
579 at least~$\exp(-\ell(I_v(a
586 at least~$\exp(-n(I_v(a)+\ • eces and~$\exp(C(n/m)\log(
652  \le C\exp(-c_1 h/L^{C
661  C\exp(-c_1 R/L^{C
751   +C\exp(-c_1 R/L^{C
755 Set~$f(u)=\exp(D_0 u/(\log
961 {k,C_0,d} \exp(-c(C_0,d) k
1023 at most~$C\exp(-c_\epsilon
1311  C\exp(-c_1\delta^
1344  at most~$Ce^{-c_1 h}$. T
1724 d~$E\le 2nue^{-l}\le C Q 
1739 (r,s)\le C e^j\le C e^{l
1789  at most~$\exp(C (N/s)\log
2051 D/l)^{C l}\exp(-c_1 l v^\o
2053  at most~$\exp(-c_2 l v^\o • $C\log(2D)\exp(-c_3 D^{\om
2342 ability~$C\exp(-cD^\omega)
2349 at most~$C\exp(-c D^\omega
2363 D)^j\big(C\exp(-cD^\omega)
2660  \exp(-bkm/2-a V(
2665  \exp(-a Bkm/2)
2728 remum of~$\exp(\lambda V(\
2735  at most~$\exp(C_2m-c_2B_0
2840 )^{N_0}\le\exp(m^{-2\gamma
2844 )^{m/2}\le\exp(-c_1 m^{\et
2943 at most~$C\exp(-c m^c)$.
2968 bound is~$\exp(C_3 m)2^m p
2972 ability~$C\exp(-c m^c)$ th
3259 =\E[D_R(x)\exp(b Z_R-b^2 R
4133  most~$C H\exp(-c m_2^c)$ 
4485  \exp(-C_2 H_i^2)
4495  C\exp(C_2 H_i^2-c
4500  at most~$\exp(2 C_2 K H_2

total 32
drwxr-x---+  3 scott scott  4096 Dec 13 13:11 .
drwxr-x---+ 12 scott scott  4096 Dec 13 13:09 ..
-rw-r-----+  1 scott scott  7221 Dec 13 13:11 author.json
-rw-r-----+  1 scott scott 12278 Dec 13 13:19 notation.py
drwxr-x---+  2 scott scott  4096 Dec 13 13:11 preview
\thispagestyle{plain}
\begin{center}
  {\LARGE Fluctuations and curvature in planar\\[3pt] first-passage percolation\par}
\end{center}
\begin{abstract}
We study first-passage percolation on the square lattice with independent, identically distributed edge weights. For useful laws with an exponential moment, we obtain passage time fluctuations of order~$n^{1/3}$ over distance~$n$ in every direction. We also obtain uniform convexity and~$C^{2,\gamma}$ regularity of the limit shape. The proof relates the variance to the cost of changing direction. To determine this cost, we study how the expected minimum passage time from two groups of sources changes as they move apart. An exchange of weights near the meeting points of optimal paths leads to a comparison with Brownian motion.
\end{abstract}
For each summand the negative covariance with~$T_*$ is its mean drop on conditioning on~$G_{ji}$. Couple the conditioned weights below the original ones. Sample successively with the same uniforms, keeping the exterior fixed. Given each partial history the density relative to the original law in the next coordinate is proportional to the conditional probability of the decreasing event, a nonincreasing function. The conditional quantile is therefore no larger, also for atoms.

If an old step in~\eqref{q:many} starts in the specified cell, the cost decreases by at least~$2Q^{(L)}$ using~\eqref{q:verylow} betwee
… [820 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:09</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:09 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:19:14 UTC

I’ve converted the variance statements and checked the expectation brackets. I’ll run a low-priority LaTeX build of the working copy now to catch broken references and crowded displays while Fable continues reading the frozen draft.

*Tool call — 2026-12-13 13:19:19*

````text
exec
store("edexp",String.raw`def convert_exp(s):
 out=''
 while 'e^{' in s:
  idx=s.index('e^{')
  t=idx+3
  bal=1
  while bal:
   bal+=(s[t]=='{')-(s[t]=='}')
   t+=1
  body=s[idx+3:t-1]
  assert '\n' not in body and len(body)<100, body
  if body=='-(l-j)':body='j-l'
  out+=s[:idx]+r'\exp('+body+')'
  s=s[t:]
 return (out+s).replace('C e^j',r'C\exp(j)').replace(r'C \exp(',r'C\exp(').replace(r'2 \exp(',r'2\exp(')
for i in range(1,len(L)):
 if L[i] is not None:L[i]=convert_exp(L[i])
`)
await eval(load("npadd"))(load('edexp'))
await eval(load("b"))("mkdir -p edit/out; cp -p run.sh layout assemble.py edit; cd edit; ln -snf preview src; bash run.sh all",880,800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.0 seconds
Output:


Wrote 35 sections to edit/preview

planar words 45752 lines 5200 labels 597
unused 151 a:all, a:count, a:sparse, b:D, b:heavysec, b:oblique, basics, c:E, c:J, c:L2, c:contact, c:erasebd, c:flat, c:integration, c:move, c:regular, c:top, d:all, d:avoid, d:fast, d:flat, d:gain, d:goodcontrib, d:marked, d:marktotal, d:middle, d:price, d:rec, d:red, d:region, e:H, e:bands, e:outside, e:sec, f:H, f:extremes, f:firstwidth, f:obst, f:rate, f:select, f:smallB, f:two, f:widths, g:hits, g:profiles, g:rough, h:cuts, h:exchange, h:sizes, h:spacing, i:C, i:D, i:K, i:invariance, i:level, j:compare, j:cost, j:dual, j:dyadic, j:error, j:iterate, j:join, j:loc, j:profile, j:shift, j:value, k:cover, k:many, k:mom, k:product, l:all, l:contract, l:local, l:price, m:ends, m:measure, m:sec, main:shape, n:projection, n:scale, n:soft, n:support, o:box, o:count, o:fine, o:number, o:resample, p:concl,

90053
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:20</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:20</summary>

````text
<command_sessions>running 34488 90053</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:19:25*

````text
exec
await eval(load("b"))("python3 tests/notation.py edit/out/planar.tex; grep -onE '.{0,32}(\\be\\^|[a-z]e\\^|newe\\^|\\\\kappa_\\{n|h\\(p\\)|-h\\(q\\)|\\\\ell_\\*\\(|\\\\cts|mathsf I).{0,29}' edit/out/planar.tex | head -55",1300)
text(await tools.write_stdin({session_id:90053,chars:"",yield_time_ms:1000,max_output_tokens:700}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

edit/out/planar.tex 5200 lines
Probabilistic operators Counter({'\\E': 115, '\\PP': 71, '\\Var': 13, '\\Cov': 4})
Unused macros
Every variance occurrence:
  82 \DeclareMathOperator{\Var}{Var}
 124  \Var[T(0,z)]\asymp |z|^{2/3}\,,\qquad \E[T(0,z)]-\mu(z)\asymp |z|^{1/3}\,.
 824  \sqrt{\Var[T_{n,t}]}+\E[T_{n,t}]-n g(t)
1240  c n^2\le C n w\,\Var[T_{n,t}]\le C n w\, Q^2\,.
1804 ar(n,t)\asymp R(n,t)\asymp\sqrt{\Var[T_{n,t}]}\,.
1817 In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. Mo
2204     \le\sqrt{\E[X^2]\,\Var[T_*]}\le C_L k^{1/2+\rho}\sqrt{\Var[T_*]}\,.
2204 [T_*]}\le C_L k^{1/2+\rho}\sqrt{\Var[T_*]}\,.
2206 ther hand~\eqref{u:tail} gives~$\Var[T_*]\le C k^{2\rho} (Q^{(L)})^2$ by~\eqref{q:interval}. Taking~$k$ arbitrarily
2391  \E[X_s]\ge c Q_s\,,\qquad \Var[X_s]\ge c Q_s^2\,,
2394 ~$\E[T(0,z)]-\mu(z)\asymp \sqrt{\Var[T(0,z)]}$ for every nonzero lattice vector~$z$.
2407  c k\le\liminf\frac{\Var[X_{ks}]}{Q_s^2}\le C k^{2\beta_1}\,.
3250 Indeed~$\Var[Z_R]=2R/\sigma^2$ and~$\Cov[-\sigma\Bw(Y),Z_R]=Y$ on the interval. A shift of 
73:\newcommand{\cts}{\mathsf C}
377:n{equation}\label{c:bound}\tag{$\cts_a$}
498:Write~$\mathsf I_K$ for the following asserti
499:n{equation}\label{r:flat}\tag{$\mathsf I_K$}
505:Under~\eqref{U}, $\mathsf I_{1/20}$ holds.
589:Suppose~$(\mathsf I_K)$ holds. Fix~$0<a<K$ and c
626:Under~\eqref{U}, $(\mathsf I_K)$ implies~$(\cts_a)$ for e
1317:Assume~$(\cts_a)$ of~\eqref{c:bound} for s
1326:}, and~\eqref{s:fail} absorbs~$(\cts_a)$ since~$4b<a$.
1343:\item Assuming~$(\cts_a)$ for any fixed~$a>0$, tak
1347:\item Assuming~$(\cts_{200})$, take~$m$ a sufficie
1691:\item Assuming~$(\cts_a)$ for any fixed~$a>0$, tak
1692:\item Assuming~$(\cts_{200})$, take~$M(l)=1$ and~$
1744:Under~$(\cts_{200})$ we have, for some~$\
1770:Under~\eqref{U}, $(\mathsf I_K)$ holds for every fixed~$K
1770:>0$. Consequently~$(\cts_a)$ holds for every fixed~$a
1786:roposition~\ref{f:allC} gives~$(\cts_{200})$, so~\eqref{f:finalW}

{"chunk_id":"655c7d","wall_time_seconds":0.00000539,"exit_code":1,"original_token_count":254,"output":"\n\nLaTeX Warning: Reference `w:low' on page 47 undefined on input line 2067.\n\n\nLaTeX Warning: Reference `n:finite' on page 47 undefined on input line 2069.\n\n\nLaTeX Warning: Reference `z:chain' on page 47 undefined on input line 2071.\n\n\nLaTeX Warning: Reference `z:detzero' on page 47 undefined on input line 2071.\n\n\nLaTeX Warning: Reference `b:monge' on page 47 undefined on input line 2082.\n\n[47]\n./planar.tex:2084: Undefined control sequence.\nl.2084 \\Phiefine\n                ~$\\Phi(x,y)=\\mathcal A_1(x,y+v)$ with~$v$ from Proposition~\\...\n \nHere is how much of TeX's memory you used:\n 27924 strings out of 478287\n 519791 string characters out of 5849290\n 813975 words of memory out of 5000000\n 44907 multiletter control sequences out of 15000+600000\n 602794 words of font info for 291 fonts, out of 8000000 for 9000
… [205 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:25</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:25</summary>

````text
<command_sessions>running 34488</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:19:34*

````text
exec
store("edbuild",`async (ms=9000)=>await eval(load('b'))("cd edit; bash run.sh all | grep -v '^unused'",700,ms)`)
await eval(load("npfix"))(d=>d.replace("rep(2095,2097,'D',",String.raw`sub(2095,2097,r'(?<![A-Za-z\\])D(?![A-Za-z])',`).replace("sub(530,1807,","sub(502,1807,"))
await eval(load("edbuild"))(620)
await eval(load("b"))("python3 - <<'PY'\nimport re,collections\nfrom pathlib import Path\nw=[];c=[]\nfor src in ['audit/v1/planar.tex','edit/out/planar.tex']:\n t=Path(src).read_text(); c.append(collections.Counter(re.findall(r'\\\\[A-Za-z]+',t)));w.append(collections.Counter(re.findall(r'(?<![A-Za-z\\\\])[A-Za-z]{3,}(?![a-zA-Z])',t)))\nprint('macros',list((c[1].keys()-c[0].keys())),list(c[0].keys()-c[1].keys()));print('words',list(w[1].keys()-w[0].keys()));print('gone',list(w[0].keys()-w[1].keys()))\nPY",725)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:


Wrote 35 sections to edit/preview


8528
macros ['\\Big', '\\vartheta', '\\overline', '\\Phi', '\\perp', '\\widehat', '\\nearest', '\\Rbar', '\\psi', '\\Xi'] ['\\sgn', '\\osc', '\\Ent', '\\eps', '\\sd', '\\N', '\\vol']
words ['inversion', 'collect', 'sources', 'relates']
gone ['Invert', 'osc', 'yielding', 'vol', 'fluctuation', 'nue', 'iid', 'moved', 'Ent']

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:35</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:35 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:35</summary>

````text
<command_sessions>running 8528 34488</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:19:43*

````text
exec
text(await tools.write_stdin({session_id:8528,chars:"",yield_time_ms:1000,max_output_tokens:700}));text(load("bv"))
await eval(load("b"))("grep -nE 'Overfull|Warning:|Undefined' edit/out/planar.log |tail -17; cat edit/preview/{upper,windows}.tex|grep -E 'Rbar|p=2'|head -13")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"121871","wall_time_seconds":0.00000544,"exit_code":0,"original_token_count":38,"output":"planar words 45752 lines 5200 labels 597\nOutput written on planar.pdf (117 pages, 1090213 bytes).\nPages:           117\nFile size:       1090213 bytes\n"}
async (pages=[1],width=910,name="test")=>{for(let p of pages){let r=await tools.exec_command({cmd:"pdftoppm -f "+p+" -l "+p+" -singlefile -scale-to-x "+width+" -scale-to-y -1 -png out/"+name+".pdf out/page",workdir:load("bdir")});if(r.exit_code)text(r);else image(await tools.view_image({path:load("bdir")+"/out/page.png"}))}}
For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$\Rbar(s,t)$ by
 \Rbar(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t)\,.
 \PP\big(|T_{n,t}-n g(t)|> C x^2 \Rbar(n,t)\big)\le \exp(-x)\,.
 \Rbar_A(s,t)=\sup_{1\le m\le s}(s/m)^\rho R_A(m,t)\,.
Thus~$R_1=R$ and~$\Rbar_1=\Rbar$. In this section comparisons are uniform on each fixed bounded slope interval. If the reciprocal of a slope also appears, both slopes must be in the interval.
 r^\rho \Rbar_A(s,t)\le \Rbar_A(r s,t)&\le\sqrt r\,\Rbar_A(s,t)\,,\label{u:timeB}\\
 b \Rbar_A(s,t)\le \Rbar_{b A}(s,t)&\le b^2 \Rbar_A(s,t)\,.\label{u:ampl}
 \Rbar_A(s,t)\le C\big(A^2 s^\rho+A\sqrt s\big)\,,\qquad
 \Rbar(s,t)\le C s^\rho R(s,t)^{1-2\rho}\,.
The even convex function~$\dd_t$ vanishes at zero, is bounded by~$Cu$ for~$u>0$ and bounded below by~$cu$ for large~$u$. Dividing the left side in~\eqref{u:RA} by the candidate value, dilation by~$b$ increases the ratio by a factor at least~$b$ once positive. This gives existence, uniqueness and~\eqref{u:rough}. Test~$R_A,\sqrt r R_A$ at length~$rs$ and~$bR_A,b^2R_A$ at parameter~$bA$, using convexity at zero. Taking suprema gives the assertions for~$\Rbar_A$, splitting at~$m=s$. For the last bound interpolate~$R(m,t)\le\min(R(s,t),C\sqrt m)$.
 \Rbar_A(s,t')\le C\big(\Rbar_A(s,t)+A\sqrt{s \delta}\big)\,,\qquad
 \Rbar_A(s,t)\asymp \Rbar_A(s,1/t)\,.
For the reciprocal comparison take~$t>0$. If~$L$ supports~$g$ at~$t$, $vL(1/v)$ supports it at~$1/t$ since~$g(v)=v g(1/v)$ for~$v>0$. For small~$u$, the reciprocals of~$1/t\pm u$ lie on opposite sides of~$t$ at distances~$\ge cu$. By monotonicity of the remainders~$\dd_{1/t}(Cu)\ge c\dd_t(u)$. This extends to all~$u$ by enlarging~$C$ and using linear growth at infinity. Test fixed multiples of~$R_A$ in both directions. All comparisons pass to~$\Rbar_A$.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:43</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:43</summary>

````text
<command_sessions>running 34488</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:19:48*

````text
exec
await eval(load("b"))("grep -nE 'label\\{(th:main|main:|fig:|u:cor)' edit/out/planar.aux|cut -c1-90; grep -onE '.{0,14}(\\\\Phi|\\\\psi|\\\\Gamma|p_\\*|\\\\kappa|\\\\dd)\\w?\\(.{0,18}' edit/preview/{road,smoothing,response,profiles,zero}.tex|head -18; ls audit; cat audit/request-v1*")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

24:\newlabel{th:main}{{A}{1}{Fluctuations and curvature}{maintheorem.4}{}}
25:\newlabel{main:size}{{1.1}{1}{Fluctuations and curvature}{equation.5}{}}
26:\newlabel{main:tail}{{1.2}{1}{Fluctuations and curvature}{equation.6}{}}
41:\newlabel{fig:chord}{{1}{3}{A transverse displacement~$w$ changes the slope by~$u=w/n$.
107:\newlabel{fig:arms}{{2}{10}{The graph after contraction, before adding the exterior ve
217:\newlabel{fig:tilt}{{3}{24}{Extension in the original coordinates, drawn schematically
293:\newlabel{fig:cone}{{4}{34}{A switch in scaled coordinates, schematically. The two inc
508:\newlabel{fig:pairs}{{5}{66}{A pair charged by both paths. If the two middle visits ar
576:\newlabel{main:shape}{{23.16}{75}{Comparison on successive tilt intervals}{equation.45
590:\newlabel{fig:jump}{{6}{77}{The same piece in the two layers, drawn after subtracting 
671:\newlabel{fig:forcing}{{7}{89}{A pair witnessing the first condition of~$F_z(C_0)$. Th
691:\newlabel{fig:offset}{{8}{92}{Three choices of radius in~\eqref {o:move}. Time below t
754:\newlabel{fig:target}{{9}{103}{Controlling the minimum along one curve. The boxes abov
780:\newlabel{fig:four}{{10}{108}{The four prescribed crossings for assignment~$(k,k')$, n
800:\newlabel{fig:splice}{{11}{111}{Splicing at a common vertex. Line styles indicate whic
824:\newlabel{fig:nested}{{12}{115}{Two radii, with the drawing enlarged near the center. 
edit/preview/road.tex:84:ave function~$\psi(p)=\inf_t(g(t)-pt)
edit/preview/smoothing.tex:7:rac{D_n(0,z)-n\psi(p)-p z}{Q}\,,\qqua
edit/preview/smoothing.tex:13:\frac nQ\left(\psi(p)-\psi(p+x/Q)-\fr
edit/preview/smoothing.tex:44: |m_s(q)-s \psi(q)|\le C Q_s(t_q)\
edit/preview/smoothing.tex:70: &=n\psi(q)+O\big(\sqrt{n/(
edit/preview/smoothing.tex:74:earest{nt})]=n\psi(p)-x\nearest{nt}/Q
edit/preview/smoothing.tex:96:[F_{n,p}(0)]-n\psi(p)}Q\le -c_1
edit/preview/smoothing.tex:147: \frac{2\psi(p)-\psi(p-\lambda)
edit/preview/smoothing.tex:147:-\psi(p+\lambda)}{\lambd
edit/preview/response.tex:99:of. Subtract~$\psi(q)z_1+q z_2$. Test
edit/preview/profiles.tex:82: \psi(p)=\min_{t\in\R}(g
edit/preview/profiles.tex:97:(|F_{N,p}(0)-N\psi(p)|>B Q_N\big)\le 
edit/preview/zero.tex:63:Define~$\Phi(x,y)=\mathcal A_1(
edit/preview/zero.tex:63:fixed}. Then~$\Phi(x,x)=0$ and~$\Phi\
edit/preview/zero.tex:65: \Phi(x,z)\ge \Phi(x,y)+\Phi(y,z)\,.
fable-v1.err
fable-v1.jsonl
notation-v1.md
opus-v1-report.md
opus-v1.err
opus-v1.jsonl
request-v1.md
v1
Please give an independent Fable editorial audit of the entire research manuscript “Fluctuations and curvature in planar first-passage percolation.” It is intended for probabilists as a compact, beautiful, public-facing paper. The author wants every opportunity to make a reader's experience better, including inside the technical proofs. The requested output is a report for the writer to act on for the second and final draft.

You have Read access for precisely two frozen files in your working 
… [3151 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:19:48</summary>

````text
<current_time_reminder>It is 2026-12-13 13:19:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:20:00*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`(?<![A-Za-z\\])(?:[CD]_\{?i|V_i\^\*|K_i\^|K_\{i|K_i\b|D_i\^|D_\{?i\+|P_\*|\bQ_L\b|\\mathcal L_n|\\Gamma_0)`, "3334-3546 4075-4130 4226-4299 4620-4623",11,1050,true)
await vs(String.raw`\\mathcal R_K|\$B\b|\bB_|\bB\(|\bB\$|(?<=\s)B[+(]|Q\^\{\(L\)\}\^`, "758-1277 1627-2234",14,700,true)
await vs(String.raw`(?<![A-Za-z\\])h(?![A-Za-z_0-9])|\\kappa_[a-z{]|\\kappa\b`, "2976-3334 4288-4315 5130-5173",16,850,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

Wrote 35 sections to edit/preview
3342 rs we use~$\mathcal L_n$ for such 
3348  K_i(y,w)=D_L^{
3350 Thus~$K_i$ is random
3353  D_{i+1}^J(w)&=\min_y\{D_i^J(y)+K_i(y,w)\}\,,\
3355 )&=\min_w\{K_i(y,w)+H_{i+
3359 M_J=\min_y(D_i^J(y)+H_i(y
3368  D_i(y)&=\min(D_i^A(y),D_i^B(y)+b)\,,
3369 y)=\one_{\{D_i^A(y)<D_i^B(y)+b\}}\
3372 sets make~$D_i^A-D_i^B$ nondecr
3378 b)=\min_y\{D_i(y)+H_i(y-d
3380 \widetilde K_i^z$. In this
3383   =\min_w\{D_{i+1}(w)+H_{i
3384 min_{y,w}\{D_i(y)+
3385 \widetilde K_i^z(y-d\alpha
3386  V_i^*(b)&=V_i^+(
3388  layer in~$D_{i+1}$. The s
3426 delta d)/Q)V_i^*(b)\,\diff 
3443 og n)^{B_0}Q_L$ for a lar
3454  D_i^A(z)+H_i(z
3455  D_i^B(z+1)+H_i
3458 te~$R_o(v)=V_i^*(b)$ if the
3487 \widetilde K_i^z$ for any~
4106 s a fixed~$\Gamma_0$ such that • $s/L\ge H^{\Gamma_0}$ and~$0\le v\le H^{-\Gamma_0}$, the fol
4242  Q_L/Q\le C n^{
4245 lta|d\le C Q_L$ for~$\del
4252 y at most~$\mathcal L_n Q_L$. At any l
4254 )-V(b)|\le \mathcal L_n Q_L\,.
4256 og n)^{B_1}Q_L$ has all h • ith slack~$\mathcal L_n Q_L$ by replac • s at most~$\mathcal L_n W_L$.
4260 t at most~$\mathcal L_n W_L$, the  • t at most~$\mathcal L_n' Q_L$ by~\eqref
4262 imizer of~$D_i+H_i$ and f • imizer of~$D_{i+1}+H_{i+1}
4264 }(w+d)|\le \mathcal L_n Q_L\qquad(|w|\
4272 g~$b$, if~$V_i^*(b)\ne0$ th
4275 Delta|&\le \mathcal L_n Q_L\,,\\
4276  D_i^A(z)+H_i(z)&\le M_A+\mathcal L_n Q_L\,,\\
4277  D_i^B(z+1)+H_i • 1)&\le M_B+\mathcal L_n Q_L\,.
4284 most~$V(b)+\mathcal L_n Q_L$ by~\eqref
4286 z_i(b)|\le \mathcal L_n W_L\,.
4291  minimize~$D_{i+1}(w')$ an
4293 w)\le V(b)+\mathcal L_n Q_L
4295 y at most~$\mathcal L_n W_L$ by th
4297 a}W/2-1\gg \mathcal L_nW_L$ from t • s at most~$\mathcal L_n Q_L$ extra, so
4299  \max\{D_i^A(z)+H_i(z),\,D_i^B(z+1)+b+H • \}\le V(b)+\mathcal L_n Q_L\,.

Wrote 35 sections to edit/preview

Wrote 35 sections to edit/preview
2976 f starts}\label{h:sec}
2983 equation}\label{h:sizes}
2988 equation}\label{h:long}
2992 equation}\label{h:window}
2996 equation}\label{h:tilts}
3006 equation}\label{h:layer}
3015 equation}\label{h:spacing}
3021 F(y)\}\,,\label{h:U}\\
3030 equation}\label{h:resp}
3034 Response]\label{h:response}
3035 a$ as in~\eqref{h:long} and~$a,\t
3042 tilts in~\eqref{h:window}. We ded
3045 equation}\label{h:crude}
3049 equation}\label{h:constant}
3052 ^4/2$ in~\eqref{h:resp} is bounde • D>0$, by~\eqref{h:crude}.
3054 ing cuts}\label{h:cuts}
3058 in{lemma}\label{h:repair}
3060 equation}\label{h:pinned}
3063 N$ as in~\eqref{h:long}, for ever
3064 equation}\label{h:join}
3073 For~\eqref{h:join} cut a min • ions use~\eqref{h:layer} and its 
3076 variance}\label{h:exchange}
3079 equation}\label{h:beta}
3085 in{lemma}\label{h:kappa}
3090 ge0$. By~\eqref{h:constant},~\eqr
3095 inc} and~\eqref{h:join}, $0\le G(
3100 position}\label{h:gauss}
3102 multline}\label{h:minima}
3115 equation}\label{h:move}
3123 equation}\label{h:noise}
3128 terms in~\eqref{h:move} and~\eqref{h:noise} cancel. 
3132 using~\eqref{h:bet
… [417 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:00</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:20:06*

````text
exec
await eval(load("b"))("grep -nE '.{0,26}(K\\(l|K\\(s|K\\(L|K\\(r|K_i\\$).{0,68}' -o edit/out/planar.tex |head -35; sed -n '3330,3344p' edit/out/planar.tex; grep -onE '.{0,24}(^|[A-Za-z])e\\^|\\\\[A-Za-z]+_n[A-Za-z]+_[a-zA-Z]+' edit/out/planar.tex|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2422: K(l,y)=l e_t(y/l)\,,\qquad E_s(B)=s\dd_t(Bu_s)\qquad(l>0,\ B\ge1)\,.
2433: 0\le K(s,y)&\le C(1+|y|/W_s)^{p_1}Q_s\qquad(y\in\R)\,.\label{g:upper}
2435:For~$|y|/s>u_0$ use~$K(s,y)\le C|y|$ and~$Q_s\le C u_s^{1-p_1}$ by~\eqref{d:power} and~$\dd_
2435:ely, $0<a<1/10$, changes~$K(l,y)$ by at most
2459:ell_t(y-x)&\ge(1-\epsilon)K(l,w)-E\,,\label{g:below}\\
2460:ell_t(y-x)&\le(1+\epsilon)K(l,w)+E\quad (|w|\le u_* l)\,,\label{g:above}\\
2467:en~$Bu_s\le8u_*+u_s$ and~$K(l,w)\ge c E_s(B)$ for~$B>1$ by~\eqref{d:both}--\eqref{d:power}.
2477:, strict convexity gives~$K(l,w)\ge c|x-y|$. Failure of the lower estimate costs probability~$C_\
3343:Thus~$K_i$ is random, while~$K(l,w)$ in~\eqref{g:shape} is deterministic. Put 
3555: S(x,y)\ge (1-\epsilon)K(l,w)-E\,.
3559: S(x,y)\le (1+\epsilon)K(l,w)+E\,.
3628: \sum_i K(b_i,w_i)\ge K(l,w)\,,\qquad
3667: K(l,w_1)+K(l,w_2)-K(2l,w_1+w_2)\ge c_4 E_l(X)\,.

We retain the setting of Section~\ref{h:sec}. Normalize~$\min f_A=\min f_B=0$. We will choose~$h_0\in(0,10^{-4})$ sufficiently small depending only on the law, and take
\begin{equation}\label{i:choice}
 \zeta=h_0/100\,,\qquad 0<a<\zeta/100\,.
\end{equation}
All estimates are uniform for the data of Theorem~\ref{h:response} with these fixed exponents. We write \emph{polylogarithmic} for bounds of the form~$C(\log n)^C$. When only this property matters we use~$\mathcal L_n$ for such a factor, which can increase between uses.

\subsection{Arrivals and continuations}

Use the support at~$t$ for \emph{every} tilt in~\eqref{h:window}. Put~$\delta=q-p$ and
\begin{equation}\label{i:K}
 K_i(y,w)=D_L^{(i)}(y,w)-L\psi(p)-p(w-y)\,,\qquad 0\le i<m\,.
\end{equation}
Thus~$K_i$ is random, while~$K(l,w)$ in~\eqref{g:shape} is deterministic. Put the entire effect of~$\delta$ at the two ends. For~$J=A,B$ define arrivals and continuations by
\begin{align}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:07</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:20:17*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`(?<![A-Z\\a-z])(?:K_i|K_\{|K\(|\\widetilde K|K_j|K_0)\w*`, "3334-3545 4240-4414",12,820,true)
await vs(String.raw`\\mathcal L_n|P_\*|P_n\^\*|P_\*'`, "4415-5160",14,400,true)
await vs(String.raw`(?<![A-Z\\a-z])\b(?:Q|W|R|H|B|Z|E)\^|\bK_0|\bs_0\b`, "2640-2670",13,290,true)
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

Wrote 35 sections to edit/preview
3348  K_i(y,w)=D_L^{(
3350 Thus~$K_i$ is random, while~$K(l,w)$ in~\eqr
3353 y\{D_i^J(y)+K_i(y,w)\}\,,\l
3355 y)&=\min_w\{K_i(y,w)+H_{i+1
3380  kernel by~$\widetilde K_i^z$. In this
3385        \widetilde K_i^z(y-d\alpha
3487 fied layer~$\widetilde K_i^z$ for any~

Wrote 35 sections to edit/preview
4480 nds} at cost~$\mathcal L_n Q_L=o(Q_s)$ a

Wrote 35 sections to edit/preview
2670 zeros. At~$u=H^{-1/2}$ the n

fable-v1
stderr bytes 0
{'model': 'claude-fable-5-2', 'tools': ['Read'], 'permissionMode': 'dontAsk', 'effort': None, 'claude_code_version': '2.1.346'}
events 604 tool calls 22
[('Read', 'planar.tex', 4098, 280, None), ('Read', 'planar.tex', 4377, 280, None), ('Read', 'planar.tex', 4656, 285, None), ('Read', 'planar.tex', 4940, 270, None)]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:17</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:20:23*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nimport json\nfor z in open('audit/fable-v1.jsonl'):\n o=json.loads(z)\n if o['type']!='user':continue\n for c in o['message']['content']:\n  if c['type']!='tool_result':continue\n  q=c['content']\n  print('read',type(q),len(q),str(q)[:40] if isinstance(q,str) else [x['type'] for x in q[:1]],str(q)[-42:] if isinstance(q,str) else '')\nPY",725)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

read <class 'str'> 24047 1	\documentclass[11pt,letterpaper]{artic unit strip has only horizontal edges.
300	
read <class 'list'> 11 ['text'] 
read <class 'str'> 23987 300	
301	Before proving differentiabilit n{The two probabilities}\label{r:one}
599	
read <class 'str'> 20752 598	\subsection{The two probabilities}\l r,tnr+w y)\,,\qquad
887	 \zeta=(g(t)-tp,p)
read <class 'list'> 11 ['text'] 
read <class 'str'> 23646 880	In coordinates~$(r,y)$ a lattice sit g equal increments.
1178	\end{proof}
1179	
read <class 'list'> 11 ['text'] 
read <class 'str'> 26813 1180	\subsection{The cost at equal cente niformly bounded above and away from zero.
read <class 'list'> 11 ['text'] 
read <class 'str'> 22874 1480	
1481	\begin{figure}[ht]
1482	\cent ver thus satisfies Lemma~\ref{r:tilt} with
read <class 'str'> 26622 1789	The~$O(N/s)$ cuts have at most~$\ex costs
2088	\begin{equation}\label{z:monge}
read <class 'str'> 24643 2085	\subsection{Superadditivity along t  on the middle one.
2383	\end{proof}
2384	
read <class 'str'> 22992 2384	
2385	\begin{corollary}\label{d:man \exp\left(uH+2\sum_{j\ge1}1/(u j^2)\right)
read <class 'str'> 26002 2673	 \le\exp\left(uH+2\sum_{j\ge1}1/(u  ddle visits are within~$2W_l/m$ too.
2962	
read <class 'str'> 20966 2962	
2963	In each full strip every cros , and write~$J_R(x)=J_R(x,\sigma\Bw)$. Put
read <class 'str'> 21299 3251	First work on~$[-R,R]$, $R\ge2$, an 3540	\begin{equation}\label{i:coefficient}
read <class 'str'> 23667 3540	\begin{equation}\label{i:coefficien e v_1\le u+r,\ |P_z(v)|\le4 W_r\}\,,\qquad
read <class 'str'> 21598 3819	 \mathcal B_z=\{v:u\le v_1\le u+r,\ 	\subsection{Comparison inside a cylinder}
read <class 'str'> 25716 4098	\subsection{Comparison inside a cyl 77	Use~\eqref{m:mass} and~\eqref{m:units}.
read <class 'str'> 21660 4377	Use~\eqref{m:mass} and~\eqref{m:uni signments and every admissible completion.
read <class 'str'> 25676 4656	We change weights outside the holes ct law, writing~$T_r$ also for the output.
read <class 'str'> 20768 4940	under product law, writing~$T_r$ al liography}
5207	
5208	\end{document}
5209	

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:23</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:20:34*

````text
exec
store("auditCov",`async (name)=>await eval(load("b"))("python3 - "+name+" <<'PY'\\n"+String.raw\`import json,sys,re
from pathlib import Path
lines=Path('audit/v1/planar.tex').read_text().splitlines()
visits=set()
images=set()
actions={}
for z in open('audit/'+sys.argv[1]+'.jsonl'):
 o=json.loads(z)
 if o['type'] not in ['user','assistant']:continue
 for c in o['message']['content']:
  if c['type']=='tool_use':actions[c['id']]=c['input']
  if c['type']!='tool_result':continue
  t=actions[c['tool_use_id']]
  q=c['content']
  if isinstance(q,str):
   for j in q.splitlines():
    m=re.match(r'(\\d+)\\t(.*)',j)
    if m and int(m[1])<=len(lines):
     k=int(m[1])
     if lines[k-1]!=m[2]:print('miss',k,lines[k-1][:18],m[2][:18])
     else:visits.add(k)
  else:
   n=sum(1 for x in q if x['type']=='image')
   if 'pages' in t:
    a=int(t['pages'].split('-')[0]);images.update(range(a,a+n))
print(sys.argv[1],len(visits),'verified lines. Missing',sorted(set(range(1,1+len(lines)))-visits)[:15],';',len(images),'images')
if images:print('last pages',sorted(images)[-12:])
\`+"\\nPY",400)`)
for(let r of ["opus-v1","fable-v1"])await eval(load("auditCov"))(r)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

opus-v1 5208 verified lines. Missing [] ; 9 images
last pages [1, 2, 18, 19, 23, 28, 41, 51, 55]

fable-v1 5208 verified lines. Missing [] ; 40 images
last pages [29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:34</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:34 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:20:39 UTC

The working copy builds cleanly at 117 pages. I checked the compiled numbering. Both (1.1) and (1.2) are on page 1, and the formula for \(g''\) is now in the proof in Section 23. I also verified that Fable received all 5,208 lines of the frozen source.

*Tool call — 2026-12-13 13:20:45*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`\\mathsf [KIR]|\\widetilde K|(?<![a-zA-Z])K_i|V_i\^\*|D_i\^|\\mathcal [GL]|\\mathcal [CR]`, "3329-3545",14,730,true)
await vs(String.raw`(\\Rbar[^\({\$_/]|\\Rbar_\w+|\\Rbar\(\w+|\\mu\(e_2\)|\\mathsf I_|\\Aprime|\\ell_\*|\\Gamma_0)`, "500-5168",11,620,true)
await eval(load('b'))('cat edit/preview/upper.tex | head -21; sed -n \'27,64p\' edit/preview/identity.tex')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Wrote 35 sections to edit/preview
3342 tters we use~$\mathcal L_n$ for such a
3348  K_i(y,w)=D_L^{(i)
3350 Thus~$K_i$ is random, w
3353 J(w)&=\min_y\{D_i^J(y)+K_i(y,w)\}\,,\lab
3355 i(y)&=\min_w\{K_i(y,w)+H_{i+1}(
3359  M_J=\min_y(D_i^J(y)+H_i(y))=U
3368  D_i(y)&=\min(D_i^A(y),D_i^B(y)+b)\,,\qqu
3369 _i(y)=\one_{\{D_i^A(y)<D_i^B(y)+b\}}\,.
3372 ed sets make~$D_i^A-D_i^B$ nondecreasi
3380 ed kernel by~$\widetilde K_i^z$. In this
3385        \widetilde K_i^z(y-d\alpha
3386  V_i^*(b)&=V_i^+(b)-
3425  \left|\mathcal R(\phi)-\frac1d
3426 b-\delta d)/Q)V_i^*(b)\,\diff b\B
3454  D_i^A(z)+H_i(z)\le
3455  D_i^B(z+1)+H_i(z+1
3458 Write~$R_o(v)=V_i^*(b)$ if these 
3487 dified layer~$\widetilde K_i^z$ for any~
3526  \mathcal R(\phi)&=\sum_{
3543 exchange} as~$\mathcal R(\phi)-\Gamma_

Wrote 35 sections to edit/preview
509 Write~$(\mathsf I_K)$ for the
510 flat}\tag{$\mathsf I_K$}
516 qref{U}, $(\mathsf I_{1/20})$ ho
600 Suppose~$(\mathsf I_K)$ holds. 
637 qref{U}, $(\mathsf I_K)$ implies
767  majorant~$\Rbar(s,t)$ by
770  \Rbar(s,t)=\sup_{1
777 t)|> C x^2 \Rbar(n,t)\big)\le
790  \Rbar_A(s,t)=\sup_
792 _1=R$ and~$\Rbar_1=\Rbar$. In
799  r^\rho \Rbar_A(s,t)\le \Rbar_A(r s,t)&\le\sqrt r\,\Rbar_A(s,t)\,,\la
800  b \Rbar_A(s,t)\le \R • t)&\le b^2 \Rbar_A(s,t)\,.\la
804  \Rbar_A(s,t)\le C\
805  \Rbar(s,t)\le C s^
810 tions for~$\Rbar_A$, splittin
816  \Rbar_A(s,t')\le C\big(\Rbar_A(s,t)+A\sqr
817  \Rbar_A(s,t)\asymp \Rbar_A(s,1/t)\,.
829 s pass to~$\Rbar_A$.
841 i$, hence~$\Rbar(s,t_0)\le C 
858 ,,\qquad Q=\Rbar_Z(n,t)\,.
1001 ase put~$m=\mu(e_2)$. Then~$|p
1220 le C R(n,t)\Rbar(n,t)^3\qquad
1231 and set~$Q=\Rbar(n,t)$, $R=R(
1236 if~$|p|\le7\mu(e_2)/8$ and~$\s
1271  with~$\mv=\mu(e_2)$. Uniforml
1642  R(n,t)\le \Rbar(n,t)\le C n^
1658  H_0=E+\Rbar(n,t_-)+\Rbar(n,t_+)\,.
1726 We bound~$\Rbar(n,s)$ at eac
1781 qref{U}, $(\mathsf I_K)$ holds f
1815  \Rbar(n,t)\asymp R
1831 le1$ with~$\Rbar(n,t)\le C_*R
1843 ad C_*^{-1}\Rbar(n,t)\le Q\le C_*\Rbar(n,t)\,.
1914 ence with~$\Rbar(n,t)\le C_*R
2132  \Rbar(s,t)\le C R(
2134 ,t)$ with~$\Rbar(s,t)/R(s,t)\
2136  \Rbar(r,t)=(r/m)^\
2140  Q\le \Rbar(n,t)\le2Q\,,
2141  \Rbar(k n,t)=k^\rho \Rbar(n,t)
2153 ad Q^{(L)}=\Rbar(N,t)\,,\qqua
2176 ost scale~$\Rbar(kN,t)=k^\rho 
4106 s a fixed~$\Gamma_0$ such that • $s/L\ge H^{\Gamma_0}$ and~$0\le v\le H^{-\Gamma_0}$, the fol
4131 $. Choose~$\Gamma_0$ for~$l/L\
4203 gma\le H^{-\Gamma_0}$.
4323 eta}$ and~$\Gamma_0 h_\varthet

\section{How a second difference sets a scale}\label{u:scales}

Consider a chord of displacement~$(s,st)$. Moving its far end up and down by~$w$ changes the average of the two shape costs by
\begin{equation}\label{u:dd}
 s\dd_t(w/s)\,,\qquad
 \dd_t(u)=\frac{g(t+u)+g(t-u)}{2}-g(t)\,.
\end{equation}
This expression makes sense even when a tangent at~$t$ has yet to be found. The comparison of Section~\ref{contacts} singles out~$\sqrt w$ as a scale for the random change of the cost. Equating the two gives a candidate~$R$ for
… [3145 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:45</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:20:54*

````text
exec
let vs=eval(load('vs'))
await vs(String.raw`(?<![A-Z\\a-z])(?:K_i|K_\w\^z|\\widetilde K|K_j|K_0)\w*`, "3334-5174",16,510,true)
await vs(String.raw`\\mathcal [LF]|\\mathcal N_\d|\\mathcal K\(`, "3807-4214",9,410,true)
await vs(String.raw`(?<![A-Za-z\\])(?:D_i|D_\{i\+1\}|F_i|F_\d|F_j)\b`, "1325-1405 1571-1600 1626-2127 2400-2644",15,500,true)
await vs(String.raw`(?:\bl\b|\bD\b|\\mathcal K_|\bK_\d\b)`, "3347-3351",12,230,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

Wrote 35 sections to edit/preview
3348  K_i(y,w)=D_L^{(i)}(
3350 Thus~$K_i$ is random, whi
3353 min_y\{D_i^J(y)+K_i(y,w)\}\,,\label
3355 H_i(y)&=\min_w\{K_i(y,w)+H_{i+1}(w)
3380 uced kernel by~$\widetilde K_i^z$. In this cou
3385        \widetilde K_i^z(y-d\alpha_i(y
3487 modified layer~$\widetilde K_i^z$ for any~$z\i

Wrote 35 sections to edit/preview
3852  \mathcal N_0=\{|P_z|\ • ,,\qquad \mathcal N_1=\{|P_z|\
3854 ghts in~$\mathcal N_0$ using o
3857 sted in~$\mathcal N_1$ of prob
3859 ment in~$\mathcal N_0$ has sav • ment in~$\mathcal N_1$ has sav
3860 ents in~$\mathcal N_1$ both ha
3861 ment in~$\mathcal N_1$ between~$\mathcal N_0$ and a s
3875 ment in~$\mathcal N_0$ of savi
3879  inside~$\mathcal N_0$.
3881 ~$v$ in~$\mathcal N_1$. Outsid
3883 ment in }\mathcal N_1\text{ ha
3886 ates of~$\mathcal N_0$ spaced 
3894 vent in~$\mathcal N_0$ definin
3898 est} in~$\mathcal N_0$, random • es only~$\mathcal N_1$ and has
3928 ,2.14) {$\mathcal N_1$};
3929 -2.14) {$\mathcal N_0$};
3947 uded in~$\mathcal N_1$.}\label
3957 ts from~$\mathcal N_0$ to~$\mathcal N_0$ in~$\mathcal N_1$. This m
3961 between~$\mathcal N_0$ sites i • leaving~$\mathcal N_1$ has non • sits to~$\mathcal N_0$ mark ea • leaving~$\mathcal N_1$. Up to  • ents in~$\mathcal N_1$, each c
3963 through~$\mathcal N_0$ has unc
3967 t visit~$\mathcal N_0$ and sav • tays in~$\mathcal N_1$ there b
3988 se. Let~$\mathcal F$ represe • suppose~$\mathcal F_z\supset\mathcal F$. For an
3990 cap B\mid\mathcal F_z)\ge\th
3994 P(D_z\mid\mathcal F)
3995 \PP(B\mid\mathcal F)^{1/2}\,
3997 one_B\mid\mathcal F]$. Use C
4148 tion by~$\mathcal F_z$.
4187 r(o)}\mid\mathcal F_{z_r(o)}
4193 Given~$\mathcal F_z$ price
4201 P(B_z\mid\mathcal F_z)\le\xi
4208 {B_z}\mid\mathcal F_w]\ge1/2

Wrote 35 sections to edit/preview
1677 CL\le \widehat F_i(a)\le X$ with 
2116  \PP(|\widehat F_i(a)|\le C_2 r Q

Wrote 35 sections to edit/preview
3350 m, while~$K(l,w)$ in~\eqr

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:20:55</summary>

````text
<current_time_reminder>It is 2026-12-13 13:20:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:21:05*

````text
exec
await eval(load("npadd"))(String.raw`patch(3350,r'Thus~$K_i$ is random, while~$K(l,w)$ in~\eqref{g:shape} is deterministic. Put the entire effect of~$\delta$ at the two ends.',r'The random costs~$K_i$ are independent from layer to layer. We put the entire effect of~$\delta$ at the two ends.')
rep(3347,3355,'K_i','K^{(i)}')
rep(3380,3487,r'\widetilde K_i^z',r'\widetilde K^{(i)}_z')
patch(4297,r'\mathcal L_nW_L',r'\mathcal L_n W_L')
patch(772,r'Here and below~$\nearest{v}=\lfloor v+1/2\rfloor$, and',r'We round to the nearest integer by~$\nearest{v}=\lfloor v+1/2\rfloor$ and write')
patch(2224,r'Subadditivity gives~$\E[T_{N,t}]\ge N g(t)-O(1)$, giving the lower bound on the variance in~\eqref{w:eqv} for large~$N$.',r'Since~$\E[T_{N,t}]\ge N g(t)-O(1)$ by subadditivity, the event in~\eqref{w:neg} gives the lower bound on the variance in~\eqref{w:eqv} for large~$N$.')`)
await eval(load("b"))("sed -n '55,79p' edit/preview/upper.tex; sed -n '1,29p' edit/preview/windows.tex; tail -25 edit/preview/smoothing.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


Wrote 35 sections to edit/preview


\begin{lemma}\label{u:shift}
For~$\delta=|t'-t|$,
\begin{equation}\label{u:change}
 \Rbar_A(s,t')\le C\big(\Rbar_A(s,t)+A\sqrt{s \delta}\big)\,,\qquad
 \Rbar_A(s,t)\asymp \Rbar_A(s,1/t)\,.
\end{equation}
Both comparisons hold also for~$R_A$.
\end{lemma}

\begin{proof}
For~$u\ge5\delta$ one has
\begin{equation}\label{u:changed}
 \dd_{t'}(u)\ge\tfrac23\dd_t(u-\delta)\,.
\end{equation}
Subtract a support at~$t$ to leave a nonnegative remainder. The sum at~$t'\pm u$ is at least~$2\dd_t(u-\delta)$ and one term is at least six times the remainder at~$t'$ by convexity along the ray through~$t'$. This gives~\eqref{u:changed}. Test~$kR_A(s,t)=C_0(R_A(s,t)+A\sqrt{s\delta})$ in~\eqref{u:RA} at~$t'$. For large~$C_0$ the argument is at least~$5\delta$ and the left side at least~$(8/15)k^2 R_A(s,t)$.

For the reciprocal comparison take~$t>0$. If~$L$ supports~$g$ at~$t$, $vL(1/v)$ supports it at~$1/t$ since~$g(v)=v g(1/v)$ for~$v>0$. For small~$u$, the reciprocals of~$1/t\pm u$ lie on opposite sides of~$t$ at distances~$\ge cu$. By monotonicity of the remainders~$\dd_{1/t}(Cu)\ge c\dd_t(u)$. This extends to all~$u$ by enlarging~$C$ and using linear growth at infinity. Test fixed multiples of~$R_A$ in both directions. All comparisons pass to~$\Rbar_A$.
\end{proof}

\begin{corollary}\label{u:power}
Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
\begin{equation*}
 \sqrt{\Var[T_{n,t}]}+\E[T_{n,t}]-n g(t)
 \le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
\section{Fluctuations at the scale of a single second difference}\label{w:intrinsic}

The bound in Theorem~\ref{u:upper} uses an entire interval of lengths. We now show that the length at which the cost is measured suffices, and obtain a matching lower bound. We keep~$\rho=1/10$ and~$|t|\le1$.

\begin{theorem}\label{w:natural}
Under~\eqref{U}, uniformly for~$n\ge1$,
\begin{equation}\label{w:eqv}
 \Rbar(n,t)\asymp R(n,t)\asymp\sqrt{\Var[T_{n,t}]}\,.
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

In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. More generally~$\dd_t(u)\asymp u^p$ gives variance of order~$n^{2(p-1)/(2p-1)}$ by~\eqref{u:R}. For the converse use~$s=u/\dd_t(u)^2$, so~$R(s,t)=u/\dd_t(u)$.

\begin{proposition}\label{w:cheap}
Fix~$C_*<\infty$. Along any sequence~$n\to\infty$, $|t|\le1$ with~$\Rbar(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$ and~$\eta>0$ such that
\begin{equation}\label{w:cheapbd}
 \PP\big(T_{\nearest{hn},t}<\nearest{hn}g(
… [2238 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:05</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:21:10*

````text
exec
await eval(load("b"))("sed -n '74,91p' edit/preview/upper.tex; sed -n '19,40p' edit/preview/firstsmooth.tex; cat edit/preview/basic.tex|grep -E 'rectangle|oblique|segment|attain'|cut -c1-245; sed -n '1,30p' edit/preview/bibliography.tex")
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


\begin{corollary}\label{u:power}
Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
\begin{equation*}
 \sqrt{\Var[T_{n,t}]}+\E[T_{n,t}]-n g(t)
 \le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
\end{equation*}
In particular the bound is~$C_H n^\chi$ throughout~$|nt-nt_0|\le H n^{2\chi}$.
\end{corollary}
\begin{proof}[Proof assuming Theorem~\ref{u:upper}]
Take~$0<\rho\le\chi$. Substitution in~\eqref{u:R} using the lower bound on~$\dd_{t_0}$ gives~$R(s,t_0)\le C s^\chi$, hence~$\Rbar(s,t_0)\le C s^\chi$. Apply~\eqref{u:change} and integrate~\eqref{u:tail}.
\end{proof}

\subsection{A sequence of counterexamples}\label{u:record}

At integer length~$s$ let~$A(s)$ be the infimum of the numbers~$a\ge1$ for which, for every~$|t|\le1$ with~$st\in\Z$ and every~$x\ge1$,
\begin{equation}\label{u:trial}
 \PP\big(|T_{s,t}-s g(t)|>\Rbar_{a x}(s,t)\big)\le \exp(-x)\,.
Take~$|t|\le1$ and set~$Q=\Rbar(n,t)$, $R=R(n,t)$, $n\dd_t(w/n)=Q$. Dilating the argument in~\eqref{u:R} by~$Q/R\ge1$ gives, with~\eqref{u:rough} and~\eqref{u:Rbound},
\begin{equation}\label{u:wactual}
 c Q\le w\le R Q\le Q^2\,,\qquad
 c n^\rho\le Q\le C\sqrt n\,.
\end{equation}
Repeat~\eqref{u:pair},~\eqref{u:cap} and~\eqref{u:extend} with~$x=Z=1$, using Theorem~\ref{u:upper} and~$\sqrt w\le Q$. Choose~$p$ by~\eqref{u:width}, $\sigma=0$ if~$|p|\le7\mu(e_2)/8$ and~$\sigma=\sign t$ otherwise. Then~\eqref{u:strict} holds uniformly. Lemma~\ref{u:local} and~\eqref{u:tail} thus place every visit between the faces of every geodesic to~$(n,\nearest{nt})$ in
\begin{equation}\label{u:tube}
 \{(l,j):0\le l\le n+\sigma\nearest{nt}\,,\ |j-tl/\Lambda|\le C_0 w\}
\end{equation}
with probability at least~$3/4$ for large~$C_0$ and~$n$.

Fix a measurable geodesic~$\pi$. With probability at least~$1/2$ it has~$cn$ heavy edges there. Take the piece between the first hit of~$l=\lfloor3n/4\rfloor$ and the preceding last visit to~$l=\lfloor n/4\rfloor$. For all possible endpoints in the tube simultaneously, $T^+-T\ge cn$ with high probability by~\eqref{b:strictest} and Proposition~\ref{b:ordinary} for both laws. Apply Lemma~\ref{b:strict}.

For each edge~$e$,
\begin{equation}\label{u:cov}
 \Cov[T_{n,t},\one_{\{\tau_e\ge v_*\}}]
 \ge c\PP(e\in\pi,\ \tau_e\ge v_*)\,.
\end{equation}
Indeed condition on all other weights and use the two-sample covariance identity. The products of differences are nonnegative. On the event on the right, a second weight at most~$(\Tmin+v_*)/2$ decreases the cost by at least~$(v_*-\Tmin)/2$. Sum over the tube and square. By Cauchy--Schwarz and independence of the indicators,
\begin{equation*}
 c n^2\le C n w\,\Var[T_{n,t}]\le C n w\, Q^2\,.
\end{equation*}
Thus almost surely there are only finitely many paths of bounded cost from each site. A geodesic, a path attaining minimum cost, exists also in any connected subgraph. Subadditivity of~$a(z)=\E[T(0,z)]$, the bound~
… [3283 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:11</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:21:13*

````text
exec
await eval(load("vls"))("832-840 302-309 234-241")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   234	Take an independent reference experiment. If we can exchange the two local environments, keeping the exterior prices on their faces equal up to constants, then the signed and unit contributions are exchanged as well. This gives the cancellation in~\eqref{i:exchange}. To obtain exact agreement we use the geometry of nearly optimal paths from Sections~\ref{d:sec}--\ref{a:sec}. Paths from different exterior data are first brought close together and then made to intersect in unchanged layers. At the intersection we can exchange their remaining pieces exactly. Finally the location and size of the exchange depend on the weights themselves. Section~\ref{x:sec} chooses the first successful radius so that repeating the procedure restores the original samples.
   235	
   236	\section{Passage times and crossings}\label{basics}
   237	
   238	We work under~\eqref{U}. Constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. Where~$c$ denotes a time lag we use~$c_1,c_2,\ldots$ for small constants. An event holds with overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.
   239	
   240	A path is simple. A walk can repeat edges and pays for each traversal. Write~$\#\pi,T(\pi)$ for length and cost. By Kesten's length bound~\cite[Proposition~5.8]{K86}, see also~\cite[p.~77]{ADH},
   241	\begin{equation}\label{b:length}
   302	\begin{equation}\label{b:oblique}
   303	 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
   304	\end{equation}
   305	Now boundary vertices can have degree two. In either chart~$\mu$ acts on physical displacements, $\mv$ is its value on the transverse unit vector, and physical~$\ell^1$ length is at most three times coordinate maximum norm. Vertical steps can be replaced by paths through an adjacent column, so any two vertices of a strip rectangle of width at least one can be joined inside it in at most~$C$ times their coordinate distance in steps.
   306	
   307	Crossings in opposite orders on the two faces meet by planarity, extending the ends horizontally if necessary. Exchanging tails gives the Monge inequality
   308	\begin{equation}\label{b:monge}
   309	 D_N(i,j)+D_N(i',j')\le D_N(i,j')+D_N(i',j)
   832	\begin{corollary}\label{u:power}
   833	Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
   834	\begin{equation*}
   835	 \sd T_{n,t}+\E T_{n,t}-n g(t)
   836	 \le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
   837	\end{equation*}
   838	In particular the bound is~$C_H n^\chi$ throughout~$|nt-nt_0|\le H n^{2\chi}$.
   839	\end{corollary}
   840	\begin{proof}[Proof assuming Theorem~\ref{u:upper}]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:13</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:21:24*

````text
exec
await eval(load("npadd"))(String.raw`put(834,838,r'''\begin{align*}
 \Var[T_{n,t}]&\le C\big(n^{2\chi}+n|t-t_0|\big)\,,\\
 |\E[T_{n,t}]-n g(t)|&\le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
\end{align*}
Throughout~$|nt-nt_0|\le H n^{2\chi}$ these bounds are~$C_H n^{2\chi}$ and~$C_H n^\chi$, respectively.''')
patch(305,r'Now boundary vertices can have degree two. In either chart~$\mu$ acts on physical displacements, $\mv$ is its value on the transverse unit vector, and physical~$\ell^1$ length is at most three times coordinate maximum norm. Vertical steps can be replaced by paths through an adjacent column, so any two vertices of a strip rectangle of width at least one can be joined inside it in at most~$C$ times their coordinate distance in steps.',r'In the oblique strip boundary vertices can have degree two. In either chart~$\mu$ acts on physical displacements and~$\mv$ denotes its value on the vector corresponding to a unit increase of the height. Physical~$\ell^1$ length is at most three times the coordinate maximum norm. In a rectangle of width at least two, any two vertices can be joined inside it in at most~$C$ times their coordinate distance in steps. Replace missing vertical steps by paths through an adjacent column. In the oblique strip this also works at width one.')`)
await eval(load("edbuild"))(700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:


Wrote 35 sections to edit/preview


50486
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:25</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:25</summary>

````text
<command_sessions>running 34488 50486</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:21:31*

````text
exec
text([load('te'),load('be'),load('epedit'),load('br'),load("bsh8")])
await eval(load("b"))("cat edit/preview/basic.tex|sed -n '53,76p'; cat edit/preview/response.tex |sed -n '57,75p'; grep -nE 'Z_n|H_\\{[si]\\}|H_s\\$|\\$W=Q\\^2=w|P_0\\(' edit/preview/{windows,profiles,negative}.tex|cut -c1-220")
text(await tools.write_stdin({session_id:50486,chars:"",yield_time_ms:1000,max_output_tokens:500}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (name,s)=>await eval(load(\"be\"))(\"src/\"+name+\".tex\",s)","async (file,trans)=>{let prev=await eval(load(\"br\"))(file); let next=trans(prev);if(next===prev||typeof next!=\"string\") throw Error(\"unchanged or not string\"); await eval(load(\"bf\"))(file,next)}","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async file=>(await tools.exec_command({cmd:\"cat \"+file,workdir:load(\"bdir\"),max_output_tokens:100000})).output","intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness windows negative zero natural doubling profiles crossings stability response smoothing identity layers approach encounters marks"]

\subsection{Product inequalities}\label{b:product}

We use positive association for increasing or for decreasing events, and the van den Berg--Kesten inequality~\cite{BK} for disjoint occurrence. In particular the probability of realizing a list of upper bounds on costs by walks with disjoint edge sets is at most the product of the individual probabilities. The classes of walks and the bounds on each walk must be deterministic. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.

\subsection{Strips}\label{b:strips}

Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
\begin{equation}\label{b:D}
 s_i=(0,i)\,,\qquad z_j=(N,j)\,,\qquad D_N(i,j)=d(s_i,z_j)\,.
\end{equation}
Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.

Before proving differentiability we also use strips~$0\le l\le N$ in unimodular coordinates~$(l,j)$ with steps
\begin{equation}\label{b:oblique}
 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
\end{equation}
In the oblique strip boundary vertices can have degree two. In either chart~$\mu$ acts on physical displacements and~$\mv$ denotes its value on the vector corresponding to a unit increase of the height. Physical~$\ell^1$ length is at most three times the coordinate maximum norm. In a rectangle of width at least two, any two vertices can be joined inside it in at most~$C$ times their coordinate distance in steps. Replace missing vertical steps by paths through an adjacent column. In the oblique strip this also works at width one.

Crossings in opposite orders on the two faces mee
… [1963 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:31</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:31</summary>

````text
<command_sessions>running 34488</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:21:46*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nexec(open('edit/notation.py').read())\nM=['']+man.decode().splitlines(); pairs=list(zip(M,L))\nfor pat in [r'(?<![A-Za-z\\\\])h\\((?:p|q|p\\+|q\\+)',r'(?<![A-Za-z\\\\])(?:P_0|z_n|C_i\\(|D_i\\^\\*|K_i\\b|\\be\\^[{0-9]|R_K|\\\\sd|\\bh\\x27\\b|z_1\\^[+-]|B_\\{[Zaz]|_\\\\Gamma_[\\w]|h_e(?![A-Za-z])|h\\(q\\))',r'(?<![A-Za-z\\\\])(?:p_\\*|\\\\kappa|\\\\Gamma)\\b',r'(?<![A-Za-z\\\\])(?:D\\(x,y\\)|F_\\{?i\\(|Q_L\\b|K_\\{?[ijk]\\b)',r'(?<![A-Za-z\\\\])(?:B|B_\\w)\\(']:\n hits=collections.defaultdict(list)\n for i,line in enumerate(L):\n  if not line:continue\n  for m in re.finditer(pat,line):hits[m[0]].append(i)\n print({k:(len(xs),sorted(set(xs))[:30])for k,xs in hits.items()})\nfor idx,(x,y) in enumerate(pairs):\n if x==y or idx<=145 or y is None:continue\n if list(re.findall(r'\\\\(?:eqref|ref|label|cite)\\{.*?\\}',x))!=list(re.findall(r'\\\\(?:eqref|ref|label|cite)\\{.*?\\}',y)):\n  print('ref change',idx,y[:62])\nPY")
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Wrote 35 sections to edit/preview
{}
{'P_0': (5, [909, 912, 1871, 1872, 3434])}
{'\\kappa': (40, [326, 328, 352, 392, 398, 458, 742, 1070, 1075, 1085, 1273, 1275, 1289, 1291, 1316, 1350, 1468, 1539, 1572, 1591, 1593, 1652, 1666, 1690, 1806, 1902, 1960, 1981, 2261, 2972]), '\\Gamma': (9, [3098, 3104, 3114, 3138, 3223, 3230, 3232, 3238])}
{'F_i(': (9, [1545, 1552, 1563, 1604, 1606, 1612, 1677, 2116]), 'D(x,y)': (3, [2471, 2494, 2498]), 'Q_L': (25, [3443, 3587, 3742, 4010, 4178, 4242, 4245, 4252, 4254, 4256, 4260, 4264, 4275, 4276, 4277, 4284, 4293, 4297, 4299, 4304, 4400, 4480, 4677])}
{'B_d(': (2, [413]), 'B(': (32, [439, 443, 446, 465, 644, 647, 659, 663, 725, 1304, 1309, 1448, 1455, 1524, 3021, 3149, 3152, 3162, 3368, 3369, 3455, 3697, 3709, 3720, 3726, 3727, 4277, 4299, 4711, 4718]), 'B_q(': (1, [3157])}
ref change 229 Join a length~$n$ strip to a much longer one. The second strip
ref change 415 Extend the starts to the left and join the two starts of each 
ref change 2224 Since~$\E[T_{N,t}]\ge N g(t)-O(1)$ by subadditivity, the event
ref change 3318 Transfer the second differences to smooth compactly supported 
ref change 3350 The random costs~$K^{(i)}$ are independent from layer to layer
ref change 4677 For a sufficiently large fixed~$C_*$ put~$\varepsilon_n=(\log 

fable-v1
stderr bytes 0
{'model': 'claude-fable-5-2', 'tools': ['Read'], 'permissionMode': 'dontAsk', 'effort': None, 'claude_code_version': '2.1.346'}
events 677 tool calls 28
[('Read', 'planar.pdf', 1, None, '89-90'), ('Read', 'planar.pdf', 1, None, '92-93'), ('Read', 'planar.pdf', 1, None, '103-104'), ('Read', 'planar.pdf', 1, None, '107-108')]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:21:52*

````text
exec
await eval(load("b"))("cat STYLE.md; head -42 NOTATION.md; sed -n '53,82p' edit/preview/road.tex; grep -onE '.{0,55}(RSZZ|Seppäl|correlations).{0,130}' ../../lattice.tex; sed -n '774,782p' ../../lattice.tex",2090)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2992)
Total output lines: 48

House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce risk of misunderstanding, schematic labels exact on proofs. No claim of review in paper. Record self-check and status in research/README.md.
Checks. Use src/00.tex preamble with build script. tex single source paragraphs, dollar inline, display environments equation[*] align[*] multline, not backslash bracket, tie reference numbers and inline math; display final punctuation with thin space. Draft alternate letters for the same object only if explicit. Prevent empty headings and stranded proof starts. Check every rendered page before release plus all changed pages during writing. Aim statements ≤100 words, ≤4 references; all hypotheses survive. No Lean claims, agent vocabulary or nicknames in math. Commands b and tx etc stored in V8. 
Exemplar. AB CurvatureVariance lines 17–73 main proof outline and theorem position, IsotropicVariance lines 16–53 definition before theorem, ABG contents lines 16–70 and arguments; retain mechanism clarity and emphasis on exact hypotheses including thresholds. Adopt one paper's own proof organization. 
User calibration. Beautiful long research paper with thorough proofs and an engaging introduction. Author-assigned checks alone. This is a new presentation, no author names supplied. Use plain title without subtitle, author or date. No personal attribution supplied.
Common symbols. ν common law τ_e nonnegative iid; τ_* inf supp; T, μ; |z| Euclid
… [5454 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:52</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:21:57*

````text
exec
await eval(load("b"))("sed -n '56,71p' edit/preview/road.tex; grep -onE '.{0,26}(\\$[A-Za-z]_\\*|\\$W=Q|\\$[A-Z]=R|_\\*\\$|\\$w=W).{0,30}' edit/preview/negative.tex|head -14; cat audit/notation-v1.md; sed -n '1,40p' edit/preview/intro.tex",1350)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1833)
Total output lines: 54

\paragraph{Scope.}
The atom condition matters even for bounded, strictly positive weights. Let~$\nu$ give probability~$p\in(\vec p_c,1)$ to one and~$1-p$ to two. The limit shape then has a flat edge, and the variance in the diagonal direction stays bounded (see Zhang~\cite[(1.11)]{zhang}). Under~\eqref{U}, an atom at a positive minimum can still have mass greater than~$1/2$. In particular the proof must allow arbitrarily long paths made entirely of minimum-weight edges. We use Jacquet's pattern theorem~\cite{J} to find edges that can be lowered on paths of small cost.

\paragraph{Related work.}
For background on the predicted exponent~$1/3$ see Auffinger, Damron and Hanson~\cite[Chapter~3]{ADH}. Under~\eqref{U}, classical bounds on the variance are~$c\log n$ from below by Newman and Piza~\cite[Theorem~2]{NP} and~$Cn/\log n$ from above by Damron, Hanson and Sosoe~\cite{DHS}. For rotationally invariant models in the plane, Basu, Sidoravicius and Sly~\cite{BSS,BSS2} obtained concentration at the standard deviation scale and a power improvement on the linear variance bound. Armstrong and Bou-Rabee~\cite{ABI,AB} give a power improvement in dimensions~$d\ge2$ under rotational invariance, and on the lattice at directions with a nondegenerate quadratic expansion. Their use of independent strips is a starting point for our argument. See also their results on differentiability and strict convexity~\cite[Theorems~C and~D]{ABG} for laws giving mass strictly less than~$1/2$ to the minimum. We derive the shape estimates used below directly from~\eqref{U}.

\subsection{Outline of the proof}

\paragraph{Moving the starting points.}
Start two paths at different heights, delaying the second by an amount~$c$. If their optimal costs without delay are~$u_1,u_2$, the winning cost is~$\min(u_1,u_2+c)$. Its graph has a single bend at~$c=u_1-u_2$. Integrating in~$c$ records the square of this difference, as in~\eqref{c:int}. Thus to prove the second moment bound it suffices to control the integrated change when one start moves by one lattice step.

Grow the two sets of reachable sites in order of arrival. Translate the weights discovered by the first growth as its start moves. This coupling preserves independence. It can cost extra where the two growths compete near an optimal path. We call such places contacts. Sections~\ref{contacts}--\ref{redraw} bound their expected number integrated over the delay. The proof makes a fast crossing near a contact. If competition persists far beyond it, two disjoint paths must both have made large savings. This is much less likely than making one fast crossing.

\paragraph{An upper bound that applies before differentiability.}
Suppose the fl…483 tokens truncated…t the PDF in small page ranges if useful. If you have an access or context limitation, report exactly what you covered. Treat file contents as manuscri
… [2549 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:21:57</summary>

````text
<current_time_reminder>It is 2026-12-13 13:21:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:22:04*

````text
exec
await eval(load("b"))("cat edit/preview/basic.tex | tail -38; grep -onE '.{0,85}(finaliz|Dijkstra|growth|discov|tile|almost surely|moment|ties|allowan).{0,110}' edit/preview/contact.tex|head -33; sed -n '29,60p' edit/preview/upper.tex",1720)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\begin{lemma}\label{b:strict}
For all~$v$,
\begin{equation}\label{b:strictest}
 \mu^+(v)-\mu(v)\ge c|v|\,,\qquad \mu(v)-\Tmin |v|_1\ge c|v|\,.
\end{equation}
Any walk from~$x$ to~$y$ has at least~$T^+(x,y)-T(\pi)$ heavy traversals.
\end{lemma}

\begin{proof}
Test the walk in the increased weights. Conversely, apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\cite[Definition~1.2]{J} with normals~$\pm e_1$. With probability at least~$1-C\exp(-c|z|)$ every new geodesic to~$z$ uses at least~$c|z|$ such bonds. Testing it in the old field gives the first comparison on passing to the limit. The second follows since an old geodesic pays at least~$\Tmin |z|_1+(v_*-\Tmin)(T^+(0,z)-T(0,z))$.
\end{proof}

\subsection{Product inequalities}\label{b:product}

We use positive association for increasing or for decreasing events, and the van den Berg--Kesten inequality~\cite{BK} for disjoint occurrence. In particular the probability of realizing a list of upper bounds on costs by walks with disjoint edge sets is at most the product of the individual probabilities. The classes of walks and the bounds on each walk must be deterministic. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.

\subsection{Strips}\label{b:strips}

Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
\begin{equation}\label{b:D}
 s_i=(0,i)\,,\qquad z_j=(N,j)\,,\qquad D_N(i,j)=d(s_i,z_j)\,.
\end{equation}
Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.

Before proving differentiability we also use strips~$0\le l\le N$ in unimodular coordinates~$(l,j)$ with steps
\begin{equation}\label{b:oblique}
 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
\end{equation}
In the oblique strip boundary vertices can have degree two. In either chart~$\mu$ acts on physical displacements and~$\mv$ denotes its value on the vector corresponding to a unit increase of the height. Physical~$\ell^1$ length is at most three times the coordinate maximum norm. In a rectangle of width at least two, any two vertices can be joined inside it in at most~$C$ times their coordinate distance in steps. Replace missing vertical steps by paths through an adjacent column. In the oblique strip this also works at width one.

Crossings in opposite orders on the two faces meet by 
… [3430 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:22:04</summary>

````text
<current_time_reminder>It is 2026-12-13 13:22:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:22:08*

````text
exec
store("edv",load("bv").replace("name=\"test\"","name=\"planar\"").replaceAll("out/","edit/out/"))
await eval(load("edv"))([1,108],775)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:22:09</summary>

````text
<current_time_reminder>It is 2026-12-13 13:22:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:22:19*

````text
exec
await eval(load("b"))("grep -onE '.{0,30}(~\\$k\\x27?\\$|\\$k.\\$|\\$k\\$).{0,28}' edit/preview/{match,exchange}.tex|head -36; grep -onE '.{0,40}(\\$\\\\alpha=1/2|\\$Q=R|\\$W=Q|\\$Q/w|\\$w=W|\\$W=w|W=).{0,43}' edit/preview/{windows,negative,zero,natural}.tex|head -14; cat edit/preview/approach.tex |sed -n '110,140p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

edit/preview/match.tex:23:$k,k'\in\{1,2\}$, uses sample~$k$ with the weights in~$\mathc
edit/preview/match.tex:23:al C_r$ taken from sample~$k'$, including secondary and au
edit/preview/match.tex:41:the right are those of sample~$k$ before any changes or compl
edit/preview/match.tex:42:h the original ones of sample~$k'$.
edit/preview/match.tex:44:Thus assignments with fixed~$k'$ have identical holes and ma
edit/preview/match.tex:44:tching arrays. For fixed~$k$ their values of~$\Delta$ di
edit/preview/match.tex:106:ts of approaching from sample~$k$. The inner ones restore tho
edit/preview/match.tex:106:se costs in sample~$k'$.
edit/preview/match.tex:181:ro in the first assertion. In~$k'$ the portions of~$\pi_J^{k'}
edit/preview/match.tex:194:g from the original option in~$k$ has both endpoints marked, 
edit/preview/match.tex:196:nect the first mark in sample~$k$ to~$\pi_J^k$ at time~3 and 
edit/preview/match.tex:196:with the same modification in~$k$. When attaching to a suffix
edit/preview/match.tex:215:prefix uses original edges of~$k$. Its end site is within tim
edit/preview/match.tex:215:chor of~$\pi_l^k$ at~$-2$. In~$k$ connect to~$\pi_l^k$ at~$-3
edit/preview/match.tex:226:In the original sample~$k'$ there is an ordinary walk f
edit/preview/match.tex:230:ieces use the original sample~$k'$ by the height bound~$C_2$. 
edit/preview/match.tex:232:a_r$, even with an option. In~$k'$ use an ordinary minimum fro
edit/preview/match.tex:235:lting slack for~$l$ in sample~$k'$. Then
edit/preview/match.tex:251:alk of slack at most~$\xi$ in~$k'$. The prefix agrees with it 
edit/preview/match.tex:253:In~$k'$ ordinary minima through the
edit/preview/match.tex:256:graphically minimal prefix in~$k'$ to any~$w'\in\mathcal W_-$.
edit/preview/match.tex:280:de[left,upperline] at (0,.8) {$k'$};
edit/preview/exchange.tex:56: with each fixed second index~$k'$.
edit/preview/exchange.tex:57:tem At each fixed first index~$k$, the values of~$\Delta$ for
edit/preview/exchange.tex:57: the two choices of~$k'$ differ by at most~$4 Q_r$.
edit/preview/windows.tex:49: power rate by~\eqref{f:rough}. So does~$Q/w$, since~$\dd_t(u)/u\le C u^{1/4}$ for smal
edit/preview/negative.tex:5: Q=R(n,t)\,,\qquad W=Q^2=w\,.
edit/preview/negative.tex:49:cient to~$p'=\widetilde p+q_0/Q$, using~$W=Q^2$. The new coefficient remains within~$2/
edit/preview/natural.tex:11:nd~$\rho=1/10$. Set~$n=\lceil m\rceil$, $Q=R(n,t)$ and~$W=Q^2$. Thus
edit/preview/natural.tex:95:ive lengths. Each saving of~$\eta Q/2$, $Q=R(n,t)$, has probability at least~$\eta/2$ b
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
 \node at (.75,2.54) {$\mathcal Q_z$};
 \node a
… [1459 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:22:19</summary>

````text
<current_time_reminder>It is 2026-12-13 13:22:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:22:24*

````text
exec
await eval(load("b"))("cat edit/preview/response.tex | sed -n '109,145p'; head -17 edit/preview/negative.tex; head -46 edit/preview/contact.tex |head -15; cat ../rewrite/PLAN.md|head -16",1140)
await eval(load("auditCov"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 2309)
Total output lines: 85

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
\section{If no central crossing is cheap}\label{n:negative}

We start the proof of Proposition~\ref{w:cheap}. Suppose the assertion fails. There is then a sequence with~$\Rbar(n,t)\le C_*R(n,t)$ along which, for every fixe…1169 tokens truncated… random distributions with control measure. Explicit bound for J from F(a)≤ Mn and lag band and inward rounding. Nonplanarity via finite approximation in disjoint neighborhoods, truncate at first hit, tips and exterior (R1-02). Illustrate the actual topological obstruction as branch sets and contracted abstract K_3,3 graph, with explicit impossible crossing if needed. Confinement to one disk if delay window chosen after observing field.

§3. State trial-scale rule once at start with A_L≥L^rho, q(u)≤(u/L)^rho A_L up to L, A_L=o(L), rho fixed positive (also 1/3 on r
… [1804 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:22:24</summary>

````text
<current_time_reminder>It is 2026-12-13 13:22:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:22:28*

````text
exec
text([load("build"),load("xrefbook"),load("checkbk"),load("checkpages"),load("epfreeze")])
await eval(load("b"))("ls tests; ls freeze/v1; tail -12 BRIEF.md; head -23 src/negative.tex|cut -c1-155",720)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (parts=\"all\",max=2000)=>await eval(load(\"b\"))(\"bash run.sh \"+parts,max,30000)","async (name='test',out='test')=>await eval(load('b'))(\"python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/\"+name+\".tex --aux out/\"+name+\".aux --unit section --statement-envs maintheorem --out out/xref-\"+out+\"; head out/xref-\"+out+\"/cycles.tsv; head -3 out/xref-\"+out+\"/citations.tsv; cp out/\"+name+\".json out/xref-\"+out+\"/spans.json\")","async (names=\"*\")=>await eval(load(\"b\"))(\"f=/home/scott/.codex/skills/exposition-standards/scripts; files=\\\"\"+names.split(\" \").map(w=>\"src/\"+w+\".tex\").join(' ')+\"\\\"; python3 $f/check_shape.py $files | grep -vE '  ok  |within' | tail -22; python3 $f/check_vocabulary.py $files | head -24\")","async (start,end,width=285,name=\"planar\",dir=\"out\",wd=load(\"bdir\"))=>{let base=dir+'/raster/check';let cmd=\"mkdir -p \"+dir+\"/raster; nice -n 15 pdftoppm -f \"+start+\" -l \"+end+\" -scale-to-x \"+width+\" -scale-to-y -1 -png \"+dir+'/'+name+\".pdf \"+base+\"; ls \"+base+\"-*.png | sort\"; let r=await tools.exec_command({cmd,workdir:wd,yield_time_ms:10000}); if(r.exit_code)text(r);let files=r.output.trim().split(\"\\n\").filter(f=>f.startsWith(base)&&Number(f.split('-').pop().split('.')[0])>=start&&Number(f.split('-').pop().split('.')[0])<=end); for(let f of files){image(await tools.view_image({path:wd+\"/\"+f}))}}","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")"]
Warning: truncated output (original token count: 1880)
Total output lines: 47

__pycache__
notation.py
pdfcheck.py
textlint.py
planar.aux
planar.json
planar.log
planar.pdf
planar.tex
planar.toc
planar.txt
src
Style from house, compare introductions in /home/scott/FPP-exponents/checks/{Isotropic,Curvature}.txt and ABG paper in ../references/geodesics.txt. TeX scripts and PDF raster checks locally. Major drafts only at integrated publication milestones. Further checks after this version tracked in notes and within research. The older preliminary drafts are retired as authorities. A verified hash or independent statement about a related Lean campaign never supports a mathematical judgment here. 
Key new proofs requiring detailed own review before including: ../review/facet.md replacing external shape results in principal theorem; ../review/tails.md and ../review/brownian.md for stronger consequences; ../review/localG.md adapting intrinsic to all previous local assumptions outside U. Avoid overclaim. No page limit; 210-275 pages plausible, include what's necessary including a generous front route; final number per measured PDF. Lattice early results to subsume by implication where possible. Everything provisional, no exte
… [1745 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:22:28</summary>

````text
<current_time_reminder>It is 2026-12-13 13:22:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:22:54*

````text
exec
await eval(load("bf"))('notes/v2read.md',`Lattice v2. One complete editorial rewrite using Fable for the frozen v1 at 20261213T124127Z, with the notation review by Opus at xhigh. The proofs are under the same law, same main claims, no new arguments outside the intended scope. Protect frozen v1 and its receipts. Work in edit/ first. Single major version at completion with exact source and pdf, hash, stamp, archive, README and GUIDE updates and push research only to main. Isotropic manuscript comes after that.

Author preferences. Keep separate two-sided (1.1) in variance and mean units. Keep the one-sided tail bound (1.2) with exp. Use the sentence on the uniformly convex C^{2,gamma} boundary, explain the convention below it. Put the coordinate formula where it is derived in §23. All E, Cov and Var with brackets as in exemplars. Hide no lower bounds by writing only tail estimates. No draft subtitle. No change to font or margins. No review or software terminology in the paper.

Read-only Opus via claude-14, all 5208 lines verified and 9 pages. First pass in edit/notation.py, uses frozen original, works at original line nos. New macros for nearest integer and increasing majorant Rbar. Overlapping symbols removed as appropriate. Kept local coordinates in each argument, identified roles in context, rather than a global rule for all local symbols. New pair (k,k') for samples. Figure 3 fixed endpoints, Fig 2 labels contracted balls by their centers, figures 7,9,10,11,12 adjusted to agree with the text. Recheck all figures after Fable. Distinguish the auxiliary random change Xi from the actual swap at first successful radius. Give direct rates for the slack and the central height at the two input tests of §30; o(1) retains its usual meaning. Cost tolerance uniform in allowed r, use C_* large enough. Changes in §24 include V_i^* and D_i, cutoff input, no sign change.
Remaining close reading tasks include notes/v1read.md where useful, RSZZ and AB references, provisional author-front abstract. Table of contents, opening hierarchy and cross-refs. Correct collective phrase in outline about common Gamma to use nonnegative part (later proved strictly positive). W=Q^2=w harmonize as a localization choice in §15. Use 'sample k' in prose. Review Fable in sections. Do not promise proof certification.
`)
store("multiEdit",`async (file,list,fn="te")=>{await eval(load(fn))(file,s=>{for(let [x,y,n=1] of list){let got=typeof x==='string'?s.split(x).length-1:(s.match(x)||[]).length;if(got!==n && n!==-1)throw Error(file+" occurrence "+got+" vs "+n+" for "+x); s=typeof x==='string'?s.split(x).join(y):s.replace(x,y)}return s})}`)
store("onelines",`async(file,changes,fn="te")=>{await eval(load(fn))(file,s=>{let lines=s.split('\\n');for(let [x,y,len=1] of changes){let hits=lines.flatMap((l,i)=>l!=null&&l.startsWith(x)?[i]:[]);if(hits.length!==1)throw Error("match "+hits.length+" "+x);let i=hits[0];lines[i]=typeof y==='function'?y(lines.slice(i,i+len).join('\\n')):y;for(let j=i+1;j<i+len;j++)lines[j]=null}return lines.filter(x=>x!=null).join('\\n')})}`)
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


fable-v1
stderr bytes 0
{'model': 'claude-fable-5-2', 'tools': ['Read'], 'permissionMode': 'dontAsk', 'effort': None, 'claude_code_version': '2.1.346'}
events 679 tool calls 28
[('Read', 'planar.pdf', 1, None, '89-90'), ('Read', 'planar.pdf', 1, None, '92-93'), ('Read', 'planar.pdf', 1, None, '103-104'), ('Read', 'planar.pdf', 1, None, '107-108')]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:22:54</summary>

````text
<current_time_reminder>It is 2026-12-13 13:22:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:00*

````text
exec
await eval(load("b"))("stat -c '%y %s' audit/fable-v1.jsonl; python3 - <<'PY'\nimport json,collections\nwith open('audit/fable-v1.jsonl') as f:z=[json.loads(i) for i in f]\nprint(collections.Counter((e['type'],e.get('subtype','')) for e in z));print({k:v for k,v in next(q for q in reversed(z) if q['type']=='assistant')['message']['usage'].items() if 'tokens' in k})\nPY\nls ../ | grep -E 'graph|check|review|stamp|survey'|head -16; cat tests/pdfcheck.py |head -34")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 13:22:33.050436366 +0000 10951588
Counter({('system', 'thinking_tokens'): 580, ('assistant', ''): 53, ('user', ''): 28, ('rate_limit_event', ''): 14, ('system', 'status'): 3, ('system', 'init'): 1})
{'input_tokens': 2, 'cache_creation_input_tokens': 13795, 'cache_read_input_tokens': 341905, 'output_tokens': 7}
aperture-check.md
channels-check.md
corridors-check.md
crowding-check.md
directions-check.md
encounters-check.md
exchange-check.md
gates-check.md
growth-check.md
intrinsic-check.md
lattice-check.md
layers-check.md
marks-check.md
microscopic-check.md
outward-check.md
overlap-check.md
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
 for ann in p.get('/Annots',[]):
  ob=ann.get_object()
  act=ob.get('/A',{})
  d=ob.get('/Dest',act.get('/D'))
  if d is None:
   a['urls' if '/URI' in act else 'other']+=1
  elif isinstance(d,str) and d in dests and 1<=dests[d]<=n:
   a['good']+=1
   if i==2:toc.append((d,dests[d]))
  else:
   a['bad']+=1
   bad.append((i,d))
text=subprocess.run(['pdftotext','-layout',path,'-'],capture_output=True,check=True).stdout.decode()
pages=text.split('\f')[:n]
print(path,n,'pages,',len(dests),'named destinations,',a)
print('23 em or fewer chars on last line of a page',[(i,t.strip().split('\n')[-1].strip()) for i,t in enumerate(pages,1) if t.strip() and len(t.strip().split('\n')[-1].strip())<24][:20])
print('Possible artifacts',[(i,m[0]) for i,t in enumerate(pages,1) for m in re.finditer(r'\?\?|[Cc]hecking|[Dd]raft|\bTODO\b|[Pp]roposed proof|�',t)][:12])
print('p2 links to sections',sorted(set(x for d,x in toc if d.startswith('section'))))
print('short pages',[(i,len(t.splitlines())) for i,t in enumerate(pages,1) if len(t.splitlines())<28])
print('bad links',bad[:20])

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:00</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:05*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nimport importlib.util\nfor m in ['fitz','pdfplumber','pymupdf','pypdf','pikepdf','pdfminer']:print(m,importlib.util.find_spec(m)!=None)\nPY\nwhich pdftotext; grep -onE '.*(\\bundefined|[Ww]arning|Underfull|Overfull).*' edit/out/planar.log |head; python3 tests/pdfcheck.py edit/out/planar.pdf",450)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:

fitz False
pdfplumber False
pymupdf False
pypdf True
pikepdf False
pdfminer False
/usr/bin/pdftotext
626:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
edit/out/planar.pdf 117 pages, 861 named destinations, Counter({'good': 1313, 'urls': 11})
23 em or fewer chars on last line of a page [(1, '1'), (4, 'd   R'), (22, 'strip crossings.'), (23, 'Q'), (25, 'as P(P1 = υ) = 0.'), (29, 'width restriction.'), (31, 'increasing m.'), (35, '|y−a0 |≤3l'), (40, 'continuity.'), (47, 'some limiting pair.'), (49, 'This gives (17.5).'), (52, 'One can take β0 ≥ 1/10.'), (53, 'preceding estimate.'), (56, 'prescribed paths.'), (58, '\x01'), (75, 'g(t)3'), (76, 'i       i'), (78, 'o: o1 =iL'), (81, 'by summation.'), (86, 'choices.')]
Possible artifacts []
p2 links to sections [1, 5, 7, 11, 15, 17, 20, 22, 27, 29, 31, 35, 37, 41, 43, 46, 48, 51, 55, 59, 63, 68, 72, 76, 80, 86, 91, 96, 100, 104, 111, 117]
short pages []
bad links []

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:06</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:13*

````text
exec
store("figv",`async (name,p,top,bottom,scale=1.3,dir="edit/out",left=64,right=551)=>{let args=[left,top,right-left,bottom-top].map(x=>Math.round(x*scale));let r=await tools.exec_command({cmd:"pdftoppm -f "+p+" -l "+p+" -singlefile -r "+(72*scale)+" -x "+args[0]+" -y "+args[1]+" -W "+args[2]+" -H "+args[3]+" -png "+dir+"/"+name+".pdf "+dir+"/fg",workdir:load("bdir")});if(r.exit_code)text(r);else image(await tools.view_image({path:load("bdir")+"/"+dir+"/fg.png"}))}`)
await eval(load("b"))("grep -nE 'label\\{fig:' edit/out/planar.aux|cut -c1-43; pdftotext -layout -f 89 -l 89 edit/out/planar.pdf - | head -32")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

41:\newlabel{fig:chord}{{1}{3}{A transverse
107:\newlabel{fig:arms}{{2}{10}{The graph a
217:\newlabel{fig:tilt}{{3}{24}{Extension i
293:\newlabel{fig:cone}{{4}{34}{A switch in
508:\newlabel{fig:pairs}{{5}{66}{A pair cha
590:\newlabel{fig:jump}{{6}{77}{The same pi
671:\newlabel{fig:forcing}{{7}{89}{A pair w
691:\newlabel{fig:offset}{{8}{92}{Three cho
754:\newlabel{fig:target}{{9}{103}{Controll
780:\newlabel{fig:four}{{10}{108}{The four 
800:\newlabel{fig:splice}{{11}{111}{Splicin
824:\newlabel{fig:nested}{{12}{115}{Two rad
26 How many places can two paths approach?                                                            89



                                       a2                                                    b2
                                                                        N1   Qz

                                                                                  saving H

                                                                        N0
                                       a1
                                                                                             b1

              u − 4r                 u − 2r                        u          u+r       u + 2r

Figure 7. A pair witnessing the first condition of Fz (C0 ). The dotted parts of the old walks can be
replaced by connections through the same segment of saving H. Other nearly optimal walks may use
different segments. The second condition follows because two disjoint large savings are excluded in N1 .


Take k1 to make total failure below ξ/2. Couple downwards as in Section 17.2 in N0 , randomizing
uniformly in quantile intervals at atoms. The output density is bounded by 1/F (a) ≤ exp(CB k1 ).
Let G∗z require conditional success probability at least 1/2 on the given input. It uses only N1 and
has probability at least 1 − ξ.

26.2    Forcing an intersection while keeping the prefixes
Apply Lemma 26.2 with M0 = 100C0 . Write Fz (C0 ) for the following two conditions in a given
environment.
  1. Some pair of walks, one for each problem, has slack at most 8C0 Qr , has no common ordinary
     edge before u − 4r and satisfies the location bound of item 2 of Ez (C0 ).
  2. Every pair of walks, one for each problem, with slack at most 8C0 Qr has a common ordinary
     edge in Qz .

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:13</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:17*

````text
exec
await eval(load("figv"))("planar",89,64,237,1.9)
await eval(load("figv"))("planar",24,65,283,1.65)
await eval(load("figv"))("planar",10,62,220,1.65)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:17</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:17 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:23:22 UTC

I checked the diagrams against the revised notation. Figure 3 now labels both endpoints with the coordinates used in the lemma. I also checked the links in the working PDF. All 1,313 internal links resolve.

*Tool call — 2026-12-13 13:23:23*

````text
exec
await eval(load("b"))("sed -n '1,105p' edit/preview/basic.tex|head -49; sed -n '59,85p' edit/preview/contact.tex; head -25 edit/preview/rate.tex",1710)
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1772)
Total output lines: 101

\section{Passage times and crossings}\label{basics}

We work under~\eqref{U}. Constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. Where~$c$ denotes a time lag we use~$c_1,c_2,\ldots$ for small constants. An event holds with overwhelming probability at length~$n$ if its complement has probability~$O_D(n^{-D})$ for each~$D>0$.

A path is simple. A walk can repeat edges and pays for each traversal. Write~$\#\pi,T(\pi)$ for length and cost. By Kesten's length bound~\cite[Proposition~5.8]{K86}, see also~\cite[p.~77]{ADH},
\begin{equation}\label{b:length}
 \PP(\exists\text{ path }\pi\text{ from }0,\ \#\pi\ge r,\ T(\pi)\le c r)\le C\exp(-cr)\,.
\end{equation}
For a prescribed path the exponential moment gives
\begin{equation}\label{b:pres}
 \PP(T(\pi)>C\#\pi+u)\le C\exp(-c(\#\pi+u))\quad(u\ge0)\,.
\end{equation}
Thus almost surely there are only finitely many paths of bounded cost from each site. A geodesic, a path attaining minimum cost, exists also in any connected subgraph. Subadditivity of~$a(z)=\E[T(0,z)]$, the bound~$a(z)\le|z|_1\E[\tau_e]$ and~\eqref{b:length} give the norm~$\mu$ in Section~\ref{intro}, with~$c|z|\le\mu(z)\le a(z)$ and all the symmetries of the square.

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

For the mean use the planar fact that every continuous curve~$\eta$ from~$0$ to~$2z$ has a chord of displacement~$z$. Indeed~$\eta(t)-\eta(s)-z$ on the boundary of~$0\le s\le t\le1$ traces an arc from~$-z$ to~$z$, its negative and a point. If nonvanishing it winds an odd number of times
… [4340 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:23</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:29*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nimport json\nfor z in open('audit/fable-v1.jsonl'):\n o=json.loads(z)\n if o.get('subtype')=='status':print(o.get('status'))\nprint('last',o['type'],o.get('subtype',''))\nPY\ncat ../rewrite/PLAN.md|head -5; git -C /home/scott/FPP-fluctuations status --short --branch | head -8")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

compacting
compacting
compacting
compacting
last system status
Planned rewrite after the final lattice version
=============================================

The author wants a compact beautiful public-facing rewrite of growth.tex (isotropic setting), no draft tag and no 'sd'. Keep 9 sections, close to 25pp, main result/any constants and inputs unchanged. Check every original label, strengthen clarity where the formalization ledger identified a subtlety. Do not edit the pinned version, other Lean files or research archive entries. This manuscript gets its own version after finishing the lattice paper. Write for probabilists. No new research. No independent review of this new paper was requested. No attribution line specified. Use existing palette, thin head rule, 11pt Latin Modern. All math diagrams drawn inside document with TikZ.

## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:29</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:33*

````text
exec
text(load("launchReviewer"));await eval(load("b"))("stat -c '%y %s' audit/fable-v1.jsonl; ls -a audit/v1; du -h audit/*.err")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(name,model,effort,prompt)=>{if(!/^[a-z0-9-]+$/.test(name+model+effort+prompt))throw Error("bad query");let r=await tools.exec_command({cmd:"set -eu; umask 077; test ! -f ../"+name+".jsonl; nice -n 12 claude-14 --print --model "+model+" --effort "+effort+" --tools Read --allowedTools Read --permission-mode dontAsk --restricted --strict-mcp-config --setting-sources '' --disable-slash-commands --no-session-persistence --output-format stream-json --verbose < ../"+prompt+".md > ../"+name+".jsonl 2>../"+name+".err",workdir:load("bdir")+"/audit/v1",yield_time_ms:1000});store(name+"Session",r.session_id||null);text(r)}
2026-12-13 13:23:33.049944804 +0000 10952040
.
..
planar.pdf
planar.tex
0	audit/fable-v1.err
0	audit/opus-v1.err

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:33</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:40*

````text
exec
await eval(load("b"))("ls -1 ../ | grep -E 'bibli|stamp|survey' ; tail -14 edit/preview/bibliography.tex; grep -onE '.{0,30}\\\\(B[w]|Gamma|kappa).{0,38}' edit/preview/{road,identity,profiles}.tex|head -13; grep -onE '.{0,50}(saving|lag|A_0).{0,57}' edit/preview/change.tex|head -13")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

stamps.md
\bibitem{Elb} D.~Elboim, \emph{Small ball probabilities for the passage time in planar first-passage percolation}, \href{https://arxiv.org/abs/2406.10971}{arXiv:2406.10971}.

\bibitem{HR} C.~R.~Hobby and J.~R.~Rice, \emph{A moment problem in $L_1$ approximation}, Proc. Amer. Math. Soc. \textbf{16} (1965), 665--670.

\bibitem{J} A.~Jacquet, \emph{Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times}, \href{https://arxiv.org/abs/2310.04091}{arXiv:2310.04091}.

\bibitem{K86} H.~Kesten, \emph{Aspects of first passage percolation}, in \'Ecole d'\'Et\'e de Probabilit\'es de Saint-Flour XIV--1984, Lecture Notes in Math. \textbf{1180}, Springer, 1986, 125--264.

\bibitem{NP} C.~M.~Newman and M.~S.~T.~Piza, \emph{Divergence of shape fluctuations in two dimensions}, Ann.\ Probab.\ \textbf{23} (1995), 977--1005.

\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J. Appl. Probab. \textbf{22} (1985), 556--569.

\bibitem{zhang} Y.~Zhang, \emph{Shape fluctuations are different in different directions}, Ann.\ Probab.\ \textbf{36} (2008), 331--362, \href{https://arxiv.org/abs/math/0512537}{arXiv:math/0512537}.
\end{thebibliography}
edit/preview/road.tex:79: =\Gamma_{n,t}\E[\phi((U_A-U_B)/Q)]+O_\phi(n^{
edit/preview/road.tex:81:endent Gaussian of variance~$2\Gamma_{n,t}d$ to one group's prices. Iterat
edit/preview/identity.tex:209: \Gamma_{n,t}=\sum_{\bar o\in\bar{\mathcal O}
edit/preview/identity.tex:211:xchange} as~$\mathcal R(\phi)-\Gamma_{n,t}\E[\phi(\Delta/Q)]$ up to a nega
edit/preview/profiles.tex:105:ype of error using~$\mv-|p|\ge\kappa$ as in Lemma~\ref{d:nonnegative}. Tak
7:ure at a given square can be more likely than the saving we seek, so we search along a much longer piece of the t
39:$ sufficiently large. Consider a vertex~$p$ and a lag~$c$ for which the old field satisfies

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:40</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:49*

````text
exec
store("v2baseScripts",String.raw`async()=>{
 const S=String.raw,M=eval(load('multiEdit')), L=eval(load('onelines'));
 const cite= (await eval(load('br'))('../../lattice.tex')).split('\n').find(x=>x.startsWith(S`+"`\\bibitem{RSZZ}`"+String.raw`));
 if(!cite||!cite.includes('2609.02064'))throw Error("citation")
 await M('bibliography',[[S`+"`\\bibitem{BK}`"+String.raw`,cite+'\n\n'+S`+"`\\bibitem{BK}`"+String.raw`]]);
 await M('basic',[[S`+"`Any walk from~$x$ to~$y$ has`"+String.raw`,S`+"`Any walk~$\\pi$ from~$x$ to~$y$ has`"+String.raw`]]);
 await M('match',[[/([Ii]n|of)~\$(k'?)\$/g, "$1 sample~$$$2$$",-1]]);
 await M('negative',[[S`+"`W=Q^2=w`"+String.raw`,S`+"`W=Q^2`"+String.raw`],[S`+"`Use the coordinates and centering of~\\eqref{w:sec}.`"+String.raw`,S`+"`Use the coordinates and centering of~\\eqref{w:sec}, now with~$w=W$.`"+String.raw`]]);
}`)
text(load('v2baseScripts'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async()=>{
 const S=String.raw,M=eval(load('multiEdit')), L=eval(load('onelines'));
 const cite= (await eval(load('br'))('../../lattice.tex')).split('\n').find(x=>x.startsWith(S`\bibitem{RSZZ}`));
 if(!cite||!cite.includes('2609.02064'))throw Error("citation")
 await M('bibliography',[[S`\bibitem{BK}`,cite+'\n\n'+S`\bibitem{BK}`]]);
 await M('basic',[[S`Any walk from~$x$ to~$y$ has`,S`Any walk~$\pi$ from~$x$ to~$y$ has`]]);
 await M('match',[[/([Ii]n|of)~\$(k'?)\$/g, "$1 sample~$$$2$$",-1]]);
 await M('negative',[[S`W=Q^2=w`,S`W=Q^2`],[S`Use the coordinates and centering of~\eqref{w:sec}.`,S`Use the coordinates and centering of~\eqref{w:sec}, now with~$w=W$.`]]);
}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:49</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:23:54*

````text
exec
await eval(load("b"))("python3 - <<'PY'\nimport json\nfrom collections import Counter\nA=list(map(json.loads,open('audit/fable-v1.jsonl')));print('events',len(A));print(Counter((z['type'],z.get('subtype','')) for z in A[-15:]));print([{k:o.get(k) for k in ('type','subtype','status','is_error')} for o in A[-3:]])\nPY")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

events 694
Counter({('system', 'status'): 3, ('user', ''): 3, ('system', 'thinking_tokens'): 3, ('assistant', ''): 3, ('rate_limit_event', ''): 2, ('system', 'compact_boundary'): 1})
[{'type': 'assistant', 'subtype': None, 'status': None, 'is_error': None}, {'type': 'rate_limit_event', 'subtype': None, 'status': None, 'is_error': None}, {'type': 'user', 'subtype': None, 'status': None, 'is_error': None}]

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:23:54</summary>

````text
<current_time_reminder>It is 2026-12-13 13:23:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:24:00*

````text
exec
await eval(load("b"))("grep -onE '.{0,47}(test|H_x|mathcal L_z|mathcal L_x|\\\\tau|s:big).{0,70}' edit/preview/{orient,separate}.tex|head -39; head -23 edit/preview/negative.tex|head -10; head -32 edit/preview/contact.tex|head -13")
await eval(load("checkReviewer"))("fable-v1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

edit/preview/orient.tex:26:subsection{Local estimates in a strip}\label{s:tests}
edit/preview/orient.tex:28:0$ with~$\delta_0$ small, we use the following tests within the square~$B(x,r)$.
edit/preview/orient.tex:33:Include also the tests of~\eqref{c:coarse}. These requirements can be imposed on a local ev
edit/preview/orient.tex:37:lta)$ for rounding. In the plane the two-sided test holds without the width restriction.
edit/preview/orient.tex:47:Use full-plane tests about both endpoints at all dyadic radii above~$(\log n)^D$ with~$\d
edit/preview/orient.tex:47:other, since returning would violate the upper test between visits and the lower tests at order~$n$. Replace both ends by
edit/preview/orient.tex:56:in the local tests, starting at sufficiently large radii. Let~$\mathcal L_x(l)$ be the 
edit/preview/orient.tex:56:event that the tests hold at~$x$ and its strip neighbors at every dyadic radius~$r\ge l$.
edit/preview/orient.tex:58: \int_\R\sum_x\PP(E_x(C_0 l,c),\ \mathcal L_x(l)^c)\,\diff c
edit/preview/orient.tex:61:t~$l_1$ for the union of earlier failures. The tests include~\eqref{c:coarse}, and~\eqref{s:fail} absorbs~$(\cts_a)$ sinc
edit/preview/orient.tex:63:For~$H_x\ge1$ a sum of at most~$C_0 l$ distinct weights within distance~$C_0 l
edit/preview/orient.tex:64:\begin{equation}\label{s:big}
edit/preview/orient.tex:65: \int_\R\sum_x\E[H_x\one_{\{H_x>C_1 l\}}\one_{E_x(H_x,c)}]\,\diff c
edit/preview/orient.tex:68:Indeed for~$h/2<H_x\le h$ with~$h$ dyadic use allowance~$h$ and~\eqref{s:bad} from~$h$ on
edit/preview/orient.tex:68:herwise Lemma~\ref{c:erase} at~$h$ with event~$H_x>h/2$ of probability at most~$C\exp(-c_1 h)$. The summation is as in~\
edit/preview/orient.tex:87:most~$U+3$ and a vertex~$x$ on it satisfying~$\mathcal L_x(m/100)$. Every displacement between~$x$ and another vertex on that ro
edit/preview/orient.tex:95:ment to~$[-C n,C n]^2$ for~$h=3$ and the local tests throughout this box at dyadic
edit/preview/orient.tex:102:e from~$s_i$ to one ending nearest~$i+nt$. The tests at order~$n$ and~$\Lip f_1=o(1)$ show that before prices the cost ex
edit/preview/orient.tex:102:t are nonnegative with sum~$o(n)$ by the lower tests. Thus all displacements at~$x$ of length at least~$n/3$ have support
edit/preview/orient.tex:106:For constant~$m$ use~$\mathcal L_x(m/100)$ throughout, giving total error bounded by
edit/preview/separate.tex:18:ontradicting Lemma~\ref{s:orientlem} under its tests. For type~$2$ use an upward ray.
edit/preview/separate.tex:20:Let~$H_x$ be ten plus the sum of strip weights incident to vertices within thr
edit/preview/separate.tex:22: L_m(c)=2\sum_x H_x\one_{E_x(H_x,c)}
edit/preview/separate.tex:23: \big(\one_{\mathcal L_x(m/100)^c}+\one_{\mathcal G_n^c}\big)\,.
edit/preview/separate.tex:25: path has its own strict type throughout. For~$H_x>C_1m$ use~\eqref{s:big}, and otherwise use~\eqref{s:bad} at~$l=m/100$
edit/preview/separate.tex:38: E_z(3+\tau_{\{z,z'\}},c)\qua
… [2858 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:24:00</summary>

````text
<current_time_reminder>It is 2026-12-13 13:24:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:24:04*

````text
exec
await eval(load("b"))("sed -n '26,120p' edit/preview/orient.tex; sed -n '1,22p' edit/preview/separate.tex",2640)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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
Test lower bounds locally by~\eqref{b:tail}, excluding cheap paths to the enlarged boundary by~\eqref{b:length}. Use~\eqref{b:pres} for prescribed connections. For upper bounds move endpoints inward by at most~$2\delta r+2$ to distance at least~$\delta r$ from the faces. Cut the chord into~$O(1/\delta)$ steps of length at most~$c_2\delta r$ and round. By Proposition~\ref{b:ordinary} and~\eqref{b:length}, for small~$c_2$ paths in the enlarged square and strip with errors at most~$\delta^2 r$ exist except with probability as in~\eqref{s:fail}, including polynomial union bounds. Add short connections and~$O(1/\delta)$ for rounding. In the plane the two-sided test holds without the width restriction.

\begin{lemma}\label{s:strip}
Uniformly for pairs on opposite faces satisfying~$|g'((j-i)/n)|\le\mv-\kappa$, with overwhelming probability
\begin{equation}\label{s:stripbd}
 0\le D_n(i,j)-T(s_i,z_j)\le C(\log n)^C\,.
\end{equation}
\end{lemma}

\begin{proof}
Use full-plane tests about both endpoints at all dyadic radii above~$(\log n)^D$ with~$\delta=r^{-1/10}$, $D$ large. With overwhelming probability a free geodesic stays within~$C n$ by~\eqref{b:length} and~\eqref{b:pres}. Compare any displacement from an endpoint of length~$r$ above the cutoff to the full chord by doubling radii along the path up to~$n/3$ and then using the full chord. Orient in path order. The errors in supporting vectors by~\eqref{s:angle} sum to~$O(r^{-1/50})$. By~\eqref{s:forward} outside both endpoint balls of radius~$(\log n)^D$ the path stays in the open strip. Its last exit from the first ball precedes its first entrance to the other, since returning would violate the upper test between visits and the lower tests at order~$n$. Replace both ends by prescribed strip connections using~\eqref{b:pres}.
\end{proof}

\subsection{Tests at a random contact}

Assume~$(\cts_a)$ of~\eqref{c:bound} for some fixed~$a>0$. Put~$b=a/10$ and use
\begin{equation*}
 \delta_r=(\log r)^{-b}
\end{equation*}
in the local tests, starting at sufficiently large radii. Let~$\mathcal L_x(l)$ be the event that the tests hold at~$x$ and its strip neighbors at every dyadic radius~$r\ge l$. For large~$l$ and every fixed~$C_0$,
\be
… [6418 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:24:04</summary>

````text
<current_time_reminder>It is 2026-12-13 13:24:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:20</summary>

````text
<command_sessions>exited; poll to collect 34488</command_sessions>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:20</summary>

````text
<developer_instructions># Instructions

Be extremely persistent. Use your 24-hour time budget fully to produce the best answer you can. Keep improving and verifying your work before submitting your final answer.

Before ending your turn, ask yourself what you would do next if the user simply replied “keep going.” If that would meaningfully improve, complete, or verify the requested result and is within scope, do it now and reassess.

You will be given a deadline to complete your task. Make sure to be as thorough as possible within that time budget. You can use clock.curr_time to check current time after long periods of thinking.</developer_instructions>

The task deadline is 2026-12-14 13:34:20 UTC.
````

</details>

---

### Scott — 2026-12-13 13:34:20 UTC

continue

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:20</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:34:25 UTC

I’ll pick up with Fable’s report, apply the editorial changes to the lattice paper, then finish the `growth.tex` rewrite. I’ll keep (1.1) and your wording for the shape conclusion.

*Tool call — 2026-12-13 13:34:27*

````text
exec
text(await tools.write_stdin({session_id:34488,chars:"",yield_time_ms:1000,max_output_tokens:300}))
await eval(load("checkReviewer"))("fable-v1",true);await eval(load("auditCov"))("fable-v1");await eval(load("b"))("wc -lwc audit/fable-v1-report.md; head -42 audit/fable-v1-report.md",2170)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"6b7c5e","wall_time_seconds":0.000006282,"exit_code":0,"original_token_count":0,"output":""}
fable-v1
stderr bytes 0
{'model': 'claude-fable-5-2', 'tools': ['Read'], 'permissionMode': 'dontAsk', 'effort': None, 'claude_code_version': '2.1.346'}
success False ['claude-fable-5-2'] 42 43823 # Editorial audit: "Fluctuations and curvature in planar first-passage percolation"

**Basis.** I read all of `planar.tex` (lines 1–5208, title through bibliography) in contiguous slices, and viewed all twelve figures typeset in `planar.pdf`; a page-level record is at the end. This is a review of ex
events 1025 tool calls 40
[('Read', 'planar.tex', 1, 300, None), ('Read', 'planar.pdf', 1, None, '1-10'), ('Read', 'planar.tex', 300, 300, None), ('Read', 'planar.tex', 598, 290, None), ('Read', 'planar.pdf', 1, None, '11-20'), ('Read', 'planar.tex', 880, 300, None), ('Read', 'planar.pdf', 1, None, '21-30'), ('Read', 'planar.tex', 1180, 300, None), ('Read', 'planar.pdf', 1, None, '31-40'), ('Read', 'planar.tex', 1480, 310, None), ('Read', 'planar.tex', 1789, 300, None), ('Read', 'planar.tex', 2085, 300, None), ('Read', 'planar.tex', 2384, 290, None), ('Read', 'planar.tex', 2673, 290, None), ('Read', 'planar.tex', 2962, 290, None), ('Read', 'planar.tex', 3251, 290, None), ('Read', 'planar.tex', 3540, 280, None), ('Read', 'planar.tex', 3819, 280, None), ('Read', 'planar.tex', 4098, 280, None), ('Read', 'planar.tex', 4377, 280, None), ('Read', 'planar.tex', 4656, 285, None), ('Read', 'planar.tex', 4940, 270, None), ('Read', 'planar.pdf', 1, None, '66-68'), ('Read', 'planar.pdf', 1, None, '78-79'), ('Read', 'planar.pdf', 1, None, '89-90'), ('Read', 'planar.pdf', 1, None, '92-93'), ('Read', 'planar.pdf', 1, None, '103-104'), ('Read', 'planar.pdf', 1, None, '107-108'), ('Read', 'planar.pdf', 1, None, '110-111'), ('Read', 'planar.pdf', 1, None, '115-117'), ('Read', 'planar.tex', 100, 136, None), ('Read', 'planar.tex', 1262, 16, None), ('Read', 'planar.tex', 1334, 30, None), ('Read', 'planar.tex', 1420, 32, None), ('Read', 'planar.tex', 1627, 34, None), ('Read', 'planar.tex', 1776, 56, None), ('Read', 'planar.pdf', 1, None, '80-81'), ('Read', 'planar.tex', 3283, 50, None), ('Read', 'planar.tex', 3141, 143, None), ('Read', 'planar.pdf', 1, None, '75-76')]

fable-v1 5208 verified lines. Missing [] ; 62 images
last pages [90, 92, 93, 103, 104, 107, 108, 110, 111, 115, 116, 117]

  513  7741 44932 audit/fable-v1-report.md
# Editorial audit: "Fluctuations and curvature in planar first-passage percolation"

**Basis.** I read all of `planar.tex` (lines 1–5208, title through bibliography) in contiguous slices, and viewed all twelve figures typeset in `planar.pdf`; a page-level record is at the end. This is a review of exposition and it does not verify the proofs. The checks I describe are consistency checks made while reading.

---

## 1. Overall diagnosis

The manuscript claims the exponent 1/3 and a C^{2,γ} uniformly conve
… [4117 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:27</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:27</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:34:33*

````text
exec
await eval(load("b"))("nl -ba audit/fable-v1-report.md|sed -n '44,225p'",4270)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4880)
Total output lines: 182

    44	---
    45	
    46	## 3. Proposed wording for the highest-value changes
    47	
    48	**(a) Abstract (tex 104).**
    49	
    50	> We study first-passage percolation on the square lattice with independent, identically distributed edge weights. Assume an exponential moment and the usual restriction on the atom at the bottom of the support. We prove that the variance of the passage time over distance n is of order n^{2/3} in every direction, with a stretched exponential tail at scale n^{1/3}, and that the boundary of the limit shape is uniformly convex and of class C^{2,γ}. With no assumption on the shape, we first identify the fluctuation scale through a second difference of the time constant. To determine that difference we study the change in expected passage time when two groups of starting points are moved apart. Exchanging the environments near the places where paths meet leads to a comparison with Brownian motion.
    51	
    52	If "we give an argument that" is meant to signal that the proof awaits scrutiny, say so in one plain sentence of the Introduction. In the abstract it reads as a hedge on the theorem.
    53	
    54	**(b) Theorem A (tex 127–144), with the settled edits.**
    55	
    56	> **Theorem A.** Assume (U). Uniformly for z ∈ Z² ∖ {0},
    57	> Var T(0,z) ≍ (E T(0,z) − μ(z))² ≍ |z|^{2/3}. (1.1)
    58	> For v ≥ 1,
    59	> P(|T(0,z) − μ(z)| > C v² |z|^{1/3}) ≤ exp(−v). (1.2)
    60	> The boundary of the limit shape is uniformly convex and C^{2,γ} for some γ > 0.
    61	>
    62	> Uniformly convex means that the curvature is bounded below by a positive constant. In the chart g(t) = μ(1,t) the last statement reads g ∈ C^{2,γ}([−1,1]) with 0 < c ≤ g″ ≤ C; see (23.x). No regularity of the time constant is assumed.
    63	
    64	Notes on this:
    65	- The squared middle term keeps (1.1) two-sided in variance units; E T ≥ μ by subadditivity, so nothing is lost.
    66	- The first sentence of tex 144 ("In particular Var T ≍ |z|^{2/3}") is now redundant. Cut it.
    67	- The coordinate statement, formerly (1.3), is still what §23.4 proves and what the next step there uses. Give it its own number there, and update the two references to (1.3): tex 229 ("This gives (1.3)") and tex 3318 ("Invert for (1.3)").
    68	- Optional gloss after the theorem: (1.2) says P(|T − μ| > x|z|^{1/3}) ≤ exp(−c√x); "we do not seek the optimal tail." Readers will wonder.
    69	
    70	**(c) Structure paragraph, to open §1.2 (before tex 209).**
    71	
    72	> The proof has two stages. The first, Sections 3–17, ends with Theorem 14.1: at every slope, Var T_{n,t} ≍ R(n,t)², where R is the unit Q of (1.5). It uses no information about curvature. In particular the variance has exponent 2/3 at a slope exactly when 𝔡_t(u) ≍ u² there. The second stage, Sections 18–31, proves 𝔡_t(u) ≍ u² uniformly, through the response formula o
… [13798 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:33</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:34:36*

````text
exec
await eval(load("b"))("nl -ba audit/fable-v1-report.md|sed -n '126,141p;226,375p'",4150)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4156)
Total output lines: 166

   126	  - Q and W depend on (n,t). Write Q = Q(n,t) once.
   127	  - After the Var edit: "Theorem 14.1 proves that Q² is comparable to the variance. If 𝔡_t(u) were comparable to |u|^p near zero, the variance would have exponent 2(p−1)/(2p−1). For p = 2 this gives 2/3."
   128	  - The same remark recurs at tex 1828. Keep one.
   129	- **tex 205 (Related work).** Credits for the techniques appear only at point of use. As I recall them, these are disjoint crossings after [5] in §20, the small-ball argument after [9] in §21, [10] in §2, and [14] in §15. Add one sentence here naming them.
   130	  - Author's call, not fact-checked: readers will look for the scaling-relation literature (W = Q² is its instance here) and for the exactly solvable models behind the prediction. I note only that they are absent.
   131	  - "We derive the shape estimates used below directly from (U)" is valuable. Strengthen it into an explicit statement of what, if anything, is imported from [1]–[3].
   132	- **tex 210.** "If their optimal costs without delay are f, g": g was defined 100 lines earlier as μ(1,·). Use F₁, F₂. The same applies in §3.1 and §12.1.
   133	- **tex 215.** Good paragraph. "the unit in (1.5)" is clearer as "the unit Q of (1.5)".
   134	- **tex 218.** This is where the two-pass loop belongs (wording (c)). "This removes the supremum over shorter lengths" is the first mention that a supremum is the defect of Theorem 6.1. The previous paragraph says "initially with a supremum over shorter lengths", so this is acceptable.
   135	- **tex 221–226.** Retain; this is the best paragraph of the outline.
   136	  - Add "for n = k^{20}" (the restriction of §22), so that "the layered strip and parameter range" is not a surprise.
   137	  - The lag is c here and b in Part V. Unify (§5).
   138	- **tex 232–234.** Part III (§§18–21) appears in the outline only as a clause here. Give it two sentences of its own: what is proved (doubling of scales, all-walk bounds, confinement, disjoint crossings, anti-concentration and coalescence) and that it uses only Theorem 14.1.
   139	- **Outline headings vs. TOC groups.** The five TOC groups (`\contentsgroup`) and the six outline paragraphs have different names and boundaries. Align them, and print the group titles as part headings in the body, each with three lines on what is assumed, proved and exported.
   140	
   141	### §2 (tex 236–314; pp. 5–7)
   226	- Summation by parts is used without being named. One word helps.
   227	
   228	### §13 (tex 1627–1806; pp. 37–41)
   229	
   230	- **Thm 13.1 (tex 1631–1638).** Add after the statement: "The proof is completed at the end of this section, after a second pass through Sections 10–12."
   231	- **(13.2), tex 1640–1645.** Problematic as placed.
   232	  - It fixes ρ = 1/10 "henceforth" in the middle of a paragraph.
   233	  - Its upper bound uses (13.1)
… [13379 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:36</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:34:39*

````text
exec
await eval(load("b"))("sed -n '376,518p' audit/fable-v1-report.md; sed -n '140,184p' edit/preview/flatness.tex; sed -n '140,157p' edit/preview/smoothing.tex",3550)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

| Symbol | Meanings that collide | Suggested |
|---|---|---|
| g | μ(1,·); flat cost (tex 210, §3.1, §12.1); an edge (tex 1448) | flat costs F₁, F₂ |
| c / b | lag is c in Parts I–IV, b in §24; b also (U)'s parameter, an exponent (tex 1335), b_L, §30's separation, the Gaussian shift | lag = c throughout; rename the exponent at tex 1335 and §30's parameter |
| κ | gap in tex 1273; κ_{n,t} | gap → δ_μ |
| d | strip distance; displacement ⌊W_L⌋ | distance → dist |
| h | allowance; h(p); hole ratio in §§30–31 | hole ratio → new letter |
| p_* | Prop. 11.2; slope in §14; Lemma 21.3; Prop. 30.1 | subscripted by role |
| P₀ | §7; §14; bands and piece in §26, §30 | rename the later ones |
| K | 𝓡_K; parameter of (13.17); K(l,y); K_i; 𝒦 cone; 𝒦(Y) | K′ in Prop. 13.5 at least |
| α | Hölder exponent vs. (log s)^J/s (tex 1793) | rename the latter |
| γ | Theorem A's exponent; four local uses | keep γ global only |
| ζ | ∇μ(e); exponent in M | rename the exponent |
| T | passage time; change T_r; count in Lemma 31.6; T₀ | Θ_r; N_* |
| w | transverse variable; base in Lemma 31.6 | ϱ |
| τ | weights; tolerance in (27.2) | ϑ |
| B | ball; constant (Lemma 3.5); majorant B(s,t); process B (§23); B_x (two definitions) | rename the constant and the process |
| Q, W | global Q_n, W_n; local Q_r, W_r (§29); majorant unit (§6.2) | subscripts, or displayed local conventions |
| (R) | tag of Thm 22.1 vs. (R_K) | "Theorem 22.1" |

Add a half-page **index of global symbols** (μ, g, 𝔡_t, p, ℓ_t, ζ, R, B, Q_s, W_s, u_s, A(π), h(p), K(l,y), F_{N,q}, U, Δ, κ_{n,t}, 𝓡(φ), 𝔪), each with its defining equation. Add the sentence "all other letters are local to their section."

### Standard deviation → variance (settled edit): sites to change

| tex | Currently | Becomes |
|---|---|---|
| 81 | `\sd` macro | delete after conversion |
| 104 | abstract | wording (a) |
| 130 | (1.1) | wording (b) |
| 199 | "comparable to the standard deviation"; exponent (p−1)/(2p−1) | variance; 2(p−1)/(2p−1) |
| 835 | Cor. 6.4 | Var ≤ C B² |
| 1251 | §9 proof | variance units |
| 1815 | (14.1) | B² ≍ R² ≍ Var T_{n,t} |
| 1828 | remark | Var ≍ n^{2/3} iff 𝔡_t(u) ≍ u² |
| 2215–2217, 2224 | §17 ("standard deviation lower bound") | variance |
| 2405 | Prop. 18.7 | variance |
| 3111 | "standard deviation εQ" | variance ε²Q² |

tex 205 describes other authors' results ("at the standard deviation scale"). Reword it only if "throughout" is meant literally.

### Prose habits

- **Imperative fragments.** Keep the short declaratives; they are the paper's voice. Adopt two rules for proofs: every "Indeed" sentence names the hypothesis it uses, and every proof paragraph ends by stating what has been shown. Worst cases: tex 1263, 1275, 1337, 1344, 1446, 1787, 3199, 3318; p. 80 (Prop. 24.3); p. 107 (Lemma 30.2); p. 116 (31.12).
- **Proof location.** Statements whose proof is deferred (Thm 3.1, Thm 3.3, Thm 6.1, Thm 13.1, Thm 14.1, Thm 22.1) should each carry "The proof 
… [10201 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:39</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:34:46*

````text
exec
await eval(load("b"))("grep -nE '([nN]/Q\\^3|\\{n\\}\\{Q\\^3\\}|Q\\^3/n)' ../../*.tex|cut -c1-195 |head -27; grep -onE '.{0,26}(f:rough|rho|f:shape|f:initial|f:angle|f:power|alpha).{0,39}' edit/preview/flatness.tex|head -47; sha256sum out/planar.tex freeze/v1/planar.tex; git -C /home/scott/FPP-fluctuations status -sb")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

../../directions.tex:159: Q^3/n\asymp \frac{w}{\sigma(B(t,w))}.
../../extended.tex:3769: \frac{A(p,r\lambda)}{n/Q^3}
../../planar.tex:3300: \frac{A(p,r\lambda)}{n/Q^3}
../../response.tex:410: \frac{A(p,r\lambda)}{n/Q^3}
5:\begin{theorem}\label{f:shape}
7:\begin{equation}\label{f:power}
11:dual norm are both~$C^{1,\alpha}$ on the unit circle for some~$\alpha>
14:Set~$\rho=1/10$ in~\eqref{u:R} henceforth. By~\e
14:$\epsilon=1/4$ and~\eqref{f:power}, substitution in~\eqref{u:R} gives
15:\begin{equation}\label{f:rough}
103: (n/r)^\rho R(r,s)=(nv)^\rho R(r,s)^{1-2\rho}\,.
105:ise} bounds it by~$C(nu)^\rho \exp((l-L)(1-2\rho))$.
115:v\le4u$ times~$(u/v)^{1-3\rho}\le1$.
119:\big(\sqrt\eta+\exp(-(1-2\rho)L/2)\big)\,.
121:le C M$ and~$M \exp(-(1-2\rho)L)\to0$, contradicting~\eqref{f:obstru
126:\begin{equation}\label{f:initial}
129:00})$ we have, for some~$\alpha>0$,
131: U_q(l)\le C\exp(-\alpha l)\,.
141:^4/l$. This proves~\eqref{f:initial}. In the second case the factors and s
145:\begin{equation}\label{f:angle}
150:below~$3/2$. Apply~\eqref{f:initial} with~$l=(\gamma/6)\log s$.
161:ast~$s^{9/10}$ use~\eqref{f:angle} with~$\gamma=1/10$, $K>M+2$. Shorter 
167:ose~$J>K+2$, $M>2J$ and~$\alpha=(\log s)^J/s$. Then~$V\alpha^2\le C N/
167:s$, so~$I_v(c_3\alpha)\le C(\log s)/s$. By convexity and non
170:of}[Proof of Theorem~\ref{f:shape}]
171:We have proved~\eqref{f:initial} using only Theorem~\ref{c:main}. Now 
173:(t+v)-g'(t)|\ge c |v|^{1/\alpha}\,.
175:ith~$q=g'(t)$. Decrease~$\alpha$ to at most one. Integration gives~\eq
175:ref{f:power} with~$P=1+1/\alpha$.
177:chart argument for~\eqref{f:angle}. Strict convexity gives a unique maxi
25809666e4ecd82503370d23c3647f77abba34bf46365f1dd12e6b0ef9e2ee26  out/planar.tex
25809666e4ecd82503370d23c3647f77abba34bf46365f1dd12e6b0ef9e2ee26  freeze/v1/planar.tex
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:46</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:34:52*

````text
send_message_to_user_async
{"message":"Fable finished the editorial audit. I checked its most important finding against the definition in Section 23. In (23.14), the second difference should be **multiplied by \\(n/Q^3\\)**. I had divided by that factor. It cancels in the ratio used in (23.15), so the correction leaves that deduction unchanged. I’ll fix the final draft and flag the same error beside the three archived sources that contain it."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:52</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:34:58*

````text
exec
await eval(load("b"))("set -eu; for x in 00 $(cat layout); do cmp src/$x.tex freeze/v1/src/$x.tex; done; cp -p edit/preview/*.tex src/; du -sh src; grep -onE '.{0,58}(j:dual|H_n\\(|A\\(p|n/Q\\^3|dyadic|w=Q).{0,64}' ../../response.tex|tail -19; sed -n '1,30p' src/flatness.tex; head -23 src/smoothing.tex; grep -oE '.{0,22}(j:dual|j:dyadic|f:allC|f:angle|j:log).{0,54}' freeze/v1/planar.aux")
await eval(load("v2baseScripts"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

688K	src
265:val of length~$s\ge1$ by~$C\sqrt{s}$, by summing over the dyadic grids as in~\cite[Section~3]{prof}.
401: A(p,\lambda)=
410: \frac{A(p,r\lambda)}{n/Q^3}
416: \left|\log\frac{A(p,r\lambda)}{A(p,\lambda)}\right|
422: |A(p,\lambda)-A_0(p)|\le C\lambda^{b_0},\qquad
\section{How flat can the shape be?}\label{f:flat}

If the derivative is nearly constant on an interval and rises quickly just outside, Theorem~\ref{u:upper} gives small fluctuations at the extreme slopes. By joining two such chords we would get too much concentration throughout the interval for Proposition~\ref{p:small}.

\begin{theorem}\label{f:shape}
Under~\eqref{U}, for some~$2\le P<\infty$ and~$c>0$,
\begin{equation}\label{f:power}
 g(t+v)-g(t)-g'(t)v\ge c|v|^P
 \qquad(|t|\le1,\ |v|\le1)\,.
\end{equation}
In particular the unit ball of~$\mu$ is strictly convex, and~$\mu$ and its dual norm are both~$C^{1,\alpha}$ on the unit circle for some~$\alpha>0$.
\end{theorem}

Set~$\rho=1/10$ in~\eqref{u:R} henceforth. By~\eqref{u:smoothness} with~$\epsilon=1/4$ and~\eqref{f:power}, substitution in~\eqref{u:R} gives
\begin{equation}\label{f:rough}
 c n^{1/6}\le R(n,t)\le \Rbar(n,t)\le C n^{1/2-\xi}\,,
 \qquad \xi=\frac1{4P-2}\,,\quad |t|\le1\,.
\end{equation}
The comparison extends to bounded slopes by~\eqref{u:change} and symmetry.

\subsection{Using only the extreme slopes}\label{f:extremes}

Suppose~$n^{c_0}\le w\le C_0 n$, with~$c_0>0$ fixed. For a bounded slope~$t$ take
\begin{equation}\label{f:interval}
 t_\pm=t\pm\frac{w}{2n}\,,\qquad p=g'(t)\,,\qquad
 |p|\le\mv-2\kappa\,,\qquad
 \max_\pm |g'(t_\pm)-p|\le(\log n)^{-40}\,.
\end{equation}
Set
\begin{equation}\label{f:H}
\section{Brownian boundary data and the second derivative}\label{j:sec}

A strip of length~$n$ produces random costs to a joining column. Independently, the remaining strip produces a price as a function of height there. When that price is Brownian, changing the tilt shifts a single Gaussian variable. This makes the expectation smooth even for discrete weights.

On~$\mathcal G_W=W^{-1}\Z$ define
\begin{equation}\label{j:cost}
 \mathcal K(Y)=\frac{D_n(0,z)-n\psi(p)-p z}{Q}\,,\qquad z=\nearest{nt}+WY\,.
\end{equation}
For an independent continuous process~$B$ with~$B(0)=0$ put
\begin{align}
 J_R(x,B)&=-\E\Big[\min_{Y\in\mathcal G_W,\ |Y|\le R}
           \big\{\mathcal K(Y)-xY+B(Y)\big\}\Big]\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
 \mathcal H_n(x)&=\frac nQ\left(\psi(p)-\psi(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
\end{align}
Write~$J(x,B)=J_\infty(x,B)$. The function~$\mathcal H_n$ is convex, with value and derivative zero at zero. We use both the deterministic length~$N$ and the length averaged uniformly over~\eqref{h:long}. For the process
\begin{equation}\label{j:profile}
 B_q(Y)=Q^{-1}\big(F_{N,q}(WY)-F_{N,q}(0)\big)
\end{equation}
use an independent strip, interpolating linearly between heights.

\begin{lemma}\label{j:loc}
Let~$B=B_q$ or~$B=\sigma\Bw
… [632 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:34:58</summary>

````text
<current_time_reminder>It is 2026-12-13 13:34:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:35:05*

````text
exec
await eval(load("b"))("sed -n '48,78p' src/rate.tex; sed -n '39,140p' src/smoothing.tex; sed -n '396,418p' ../../response.tex; grep -onE '.{0,30}\\\\mathcal [HPI]_n.{0,60}' ../../response.tex | tail -10",2860)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

We give the change of law separately, since we will use it with a finer path estimate in a later part of the proof. Let~$z$ be a nearest lattice point to~$nv$. Fix~$c_2>0$ small enough that with probability at least~$1/2$ there is a path from~$0$ to~$z$ of cost at most~$\mu(z)+n^{3/5}$, length at most~$C_0 n$ and with at least~$c_2 n$ heavy edges. This holds for~$C_0$ and~$n$ large by~\eqref{b:length}, Proposition~\ref{b:ordinary} and Lemma~\ref{b:strict}, using also the passage time estimates in the increased law.

\begin{lemma}\label{r:tilt}
Suppose a deterministic set of at most~$V$ edges contains such a path with probability at least~$\exp(-H)$. For~$C n^{-2/5}\le\alpha\le1$,
\begin{equation}\label{r:tiltbd}
 I_v(c_3\alpha)\le C\frac{1+H+V\alpha^2}{n}\,.
\end{equation}
Here~$c_3>0$ depends only on~$c_2$ and the law.
\end{lemma}

\begin{proof}
Independently on the set replace each weight with probability~$\alpha$ by its minimum with a fresh sample. Given the old field on the stated event, select a witnessing path. On its heavy edges count replacements with sample at most~$(v_*+\Tmin)/2$. With probability at least~$1/2$ this saves~$c_4\alpha n\ge2n^{3/5}$. The density~$f$ of the minimum relative to~$\nu$ satisfies~$0\le f\le2$, so the product of the new densities~$1+\alpha(f-1)$ has second moment at most~$\exp(V\alpha^2)$. Cauchy--Schwarz gives
\begin{equation*}
 \PP(T(0,z)\le\mu(z)-c_4\alpha n/2)\ge\tfrac14\exp(-2H-V\alpha^2)\,.
\end{equation*}
Concatenate~$k$ translates for~$k$ divisible by~$D$, correcting the displacement by~$k(nv-z)$ at cost~$O(k)$ with probability tending to one. Use positive association and let~$k\to\infty$.
\end{proof}

\begin{proof}[Proof of Proposition~\ref{r:initial}]
Take~$n=s^4$ and~$\eta=(\log s)^{-1/5}$. By Lemma~\ref{r:cover} one scale carries probability at least~$c_1/\log n$. At that scale a fixed member contains a path as in Lemma~\ref{r:tilt} with
\begin{equation*}
 H\le C(n/l)\log\log s\,,\qquad V\le C n\eta l\,.
\end{equation*}
Choose~$\alpha=(\log s)^{1/10}/l$. Then~$V\alpha^2\le C n/l$, and~$l\le s^{4/5}$ implies both~$\alpha\gg n^{-2/5}$ and~$c_3\alpha\ge2/s$. By convexity and nonnegativity every secant slope on~$[0,1/s]$ is bounded by
\begin{equation*}
 \frac{I_v(c_3\alpha)}{c_3\alpha-1/s}
 \le C\frac{\log\log s}{(\log s)^{1/10}}\le(\log s)^{-1/20}
\end{equation*}
for all sufficiently large~$s$. This is~\eqref{r:flat}.
\end{proof}


\subsection{The cost at one joining column}

Put~$m_s(q)=\E[F_{s,q}(0)]$ at deterministic lengths. By~\eqref{g:flat},
\begin{equation}\label{j:mean}
 |m_s(q)-s \psi(q)|\le C Q_s(t_q)\,.
\end{equation}

\begin{lemma}\label{j:join}
For a length~$n$ strip followed by an independent length~$N$ strip, put
\begin{equation*}
 V_N^*=\min_z\big\{D_n(0,z)-q z+F_{N,q}(z)\big\}\,.
\end{equation*}
At every such deterministic~$N$,
\begin{equation}\label{j:single}
 m_{n+N}(q)\le \E[V_N^*]\le m_{n+N}(q)+ C n^{1/16}\,.
\end{equation}
\end{lemma
… [7147 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:35:05</summary>

````text
<current_time_reminder>It is 2026-12-13 13:35:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:35:18*

````text
exec
const S=String.raw,M=eval(load('multiEdit'))
await M("smoothing",[
 [S`\frac{2\psi(p)-\psi(p-\lambda)-\psi(p+\lambda)}{\lambda^2}\,,\qquad
 p=g'(t)\,,\quad |t|\le1\,.`,S`\frac{2\psi(p)-\psi(p-\lambda)-\psi(p+\lambda)}{\lambda^2}\,.`],
 [S`At that same length and for every~$1\le r\le2$, Taylor expansion gives`, S`Keep this length fixed for~$1\le r\le2$. The linear term in~\eqref{j:dual} drops out of the second difference. Since~$rw/Q=r\lambda$, we obtain from~\eqref{j:error} and Taylor's formula`],
 [S`\frac{a_{r\lambda}(p)}{n/Q^3}`,S`\frac{n}{Q^3}\,a_{r\lambda}(p)`],
 [S`The approximants have Lipschitz constant at most~$C\lambda^{-2}$`,S`The map~$p\mapsto a_\lambda(p)$ has Lipschitz constant at most~$C\lambda^{-2}$`],
 [S`For an independent continuous process~$B$ with~$B(0)=0$ put`,S`For a continuous process~$B$ independent of the strip, with~$B(0)=0$, put, whenever the minimum is attained and integrable,`],
 [S`V_N^*=\min_z`,S`V_N^*=\min_{z\in\Z}`],
 [S`D_R(x)`,S`M_R(x)`, -1],
 [S`multiplies~$D_R$`,S`multiplies~$M_R$`]
])
await eval(load("b"))("grep -nE 'label\\{f:|eqref\\{f:rough\\}|q,|U_q\\(' src/flatness.tex|cut -c1-172; grep -onE '.{0,26}\\\\HS.{0,53}' ../../response.tex | head -10; grep -onE '.{0,25}\\\\alpha.{0,40}' ../../power.tex|tail -11")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


1:\section{How flat can the shape be?}\label{f:flat}
5:\begin{theorem}\label{f:shape}
7:\begin{equation}\label{f:power}
15:\begin{equation}\label{f:rough}
21:\subsection{Using only the extreme slopes}\label{f:extremes}
24:\begin{equation}\label{f:interval}
30:\begin{equation}\label{f:H}
35:\begin{lemma}\label{f:obst}
37:\begin{equation}\label{f:obstruction}
45:\begin{equation}\label{f:two}
54:\subsection{Intervals cut out by the derivative}\label{f:widths}
57:\begin{equation}\label{f:West}
60: U_q(l)&=t_+(l)-t_-(l)\,,\qquad
61: V_q(l)=\sup_{l_0\le j\le l}\exp(j-l) U_q(j)\,.
65:\begin{equation}\label{f:widthbd}
66: c \exp(-4l)\le U_q(l)\le C\,.
69:\begin{lemma}\label{f:shrink}
71:\begin{equation}\label{f:shrinkbd}
72: U_q(l)\le (1-\epsilon/M(l))V_q(l-L(l))
82:Write~$L=L(l)$, $M=M(l)$ and~$u=U_q(l)$. Suppose~\eqref{f:shrinkbd} fails at arbitrarily large~$l$, with~$\epsilon\in(0,1/10)$ to be chosen. Then for~$\eta=2\epsilon/M$,
83:\begin{equation}\label{f:early}
84: U_q(l-L)-u\le\eta u\,,\qquad
85: U_q(j)\le 2\exp(l-L-j) u\quad (l_0\le j\le l-L)\,.
88:\begin{equation}\label{f:rise}
91:Indeed the derivative on the outward side changes by at least~$\exp(-l+L)-\exp(-l)$ within distance~$\eta u$. Integrate the remaining part, using nonnegativity of the ta
94:\begin{equation}\label{f:select}
101:\begin{equation}\label{f:rv}
111:Then~$j\le l-L$ and~$2U_q(j)\le v$ by~\eqref{f:early}. Thus
118:\begin{equation}\label{f:smallB}
124:\begin{corollary}\label{f:firstwidth}
126:\begin{equation}\label{f:initial}
127: U_q(l)\le C\exp\big(-c(\log l)^3\big)\,.
130:\begin{equation}\label{f:finalW}
131: U_q(l)\le C\exp(-\alpha l)\,.
138: V_q(l+1)\le\max(\exp(-1)V_q(l),U_q(l))
145:\begin{equation}\label{f:angle}
152:\subsection{Improving the estimate for contacts}\label{f:rate}
154:\begin{proposition}\label{f:allC}
35:\newcommand{\HS}{\mathsf H}
344: \HS(x)=\frac nQ\big(h(p)-h(p+x/Q)-tx/Q\big).
350: \left|\HS(x)-J(x,\sqrt{2\kappa}\,\Bw)\right|\le C n^{-\chi},
357:First compare~$\HS$ with~$J(x,B_q)$. Write~$m_s(q)=\E F_{s,q}(0)$ at a 
372: |\HS(x)-J(x,B_q)|\le C(n^{-\zeta/2}+n^{-1/8}).
383:At~$x=0$, $\HS(0)=0$ and
411: &=\frac{\HS(2\iota r w)-2\HS(\iota r w)+\HS(0)}{(r w)^2}\\
414:The arguments of~$\HS$ are all in~\eqref{window}. In particular
702:0>K+4$, $M>2J_0+2$, and~$\alpha=(\log s)^{J_0}/s$. On the specified set
702: edge, with probability~$\alpha$ replace its weight by the minimum of i
702: path saves at least~$c_2\alpha N$, by independent trials on its heavy 
702:ive to the old law is~$1+\alpha(f-1)$ with~$0\le f\le2$ and~$\int f\,\d
704: \exp\big(CNs\alpha^2/(\log s)^M\big)\le \exp(CN/s).
708:P\big(T(0,z)\le\mu(z)-c_3\alpha N\big)
713: I_v(c_4\alpha)\le C(\log s)/s .
746:quivalently, for some~$0<\alpha\le1$ and all sufficiently small~$\delta
748:-1}(q-\delta)\le C\delta^\alpha
751:+v)-g'(t)|\ge c_1 |v|^{1/\alpha}$ for~$|v|\le1$, using compactness for 
751:\eqref{ineq} with~$P=1+1/\alpha$.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:35:18</summary>

````text
<current_time_reminder>It is 2026-12-13 13:35:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:35:41*

````text
exec
const S=String.raw,M=eval(load('multiEdit')), L=eval(load("onelines"))
await L("flatness",[
 ["Set~$\\rho=1/10$", S`We fix~$\rho=1/10$ in~\eqref{u:R} for the rest of the paper. We prove Theorem~\ref{f:shape} at the end of this section. The first choice of~$m$ in Section~\ref{s:m} will give a weaker bound on the variation of~$g'$. This suffices to improve the contact estimate and allows the second choice of~$m$.`,6],
 ["Take~$N=s^5$", s=>s.replace("Take~",S`Fix the target exponent~$K>0$ in~\eqref{r:flat}. Choose~$J>K+2$, $M>2J$ and~$K'>M+2$, in that order. Take~`)],
 ["Cut at first distance~",S`Cut the geodesic when it first reaches distance~$s$ from the previous cut, up to rounding. Each nonfinal piece stays within~$s/(\log s)^M$ of its chord. Indeed, at any intermediate vertex the triangle excess in~$\mu$ is at most~$3s^{3/4}$. It is the sum of the two nonnegative excesses over the supporting form of the chord. For a displacement from the first cut of length at least~$s^{9/10}$, its excess per unit length is therefore at most~$3s^{-3/20}\le s^{-1/10}$. By~\eqref{f:angle} with exponents~$1/10$ and~$K'$, its direction differs from the chord direction by at most~$(\log s)^{-K'}$. The first exit rule bounds its length by~$s+1$, so it is in the asserted tube. Shorter displacements already lie in the tube.`],
 ["since the~$O(s^2)$",S`since the~$O(s^2)$ edges for the last piece are absorbed. Use Lemma~\ref{r:tilt} with replacement probability~$\varepsilon_s=(\log s)^J/s$. We have~$V\varepsilon_s^2\le C N/s$, hence~$I_v(c_3\varepsilon_s)\le C(\log s)/s$. As in the proof of Proposition~\ref{r:initial}, every secant on~$[0,1/s]$ has slope at most~$C(\log s)^{1-J}$. This proves~\eqref{r:flat}. Proposition~\ref{d:imp} gives the second assertion.`],
 ["From now on every bounded",S`\paragraph{Consequences for the scales.}
Substitution in~\eqref{u:R} now gives
\begin{equation}\label{f:rough}
 c n^{1/6}\le R(n,t)\le \Rbar(n,t)\le C n^{1/2-\xi}\,,
 \qquad \xi=\frac1{4P-2}\,,\quad |t|\le1\,.
\end{equation}
The lower bound uses only~\eqref{u:smoothness} with~$\epsilon=1/4$. The upper bound uses~\eqref{f:power}. Both extend to bounded slopes by~\eqref{u:change} and symmetry. By strict convexity, on each such interval~$|g'|\le\mv-\kappa$ for some~$\kappa>0$. Thus~\eqref{s:stripbd} is available throughout the interval.`]
])
await eval(load("b"))("head -22 src/flatness.tex; grep -onE '.{0,30}\\\\(gamma|rho|alpha|exp).{0,36}' src/flatness.tex|tail -12; grep -nE 'label\\{(d:mean|r:flat|d:imp|r:initial|u:smoothness)' src/*.tex|cut -c1-105; grep -nE '(response|extended|planar|check|audit)' /home/scott/FPP-fluctuations/research/README.md|head -14|cut -c1-230")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\section{How flat can the shape be?}\label{f:flat}

If the derivative is nearly constant on an interval and rises quickly just outside, Theorem~\ref{u:upper} gives small fluctuations at the extreme slopes. By joining two such chords we would get too much concentration throughout the interval for Proposition~\ref{p:small}.

\begin{theorem}\label{f:shape}
Under~\eqref{U}, for some~$2\le P<\infty$ and~$c>0$,
\begin{equation}\label{f:power}
 g(t+v)-g(t)-g'(t)v\ge c|v|^P
 \qquad(|t|\le1,\ |v|\le1)\,.
\end{equation}
In particular the unit ball of~$\mu$ is strictly convex, and~$\mu$ and its dual norm are both~$C^{1,\alpha}$ on the unit circle for some~$\alpha>0$.
\end{theorem}

We fix~$\rho=1/10$ in~\eqref{u:R} for the rest of the paper. We prove Theorem~\ref{f:shape} at the end of this section. The first choice of~$m$ in Section~\ref{s:m} will give a weaker bound on the variation of~$g'$. This suffices to improve the contact estimate and allows the second choice of~$m$.

\subsection{Using only the extreme slopes}\label{f:extremes}

Suppose~$n^{c_0}\le w\le C_0 n$, with~$c_0>0$ fixed. For a bounded slope~$t$ take
\begin{equation}\label{f:interval}
 t_\pm=t\pm\frac{w}{2n}\,,\qquad p=g'(t)\,,\qquad
 |p|\le\mv-2\kappa\,,\qquad
 \max_\pm |g'(t_\pm)-p|\le(\log n)^{-40}\,.
124:ts_{200})$ we have, for some~$\alpha>0$,
126: U_q(l)\le C\exp(-\alpha l)\,.
133: V_q(l+1)\le\max(\exp(-1)V_q(l),U_q(l))
139:attice symmetries. For fixed~$\gamma,K>0$ and unit vectors~$e,e'$, for l
141:mu(e)-\zeta(e')\cdot e\le s^{-\gamma}
145: gives supports within~$C s^{-\gamma/5}$. By strict convexity~$\zeta$ on
145:ly~\eqref{f:initial} with~$l=(\gamma/6)\log s$.
158:e~$O(N/s)$ cuts have at most~$\exp(C (N/s)\log s)$ lists by specifying
168: |g'(t+v)-g'(t)|\ge c |v|^{1/\alpha}\,.
170:e derivative difference take~$\exp(-l)$ equal to it in~\eqref{f:West} 
170:with~$q=g'(t)$. Decrease~$\alpha$ to at most one. Integration gives~
170:\eqref{f:power} with~$P=1+1/\alpha$.
src/change.tex:3:\begin{proposition}\label{d:imp}
src/doubling.tex:37:\begin{equation}\label{d:mean0}
src/doubling.tex:168:\begin{equation}\label{d:mean}
src/firstsmooth.tex:11:\begin{equation}\label{u:smoothness}
src/rate.tex:18:\begin{equation}\label{r:flat}\tag{$\mathsf I_K$}
src/rate.tex:23:\begin{proposition}\label{r:initial}
3:**43 drafts and 9 earlier versions.** Last receipt check 2026-12-13 at 13:08:44 UTC. Individual Bitcoin proofs have been checked for 52 of 52 PDFs.
7:- For the planar scalar upper bound begin with [growth.pdf](archive/20261213T021053Z/growth.pdf). The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this a
8:- For the square lattice begin with [planar.pdf](archive/20261213T124127Z/planar.pdf) or its [planar.tex](archive/20261213T124127Z/planar.tex) source. This paper presents the proposed proof of one-third fluctuations and positive
26:- [planar](archive/20261213T124127Z/planar
… [1910 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:35:41</summary>

````text
<current_time_reminder>It is 2026-12-13 13:35:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:35:47*

````text
exec
text([load("registrysync"),load('ffpush'),load('ffile')])
await eval(load("ep"))("grep -nE '(GUIDE|README|register|AUDIT|correc|response|planar|extended|growth)' checks/registry.py |head -44; grep -onE '.{0,46}(\\{A\\(p,r\\\\lambda\\)|\\{n/Q\\^3\\}|\\{n\\}.*Q\\^3).{0,36}' /home/scott/FPP-fluctuations/research/archive/*/*.tex | head -10; head -23 /home/scott/FPP-fluctuations/research/GUIDE.md",1400)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}","async(file,data,how='>')=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load(\"ff\"))(\"cat \"+how+\" research/\"+file+\" <<'__DATA_END__'\\n\"+data.trimEnd().replaceAll(\"§\",\"`\")+\"\\n__DATA_END__\")}"]
12: ('growth','Two sources and the fluctuation scale. Upper bound under Assumption A in dimension two. The version pinned for Lean is v2.'),
17: ('planar',"Fluctuations and curvature in planar first-passage percolation. The first complete short draft, with the hypotheses and theorem on page 1."),
29: ('response',"A sufficient two-group estimate for positive Hölder continuous curvature and the one-third scale."),
33: ('marks',"Localize the two-group response and reduce it to comparison with the first common cut."),
37: ('extended',"201-page working copy of the lattice manuscript, including the additional results in Sections 32–43. Saved for discussion."),
165:out(f"- For the planar scalar upper bound begin with {ref('growth')}. The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2]({next(e['tex'] for e in groups['growth'] if e['version']==2)}).")
166:out(f"- For the square lattice begin with {ref('planar')} or its {ref('planar','tex')} source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.")
167:out('- See the [self-review of Exchange and its inputs](AUDIT.md) and the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digests, receipt batches and Bitcoin headers.')
198:out('```sh\nots verify '+next(e['pdf'] for e in groups['growth'] if e['version']==2)+'.ots\n```\n')
200:wri
… [4192 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:35:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:35:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:35:53*

````text
exec
await eval(load("ff"))("grep -nF 'n/Q^3' paper/lattice/*.tex 2>/dev/null |head; grep -onE '(\\(23\\.14\\)|Q.3|[Rr]esponse)' research/AUDIT.md|head; head -14 research/README.md; tail -7 research/GUIDE.md; grep -nE 'f:angle|K>M\\+2|J>K\\+2' research/archive/20261213T115242Z/extended.tex|head -4|cut -c1-202")
await eval(load("ep"))("sed -n '139,177p;197,215p' checks/registry.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

33:Response
35:response
# Planar first-passage percolation research

**43 drafts and 9 earlier versions.** Last receipt check 2026-12-13 at 13:08:44 UTC. Individual Bitcoin proofs have been checked for 52 of 52 PDFs.

These are proposed proofs and working notes. Paper hashes establish version identity. A timestamp gives evidence of prior existence. Mathematical review and Lean verification are separate questions.

- For the planar scalar upper bound begin with [growth.pdf](archive/20261213T021053Z/growth.pdf). The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2](archive/20261213T021053Z/growth.tex).
- For the square lattice begin with [planar.pdf](archive/20261213T124127Z/planar.pdf) or its [planar.tex](archive/20261213T124127Z/planar.tex) source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.
- See the [self-review of Exchange and its inputs](AUDIT.md) and the [reading guide](GUIDE.md) for hypotheses, dependencies, and cautions. The [machine-readable index](index.json) contains both TeX and PDF digests, receipt batches and Bitcoin headers.
- See [Bitcoin timestamps](#bitcoin-timestamps) and [verification](#verification) below. Each row links to one archived PDF, its matching TeX file, and its individual receipt. Batch IDs give the UTC submission times in the timestamp table.

## Planar isotropic scalar metric

- [growth](archive/20261213T021053Z/growth.pdf) — Two sources and the fluctuation scale. Upper bound under Assumption A in dimension two. The version pinned for Lean is v2.
The intermediate typesetting job used a temporary output name subsequently reused for a partial build. This copy recompiles the saved source with the same section selection. The component digests match the earlier build record apart from the final Brownian section, edited after the first rendering. The source starts with the theorem statements, without a title page or a contents page. The timestamp identifies the archived files linked here.

## Fluctuations and curvature in planar first-passage percolation

[Planar v1](archive/20261213T124127Z/planar.pdf) and its [TeX source](archive/20261213T124127Z/planar.tex) give the 117-page first draft. Page 1 states the hypothesis on the edge law and the main theorem. The introduction explains how a second difference of the time constant measures the cost of a transverse displacement and how two groups of sources enter the proof. The final sections develop the exchange argument for the Brownian comparison. All 12 figures are in the TeX source.

This is the manuscript version of the argument. The earlier [self-review](AUDIT.md) covers the predecessor papers through Exchange. The formalization u
… [5527 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:35:53</summary>

````text
<current_time_reminder>It is 2026-12-13 13:35:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:35:58*

````text
exec
await eval(load("ff"))("sed -n '2132p;3760,3775p' research/archive/20261213T115242Z/extended.tex; git ls-files 'paper/lattice*'|head -16; grep -onE '.*(angle|K>M).{0,95}' research/archive/20261213T115242Z/extended.tex|grep '^213'|cut -c1-750")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Cut the geodesic successively at first distance~$s$ from the previous cut up to rounding, retaining the last possibly shorter piece. Every nonfinal piece stays within distance~$s/(\log s)^M$ of its chord, for any fixed~$M>0$ and all sufficiently large~$s$. Indeed at any intermediate vertex the triangle of displacements has norm excess at most~$3s^{3/4}$. Subtract the supporting plane of the full chord. For the first displacement of length at least~$s^{9/10}$ the hypothesis of~\eqref{f:angle} holds with~$\gamma=1/10$, and we can take the exponent there larger than~$M+2$. Shorter displacements already satisfy the claim. The first-exit property ensures the projection along the chord is no farther than the far endpoint up to rounding.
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
2132:Cut the geodesic successively at first distance~$s$ from the previous cut up to rounding, retaining the last possibly shorter piece. Every nonfinal piece stays within distance~$s/(\log s)^M$ of its chord, for any fixed~$M>0$ and all sufficiently large~$s$. Indeed at any intermediate vertex the triangle of displacements has norm excess at most~$3s^{3/4}$. Subtract the supporting plane of the full chord. For the first displacement of length at least~$s^{9/10}$ the hypothesis of~\eqref{f:angle} holds with~$\gamma=1/10$, and we can take the exponent there larger than~$M+2$. Shorter displ

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:35:58</summary>

````text
<current_time_reminder>It is 2026-12-13 13:35:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:11*

````text
exec
store('gpath','/home/scott/FPP-fluctuations/research/GUIDE.md')
store('guideEdit',`async trans=>{let src=await eval(load('br'))(load('gpath')),t=trans(src);if(t===src||!t.startsWith('# Reading guide'))throw Error("guide");await eval(load("ffile"))("GUIDE.md",t)}`)
let s=String.raw`* In [Planar v1, (23.14)](archive/20261213T124127Z/planar.tex#L3300), [Extended v1](archive/20261213T115242Z/extended.tex#L3769) and [Response v1](archive/20261213T055914Z/response.tex#L410), the left side should read $(n/Q^3) A(p,r\lambda)$. The rescaled function has prefactor $n/Q$, and the second difference at step $rw$ contributes $(r\lambda)^2/(rw)^2=1/Q^2$ since $w=Q\lambda$. At fixed $n$, the same factor cancels between $r$ and $1$ in the following logarithmic ratio.
* In [Planar v1, proof of Proposition 13.5](archive/20261213T124127Z/planar.tex#L1787), distinguish the target logarithmic exponent $K$ from the exponent $K'$ available in (13.17). Fix $K$, then take $J>K+2$, $M>2J$ and $K'>M+2$. Use $K'$ in the angular estimate and $K$ in the conclusion on the rate function.`
await eval(load("guideEdit"))(t=>t.replace('The following corrections concern the proof text.\n','The following corrections concern the proof text.\n\n'+s+"\n").replace('the rate function.\n\n* In [Portal','the rate function.\n* In [Portal'))
await eval(load("epedit"))("checks/registry.py",t=>t.replace(`out('- See the [self-review`, `out('- **[Corrections to archived versions](GUIDE.md#corrections-to-the-archived-lattice-drafts)** include the factor in (23.14) of Planar v1, the corresponding displays in Extended v1 and Response v1, and the parameter choices in Proposition 13.5 of Planar v1.')\nout('- See the [self-review`))
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:



52 versions, 21 batches, 52 direct confirmations
52 PDF and TeX pairs checked. 52 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
52 PDF and TeX pairs checked. 52 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:12</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:16*

````text
exec
await eval(load("ff"))("git diff --stat -- research/ && sed -n '11,17p' research/GUIDE.md");await eval(load('ffpush'))("Correct the second difference factor and clarify the order of exponents for archived drafts")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.6 seconds
Output:

 research/GUIDE.md  | 6 ++++--
 research/README.md | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)
### Corrections to the archived lattice drafts

The archive preserves the originally stamped files. The following corrections concern the proof text.

* In [Planar v1, (23.14)](archive/20261213T124127Z/planar.tex#L3300), [Extended v1](archive/20261213T115242Z/extended.tex#L3769) and [Response v1](archive/20261213T055914Z/response.tex#L410), the left side should read $(n/Q^3) A(p,r\lambda)$. The rescaled function has prefactor $n/Q$, and the second difference at step $rw$ contributes $(r\lambda)^2/(rw)^2=1/Q^2$ since $w=Q\lambda$. At fixed $n$, the same factor cancels between $r$ and $1$ in the following logarithmic ratio.
* In [Planar v1, proof of Proposition 13.5](archive/20261213T124127Z/planar.tex#L1787), distinguish the target logarithmic exponent $K$ from the exponent $K'$ available in (13.17). Fix $K$, then take $J>K+2$, $M>2J$ and $K'>M+2$. Use $K'$ in the angular estimate and $K$ in the conclusion on the rate function.
* In [Portal v1, Lemma 2.2](archive/20261213T062625Z/portal.tex#L150), the stopping argument first gives $|P(z)|\le j(D_1+1)W_s$ for the **displacement** $z$ of the path. A single piece can visit both sides of its starting height. First use the cost inequality with displacement for simple paths and extend it to walks by loop erasure. Split a walk at the two visits realizing its transverse extremes, in traversal order. Apply the displacement estimate to the middle piece and the uniform lower bound to the two outer pieces. This gives the stated range estimate on the same event, with $3C$ in place of $C$.

 research/GUIDE.md  | 6 ++++--
 research/README.md | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   9c90143..701e49d  HEAD -> main
701e49dfd9978c1d25f429aad1a484069e1e8a31
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:19</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:24*

````text
exec
await eval(load("ff"))("git show --format= --unified=0 701e49d -- research/GUIDE.md|grep -E '^[+-][^+*-]' | head -4")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange §7.1 give order-one standard deviation there. The proposed argument leaves out equality at the oriented threshold.
+The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange `7.1 give order-one standard deviation there. The proposed argument leaves out equality at the oriented threshold.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:24</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:28*

````text
exec
await eval(load("ff"))("git show --format= --unified=0 701e49d -- research/GUIDE.md|grep '^-' |grep -v -- '---'; grep -nE '\\x60|`[0-9]' research/GUIDE.md|cut -c1-195")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange §7.1 give order-one standard deviation there. The proposed argument leaves out equality at the oriented threshold.
-* In [Ties v1, §2, passage-time estimates, item 3](archive/20261213T052836Z/ties.tex#L141), take integer strip lengths $s\ge 2$. At length one, deleting the vertical edges on both faces leaves only horizontal bonds. The applications use large strips.
9:The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known 
18:* In [Ties v1, `2, passage-time estimates, item 3](archive/20261213T052836Z/ties.tex#L141), take integer strip lengths $s\ge 2$. At length one, deleting the vertical edges on both faces leaves

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:28</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:34*

````text
exec
store("ffileRaw",load("ffile").replace('.replaceAll("§","`")',''))
store('guideEdit',load('guideEdit').replace('load("ffile")','load("ffileRaw")'))
await eval(load('guideEdit'))(s=>s.replace('Exchange `7.1','Exchange Section 7.1').replace('Ties v1, `2','Ties v1, Section 2').replace('order-one standard deviation','order-one variance').replace('This is the manuscript version of the argument.','For revisions to the argument as printed, see the [corrections to the archived lattice drafts](#corrections-to-the-archived-lattice-drafts).'))
await eval(load("ffpush"))("Link the first planar manuscript to its corrections and restore two section references")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


 research/GUIDE.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   701e49d..80192e7  HEAD -> main
80192e78216de7a6bb4c8ae950ad7abd2ad1f087
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:37</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:37 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:36:42 UTC

The [corrections are on `main`](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/GUIDE.md#corrections-to-the-archived-lattice-drafts). I also separated the two exponents both called \(K\) in Proposition 13.5. The proof now states the order of choices explicitly. Next I’ll revise the introduction to show how the argument reaches the one-third exponent without assuming curvature.

*Tool call — 2026-12-13 13:36:47*

````text
exec
text(['bookcitationPDF2','v1bibverify','v1np','bookhistory2','bookhistory3','bookcit','websearch'].map(n=>[n,typeof load(n),String(load(n)).slice(0,100)]))
await eval(load("b"))("grep -nE '\\\\cite' src/{road,basic,negative,crossings,stability}.tex|cut -c1-300; grep -onE '\\\\contentsgroup\\{.*' $(sed -e 's@^@src/@' -e 's@$@.tex@' layout); grep -nE '(arXiv|Preprint|December|2026|Date)' ../../../checks/Curvature.txt|head; head -25 ../references/geodesics.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[["bookcitationPDF2","string","Shape fluctuations are different in different directions (https://arxiv.org/pdf/math/0512537)\ncite"],["v1bibverify","string","[2609.02064] Coalescence and fluctuations of O'Connell$\\unicode{x2013}$Yor polymers via the free-ene"],["v1np","string","Divergence of Shape Fluctuations in Two Dimensions (https://sites.math.duke.edu/~rtd/FPP/Newman_Piza"],["bookhistory2","string","[1306.1197] Sublinear variance in first-passage percolation for general distributions (https://arxiv"],["bookhistory3","string","AI-generated mathematics · Ahmed Bou-Rabee (https://nitromannitol.github.io/ai-mathematics.html)\nci"],["bookcit","string","GitHub - nitromannitol/FPP-variance · GitHub (https://github.com/nitromannitol/FPP-variance)\ncitet"],["websearch","string","async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_"]]
src/road.tex:57:The atom condition matters even for bounded, strictly positive weights. Let~$\nu$ give probability~$p\in(\vec p_c,1)$ to one and~$1-p$ to two. The limit shape then has a flat edge, and the variance in the diagonal direction stays bounded (see Zhang~\cite[(1.11)]{zhang}). Under~\eqref
src/road.tex:60:For background on the predicted exponent~$1/3$ see Auffinger, Damron and Hanson~\cite[Chapter~3]{ADH}. Under~\eqref{U}, classical bounds on the variance are~$c\log n$ from below by Newman and Piza~\cite[Theorem~2]{NP} and~$Cn/\log n$ from above by Damron, Hanson and Sosoe~\cite{DHS}.
src/basic.tex:5:A path is simple. A walk can repeat edges and pays for each traversal. Write~$\#\pi,T(\pi)$ for length and cost. By Kesten's length bound~\cite[Proposition~5.8]{K86}, see also~\cite[p.~77]{ADH},
src/basic.tex:33:For the mean use the planar fact that every continuous curve~$\eta$ from~$0$ to~$2z$ has a chord of displacement~$z$. Indeed~$\eta(t)-\eta(s)-z$ on the boundary of~$0\le s\le t\le1$ traces an arc from~$-z$ to~$z$, its negative and a point. If nonvanishing it winds an odd number of t
src/basic.tex:51:Test the walk in the increased weights. Conversely, apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\cite[Definition~
src/basic.tex:56:We use positive association for increasing or for decreasing events, and the van den Berg--Kesten inequality~\cite{BK} for disjoint occurrence. In particular the probability of realizing a list of upper bounds on costs by walks with disjoint edge sets is at most the product of the i
src/crossings.tex:16:At~$Q_s\asymp s^{1/3}$ the total cost scale is~$k^{5/3}s^{1/3}$. For related bounds on disjoint upright paths in last-passage percolation see Basu, Ganguly, Hammond and Hegde~\cite{BGHH}. We will use the theorem before knowing the exponent.
src/stability.tex:27:For one endpoint pair~\eqref{a:small} gives a power bound
… [2840 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:52*

````text
exec
text(load("websearch"));text(load('bookhistory2').split('\n').filter(l=>l.includes('Journal')||l.includes('doi.org')||l.includes('DOI:')||l.includes('journal reference')).join('\n').slice(0,1200))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

async(key,queries,opt={})=>{let r=await tools.web__run({search_query:queries.map(q=>({q})),response_length:'long',...opt});store(key,r);text(String(r).split("--------------------------------------------------------------------------------").map(x=>x.trim().split("\n")[0].slice(0,200)).slice(0,24).join("\n"))}
L21:    | 【13†https://doi.org/10.48550/arXiv.1306.1197†doi.org】 arXiv-issued DOI via DataCite
L22: Journal reference:  | Probab. Theory Relat. Fields (2015) 163, 1
L23: Related DOI (Digital Object Identifier):  | 【14†https://doi.org/10.1007/s00440-014-0591-7†doi.org】 DOI(s) linking to related resources
L24:    | 【12†https://doi.org/10.48550/arXiv.2604.01214†doi.org】 arXiv-issued DOI via DataCite
L22:    | 【12†https://doi.org/10.48550/arXiv.2610.42124†doi.org】 arXiv-issued DOI via DataCite
L23:    | 【12†https://doi.org/10.48550/arXiv.2312.14143†doi.org】 arXiv-issued DOI via DataCite
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:36:52</summary>

````text
<current_time_reminder>It is 2026-12-13 13:36:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:36:59*

````text
exec
// @exec: {"yield_time_ms": 1000}
let res=await tools.web__run({open:["1511.03262","2006.11448","2312.14143","2604.01214","2406.10971","2310.04091","1306.1197","2609.02064","2610.42124"].map(id=>({ref_id:"https://arxiv.org/abs/"+id})),response_length:"long"});store("v2journals",res);text(res.split('\n').filter(l=>/^\[[12][\d.]+\]|ournal.{1,2}reference|Related DOI|^L\d+: .*(?:Submitted on|revised)/.test(l)).map(t=>t.slice(0,200)))

````
<details><summary>Output</summary>

````text
Script running with cell ID 4268
Wall time 1.0 seconds
Output:

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:00</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:06*

````text
exec
await eval(load("b"))("pdftotext -layout -f 2 -l 2 edit/out/planar.pdf - |cut -c1-81; grep -onE '.{0,52}([Cci]urvature|[Cc]urved|nondegenerate).{0,72}' ../../../checks/Curvature.txt|head -14; sed -n '29,40p' src/smoothing.tex; grep -nE 'label\\{(k:|a:|m:|d:|o:|f:|i:)' src/{crossings,stability}.tex|head -23")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Contents                                                                         


Contents
1    Introduction . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
2    Passage times and crossings . . . . . . . . . . . . . . . . . . . . . . . . 
Moving the starting points
3    Two competing families of paths . . . . . . . . . . . . . . . . . . . . . . 
4    One fast crossing and two disjoint crossings . . . . . . . . . . . . . . . .
5    Locating a contact after a local change . . . . . . . . . . . . . . . . . . 
6    How a second difference sets a scale . . . . . . . . . . . . . . . . . . . .
7    Joining endpoints at a record scale . . . . . . . . . . . . . . . . . . . . 
8    Balancing two endpoint penalties . . . . . . . . . . . . . . . . . . . . . .
9    The upper bound rules out corners . . . . . . . . . . . . . . . . . . . . . 
The scale of the fluctuations
10   The direction of a path at a contact . . . . . . . . . . . . . . . . . . . .
11   A gain from separating the starts . . . . . . . . . . . . . . . . . . . . . 
12   Pinning the destination . . . . . . . . . . . . . . . . . . . . . . . . . . 
13   How flat can the shape be? . . . . . . . . . . . . . . . . . . . . . . . . .
14   Fluctuations at the scale of a single second difference . . . . . . . . . . 
15   If no central crossing is cheap . . . . . . . . . . . . . . . . . . . . . . 
16   Zero costs in consecutive strips . . . . . . . . . . . . . . . . . . . . . .
17   Removing the supremum over shorter lengths . . . . . . . . . . . . . . . . .
Geometry of nearly optimal paths
18   Adjacent intervals of slopes . . . . . . . . . . . . . . . . . . . . . . . .
19   Costs and paths near one end of a long crossing . . . . . . . . . . . . . . 
20   How many disjoint crossings can be cheap? . . . . . . . . . . . . . . . . . 
21   Small intervals and nearly optimal paths . . . . . . . . . . . . . . . . . .
From the response formula to curvature
22   The response to separating two groups of starts . . . . . . . . . . . . . . 
23   Brownian boundary data and the second derivative . . . . . . . . . . . . . .
Proof of the response formula
24 Moving the displacement through the layers . . . . . . . . . . . . . . . . . .
25 Geometry on many nested intervals . . . . . . . . . . . . . . . . . . . . . . 
26 How many places can two paths approach? . . . . . . . . . . . . . . . . . . . 
27 Encounters at a fine cut . . . . . . . . . . . . . . . . . . . . . . . . . . .
28 Where a layer contributes . . . . . . . . . . . . . . . . . . . . . . . . . . 
29 Prescribing a cost along a curve . . . . . . . . . . . . . . . . . . . . . . .
30 Matching two exterior problems . . . . . . . . . . . . . . . . . . . . . . . .
31 Choosing the exchange without bias . . . . . . . . . . . . . . . . . . . . . .
References . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 

10:       direction in which the limit shape is curved. Hence Var[T (0, x)
… [2400 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:06</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:11*

````text
wait
{"cell_id":"4268","yield_time_ms":1000}
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["[1511.03262] 50 years of first passage percolation (https://arxiv.org/abs/1511.03262)","L8: [Submitted on 10 Nov 2015 (【5†v1】), last revised 23 Sep 2016 (this version, v2)]","L23: Journal reference:  | An updated version of this paper is published as AMS University Lecture Series, Vol. 68, 2017","[2006.11448] Interlacing and scaling exponents for the geodesic watermelon in last passage percolation (https://arxiv.org/abs/2006.11448)","L8: [Submitted on 20 Jun 2020]","[2312.14143] Rotationally invariant first passage percolation: Concentration and scaling relations (https://arxiv.org/abs/2312.14143)","L8: [Submitted on 21 Dec 2023]","[2604.01214] Rotationally invariant first passage percolation: Breaking the $n/\\log n$ variance barrier (https://arxiv.org/abs/2604.01214)","L8: [Submitted on 1 Apr 2026]","[2406.10971] Small ball probabilities for the passage time in planar first-passage percolation (https://arxiv.org/abs/2406.10971)","L8: [Submitted on 16 Jun 2024 (【5†v1】), last revised 16 Jun 2025 (this version, v2)]","[2310.04091] Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://arxiv.org/abs/2310.04091)","L8: [Submitted on 6 Oct 2023]","[1306.1197] Sublinear variance in first-passage percolation for general distributions (https://arxiv.org/abs/1306.1197)","L8: [Submitted on 5 Jun 2013 (【5†v1】), last revised 23 Oct 2014 (this version, v2)]","L22: Journal reference:  | Probab. Theory Relat. Fields (2015) 163, 1","L23: Related DOI (Digital Object Identifier):  | 【14†https://doi.org/10.1007/s00440-014-0591-7†doi.org】 DOI(s) linking to related resources","[2609.02064] Coalescence and fluctuations of O'Connell$\\unicode{x2013}$Yor polymers via the free-energy correlation profile (https://arxiv.org/abs/2609.02064)","L8: [Submitted on 2 Sep 2026]","[2610.42124] Fluctuation bounds for rotationally invariant first-passage percolation (https://arxiv.org/abs/2610.42124)","L8: [Submitted on 30 Oct 2026]"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:11</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:18*

````text
exec
// @exec: {"yield_time_ms": 1000}
await eval(load("websearch"))("pubA",['"Curvature and variance in lattice first-passage percolation" Armstrong Bou-Rabee arXiv', 'site:arxiv.org "Geodesics and the limit shape in planar first-passage percolation" Bou-Rabee', '"Geodesics cross any pattern" Jacquet doi publication probability', '"Small ball probabilities for the passage time" Elboim 2025 DOI', '"Interlacing and scaling exponents" geodesic watermelon DOI journal probability','"Rotationally invariant first passage percolation" scaling relations Sly Annals of Probability DOI', '"Sublinear variance" general distributions Damron 2015 pages Springer'])

````
<details><summary>Output</summary>

````text
Script running with cell ID 4270
Wall time 1.0 seconds
Output:

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:19</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:34*

````text
exec
const S=String.raw,M=eval(load('multiEdit')), L=eval(load("onelines"))
await L("front",[["We study",S`We study first-passage percolation on the square lattice with independent, identically distributed edge weights. We assume an exponential moment and that the mass at the minimum is below the percolation threshold, ordinary for a zero minimum and oriented otherwise. At distance~$n$ the variance is of order~$n^{2/3}$ in every direction, with a stretched exponential tail for fluctuations on scale~$n^{1/3}$. The boundary of the limit shape is uniformly convex and~$C^{2,\gamma}$. We first relate the variance to a second difference of the time constant. To determine this difference we move two groups of starting points apart. Exchanging weights near the meeting points of optimal paths leads to a comparison with Brownian motion.`]])
await M("intro",[
 [S`Let~$\Tmin=\inf\supp\nu$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on~$\Z^2$, respectively, with oriented steps~$e_1$ and~$e_2$. We assume`,S`Let~$\Tmin=\inf\supp\nu$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on~$\Z^2$, respectively. The oriented steps are the two coordinate vectors~$e_1,e_2$. We assume`],
 [S`The condition on the atom at~$\Tmin$ is called \emph{usefulness}.`,S`We call the condition on the atom at~$\Tmin$ \emph{usefulness}.`],
 [S`All constants in the theorem depend only on~$\nu$. Uniform convexity means that the curvature is bounded below by a positive constant.`,S`The constants depend only on~$\nu$. Uniform convexity means that the curvature is bounded below by a positive constant. We assume no regularity of the limit shape.`]
])
await eval(load("b"))("sed -n '29,59p' ../../../checks/Curvature.txt|head -24; cat src/response.tex | head -55; sed -n '1,17p' src/stability.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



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
                                  E exp             1           ≤ 2.
                                              C|x| 2 (1−ε)
   Theorem 1.1 implies that Var[T (0, x)] ≤ 2C 2 |x|1−ε for every such x. This answers a question of
Kesten [Kes93, Remark 1] in every direction that satisfies (Curv); we refer to [AB26, Section 1] for
the history of this question. No direction is known to satisfy (Curv) for any law of the weights. For
exponential weights on Z2 , strict convexity and differentiability of the limit shape were recently
announced [Ope26]; (Curv) asks in addition for a second-order expansion with a nondegenerate
quadratic form.
   This paper is a companion to [AB26], where we prove the same bound for rotationally invariant
first-passage percolation on Rd . Both papers modify the induction on scales of Basu, Sidoravicius
and Sly [BSS23, BSS26]. The two proofs could be written as one, under a set of conditions satisfied
                                                         1
2                              SCOTT ARMSTRONG AND AHMED BOU-RABEE
\contentsgroup{From the response formula to curvature}
\section{The response to separating two groups of starts}\label{h:sec}

Return to the integrated comparison of Section~\ref{contacts}. Insert a function of the lag and move a whole group of points at once. We will see that, to leading order, the expected minimum changes as if a single Gaussian increment had been added to the prices of that group.

\subsection{Layers and tilts}

We keep~$|t|\le1$, $p=g'(t)$ and the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref{g:dual}. For a large integer~$k$ set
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
We write~$Q_s(t')=R(s,t
… [3958 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:34</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:37*

````text
wait
{"cell_id":"4270","yield_time_ms":1000}
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://arxiv.org/abs/2310.04091)
Rotationally invariant first passage percolation: Concentration and scaling relations (https://arxiv.org/abs/2312.14143)
Small ball probabilities for the passage time in planar first-passage percolation (https://arxiv.org/abs/2406.10971)
Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation. (https://openurl.ebsco.com/contentitem/doi%3A10.1007%2Fs00220-022-04388-9?id=ebsco%3Adoi%3A10.1007%2Fs00220-0
Interlacing and scaling exponents for the geodesic watermelon in last passage percolation (https://arxiv.org/abs/2006.11448)
Geodesics in first-passage percolation cross any pattern - MaRDI portal (https://portal.mardi4nfdi.de/wiki/Publication%3A6177577)
INTERLACING AND SCALING EXPONENTS FOR THE GEODESIC (https://math.berkeley.edu/~alanmh/papers/GeodesicWatermelon.pdf#page=1)
Small ball probabilities for the passage time in planar first-passage percolation (https://www.alphaxiv.org/abs/2406.10971v1)
ISSN 0091-1798 (print) (https://imstat.org/publications/aop/aop_50_1/aop_50_1.pdf#page=12)
Rotationally invariant first passage percolation: Breaking the $n/\log n$ variance barrier | alphaXiv (https://www.alphaxiv.org/hi/abs/2604.01214)
SMLS-Poster_Letter format copy (https://bpb-us-e1.wpmucdn.com/blog.umd.edu/dist/e/1233/files/2026/03/SMLS_schedule_3.2.26_with-poster.pdf#page=18)
OWR_2017_26 (https://publications.mfo.de/bitstream/handle/mfo/3590/OWR_2017_26.pdf?isAllowed=y&sequence=1#page=42)
[15] I. Benjamini, G. Kalai and O. Schramm. First passage percolation has sublinear distance variance. *Ann. Probab.* **31** (4) (2003) 1970–1978. MR2016607 https://doi.org/10.1214/aop/1068646373 (htt
Received: 9 February 2023 (https://par.nsf.gov/servlets/purl/10519378#page=20)
Sublinear variance in first-passage percolation for general distributions (https://documentsdelivered.com/source/012/384/012384552.php)
A Gallery of Mathematical Research (https://nitromannitol.github.io/gallery/)
Allan Sly: Rotationally invariant first passage percolation: Scaling relations and Chaos #ICBS2024 - YouTube (https://www.youtube.com/watch?v=PZwG-GtHuNE)
Rotationally invariant first passage percolation - YouTube (https://www.youtube.com/watch?v=ucckKzWbjGQ)
Allan Sly - MaRDI portal (https://portal.mardi4nfdi.de/wiki/Allan_Sly)
Penn/Temple Probability Seminar - Past seminars (https://sites.google.com/view/penntempleprobabilityseminar/past-seminars)
Concentration Inequalities (Probability Theory) - Michael Damron - Lecture Notes, Version 24 Jul 2015, 2015 - Anna's Archive | PDF (https://www.scribd.com/document/759445875/Concentration-Inequalities
Passage time of the frog model has a sublinear variance (https://www.researchgate.net/publication/332300703_Passage_time_of_the_frog_model_has_a_sublinear_variance)
Sublinear variance in first-pas
… [207 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:37</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:44*

````text
exec
// @exec: {"yield_time_ms": 1000}
let res=await tools.web__run({open:["https://link.springer.com/article/10.1007/s00220-022-04388-9","https://link.springer.com/article/10.1007/s00440-014-0591-7","https://nitromannitol.github.io/ai-mathematics.html","https://github.com/nitromannitol/FPP-Geodesics","https://github.com/nitromannitol/FPP-variance"].map(ref_id=>({ref_id})),response_length:'long'});store("v2journals2",res);text(res.split('\n').filter(l=>/pages |link\.springer\.com|s00440|s00220|Curvature and|Geodesics and the limit shape|^GitHub/.test(l)).map(t=>t.slice(0,200)).slice(0,23))

````
<details><summary>Output</summary>

````text
Script running with cell ID 4272
Wall time 1.0 seconds
Output:

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:45</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:37:53*

````text
wait
{"cell_id":"4272","yield_time_ms":1000}
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["citeturn166view0 [wordlim: 200] Source: open({\"ref_id\":\"https://link.springer.com/article/10.1007/s00220-022-04388-9\",\"lineno\":null}); ","URL https://link.springer.com/article/10.1007/s00220-022-04388-9 is not accessible via this tool.--------------------------------------------------------------------------------","Sublinear variance in first-passage percolation for general distributions | Probability Theory and Related Fields | Springer Nature Link (https://link.springer.com/article/10.1007/s00440-014-0591-7)","citeturn166view1 [wordlim: 200] Crawled: last week; Content type: text/html; Source: open({\"ref_id\":\"https://link.springer.com/article/10.1007/s00440-014-0591-7\",\"lineno\":null}); Total lines: 256","L15:   * Volume 163, pages 223–258 (2015)","L18: ## Geodesics and the limit shape in planar first-passage percolation","GitHub - nitromannitol/FPP-Geodesics: First-passage percolation on Z^2: geodesics and limit-shape regularity, with Lean formalization · GitHub (https://github.com/nitromannitol/FPP-Geodesics)","L195: # Geodesics and the limit shape in planar first-passage percolation, formalized in Lean 4","L197: This repository contains 【86†Geodesics and the limit shape in planar first-passage percolation】 and Lean proofs of its main results. The paper and the Lean were written by AI agents.","GitHub - nitromannitol/FPP-variance · GitHub (https://github.com/nitromannitol/FPP-variance)","L194: > Scott Armstrong and Ahmed Bou-Rabee, 【82†Curvature and variance in lattice first-passage percolation】, preprint, version of October 31, 2026 (18 pages), formalized in the library `CurvatureVar"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:37:53</summary>

````text
<current_time_reminder>It is 2026-12-13 13:37:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:38:00*

````text
exec
text(load("v2journals2").split('\n').filter(l=>/(?:2026|2025|arXiv|variance|Geodesics and the limit)/.test(l) && !l.includes('wordlim')&& l.startsWith("L")).map(t=>t.slice(0,200)).slice(8,38))
text(load('pubA').split('\n').filter(l=>/04388|Basu.*Hegde|Jacquet.*202[345]|Elboim.*202[45]/.test(l)).map(t=>t.slice(0,185)).slice(0,9))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["L197: This repository contains 【86†Geodesics and the limit shape in planar first-passage percolation】 and Lean proofs of its main results. The paper and the Lean were written by AI agents.","L95:   2. 【48†FPP-variance】","L110: 【48†FPP-variance】","L194: > Scott Armstrong and Ahmed Bou-Rabee, 【82†Curvature and variance in lattice first-passage percolation】, preprint, version of October 31, 2026 (18 pages), formalized in the library `CurvatureVar","L196: > Scott Armstrong and Ahmed Bou-Rabee, 【83†Fluctuation bounds for rotationally invariant first-passage percolation】, preprint, version submitted to arXiv on October 30, 2026 (19 pages), formaliz","L197: The passage time $T(0,x)$ is the distance from $0$ to $x$ in the random metric. Both papers prove a bound of the form $\\mathrm{Var}[T(0,x)]\\le C\\vert x\\vert^{1-\\varepsilon}$ with $\\varepsilon&gt"]
["citeturn165academia12 [wordlim: 200] Published: 3.2 years ago; Authors: Antonin Jacquet ... Geodesics in first-passage percolation cross any pattern, arXiv:2204.02021, 2023] that, ap","In first-passage percolation, one places nonnegative i.i.d. random variables (T(e)) on the edges of Z^d. A geodesic is an optimal path for the passage times T(e). Consider a local prope","Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation. (https://openurl.ebsco.com/contentitem/doi%3A10.1007%2Fs00220-022-04388-9?id=ebsco%3Adoi%3A10.","By: Basu, Riddhipratim; Ganguly, Shirshendu; Hammond, Alan; ... Published in: Communications in Mathematical Physics, 2022, v. 393, n. 3, p. 1241, doi. 10.1007/s00220-022-04388-9","## Basu, Riddhipratim; Ganguly, Shirshendu; Hammond, Alan; Hegde, Milind","## 10.1007/s00220-022-04388-9--------------------------------------------------------------------------------","Authors: Riddhipratim Basu, Shirshendu Ganguly, Alan Hammond, Milind Hegde","citeturn165search2 [wordlim: 200] Published: 2.5 years ago; Crawled: 3 months ago; @misc{elboim2025smallballprobabilitiespassage, title={Small ball probabilities for the passage time","@misc{elboim2025smallballprobabilitiespassage, title={Small ball probabilities for the passage time in planar first-passage percolation}, author={Dor Elboim}, year={2025}, eprint={2406."]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:38:00</summary>

````text
<current_time_reminder>It is 2026-12-13 13:38:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:38:42*

````text
exec
const S=String.raw,M=eval(load('multiEdit')), L=eval(load("onelines"))
await L("road",[
 ["The random variation", S`The random change to compare with~\eqref{intro:second} comes from a crossing of a strip of length~$n$. A path starts at height~$i$ on the left face, chooses its destination on the right face and receives a credit~$q$ per unit of net height gained. Write~$F_{n,q}(i)$ for the minimum cost. Theorem~\ref{c:stat} shows that moving the start by~$w$ changes this minimum by at most~$C\sqrt w$ in~$L^2$. The constant is independent of~$n$ when the tilt~$q$ stays in a compact subinterval of~$(-\mu(e_2),\mu(e_2))$.`],
 ["Equating these two costs", S`Balancing the two changes suggests a cost scale~$Q=R(n,t)$ and a transverse scale~$W$ given by`],
 ["Theorem~\\ref{w:natural} proves", S`Write~$\nearest{v}=\lfloor v+1/2\rfloor$ and~$T_{n,t}=T(0,(n,\nearest{nt}))$. Our first main step is Theorem~\ref{w:natural}. Without assuming any curvature, we obtain
\begin{equation*}
 \Var[T_{n,t}]\asymp R(n,t)^2\qquad (n\ge1,\ |t|\le1)\,.
\end{equation*}
Thus if~$\dd_t(u)$ is of order~$u^p$ near zero, the variance has exponent~$2(p-1)/(2p-1)$. For~$p=2$ this gives~$2/3$. The second main step is to prove quadratic behavior at \emph{every} slope. We return to the same strip experiment and measure the effect of separating two groups of starts to leading order.`],
 ["For background on the predicted", S`For the prediction of one-third fluctuations and its relation to exactly solvable models, see Auffinger, Damron and Hanson~\cite[Chapter~3]{ADH}. Under~\eqref{U}, the lower bound~$c\log n$ of Newman and Piza~\cite[Theorem~2]{NP} and the upper bound~$Cn/\log n$ of Damron, Hanson and Sosoe~\cite{DHS} apply to the variance. In rotationally invariant planar models Basu, Sidoravicius and Sly~\cite{BSS,BSS2} obtained concentration on the scale of the standard deviation and a power improvement on linear variance. Armstrong and Bou-Rabee~\cite{ABI,AB} give a power improvement in dimensions~$d\ge2$ under rotational invariance and on the lattice at directions admitting a nondegenerate quadratic expansion with error~$O(|h|^{2+\delta})$. Their use of independent strips is a starting point for our proof. See also their differentiability and strict convexity results~\cite[Theorems~C and~D]{ABG} when the atom at the minimum has mass less than~$1/2$. We derive the shape estimates used here directly from~\eqref{U}.

The free-energy correlation profile studied by Rassoul-Agha, Shen, Zhang and Zheng~\cite{RSZZ} suggested comparing two starting points one step farther apart. Two other related problems are the cost of disjoint paths in last-passage percolation~\cite{BGHH} and small interval probabilities for first-passage times~\cite{Elb}. Both enter the geometry of nearly optimal paths in Sections~\ref{k:many} and~\ref{a:sec}.`],
 ["\\paragraph{Moving the starting",S`Sections~\ref{contacts}--\ref{q:natural} identify the fluctuation scale. Sections~\ref{d:sec}--\ref{x:sec} determine it through the response formula of Theorem~\ref{h:response}. We deduce Theorem~\ref{th:main} from that formula in Section~\ref{j:sec}. Its proof in Sections~\ref{i:sec}--\ref{x:sec} uses the variable scales in~\eqref{intro:units} throughout, with no assumption that~$Q$ has order~$n^{1/3}$.

\paragraph{Moving the starting points.}`],
 ["When we move the starts", S`When we move two starts apart, fresh weights become available between them. Near a change of winner they can yield a strict saving. This rules out excessive concentration of crossing costs over a whole interval of slopes. If the time constant were nearly affine there, joining paths at the two extreme slopes would give just such concentration.

We use this argument twice. The first contact estimate (Theorem~\ref{c:main}) gives a weak form of strict convexity by Sections~\ref{s:orient}--\ref{f:flat}. This improves the contact estimate itself (Proposition~\ref{f:allC}). We can now separate the starts by a fixed distance and obtain a power bound on flatness (Theorem~\ref{f:shape}). Finally, Sections~\ref{w:intrinsic}--\ref{q:natural} show that the passage time beats the time constant by a multiple of~$Q$ with positive probability. This removes the supremum over shorter lengths and gives~\eqref{w:eqv}.

\paragraph{Geometry of nearly optimal paths.}
Sections~\ref{d:sec}--\ref{g:profiles} control changes of scale, costs of detours and the motion of a path near one end. Sections~\ref{k:many} and~\ref{a:sec} bound the number of disjoint cheap crossings and the probability of a near tie between separated paths. These bounds will force intersections when we exchange parts of two environments.`],
 ["The coefficient is the same",S`The coefficient is common to all prices and a range of terminal tilts. The law of~$U_A-U_B$ on the right is the negative second derivative of~$V_0$ in the delay. Adding a centered Gaussian of variance~$2d\max(0,\Gamma_{n,t})$ to one group's prices therefore has the same leading effect on the expected minimum. Iterating replaces the spacings between consecutive starts by independent Brownian increments (Proposition~\ref{h:gauss}).`]
])
await M('road',[
 [S`\markboth{Contents}{}`,S`\thispagestyle{plain}`],
 [S`Theorem~\ref{h:response} gives, for bounded Lipschitz tests~$\phi$,`,S`with~$n=k^{20}$, Theorem~\ref{h:response} gives for bounded Lipschitz tests~$\phi$`].map((x,i)=>i?x:x),
 [S`the unit in~\eqref{intro:units}`,S`the unit~$Q$ of~\eqref{intro:units}`],
 [S`\caption{A transverse displacement~$w$ changes the slope by~$u=w/n$. On the right, the secant has height~$g(t)+\dd_t(u)$ at~$t$. Multiplication by~$n$ gives the average of the two outer chord costs on the left.}`,S`\caption{The outer chords on the left have slopes~$t\pm u$, with~$u=w/n$. Their mean cost divided by~$n$ is the height of the dashed secant on the right at~$t$. The middle chord costs~$ng(t)$, so the vertical difference is~$\dd_t(u)$.}`]
])
await M('upper',[[S`Here and below`,S`Here and below`]].filter(x=>
… [401 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




1:\section{Costs and paths near one end of a long crossing}\label{g:profiles}
89:n by~$d$. In the layered strip and parameter range of Section~\ref{h:sec}, with~$n=k^{20}$, Theorem~\ref{h:response} gives for bounded Lipschitz tests~$\
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:38:42</summary>

````text
<current_time_reminder>It is 2026-12-13 13:38:42 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:38:47 UTC

The introduction now separates the two questions. First, what does the shape tell us about the variance? Second, why must the shape have quadratic curvature? It also tells readers which estimates the proof can use before it has established the exponent. I’ll add diagrams for the two places Fable found hardest to visualize.

*Tool call — 2026-12-13 13:38:50*

````text
exec
// @exec: {"yield_time_ms": 1000}
await eval(load("websearch"))("pubB",['"1241" "Interlacing and scaling exponents" 393 Basu 1241 2022 page end', 'site:projecteuclid.org Jacquet geodesics "any pattern" infinite passage times', 'site:projecteuclid.org Dor Elboim small ball probabilities passage time planar first-passage percolation', 'site:projecteuclid.org "Rotationally invariant first passage percolation"  Sly'])

````
<details><summary>Output</summary>

````text
Script running with cell ID 4275
Wall time 1.0 seconds
Output:

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:38:51</summary>

````text
<current_time_reminder>It is 2026-12-13 13:38:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:38:55*

````text
exec
await eval(load("b"))("head -24 src/doubling.tex; head -23 src/profiles.tex; head -24 src/identity.tex; head -15 src/exchange.tex; grep -onE '\\\\label\\{[^}]+\\}' src/{contact,flatness,firstsmooth}.tex|cut -c1-105|tail -58; cat src/flatness.tex|sed -n '48,93p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\contentsgroup{Geometry of nearly optimal paths}
\section{Adjacent intervals of slopes}\label{d:sec}

We need to pass from a symmetric second difference to a one-sided estimate. The key is that even with a free endpoint a properly centered crossing cannot have negative mean.

Theorem~\ref{w:natural} extends to fixed bounded slopes. For~$1<|t|\le C_0$, reflect and interchange axes, taking length~$\nearest{n|t|}$ and slope~$1/|t|$. Bounded rounding costs~$O(1)$ in the centering. Use~\eqref{u:timeR} and~\eqref{u:change} for the scales and~\eqref{b:pres} to transfer~\eqref{w:neg}, decreasing~$\eta$. Write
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
\section{Costs and paths near one end of a long crossing}\label{g:profiles}

Fix a bounded slope interval. At length~$s$ use~$s,W_s,Q_s$ as the time, transverse and cost units. We will see that even for a path going much farther, these are the right units for the first~$s$ columns. A consequence is a bound of order~$\sqrt w$ for the effect of moving its initial point by~$w$ sites, in every moment.

\subsection{Uniform comparison with the norm}

Set
\begin{equation}\label{g:shape}
 K(l,y)=l e_t(y/l)\,,\qquad E_s(B)=s\dd_t(Bu_s)\qquad(l>0,\ B\ge1)\,.
\end{equation}
Thus~$K$ is the reduced norm when time increases by~$l$ and the transverse coordinate changes by~$y$. We record three deterministic consequences of Corollary~\ref{d:scale}.

By~\eqref{w:growth}, $u_{s'}\le u_s$ and~$\dd_t(u_{s'})/\dd_t(u_s)\le1/\sqrt2$ for~$s'\ge2s$. The derivative of~$\dd_t$ on~$[0,u_s]$ is bounded by~$\dd_t(2u_s)/u_s\le C\dd_t(u_s)/u_s$. Hence for some~$\rho_1<1$ and large~$s$,
\begin{equation}\label{g:shrink}
 u_{s'}/u_s\le\rho_1\quad (s'\ge2s)\,.
\end{equation}
Also
\begin{align}
 c B^{p_0}Q_s\le E_s(B)&\le C B^{p_1}Q_s\qquad(Bu_s\le u_0)\,,\label{g:power}\\
 0\le K(s,y)&\le C(1+|y|/W_s)^{p_1}Q_s\qquad(y\in\R)\,.\label{g:upper}
\end{align}
For~$|y|/s>u_0$ use~$K(s,y)\le C|y|$ and~$Q_s\le C u_s^{1-p_1}$ by~\eqref{d:power} and~$\dd_t(u_s)=u_s/Q_s$. Finally let~$s/2\le l\le5s$, $|y|\le C_0 B W_s$ with~$B u_s$ sm
… [7289 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:38:56</summary>

````text
<current_time_reminder>It is 2026-12-13 13:38:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:39:05*

````text
wait
{"cell_id":"4275","yield_time_ms":1000}
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation. (https://openurl.ebsco.com/contentitem/doi%3A10.1007%2Fs00220-022-04388-9?id=ebsco%3Adoi%3A10.1007%2Fs00220-0
Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation (https://scixplorer.org/abs/2022CMaPh.393.1241B/abstract)
Search Results | Scholarly Articles, Journals, and E-Books | EBSCOhost (https://openurl.ebsco.com/results?bquery=IS+0010-3616+AND+VI+393+AND+IP+3+AND+DT+2022&link_origin=&searchDescription=Communicati
Search Results | Scholarly Articles, Journals, and E-Books | EBSCOhost (https://openurl.ebsco.com/c/t4a2lo/results?bquery=AU+Basu%2C+Riddhipratim&link_origin=&searchDescription=Basu%2C+Riddhipratim&si
Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation (https://www.researchgate.net/publication/360096622_Interlacing_and_Scaling_Exponents_for_the_Geodesic_Waterme
Items where Year is 2022 - Publications of the IAS Fellows (https://repository.ias.ac.in/view/year/2022.type.html)
Search Results | Scholarly Articles, Journals, and E-Books | EBSCOhost (https://openurl.ebsco.com/c/t4a2lo/results?bquery=AU+Ganguly%2C+Shirshendu&link_origin=&searchDescription=Ganguly%2C+Shirshendu&
Search Results | Scholarly Articles, Journals, and E-Books | EBSCOhost (https://openurl.ebsco.com/results?bquery=AU+Ganguly%2C+Shirshendu&link_origin=&searchDescription=Ganguly%2C+Shirshendu&sid=ebsco
Browse by Fellow - Publications of the IAS Fellows (https://repository.ias.ac.in/view/fellows/Basu%3D3ARiddhipratim%3D3A%3D3A.html)
Search Results | Scholarly Articles, Journals, and E-Books | EBSCOhost (https://openurl.ebsco.com/results?bquery=AU+Hegde%2C+Milind&link_origin=&searchDescription=Hegde%2C+Milind&sid=ebsco%3Aocu%3Arec
Search Results | Scholarly Articles, Journals, and E-Books | EBSCOhost (https://openurl.ebsco.com/results?bquery=AU+Hammond%2C+Alan&link_origin=&searchDescription=Hammond%2C+Alan&sid=ebsco%3Aocu%3Arec
(https://home.icts.res.in/~rbasu/)
ACTIVITY REPORT (https://icts.res.in/sites/default/files/seminar%20doc%20files/IAB%20Report%20%28May-August%202022%29.pdf#page=20)
Annales de l’Institut Henri Poincaré - Probabilités et Statistiques (https://projecteuclid.org/journals/annales-de-linstitut-henri-poincare-probabilites-et-statistiques/volume-56/issue-4/Fluctuation-l
ROTATIONALLY INVARIANT FPP　　　　　　　　　　　　　　　　　　　　　　　　　97 (https://accelresearching.com/accel-zinc-picolinate-50mg/?_=%2Fpdf%2F2312.14143%23nLw79nwZb1b3uPkZUsgpm5M%3D#page=97)
Singularity points for first passage percolation (https://projecteuclid.org/journals/annals-of-probability/volume-34/issue-2/Singularity-points-for-first-passage-percolation/10.1214/009117905000000819
aop151.dvi (https://projecteuclid.org/journals/annals-of-probability/volume-31/issue-2/Nondifferentiability-of-the-time-constants-of-first-passage-percolation/10.1214/aop/1048516544.pdf#page=1)
# THE TIME CONS
… [185 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:39:05</summary>

````text
<current_time_reminder>It is 2026-12-13 13:39:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:39:10*

````text
exec
text(load("pubB").match(/.{0,20}1241.{0,45}/g)?.slice(0,14));text(load("v2journals2").split('\n').filter(l=>l.includes("2026")&&l.startsWith("L")).slice(0,7))
await eval(load("b"))("grep -nE '\\\\label\\{i:|\\\\label\\{h:' src/{identity,response}.tex | tail -50|cut -c1-95; grep -onE '.*\\\\label\\{u:record.*' src/upper.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["2, v. 393, n. 3, p. 1241, doi.","2, v. 393, n. 3, p. 1241, doi. 10.1007/s00220-022-04388-9"," Vol 393, Issue 3, p1241","g/abs/2022CMaPh.393.1241B/abstract)","de  | 2022CMaPh.393.1241B","e 393, Issue 3, pp. 1241-1309","de  | 2022CMaPh.393.1241B","2, v. 393, n. 3, p. 1241, doi. ...   * Basu, Riddhipratim;","2, v. 393, n. 3, p. 1241, doi. 10.1007/s00220-022-04388-9","2, v. 393, n. 3, p. 1241, doi.","2, v. 393, n. 3, p. 1241, doi. 10.1007/s00220-022-04388-9","cument}… 】 ... 393, 1241–1309 (2022) Communications in ... Riddhiprat","n. Math. Phys. 393, 1241–1309 (2022) Communications in"," Physics, 393 . pp. 1241-1309. ... ISSN 1553-7374 Beard, Max W J ; Mc"]
["L194: > Scott Armstrong and Ahmed Bou-Rabee, 【82†Curvature and variance in lattice first-passage percolation】, preprint, version of October 31, 2026 (18 pages), formalized in the library `CurvatureVariance`;","L196: > Scott Armstrong and Ahmed Bou-Rabee, 【83†Fluctuation bounds for rotationally invariant first-passage percolation】, preprint, version submitted to arXiv on October 30, 2026 (19 pages), formalized in the library `IsotropicVariance`."]
src/identity.tex:7:\begin{equation}\label{i:choice}
src/identity.tex:15:\begin{equation}\label{i:K}
src/identity.tex:21: D_{i+1}^J(w)&=\min_y\{D_i^J(y)+K^{(i)}(y,w)\}\,,\label{i:D}\\
src/identity.tex:23: H_i(y)&=\min_w\{K^{(i)}(y,w)+H_{i+1}(w)\}\,.\label{i:H}
src/identity.tex:26:\begin{equation}\label{i:level}
src/identity.tex:33:\begin{equation}\label{i:C}
src/identity.tex:51:   =\min_w\{D_{i+1}(w)+H_{i+1}(w-d\alpha_{i+1}(w))\}\,,\label{i:plus}\\
src/identity.tex:53:       \widetilde K^{(i)}_z(y-d\alpha_i(y),w)+H_{i+1}(w)\}\,,\label{i:minus
src/identity.tex:54: V_i^*(b)&=V_i^+(b)-V_i^-(b)\,.\label{i:star}
src/identity.tex:90:\begin{proposition}\label{i:tel}
src/identity.tex:92:\begin{equation}\label{i:sum}
src/identity.tex:112:\begin{equation}\label{i:sites}
src/identity.tex:121:\begin{equation}\label{i:near}
src/identity.tex:127:\begin{equation}\label{i:X}
src/identity.tex:133:\begin{equation}\label{i:Y}
src/identity.tex:142:\begin{equation}\label{i:det}
src/identity.tex:146:\subsection{Exact agreement after a change of exterior data}\label{i:match
src/identity.tex:150:\begin{definition}\label{i:options}
src/identity.tex:161:\begin{equation}\label{i:short}
src/identity.tex:173:\begin{proposition}\label{i:equal}
src/identity.tex:175:\begin{equation}\label{i:invariance}
src/identity.tex:190:\subsection{Two estimates for the response}\label{i:goal}
src/identity.tex:194: \mathcal R(\phi)&=\sum_{o\in\mathcal O}\E[X_o\phi(\Delta/Q)]+O(n^{-c_1})\
src/identity.tex:195: \E[\phi(\Delta/Q)]&=\sum_{o\in\mathcal O}\E[Y_o\phi(\Delta/Q)]+O(n^{-c_1}
src/identity.tex:196: \sum_{o\in\mathcal O}\E[\Lambda_o]&\le C_\epsilon n^\epsilon\qquad\text{f
src/identity.tex:201:\begin{equation}\label{i:exchange}
src/identity.tex:208:\begin{equation}\label{i:coefficient}
src/response.tex:2:\section{The response to separating two grou
… [1335 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:39:10</summary>

````text
<current_time_reminder>It is 2026-12-13 13:39:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:39:38*

````text
exec
const S=String.raw,M=eval(load('multiEdit'))
await M('00',[[S`\newcommand{\tocheading}[1]{\par\addvspace{.7em}\noindent\textbf{#1}\par\nobreak\smallskip}
\newcommand{\contentsgroup}[1]{\addtocontents{toc}{\protect\tocheading{#1}}}`,S`\makeatletter
\renewcommand*\l@part[2]{\par\addvspace{.7em}\noindent\textbf{#1}\par\nobreak\smallskip}
\makeatother
\newcommand{\contentsgroup}[1]{%
  \par\Needspace{8\baselineskip}\addvspace{2.2ex}%
  \refstepcounter{part}\addcontentsline{toc}{part}{\thepart\enspace #1}%
  \noindent{\color{lowerline}\large\bfseries \thepart\enspace #1\par}\nobreak
  \vspace{.5ex}\hrule height .35pt\nobreak
}`]])
await eval(load('tx'))("road",S`
\begin{table}[ht]
\centering
\small
\renewcommand{\arraystretch}{1.13}
\begin{tabular*}{\linewidth}{@{}l@{\extracolsep{\fill}}lr@{}}
 \toprule
 \textbf{Notation} & \textbf{Meaning} & \textbf{Definition}\\
 \midrule
 $g(t),\dd_t(u)$ & Time constant~$\mu(1,t)$ and its second difference & \eqref{intro:second}\\
 $D_N(i,j), F_{N,q}(i)$ & Strip distance and minimum with a terminal tilt & \eqref{b:D}, \eqref{c:flat}\\
 $R(s,t),\Rbar(s,t)$ & Cost scale and its majorant & \eqref{u:R}\\
 $\zeta,\ell_t$ & Gradient of~$\mu$ and supporting form at~$(1,t)$ & \eqref{u:gradmu}\\
 $P(v),p$ & Transverse coordinate~$v_2-tv_1$ and slope~$g'(t)$ & \eqref{d:tangent}\\
 $Q_s,W_s,u_s$ & Cost, transverse and angular scales at length~$s$ & \eqref{d:units}\\
 $A(\pi),K(l,y)$ & Cost and norm after subtracting the support & \eqref{d:red}, \eqref{g:shape}\\
 $\psi(p),t_p$ & Minimum of~$g(t)-pt$ and its location & \eqref{g:dual}\\
 $n,L,N,d$ & Reference length, layer length, strip length, shift & \eqref{h:sizes}, \eqref{h:long}\\
 $U_A,U_B,\Delta$ & Two priced minima and their difference & \eqref{h:U}\\
 $\mathcal R,\Gamma_{n,t}$ & Response and its coefficient & \eqref{h:resp}, \eqref{R}\\
 $X_o,Y_o$ & Signed contribution and first agreement at a cut & \eqref{i:X}, \eqref{i:Y}\\
 $\mathfrak m$ & Weighted measure on pairs of sites and samples & \eqref{x:measure}\\
 \bottomrule
\end{tabular*}
\end{table}`)
await M('doubling',[[S`Theorem~\ref{w:natural} extends to fixed bounded slopes.`,S`\paragraph{Conventions for Parts III--V.}
Theorem~\ref{w:natural} extends to fixed bounded slopes.`],[S`Constants can depend on the chosen interval when it is enlarged. From now on we use the tangent`,S`Constants may depend on the slope interval when it is enlarged. With~$P(v)=v_2-tv_1$, write`]])
await M('windows',[[S`\Rbar(n,t)\asymp R(n,t)\asymp\sqrt{\Var[T_{n,t}]}`,S`\Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2`],[S`More generally~$\dd_t(u)\asymp u^p$ gives variance of order~$n^{2(p-1)/(2p-1)}$ by~\eqref{u:R}. For the converse use`,S`For the reverse implication set`]])
await eval(load("b"))("wc -l src/road.tex; grep -onE '.*(angle|P\\(v\\)).{0,52}' src/doubling.tex|head -2|cut -c1-220; grep -nE '\\\\(newcommand|renewcommand).*part' src/00.tex; grep -nE '\\\\label\\{g:dual' src/profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:





127 src/road.tex
12:Unless otherwise specified,~$|t|\le1$. Constants may depend on the slope interval when it is enlarged. With~$P(v)=v_2-tv_1$, write
14: p=g'(t)\,,\qquad \ell_t(v)=g(t)v_1+p P(v)\,,\qquad
80:\renewcommand*\l@part[2]{\par\addvspace{.7em}\noindent\textbf{#1}\par\nobreak\smallskip}
81:\begin{equation}\label{g:dual}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:39:38</summary>

````text
<current_time_reminder>It is 2026-12-13 13:39:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:39:45*

````text
exec
await eval(load("b"))("ls -al ../references|head -25; tail -7 src/firstsmooth.tex; grep -onE '.{0,14}20(2[0-9]|1[0-5]).{0,28}' ../references/geodesics.txt |head -12; cat src/flatness.tex|sed -n '68,93p'; grep -nE '\\\\label\\{g:dual' -A4 src/profiles.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

total 2700
drwxr-x---+  2 scott scott    4096 Dec 13 01:41 .
drwxr-x---+ 10 scott scott   12288 Dec 13 12:54 ..
-rw-r-----+  1 scott scott 1052967 Dec 13 01:41 geodesics.pdf
-rw-r-----+  1 scott scott  484846 Dec 13 01:41 geodesics.txt
-rw-r-----+  1 scott scott  864222 Dec 13 00:35 strict.pdf
-rw-r-----+  1 scott scott  339553 Dec 13 00:35 strict.txt
 p=g'(t)\,,\qquad \ell_t(v)=g(t)v_1+p(v_2-tv_1)\,.
\end{equation}
Thus~$\ell_t$ is the supporting form~$\zeta(1,t)$ acting on~$v$. From here on~$p$ denotes this derivative whenever~$t$ is fixed, replacing the symmetric secant of~\eqref{u:width}. Unless stated otherwise we return to ordinary strips, with~$\mv=\mu(e_2)$. Uniformly for~$|t|\le1$,
\begin{equation}\label{u:vert}
 |g'(t)|\le \mv-4\kappa
\end{equation}
for some~$\kappa>0$. Indeed differentiability at the coordinate axes implies~$\mu(1,1)<2\mv$, since equality would give the support~$(\mv,\mv)$ at~$e_1$ as well as~$(\mv,0)$. By symmetry~$g'(1)=\mu(1,1)/2$. Use monotonicity and reflection.
12:     OpenAI (2026) proved these for Gamma and
13:ghts, OpenAI (2026)
50:f 28 November 2026.
88: In September 2026, OpenAI released
89:irst, OpenAI [2026a], proved that B has no cor
91:OpenAI [2026b], stated that for independ
223:017]. OpenAI [2026a] proved differentiability 
232:em of OpenAI [2026a]. In Part I it makes every
239:em of OpenAI [2026a]
254:lity. OpenAI [2026b] stated that under A1 ther
256:ed in OpenAI [2026b, Theorem 2.3].
264:em of OpenAI [2026b]; its
\end{equation}
with the following choices.
\begin{enumerate}
\item Assuming~$(\cts_a)$ for any fixed~$a>0$, take~$M(l)=l/(\log l)^4$ and~$L(l)=10\log l$.
\item Assuming~$(\cts_{200})$, take~$M(l)=1$ and~$L(l)$ a sufficiently large fixed constant.
\end{enumerate}
\end{lemma}

\begin{proof}
Write~$L=L(l)$, $M=M(l)$ and~$u=U_q(l)$. Suppose~\eqref{f:shrinkbd} fails at arbitrarily large~$l$, with~$\epsilon\in(0,1/10)$ to be chosen. Then for~$\eta=2\epsilon/M$,
\begin{equation}\label{f:early}
 U_q(l-L)-u\le\eta u\,,\qquad
 U_q(j)\le 2\exp(l-L-j) u\quad (l_0\le j\le l-L)\,.
\end{equation}
Take~$L\ge2$. At either slope~$s=t_\pm(l)$ and for~$v\ge 2\eta u$,
\begin{equation}\label{f:rise}
 \dd_s(v)/v\ge c \exp(-l+L)\,.
\end{equation}
Indeed the derivative on the outward side changes by at least~$\exp(-l+L)-\exp(-l)$ within distance~$\eta u$. Integrate the remaining part, using nonnegativity of the tangent remainder on the other side. Likewise for~$l_0\le j\le l-L$, $v\ge 2U_q(j)$ gives~$\dd_s(v)/v\ge c \exp(-j)$.

Choose
\begin{equation}\label{f:select}
 n=\left\lceil \exp(2l-L)/u\right\rceil\,,\qquad
 w=nu\,,\qquad Q=\sqrt w\,,\qquad t=\tfrac12(t_+(l)+t_-(l))\,.
\end{equation}
Then~$l\le\log n\le7l$ and~$n^{1/8}\le w\le Cn$ by~\eqref{f:widthbd}. The endpoints in~\eqref{f:interval} are~$t_\pm(l)$ and their derivatives differ by~$2\exp(-l)$. Thus~\eqref{f:interval} holds and~$E\le 2nu\exp(-l)\le C Q \exp(-L/2)$.
81:\begin{equation}\label{g:dual}
82- \psi(
… [354 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:39:45</summary>

````text
<current_time_reminder>It is 2026-12-13 13:39:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:40:08*

````text
exec
store("figWidths",String.raw`\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.08cm,y=.78cm,font=\small]
 \fill[window!45] (0,-1.65) rectangle (9.5,1.65);
 \fill[window] (0,-.52) rectangle (9.5,.52);
 \fill[upperline!16] (1.55,-1.65) rectangle (2.25,1.65);
 \fill[upperline!16] (7.25,-1.65) rectangle (7.95,1.65);
 \foreach \y/\h in {1.65/{q+\exp(L-l)},.52/{q+\exp(-l)},0/q,-.52/{q-\exp(-l)},-1.65/{q-\exp(L-l)}}{
  \draw[thin,guide] (0,\y)--(9.5,\y);
  \node[left=3pt] at (0,\y) {$\h$};}
 \draw[pathA] (1.12,-2.14) .. controls (1.34,-1.94) and (1.45,-1.8) .. (1.55,-1.65)
  .. controls (1.85,-1.20) and (1.95,-.75) .. (2.25,-.52)
  .. controls (2.93,0) and (3.85,-.16) .. (4.72,0)
  .. controls (5.42,.13) and (6.59,.04) .. (7.25,.52)
  .. controls (7.56,.75) and (7.65,1.20) .. (7.95,1.65)
  .. controls (8.05,1.8) and (8.16,1.94) .. (8.38,2.14)
  node[right,lowerline] {$g'$};
 \foreach \a/\b/\v in {1.55/-1.65/-3.03,2.25/-.52/-2.27,7.25/.52/-2.27,7.95/1.65/-3.03}{
  \draw[trace] (\a,\b)--(\a,\v);
  \node[markpoint] at (\a,\b){};}
 \foreach \a/\b/\y/\n in {2.25/7.25/-2.27/{U_q(l)},1.55/7.95/-3.03/{U_q(l-L)}}{
  \draw[<->,>=Stealth,guide] (\a,\y)--(\b,\y) node[midway,fill=white,inner sep=2pt] {$\n$};}
\end{tikzpicture}
\caption{The widths in~\eqref{f:West}. If~$U_q(l-L)$ is barely larger than~$U_q(l)$, the two shaded vertical strips are narrow. In each,~$g'$ traverses a range of size~$\exp(L-l)-\exp(-l)$. This forces a large second difference at both ends of the smaller interval.}\label{fig:widths}
\end{figure}`)
await eval(load("multiEdit"))("flatness",[[String.raw`\begin{lemma}\label{f:shrink}`,load("figWidths")+String.raw`

\begin{lemma}\label{f:shrink}`],[String.raw`Take~$L\ge2$. At either slope`, String.raw`The first bound confines the rise of~$g'$ to the two narrow intervals in Figure~\ref{fig:widths}. The second controls the earlier levels that enter~$\Rbar$. Take~$L\ge2$. At either slope`]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:40:08</summary>

````text
<current_time_reminder>It is 2026-12-13 13:40:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:40:45*

````text
exec
store("figLayers",String.raw`\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.02cm,y=.90cm,font=\small]
 \fill[guide!7] (-3.35,-1.92) rectangle (0,1.92);
 \foreach \x in {0,3.4,6.8}{\fill[window!70] (\x,-1.92) rectangle +(1.7,3.84);}
 \draw[thin,guide] (-3.35,-1.92) rectangle (8.5,1.92);
 \foreach \x in {0,1.7,3.4,5.1,6.8}{\draw[guide] (\x,-1.92)--(\x,1.92);}
 \foreach \a/\b/\n in {-3.35/0/n,0/8.5/N}{
  \draw[<->,>=Stealth,guide] (\a,2.30)--(\b,2.30) node[midway,fill=white,inner sep=2pt] {$\n$};}
 \node[markpoint] at (-3.35,0) {};
 \draw[trace] (-3.35,0)--(-2.87,.17)--(-2.17,.03)--(-1.72,.38)--(-.87,.21)--(0,1.11);
 \draw[trace] (-3.35,0)--(-2.9,-.31)--(-2.32,-.2)--(-1.9,-.4)--(-.82,-.26)--(0,-.31);
 \foreach \y in {.85,1.11,1.37}{\node[circle,inner sep=1.6pt,fill=upperline] at (0,\y) {};}
 \foreach \y in {-.57,-.31,-.05}{
  \node[circle,inner sep=1.6pt,fill=lowerline] at (0,\y) {};
  \node[circle,inner sep=1.35pt,draw=lowerline,fill=white] at (0,\y-1.04) {};}
 \draw[flow,lowerline] (-.40,-.40)--(-.40,-1.36) node[midway,left] {$d$};
 \node[above right,upperline] at (.09,1.10) {$B,\ f_B+c$};
 \node[above right,lowerline] at (.08,-.24) {$A,\ f_A$};
 \node[right,lowerline] at (.08,-1.33) {$A-d$};
 \draw[pathB] (0,1.11)--(.62,.85)--(1.05,1.02)--(1.7,.76)--(2.15,1.13)--(2.7,.74)--(3.4,.95)--(4.09,.77)--(4.47,.40)--(5.1,.55);
 \draw[pathA] (0,-.31)--(.32,-.48)--(1,-.38)--(1.7,-.85)--(2.13,-.33)--(2.60,-.41)--(3.4,-.14)--(4.08,.38)--(4.47,.40)--(5.1,.55);
 \draw[saving,line width=1.45pt] (4.47,.40)--(5.1,.55)--(5.76,.18)--(6.51,.50)--(6.8,.31)--(7.23,.54)--(7.8,.27)--(8.5,.71);
 \node[markpoint] at (8.5,.71){};
 \node[right] at (8.5,.71) {tilt $q$};
 \draw[<->,>=Stealth,guide] (3.4,-1.35)--(5.1,-1.35) node[midway,fill=white,inner sep=2pt] {$L$};
 \node[below] at (-1.68,-2) {joining strip};
 \node[below] at (4.25,-2) {independent layers};
\end{tikzpicture}
\caption{The experiment in Theorem~\ref{h:response} takes place to the right of the two groups. We delay~$B$ by~$c$ and compare the filled starts of~$A$ with the open starts below, carrying their prices with them. Each path receives credit~$q$ per unit of net height gained. The strip on the left supplies the prices in Section~\ref{j:sec}.}\label{fig:layers}
\end{figure}`)
await eval(load("multiEdit"))("response",[[String.raw`The expectations are at fixed length~$N$. Define`,String.raw`The expectations are at fixed length~$N$ (Figure~\ref{fig:layers}). Define`],[String.raw`\begin{theorem}[Response]`,String.raw`\begin{theorem}[Response]`+"\n".slice(1)],[String.raw`One coefficient works`,load("figLayers")+String.raw`

One coefficient works`]])
await eval(load("b"))("grep -nE 'label\\{h:response|^One coefficient|\\^\\{20\\}' src/response.tex | head; wc -l src/road.tex; git -C /home/scott/FPP-fluctuations status -sb")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


10: n=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad
60:\begin{theorem}[Response]\label{h:response}
100:One coefficient works for all tilts in~\eqref{h:window}. We deduce Theorem~\ref{th:main} from~\eqref{R} before proving it in Sections~\ref{i:sec}--\ref{x:sec}. We assume neither a value nor a sign for~$\Gamma_{n,t}$.
127 src/road.tex
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:40:45</summary>

````text
<current_time_reminder>It is 2026-12-13 13:40:45 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:40:51 UTC

I’ve added a graph of \(g'\) for the two-scale comparison and a diagram of the two groups of starts in the layered strip. I’ll build the paper at low priority and inspect both figures, the contents page, and the new notation table.

*Tool call — 2026-12-13 13:40:53*

````text
exec
store("reviewbuild",`async (ms=7000)=>await eval(load('b'))("set -o pipefail; bash run.sh all | grep -v '^unused'; grep -nE 'label\\\\{(fig:|u:record|th:main|main:|b:length|j:dyadic|j:log)' out/planar.aux|cut -c1-52",800,ms)`)
await eval(load("reviewbuild"))(620)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

planar words 46612 lines 5306 labels 599
)
LaTeX Font Info:    Trying to load font information for U+msb on input line 106
.
(/usr/share/texlive/texmf-dist/tex/latex/amsfonts/umsb.fd
File: umsb.fd 2013/01/14 v3.01 AMS symbols B
) (/usr/share/texlive/texmf-dist/tex/latex/microtype/mt-msb.cfg
File: mt-msb.cfg 2005/06/01 v1.0 microtype config. file: AMS symbols (b) (RS)
)
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <10.95> on input line 111.
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <8> on input line 111.
LaTeX Font Info:    External font `lmex10' loaded for size
(Font)              <6> on input line 111.
[1

{/var/lib/texmf/fonts/map/pdftex/updmap/pdftex.map}] (./planar.toc
./planar.toc:16: Undefined control sequence.
l.16 \tocheading
                 {Moving the starting points} 
Here is how much of TeX's memory you used:
 27380 strings out of 478287
 509464 string characters out of 5849290
 841835 words of memory out of 5000000
 44992 multiletter control sequences out of 15000+600000
 551692 words of font info for 138 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 100i,9n,104p,1003b,337s stack positions out of 5000i,500n,10000p,200000b,80000s

./planar.toc:16:  ==> Fatal error occurred, no output PDF file produced!
24:\newlabel{th:main}{{A}{1}{Fluctuations and curvat
25:\newlabel{main:size}{{1.1}{1}{Fluctuations and cu
26:\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:40:53</summary>

````text
<current_time_reminder>It is 2026-12-13 13:40:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:40:57*

````text
exec
await eval(load("b"))("mkdir -p edit/oldaux; for f in out/planar.{aux,toc,fdb_latexmk,out}; do if test -f \"$f\"; then mv \"$f\" edit/oldaux/; fi; done")
await eval(load("reviewbuild"))(650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:



66947
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:40:58</summary>

````text
<current_time_reminder>It is 2026-12-13 13:40:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:40:58</summary>

````text
<command_sessions>running 66947</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:41:03*

````text
exec
text(await tools.write_stdin({session_id:66947,chars:"",yield_time_ms:1000,max_output_tokens:755}))
await eval(load("b"))("sed -n '48,52p' ../references/geodesics.txt; head -10 ../../../checks/Curvature.txt; tail -7 out/planar.log; grep -onE '.*(Underfull|Overfull|Warning).*' out/planar.log |head -12")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

{"chunk_id":"da8d0d","wall_time_seconds":0.000005891,"exit_code":0,"original_token_count":507,"output":"planar words 46612 lines 5306 labels 599\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nPackage hyperref Warning: Token not allowed in a PDF string (Unicode):\nOutput written on planar.pdf (119 pages, 1106894 bytes).\nPages:           119\nFile size:       1106894 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords on t\n61:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n109:\\newlabel{fig:arms}{{2}{10}{The graph after cont\n181:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n221:\\newlabel{fig:tilt}{{3}{24}{Extension in the ori\n299:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n333:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n521:\\newlabel{fig:pairs}{{6}{68}{A pair charged by b\n549:\\newlabel{fig:layers}{{7}{72}{The experiment in \n588:\\newlabel{j:dyadic}{{23.14}{77}{Comparison on su\n589:\\newlabel{j:log}{{23.15}{77}{Comparison on succe\n590:\\newlabel{main:shape}{{23.16}{77}{Comparison on \n604:\\newlabel{fig:jump}{{8}{79}{The same piece in th\n686:\\newlabel{fig:forcing}{{9}{91}{A pair witnessing\n706:\\newlabel{fig:offset}{{10}{94}{Three choices of \n769:\\newlabel{fig:target}{{11}{105}{Controlling the \n795:\\newlabel{fig:four}{{12}{110}{The four prescribe\n815:\\newlabel{fig:splice}{{13}{113}{Splicing at a co\n838:\\newlabel{fig:nested}{{14}{117}{Two radii, with \n"}
Part IV. Stationary weights: absence of bigeodesics                                                          67

Date: Draft of 28 November 2026.
                                                      1
2                            SCOTT ARMSTRONG AND AHMED BOU-RABEE
          CURVATURE AND VARIANCE IN LATTICE FIRST-PASSAGE
                          PERCOLATION

                             SCOTT ARMSTRONG AND AHMED BOU-RABEE


       Abstract. We prove that, in first-passage percolation on Zd with d ≥ 2 and time constant µ,
                                                                       1
       the passage time T (0, x) satisfies E[exp(|T (0, x) − µ(x)|/|x| 2 (1−ε) )] ≤ C for some ε > 0 in every
       direction in which the limit shape is c
… [1106 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:03</summary>

````text
<current_time_reminder>It is 2026-12-13 13:41:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:03</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:41:08*

````text
exec
await eval(load("b"))("sed -n '921,931p' out/planar.log; for p in 5 6 40 72; do pdftotext -layout -f \"$p\" -l \"$p\" out/planar.pdf - |grep -nE 'Figur|Notation |cost and norm|^ *g\\(|^ *[0-9]+[ .]|Definition' |head -7; done")
await eval(load("bv"))([2,5],635,"planar")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                removing `\leavevmode@ifvmode' on input line 350.


Package hyperref Warning: Token not allowed in a PDF string (Unicode):
(hyperref)                \kern 5.47499pt
(hyperref)                replaced by space on input line 350.

[8]
LaTeX Font Info:    Trying to load font information for OT1+lmss on input line 
1:1 Introduction                                                                                     5
1:2 Passage times and crossings                                                                           6
7:Notation                   Meaning                                                           Definition
8:g(t), dt (u)               Time constant µ(1, t) and its second difference                           (1.3)
25:2     Passage times and crossings
49:                                           0 ≤ a(z) − µ(z) ≤ C n log(2 + n) .                       (2.4)
1:13 How flat can the shape be?                                                                              40
15:Figure 5. The widths in (13.6). If Uq (l − L) is barely larger than Uq (l), the two shaded vertical strips are
20:  2. Assuming (C200 ), take M (l) = 1 and L(l) a sufficiently large fixed constant.
26:The first bound confines the rise of g ′ to the two narrow intervals in Figure 5. The second controls
1:22 The response to separating two groups of starts                                                    72
15:Figure 7. The experiment in Theorem 22.1 takes place to the right of the two groups. We delay B by c
20:22.3    The cost of imposing cuts
27:                    0 ≤ S(x, y) + ℓt (y − x) − T (x, y) ≤ C(s/L)L1/64                   (22.11)
47:22.4    Exchanging distance for Gaussian variance



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:08</summary>

````text
<current_time_reminder>It is 2026-12-13 13:41:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:41:14*

````text
exec
let f=eval(load('figv'));for(let [p,h] of [[6,342],[40,273],[72,279]])await f("planar",p,55,h,1.58,"out")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:14</summary>

````text
<current_time_reminder>It is 2026-12-13 13:41:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:41:23*

````text
exec
await eval(load("b"))("sed -n '119,181p' src/contact.tex; head -23 src/change.tex; sed -n '72,125p' src/change.tex; grep -onE '.{0,55}(1\\.1|1\\.7|Mh|\\\\equiv).{0,75}' src/rate.tex",2210)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3067)
Total output lines: 136

\caption{The graph after contraction, before adding the exterior vertex. The vertices~$x,y$ represent the two balls. Each black dot represents a pair of arms joined outside the strip. In any planar drawing one of the three dots is separated from the outer face.}\label{fig:arms}
\end{figure}

\subsection{Replacing an exceptional square}\label{c:regular}

Local estimates at a contact must allow for selection of the site by the paths. We pay for this by increasing~$h$. Write~$B(x,r)$ for the closed square in maximum norm~$\mx\cdot$, intersected with the strip. For small fixed~$\epsilon_*>0$ impose at large dyadic~$r$, for all~$u,v\in B(x,r)$,
\begin{equation}\label{c:coarse}
 \mu(v-u)-\epsilon_* r\le d(u,v)\le C r\,.
\end{equation}
Use prescribed paths inside the square for the upper test. Test the lower bound inside~$B(x,C_*r)$, excluding also paths from the smaller square to the outer boundary of cost below the norm diameter of the smaller square. For large~$C_*$ the failure probability is~$C\exp(-c_1 r)$ by~\eqref{b:length}--\eqref{b:tail}. Say~$x$ is regular from~$r$ if these local tests hold at all dyadic radii at least~$r$.

\begin{lemma}[Replacement]\label{c:erase}
Let~$r\ge h$ be large and dyadic. For each vertex~$x$ let~$\mathcal E_x$ depend only on edges internal to~$B(x,C_* r)$, be independent of the lag in its definition and have probability at most~$\epsilon$. Then
\begin{equation}\label{c:erasebd}
 \int_\R\sum_x\PP\big(E_x(h,c),\ x\text{ regular from }2r,\ \mathcal E_x\big)\,\diff c
 \le C\epsilon\big(r^3+J(Cr)\big)\,.
\end{equation}
The size constant~$C_*$ can be increased, changing~$C$.
\end{lemma}
\begin{proof}
Within distance~$C_4 r$ of either singleton start or end of~$I$ use~\eqref{c:band} directly, giving~$C\epsilon r^3$. Elsewhere fix the lag and the exterior. Suppose one filling realizes the event on the left. With conditional probability at least~$1/2$ a fresh filling connects all pairs in the enlarged square at cost~$\le C_5 r$, by~\eqref{b:pres}. We claim that every such filling gives~$E_x(Cr,c)$.

The old upper test at a larger radius gives the same cost bound, allowing excursions. Replacing between first and last visits therefore changes distances, $D,V,U$ by at most~$C_5 r$ each. It remains to find strict witnesses. The old ones are within~$C_6r$ by the lower tests, and first arrival at the square in either field takes until at least~$D(x)-C_5 r$ in old notation. If both strict prefixes start farther than~$B r$ away, stop them at distance~$Br/2$. For large~$B$ these arrivals precede that first arrival by~\eqref{c:coarse}, retaining strict types and within new time~$Cr$ of~$x$.

Otherwise take~$C_4>B$ so we are in the interval case. For~$i_*$ nearest~$x_2$ in~$I$ and~$G=\min(G_1,G_2+c)$ we have~$D(x)\le G(i_*)+C_B r$. Both starts are within~$C'_B r$ of~$x$. Indeed for~$l=|i-i_*|$ each prefix cost
… [5990 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:23</summary>

````text
<current_time_reminder>It is 2026-12-13 13:41:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:41:37*

````text
exec
const S=String.raw,M=eval(load('multiEdit')), L=eval(load("onelines"))
await M('00',[[S`\addcontentsline{toc}{part}{\thepart\enspace #1}`, S`\addcontentsline{toc}{part}{\thepart\texorpdfstring{\enspace}{ }#1}`]])
await L('road',[
 ["Take an independent reference",S`Now take a second, independent experiment. An exchange that preserves exterior prices up to additive constants interchanges the signed and unit contributions. This gives the cancellation in~\eqref{i:exchange}. To match the prices exactly we bring paths close, force an intersection in unchanged layers and interchange their remaining pieces there. The radius is chosen from the weights. Section~\ref{x:sec} arranges that a second exchange selects the same radius and restores both samples.`],
 ["The proof of the response formula",S`Move the displacement through the strip one layer at a time. This writes the left side as a sum of signed contributions near places where the families approach. For the right side, follow the two optimizers until they first agree at a layer boundary and record a unit contribution there.`]
])
await M('response',[[S`\node[above right,upperline] at (.09,1.10) {$B,\ f_B+c$};`,S`\node[left,upperline] at (-.03,1.35) {$B$};
 \node[above,upperline] at (.85,1.12) {$f_B+c$};`],[S`\node[above right,lowerline] at (.08,-.24) {$A,\ f_A$};`,S`\node[left,lowerline] at (-.03,-.03) {$A$};
 \node[above,lowerline] at (.85,-.24) {$f_A$};`],[S`--(4.47,.40)--(5.1,.55);`,S`--(4.47,.40);`,2]])
await eval(load("te"))("flatness",s=>s.replace(load("figWidths")+"\n\n","").replace(S`\begin{proof}
Write~$L=L(l)`,load("figWidths")+S`

\begin{proof}
Write~$L=L(l)`))
await eval(load("b"))("grep -nE 'label\\{(r:|d:)|K_0|C_7' src/{rate,change}.tex|head -37|cut -c1-163; sed -n '139,170p' src/contact.tex|cut -c1-174")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:





src/rate.tex:5:\subsection{The cost of a small saving}\label{r:rate}
src/rate.tex:8:\begin{equation}\label{r:I}
src/rate.tex:13:\begin{equation}\label{r:quad}
src/rate.tex:18:\begin{equation}\label{r:flat}\tag{$\mathsf I_K$}
src/rate.tex:23:\begin{proposition}\label{r:initial}
src/rate.tex:29:\begin{lemma}\label{r:cover}
src/rate.tex:50:\begin{lemma}\label{r:tilt}
src/rate.tex:52:\begin{equation}\label{r:tiltbd}
src/rate.tex:79:\subsection{A finite crossing}\label{r:finite}
src/rate.tex:86:\begin{lemma}\label{r:tube}
src/rate.tex:106:\subsection{The two probabilities}\label{r:one}
src/rate.tex:109:\begin{equation}\label{r:choice}
src/rate.tex:115:\begin{proposition}\label{r:onevstwo}
src/change.tex:3:\begin{proposition}\label{d:imp}
src/change.tex:11:Suppose~$N\ge10\ell$. Put~$B_x=B(x,K_0\ell)$, $K_0\ge10$ large. Test all pairs~$u,w\in B_x$.
src/change.tex:17:\begin{equation}\label{d:rare}
src/change.tex:25:\begin{lemma}\label{d:find}
src/change.tex:27:\begin{equation}\label{d:avoid}
src/change.tex:37:\subsection{The gain and the last arrival}\label{d:gain}
src/change.tex:40:\begin{equation}\label{d:old}
src/change.tex:48:\begin{lemma}\label{d:activate}
src/change.tex:52:\item For a fixed~$C_7$,
src/change.tex:53:\begin{equation}\label{d:gained}
src/change.tex:54: D'(p)+V'(p)\le U-S+C_7 h\,.
src/change.tex:57:\begin{equation}\label{d:threshold}
src/change.tex:58: U-S+(C_7+5)h\,,
src/change.tex:72:\begin{equation}\label{d:middle}
src/change.tex:73: \mu(v_2-v_1)-S+(C_7+7+3C_0)h\le\mu(v_2-v_1)-S+M h\,.
src/change.tex:75:This is at most~$C_9\ell$ with~$C_9$ depending only on the norm. An exit from~$B_x$ after leaving the tube would cost at least~$(K_0-3)\ell\min_{
src/change.tex:88:\begin{equation}\label{d:marked}
src/change.tex:95:Take~$m=\lfloor U-S+(C_7+2)h-U'\rfloor$ on success. Then~$h\le m\le C_{13}\ell$ and~$p\in\mathcal A'_m$. For any~$q\in\mathcal A'_m$ its witnesse
src/change.tex:98:\begin{equation}\label{d:marktotal}
src/change.tex:103:\begin{equation}\label{d:goodcontrib}
src/change.tex:115:\begin{equation}\label{d:rec}
Within distance~$C_4 r$ of either singleton start or end of~$I$ use~\eqref{c:band} directly, giving~$C\epsilon r^3$. Elsewhere fix the lag and the exterior. Suppose one filli

The old upper test at a larger radius gives the same cost bound, allowing excursions. Replacing between first and last visits therefore changes distances, $D,V,U$ by at most~

Otherwise take~$C_4>B$ so we are in the interval case. For~$i_*$ nearest~$x_2$ in~$I$ and~$G=\min(G_1,G_2+c)$ we have~$D(x)\le G(i_*)+C_B r$. Both starts are within~$C'_B r$ 

Thus whenever the conditional probability on the left is positive it is at most~$\epsilon$ and the enlarged contact has conditional probability at least~$1/2$. Average and su
\end{proof}

\subsection{Moving the starting points}\label{c:move}

Let~$H_x$ be one plus the sum of weights internal to~$B(x,10)$. Theorem~\ref{c:main} implies
\begin{equation}\lab
… [1191 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:37</summary>

````text
<current_time_reminder>It is 2026-12-13 13:41:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:41:43*

````text
exec
await eval(load("b"))("sed -n '29,34p;111,132p' src/rate.tex; head -10 src/change.tex; sed -n '25,32p;61,68p' src/change.tex; sed -n '8,17p;154,178p' src/contact.tex; head -8 src/firstsmooth.tex",1390)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1753)
Total output lines: 95

\begin{lemma}\label{r:cover}
Fix~$C_0<\infty$. Let~$0<\eta<1/10$ and~$\log n\ge C\eta^{-2}$. There is a deterministic collection of edge sets, grouped by the scales~$l=n2^{-j}$ in~$[n^{1/10},n^{1/5}]$, with the following properties.
\begin{enumerate}
\item Every lattice path of at most~$C_0 n$ steps starting at zero is contained in some member.
\item At a fixed scale~$l$ there are at most~$\exp(C(n/l)\log(C/\eta))$ members and each contains at most~$C n\eta l$ edges.
\end{enumerate}
 \ell=\lceil L h\rceil\,.
\end{equation}
We will use the estimates for any sufficiently small~$\xi$, chosen after the fixed geometric constants. In particular~$h\ge L^{C_1}$ for as large a fixed~$C_1$ as is needed in the proof.

\begin{proposition}\label{r:onevstwo}
Fix~$M\ge1$. For each~$z$ with~$\mx{z}=\ell$ there is~$2M h\le S\le\mu(z)/2$ with both properties below.
\begin{enumerate}
\item With probability at least~$\exp(-1.1b h)$ there is a path from~$0$ to~$z$ in~$\mathcal T(z,h)$ of cost at most~$\mu(z)-S+h$.
\item With probability at most~$\exp(-1.7b h)$ there are two edge-disjoint paths, each between some~$u,w\in\mathcal T(z,h)$ and of cost at most~$\mu(w-u)-S+M h$. Their endpoints may differ and they may leave the tube.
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
\section{Locating a contact after a local change}\label{redraw}

\begin{proposition}\label{d:imp}
Under~\eqref{U}, $(\mathsf I_K)$ implies~$(\cts_a)$ for each~$0<a<K$.
\end{proposition}

Together with Proposition~\ref{r:initial} this proves Theorem~\ref{c:main}. Keep~\eqref{r:choice}. We redraw a square on a minimizing tail. We want its old distances within~$O(h)$ of the norm. Failure at a given square can be more likely than the saving we seek, so we search along a much longer piece of the tail.

\subsection{Where to make the change}

\begin{lemma}\label{d:find}
For~$R\ge100\ell$ the probability of a path of vertices which are not good in~$B(p,2R)$ of diameter at least~$R/2$ is at most
\begin{equation}\label{d:avoid}
 C\exp(-c_1 R/L^{C_3})\,.
\end{e…363 tokens truncated…\ge2h$, or at~$r=h$ with event~$H_x>h/2$ if regular from~$2h$. The boun
… [2709 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:41:43</summary>

````text
<current_time_reminder>It is 2026-12-13 13:41:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:42:12*

````text
exec
const S=String.raw,M=eval(load('multiEdit')), L=eval(load("onelines"))
await M('basic',[
 [S`We work under~\eqref{U}. Constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. Where~$c$ denotes a time lag we use~$c_1,c_2,\ldots$ for small constants.`, S`Throughout the paper we assume~\eqref{U}. Positive constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. We use numbered constants locally, in particular~$c_1,c_2,\ldots$ when~$c$ denotes a delay.`],
 [S`By Kesten's length bound~\cite[Proposition~5.8]{K86}, see also~\cite[p.~77]{ADH},`, S`By Kesten's length bound~\cite[Proposition~5.8]{K86},`],
 [S`See also~\cite{HR}.`,S`This is the planar case of the chord partition argument based on the Hobby--Rice theorem~\cite{HR}.`],
 [S`For all~$v$,`, S`For every~$v\in\R^2$,`],
 [S`Test the walk in the increased weights. Conversely, apply Jacquet's theorem`,S`The assertion about a walk follows by testing it in the increased weights. For the norm comparison apply Jacquet's theorem`],
 [S`Before proving differentiability we also use strips~$0\le l\le N$ in unimodular coordinates~$(l,j)$ with steps`,S`Near the diagonal the tilt along the face of an ordinary strip may be too large for the estimates of Section~\ref{contacts}. We also use oblique strips~$0\le l\le N$ with~$(l,j)=(x_1+\epsilon x_2,x_2)$. In these coordinates the steps are`]
])
await M('contact',[
 [S`Allow the path to choose its destination, giving it credit~$q$ per unit of vertical displacement. The flat cost`,S`A path starts at~$s_i$ and chooses any point on the opposite face. It receives a credit~$q$ per unit of net height gained. We call the minimum a \emph{flat cost} because the destination is free after subtracting the linear tilt. The process`],
 [S`is stationary in~$i$. The following estimate will determine the transverse scale.`,S`is stationary in~$i$. The following estimate determines the transverse scale. We prove it at the end of this section using Theorem~\ref{c:main}.`],
 [S`Raise the first start by one and write~$u_1'=F_{N,q}(i+1)$. By stationarity and square integrability,`, S`Raise the first start by one and write~$u_1'=F_{N,q}(i+1)$. By stationarity and square integrability (justified below~\eqref{c:apriori}),`],
 [S`It will be useful to move a whole interval of starts. On a finite integer interval~$I$ give each~$s_i$ two offers, $G_1(i)$ and~$G_2(i)+c$, and each~$z_j$ an additional cost~$f_0(j)$.`,S`We now allow prices on both faces. On a finite integer interval~$I$ give each~$s_i$ two offers, $G_1(i)$ and~$G_2(i)+c$. A path pays the offer it accepts and a terminal price~$f_0(j)$ at~$z_j$.`],
 [S`We prove this in Sections~\ref{rates} and~\ref{redraw}. For fixed starts and strip,`, S`Sections~\ref{rates} and~\ref{redraw} prove this estimate. In~\eqref{c:integrable} a contact at allowance~$h$ will cost a factor~$\exp(-c_1 h)$, so any subexponential bound on~$J(h)$ would suffice. The logarithmic power will matter in Section~\ref{s:orient}.

For fixed starts and strip we have the preliminary bound`],
 [S`Within distance~$C_4 r$`,S`We keep the weights outside the square fixed. The point is to recover both strict types after resampling. Far from the starts we can keep two old witnesses. Near the starts we use the order of the offers.

Within distance~$C_4 r$`],
 [S`Elsewhere fix the lag and the exterior.`,S`Elsewhere fix the lag.`],
 [S`For almost every lag, almost surely the first finalized endpoint and its strict type are known before revealing each edge.`,S`For almost every lag there are almost surely no ties between types. Before we read an edge we know which of its endpoints is finalized first and its strict type.`],
 [S`any old minimizing path`,S`any minimizing path in the old field`],
 [S`Let~$U'$ be the new minimum, in a field to be coupled with the old one.`,S`We couple the original field of weights with a new field for the displaced problem. Write~$U'$ for the new minimum.`]
])
await L("contact",[["The old upper test",s=>s.replace(/(?<![A-Za-z\\])B/g,"M")],["Otherwise take~$C_4",s=>s.replace(/(?<![A-Za-z\\])B/g,"M")]])
await eval(load("b"))("grep -nE '^The old upper|Otherwise take|^For all.*R\\^' src/{contact,basic}.tex | head -3; grep -onE '.{0,26}\\\\label\\{s:orient\\}' src/orient.tex; grep -nE '^Use~|^Here~' src/rate.tex |tail -3|cut -c1-120")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:




src/contact.tex:145:The old upper test at a larger radius gives the same cost bound, allowing excursions. Replacing between first and last visits therefore changes distances, $D,V,U$ by at most~$C_5 r$ each. It remains to find strict witnesses. The old ones are within~$C_6r$ by the lower tests, and first arrival at the square in either field takes until at least~$D(x)-C_5 r$ in old notation. If both strict prefixes start farther than~$M r$ away, stop them at distance~$Mr/2$. For large~$M$ these arrivals precede that first arrival by~\eqref{c:coarse}, retaining strict types and within new time~$Cr$ of~$x$.
src/contact.tex:147:Otherwise take~$C_4>M$ so we are in the interval case. For~$i_*$ nearest~$x_2$ in~$I$ and~$G=\min(G_1,G_2+c)$ we have~$D(x)\le G(i_*)+C_M r$. Moth starts are within~$C'_M r$ of~$x$. Indeed for~$l=|i-i_*|$ each prefix costs at least~$(\mv-2\epsilon_*)l-C_M r$, while the offer saves at most~$(\mv-\kappa)l$. Take~$\epsilon_*<\kappa/20$. Hence the preference changes within~$C''_M r$ of~$i_*$. Choose~$M'\gg C''_M$, then~$C_4$ large so~$i_\pm=i_*\pm\lceil M'r\rceil$ belong to~$I$. At~$s_{i_-}$ a winning or tying second offer must travel height~$l\ge M'r/2$. Its fresh distance is at least~$(\mv-8\epsilon_*)l-C_5 r>(\mv-\kappa)l$, impossible. Similarly~$s_{i_+}$ has strict second type. Moth are within new time~$Cr$.
2:on of a path at a contact}\label{s:orient}
55:Here~$c_3>0$ depends only on~$c_2$ and the law.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:42:12</summary>

````text
<current_time_reminder>It is 2026-12-13 13:42:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:42:34*

````text
exec
const S=String.raw,M=eval(load('multiEdit'))
await M("contact",[['Moth','Both',2],['Far from the starts we can keep two old witnesses.','Far from the starts we find witnesses on the two old prefixes.'],[S` \node[above=2pt] at (0,0) {enclosed};
 \node[above=2pt] at (0,1.15) {outer face};
 \node[below=2pt] at (0,-1.15) {outer face};`,S` \node[above=2pt] at (0,0) {tails};
 \node[above=2pt,lowerline] at (0,1.15) {type 1 prefixes};
 \node[below=2pt,upperline] at (0,-1.15) {type 2 prefixes};`]])
await M('rate',[
 [S`Write~$(\mathsf I_K)$ for the following assertion, uniform in~$v$ for large integers~$s$,`, S`For the comparison in Proposition~\ref{r:onevstwo} we want the extra allowance~$Mh$ to change the logarithm of the probability of one fast path by little compared with its magnitude. We therefore bound the slopes of~$I_v$ near zero. Write~$(\mathsf I_K)$ for the following assertion, uniform in~$v$ for large integers~$s$,`],
 [S`Take~$s=\lfloor L^{1/4}\rfloor$`,S`The two constants~$1.1,1.7$ leave room for errors between the exponents for one path and for two disjoint paths. Take~$s=\lfloor L^{1/4}\rfloor$`]
])
await M('change',[
 [S`Together with Proposition~\ref{r:initial} this proves Theorem~\ref{c:main}. Keep~\eqref{r:choice}. We redraw a square on a minimizing tail. We want its old distances within~$O(h)$ of the norm. Failure at a given square can be more likely than the saving we seek, so we search along a much longer piece of the tail.`,S`This proposition and Proposition~\ref{r:initial} give Theorem~\ref{c:main}. The counting idea is to make the old contact recognizable in a new field with the same law. At distance of order~$R$ along a minimizing tail we redraw a square. Success has conditional probability at least~$\exp(-1.2bh)$ and puts the contact on a list of total expected size~$O(R^4)$ after integration over the lag. Summing over the~$O(R^2)$ possible squares then gives~\eqref{d:goodcontrib}.

Keep~\eqref{r:choice}. We choose the geometric constants~$K_0,C_0,C_7$ first, then~$M$, then~$\xi$ small and~$h$ large. We need the old distances in the square within~$O(h)$ of the norm. Failure at a given square can be more likely than the saving we seek, so we search along a long piece of the tail.`],
 [S`the probability of a path of vertices which are not good in~$B(p,2R)$ of diameter at least~$R/2$`, S`the probability that~$B(p,2R)$ contains a path of diameter at least~$R/2$ on which no vertex is good`]
])
await eval(load('b'))("sed -n '105,113p' src/rate.tex; head -10 src/upper.tex; sed -n '99,151p' src/upper.tex |tail -47; tail -22 src/balance.tex; grep -onE '^\\S.*\\\\label\\{[^}]*' src/{balance,trials}.tex|tail -11|cut -c1-95",1150)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




Warning: truncated output (original token count: 1582)
Total output lines: 99


\subsection{The two probabilities}\label{r:one}

Suppose~$(\mathsf I_K)$ holds. Fix~$0<a<K$ and choose a sufficiently small fixed~$\xi>0$. For large~$h$ set
\begin{equation}\label{r:choice}
 b=(\log h)^{-a}\,,\qquad L=h^\xi\,,\qquad
 \ell=\lceil L h\rceil\,.
\end{equation}
We will use the estimates for any sufficiently small~$\xi$, chosen after the fixed geometric constants. In particular~$h\ge L^{C_1}$ for as large a fixed~$C_1$ as is needed in the proof.
\section{How a second difference sets a scale}\label{u:scales}

Consider a chord of displacement~$(s,st)$. Moving its far end up and down by~$w$ changes the average of the two shape costs by
\begin{equation}\label{u:dd}
 s\dd_t(w/s)\,,\qquad
 \dd_t(u)=\frac{g(t+u)+g(t-u)}{2}-g(t)\,.
\end{equation}
This expression makes sense even when a tangent at~$t$ has yet to be found. The comparison of Section~\ref{contacts} singles out~$\sqrt w$ as a scale for the random change of the cost. Equating the two gives a candidate~$R$ for the fluctuations and~$R^2$ for the transverse distance.

For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$\Rbar(s,t)$ by
\end{equation}
Since~$\Rbar_{Z/2}(n,t)\ge Q/4$, for~$c_0=1/4$ this gives
\begin{equation}\label{u:fail}
 \PP\big(|T_{n,t}-ng(t)|>c_0 Q\big)>\exp(-x)\,.
\end{equation}
All limits until the end of the proof are along such records.

\subsection{A symmetric choice of width}\label{u:sym}

Choose~$u>0$ and~$p$ by
\begin{equation}\label{u:width}
 \dd_t(u)=Q/n\,,\qquad w=nu\,,\qquad p=\frac{g(t+u)-g(t-u)}{2u}\,.
\end{equation}
There is a unique~$u$ since~$\dd_t$ increases strictly once positive. We have
\begin{align}
 &x=o(n)\,,\qquad Q=o(n)\,,\qquad w=O(n)\,,\nonumber\\
 &c Z^2 n^\rho\le Q\,,\qquad c Q\le w\le Q^2/Z^2\,,\qquad
 |p|+Q/w\le\mv\,.\label{u:wbd}
\end{align}
Indeed~\eqref{u:fail} implies~$Q\le C(\sqrt{n\log(2+n)}+\sqrt{nx}+x)$, giving both little-oh estimates by the length one term. The secants~$p\pm Q/w$ are bounded by~$\mv$ in absolute value. Finally~$Q\ge R_Z(n,t)$ gives~$n\dd_t(Q^2/(Z^2 n))\ge Q$, as required.

In coordinates~$(r,y)$ a lattice site has physical coordinates
\begin{equation}\label{u:coord}
 (nr,tnr+w y)\,.
\end{equation}
For a displacement in these coordinates subtract the linear expression
\begin{equation}\la…432 tokens truncated…er}]
For~$d_*=0$ cut at longitudinal distance~$s=\lfloor\tau\Lambda n\rfloor$ from each end, $\tau$ small and fixed. Use~\eqref{u:sympen} in the middle strip with centers on the reference chord. By tightness and~\eqref{u:value} the selected crossing has reduced cost at most~$2M\lambda+o_\PP(1)$. By~\eqref{u:collapse} we can place both endpoints within~$c\theta\tau$ of the chord with arbitrarily high probability by taking~$M$ large then~$\lambda$ small. Since~$w'/n$ is bounded, for small fixed~$c$ both are in the cells of Lemma~\ref{u:connect}
… [1752 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:42:34</summary>

````text
<current_time_reminder>It is 2026-12-13 13:42:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:42:38*

````text
exec
await eval(load("b"))("tail -16 src/upper.tex; sed -n '87,104p' src/upper.tex; grep -onE '\\\\label\\{[^}]+\\}|\\\\subsection\\{[^}]*' src/balance.tex; sed -n '37,68p' src/firstsmooth.tex; git -C /home/scott/FPP-variance show -s --format=%cs HEAD")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
 (\zeta_0)_1\ge |p_0|\,,\qquad (\zeta_0)_1\ge\mv/2\,.
\end{equation}
For~$0<t<1$ compare the support on~$(1,t)$ and~$(t,1)$, using nonnegative components by reflection. Take~$p_0=0$ at zero and a symmetric support at one. Use~$g(t)\ge\mv$ and reflect.
\subsection{A sequence of counterexamples}\label{u:record}

At integer length~$s$ let~$A(s)$ be the infimum of the numbers~$a\ge1$ for which, for every~$|t|\le1$ with~$st\in\Z$ and every~$x\ge1$,
\begin{equation}\label{u:trial}
 \PP\big(|T_{s,t}-s g(t)|>\Rbar_{a x}(s,t)\big)\le \exp(-x)\,.
\end{equation}
Continuity in~\eqref{u:ampl} makes the infimum admissible. By Proposition~\ref{b:ordinary} and the length one term~$\Rbar_{ax}\ge c s^\rho(ax)^2$, we have~$A(s)\le C s^{1/4-\rho/2}\sqrt{\log(2+s)}$. Boundedness suffices by~\eqref{u:ampl} and~\eqref{u:change}, interchanging axes for steeper slopes and rounding~$st$ last.

Otherwise put~$\alpha=(1-\rho)/4$, $\gamma=1/2+2\alpha<1$. Choose records~$n$ with~$A=A(n)\to\infty$ and
\begin{equation}\label{u:reg}
 A(s)\le A\max(1,(s/n)^\alpha)\qquad(s\ge1)\,.
\end{equation}
Indeed, starting from any running maximum, maximize~$A(s)/s^\alpha$ at or beyond it, using decay at infinity. At such~$n$ take~$t,x$ witnessing failure with~$A/2$. Write
\begin{equation}\label{u:Z}
 Z=A x\,,\qquad Q=\Rbar_Z(n,t)\,.
\end{equation}
Since~$\Rbar_{Z/2}(n,t)\ge Q/4$, for~$c_0=1/4$ this gives
\begin{equation}\label{u:fail}
1:\label{u:pen}
5:\subsection{Choosing the faces
5:\label{u:adapt}
10:\label{u:orient}
15:\label{u:strict}
21:\label{u:adapted}
27:\label{u:local}
29:\label{u:global}
58:\label{fig:tilt}
66:\subsection{From free paths to strip crossings
74:\label{u:penmin}
79:\label{u:sympen}
83:\label{u:asympen}
90:\label{u:penlb}
93:\label{u:penlip}
98:\label{u:trim}
104:\label{u:tight}
114:\label{u:collapse}
120:\subsection{Balance at the two ends
120:\label{u:bal}
122:\label{u:det}
132:\label{u:zero}
139:\label{u:two}
144:\label{u:grad}
153:\label{u:wins}
171:\label{u:avg}
185:\label{u:inv}
197:\subsection{The cost at equal centers
197:\label{u:central}
200:\label{u:value}
204:\label{u:sublinear}
216:\label{u:posvanish}
Indeed condition on all other weights and use the two-sample covariance identity. The products of differences are nonnegative. On the event on the right, a second weight at most~$(\Tmin+v_*)/2$ decreases the cost by at least~$(v_*-\Tmin)/2$. 
… [1763 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:42:38</summary>

````text
<current_time_reminder>It is 2026-12-13 13:42:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:43:04*

````text
exec
const S=String.raw,M=eval(load('multiEdit')), L=eval(load('onelines'))
await M("upper",[
 [S`The constant can depend on the interval and~$\rho$.`,S`The constant may depend on the interval and~$\rho$.`],
 [S`We first need to control shorter chords of slightly different slope at a counterexample.`,S`Here we control shorter chords of slightly different slope. Section~\ref{u:short} rules out unbounded~$x$ at a counterexample. Section~\ref{u:pen} proves determinism and obtains the contradiction, completing the proof.`],
 [S`All limits until the end of the proof are along such records.`,S`Until the end of Section~\ref{u:pen} we work along these records. In particular~$Q$ in this argument is the enlarged scale in~\eqref{u:Z}, which can be much greater than~$R(n,t)$.`],
 [S`For~$0<t<1$ compare the support on~$(1,t)$ and~$(t,1)$, using nonnegative components by reflection. Take~$p_0=0$ at zero and a symmetric support at one. Use~$g(t)\ge\mv$ and reflect.`,S`For~$0<t<1$ any support has nonnegative components by reflection. Comparing its value at~$(1,t)$ to that at~$(t,1)$ gives~$(1-t)((\zeta_0)_1-p_0)\ge0$. At zero choose~$p_0=0$, and at one average a support with its coordinate interchange. Now~$\mv\le g(t)\le 2(\zeta_0)_1$. Reflection covers negative~$t$.`]
])
await M('balance',[
 [S`Take~$\xi\downarrow0$ with~$w'/(\xi Q^2)\to0$, possible by~\eqref{u:wbd}.`, S`Here we use the divergence of~$A(n)$. Since~$w'/Q^2\le Z^{-2}$ by~\eqref{u:wbd} and~$Z\ge A(n)$, we may take~$\xi\downarrow0$ with~$w'/(\xi Q^2)\to0$.`],
 [S`Truncate old starts to~$[-L,L]$, allowing all starts in the new field.`, S`With all integer starts available, the new minimum has the same law as the old one. To justify the comparison, truncate the old starts to~$[-L,L]$ and allow all starts in the new field.`],
 [S`The signed variables in~\eqref{u:posvanish} are uniformly integrable by~\eqref{u:trial} and~\eqref{u:ampl}, with nonnegative expectation by subadditivity. Thus they tend to zero in~$L^1$, contradicting~\eqref{u:fail} for bounded~$x$. Lemma~\ref{u:bounded} finishes the proof.`, S`The variables~$(T_{n,t}-ng(t))/Q$ are uniformly integrable by~\eqref{u:trial} and~\eqref{u:ampl}. Their means are nonnegative by subadditivity, so~\eqref{u:posvanish} gives convergence to zero in~$L^1$. This contradicts~\eqref{u:fail} since~$x$ stays bounded by Lemma~\ref{u:bounded}. Hence~$A(n)$ is bounded.`]
])
for(let f of ['upper','trials','balance'])await eval(load("te"))(f,s=>s.replaceAll('\\gamma','\\gamma_0'))
await M('firstsmooth',[
 [S`For the next argument we use only the exponent~$1/4$ on the first derivative. Write`,S`\paragraph{Conventions from Section~\ref{s:orient} on.}
We use ordinary strips, with~$\mv=\mu(e_2)$, and write`],
 [S`Unless stated otherwise we return to ordinary strips, with~$\mv=\mu(e_2)$. Uniformly for~$|t|\le1$,`,S`Uniformly for~$|t|\le1$,`],
 [S`Use monotonicity and reflection.`,S`Since~$g'$ is nondecreasing and odd, this proves~\eqref{u:vert}.`]
])
await eval(load("b"))("grep -onE '.{0,32}\\\\gamma_0.{0,34}' src/{upper,trials,balance}.tex; sed -n '135,140p' src/balance.tex; sed -n '38,51p' src/flatness.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:







src/upper.tex:95:rwise put~$\alpha=(1-\rho)/4$, $\gamma_0=1/2+2\alpha<1$. Choose records~$n
src/trials.tex:3:l~$r^\rho$ for~$0<r\le1$ and~$r^\gamma_0$ for~$r>1$. For a displacement~$(
src/trials.tex:12:s bounded below, the bound~$C M^\gamma_0\Psi(v/x)$ holds in \emph{all} dir
src/trials.tex:73: costs at least~$-(r'+3)-C(M+3)^\gamma_0$ outside probability~$C_{M,k,\the
src/trials.tex:73: after~\eqref{u:factor}. Since~$\gamma_0<1$, the combined bound exceeds on
src/balance.tex:205:up_{n\to\infty}\E[Y_k]\le C(kh)^\gamma_0\,.
src/balance.tex:212:(H(0)-2\lambda_\infty)\le C(kh)^\gamma_0$ by~\eqref{u:sublinear}. Send~$k\
Reversing the strip gives a second identity. Their sum will be the negative of a square.

\step{Choosing one end by a lag}
Here we use the divergence of~$A(n)$. Since~$w'/Q^2\le Z^{-2}$ by~\eqref{u:wbd} and~$Z\ge A(n)$, we may take~$\xi\downarrow0$ with~$w'/(\xi Q^2)\to0$. Replace the first penalty by
\begin{equation}\label{u:two}
 \min\big(\varphi_1(X-a+\xi),\,\varphi_1(X-a-\xi)+2\xi \upsilon\big)\,,
\begin{proof}
We may take~$H_0\le\sqrt w$. Use~\eqref{p:pin} with~$a_0=nt$, $l=w/8$, $b_0=n(g(t)-pt)$, decreasing~$c_0$ in~\eqref{p:regime} if necessary. For each~$|i|\le l$, $|a-nt|\le l$,
\begin{equation}\label{f:two}
 X=D_n(i,a)-\ell_t(z_a-s_i)
 \qquad\text{satisfies}\qquad \E[|X|]\le C H_0\,.
\end{equation}
Indeed~$(a-i)/n$ is a convex combination of~$t_\pm$ with coefficients in~$[1/4,3/4]$. Join successive chords of those slopes with the corresponding lengths, rounding the intermediate vertex. The sum of the norms minus~$\ell_t$ is at most~$E+C$. The positive parts of the free errors have expectations bounded by~$C H_0$ by Theorem~\ref{u:upper},~\eqref{u:timeB} and~\eqref{u:change}. Restricting to the two substrips costs~$C(\log n)^C=o(H_0)$ in expectation by~\eqref{s:stripbd} and the prescribed path second moment. This bounds~$\E[X_+]$, and~$\E[X]\ge0$ by subadditivity.

The proof of Lemma~\ref{p:same} confines the optimizer to within~$L=\lceil(\log n)^{16}\rceil$ of~$a$. Prescribed connections there give~$X-CL\le \widehat F_i(a)\le X$ with probability tending to one uniformly in the chosen pair. Thus~\eqref{p:hyp} holds by Markov's inequality at~$H=C_1H_0$, $C_1$ large. Apply Proposition~\ref{p:small}.
\end{proof}

\subsection{Intervals cut out by the derivative}\label{f:widths}

Choose~$q=g'(s_0)$ for~$|s_0|\le1$. For real~$l\ge l_0$ let

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:43:04</summary>

````text
<current_time_reminder>It is 2026-12-13 13:43:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:43:11*

````text
exec
for(let f of ['trials','balance'])await eval(load("te"))(f,s=>s.replaceAll('^\\gamma_0','^{\\gamma_0}'))
await eval(load("b"))("grep -nE '\\^\\\\[a-zA-Z]+_[a-z0-9]|_\\\\[a-zA-Z]+\\^[^a-z]' $(sed 's@^@src/@;s@$@.tex@' layout)|cut -c1-172 |head -13; grep -onE '.{0,26}\\\\(tau|nu|delta)_q.{0,33}' src/separate.tex |head -20; sed -n '29,34p;56,63p' src/separate.tex; sed -n '1,16p;63,78p' src/pin.tex",820)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



Warning: truncated output (original token count: 1257)
Total output lines: 54

79:Let~$\nu_q$ be the counterclockwise unit no
81:xi=q\cdot X\,,\qquad \eta=\nu_q\cdot X\,.
83:Choose~$v$ minimizing~$\nu_q\cdot v$ on the compact nonempty 
83:ng position has~$\eta\le-s\nu_q\cdot v$. Thus, for small fixed~$
85: X=-s v+d\nu_q\,,\qquad 3/4\le s\le9/4\,,\quad 
103:(-1.53,1.08) {$-s v+\delta\nu_q$};
112:a=-B$ to~$X=\xi_0 v+\delta\nu_q$ as in Figure~\ref{fig:cone}. Av
126: sites nearest~$-2v+\delta\nu_q$ and~$-v+\delta\nu_q$ in scaled 

Write~$\Delta=u_1-u_2$. For the saving we use the interval of lags
\begin{equation}\label{s:interval}
 \Delta+1<c<\Delta+2\,.
\end{equation}
Family~$1$ wins. Take a path~$\pi_2$ of family~$2$ to the right face at total cost at most~$U+3$, starting with strict type~$2$ and meeting strict type~$1$. Require every prefix to realize the arrival from family~$2$ alone. This holds for a family optimizer, or for a geodesic between its endpoints with a singleton start.
For fixed~$D$ the switch lies more than~$DS$ from the initial face for large~$n$. Indeed one incoming displacement has length at least~$(m\log n-1)/2$. Apply Lemma~\ref{s:orientlem} at~$z$ or~$z'$, with~$m/100\ge\sqrt S$. For~$m$ a sufficiently large multiple of~$DS$, every strip vertex in~$B(z,DS)$ translated down by~$m$ has strict type~$1$. The downward ray from the translate has horizontal displacement from~$z'$ at most~$DS+1$ and vertical distance at least~$m-DS-1$, so cannot meet~$\pi_1$. Apply the ray argument of Lemma~\ref{s:losslem}. Thus every translated edge there either carries its own old weight or has an unused destination. The latter is certain if both original endpoints have strict type~$2$.

\subs…437 tokens truncated…ifference is within~$C n^{-1/16}$ of~$g'(y/n)$ by testing secants of length~$\lceil n^{3/4}\rceil$ and using~$C^{1,1/4}$ regularity. Thus by~\eqref{p:regime} and monotonicity the expected oscillation of the random difference on~$[a-L,a+L]$ is at most~$C L(n^{-1/16}+(\log n)^{-40})=o(1)$. The terminal penalty cancels and starting adjustments are constant in~$y$.
\end{proof}

\subsection{Integration and summation by parts}

\begin{proof}[Proof of Proposition~\ref{p:small}]
Use starts~$-l/2\le i\le-l/4$ and zero with pin~$a$. In the new field take~$i-m$ and zero with pins~$a-m$ and~$a$. The endpoint terms on transferred routes are unchanged. Put~$\clip_H(s)=\max(-H,\min(s,H))$ and
\begin{equation*}
 K(u_1,u_2)=\int_{-H}^{H}\clip_H(\min(u_1,u_2+c))\,\diff c\,,
 \qquad |K(u_1,u_2)|\le 2H^2\,.
\end{equation*}
The event~$|\widehat F_i(a)|,|\widehat F_0(a)|\le H/4$ has probability at least~$0.9$. There~\eqref{s:interval} lies in~$[-H,H]$ with~$\Delta=\widehat F_i(a)-\widehat F_0(a)$. With probability tending to one the upper source starts at a strict vertex of type~$2$ for all these lags since~$d(s_i,s_0)\ge\mv|i|-o(l)$ by~\eqref{b:tail} and~$H=o(l)$. Use a geodesic from this source to the optimal 
… [431 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:43:11</summary>

````text
<current_time_reminder>It is 2026-12-13 13:43:11 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:43:16 UTC

The new figures and notation table bring the working draft to 119 pages. I’ve kept the original type size and margins. I’m now tightening the proofs where the review flagged an unstated choice or a sentence that hid the main step.

*Tool call — 2026-12-13 13:43:19*

````text
exec
await eval(load("b"))("head -24 src/orient.tex; grep -onE '.{0,14}((^|[^A-Za-z\\\\])b([^a-zA-Z]|$)|\\$H_x|delta_r).{0,16}' src/orient.tex|tail -31; sed -n '35,37p;52,57p;77,82p' src/separate.tex; head -23 src/pin.tex; sed -n '20,34p' src/flatness.tex",1190)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1485)
Total output lines: 95

\contentsgroup{The scale of the fluctuations}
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
37:ally by~\eqref{b:tail}, excluding
37:dary by~\eqref{b:length}. Use~\eq
37:ref{b:pres} for prescr
37:oposition~\ref{b:ordinary} and~\e
37:qref{b:length}, for sma
47:C n$ by~\eqref{b:length} and~\eqr
47:ef{b:pres}. Compare a
47:s using~\eqref{b:pres}.
52:ed~$a>0$. Put~$b=a/10$ and use
54: \delta_r=(\log r)^{-b}
59: l}{(\log l)^{4b}}\right)\,.
61:ts_a)$ since~$4b<a$.
63:For~$H_…295 tokens truncated…h~$m/100\ge\sqrt S$. For~$m$ a sufficiently large multiple of~$DS$, every strip vertex in~$B(z,DS)$ translated down by~$m$ has strict type~$1$. The downward ray from the translate has horizontal displacement from~$z'$ at most~$DS+1$ and vertical distance at least~$m-DS-1$, so cannot meet~$\pi_1$. Apply the ray argument of Lemma~\ref{s:losslem}. Thus every translated edge there either carries its own old weight or has an unused destination. The latter is certain if bo
… [1909 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:43:20</summary>

````text
<current_time_reminder>It is 2026-12-13 13:43:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:43:25*

````text
exec
await eval(load("b"))("sed -n '35,36p;54p;68,73p' src/separate.tex; grep -onE '.{0,14}((^|[^A-Za-z\\\\])b([^a-zA-Z:]|$)|\\\\mathcal L_x\\(m).{0,17}' src/orient.tex; grep -onE '.{0,16}(^|[^A-Za-z\\\\])E([^a-zA-Z]|$).{0,18}' src/flatness.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


Along~$\pi_2$ the difference~$A_1-A_2$ is nonincreasing. Ignoring ties, let~$z$ be the last vertex of strict type~$2$, followed by~$z'$ of strict type~$1$. Follow a minimizing prefix of family~$1$ to~$z'$ and then~$\pi_2$, obtaining a walk~$\pi_1$ of strict type~$1$ and cost at most~$U+3$, visiting each vertex at most twice. In particular
Choose paths measurably. Fix a large integer~$S$. By~\eqref{s:contact},~\eqref{s:bad} and~\eqref{s:big}, imposing~$\mathcal L_z(\sqrt S)$ costs~$o(1)$ in integrated probability as~$S\to\infty$. Use three plus the sum of incident weights for the allowance, splitting at~$C\sqrt S$ and summing over~$z$. Imposing~$\mathcal G_n$ costs~$o(1)$ as~$n\to\infty$ since the lag interval has length one.

\step{A common supporting vector}
Set~$z^{(1)}=z'$ and~$z^{(2)}=z$ for the ends of the two incoming portions in this proof. There is a vector~$q$ supporting~$\mu$ such that all limits of bounded incoming displacements~$(z^{(i)}-x)/S$ along the two prefixes, and of bounded outgoing displacements~$(x-z)/S$ along the common continuation, belong to
\begin{equation}\label{s:coneform}
 \mathcal K=\{v:\mu(v)=q\cdot v\}\,.
\end{equation}
52:ed~$a>0$. Put~$b=a/10$ and use
54:a_r=(\log r)^{-b}
59: l}{(\log l)^{4b}}\right)\,.
61:ts_a)$ since~$4b<a$.
66: l}{(\log l)^{4b}}\right)\,.
87:t satisfying~$\mathcal L_x(m/100)$. Every dis
106:tant~$m$ use~$\mathcal L_x(m/100)$ throughout
108:_2(m/100)} j^{-b/5}=o(1)\qquad(m\t
110:since~$b=20$. For~\eqref{s
112:(\log\log n)^{-b/5}=o(1)\,.
26: E=n\max_\pm\big(g(t_
27: H_0=E+\Rbar(n,t_-)+\Rbar
44:l_t$ is at most~$E+C$. The positive p
119:rval} holds and~$E\le 2nu\exp(-l)\le 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:46:33</summary>

````text
<current_time_reminder>It is 2026-12-13 13:46:33 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:46:37 UTC

I’ll continue the final lattice edit with the middle sections, where the audit flagged a few assumptions that readers had to infer. Then I’ll check the rendered paper and move on to `growth.tex`.

*Tool call — 2026-12-13 13:46:38*

````text
exec
text([load("b"),load("multiEdit"),load("onelines"),load("bdir")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async (file,list,fn=\"te\")=>{await eval(load(fn))(file,s=>{for(let [x,y,n=1] of list){let got=typeof x==='string'?s.split(x).length-1:(s.match(x)||[]).length;if(got!==n && n!==-1)throw Error(file+\" occurrence \"+got+\" vs \"+n+\" for \"+x); s=typeof x==='string'?s.split(x).join(y):s.replace(x,y)}return s})}","async(file,changes,fn=\"te\")=>{await eval(load(fn))(file,s=>{let lines=s.split('\\n');for(let [x,y,len=1] of changes){let hits=lines.flatMap((l,i)=>l!=null&&l.startsWith(x)?[i]:[]);if(hits.length!==1)throw Error(\"match \"+hits.length+\" \"+x);let i=hits[0];lines[i]=typeof y==='function'?y(lines.slice(i,i+len).join('\\n')):y;for(let j=i+1;j<i+len;j++)lines[j]=null}return lines.filter(x=>x!=null).join('\\n')})}","/home/scott/FPP-exponents/endpoint/checks/book"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:46:38</summary>

````text
<current_time_reminder>It is 2026-12-13 13:46:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:46:43*

````text
exec
await eval(load("b"))("cat layout notes/v2read.md; sed -n '205,252p' audit/fable-v1-report.md; sed -n '35,36p;54p;68,73p' src/separate.tex; grep -onE '.{0,14}((^|[^A-Za-z\\\\])b([^a-zA-Z:]|$)|\\\\mathcal L_x\\(m).{0,17}' src/orient.tex; grep -onE '.{0,16}(^|[^A-Za-z\\\\])E([^a-zA-Z]|$).{0,18}' src/flatness.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

front
intro
road
basic
contact
rate
change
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
doubling
profiles
crossings
stability
response
smoothing
identity
layers
approach
encounters
marks
channels
match
exchange
bibliography
Lattice v2. One complete editorial rewrite using Fable for the frozen v1 at 20261213T124127Z, with the notation review by Opus at xhigh. The proofs are under the same law, same main claims, no new arguments outside the intended scope. Protect frozen v1 and its receipts. Work in edit/ first. Single major version at completion with exact source and pdf, hash, stamp, archive, README and GUIDE updates and push research only to main. Isotropic manuscript comes after that.

Author preferences. Keep separate two-sided (1.1) in variance and mean units. Keep the one-sided tail bound (1.2) with exp. Use the sentence on the uniformly convex C^{2,gamma} boundary, explain the convention below it. Put the coordinate formula where it is derived in §23. All E, Cov and Var with brackets as in exemplars. Hide no lower bounds by writing only tail estimates. No draft subtitle. No change to font or margins. No review or software terminology in the paper.

Read-only Opus via claude-14, all 5208 lines verified and 9 pages. First pass in edit/notation.py, uses frozen original, works at original line nos. New macros for nearest integer and increasing majorant Rbar. Overlapping symbols removed as appropriate. Kept local coordinates in each argument, identified roles in context, rather than a global rule for all local symbols. New pair (k,k') for samples. Figure 3 fixed endpoints, Fig 2 labels contracted balls by their centers, figures 7,9,10,11,12 adjusted to agree with the text. Recheck all figures after Fable. Distinguish the auxiliary random change Xi from the actual swap at first successful radius. Give direct rates for the slack and the central height at the two input tests of §30; o(1) retains its usual meaning. Cost tolerance uniform in allowed r, use C_* large enough. Changes in §24 include V_i^* and D_i, cutoff input, no sign change.
Remaining close reading tasks include notes/v1read.md where useful, RSZZ and AB references, provisional author-front abstract. Table of contents, opening hierarchy and cross-refs. Correct collective phrase in outline about common Gamma to use nonnegative part (later proved strictly positive). W=Q^2=w harmonize as a localization choice in §15. Use 'sample k' in prose. Review Fable in sections. Do not promise proof certification.
### §10 (tex 1278–1391; pp. 29–31)

- **Intro.** Retain.
- **tex 1335–1337.** b is the exponential-moment parameter of (U) (as in e^{−1.1bh}), and here an exponent in (log l)^{4b}, with "since 4b < a". Rename this exponent.
- **tex 1337.** "Apply Lemma 3.5 at the largest failing radius above l₁ or at l₁ for the union of earlier failures" needs a subject and a conclusion: "This bounds the left side
… [5496 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:46:43</summary>

````text
<current_time_reminder>It is 2026-12-13 13:46:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:46:47*

````text
exec
await eval(load("b"))("sed -n '72,114p;251,280p' audit/fable-v1-report.md; cat src/orient.tex; sed -n '1,66p' src/separate.tex; grep -onE '.{0,14}(\\\\nu_q|e\\b).{0,14}' src/separate.tex|grep -E 'nu_|[0-9]:.*(\\$e\\$|\\+e)'",5900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

> The proof has two stages. The first, Sections 3–17, ends with Theorem 14.1: at every slope, Var T_{n,t} ≍ R(n,t)², where R is the unit Q of (1.5). It uses no information about curvature. In particular the variance has exponent 2/3 at a slope exactly when 𝔡_t(u) ≍ u² there. The second stage, Sections 18–31, proves 𝔡_t(u) ≍ u² uniformly, through the response formula of Theorem 22.1. Its proof uses the variable scales Q_s, W_s throughout and never the value 1/3.
>
> One loop in the first stage is traversed twice. The contact estimate (C_a) is first proved for some small a (Theorem 3.3). This gives a weak form of strict convexity (Corollary 13.4), which makes the rate function of Section 4 flat to every logarithmic order (Proposition 13.5), hence (C_a) for every a. A second pass through Sections 10–13 with (C_200) then proves Theorem 13.1.

A five-box dependency diagram would serve even better: Thm 3.3 → Thm 3.1 → Thm 6.1 → Thm 9.1; §§10–12 → Cor. 13.4 → Prop. 13.5 → back to §§10–12 → Thm 13.1; Thm 14.1; Part III; Thm 22.1 ⇒ Thm A.

**(d) "Two choices of m" (tex 1360).** Replace "We have the hypothesis in the first case by Theorem 3.3. The second choice will be justified after one application of the first." with:

> The first hypothesis holds by Theorem 3.3. With it, the results of Sections 10–13 give only the weak estimate (13.15), since m grows. That estimate suffices for Proposition 13.5, which proves (C_a) for every a. We then repeat the argument with the second choice. Statements below hold for either choice unless marked.

**(e) Why (C_a) has its form (after Theorem 3.3, tex 398).**

> The form of (C_a) is dictated by its use. In (3.13) the count at allowance h is weighted by the probability e^{−c₁h} that so large an allowance is needed, so any growth e^{o(h)} is summable. The power of the logarithm matters only from Section 10 on.

**(f) Translated weights at a switch (tex 1448).** The last four sentences carry the whole independence claim for Prop. 11.2. Suggested replacement:

> For m a sufficiently large multiple of DS, let y be a strip vertex of B(z,DS). The downward ray from y − m e₂ has horizontal displacement at most DS + 1 from z′ and begins at vertical distance at least m − DS − 1 below it, so it cannot meet π₁. By the ray argument of Lemma 11.1, y − m e₂ has strict type 1. Hence each edge g of B(z,DS) is translated to an edge that either receives the old weight of g, or receives a weight not yet examined, independent of the old field. The second case is certain when both endpoints of g have strict type 2.

Here g is an edge, another reason to rename the flat cost g.

**(g) Mechanism before Proposition 12.1 (tex 1531 ff.).**

> The proof compares three facts. A certain functional K of the pair of costs is bounded by 2H². Each displacement by m lowers its mean by a fixed b_* > 0, by Proposition 11.2. There are l/m successive displacements. Hence H² ≥ c l/m.

**(h) Positivity of κ (Prop.
… [19548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:46:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:46:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:46:52*

````text
exec
await eval(load("b"))("cat src/pin.tex; rg -n 'shift|displac|strict|ties|er[a]se|E_x\\(' src/contact.tex; rg -n 'label|\\bE\\b' src/flatness.tex; head -n 41 src/windows.tex; tail -n 28 src/natural.tex",4920)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5098)
Total output lines: 220

\section{Pinning the destination}\label{s:pin}

To make two paths meet, give them a common preferred terminal height~$a$, the \emph{pin}. The penalty will be weak enough to move the pin and strong enough that an optimal terminal vertex for one path is nearly optimal for the other.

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
 \widehat F_i(a)=\min_{y\in\Z}\{D_n(i,y)-p(y-i)+\lambda|y-a|\}-b_0\,,
 \qquad \lambda=(\log n)^{-3}\,.
\end{equation}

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
 &\ge D_n(k_+,y)-D_n(k_+,a)\\
 &\ge Z_q(y)-Z_q(a)+q(y-a)\,.
\end{align*}
Thus the net deterministic increase after the linear subtraction and the penalty is~$\lambda(y-a)/2$. By Theorem~\ref{c:stat},
\begin{equation*}
 \left\|\max_{0\le h\le R
… [16830 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:46:52</summary>

````text
<current_time_reminder>It is 2026-12-13 13:46:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:46:58*

````text
exec
await eval(load("b"))("sed -n '119,141p;162,175p' src/contact.tex; head -n 25 src/flatness.tex; head -n 42 src/doubling.tex; rg -n 'label\\{[^}]+\\}|\\\\bD|D\\(' src/negative.tex|head -60; cat notes/v1read.md",3150)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4277)
Total output lines: 137

 \node[below=2pt,upperline] at (0,-1.15) {type 2 prefixes};
\end{tikzpicture}
\caption{The graph after contraction, before adding the exterior vertex. The vertices~$x,y$ represent the two balls. Each black dot represents a pair of arms joined outside the strip. In any planar drawing one of the three dots is separated from the outer face.}\label{fig:arms}
\end{figure}

\subsection{Replacing an exceptional square}\label{c:regular}

Local estimates at a contact must allow for selection of the site by the paths. We pay for this by increasing~$h$. Write~$B(x,r)$ for the closed square in maximum norm~$\mx\cdot$, intersected with the strip. For small fixed~$\epsilon_*>0$ impose at large dyadic~$r$, for all~$u,v\in B(x,r)$,
\begin{equation}\label{c:coarse}
 \mu(v-u)-\epsilon_* r\le d(u,v)\le C r\,.
\end{equation}
Use prescribed paths inside the square for the upper test. Test the lower bound inside~$B(x,C_*r)$, excluding also paths from the smaller square to the outer boundary of cost below the norm diameter of the smaller square. For large~$C_*$ the failure probability is~$C\exp(-c_1 r)$ by~\eqref{b:length}--\eqref{b:tail}. Say~$x$ is regular from~$r$ if these local tests hold at all dyadic radii at least~$r$.

\begin{lemma}[Replacement]\label{c:erase}
Let~$r\ge h$ be large and dyadic. For each vertex~$x$ let~$\mathcal E_x$ depend only on edges internal to~$B(x,C_* r)$, be independent of the lag in its definition and have probability at most~$\epsilon$. Then
\begin{equation}\label{c:erasebd}
 \int_\R\sum_x\PP\big(E_x(h,c),\ x\text{ regular from }2r,\ \mathcal E_x\big)\,\diff c
 \le C\epsilon\big(r^3+J(Cr)\big)\,.
\end{equation}
The size constant~$C_*$ can be increased, changing~$C$.
\end{lemma}
\begin{proof}
We keep the weights outside the square fixed. The point is to recover both strict types after resampling. Far from the starts we find witnesses on the two old prefixes. Near the starts we use the order of the offers.
\begin{proposition}\label{c:shift}
For almost every~$c$ there is a coupling of the two product fields such that
\begin{align}
 U'&\le U+\sum_x H_x\one_{E_x(H_x,c)}\nonumber\\
 &\quad +\one_{\{u_1<u_2+c\}}\big(G_1(i+\sigma)-G_1(i)+f_0(j+\sigma)-f_0(j)\big)\,.\label{c:cost}
\end{align}
Here~$i,j$ are the initial and final heights of any minimizing path in the old field.
\end{proposition}
\begin{proof}
Run Dijkstra's algorithm from the offers, breaking ties by fixed rules. Finalize vertices in order of arrival, revealing unread incident weights. Sublevels are finite by~\eqref{b:length}. For almost every lag there are almost surely no ties between types. Before we read an edge we know which of its endpoints is finalized first and its strict type.

Send each weight to its translate by~$\sigma e_2$ for type~$1$ and to its own edge for type~$2$. Discard it if the destination is occupied. Fill unused destinations indep
… [9734 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:46:58</summary>

````text
<current_time_reminder>It is 2026-12-13 13:46:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:47:14*

````text
exec
let S=String.raw,M=eval(load("multiEdit")),L=eval(load("onelines"));await M("orient",[[S`Uniformly for pairs on opposite faces satisfying~`,S`For each pair on opposite faces satisfying~`],[S`For each pair on opposite faces satisfying~$|g'((j-i)/n)|\le\mv-\kappa$, with overwhelming probability`,S`For each pair on opposite faces with~$|g'((j-i)/n)|\le\mv-\kappa$, the following holds with overwhelming probability, uniformly in the pair,`],[S`b=a/10`,S`b_1=a/10`],[S`^{-b}`,S`^{-b_1}`],[S`4b}`,S`4b_1}`,2],[S`4b<a`,S`4b_1<a`],[S`b=20`,S`b_1=20`],[S`^{-b/5}`,S`^{-b_1/5}`,2],[S`The distance between translated paths`,S`The choice of translation distance`],[S`a vertex~$x$ on it satisfying~$\mathcal L_x(m/100)$.`,S`a vertex~$x$ on it where the tests centered at~$x$ hold for every dyadic~$r\ge m/100$ with~$\delta=\delta_r$.`],[S`use~$\mathcal L_x(m/100)$ throughout`,S`use the tests at~$x$ throughout`]])
await L('orient',[[S`Choose dyadic~$l_1`,S`Choose dyadic~$l_1\asymp(1+C_0)l$ above~$(1+C_0)l$. Apply Lemma~\ref{c:erase} at the largest failing radius above~$l_1$, or at~$l_1$ for the union of earlier failures. Its regularity hypothesis holds because the tests include~\eqref{c:coarse}. At each radius~$r$ we multiply the failure bound~\eqref{s:fail} by~$C(r^3+J(Cr))$, using the sum of the failure bounds from~$l$ to~$l_1$ at the first radius. The sum satisfies~\eqref{s:bad} by~$(\cts_a)$ since~$4b_1<a$.`],[S`For~$H_x\ge1$ a sum`,S`Let~$H_x\ge1$ be a bounded constant plus the sum of the weights on a deterministic set of at most~$C_0 l$ edges within distance~$C_0 l$ of~$x$. For~$C_1$ sufficiently large,`],[S`We have the hypothesis`,S`Theorem~\ref{c:main} gives the first hypothesis. With~$m$ growing, Sections~\ref{s:separate}--\ref{f:flat} yield the weak bound~\eqref{f:initial}. This suffices for Proposition~\ref{f:allC}, which gives~$(\cts_a)$ for every~$a$. We then repeat the argument with constant~$m$. Unless specified, the estimates hold for either choice.`]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:47:14</summary>

````text
<current_time_reminder>It is 2026-12-13 13:47:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:47:32*

````text
exec
let S=String.raw,M=eval(load("multiEdit")),L=eval(load("onelines"));await M('orient',[[S`the following holds with overwhelming probability, uniformly in the pair,`,S`we have with overwhelming probability, uniformly in the pair,`]])
await M('separate',[[S`use the coupling of Proposition~\ref{c:shift} with displacement~$-m$ for family~$1$ and zero for family~$2$.`,S`translate family~$1$ by~$-m e_2$ and leave family~$2$ fixed. The coupling in the proof of Proposition~\ref{c:shift} applies unchanged with~$\sigma=-m$.`],[S`Ignoring ties, let`,S`For each field only countably many lags give ties between the two families, as each vertex excludes one lag. Omit those lags and let`],[S`\nu_q`,S`\mathbf n_q`,-1]])
await L('separate',[[S`Choose paths measurably.`,S`Choose paths measurably and fix a large integer~$S$. By~\eqref{s:contact} we may use the allowance~$H_z$ equal to three plus the sum of weights incident to~$z$. For~$H_z\le C_1\sqrt S$ use~\eqref{s:bad} with~$l=\sqrt S$, and above this cutoff use~\eqref{s:big}. After summation over~$z$, imposing~$\mathcal L_z(\sqrt S)$ thus costs~$o(1)$ in integrated probability as~$S\to\infty$. Imposing~$\mathcal G_n$ costs~$o(1)$ as~$n\to\infty$ since the lag interval has length one.`],[S`For fixed~$D$ the switch`,s=>s.split(" For~$m$ a sufficiently")[0]+S`

Take~$m$ a sufficiently large multiple of~$DS$ and a strip vertex~$y\in B(z,DS)$. The downward ray from~$y-me_2$ stays within~$DS+1$ horizontally of~$z'$ and at least~$m-DS-1$ below it. By Lemma~\ref{s:orientlem} it misses~$\pi_1$. The ray argument of Lemma~\ref{s:losslem} now forces~$y-me_2$ to have strict type~$1$. Thus each edge in the square, translated down by~$m$, receives either its own old weight or a fresh weight independent of the old field. The latter is certain when both original endpoints have strict type~$2$.`]])
await M('pin',[[S`Use an interval of starts of radius~$l$`,S`Use starts in~$[-l,l]$`],[S`\begin{proposition}\label{p:small}`,S`We integrate a truncated minimum over the lag to obtain a function of the two costs bounded by~$2H^2$. By Proposition~\ref{s:save}, each displacement by~$m$ lowers its expectation by a fixed amount, up to the cost of moving the pin. Averaging over the pin controls this error. We can then sum over order~$l/m$ displacements.

\begin{proposition}\label{p:small}`]])
await M('flatness',[[/(?<![A-Za-z\\])E(?![A-Za-z])/g,S`\Theta`,4]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:






````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:47:32</summary>

````text
<current_time_reminder>It is 2026-12-13 13:47:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:47:40*

````text
exec
await eval(load("b"))("rg -n ' D\\(|\\$D\\(|D\\(a|D\\(x|mathsf D|epigraph|subsect|w:cheap|regime|liminf' src/{windows,negative,zero}.tex; rg -n 'p_0|p_1|beta_[01]|variance|Var\\[|\\bK\\(l|\\{g:.*\\}|\\{k:.*\\}|\\bproduct|\\bfractional|allow atoms' src/{doubling,profiles,crossings,stability}.tex --no-filename|cut -c1-160",3440)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3663)
Total output lines: 117

src/zero.tex:5:\subsection{A counting estimate for large errors}\label{z:sparse}
src/zero.tex:24:\subsection{A deterministic line of zeros}
src/zero.tex:40:Indeed cut a central free geodesic at length~$kn$ on its first visits to intermediate faces. By~\eqref{w:pair} its reduced cost is at most~$C\sqrt k$ with probability at least~$0.95$. For fixed~$k$ restrict cut positions to a compact window losing less than~$0.05$ by Corollary~\ref{w:loc}. Even if pieces leave their strips they cost at least the free distances between cuts, hence at least the strip costs minus~$o_\PP(1)$ uniformly by~\eqref{s:stripbd}. The~$q_0$ terms telescope to~$o(1)$. By Lemma~\ref{w:cells} and the bound on the sum, restrict individual costs to a compact interval losing less than~$0.05$ more. Existence of this chain passes to the independent epigraph limits by compactness, giving~\eqref{z:chain}.
src/zero.tex:53:\subsection{Superadditivity along the line}\label{z:diagonal}
src/zero.tex:61:For finite right side approximate both pairs by points of the discrete epigraphs, preserving order. Apply~\eqref{b:monge} and pass to the limit. On each compact endpoint window costs are eventually bounded below almost surely in this realization. Otherwise upward closure would give every finite cost at some limiting pair.
src/zero.tex:73:\begin{proof}[Conclusion of the proof of Proposition~\ref{w:cheap}]
src/zero.tex:80:With linear coefficient~$p'$ and~$\lambda=(\log N)^{-3}$,~\eqref{p:regime} holds with~$c_0=1/4$ independently of small fixed~$r,\tau$ for large~$n$. Indeed~$|p'-g'(t)|\le2/Q$ and the derivative varies by~$O((W/n)^{1/4})$, a power decay by~\eqref{f:rough}.
src/zero.tex:89:Use a middle strip of length~$n$. By epigraph approximation and the phase observation, with lower limiting probability at least~$0.995$ it has a pair within~$\theta\tau/8$ of the desired positions and cost at most~$(C_3+1)r$ after both subtractions. Connect to the actual endpoints by the two short strips of lengths~$\tau n$ up to rounding. By Lemma~\ref{w:caps} these cost at most~$C\tau^\rho$ outside probability~$0.01$, including the~$O(\tau)$ extra linear costs. Choose~$\tau$ with~$C\tau^\rho\le r$. There is no penalty at the prescribed endpoint.
src/zero.tex:93:Take~$H=4C_2 r Q$. By Proposition~\ref{f:allC} we may use the constant choice of~$m$ in Proposition~\ref{p:small}. It gives~$16 C_2^2 r^2 W\ge c r W$ with~$c$ independent of~$r$. This is impossible for~$r$ small enough, proving Proposition~\ref{w:cheap}.
src/windows.tex:23:\begin{proposition}\label{w:cheap}
src/windows.tex:25:\begin{equation}\label{w:cheapbd}
src/windows.tex:32:\subsection{Coordinates and centering}\label{w:coord}
src/windows.tex:35:\begin{equation}\label{w:regime}
src/windows.tex:60:\subsection{Estimates on cells}\label{w:cell}
src/negative.tex:3:We start the proof of Proposition~\ref{w:cheap}. Suppose t
… [10910 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:47:40</summary>

````text
<current_time_reminder>It is 2026-12-13 13:47:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:47:45*

````text
exec
await eval(load("b"))("sed -n '1,21p;45,94p' src/negative.tex; sed -n '32,60p' src/windows.tex; sed -n '93,118p' src/crossings.tex; head -n 19 src/profiles.tex; rg -n -o '.{0,15}\\bp_[01]\\b.{0,27}' src/{doubling,profiles,crossings,stability,response,smoothing,identity,layers,approach,encounters,marks,channels,match,exchange}.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{If no central crossing is cheap}\label{n:negative}

We start the proof of Proposition~\ref{w:cheap}. Suppose the assertion fails. There is then a sequence with~$\Rbar(n,t)\le C_*R(n,t)$ along which, for every fixed rational~$h>0$ and every~$\eta>0$, the probability in~\eqref{w:cheapbd} tends to zero. Set
\begin{equation}\label{n:scale}
 Q=R(n,t)\,,\qquad W=Q^2\,.
\end{equation}
Use the coordinates and centering of~\eqref{w:sec}, now with~$w=W$. In particular~$|\widetilde p-g'(t)|\le 1/Q$. We will study the limiting costs on this scale.

\subsection{Limiting crossing costs}\label{n:epi}

Central costs are tight but other displacements may be prohibitively expensive. Let endpoints and costs vary together by passing to limits of epigraphs. For every rational~$h>0$ take
\begin{equation*}
 \epi\COST^n_h=\{(x,y,z):\COST^n_h(x,y)\le z\}\,.
\end{equation*}
Adjoin infinity in the one-point compactification of~$\R^3$. By compactness for the Hausdorff metric take a subsequence giving convergence in law for every such~$h$. In a Skorokhod realization every finite limit of points belongs to the limiting set and each finite point of the latter is approximable.

Omitting infinity, the limit is upward closed in cost. It defines a lower semicontinuous extended cost~$\COST_h$ with finite lower bounds on compact windows by Lemma~\ref{w:cells}. Indeed~\eqref{w:low} passes to the limit by enlarging cells by one for the approximating points. Conversely at a prescribed pair the limiting cost is at most any joint subsequential limit of rounded costs there. Thus~$\COST_1(0,y)$ has finite moments for~$|y|\le1$ by~\eqref{w:f},~\eqref{w:pair} and~\eqref{s:stripbd}.

Vanishing mesh gives invariance in law under simultaneous translations, and rotation gives invariance under~$(x,y)\mapsto(-y,-x)$. Consecutive strips have independent limits by Section~\ref{w:coord}. Events of hitting compact sets are positively associated, as are events of missing them. Indeed the distance from the epigraph to a compact set is continuous and increasing in the weights before taking limits. Approximate the distance tests by continuous monotone functions. This applies also after linear subtraction and to costs unbounded below by exhaustion. We use disjoint occurrence only before taking limits.

\subsection{A common linear lower bound}
\end{proof}

\subsection{Separation at small costs}\label{n:soft}

Write~$\mathcal A^n_h(x,y)=\COST^n_h(x,y)-q_0(y-x)$. This last subtraction in physical units changes the vertical coefficient to~$p'=\widetilde p+q_0/Q$, using~$W=Q^2$. The new coefficient remains within~$2/Q$ of~$g'(t)$, and~$|p'|\le\mv-2\kappa$ for all large~$n$. We work at~$h=1$.

Fix nonempty compact intervals~$I,J,Y$ in the scaled coordinates with~$\max I<\min J$, allowing singletons. Take~$M\ge10$ and consider the minimum
\begin{equation}\label{n:pen}
 S^n(I,Y)=\min_{x,y}\big\{\mathcal A^n_1(x,y)+M\dist(x,I)+M\dist(y,Y)+n^{-4}i/Q\big\}\,,
\
… [9922 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:47:45</summary>

````text
<current_time_reminder>It is 2026-12-13 13:47:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:47:51*

````text
exec
await eval(load("b"))("rg -n -o '.{0,16}D[(\\{\\[]|.{0,8}D\\\\(big|left)|^.section|.{0,8}D_[a-z].{0,18}' src/{negative,windows,zero,natural}.tex; rg -n 'newcommand|renewcommand' src/00.tex|tail -46; sed -n '130,157p' src/profiles.tex; head -n 26 src/stability.tex; rg -n 'k:product|k:mass|k:cover|fractional' src/*.tex|grep -E 'src/(identity|layers|approach|encounters|marks|channels|match|exchange|stability)'|cut -c1-245; sed -n '275,336p' audit/fable-v1-report.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/natural.tex:1:\section
src/negative.tex:1:\section
src/zero.tex:1:\section
src/windows.tex:1:\section
38:\renewcommand{\sectionmark}[1]{\markboth{\thesection\enspace #1}{}}
39:\renewcommand{\headrulewidth}{.35pt}
43:\renewcommand{\themaintheorem}{\Alph{maintheorem}}
60:\newcommand{\R}{\mathbb R}
61:\newcommand{\Z}{\mathbb Z}
62:\newcommand{\E}{\mathbb E}
63:\newcommand{\PP}{\mathbb P}
64:\newcommand{\one}{\mathbf 1}
65:\newcommand{\diff}{\mathop{}\!\mathrm d}
66:\newcommand{\Tmin}{\tau_*}
67:\newcommand{\mv}{\mu_\perp}
68:\newcommand{\mx}[1]{|#1|_\infty}
69:\newcommand{\nearest}[1]{\lfloor #1\rceil}
70:\newcommand{\Rbar}{\overline R}
71:\newcommand{\dd}{\mathfrak d}
72:\newcommand{\Bw}{\mathcal B}
73:\newcommand{\cts}{\mathsf C}
74:\newcommand{\COST}{\mathsf D}
75:\newcommand{\step}[1]{\smallskip\noindent\emph{#1.}\enspace}
77:\renewcommand*\l@section{\@dottedtocline{1}{0pt}{2.25em}}
80:\renewcommand*\l@part[2]{\par\addvspace{.7em}\noindent\textbf{#1}\par\nobreak\smallskip}
82:\newcommand{\contentsgroup}[1]{%
 l g(a_1)+(l'-l)g(a_2)-l'g(y_{j+1}/l')\ge c_1 E_l(b)\,.
\end{equation}
After division by~$l'$ the difference is the integral against~$\varsigma$ of a triangular function between~$a_1,a_2$ with vertex at the weighted average. It has height at least~$c b u_l$ on the middle third. Use Theorem~\ref{d:doubling} there and~\eqref{d:both}.

The two successive pieces cost at least the sum of their free times and at most the strip cost to~$(l',y_{j+1})$ by substitution. For fixed~$j<k$, $2^j s\le l\le2^{j+1}s$, so Lemma~\ref{g:cost} applies on boundedly many time intervals and scales. All three reduced norms are at most~$C E_l(b)$ by~\eqref{d:power}, offsets~$O(b W_l)$. Choose~$c_0$ small for~\eqref{g:above}, then~$\epsilon$ small compared with~$c_1$ in~\eqref{g:jensen}. Each additive error is at most~$c_1 E_l(b)/10$ if the corresponding~$Z\le b^\delta$, $\delta>0$ small, by~\eqref{g:power} for large~$B$. This contradicts~\eqref{g:jensen}. Sum the bounds~$C\exp(-c b^\omega)$ over~$i,j\ge0$.
\end{proof}

\subsection{The profile as the start varies}

Extend~$F_{N,p}$ by linear interpolation.

\begin{theorem}\label{g:rough}
Uniformly for~$N\ge1$, for all~$x\ne y$ and~$v\ge1$,
\begin{equation}\label{g:rootinc}
 \PP\big(|F_{N,p}(x)-F_{N,p}(y)|>v\sqrt{|x-y|}\big)
 \le C\exp(-c v^\omega)\,.
\end{equation}
For~$0<\alpha<1/2$ and any interval~$I$ of length~$w>0$ the variable
\begin{equation}\label{g:holder}
 w^{\alpha-1/2}\sup_{\substack{x,y\in I\\x\ne y}}
 \frac{|F_{N,p}(x)-F_{N,p}(y)|}{|x-y|^\alpha}
\end{equation}
has a uniform stretched exponential tail.
\end{theorem}

\begin{proof}
Take integer starts~$0,w$, $w>0$. For~$w\ge W_N$ use~\eqref{g:flat} twice. Also replacing the first edge by an edge from the other site and traveling vertically in the first interior column gives in both directions
\begin{equation}\label{g:detour}
\section{Small intervals and nearly optimal paths}\label{a:sec}

We allow atoms. 
… [7620 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:47:51</summary>

````text
<current_time_reminder>It is 2026-12-13 13:47:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:47:57*

````text
exec
await eval(load("b"))("rg -n -o '(\\\\alpha|\\\\chi|\\\\nu|\\\\omega)_(\\{|\\+|-).{0,6}' $(sed -e 's@^@src/@' -e 's@$@.tex@' layout)|head -30; sed -n '163,180p' src/stability.tex; sed -n '62,83p' src/doubling.tex; rg -n '^\\\\(section|subsection|caption)|^.{0,30}\\\\(label|draw).*brace' src/stability.tex; sed -n '362,389p' audit/fable-v1-report.md; head -n 43 src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/identity.tex:51:\alpha_{i+1}(w
 \node[above] at (6,1.47) {middle column};
\end{tikzpicture}
\caption{A pair charged by both paths. If the two middle visits are far apart, the common pair~$(x,y)$ is exceptional for the problem from~$x$ to~$y$. We can condition on both covers before estimating the mass of exceptional pairs.}\label{fig:pairs}
\end{figure}

\begin{proof}
Use early and late bands with columns nearest~$n/8,n/5$ and~$4n/5,7n/8$. Take the early crossing as above. For the late crossing use the last visit to the left column and then the first subsequent visit to the right column. Thus all middle visits are between the crossings in path order.

By~\eqref{g:compact} and Lemma~\ref{a:control}, outside probability~$\delta/4$ every path considered for~$\lambda\le1$ stays within~$|P|\le C_*W$ with all subpaths of reduced cost at most~$C_* Q$, $C_*$ depending on~$D,\delta$. On these finite bands of lengths comparable to~$n$ use Corollary~\ref{k:mass}, adjusting constants by~\eqref{w:growth}. Choose minimum covers~$a,b$ measurably using only the respective band weights. Outside another~$\delta/4$ the product mass is at most an integer~$K=K(D,\delta)$.

For each pair~$x,y$ in the two bands apply Lemma~\ref{a:separate} to the problem between them in the original strip, with~$1/2$ interior to~$J$. Subpaths considered have slack at most~$\lambda Q$ by substitution and satisfy~\eqref{a:basic} for~$H\ge C_*$. The common control event fails with probability below~$\delta/4$ for large~$H$. Call a pair exceptional if its diameter bound fails on this event. Given~$\mathcal G$ the expected~$a\otimes b$ mass of exceptional pairs is at most~$K H^{-d_1}$ when the product mass is at most~$K$, since the covers are~$\mathcal G$-measurable. Take~$2K H^{-d_1}<\delta/4$, $2/H<r$, then~$n$ large and~$\lambda$ small. Off the stated exceptions the exceptional mass is below~$1/2$.

Choose representative paths at a maximal subset of middle heights separated by more than~$W/H$. The product of crossing pieces of each has mass at least one. Any pair common to two products is exceptional as in Figure~\ref{fig:pairs}. The remaining portions are disjoint, each of mass at least~$1/2$. Thus~$2K$ intervals of radius~$W/H$ suffice.
\end{proof}

\begin{corollary}\label{a:ind}
Take the sets~$\mathcal Y_n^1,\mathcal Y_n^2$ in two independent strips of the same length and with the same parameters~$D,\lambda$. For every fixed~$D$ the probability of finding two heights, one from each, within~$r W$ of one another tends to zero as~$n\to\infty$ and~$\lambda,r\to0$, uniformly in the direction and the common reference line.
\end{corollary}

Test~$\sqrt a H$ in~\eqref{u:R} at~$t$, with~$a>0$ fixed sufficiently small. We find
\begin{equation*}
 e_t(-a u)\le 2\dd_t(a u)\le 2\sqrt a H/n\le C e_t(u)\,.
\end{equation*}
The left side is at least~$(a u/2)\varsigma([t-au/2,t])$ and the right at most~$C u\varsigma([t,t+u])$. Move the common endpoint l
… [6857 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:47:57</summary>

````text
<current_time_reminder>It is 2026-12-13 13:47:57 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:48:01 UTC

Sections 10–12 now explain why ties between the two families can be set aside even when the weights have atoms, and why some translated edges get fresh independent weights. I’ve also made the averaging over the pin explicit before the proof.

*Tool call — 2026-12-13 13:48:03*

````text
exec
await eval(load("b"))("sed -n '136,167p' src/stability.tex; rg -n 'k:product|k:variation|\\\\zeta|standard deviation|tag\\{' src/{intro,road,response,smoothing,identity,layers,approach,encounters,marks,channels,match,exchange}.tex|cut -c1-220; sed -n '398,442p' audit/fable-v1-report.md; sed -n '162,181p' src/doubling.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{proof}

\subsection{All endpoint pairs at once}\label{a:all}

In a strip let~$\mathcal Y_n(D,\lambda)$ be all heights visited in column~$\lfloor n/2\rfloor$ by paths with endpoints in~$|P|\le D W$ on the faces and slack at most~$\lambda Q$ \emph{for their own endpoints}.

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
 \draw[pathA] (0,-1.18)--(.45,-1.12)--(.85,-.7)--(1.43,-.86)--(1.95,-.34)--(2.35,.04)--(2.77,.12)--(3.38,.83)--(3.9,.65)--(4.7,1.14)--(5.15,.85)--(5.58,.89)--(6,1.12)--(6.6,.79)--(7.21,1)--(7.78,.53)--(8.61,.71)--(9.37,.33)--(10.03,.22)--(10.4,.74)--(11,.68)--(11.45,1.08)--(12,.85);
 \draw[pathB] (0,.87)--(.65,.55)--(1.18,.67)--(1.49,.18)--(1.95,-.34)--(2.61,-.58)--(3.15,-.44)--(3.4,-.78)--(4.03,-.7)--(4.51,-1)--(5.1,-.77)--(5.65,-1.11)--(6,-.92)--(6.55,-1.22)--(7.3,-.88)--(7.9,-1.08)--(8.4,-.79)--(8.83,-.75)--(9.5,-.32)--(10.03,.22)--(10.71,-.36)--(11.24,-.41)--(12,-.91);
 \node[markpoint,label=below:$x$] at (1.95,-.34) {};
 \node[markpoint,label=above:$y$] at (10.03,.22) {};
 \draw[<->,>=Stealth,thin] (6,-.90)--(6,1.10) node[midway,right,fill=white,inner sep=2pt] {$>W/H$};
 \node[above] at (1.95,1.47) {early cover};
 \node[above] at (10.05,1.47) {late cover};
 \node[above] at (6,1.47) {middle column};
\end{tikzpicture}
\caption{A pair charged by both paths. If the two middle visits are far apart, the common pair~$(x,y)$ is exceptional for the problem from~$x$ to~$y$. We can condition on both covers before estimating the mass of exceptional pairs.}\label{fig:pairs}
\end{figure}

src/identity.tex:8: \zeta=h_0/100\,,\qquad 0<a<\zeta/100\,.
src/response.tex:13:From now on~$d$ denotes this displacement. For some~$0<\zeta<1/100$ we take
src/response.tex:15: N=mL\,,\qquad M=\lceil n^{1+\zeta}/L\rceil\,,\qquad M\le m<2M\,.
src/response.tex:61:Under~\eqref{U} there exist~$\zeta$ as in~\eqref{h:long} and~$a,\theta>0$ such that for each~$n,t$ there is a number~$\Gamma_{n,t}\in\R$ satisfying
src/response.tex:62:\begin{equation}\tag{R}\label{R}
src/response.tex:133:For~\eqref{h:join} cut a minimizing ordinary path in the ball of radius~$CN$ given by Proposition~\ref{g:root} and its proof. Subtract~$\psi(q)z_1+q z_2$. Testing the rounded endpoint of slope~$t_q$ 
src/road.tex:64:For the predi
… [5506 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:48:03</summary>

````text
<current_time_reminder>It is 2026-12-13 13:48:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:48:08*

````text
exec
await eval(load("b"))("rg -n 'k:product|k:variation|\\\\eqref\\{R\\}|\\\\ref\\{R\\}|Gamma|\\{R\\}\\b' $(sed -e 's@^@src/@' -e 's@$@.tex@' layout)|cut -c1-179; sed -n '109,126p' src/stability.tex; rg -n 'COST|mathrm\\s*D' src/{negative,zero}.tex|tail -8; head -n 10 src/natural.tex; sed -n '54,78p' src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/crossings.tex:109:\begin{equation}\label{k:product}
src/crossings.tex:118:\begin{lemma}\label{k:variation}
src/exchange.tex:242:The left side does not depend on the sampled list. Average the right side and use~\eqref{x:none} and~\eqref{x:measure}. This proves~\eqref{i:exchange}, hence~
src/marks.tex:88:Proposition~\ref{l:whole} with~$s_0=N$ gives cost and terminal displacement bounds in primed units up to polylogarithmic factors, since slack for the given start 
src/encounters.tex:108:There is a fixed~$\Gamma_0$ such that for~$H$ sufficiently large, $s/L\ge H^{\Gamma_0}$ and~$0\le v\le H^{-\Gamma_0}$, the following hold with probability a
src/encounters.tex:119:The sparse comparison of Proposition~\ref{a:compare} holds for the restricted problem in a band of whole layers of length~$l$, with its box inside the cylin
src/encounters.tex:133:Compare to the avoiding infimum, finite here. Take~$m=\lceil J^{C_1}\rceil$ with~$C_1$ large enough for~$R\le m^\gamma$ and total error below~$H^{-1}$. Choo
src/encounters.tex:205:for large~$n$. Indeed the units at length~$2\overline T r$ are comparable by~\eqref{w:growth}, and both margins are fixed. Take~$H$ large, then~$2\sigma\le 
src/identity.tex:209: \Gamma_{n,t}=\sum_{\bar o\in\bar{\mathcal O}}\E[\bar X_{\bar o}]\,.
src/identity.tex:211:Independence and~\eqref{i:sumX}--\eqref{i:mass} give the sum in~\eqref{i:exchange} as~$\mathcal R(\phi)-\Gamma_{n,t}\E[\phi(\Delta/Q)]$ up to a negative power
src/smoothing.tex:81:Assume~\eqref{R}. For some~$\chi>0$ uniformly in~$|t|,|x|\le1$,
src/smoothing.tex:83: \left|\mathcal H_n(x)-J(x,\sqrt{2\Gamma}\,\Bw)\right|\le C n^{-\chi}\,,
src/smoothing.tex:84: \qquad 0<c\le\Gamma\le C
src/smoothing.tex:90:Use~\eqref{j:match}. For either process restrict to~$|Y|\le R=(\log n)^D$ with expected error~$O(n^{-1})$ by~\eqref{j:out} for~$D$ large. Recall the upper bou
src/smoothing.tex:92:Round each~$WY$ down to the grid of spacing~$\lceil n^{-\beta/2}W\rceil$ based at zero. At each occupied point keep the least price~$\mathcal K(Y)-xY$ among t
src/smoothing.tex:98:by~\eqref{d:mean}. Choose~$R_0$ large enough that truncation of both minima at~$R_0$ costs at most~$c_1/4$ in total using~\eqref{j:out}. On this fixed interva
src/response.tex:61:Under~\eqref{U} there exist~$\zeta$ as in~\eqref{h:long} and~$a,\theta>0$ such that for each~$n,t$ there is a number~$\Gamma_{n,t}\in\R$ satisfying
src/response.tex:63: \left|\mathcal R(\phi)-\Gamma_{n,t}\E[\phi(\Delta/Q)]\right|\le C n^{-\theta}
src/response.tex:102:One coefficient works for all tilts in~\eqref{h:window}. We deduce Theorem~\ref{th:main} from~\eqref{R} before proving it in Sections~\ref{i:sec}--\ref{x:sec}
src/response.tex:138:Assume~\eqref{R} and put
src/response.tex:146:Uniformly in~$n,t$ we have~$-C n^{-a_0}\le\Gamma_{n,t}\le C$.
src/response.tex:150:Take two zero-price singletons at distance~$s=s_*+jd$, $j\ge0$. By~\eqref{h:constant},~\eqref{R} gives
src/response.tex:152: G(s
… [6751 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:48:08</summary>

````text
<current_time_reminder>It is 2026-12-13 13:48:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:48:15*

````text
exec
await eval(load("b"))("rg -n 'product|cover[s ]|ordered list' src/{stability,identity,layers,approach,encounters,marks,match,exchange}.tex|grep -E 'mass|fractional|ordered|\\bcover[s ]|product of the'|cut -c1-245; rg -n '(^|[^a-zA-Z])s_.?\\b|\\\\label\\{main|kappa' src/intro.tex; sed -n '14,38p' src/road.tex; sed -n '102,105p' src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/match.tex:194:Mark all visits in chosen boxes and all visits in central layers~$|u|\le1$ with~$|y|\le D+2$, using layer copies and including either side of any displacement. Every edge differing from the original option in sample~$k$ has bot
src/match.tex:301:Use Proposition~\ref{v:main} eight times with test exceptions below~$\eta/8$. Given passing inputs, independent fresh choices give simultaneous success for some entries of the eight lists with probability at least~$2^{-8}$. Eac
src/stability.tex:165:\caption{A pair charged by both paths. If the two middle visits are far apart, the common pair~$(x,y)$ is exceptional for the problem from~$x$ to~$y$. We can condition on both covers before estimating the mass of exceptiona
src/stability.tex:171:By~\eqref{g:compact} and Lemma~\ref{a:control}, outside probability~$\delta/4$ every path considered for~$\lambda\le1$ stays within~$|P|\le C_*W$ with all subpaths of reduced cost at most~$C_* Q$, $C_*$ depending on~$D,\del
src/stability.tex:173:For each pair~$x,y$ in the two bands apply Lemma~\ref{a:separate} to the problem between them in the original strip, with~$1/2$ interior to~$J$. Subpaths considered have slack at most~$\lambda Q$ by substitution and satisfy
src/stability.tex:175:Choose representative paths at a maximal subset of middle heights separated by more than~$W/H$. The product of crossing pieces of each has mass at least one. Any pair common to two products is exceptional as in Figure~\ref{
src/identity.tex:211:Independence and~\eqref{i:sumX}--\eqref{i:mass} give the sum in~\eqref{i:exchange} as~$\mathcal R(\phi)-\Gamma_{n,t}\E[\phi(\Delta/Q)]$ up to a negative power. Use~$\epsilon<c_1/2$ to absorb products of errors and absolute s
22:\begin{equation}\label{main:size}
26:\begin{equation}\label{main:tail}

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
One coefficient works for all tilts in~\eqref{h:window}. We deduce Theorem~\ref{th:main} from~\eqref{R} befo
… [250 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:48:15</summary>

````text
<current_time_reminder>It is 2026-12-13 13:48:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:48:30*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('windows',[[S`In particular~$\Var`,S`We prove the theorem in Section~\ref{q:natural}. In particular~$\Var`],[S`For the reverse implication set~$s=u/\dd_t(u)^2$, so~$R(s,t)=u/\dd_t(u)$.`,S`Indeed, to recover the second difference from the variance, put~$s=u/\dd_t(u)^2$. Then~$R(s,t)=u/\dd_t(u)$ and~\eqref{w:growth} allows us to round~$s$.`],[S`If a central crossing`,S`Sections~\ref{n:negative} and~\ref{z:sec} prove the proposition by contradiction. If a central crossing`]])
await M('negative',[[S`Let endpoints and costs vary together by passing to limits of epigraphs.`,S`We allow the endpoints to move with the costs by taking limits of epigraphs. This will give convergence of localized minima without requiring pointwise convergence of the costs.`]])
await M('natural',[[S`gives the claimed~$1/2$-H\"older continuity.
\end{proof}`,S`gives the claimed~$1/2$-H\"older continuity.
\end{proof}

This identifies the fluctuation scale in terms of~$\dd_t$. It remains to show that~$\dd_t(u)$ is quadratic in~$u$.`]])
for(let file of ['doubling','profiles','smoothing','layers'])await M(file,[[/\bp_([01])\b/g,(_,idx)=>idx==="0"?S`\alpha_-`:S`\alpha_+`,-1]])
await M('doubling',[[S`\begin{proposition}\label{d:positive}`,S`The next estimate will give the mean correction in~\eqref{main:size} once the fluctuation scale is known.

\begin{proposition}\label{d:positive}`]])
await M('profiles',[[S`Thus~$K$ is the reduced norm when time increases by~$l$ and the transverse coordinate changes by~$y$.`,S`Thus~$K(l,y)$ is the reduced norm for time~$l$ and transverse displacement~$y$. In Part~V we distinguish it from the random costs~$K_i$.`],[S`Extend~$F_{N,p}$ by linear interpolation.`,S`Extend~$F_{N,p}$ by linear interpolation. We strengthen the second moment bound of Theorem~\ref{c:stat} to a stretched exponential tail.`]])
await eval(load('b'))("head -1 src/zero.tex; sed -n '15,36p' src/intro.tex; sed -n '3,27p' src/identity.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:










\section{Zero costs in consecutive strips}\label{z:zero}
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

We compare two experiments. Move the groups apart and express the change in expected cost as a signed sum over layers. Or leave them fixed and record where the optimizers first agree at a cut. In the second experiment at most one layer contributes. Interchanging pieces of two independent environments will let us exchange the two contributions.

We retain the setting of Section~\ref{h:sec}. Normalize~$\min f_A=\min f_B=0$. We will choose~$h_0\in(0,10^{-4})$ sufficiently small depending only on the law, and take
\begin{equation}\label{i:choice}
 \zeta=h_0/100\,,\qquad 0<a<\zeta/100\,.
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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:48:31</summary>

````text
<current_time_reminder>It is 2026-12-13 13:48:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:48:48*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('windows',[[S`\ref{z:sec}`,S`\ref{z:zero}`]])
await M('natural',[[S`is quadratic in~$u$`,S`is comparable to~$u^2$ uniformly in~$t$`]])
await M('profiles',[[S`random costs~$K_i$.`,S`random layer costs~$K^{(i)}$.`]])
await M('crossings',[[S`A fractional vertex cover`,S`We need to count paths through a middle region by observing only their early and late crossings. Fractional covers let us use a bound on disjoint crossings twice, once on either side, and charge each path to pairs of vertices.

A fractional vertex cover`]])
await L('crossings',[[S`Suppose paths chosen`,S`\begin{lemma}\label{k:pairs}
Consider a family of geodesics selected with common secondary weights in the same graph. On each take two disjoint pieces in path order, with fractional covers~$a,b$ of the two families of pieces. If every visit to a given region occurs between these pieces, then`],[S` \le\left(\sum_x a(x)`,s=>s+S`
\end{lemma}
\begin{proof}
Take one path per list. The ordered pairs of vertices on its two pieces carry mass at least one under~$a\otimes b$. Two paths sharing a pair have the same selected subpath between its vertices, hence the same list. Sum over the disjoint sets of pairs.
\end{proof}`,2]])
await M('stability',[[S`We allow atoms. To separate nearly optimal paths far apart we change weights in a small fraction of boxes.`,S`Since the weights may have atoms, we measure concentration on intervals relative to the fluctuation scale. To rule out widely separated nearly optimal paths we change weights in a small fraction of boxes.`],[S`A pair charged by both paths. If`,S`A pair charged by both paths. The bracket marks the middle half of the original strip, independent of both covers. If`],[S` We can condition on both covers before estimating the mass of exceptional pairs.`,``],[S`Choose representative paths at a maximal subset of middle heights separated by more than~$W/H$. The product of crossing pieces of each has mass at least one.`,S`Use the argument of Lemma~\ref{k:pairs} with an exceptional set of pairs. Take representatives at a maximal set of middle heights separated by more than~$W/H$. The product of the two pieces of each path has mass at least one.`]])
await eval(load('b'))("sed -n '109,126p' src/crossings.tex; head -23 src/smoothing.tex; sed -n '98,109p;133,151p;160,175p' src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:








\begin{lemma}\label{k:pairs}
Consider a family of geodesics selected with common secondary weights in the same graph. On each take two disjoint pieces in path order, with fractional covers~$a,b$ of the two families of pieces. If every visit to a given region occurs between these pieces, then
\begin{equation}\label{k:product}
 \#\{\text{distinct ordered lists of visits to the middle region}\}
 \le\left(\sum_x a(x)\right)\left(\sum_y b(y)\right)\,.
\end{equation}
\end{lemma}
\begin{proof}
Take one path per list. The ordered pairs of vertices on its two pieces carry mass at least one under~$a\otimes b$. Two paths sharing a pair have the same selected subpath between its vertices, hence the same list. Sum over the disjoint sets of pairs.
\end{proof}

\subsection{A bound on the variation at successive cuts}

For one path we will use a second counting argument which allows an initial interval wider than~$W_s$. Let~$m$ be a large integer with~$l=\lfloor s/m\rfloor\ge2$. Here we allow any prescribed integer lengths~$s/(2m)\le l_j\le2s/m$ with sum~$s$, using the corresponding column locations~$L_j$. For a crossing~$\pi$ write~$x_j$ for its first visit to column~$L_j$, $\pi_j$ for the piece from~$x_{j-1}$ to~$x_j$, and~$h_j=\lfloor P(x_j)/W_l\rfloor$. The reference line for these heights can be translated vertically.

\begin{lemma}\label{k:variation}
Outside probability~$C\exp(-c m)$, simultaneously for every simple crossing~$\pi$ with~$|P(x_0)|\le m^{1/4} W_s$ and~$A(\pi)\le m^{1/4} Q_s$,
\section{Brownian boundary data and the second derivative}\label{j:sec}

A strip of length~$n$ produces random costs to a joining column. Independently, the remaining strip produces a price as a function of height there. When that price is Brownian, changing the tilt shifts a single Gaussian variable. This makes the expectation smooth even for discrete weights.

On~$\mathcal G_W=W^{-1}\Z$ define
\begin{equation}\label{j:cost}
 \mathcal K(Y)=\frac{D_n(0,z)-n\psi(p)-p z}{Q}\,,\qquad z=\nearest{nt}+WY\,.
\end{equation}
For a continuous process~$B$ independent of the strip, with~$B(0)=0$, put, whenever the minimum is attained and integrable,
\begin{align}
 J_R(x,B)&=-\E\Big[\min_{Y\in\mathcal G_W,\ |Y|\le R}
           \big\{\mathcal K(Y)-xY+B(Y)\big\}\Big]\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
 \mathcal H_n(x)&=\frac nQ\left(\psi(p)-\psi(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
\end{align}
Write~$J(x,B)=J_\infty(x,B)$. The function~$\mathcal H_n$ is convex, with value and derivative zero at zero. We use both the deterministic length~$N$ and the length averaged uniformly over~\eqref{h:long}. For the process
\begin{equation}\label{j:profile}
 B_q(Y)=Q^{-1}\big(F_{N,q}(WY)-F_{N,q}(0)\big)
\end{equation}
use an independent strip, interpolating linearly between heights.

\begin{lemma}\label{j:loc}
Let~$B=B_q$ or~$B=\sigma\Bw$ for~$0\le\sigma\le C_*$, or more generally let~$B(0)=0$ and assume the tail bound in~\eqr
… [3622 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:48:48</summary>

````text
<current_time_reminder>It is 2026-12-13 13:48:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:48:53*

````text
exec
await eval(load("b"))("sed -n '30,47p;77,107p;110,185p' src/smoothing.tex; sed -n '78,97p' src/response.tex; rg -n 'K_i|K\\^|\\\\zeta' src/road.tex; rg -n 'secondary' src/basic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\begin{proof}
By~\eqref{g:compact} the central cost has a uniform stretched exponential tail. By~\eqref{g:below}, for all~$Y$ simultaneously,
\begin{equation*}
 \mathcal K(Y)\ge \frac1{2Q}K(n,WY+\nearest{nt}-nt)
       -C(Z+\log(2+|Y|))^C
\end{equation*}
for such a~$Z$. On~$A\le|Y|\le2A$ for large~$A$, the first term is at least~$c A\min\{A^{\alpha_--1},Q\}$ by~\eqref{d:both}--\eqref{d:power} when~$A u_n\le u_0/3$, and by strict convexity giving~$K\ge c A W$ otherwise. Thus it exceeds~$8A$ for large~$A,n$. The supremum of~$|B|/\sqrt A$ on this annulus has a uniform stretched exponential tail. Hence~$\inf V$ there is above~$2A>\mathcal K(0)$ outside probability~$C\exp(-c A^\omega)$. Its negative part has~$L^{2r}$ norm at most~$C_r(1+A)$ by dropping the shape term. Sum over dyadic annuli, using Cauchy--Schwarz on the exceptions and the same bounds on the central region. This gives existence and~\eqref{j:bound}--\eqref{j:out}.
\end{proof}

\subsection{The cost at one joining column}

Put~$m_s(q)=\E[F_{s,q}(0)]$ at deterministic lengths. By~\eqref{g:flat},
\begin{equation}\label{j:mean}
 |m_s(q)-s \psi(q)|\le C Q_s(t_q)\,.
\end{equation}

\begin{lemma}\label{j:join}

\subsection{A common Brownian comparison}

\begin{proposition}\label{j:BM}
Assume~\eqref{R}. For some~$\chi>0$ uniformly in~$|t|,|x|\le1$,
\begin{equation}\label{j:compare}
 \left|\mathcal H_n(x)-J(x,\sqrt{2\Gamma}\,\Bw)\right|\le C n^{-\chi}\,,
 \qquad 0<c\le\Gamma\le C
\end{equation}
for all sufficiently large~$n$.
\end{proposition}

\begin{proof}
Use~\eqref{j:match}. For either process restrict to~$|Y|\le R=(\log n)^D$ with expected error~$O(n^{-1})$ by~\eqref{j:out} for~$D$ large. Recall the upper bound on~$\Gamma$ in Lemma~\ref{h:kappa}.

Round each~$WY$ down to the grid of spacing~$\lceil n^{-\beta/2}W\rceil$ based at zero. At each occupied point keep the least price~$\mathcal K(Y)-xY$ among the assigned sites. Only the profile evaluation moves, with expected error at most~$C(1+R)^{1/4}n^{-\beta/8}$ by~\eqref{g:holder}. There are at most~$n^\beta$ occupied points with spacing at least~$s_*$. Condition on prices and~$N$, multiply prices by~$Q$ and apply Proposition~\ref{h:gauss}. Brownian scaling gives the approximation since~$\Gamma$ is common over~$N,q$.

At~$x=0$ the function~$\mathcal H_n$ vanishes and
\begin{equation*}
 J(0,0)=-\frac{\E[F_{n,p}(0)]-n\psi(p)}Q\le -c_1
\end{equation*}
by~\eqref{d:mean}. Choose~$R_0$ large enough that truncation of both minima at~$R_0$ costs at most~$c_1/4$ in total using~\eqref{j:out}. On this fixed interval the change upon adding the Brownian input is bounded by~$C\sqrt{\Gamma R_0}$. The approximation at zero now gives a uniform positive lower bound on~$\Gamma$.
\end{proof}

\subsection{Smoothing with a single normal coordinate}

\begin{proposition}\label{j:CM}
Fix~$0<c_*<C_*<\infty$ and set~$J(x)=J(x,\sigma\Bw)$ with~$\sigma\in[c_*,C_*]$. Uniformly for sufficiently large~$n$, $|t|\le1$ and~$|x|\l
… [8074 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:48:53</summary>

````text
<current_time_reminder>It is 2026-12-13 13:48:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:49:00*

````text
exec
await eval(load('b'))("sed -n '42,77p;184,210p' src/smoothing.tex; sed -n '38,60p' src/response.tex; tail -10 src/exchange.tex; rg -n '(\\(R\\)|\\{R\\}|\\\\zeta|K_i\\b|H_s\\b|H_l\\b)' src/{front,road,identity,layers,approach,encounters,marks,channels,match,exchange}.tex|cut -c1-220; rg 'paragraph|step|remark' src/00.tex",2300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
The full strip permits additional paths. Cut an ordinary minimizer of tilt~$q$ at its first hit of column~$n$. By Proposition~\ref{g:root} this height is within~$n/8$ of~$nt_q$ and the endpoint within~$(n+N)/8$ of~$(n+N)t_q$, outside probability~$C\exp(-c n^\omega)$ since~$W_s(t_q)/s$ decays at a power rate. Both chord slopes are bounded. Compare both pieces to free costs, then apply Lemma~\ref{g:strip} with allowance~$n^{1/16}$ uniformly over the possible pairs. On exceptions use the full minimum from below and test~$z=0$ from above, using~\eqref{g:flat} and prescribed path moments.
\end{proof}

Take~$N$ uniform over~\eqref{h:long}. Then
\begin{equation}\label{j:match}
 |\mathcal H_n(x)-J(x,B_q)|\le C(n^{-\zeta/2}+n^{-1/8})\qquad(|x|\le1)\,.
\end{equation}
Indeed, with~$j_*=n/L$, telescoping gives
\begin{align*}
 \E_N[m_{n+N}(q)-m_N(q)]
 &=\frac1M\sum_{j=0}^{j_*-1}\big(m_{(2M+j)L}(q)-m_{(M+j)L}(q)\big)\\
 &=n\psi(q)+O\big(\sqrt{n/(M L)}\,Q\big)
\end{align*}
by~\eqref{j:mean} and~\eqref{h:tilts}. On the other hand subtracting~$F_{N,q}(\nearest{nt})$ inside the minimum and using stationarity gives
\begin{equation*}
 \E[V_N^*-F_{N,q}(\nearest{nt})]=n\psi(p)-x\nearest{nt}/Q-Q J(x,B_q)\,.
\end{equation*}
Combine these identities with~\eqref{j:single} and divide by~$Q\ge c n^{1/4}$. Rounding contributes at most~$C/Q^2$. This proves~\eqref{j:match}. Averaging the length avoids any assumption about the existence of an infinite-strip limit.

\end{equation*}
The speed is bounded above and away from zero on each compact chart. The curvature is therefore bounded below by a positive constant and is H\"older continuous, including at the chart boundaries.

It follows that~$\dd_t(v)\asymp v^2$ for uniformly small~$v$. Since~$u_s\to0$ uniformly, the equation~$s\dd_t(u_s)=Q_s$ gives
\begin{equation}\label{j:third}
 Q_s\asymp s^{1/3}\,,\qquad W_s\asymp s^{2/3}\,.
\end{equation}
Apply Theorem~\ref{w:natural}, Proposition~\ref{d:positive} and~\eqref{u:tail}, interchanging and reflecting axes, to obtain~\eqref{main:size} and~\eqref{main:tail}.
\end{proof}

It remains to prove Theorem~\ref{h:response}. Throughout its proof we use~$Q_s,W_s$ at their variable scales, without~\eqref{j:third}.
\subsection{The comparison}

Take an exponent~$a>0$, two nonempty subsets~$I_A,I_B$ of the integers in~$[-n^aW,n^aW]$ with
\begin{equation}\label{h:spacing}
 \min I_B-\max I_A\ge n^{-a}W\,,
\end{equation}
and any real prices~$f_A,f_B
… [4192 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:49:00</summary>

````text
<current_time_reminder>It is 2026-12-13 13:49:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:49:11*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await L('response',[[S`We keep~$|t|`,S`Fix~$|t|\le1$ and~$p=g'(t)$, with the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref{g:dual}. For large integers~$k$ and a fixed~$\zeta\in(0,1/100)$ we use the lengths, displacement and tilts
\begin{align}
 n&=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad d=\lfloor W_L\rfloor\,,\label{h:sizes}\\
 N&=mL\,,\qquad M=\lceil n^{1+\zeta}/L\rceil\,,\qquad M\le m<2M\,,\label{h:long}\\
 q&=p+x/Q\,,\qquad |x|\le1\,.\label{h:window}
\end{align}
The choice of powers makes the layers short enough that~$d/W$ tends to zero at a power rate, yet long enough to make the cost of joining layers negligible compared with~$Q$.`,13]])
await eval(load("b"))("head -19 src/response.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\contentsgroup{From the response formula to curvature}
\section{The response to separating two groups of starts}\label{h:sec}

Return to the integrated comparison of Section~\ref{contacts}. Insert a function of the lag and move a whole group of points at once. We will see that, to leading order, the expected minimum changes as if a single Gaussian increment had been added to the prices of that group.

\subsection{Layers and tilts}

Fix~$|t|\le1$ and~$p=g'(t)$, with the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref{g:dual}. For large integers~$k$ and a fixed~$\zeta\in(0,1/100)$ we use the lengths, displacement and tilts
\begin{align}
 n&=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad d=\lfloor W_L\rfloor\,,\label{h:sizes}\\
 N&=mL\,,\qquad M=\lceil n^{1+\zeta}/L\rceil\,,\qquad M\le m<2M\,,\label{h:long}\\
 q&=p+x/Q\,,\qquad |x|\le1\,.\label{h:window}
\end{align}
The choice of powers makes the layers short enough that~$d/W$ tends to zero at a power rate, yet long enough to make the cost of joining layers negligible compared with~$Q$.
We write~$Q_s(t')=R(s,t')$, $W_s(t')=Q_s(t')^2$ when the slope differs from~$t$. Uniformly for these tilts, for large~$n$,
\begin{equation}\label{h:tilts}
 |t_q-t|\le C u_n\,,\qquad
 Q_s(t_q)\asymp Q_s\quad(1\le s\le n)\,,\qquad
 Q_s(t_q)\le C\sqrt{s/n}\,Q\quad(s\ge n)\,.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:49:11</summary>

````text
<current_time_reminder>It is 2026-12-13 13:49:11 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:49:14 UTC

The proof now points readers from the variance estimate in Section 14 to its proof in Section 17. I’ve grouped the lengths, displacement and tilts in Section 22, and I’m spelling out the covariance calculation that gives the positive lower bound on curvature.

*Tool call — 2026-12-13 13:49:42*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('response',[[S`Under~\eqref{U} there exist~$\zeta$ as in~\eqref{h:long} and~$a,\theta>0$ such that for each~$n,t$ there is a number~$\Gamma_{n,t}\in\R$ satisfying`,S`Under~\eqref{U} there are~$\zeta\in(0,1/100)$ and~$a,\theta>0$ such that for every sufficiently large~$n=k^{20}$ and every~$|t|\le1$ there is a number~$\Gamma_{n,t}\in\R$ satisfying`],[S`\tag{R}\label{R}`,S`\label{R}`],[S`uniformly over the groups, prices, tests, lengths and tilts above.`,S`uniformly in~$t$, the two groups, their prices, the test~$\phi$, and all~$N,q$ in~\eqref{h:long}--\eqref{h:window}.`],[S`We deduce Theorem~\ref{th:main} from~\eqref{R} before proving it in Sections~\ref{i:sec}--\ref{x:sec}.`,S`Section~\ref{j:sec} deduces Theorem~\ref{th:main} from~\eqref{R}. Sections~\ref{i:sec}--\ref{x:sec} prove Theorem~\ref{h:response}.`],[S`compared with~$Q$.
We write`,S`compared with~$Q$.

We write`]])
for(let file of ['response','smoothing','identity','marks'])await M(file,[[S`\zeta`,S`\zeta_*`,-1]])
await L('smoothing',[[S`for such a~$Z$`,S`where~$Z$ also has such a tail. For~$D\le|Y|\le2D$ with~$D$ large, the first term is at least~$c D\min\{D^{\alpha_--1},Q\}$. This follows from~\eqref{d:both}--\eqref{d:power} when~$D u_n\le u_0/3$ and from strict convexity, giving~$K\ge c D W$, otherwise. Thus the first term exceeds~$8D$ for large~$D,n$. The supremum of~$|B|/\sqrt D$ on this annulus has a uniform stretched exponential tail. Outside probability~$C\exp(-c D^\omega)$ we have~$\mathcal K(0)<2D$ and the two errors from~$Z$ and~$B$ total less than~$2D$. Even after subtracting~$xY$, the infimum of~$V$ there exceeds~$2D$. Its negative part has~$L^{2r}$ norm at most~$C_r(1+D)$ by dropping the shape term. Sum over dyadic annuli, using Cauchy--Schwarz on the exceptions and the same bounds on the central region. This gives existence and~\eqref{j:bound}--\eqref{j:out}.`],[S`Assume~\eqref{R}. For some~$\chi`,S`Assume Theorem~\ref{h:response}. For some~$\chi>0$ and all sufficiently large~$n$, uniformly in~$|t|,|x|\le1$, we have`],[S` \left|\mathcal H_n(x)-J(x,\sqrt`,S` \left|\mathcal H_n(x)-J(x,\sqrt{2\Gamma}\,\Bw)\right|\le C n^{-\chi}\,.
\end{equation}
Moreover~$0<c\le\Gamma\le C$ uniformly in~$n,t$.`,4],[S`At~$x=0$ the function`,S`\step{Why the variance is bounded away from zero}
Without the Brownian input the flat crossing has a strictly positive mean excess. At~$x=0$ the function~$\mathcal H_n$ vanishes, whereas`],[S`This is nondecreasing. Taking`,S`This coefficient is nondecreasing in~$Y$. Taking the largest maximizer in ties,~$Y^*$ is nondecreasing in~$G_I$ by comparison of the two optimizers. With the other variables fixed, let~$G_I'$ be an independent copy and~$Y^{*\prime}$ its maximizer. In this conditional law
\begin{equation*}
 \Cov[Y^*,G_I]=\tfrac12\E[(Y^*-Y^{*\prime})(G_I-G_I')]\ge0\,.
\end{equation*}`]])
await M('smoothing',[[S`The two-sample covariance identity gives a uniform positive lower bound there. Thus~$J_R''(x)\ge c$ uniformly.`,S`On~$\{G_I\ge M_0,\,G_I'\le-M_0\}$ the product in the covariance formula is at least~$2M_0$. This event has fixed positive probability. Averaging over the remaining variables and using the coefficient~$\sqrt2/\sigma$ yields~$J_R''(x)\ge c$.`],[S`It remains to prove Theorem~\ref{h:response}. Throughout its proof we use~$Q_s,W_s$ at their variable scales, without~\eqref{j:third}.`,S`\paragraph{Inputs to Part V.} The proof of Theorem~\ref{h:response} uses the variable scales~$Q_s,W_s$ and the estimates of Parts II and III. In particular it uses neither the curvature bound~\eqref{main:shape} nor the powers in~\eqref{j:third}.`]])
await eval(load('b'))("sed -n '78,105p' src/smoothing.tex; grep -onE '.{0,15}\\\\zeta_\\*.{0,15}' src/{response,smoothing,identity,marks}.tex; rg -n 'H\\^\\{|H_[ls]|g:H|h:repair' src/{response,profiles,layers}.tex|cut -c1-169")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:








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

Round each~$WY$ down to the grid of spacing~$\lceil n^{-\beta/2}W\rceil$ based at zero. At each occupied point keep the least price~$\mathcal K(Y)-xY$ among the assigned sites. Only the profile evaluation moves, with expected error at most~$C(1+R)^{1/4}n^{-\beta/8}$ by~\eqref{g:holder}. There are at most~$n^\beta$ occupied points with spacing at least~$s_*$. Condition on prices and~$N$, multiply prices by~$Q$ and apply Proposition~\ref{h:gauss}. Brownian scaling gives the approximation since~$\Gamma$ is common over~$N,q$.

\step{Why the variance is bounded away from zero}
Without the Brownian input the flat crossing has a strictly positive mean excess. At~$x=0$ the function~$\mathcal H_n$ vanishes, whereas
\begin{equation*}
 J(0,0)=-\frac{\E[F_{n,p}(0)]-n\psi(p)}Q\le -c_1
\end{equation*}
by~\eqref{d:mean}. Choose~$R_0$ large enough that truncation of both minima at~$R_0$ costs at most~$c_1/4$ in total using~\eqref{j:out}. On this fixed interval the change upon adding the Brownian input is bounded by~$C\sqrt{\Gamma R_0}$. The approximation at zero now gives a uniform positive lower bound on~$\Gamma$.
\end{proof}

\subsection{Smoothing with a single normal coordinate}

\begin{proposition}\label{j:CM}
Fix~$0<c_*<C_*<\infty$ and set~$J(x)=J(x,\sigma\Bw)$ with~$\sigma\in[c_*,C_*]$. Uniformly for sufficiently large~$n$, $|t|\le1$ and~$|x|\le1$,
\begin{equation}\label{j:curv}
src/response.tex:8:$ and a fixed~$\zeta_*\in(0,1/100)$ w
src/response.tex:11: M=\lceil n^{1+\zeta_*}/L\rceil\,,\qq
src/response.tex:56:{U} there are~$\zeta_*\in(0,1/100)$ a
src/response.tex:128:}\le C n^{1/20+\zeta_*+19/1280}$.
src/smoothing.tex:64:B_q)|\le C(n^{-\zeta_*/2}+n^{-1/8})\q
src/identity.tex:8: \zeta_*=h_0/100\,,\qqu
src/identity.tex:8:ad 0<a<\zeta_*/100\,.
src/marks.tex:8: c n^{\zeta_*/10}Q\le Q_N'\l
src/marks.tex:8:e C n^{\zeta_*/2}Q\,,
src/marks.tex:93:$. This fixes~$\zeta_*,a$ by~\eqref{i
src/marks.tex:93:or instance~$a=\zeta_*/200$. Also, wi
src/marks.tex:109:r~$\vartheta_1=\zeta_*/40$, the above
src/marks.tex:167:}{W_r}\le C n^{\zeta_*+h_0/4}\,,\qqua
src/layers.tex:7:Extend past the end cuts by independent layers as needed. Take~$|t|\le5/4$, with~$K,H_l,S$ as in~\eqref{g:shape},~\eqref{g:H} and Lemma~\ref{h:repair}. 
src/layers.tex:28: E=C_\epsilon\left(Z_I+\log(2+h_I/l)+\log H_l(x,y)\right)^{C_\epsilon} Q_l
src/layers.tex:43:
… [963 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:49:43</summary>

````text
<current_time_reminder>It is 2026-12-13 13:49:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:49:47*

````text
exec
text([load('reviewbuild'),load("bsh8"),load('xrefbook')]);await eval(load('b'))("sed -n '25,48p;91,169p;181,219p' src/identity.tex; head -n 43 src/layers.tex; sed -n '113,121p' src/response.tex",3980)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (ms=7000)=>await eval(load('b'))(\"set -o pipefail; bash run.sh all | grep -v '^unused'; grep -nE 'label\\\\{(fig:|u:record|th:main|main:|b:length|j:dyadic|j:log)' out/planar.aux|cut -c1-52\",800,ms)","intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness windows negative zero natural doubling profiles crossings stability response smoothing identity layers approach encounters marks","async (name='test',out='test')=>await eval(load('b'))(\"python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/\"+name+\".tex --aux out/\"+name+\".aux --unit section --statement-envs maintheorem --out out/xref-\"+out+\"; head out/xref-\"+out+\"/cycles.tsv; head -3 out/xref-\"+out+\"/citations.tsv; cp out/\"+name+\".json out/xref-\"+out+\"/spans.json\")"]
Use~$+\infty$ at missing initial sites. Thus
\begin{equation}\label{i:level}
 M_J=\min_y(D_i^J(y)+H_i(y))=U_J-N\psi(p)\,,\qquad
 \Delta=M_A-M_B\,.
\end{equation}
These use only layers before and after the cut respectively. Attainment and integrability follow as after~\eqref{h:layer}. At unbounded intermediate heights the tilted prefix cost grows linearly while the tilted remainder is bounded below up to a logarithm almost surely.

At lag~$b$ put
\begin{equation}\label{i:C}
 \begin{split}
 V(b)&=\min(M_A,M_B+b)\,,\\
 D_i(y)&=\min(D_i^A(y),D_i^B(y)+b)\,,\qquad
 \alpha_i(y)=\one_{\{D_i^A(y)<D_i^B(y)+b\}}\,.
 \end{split}
\end{equation}
For~$i\ge1$ labels one form a lower interval since~\eqref{b:monge} and composition from ordered sets make~$D_i^A-D_i^B$ nondecreasing. Write~$z_i(b)$ for its last height, allowing~$\pm\infty$. At~$i=0$ extend labels to missing sites by cutting off halfway between~$\max I_A$ and~$\min I_B$ rounded down. Ties at positive cuts occur at only countably many lags per sample.

\subsection{Neighboring cuts}

Impose a costless displacement~$-d$ at cut~$i$ on label one, without linear subtraction. The minimum becomes
\begin{equation*}
 P_i(b)=\min_y\{D_i(y)+H_i(y-d\alpha_i(y))\}\,.
\end{equation*}
To compare with~$P_{i+1}$ change only layer~$i$. For a cutoff~$z$ translate down by~$d$ the old edges with midpoint~$(iL+u,v)$ satisfying~$v-tu\le z+1/2$. Leave the others in place and fill vacancies from an independent auxiliary field, common to all cutoffs for the layer. Denote the reduced kernel by~$\widetilde K^{(i)}_z$. In this coupling alone replace~$|z|>n^3$ by the corresponding infinity, translating everything or nothing. Given all other layers, $z_i(b)$ is determined by the past, so the changed layer retains its product law. With~$z=z_i(b)$ compare
For each fixed~$D>0$,
\begin{equation}\label{i:sum}
 \left|\mathcal R(\phi)-\frac1d\sum_{i=0}^{m-1}
 \E\Big[\int_{-n^4}^{n^4}\phi((b-\delta d)/Q)V_i^*(b)\,\diff b\Big]\right|
 \le C d/W+C_D n^{-D}\,.
\end{equation}
\end{proposition}

\begin{proof}
Set~$c=b-\delta d$. At the initial column
\begin{equation*}
 P_0(b)+N\psi(p)-\delt
… [11904 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:49:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:49:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:49:54*

````text
exec
await eval(load('b'))("sed -n '47,62p;164,182p' src/identity.tex; sed -n '106,113p' src/response.tex; sed -n '36,45p' src/profiles.tex; head -6 src/{approach,encounters,marks,channels,match,exchange}.tex; rg -n -o '.{0,16}(^|[^a-zA-Z\\\\])H(_[ls]|_\\{[a-z]_*\\w*\\})\\b.{0,23}' src/{profiles,response,layers,approach,encounters,marks,channels,match,exchange}.tex | head -40; sed -n '329,364p;438,458p' audit/fable-v1-report.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{equation*}
To compare with~$P_{i+1}$ change only layer~$i$. For a cutoff~$z$ translate down by~$d$ the old edges with midpoint~$(iL+u,v)$ satisfying~$v-tu\le z+1/2$. Leave the others in place and fill vacancies from an independent auxiliary field, common to all cutoffs for the layer. Denote the reduced kernel by~$\widetilde K^{(i)}_z$. In this coupling alone replace~$|z|>n^3$ by the corresponding infinity, translating everything or nothing. Given all other layers, $z_i(b)$ is determined by the past, so the changed layer retains its product law. With~$z=z_i(b)$ compare
\begin{align}
 V_i^+(b)&=P_{i+1}(b)
   =\min_w\{D_{i+1}(w)+H_{i+1}(w-d\alpha_{i+1}(w))\}\,,\label{i:plus}\\
 V_i^-(b)&=\min_{y,w}\{D_i(y)+
       \widetilde K^{(i)}_z(y-d\alpha_i(y),w)+H_{i+1}(w)\}\,,\label{i:minus}\\
 V_i^*(b)&=V_i^+(b)-V_i^-(b)\,.\label{i:star}
\end{align}
The first uses the original layer in~$D_{i+1}$. The second has the same expectation as~$P_i(b)$, by the conditional distribution just described.
See Figure~\ref{fig:jump}.

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1cm,y=1cm,font=\small]
 \foreach \x/\titletext in {0/{Displacement at cut $i$},7.4/{Displacement at cut $i+1$}}{

Compare two instances, denoting the second by bars, with common~$n,t$ but possibly different tilts, lengths and prices. Identify neighborhoods of~$o,\bar o$ by integer translation. In a region between corresponding cuts strictly bracketing the layer, specify height windows on both cuts. Suppose that
\begin{enumerate}
\item All walks in~\eqref{i:short} pass through these windows and stay within the matched region between the cuts, in each instance.
\item The interior costs of all allowed pieces in the region agree, including the modified costs on corresponding edges for each cutoff in the cell. The secondary costs also agree on ordinary edges.
\item On the earlier window the arrival values for~$J$ in the second instance equal those in the first plus a constant~$a_J$, and on the later window the continuation values have the analogous relation with constant~$a_H$. For lexicographically minimal costs the same assertion holds with additional constants for the secondary coordinates.
\end{enumerate}
The last condition concerns only weights outside the intervening layers.

\begin{proposition}\label{i:equal}
With these conditions and unique lexicographic minimizing walks, we have
\begin{equation}\label{i:invariance}
 \bar M_J=M_J+a_J+a_H\,,\qquad
 (\bar X_{\bar o},\bar X_{\bar o}^{\rm abs},\bar Y_{\bar o})
             =(X_o,X_o^{\rm abs},Y_o)\,.
\end{equation}
\end{proposition}

\begin{proof}
\end{equation}
For normalized data the absolute integral over~$|c|>n^4/2$ in~\eqref{h:resp} is bounded by~$C_D n^{-D}$ for any fixed~$D>0$, by~\eqref{h:crude}.

\subsection{The cost of imposing cuts}\label{h:cuts}

Write~$N_*=4 n^{1.01}$ and allow as many consecutive layers as needed. For fixed sites on two cuts let~$S(x,y)$ be their minimum reduc
… [9049 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:49:54</summary>

````text
<current_time_reminder>It is 2026-12-13 13:49:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:50:22*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('identity',[[S`Interchanging pieces of two independent environments will let us exchange the two contributions.`,S`We index the signed changes~$X_o$ and the indicators~$Y_o$ of first agreement by the same sites~$o$. Their absolute contributions are bounded by~$\Lambda_o$. Our aim is to exchange two regions of independent environments so that both quantities follow the region, unchanged. The options in Definition~\ref{i:options} specify which walks must be compared.`],[S`These use only layers before and after the cut respectively.`,S`The arrivals~$D_i^J$ use only layers before the cut and the continuation~$H_i$ only layers after it.`],[S`At lag~$b$ put`,S`We use~$b$ for the lag in these coordinates. When we move the starts of~$A$ down by~$d$, the term~$\delta y$ in~$D_0^A$ changes by~$-\delta d$, so the lag~$c$ of Section~\ref{h:sec} corresponds to~$b=c+\delta d$. Put`],[S`For~$i\ge1$ labels one form a lower interval since`,S`For~$i\ge1$ the sites with label one form a lower interval since`],[S`Impose a costless displacement~$-d$ at cut~$i$ on label one, without linear subtraction.`,S`At cut~$i$ move the sites with label one down by~$d$. Charge nothing for this displacement and make no linear subtraction on it.`]])
await L('identity',[[S`The windows and interior restriction`,S`\step{Minima}
The windows and the interior restriction preserve both ordinary minima. The constant shifts on the windows thus give~$\bar M_J=M_J+a_J+a_H$. The same comparison holds for values constrained to use given interior sites or pieces, so long as the value in one instance satisfies~\eqref{i:short}. Indeed, transfer the minimizing walk using the matched windows. A cheaper walk in the second instance would still satisfy~\eqref{i:short} there and could be put back. This includes options far below the ordinary minima.`],[S`If~\eqref{i:near} holds`,S`\step{Selected walks and labels}
The lexicographic comparison identifies the selected interior walks, giving~$\bar Y_{\bar o}=Y_o$. Since~$\bar\Delta=\Delta+a_A-a_B$, match lags~$b=\Delta+v$ and~$\bar b=\bar\Delta+v$. Suppose~\eqref{i:near} holds at a strict cutoff~$z$ in the cell. The two values transfer. To check a label at~$z$ or~$z+1$ attach the same ordinary continuation to a rival prefix. A rival that ties or improves the lagged value costs at most~$M_J+2b_L$ in its own class before lag, since~$|v|\le b_L$. Thus strict labels persist and determine the cutoff by monotonicity.`],[S`Test~\eqref{i:plus}`,S`\step{The integrand}
Consider~\eqref{i:plus}--\eqref{i:minus} up to level~$V(b)+b_L$. Every candidate there costs at most~$M_J+b_L$ in its class before lag. A rival prefix that can change its label, with the identical suffix, displacement and modified layer when applicable, satisfies this same bound in the rival class. This is within the allowance~$4b_L$ in~\eqref{i:short}. Thus eligibility transfers in both directions. All lagged values shift by~$a_A+a_H$, as does~$V(b)$, so the lower cutoff~$V(b)-b_L$ is respected as well. The restricted integrands agree for almost every~$v$. Integrating proves~\eqref{i:invariance}.`],[S`An exchange of two regions`,S`An exchange satisfying Proposition~\ref{i:equal} for each region and its new copy reverses the sign of the parentheses in~\eqref{i:exchange}. Sections~\ref{l:sec}--\ref{m:sec} control exceptions with weight~$\Lambda_o\bar\Lambda_{\bar o}$ and prove~\eqref{i:sumX}--\eqref{i:mass}. Sections~\ref{v:sec} and~\ref{y:sec} construct the matching regions. Section~\ref{x:sec} chooses the exchange so as to preserve the law and control the change in~$\Delta/Q$.`]])
await L('layers',[[S`Extend past the end cuts`,S`Extend past the end cuts by independent layers as needed. For~$|t|\le5/4$ recall that~$K(l,w)=l e_t(w/l)$, $H^{(l)}(x,y)=2+(|Y(x)|+|Y(y)|)/W_l$ for vertical offsets~$Y$ from the reference line, and~$S(x,y)$ is the minimum reduced cost between cuts. On an interval~$I$ of whole layers of total length~$h_I\le2N_*$ use three estimates for small fixed~$\epsilon>0$.`]])
await M('layers',[[S`H_l(x,y)`,S`H^{(l)}(x,y)`],[S`H_s`,S`H^{(s)}`,3]])
await eval(load("b"))("rg -n 'H_\\{|H_[ls]|\\bE\\b' src/layers.tex|cut -c1-173; rg -n 'tau|label\\{o:|assume|caption' src/encounters.tex|cut -c1-168; rg -n 'atoms|\\bcaption|mathcal N_0|\\bforce|\\blabel\\{e:' src/approach.tex|cut -c1-140",1900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:





11: A(\pi)\ge c_1 |P(y-x)|/Q_l-E\,.
16: S(x,y)\ge (1-\epsilon)K(l,w)-E\,.
20: S(x,y)\le (1+\epsilon)K(l,w)+E\,.
28: E=C_\epsilon\left(Z_I+\log(2+h_I/l)+\log H^{(l)}(x,y)\right)^{C_\epsilon} Q_l
113:to the number of exceptional radii. For every fixed~$a>0$, $\E[\exp(aV_I)]\to1$ uniformly as~$Z\to\infty$ by the tail bound. There are~$O(\log n)$ independent intervals 
1:\section{Encounters at a fine cut}\label{o:sec}
6:\begin{equation}\label{o:scale}
18:Fix an integer~$T_0\ge4$, $D_0\ge1$ and~$0<\tau<1/4$. For a location~$o$, $r\in\mathcal D$, consider all walks of a given problem with
19:\begin{equation}\label{o:walks}
25:\item At each cut in this interval the diameter of the heights of these walks is at most~$\tau W_r$.
26:\item Every pair of these walks shares an ordinary edge in every subinterval of whole layers of length at least~$\tau r$ in this interval.
30:\begin{theorem}\label{o:count}
32:\begin{equation}\label{o:total}
36:\begin{equation}\label{o:many}
43:\begin{equation}\label{o:rare}
51:\begin{equation}\label{o:fine}
56:\begin{equation}\label{o:move}
83:\caption{Three choices of radius in~\eqref{o:move}. Time below the diagram is measured from the encounter. Each required disjoint prefix ends at the dot to the left 
89:\begin{equation}\label{o:number}
103:\begin{equation}\label{o:inside}
107:\begin{lemma}\label{o:cylinder}
138:\subsection{Resampling a smaller cylinder}\label{o:resample}
143:\begin{equation}\label{o:grid}
147:\begin{equation}\label{o:box}
167:Indeed use one independent field to supply all replacements. At fixed~$o$ write~$\tau^{(r)}$ for the field after replacement at~$z_r(o)$. For~$I$ in~\eqref{l:shell}
169: V_I=\max_{r\in\mathcal D}\chi(h_I,r)^{-\lambda/2} Z_I(\tau^{(r)})\,.
171:These variables have uniform stretched exponential tails by summation and are independent across~$I$. Apply Lemma~\ref{l:freq}'s proof with exponent~$\lambda/2$, si
175:\begin{lemma}\label{o:renew}
188:\begin{equation}\label{o:out}
198:\begin{equation}\label{o:middle}
201:require cut diameter at most~$\tau W_r/2$ and a common edge for each pair on every interval of whole layers of length at least~$\tau r/5$. Denote failure for either
202:\begin{equation}\label{o:prob}
207:\begin{lemma}\label{o:project}
209:\begin{equation}\label{o:child}
215:Nesting follows from~\eqref{o:grid} and~\eqref{w:growth}. For a diameter failure at a cut inside or within~$r'$ of the smaller time interval, move to a cut just to 
222:\begin{equation}\label{o:chain}
230:\begin{equation}\label{o:seq}
1:\section{How many places can two paths approach?}\label{e:sec}
3:As the lag and layer in~\eqref{i:X} vary, so do the paths. We count locations where \emph{some} nearly optimal pair can approach. A local 
6:\begin{equation}\label{e:value}
12:\begin{equation}\label{e:box}
27:\begin{proposition}\label{e:moment}
29:\begin{equation}\label{e:mom}
39:\begin{equation}\label{e:trial}
45:\begin{equation}\label{e:bands}
46: \mathcal N_
… [2461 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:22</summary>

````text
<current_time_reminder>It is 2026-12-13 13:50:22 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:50:27 UTC

I’ve split the matching argument in Section 24 into three steps and made the lag conversion \(b=c+\delta d\) explicit. I’ll run another low-priority build now to check the revised equations, references and page breaks.

*Tool call — 2026-12-13 13:50:27*

````text
exec
await eval(load("reviewbuild"))(300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


49630
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:27</summary>

````text
<current_time_reminder>It is 2026-12-13 13:50:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:27</summary>

````text
<command_sessions>running 49630</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:50:32*

````text
exec
await eval(load('b'))("sed -n '29,58p;82,96p;115,141p' src/approach.tex; sed -n '14,38p;55,88p;97,106p;177,185p' src/encounters.tex; rg -n -o '.{0,30}\\\\tau([^_a-zA-Z]|$).{0,13}|.{0,22}T_0\\b.{0,29}|.{0,20}attain.{0,28}|.{0,25}\\bmass\\b.{0,30}' src/{marks,channels,match,exchange,encounters}.tex",3884)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\begin{equation}\label{e:mom}
 \PP(G_z)\ge1-\epsilon\,,\qquad
 \E\left[\left(\sum_{z\in\mathcal Z}\one_{E_z(C_0)\cap G_z}\right)^j\right]\le C\,.
\end{equation}
The tests can be specified without using the prices, the choice of other boxes or the fixed data. The bound and the lower thresholds for~$n,r/L$ depend only on~$C_0,D_*,j,\epsilon$ and the law.
\end{proposition}

\subsection{One saving in a short strip}

A segment's saving is~$-A(\pi)$. For~$L\le l\le N_*$ a multiple of~$L$, with probability at least~$c_1>0$ there is a layered crossing between given sites within one vertical unit of a line of slope~$t$ satisfying
\begin{equation}\label{e:trial}
 A(\pi)\le -c_1 Q_l\,,\qquad \text{vertical distance from the line}\le C_1 W_l\,.
\end{equation}
Use~\eqref{g:trial} and~\eqref{h:pinned} with error~$o(Q_l)$. For the range split at an extreme visit and use~\eqref{l:lin},~\eqref{l:sub} in the crossing interval, taking~$C_1$ large.

Use a band of whole layers starting at~$u$ with length at most~$r/2$, to be specified. Within this band put
\begin{equation}\label{e:bands}
 \mathcal N_0=\{|P_z|\le W_r\}\,,\qquad \mathcal N_1=\{|P_z|\le3 W_r\}\,.
\end{equation}
We will decrease weights in~$\mathcal N_0$ using only its weights and fresh randomness, with bounded output density relative to the product law. Here all constants may depend on~$M_0,\xi$ and the law.

\begin{lemma}\label{e:make}
Given~$M_0\ge1$, $\xi>0$, there are a band and change as above, a constant~$H_{\max}$ and a deterministic~$h$ with~$2 M_0 Q_r\le h\le H_{\max} Q_r$ with the following properties. On inputs in an event~$G_z^*$ tested in~$\mathcal N_1$ of probability at least~$1-\xi$, the new field satisfies all three conditions below with conditional probability at least~$1/2$.
\begin{enumerate}
\item Some segment in~$\mathcal N_0$ has saving at least~$h$. Every segment in~$\mathcal N_1$ has saving at most~$H_{\max} Q_r$.
\item No two edge-disjoint segments in~$\mathcal N_1$ both have saving at least~$h-M_0 Q_r$.
\item Any segment in~$\mathcal N_1$ between~$\mathcal N_0$ and a site with~$|P_z|\ge3 W_r-2$, in either order, has reduced cost at least~$4H_{\max} Q_r$.
\end{enumerate}
\end{lemma}

There exist~$\theta>0$ depending only on~$B,C_B,c_2$ and some~$a\in[B+\theta,2B]$ such that
\begin{equation}\label{e:choose}
 F(a-\theta)^2\le \exp(-c_2 k_1/2) F(a)\,.
\end{equation}
Subdivide~$[B,2B]$ into sufficiently many equal intervals of length~$\theta$. Some increase of~$-\log F$ between consecutive endpoints is at most~$c_2 k_1/2$ by~\eqref{e:F}. Use the right endpoint for~$a$ and~$-\log F(a-\theta)\ge c_2 k_1$. This argument permits atoms.

Take~$h=a k_1 Q_s$, $H_{\max}=B_1\sqrt{k_1/D}$ and~$k_1$ large for~$\theta k_1 Q_s\ge M_0 Q_r$, $h\ge2M_0 Q_r$ by~\eqref{e:gain}. Condition on the event in~$\mathcal N_0$ defining~$F(a)$. The preceding span and cost bounds fail with probability at most~$\exp(-2 C_B k_1)$, giving items 1 and 3 since~$8B_1 k_1
… [10594 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:33</summary>

````text
<current_time_reminder>It is 2026-12-13 13:50:33 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:33</summary>

````text
<command_sessions>exited; poll to collect 49630</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:50:39*

````text
exec
text(await tools.write_stdin({session_id:49630,chars:""}));await eval(load('b'))("sed -n '135,162p' src/marks.tex; sed -n '150,163p' src/encounters.tex; rg -n 'label\\{|pigeon|two.*savings' src/change.tex|head -19; sed -n '112,116p' src/approach.tex; grep -onE '.{0,14}(\\\\tau\\b|\\bT_0\\b|\\\\overline T|\\bP_n\\^\\*).{0,13}' src/{encounters,marks,match,exchange}.tex|tail -35; sed -n '109,119p' src/road.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"23fc02","wall_time_seconds":0.000007484,"exit_code":0,"original_token_count":329,"output":"planar words 47506 lines 5331 labels 600\nOutput written on planar.pdf (120 pages, 1118681 bytes).\nPages:           120\nFile size:       1118681 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords on t\n60:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n111:\\newlabel{fig:arms}{{2}{11}{The graph after cont\n180:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n220:\\newlabel{fig:tilt}{{3}{25}{Extension in the ori\n299:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n333:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n523:\\newlabel{fig:pairs}{{6}{69}{A pair charged by b\n548:\\newlabel{fig:layers}{{7}{72}{The experiment in \n589:\\newlabel{j:dyadic}{{23.14}{78}{Comparison on su\n590:\\newlabel{j:log}{{23.15}{78}{Comparison on succe\n591:\\newlabel{main:shape}{{23.16}{78}{Comparison on \n607:\\newlabel{fig:jump}{{8}{80}{The same piece in th\n688:\\newlabel{fig:forcing}{{9}{92}{A pair witnessing\n708:\\newlabel{fig:offset}{{10}{95}{Three choices of \n771:\\newlabel{fig:target}{{11}{106}{Controlling the \n797:\\newlabel{fig:four}{{12}{111}{The four prescribe\n817:\\newlabel{fig:splice}{{13}{114}{Splicing at a co\n840:\\newlabel{fig:nested}{{14}{118}{Two radii, with \n"}
This proves~\eqref{i:mass}.

\begin{proof}[Proof of~\eqref{i:sumX}]
In~\eqref{i:sum} discard overwhelming exceptions by the moment bounds in Proposition~\ref{i:tel}. By~\eqref{m:uniform},~\eqref{m:lag} every nonzero term meets the conditions in~\eqref{i:X} and by~\eqref{m:delta} the integration includes~$[\Delta-b_L,\Delta+b_L]$. Use~\eqref{m:discard} for the ends. Replacing~$\phi((b-\delta d)/Q)$ by~$\phi(\Delta/Q)$ costs at most
\begin{equation*}
 \left(\frac{b_L}Q+\frac dW\right)\sum_{o\in\mathcal O}\E[X_o^{\rm abs}]\,.
\end{equation*}
Use~\eqref{m:mass} and~\eqref{m:units}.
\end{proof}

A property holds \emph{up to mass~$\eta$} if
\begin{equation}\label{m:measure}
 \sum_{o\in\mathcal O}\E\big[\Lambda_o\,\one_{\{\text{property fails at }o\}}\big]\le\eta\,.
\end{equation}

\begin{proposition}\label{m:good}
Fix~$T_0,D_0,\tau$ as in Section~\ref{o:sec} and any~$\omega_0>0$. There exist~$\sigma,c_5>0$ such that up to mass~$C n^{-c_5}$ the following hold at locations of positive mass.
\begin{enumerate}
\item The encounter condition holds, and at least a fraction~$1-\omega_0$ of~\eqref{m:radii} pass the two tests for~\eqref{o:walks} with tolerance~$\sigma Q_r$.
\item All walks in~\eqref{i:short}, for both classes and every option at~$o$, have sites at cut~$i$ within
\begin{equation}\label{m:close}
 n^{-h_0/2} W_r
\end{equation}
of~$o$ for \emph{every}~$r\in\mathcal D$. This holds on both sides of any displacement there.
\end{enumerate}
\end{proposition}

\beg
… [5210 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:39</summary>

````text
<current_time_reminder>It is 2026-12-13 13:50:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:39</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:50:51*

````text
exec
await eval(load("b"))("rg -n 'proposition|saving|two disjoint' src/rate.tex|tail -13; rg -n -o '.{0,16}(?:\\bE_\\*|\\bE[ \\b,]+|\\bH_[a-z]|\\bP_n\\^\\*|\\\\mathcal L_n|\\bT_0|\\bT_[A-Z]|\\\\xi_0|\\\\delta_[a-z]|\\\\ell_0|\\bJ_0\\b|\\bJ_1\\b).{0,14}' src/{layers,approach,encounters,marks,match,exchange}.tex|head -60; rg -n 'test [\\~]*\\(|\\[\\([a-z]+\\)\\]|\\(ii\\)|\\(i\\)' src/encounters.tex|cut -c1-200; rg -n 'P_n|mathcal L_n' src/{marks,encounters}.tex|cut -c1-116; sed -n '116,123p' src/road.tex; rg -n '^(\\S+).*\\b(T_0|Q_r|t_j|D_0|p_\\*|H\\b|b_l|P_)' src/channels.tex|cut -c1-131|head -18")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1:\section{One fast crossing and two disjoint crossings}\label{rates}
3:To locate a contact, follow a minimizing tail and redraw a square farther along it. A large saving there should settle the competition. Two later strict witnesses would have to make comparable savings on disjoint prefixes. We need the probability of one fast path to dominate that of two disjoint paths, even when each of the two is allowed an extra~$Mh$.
5:\subsection{The cost of a small saving}\label{r:rate}
23:\begin{proposition}\label{r:initial}
25:\end{proposition}
115:\begin{proposition}\label{r:onevstwo}
121:\end{proposition}
124:The two constants~$1.1,1.7$ leave room for errors between the exponents for one path and for two disjoint paths. Take~$s=\lfloor L^{1/4}\rfloor$ in~\eqref{r:flat}. By~\eqref{r:quad}, $I_v(1/s)>b h/\ell$ for large~$h$, whereas~$I_v(0)=0$. Thus for some~$\tau\in(0,1/s)$,
rg: regex parse error:
    (?:.{0,16}(?:\bE_\*|\bE[ \b,]+|\bH_[a-z]|\bP_n\^\*|\\mathcal L_n|\bT_0|\bT_[A-Z]|\\xi_0|\\delta_[a-z]|\\ell_0|\bJ_0\b|\bJ_1\b).{0,14})
                             ^^
error: invalid escape sequence found in character class
163:\item[(i)] The same upper connection and range bounds between the two indicated cuts and all sites of~$\mathcal C_z$ hold for the new weights.
164:\item[(ii)] Every segment in the layers of~$[u-\overline T r,u+\overline T r]$ between two sites in~$\mathcal C_z$ has reduced cost at least~$-C_D Q_r$, even if it leaves and returns. The same low
171:These variables have uniform stretched exponential tails by summation and are independent across~$I$. Apply Lemma~\ref{l:freq}'s proof with exponent~$\lambda/2$, since~$Z_r(\tau^{(r)})\le\max_I \c
176:Suppose~$o\in\mathcal E$ and~$r$ is regular there. On a replacement satisfying (i)--(ii), the two infima change by at most~$C_1 Q_r$, and~$E_z(C_0)$ holds in the new sample for a fixed sufficientl
184:By the original connections each old prefix to a cylinder site costs at least~$U_J^*-r_J-C_D Q_r$, and each suffix from one at least~$U_J^*-l_J-C_D Q_r$. New walks retain these bounds to first and
187:Fix~$C_0$ and use~$I_z=\one_{E_z(C_0)\cap G_z}$ with second moment and exception~$1/10$. The test box is wholly resampled, so~$G_z$ and (i)--(ii) hold together with probability at least~$4/5$. At 
217:Resample~$\mathcal C_w$ imposing (i)--(ii) and~$G_w$. Use Lemma~\ref{o:renew} on the side retaining the failure for both walks. Their slack is at most~$\sigma Q_r+C_2 Q_{r'}\le2\sigma Q_r$ for lar
src/encounters.tex:8: P_n^*=(\log n)^{A_0}\,,\quad A_0\ge1\,.
src/encounters.tex:12:\item They have slack at most~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no
src/encounters.tex:13:\item Their sites at this cut have~$|P_o|\le P_n^* W_L$.
src/encounters.tex:14:\item At each cut at time distance~$s\in[L,R_*]$ from~$o_1$, both have~$|P_o|\le P_n^* W_s$.
src/encounters.tex:180:For either old encounter witness let~$l_J,r_J$ be its costs, including
… [4366 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:50:51</summary>

````text
<current_time_reminder>It is 2026-12-13 13:50:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:51:04*

````text
exec
await eval(load('b'))("rg -n -o '.{0,14}(\\\\delta_0|\\\\eta_0|\\\\vartheta_0|\\bJ_0|\\bJ_1|\\bB_\\*|\\bT_0|\\bT_1|\\\\upsilon|\\\\omega_0|\\\\omega_1|\\\\vartheta_1|\\bP_\\w\\^\\*).{0,6}' src/{layers,approach,encounters,marks,match,exchange}.tex|head -54; sed -n '139,149p;160,191p' src/encounters.tex|cut -c1-168; grep -onE '.{0,8}(\\(i\\)|\\(ii\\)|\\(a\\)|\\(b\\)).{0,13}' src/{encounters,channels,match,exchange}.tex | head -55; sed -n '168,184p' src/marks.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/exchange.tex:78:m:good} with~$T_0=4$, r
src/layers.tex:74: increments, $T_0=\sum_
src/layers.tex:74: at most~$H+2 T_0$, sin
src/layers.tex:80:C (Z_r+\log(H+T_0))^C V
src/layers.tex:82:rs of~$\log(2+T_0)$ by~
src/layers.tex:82:$C(1+\sqrt{T_0})$ gi
src/layers.tex:84: \theta T_0 Q_l+C
src/layers.tex:87:at least~$c_2 T_0 Q_l$,
src/layers.tex:90:i,w_i)\ge c_3 T_0 Q_l-C
src/layers.tex:92:bsorb~$\theta T_0 Q_l$,
src/layers.tex:94:n place of~$H+T_0$ and 
src/layers.tex:105:Given~$\delta_0,D>0$,
src/layers.tex:105:a fraction~$1-\delta_0$ of~\
src/layers.tex:231:{l:radii}, $0<\upsilon<\lamb
src/layers.tex:231: set~$s_*=r n^\upsilon$. Sup
src/layers.tex:259:t least~$3r n^\upsilon$ from
src/marks.tex:109:m:long}. For~$\vartheta_1=\zeta
src/marks.tex:109:a|+b_L\le n^{-\vartheta_1}Q_N'$
src/marks.tex:119:and~$\upsilon>0$ so
src/marks.tex:128:_0/4\,,\qquad \upsilon=h_0/3
src/marks.tex:151:Fix~$T_0,D_0,\
src/marks.tex:151:sec} and any~$\omega_0>0$. T
src/marks.tex:153:a fraction~$1-\omega_0$ of~\
src/marks.tex:178: exceed~$3r n^\upsilon$. For
src/encounters.tex:7: 0<\upsilon<\lamb
src/encounters.tex:7:^{1-\lambda_1+\upsilon}\,,\q
src/encounters.tex:8: P_n^*=(\log
src/encounters.tex:12:lack at most~$P_n^* Q_L$,
src/encounters.tex:13:ave~$|P_o|\le P_n^* W_L$.
src/encounters.tex:14:ave~$|P_o|\le P_n^* W_s$.
src/encounters.tex:18:x an integer~$T_0\ge4$,
src/encounters.tex:21:}|v_1-o_1|\le(T_0+4)r\,
src/encounters.tex:23:hold in~$[o_1-T_0r,o_1+
src/encounters.tex:23:T_0r]$.
src/encounters.tex:63:through~$2r n^\upsilon$ in L
src/encounters.tex:142:~$\overline T=T_0+2$. F
src/encounters.tex:180:on bound and~$P_n^* Q_L=o
src/encounters.tex:199: [u-(T_0+1)r,u
src/encounters.tex:199:+(T_0+1)r]
src/encounters.tex:208:\sigma$ take~$B_*$ suff
src/encounters.tex:208: and~$r'\le r/B_*$ is a
src/encounters.tex:215:e} for large~$B_*$. Kee
src/encounters.tex:217:r$ for large~$B_*$. Wit
src/encounters.tex:217:ly of~$\sigma,B_*$. Min
src/encounters.tex:227:nt of~$\sigma,B_*$. The
src/encounters.tex:235:{o:prob} and~$B_*$ by L
src/encounters.tex:235: with~$2^b\ge B_*$. At 

A failure at a large radius is still visible on one side of a much smaller cylinder. We will resample the latter so as to retain this failure and obtain a counted appro

Take~$\overline T=T_0+2$. For~$r\in\mathcal D$ use the same grid as before but round to the nearest point~$z=z_r(o)=(u,y)$ in sheared coordinates, so
\begin{equation}\label{o:grid}
 |u-o_1|\le r/2\,,\qquad |P_z(o)|\le W_r\,.
\end{equation}
Only the sites obtained from fine locations in this way are used. Set
\begin{equation}\label{o:box}
 \mathcal C_z=\{v:|v_1-u|\le \overline T r,\ |P_z(v)|\le D W_r\}
\end{equation}
\step{Replacement}
At all but a small fraction of radii we may also require the following with probability at least~$9/10$ over resampling~$\mathcal C_z$.
\begin{enumerate}
\item[(i)] The same upper connection and range bounds between the two indicated cuts and all sites of~$\mathcal
… [4152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:51:05</summary>

````text
<current_time_reminder>It is 2026-12-13 13:51:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:51:14*

````text
exec
await eval(load('b'))("rg -n -o '.{0,14}(\\\\delta_\\*|\\\\eta_0|\\bD_1|\\\\overline D|\\bJ_0|\\bJ_1|\\bR_0|\\bA_0|\\bA_1).{0,18}' src/{encounters,marks,match,exchange}.tex|head -33; sed -n '139,166p' src/exchange.tex|head -7; head -13 src/exchange.tex; rg -n '^(..?.?begin\\{proposition\\}|.*\\\\label\\{v:switch|.*A_K|.*H\\b.*Q_r|.{0,70}t_j|^.{0,140}conditional probability)' src/channels.tex|cut -c1-170")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/encounters.tex:8:n^*=(\log n)^{A_0}\,,\quad A_0\ge1\
src/exchange.tex:78:Choose~$\delta_*=1/200$ and~$D'$ s
src/exchange.tex:78:for fraction~$\delta_*$, then~$D_0,D$ by
src/exchange.tex:120:tion at most~$\delta_*$, and~\eqref{m:cl
src/exchange.tex:122:n a fraction~$\delta_*$ by Lemma~\ref{x:
src/exchange.tex:122:n a fraction~$\delta_*$ of failures thus
src/exchange.tex:122:hcal D|}\eta^{\delta_*|\mathcal D|/2}$. 
src/marks.tex:99:ailable. Fix~$A_0$ in~\eqref{o:scal
src/match.tex:60:ithin~$|y|\le D_1$ in~$|u|\le8$. Th
src/match.tex:60:osts at most~$D_1$, and its transve
src/match.tex:60:e bounded by~$D_1(v+L/r)^\alpha$.
src/match.tex:62:vation. Thus~$D_1$ depends only on~
src/match.tex:65:range~$D_0\ge D_1$.
src/match.tex:90:timates with~$D_1$,
src/match.tex:101:e bound with~$D_1$, contradicting (
src/match.tex:162:n bound with~$D_1$. The constant~$C
src/match.tex:217:nfinement by~$D_1$, yet the competi
src/match.tex:253: satisfy the~$D_1$ bound by their w
src/match.tex:297:First obtain~$D_1$ from~$Z$, then~$
Use~$K_r$. The change leaves~$A_r$ untouched, so~$G_r$ holds and implies~$J_r$ almost surely by~\eqref{x:density}. Thus both original assignments are confined after the change, as they were before it by~$\mathcal U$ and~$E_r$. The holes are unchanged. Apply (b) of~$K_r$ and Proposition~\ref{i:equal}.

For~$s\ge2^B r$ the changes are inside~$\mathcal H_s$ by~$2^{1-B}\le h$ and monotonicity of~$W_r$ (Figure~\ref{fig:nested}). Thus~$\mathcal F_s$ is untouched. Each interval test in~$A_s$ is untouched or concerns one of the four intervals at~$r$, hence was and remains true by~$P_r$ before and after the change. This preserves even a negative decision of~$A_s$, giving item~3 by~\eqref{x:G} and~\eqref{x:op}.
\end{proof}

\begin{figure}[tb]
\centering
\section{Choosing the exchange without bias}\label{x:sec}

Use the two independent samples of Section~\ref{i:goal} and radii~\eqref{m:radii}. Return to physical costs. By independence and~\eqref{m:mass}, writing indicators for events,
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
30:\begin{proposition}\label{v
… [518 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:51:14</summary>

````text
<current_time_reminder>It is 2026-12-13 13:51:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:51:40*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('approach',[[S`We will decrease weights in~$\mathcal N_0$`,S`The next lemma is the analogue of Proposition~\ref{r:onevstwo} at the fluctuation scale. A choice among finitely many thresholds takes the place of the rate function. We decrease weights in~$\mathcal N_0$`],[S`This argument permits atoms.`,S`In particular we need no continuity of~$F$ at the chosen threshold.`],[S` \node at (.23,-2.14) {$\mathcal N_0$};
 \draw[thin,guide] (.23,-1.69)--(.23,-.83);`,S` \node at (.75,-2.14) {$\mathcal N_0$};
 \draw[thin,guide] (.65,-1.69)--(.24,-.69);`],[S`(1.14,0)--(.44,.16)`,S`(1.14,.33)--(.46,.33)`],[S`(1.08,0) {saving`,S`(1.08,.33) {saving`]])
await M('encounters',[[S`Assume a finite attained minimum almost surely when crossings are available.`,S`We assume the prices give a finite attained minimum almost surely whenever crossings are available.`],[S`Three choices of radius in~\eqref{o:move}. Time below the diagram is measured from the encounter. Each required disjoint prefix ends at the dot to the left of the encounter.`,S`Three radii in~\eqref{o:move}, with~$r$ the smallest. Time is measured from the encounter. For a row of radius~$s$, the disjoint prefixes end at the dot at time~$u-4s$.`],[S`2/1/2.4/r,1/2/5.4/2r,0/4/11.4/4r`,S`2/1/2.375/r,1/2/5.375/2r,0/4/11.375/4r`],[S`\overline T`,S`\overline R_0`,-1],[S`(ii)`,S`(C2)`,-1],[S`(i)`,S`(C1)`,-1]])
for(let file of ['encounters','marks','exchange'])await M(file,[[/\\tau(?![\w^])/g,S`\eta_0`,-1],[S`T_0`,S`R_0`,-1]])
await L('marks',[[S`A property holds \emph`,S`For an event~$F$ depending on the sample and the location, define its mass by
\begin{equation}\label{m:measure}
 \mathfrak m_1(F)=\sum_{o\in\mathcal O}\E\big[\Lambda_o\,\one_{\{F\text{ holds at }o\}}\big]\,.
\end{equation}
A property holds \emph{up to mass~$\eta$} if the mass of its exceptional set is at most~$\eta$.`,4]])
await M('exchange',[[S`By independence and~\eqref{m:mass}, writing indicators for events,`,S`Use the product of the two measures in~\eqref{m:measure}, writing events for their indicators. By independence and~\eqref{m:mass},`]])
await eval(load('b'))("rg -n 'overline R_0|\\beta_0\\b|\\(C[12]\\)|\\\\tau' src/encounters.tex|cut -c1-143; sed -n '1,37p;73,99p;108,125p' src/channels.tex; rg -n -o '.{0,14}(b_l\\b|\\bt_j|\\bT_j\\b|\\bq_j|\\\\theta_j\\b).{0,20}' src/{channels,match}.tex",2360)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:








Warning: truncated output (original token count: 2473)
Total output lines: 114

18:Fix an integer~$R_0\ge4$, $D_0\ge1$ and~$0<\eta_0<1/4$. For a location~$o$, $r\in\mathcal D$, consider all walks of a given problem with
25:\item At each cut in this interval the diameter of the heights of these walks is at most~$\eta_0 W_r$.
26:\item Every pair of these walks shares an ordinary edge in every subinterval of whole layers of length at least~$\eta_0 r$ in this interval.
142:Take~$\overline R_0=R_0+2$. For~$r\in\mathcal D$ use the same grid as before but round to the nearest point~$z=z_r(o)=(u,y)$ in sheared coo
148: \mathcal C_z=\{v:|v_1-u|\le \overline R_0 r,\ |P_z(v)|\le D W_r\}
150:in these layers, with~$D>10\overline R_0$ fixed below. Use~$E_z(C_0)\cap G_z$ at length~$\overline R_0 r$. Its box lies inside~$\mathcal C_
155:\item On~$[u-30\overline R_0 r,u+30\overline R_0 r]$ encounter witnesses have~$|P_z|\le C W_r$ and absolute subwalk costs at most~$C Q_r$ b
156:\item On~$[u-\overline R_0 r,u+\overline R_0 r]$ walks in~\eqref{o:walks} with~$\sigma\le1$ have~$|P_z|\le(D_0+2)W_r$, absolute subwalk cos
158:Take~$D$ larger than ten times both transverse constants. The same estimates on fixed enlargements give connections from any site at~$u-2\o
163:\item[(C1)] The same upper connection and range bounds between the two indicated cuts and all sites of~$\mathcal C_z$ hold for the new weig
164:\item[(C2)] Every segment in the layers of~$[u-\overline R_0 r,u+\overline R_0 r]$ between two sites in~$\mathcal C_z$ has reduced cost at 
167:Indeed use one independent field to supply all replacements. At fixed~$o$ write~$\tau^{(r)}$ for the field after replacement at~$z_r(o)$. F
169: V_I=\max_{r\in\mathcal D}\chi(h_I,r)^{-\lambda/2} Z_I(\tau^{(r)})\,.
171:These variables have uniform stretched exponential tails by summation and are independent across~$I$. Apply Lemma~\ref{l:freq}'s proof with
176:Suppose~$o\in\mathcal E$ and~$r$ is regular there. On a replacement satisfying (C1)--(C2), the two infima change by at most~$C_1 Q_r$, and~
180:For either old encounter witness let~$l_J,r_J$ be its costs, including the respective prices, up to~$u-2\overline R_0 r$ and from~$u+2\over
184:By the original connections each old prefix to a cylinder site costs at least~$U_J^*-r_J-C_D Q_r$, and each suffix from one at least~$U_J^*
187:Fix~$C_0$ and use~$I_z=\one_{E_z(C_0)\cap G_z}$ with second moment and exception~$1/10$. The test box is wholly resampled, so~$G_z$ and (C1
201:require cut diameter at most~$\eta_0 W_r/2$ and a common edge for each pair on every interval of whole layers of length at least~$\eta_0 r/
205:for large~$n$. Indeed the units at length~$2\overline R_0 r$ are comparable by~\eqref{w:growth}, and both margins are fixed. Take~$H$ large
215:Nesting follows from~\eqref{o:grid} and~\eqref{w:growth}. For a diameter failure at a cut inside or within~$r'$ of the smaller time interva
217:Resample~$\mathcal C_w
… [6597 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:51:40</summary>

````text
<current_time_reminder>It is 2026-12-13 13:51:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:51:49*

````text
exec
await eval(load('b'))("rg -n 'eta_0|\\bb_[lAB]|\\bb\\b|\\bp_\\*|caption|\\bomega|\\\\xi|\\bmilieu|condition 3|the arrays|The arrays' src/match.tex|cut -c1-297; sed -n '64,100p;292,304p' src/match.tex; sed -n '174,219p' src/exchange.tex; rg -n '(\\(a\\)|\\(b\\)|\\(i\\)|\\(ii\\)|\\bT\\b|,w|\\bw\\b|T_r|eta_0)' src/exchange.tex|cut -c1-189",3600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3741)
Total output lines: 142

13:For large~$D$, $0<b<1/4$ and a small fixed dyadic number~$h=2^{-j}<1/16$, put
18: \mathcal W_\pm&=\{u=\pm h,\ |y|\le b\}\,.
65:In each original sample require two ordinary walks~$\pi_A,\pi_B$, one for each problem, of slack at most~$\varepsilon_n$, with~$|y|\le\eta_n$ at the central transition and no common ordinary edge before that transition. Require two tests with~$0<\xi,\xi'\le1$ and a fixed range~$D_0\ge D_1$.
67:\item[(a)] Any two ordinary walks for the same problem of slack at most~$\xi$, staying in~$|y|\le D_0$ in~$|u|\le8$, share an ordinary edge in every interval of whole layers of length at least~$1/16$ in~$|u|\le4$.
68:\item[(b)] Among the same walks with slack at most~$\xi'$ the heights at the central transition have diameter at most~$b/10$.
70:These are tests from Section~\ref{o:sec}. We choose~$b$ after~$\xi$ and before~$\xi'$.
78:Given~$Z$ there are~$D_0,D$ as above. For any~$\xi$ there is~$b$, and for any~$\xi'$ a sufficiently small dyadic~$h$. Given also~$\eta>0$, there are additional tests on~\eqref{y:four}, passing with probability at least~$1-\eta$ in the product law, and a random change there of bounded density. 
97:At~$u=-2,-1/2$ we have~$y_B(u)-y_A(u)\ge\delta_1>0$, where~$\delta_1$ can depend also on~$\xi$.
103:For small positive separation~$v$ exchange suffixes from~$u+1/8$ onward, adjusting starting heights on the intervening interval by Proposition~\ref{l:compact}. Total increase is at most~$C(v+L/r)^\alpha$. Each new competitor still has slack below~$\xi$ for small enough~$v$, giving the same co
111: \foreach \a/\b in {-2/-1,1/2}{\fill[guide!9] (\a,-1.34) rectangle (\b,1.34);}
112: \foreach \a/\b in {-1/-.5,.5/1}{\fill[window] (\a,-1.34) rectangle (\b,1.34);}
113: \foreach \a/\b in {-.375/-.25,.25/.375}{
114:   \fill[pattern=north east lines,pattern color=guide!55] (\a,-1.34) rectangle (\b,1.34);}
136: \foreach \a/\b in {-2/-.55,-1/-1,-.5/-.69,-2/.82,-1/1,-.5/.57,.5/.41,1/0,2/-.32}
137:    \node[markpoint] at (\a,\b) {};
151:\caption{The four prescribed crossings for assignment~$(k,k')$, near the central height. The straight segments are the prescribed curves. The thinner lines indicate possible connections to the windows at~$\pm h$ in the middle region, where no weights are decreased. The hatched bands are used 
156:Take~$D>D_c+5$. For each row apply Proposition~\ref{v:main} to each sample and the assignment sharing its weights in~$|y|\le D$ there. In the outer rows these environments coincide. In the inner rows the second environment uses the other sample outside, so the common weights have the required
159:\begin{equation}\label{y:omega}
162:with~$\beta>0$ decreased as needed, from Proposition~\ref{l:compact},~\eqref{l:short} and the motion bound with~$D_1$. The constant~$C$ may increase a bounded number of times. The~$o(1)$ is uniform in~$r$. These bounds and constants in~$C b^\beta$ a
… [11550 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:51:49</summary>

````text
<current_time_reminder>It is 2026-12-13 13:51:49 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:51:53 UTC

The build is clean at 120 pages. I found a notation mismatch in Section 25, where the proof still used the old name for a quantity defined in Section 19. I’ve corrected it and will check the remaining references before trimming the prose.

*Tool call — 2026-12-13 13:51:58*

````text
exec
await eval(load('b'))("sed -n '30,48p;76,83p;98,104p;145,162p' src/match.tex; sed -n '76,80p;98,109p;121,126p' src/exchange.tex; rg -n -o '(?:\\b[A-Z]_\\*|\\\\[a-z]+)\\b' src/exchange.tex|grep -E 'lambda|theta|varrho|rho|sigma|chi|mathscr|omega|upsilon' | head -15; rg -n -o '.{0,14}(?:\\bb\\b|\\bb_[AB]|\\\\eta_0|\\(a\\)|\\(b\\)).{0,19}' src/{channels,match,exchange}.tex|head -85",2700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\end{equation}
in physical units. Indeed all modified costs also agree on the relevant walks since~$d/W_r=o(1)$ and cutoffs translate with the centers. We use almost sure uniqueness of the selected walks.

\subsection{The required change}

We change weights outside the holes before making assignments, seeking the following for all four assignments and every admissible completion.
\begin{enumerate}
\item[(i)] The assignment~$(k,k')$ is confined and its ordinary minima satisfy
\begin{equation}\label{y:drop}
 |M_J^{k,k'}-(M_J^k-S_*)|\le1\,,\qquad J=A,B\,,
\end{equation}
for a common~$S_*$. The values on the right are those of sample~$k$ before any changes or completions.
\item[(ii)] Its exterior arrays match the original ones of sample~$k'$.
\end{enumerate}
Thus assignments with fixed~$k'$ have identical holes and matching arrays. For fixed~$k$ their values of~$\Delta$ differ by at most four scaled units.

\step{Interval estimates}
Extend beyond end cuts by independent layers as needed. For fixed~$Z\ge1$ require
\begin{equation}\label{y:Z}

\begin{proposition}\label{y:main}
Given~$Z$ there are~$D_0,D$ as above. For any~$\xi$ there is~$b$, and for any~$\xi'$ a sufficiently small dyadic~$h$. Given also~$\eta>0$, there are additional tests on~\eqref{y:four}, passing with probability at least~$1-\eta$ in the product law, and a random change there of bounded density. For every input pair satisfying all the hypotheses and tests, with conditional probability at least~$p_*>0$ this change gives (i)--(ii) for every admissible completion.
\end{proposition}

The change is a uniform choice from a fixed finite list. Each uses only primary weights on these intervals and fresh randomness, changes only primary weights in~$|y|<D-1$ and has bounded density. The tests can use both samples on each interval. The constants are uniform for large~$n$, with~$S_*$ deterministic given~$r,t$ and the fixed parameters. We may further decrease~$h$ before choosing the changes.

\subsection{Which curves and which costs?}
\end{lemma}

\begin{proof}
Reversal or equality gives a meeting by planarity and the initial order, using a layer where the order changes or the preceding layer at equality. Exchange the remaining walks there. Total cost is preserved, so each new walk has slack~$o(1)$. The new walk for~$A$ follows~$\pi_B$ through~$[-1/4,-1/8]$, sharing no edge there with~$\pi_A$. Both have small height at zero and thus satisfy the bound with~$D_1$, contradicting (a).

For small positive separation~$v$ exchange suffixes from~$u+1/8$ onward, adjusting starting heights on the intervening interval by Proposition~\ref{l:compact}. Total increase is at most~$C(v+L/r)^\alpha$. Each new competitor still has slack below~$\xi$ for small enough~$v$, giving the same contradiction.
\end{proof}
 1 & $[-2,-1]$ & $(y_J^k(-2),s_J)$ & $-x_J^k(-2)$\\
 2 & $[-1,-1/2]$ & $(s_J,y_J^{k'}(-1/2))$ & $x_J^{k'}(-1/2)$\\
 3 & $[1/2,1]$ & $(y_A^{k'}(1/2),0)$ & $z_A
… [7539 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:51:58</summary>

````text
<current_time_reminder>It is 2026-12-13 13:51:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:52:27*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('channels',[[S`\eta_0`,S`\eta_{\rm in}`,-1],[S`b_l`,S`\omega_l`,-1],[S`This loses at most~$2C_D K^{-18}$.`,S`By Markov's inequality for the conditional failure probability this loses at most~$2C_D K^{-18}$.`],[S`forces~$J=1$ for large~$K$ since~$B_2 Q_s=o_K(Q_r)$.`,S`forces~$J=1$ for large~$K$. Each internal portion would add at least~$A_K Q_r$ with~$A_K\to\infty$, whereas~$H$ is fixed and~$B_2 Q_s=o_K(Q_r)$.`],[S`\item[(a)]`,S`\item[(P1)]`],[S`\item[(b)]`,S`\item[(P2)]`],[S`gives (a)--(b).`,S`gives (P1)--(P2).`],[S`this proves (b).`,S`this proves (P2).`],[S`For (a) use`,S`For (P1) use`],[S`Apply (b), which`,S`Apply (P2), which`]])
await L('match',[[S`Given~$Z$ there are`,S`For every~$Z$ there exist~$D_0,D$ as above. For each~$\xi$ we can choose~$b$ so that for every~$\xi'$ the following holds for all sufficiently small dyadic~$h$. Given~$\eta>0$, there are additional tests on~\eqref{y:four} passing with probability at least~$1-\eta$ in the product law, and a random change there of bounded density. For each pair of inputs satisfying the hypotheses and tests, with conditional probability at least~$p_*>0$ the change gives (i)--(ii) for every admissible completion. The bound~$p_*$ is uniform in~$n,r,t$, the prices and the completion.`],[S`The change is a uniform choice`,s=>s.split(" We may further")[0]+S`

\step{Order of choices}
First obtain~$D_1$ from~$Z$, then~$C_1,D_c$ and the range in Lemma~\ref{y:upper}. The bounds after all four visits in Lemma~\ref{y:hit}, including~$C_2$, use only~$Z,C_1,D_c$ and the law. This fixes~$D,D_0$ and the threshold~$H_*$ ensuring all four visits before we choose~$\xi$. The first test gives a separation depending on~$\xi$, which determines the window width~$b$. Only after the second test is fixed do we choose~$h$ and the accuracy of the changes.`],[S`First obtain~$D_1$`,``],[S`Reversal or equality`,s=>S`Suppose~$y_B(u)\le y_A(u)$ at one of these times. `+s],[S`\caption{The four prescribed`,S`\caption{The crossings for assignment~$(k,k')$. The heights at~$u=-1$ are~$s_A=-1$ and~$s_B=1$. Both problems use the same terminal price, so on the right we use only the suffix of~$A$. Thin lines connect the prescribed segments to the windows at~$\pm h$. The hatched bands give exact agreement.}\label{fig:four}`]])
await M('match',[[S`the allowed excess in (b)`,S`the allowed excess in (P2)`],[S`Assume for now that (a)--(b) of that proposition hold.`,S`Assume for now the two conclusions (P1)--(P2) of Proposition~\ref{v:main}.`],[S`This proves (ii).`,S`This proves (ii), giving the third hypothesis of Proposition~\ref{i:equal}.`],[S`We collect the approximation errors in a bound`,S`Below~$\delta_r$ denotes an error bound of the form`],[S`\delta_r=C(h+\epsilon+L/r)^\beta+o(1)`,S`\delta_r=C(h+\epsilon+L/r)^\beta+o(1)`]])
await eval(load("b"))("rg -n 's_A|s_B|[[:blank:]]b_[A-Za-z]|offset|\\(P[12]\\)|\\(a\\)|\\(b\\)|\\\\omega_l' src/{channels,match}.tex|cut -c1-172; rg -n -o '.{0,14}w_0\\b.{0,14}' src/{exchange,match}.tex; sed -n '138,145p' src/match.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




src/match.tex:11:\emph{Divide all primary costs and prices in this section, including~$M_J,D^J,H,\Delta$, by~$Q_r$} unless physical units are explicit. Write~$\mathcal A$ f
src/match.tex:67:\item[(a)] Any two ordinary walks for the same problem of slack at most~$\xi$, staying in~$|y|\le D_0$ in~$|u|\le8$, share an ordinary edge in every interv
src/match.tex:68:\item[(b)] Among the same walks with slack at most~$\xi'$ the heights at the central transition have diameter at most~$b/10$.
src/match.tex:104:Suppose~$y_B(u)\le y_A(u)$ at one of these times. Reversal or equality gives a meeting by planarity and the initial order, using a layer where the order c
src/match.tex:109:Set~$s_A=-1$, $s_B=1$. Prescribe linear curves with the endpoints and offsets in Figure~\ref{fig:four}. The outer offsets subtract the costs of approachin
src/match.tex:154:\caption{The crossings for assignment~$(k,k')$. The heights at~$u=-1$ are~$s_A=-1$ and~$s_B=1$. Both problems use the same terminal price, so on the right
src/match.tex:159:Take~$D>D_c+5$. For each row apply Proposition~\ref{v:main} to each sample and the assignment sharing its weights in~$|y|\le D$ there. In the outer rows t
src/match.tex:180:Use~$\pi_J^k$ to~$-2$, the two incoming prescribed crossings for~$J$, the two outgoing ones, and~$\pi_A^k$ from time~2. By the offsets in Figure~\ref{fig:
src/match.tex:220:Continuing on~$\pi_l^k$ gives value at least~$M_J^k$. If~$l\ne J$ the value exceeds~$M_J^k+\xi$. Otherwise the visit near zero ensures confinement by~$D_1
src/match.tex:244:For the full priced value~$V$ add~\eqref{y:outerbound}, the segment costs with offsets and the short joining costs. Rows~1 and~4 cancel~$x_l^k(-2),z_A^k(2
src/match.tex:251:Equations~\eqref{y:top},~\eqref{y:key} give~\eqref{y:drop} with error~$\delta_r$. Walks in~\eqref{i:short} have at most~$4b_L/Q_r=o(1)$ further excess, so
src/match.tex:259:For fixed~$J$ the prefix to~$w$ above shares an edge in the first band with every lexicographically minimal prefix in sample~$k'$ to any~$w'\in\mathcal W_
src/channels.tex:3:To obtain exact agreement in Proposition~\ref{i:equal}, we first bring paths with different exterior data close together. We will prescribe a crossing co
src/channels.tex:15:Round each end height to the nearest site, called an anchor. Given offsets~$\omega_l\in[-D,D]$, the target cost is~$-S+\omega_l$ with the same large det
src/channels.tex:17:Allow a fixed finite number of product environments agreeing in~$|y|\le D+1$ by edge midpoints. The common weights are independent of all remaining vari
src/channels.tex:21:\item[(P1)] For each~$l$ there is a walk through the interval between its anchors staying within~$\epsilon$ of~$f_l$, of scaled cost at most~$-S+\omega_
src/channels.tex:22:\item[(P2)] Any walk within the interval that visits a box and has scaled cost at most~$-S+H$ has initial time at most~$\epsilon$, final time at least~$
src/channels.tex:24: |y-f_l(a)|\le\eps
… [1574 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:52:27</summary>

````text
<current_time_reminder>It is 2026-12-13 13:52:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:52:42*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
for(let file of ['match','exchange'])await M(file,[[/(?<![\w\\(])b\b/g,S`w_0`,-1]])
await L('exchange',[[S`Define an event~$K_r$`,S`Define~$K_r$ on the input and the fresh randomness by two requirements. After~$\Xi_r$ the tests~$G_r^0$ and~$P_r$ hold, and in each sample the new exterior arrays match the original ones.`,5],[S`Indeed for each fixed site pair the event`,S`For each fixed pair of sites the event on the left gives conditional probability at least~$p_*/2$ of first success at~$j$ with~$a_j$ and~$\Lambda_o\bar\Lambda_{\bar o}$ unchanged. Evaluate the integrand on the right, including this product weight, on the output of~$\Xi_{r_j}$. Its expectation is at most~$C_\Xi$ times the original expectation by the density bound~\eqref{x:density}. Sum over pairs.`],[S`Summing on the left gives`,S`Each available change increases the count by one. Thus
\begin{equation*}
 \sum_{j<j_*}\one_{L_{r_j}}w^{a_j}=\frac{w^{a_{j_*}}-1}{w-1}\,.
\end{equation*}
On the right the events are disjoint, with~$a_j=a_{j_*}$. Summing~\eqref{x:charge} gives`],[S`This completes the proof of Theorem~\ref{th:main} by`,S`Section~\ref{j:sec} now gives the curvature bound and the fluctuation estimates. This completes the proof of Theorem~\ref{th:main}.`]])
await M('exchange',[[S`In particular (b) of~$K_r$ holds.`,S`In particular the exterior arrays match as required by~$K_r$.`],[S`Apply (b) of~$K_r$ and Proposition~\ref{i:equal}.`,S`Use the matching of arrays in~$K_r$ and apply Proposition~\ref{i:equal}.`],[/(?<![\w\\])w\b/g,S`\varrho`,-1]])
await eval(load('b'))("rg -n -o '.{0,15}(w_0|\\\\varrho|\\bb\\b|\\(P[12]\\)).{0,15}' src/{exchange,match}.tex; cat src/bibliography.tex; sed -n '187,209p' src/exchange.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:





src/exchange.tex:78:t (a). Choose~$w_0$, then use the
src/exchange.tex:78:ain at~$\eta_0=w_0/10$ for~$\xi'$
src/exchange.tex:78: in (b). Take~$h$ sma
src/exchange.tex:78:trictly below~$w_0$. Choosing~$\e
src/exchange.tex:116:and tests (a),(b) of Section~\r
src/exchange.tex:149: \foreach \a/\b in {-2/-.5,.5/
src/exchange.tex:149:9) rectangle (\b,.89);}
src/exchange.tex:180:There exists~$\varrho>1$ such that u
src/exchange.tex:182: \mathfrak m(\varrho^{a_{j_*}})\le 
src/exchange.tex:190:\one_{L_{r_j}} \varrho^{a_j}\big)
src/exchange.tex:191:one_{\{j_*=j\}}\varrho^{a_j}\big)\,.
src/exchange.tex:197:}\one_{L_{r_j}}\varrho^{a_j}=\frac{\v
src/exchange.tex:197:o^{a_{j_*}}-1}{\varrho-1}\,.
src/exchange.tex:201: \mathfrak m(\varrho^{a_{j_*}})\le\
src/exchange.tex:201:mathfrak m(1)+(\varrho-1)(2C_\Xi/p_*)
src/exchange.tex:201:\mathfrak m(\varrho^{a_{j_*}})
src/exchange.tex:202:              +\varrho^J\mathfrak m(\
src/exchange.tex:204:Choose~$\varrho$ close enough 
src/exchange.tex:204:ost~$1/2$ and~$\varrho^{|\mathcal D|}
src/exchange.tex:217: with~$c_B\log \varrho$ and~$c_B c$.
src/exchange.tex:233: and by~\eqref{\varrho:growth},~\eqre
src/match.tex:13: large~$D$, $0<w_0<1/4$ and a sma
src/match.tex:18:\pm h,\ |y|\le w_0\}\,.
src/match.tex:68:\item[(b)] Among the sa
src/match.tex:68:meter at most~$w_0/10$.
src/match.tex:70:c}. We choose~$w_0$ after~$\xi$ a
src/match.tex:78:we can choose~$w_0$ so that for e
src/match.tex:84: window width~$w_0$. Only after t
src/match.tex:114: \foreach \a/\b in {-2/-1,1/2}
src/match.tex:114:4) rectangle (\b,1.34);}
src/match.tex:115: \foreach \a/\b in {-1/-.5,.5/
src/match.tex:115:4) rectangle (\b,1.34);}
src/match.tex:116: \foreach \a/\b in {-.375/-.25
src/match.tex:117:4) rectangle (\b,1.34);}
src/match.tex:139: \foreach \a/\b in {-2/-.55,-1
src/match.tex:140:point] at (\a,\b) {};
src/match.tex:159:owed excess in (P2) and~$\epsilon$
src/match.tex:159:wo conclusions (P1)--(P2) of Propo
src/match.tex:165:onstants in~$C w_0^\beta$ are ind
src/match.tex:176: with error~$C w_0^\beta+\delta_r
src/match.tex:182:_A^{k'}(1/2)+C w_0^\beta+\delta_r
src/match.tex:184:ts by at most~$w_0+\delta_r$ usin
src/match.tex:184:t the term in~$w_0$.
src/match.tex:251:rors. By test (b) the restored 
src/match.tex:251:ero is within~$w_0/10$ of that of
src/match.tex:251:eights within~$w_0/10+\delta_r$ o
src/match.tex:254: is at most~$C w_0^\beta+\delta_r
src/match.tex:256:st~$M_J^{k'}+C w_0^\beta+\delta_r
src/match.tex:302:sep} and take~$w_0$ small enough 
src/match.tex:302: all errors~$C w_0^\beta$ togethe
src/match.tex:302:$\min(\xi,\xi',w_0)/20$, with~$\e
\clearpage
\markboth{References}{}
\phantomsection
\addcontentsline{toc}{section}{References}
\begin{thebibliography}{99}
\raggedright
\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{https://github.com/nitromannitol/FPP-variance/blob/95ee324efc21343ba0149ef092418dffaf728ac
… [4949 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:52:42</summary>

````text
<current_time_reminder>It is 2026-12-13 13:52:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:52:49*

````text
exec
let M=eval(load('multiEdit')),S=String.raw;await M('exchange',[[S`\eqref{\varrho:growth}`,S`\eqref{w:growth}`]])
for(let x of ["v2journals","v2journals2","pubA","pubB"])text([x,JSON.stringify(load(x))?.slice(0,535)])
await eval(load('b'))("rg -n 'BGHH|ADH|BSS|ABG|AB\\}|Elb|RSZZ|\\{J\\}' src/{intro,road,basic,rate}.tex|cut -c1-332; sed -n '1,94p' src/00.tex; rg -n -o '(?:ref|label)\\{[^}]*(\\\\|_\\*|w_0).{0,14}' $(sed -e 's@^@src/@' -e 's@$@.tex@' layout)|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


["v2journals","\"[1511.03262] 50 years of first passage percolation (https://arxiv.org/abs/1511.03262)\\nciteturn164view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({\\\"ref_id\\\":\\\"https://arxiv.org/abs/1511.03262\\\",\\\"lineno\\\":null}); Total lines: 165\\nL0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】\\nL1: \\nL2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]\\nL3: \\nL4: Press Enter to search · 【4†Advanced search】\\nL5: \\nL6: # Mathematics > Probability\\nL7: \\nL8: [Sub"]
["v2journals2","\"Internal Error ()\\nciteturn166view0 [wordlim: 200] Source: open({\\\"ref_id\\\":\\\"https://link.springer.com/article/10.1007/s00220-022-04388-9\\\",\\\"lineno\\\":null}); \\nURL https://link.springer.com/article/10.1007/s00220-022-04388-9 is not accessible via this tool.--------------------------------------------------------------------------------\\nSublinear variance in first-passage percolation for general distributions | Probability Theory and Related Fields | Springer Nature Link (https://link.springer.com/article/10.1007/s00440-014"]
["pubA","\"Geodesics cross any pattern in first-passage percolation without any moment assumption and with possibly infinite passage times (https://arxiv.org/abs/2310.04091)\\nciteturn165academia12 [wordlim: 200] Published: 3.2 years ago; Authors: Antonin Jacquet ... Geodesics in first-passage percolation cross any pattern, arXiv:2204.02021, 2023] that, apart from an event with exponentially small probability, this number is linear in the distance between the extremities of the geodesic.\\nTitle: Geodesics cross any pattern in first-passa"]
["pubB","\"Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation. (https://openurl.ebsco.com/contentitem/doi%3A10.1007%2Fs00220-022-04388-9?id=ebsco%3Adoi%3A10.1007%2Fs00220-022-04388-9&sid=ebsco%3Aplink%3Acrawler)\\nciteturn167search0 [wordlim: 200] Published: 5.0 years ago; Crawled: 2 months ago; # Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation.\\n\\nBy: Basu, Riddhipratim; Ganguly, Shirshendu; Hammond, Alan; ... Published in: Communications in Mathematical Ph"]
src/basic.tex:51:The assertion about a walk follows by testing it in the increased weights. For the norm comparison apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\c
src/road.tex:61:The atom condition matters even for bounded, strictly positive weights. Let~$\nu$ give probability~$p\in(\vec p_c,1)$ to one and~$1-p$ to two. The limit shape then has a flat edge, and the variance in the diagonal direction stays bounded (see Zhang~\cite[(1.11)]{zhang}). Under~\eqref{U}, an atom at a positive minim
src/road.tex:64:For the prediction of 
… [4344 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:52:50</summary>

````text
<current_time_reminder>It is 2026-12-13 13:52:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:52:57*

````text
exec
for(let x of ["v2journals","v2journals2","pubA","pubB"])text(load(x).split("\n").filter(l=>/Submi(tted|ssion)|^L\d{1,2}: \[v|# \[|1241|223–|1240|October 31|28 Nov|31 Oct|November 28|Version \d| 68\b/.test(l)&&l.length<370).slice(0,20));await eval(load('b'))("sed -n '61,67p' src/road.tex; git rev-parse --show-toplevel || echo no-local-git; ls -1 tests")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["L8: [Submitted on 10 Nov 2015 (【5†v1】), last revised 23 Sep 2016 (this version, v2)]","L23: Journal reference:  | An updated version of this paper is published as AMS University Lecture Series, Vol. 68, 2017","L24: ## Submission history","L28: [v2] Fri, 23 Sep 2016 19:51:52 UTC (8,926 KB)","L8: [Submitted on 20 Jun 2020]","L8: [Submitted on 21 Dec 2023]","L24: ## Submission history","L27: [v1] Thu, 21 Dec 2023 18:58:03 UTC (2,222 KB)","L8: [Submitted on 1 Apr 2026]","L8: [Submitted on 16 Jun 2024 (【5†v1】), last revised 16 Jun 2025 (this version, v2)]","L22: ## Submission history","L26: [v2] Mon, 16 Jun 2025 15:30:47 UTC (16 KB)","L8: [Submitted on 6 Oct 2023]","L23: ## Submission history","L26: [v1] Fri, 6 Oct 2023 08:40:23 UTC (47 KB)","L8: [Submitted on 5 Jun 2013 (【5†v1】), last revised 23 Oct 2014 (this version, v2)]","L24: ## Submission history","L28: [v2] Thu, 23 Oct 2014 02:17:52 UTC (31 KB)","L8: [Submitted on 2 Sep 2026]","L25: ## Submission history"]
["L15:   * Volume 163, pages 223–258 (2015)","L194: > Scott Armstrong and Ahmed Bou-Rabee, 【82†Curvature and variance in lattice first-passage percolation】, preprint, version of October 31, 2026 (18 pages), formalized in the library `CurvatureVariance`;"]
["# Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation. ... Published in: Communications in Mathematical Physics, 2022, v. 393, n. 3, p. 1241, doi.","By: Basu, Riddhipratim; Ganguly, Shirshendu; Hammond, Alan; ... Published in: Communications in Mathematical Physics, 2022, v. 393, n. 3, p. 1241, doi. 10.1007/s00220-022-04388-9","## Communications in Mathematical Physics, 2022, Vol 393, Issue 3, p1241","Submitted 16 Jun 2024","Concentration Inequalities (Probability Theory) - Michael Damron - Lecture Notes, Version 24 Jul 2015, 2015 - Anna's Archive | PDF (https://www.scribd.com/document/759445875/Concentration-Inequalities-Probability-Theory-Michael-Damron-Lecture-Notes-Version-24-Jul-2015-2015-Bcbbe117e54c84617144c18f435fa0a0-A)"]
["By: Basu, Riddhipratim; Ganguly, Shirshendu; Hammond, Alan; ... Published in: Communications in Mathematical Physics, 2022, v. 393, n. 3, p. 1241, doi.","By: Basu, Riddhipratim; Ganguly, Shirshendu; Hammond, Alan; ... Published in: Communications in Mathematical Physics, 2022, v. 393, n. 3, p. 1241, doi. 10.1007/s00220-022-04388-9","## Communications in Mathematical Physics, 2022, Vol 393, Issue 3, p1241","Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation (https://scixplorer.org/abs/2022CMaPh.393.1241B/abstract)","citeturn167search1 [wordlim: 200] Published: 4.4 years ago; Crawled: 2 months ago; ## Interlacing and Scaling Exponents for the Geodesic Watermelon in Last Passage Percolation ... Basu, Riddhipratim; ... Bibcode  | 2022CMaPh.393.1241B","Publication  | Communications in Mathematical Physics, Volume 393, Issue 3, pp. 1241-1309","Bibcode  | 2022CMaPh.393.1241B","citeturn16
… [4444 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:52:57</summary>

````text
<current_time_reminder>It is 2026-12-13 13:52:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:53:14*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('bibliography',[[S`{version at \texttt{95ee324}}`,S`{preprint, 31~October 2026, \texttt{nitromannitol/FPP-variance}}`],[S`{version at \texttt{9e730be}}, especially Parts~I and~V`,S`{preprint, 28~November 2026, \texttt{nitromannitol/FPP-Geodesics}}`],[S`\href{https://arxiv.org/abs/1511.03262}{arXiv:1511.03262}`,S`University Lecture Series \textbf{68}, Amer.\ Math.\ Soc., 2017, \href{https://arxiv.org/abs/1511.03262v2}{arXiv:1511.03262v2}`],[S`\href{https://arxiv.org/abs/2006.11448}{arXiv:2006.11448}`,S`\href{https://doi.org/10.1007/s00220-022-04388-9}{Comm.\ Math.\ Phys.\ \textbf{393} (2022), 1241--1309}`],[S`\href{https://arxiv.org/abs/1306.1197}{arXiv:1306.1197}`,S`\href{https://doi.org/10.1007/s00440-014-0591-7}{Probab.\ Theory Relat.\ Fields \textbf{163} (2015), 223--258}`],[S`Proc. Amer. Math. Soc. `,S`Proc.\ Amer.\ Math.\ Soc.\ `],[S`Lecture Notes in Math. `,S`Lecture Notes in Math.\ `],[S`J. Appl. Probab. `,S`J.\ Appl.\ Probab.\ `],...Object.entries({"2610.42124":2026,"2312.14143":2023,"2604.01214":2026,"2406.10971":2025,"2310.04091":2023,"2609.02064":2026}).map(([id,y])=>[`{arXiv:${id}}.`,`{arXiv:${id}${id==="2406.10971"?"v2":""}} (${y}).`]),[S`abs/2406.10971}`,S`abs/2406.10971v2}`]])
await M('road',[[S`obtained concentration on the scale of the standard deviation and a power improvement on linear variance.`,S`proved concentration at the scale~$\sqrt{\Var[T]}$ and a power improvement on linear variance.`]])
await eval(load('b'))("rg -n 'mathrm|\\$T\\$' src/front.tex; cat tests/{textlint,notation}.py|head -98; ls -1; cat run.sh|head -50")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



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
from pathlib import Path
from collections import Counter
import re,sys
def inspect(path):
 t=Path(path).read_text()
 print(path,len(t.splitlines()),'lines')
 lines=t.splitlines()
 print('Probabilistic operators',Counter(re.findall(r'\\(?:sd|Sd|Cov|Var|var|E|PP)(?![A-Za-z])',t)))
 defs = re.findall(r'\\(?:newcommand|DeclareMathOperator)\{\\([A-Za-z]+)\}',t)
 uses = Counter(re.findall(r'\\([A-Za-z]+)',t))
 print('Unused macros',*[k for k in defs if uses[k]==1])
 tests=[
  ('sd',r'(?<![A-Za-z])sd(?![A-Za-z])'),
  ('sd source',r'\\Sd(?![A-Za-z])'),
  ('old title',r'(?:[Rr]esearch draft|[Pp]roposed proof|[Ff]or checking|[A]udit)'),
  ('Var/Cov without brackets',r'\\(?:Var|Cov)(?![A-Za-z]|\}|\[|\\(?:big|Big|left)\[)'),
  ('ambiguous power',r'\\E(?:\\(?:big|Big|left))? *\(.{1,88}?\)\^'),
  ('ambiguous exponent identity',r'\\[vV]ar(?![A-Za-z]).{1,36}(?:asymp|le|ge).{1,20}\^\{1/3\}'),
  ('pasted TeX',r'(?:[^\n ]\\begin\{equation|\\end\{(?:lemma|proof|prop|theorem)\}[^\n ])'),
 ]
 for lab,pat in tests:
  hits=[]
  for i,s in enumerate(lines,1):
   for m in re.finditer(pat,s):
    hits.append((i,s[max(0,m.start()-12):m.end()+24]))
  if hits: print(' ',lab,len(hits),hits[:18])
 print('Every variance occurrence:')
 for i,s in enumerate(lines,1):
  for m in re.finditer(r'\\(?:Var|var|sd)(?![A-Za-z])',s):
   print(f'{i:4}',s[max(0,m.start()-32):m.end()+79])
for path in sys.argv[1:]:inspect(path)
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
#!/bin/bash
set -eu
name=test
if test $# -eq 0 || test "$1" = all; then name=planar; fi
python3 assemble.py "$@"
cd out
nice -n 12 latexmk -silent -pdf -pdflatex="pdflatex -interaction=nonstopmode -halt-on-e
… [283 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:14</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:53:17*

````text
exec
await eval(load('reviewbuild'))(350);text(load("checkbk"));text(load("figv"));text(load("checkpages"));text(load("bv"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


55427
async (names="*")=>await eval(load("b"))("f=/home/scott/.codex/skills/exposition-standards/scripts; files=\""+names.split(" ").map(w=>"src/"+w+".tex").join(' ')+"\"; python3 $f/check_shape.py $files | grep -vE '  ok  |within' | tail -22; python3 $f/check_vocabulary.py $files | head -24")
async (name,p,top,bottom,scale=1.3,dir="edit/out",left=64,right=551)=>{let args=[left,top,right-left,bottom-top].map(x=>Math.round(x*scale));let r=await tools.exec_command({cmd:"pdftoppm -f "+p+" -l "+p+" -singlefile -r "+(72*scale)+" -x "+args[0]+" -y "+args[1]+" -W "+args[2]+" -H "+args[3]+" -png "+dir+"/"+name+".pdf "+dir+"/fg",workdir:load("bdir")});if(r.exit_code)text(r);else image(await tools.view_image({path:load("bdir")+"/"+dir+"/fg.png"}))}
async (start,end,width=285,name="planar",dir="out",wd=load("bdir"))=>{let base=dir+'/raster/check';let cmd="mkdir -p "+dir+"/raster; nice -n 15 pdftoppm -f "+start+" -l "+end+" -scale-to-x "+width+" -scale-to-y -1 -png "+dir+'/'+name+".pdf "+base+"; ls "+base+"-*.png | sort"; let r=await tools.exec_command({cmd,workdir:wd,yield_time_ms:10000}); if(r.exit_code)text(r);let files=r.output.trim().split("\n").filter(f=>f.startsWith(base)&&Number(f.split('-').pop().split('.')[0])>=start&&Number(f.split('-').pop().split('.')[0])<=end); for(let f of files){image(await tools.view_image({path:wd+"/"+f}))}}
async (pages=[1],width=910,name="test")=>{for(let p of pages){let r=await tools.exec_command({cmd:"pdftoppm -f "+p+" -l "+p+" -singlefile -scale-to-x "+width+" -scale-to-y -1 -png out/"+name+".pdf out/page",workdir:load("bdir")});if(r.exit_code)text(r);else image(await tools.view_image({path:load("bdir")+"/out/page.png"}))}}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:17</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:17</summary>

````text
<command_sessions>running 55427</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:53:22*

````text
exec
await eval(load('b'))('python3 tests/textlint.py | head -40; cat src/front.tex; head -10 src/intro.tex; sed -n \'74,109p\' src/road.tex; grep -onE \'.{0,16}(?:[^A-Za-z]e\\^\\{|\\b[Ss][Dd]\\b|\\\\E\\(|\\\\Var\\()[^a-zA-Z]?.{0,20}\' out/planar.tex|head');text(await tools.write_stdin({session_id:55427,chars:"",yield_time_ms:1000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

cite road 112 nd difference & \eqref{intro:secon
cite road 113 terminal tilt & \eqref{b:D}, \eqre
cite road 114  its majorant & \eqref{u:R}\\
cite road 115 rm at~$(1,t)$ & \eqref{u:gradmu}\\
cite road 116 slope~$g'(t)$ & \eqref{d:tangent}\
cite road 117 at length~$s$ & \eqref{d:units}\\
cite road 118 g the support & \eqref{d:red}, \eq
cite road 119  its location & \eqref{g:dual}\\
cite road 120 length, shift & \eqref{h:sizes}, \
cite road 121 ir difference & \eqref{h:U}\\
cite road 122 s coefficient & \eqref{h:resp}, \e
cite road 123 ment at a cut & \eqref{i:X}, \eqre
cite road 124 s and samples & \eqref{x:measure}\
punc basic 25 oordinate and exchangeability to get -- p(|\lambda|\tau'_e)]
 \le C n\lambda^2\E[Z] -- for~$|\lambda|\le b/2$. Indeed an increase re
punc contact 5 racting the linear tilt. The process -- 
 F_{N,q}(i)=\min_j\{D_N(i,j)-q(j-i)\} -- is stationary in~$i$. The following estimate 
punc rate 72 ant slope on~$[0,1/s]$ is bounded by -- \log s}{(\log s)^{1/10}}\le(\log s)^{-1/20} -- for all sufficiently large~$s$. This is~\eqre
punc rate 131 oints along the chord. With~$q=w-u$, -- 
 \mu(q)+\mu(z-q)\le\mu(z)+C_2 h -- by homogeneity and the triangle inequality. I
punc change 42 c$ for which the old field satisfies -- onal path in Lemma~\ref{d:find} is absent.} -- On a minimizing tail from~$p$, between the la
punc upper 128 nates subtract the linear expression -- dot(nr,tnr+w y)\,,\qquad
 \zeta=(g(t)-tp,p) -- from a cost and divide by~$Q$. Call the resul
punc trials 4 $Q$, is bounded in absolute value by -- d
 P(r,y)=P_0(r)+\max(1,r^\alpha)\sqrt{|y|} -- outside probability~$\exp(-v)$, $v\ge1$. To s
punc trials 9 nd~\eqref{u:ampl}. For the other use -- Z\sqrt{s|t'-t|}=Z\sqrt{w|y|}\le Q\sqrt{|y|} -- by~\eqref{u:wbd}. Rounding physical positions
punc trials 20 free cost from the anchor is at most -- 
 C\theta a+C a^\rho\Psi(v/x) -- except with probability at most~$C\exp(-v)$, 
punc trials 36 ree costs between the cells below by -- C\Psi(v/x)\big(a^\rho+P(r+2a,y)\big)-O(1/Q) -- outside probability~$C\exp(-v)$. For~$p_0$ re
punc trials 50 ests with positive errors bounded by -- 
 C k^{-\rho}\Psi(v/x) -- outside probability~$C\exp(-v)$ for~$v\ge1$. 
punc trials 54 ming to at least~$d$ is then at most -- 
 C_{k,C_0,d} \exp(-c(C_0,d) k^{\rho/2} x) -- for large~$n$ at fixed~$k$. Indeed truncate a
punc balance 15 e2$ and for some fixed~$\kappa_0>0$, -- 
 |p_v|\le\mv-\kappa_0 -- for large~$n$. Indeed the ordinary case follo
punc balance 37 extend} the reduced cost is at least -- 
 |Y_2-Y_1|-C-C v_0^2(1+|d_1-d_2|^{1/2}) -- outside probability~$C\exp(-v_0)$. Hence the 
punc balance 98 ween the faces with endpoints~$X,Y$, -- X-a)+\varphi_2(Y-b)\ \ge\ U_N(a,b)-o_\PP(1) -- uniformly over walks in any polynomial-size b
punc balance 114 we obtain for all minimizers at zero -- M-\tfrac14)(|X|+|Y|)\le 2M\lambda+M/w'+J_n' -- with~$J_n'$ bounded in probability independen
punc balance 185 t every line and the
… [8877 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:22</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:22</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:53:25*

````text
exec
await eval(load("bv"))([119,120],760,"planar")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:26</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:53:32*

````text
exec
await eval(load('b'))('python3 tests/pdfcheck.py out/planar.pdf; python3 tests/notation.py out/planar.tex|head -32; python3 tests/textlint.py |grep -E "^(bad|cont|comma|cite)"|tail -8; python3 -c "import fitz; print(fitz.__doc__[:48])"');await eval(load('xrefbook'))("planar","short2");await eval(load("checkbk"))(load("bsh8")+" front road channels match exchange")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

out/planar.pdf 120 pages, 878 named destinations, Counter({'good': 1409, 'urls': 12})
23 em or fewer chars on last line of a page [(1, '1'), (2, '2'), (6, 'e'), (19, 'min(R(s, t), C m).'), (30, 'width restriction.'), (31, '(log log n)4'), (43, 'small u > 0.'), (48, 'depending on ϵ.'), (50, 'Proposition 14.2.'), (57, 'moment.'), (64, 'only the weights there.'), (67, 'Q/(20 m).'), (74, 'Q                     Q'), (77, 'λ2'), (78, 'and (1.2).'), (79, 'i       i'), (81, 'o: o1 =iL'), (84, 'I'), (87, 'layers.'), (102, 'Use (28.10) and (28.1).')]
Possible artifacts []
p2 links to sections [1, 6, 8, 12, 16, 18, 21, 24, 28, 30, 32, 36, 39, 43, 45, 48, 51, 53, 57, 62, 65, 71, 74, 79, 83, 89, 94, 99, 103, 108, 114, 120]
short pages []
bad links []
out/planar.tex 5335 lines
Probabilistic operators Counter({'\\E': 116, '\\PP': 71, '\\Var': 15, '\\Cov': 5})
Unused macros
Every variance occurrence:
  89 \DeclareMathOperator{\Var}{Var}
 131  \Var[T(0,z)]\asymp |z|^{2/3}\,,\qquad \E[T(0,z)]-\mu(z)\asymp |z|^{1/3}\,.
 197  \Var[T_{n,t}]\asymp R(n,t)^2\qquad (n\ge1,\ |t|\le1)\,.
 205 ncentration at the scale~$\sqrt{\Var[T]}$ and a power improvement on linear variance. Armstrong and Bou-Rabee~\cite
 875  \Var[T_{n,t}]&\le C\big(n^{2\chi}+n|t-t_0|\big)\,,\\
1291  c n^2\le C n w\,\Var[T_{n,t}]\le C n w\, Q^2\,.
1887  \Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2\,.
1900 \ref{q:natural}. In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. In
2287     \le\sqrt{\E[X^2]\,\Var[T_*]}\le C_L k^{1/2+\rho}\sqrt{\Var[T_*]}\,.
2287 [T_*]}\le C_L k^{1/2+\rho}\sqrt{\Var[T_*]}\,.
2289 ther hand~\eqref{u:tail} gives~$\Var[T_*]\le C k^{2\rho} (Q^{(L)})^2$ by~\eqref{q:interval}. Taking~$k$ arbitrarily
2479  \E[X_s]\ge c Q_s\,,\qquad \Var[X_s]\ge c Q_s^2\,,
2482 ~$\E[T(0,z)]-\mu(z)\asymp \sqrt{\Var[T(0,z)]}$ for every nonzero lattice vector~$z$.
2495  c k\le\liminf\frac{\Var[X_{ks}]}{Q_s^2}\le C k^{2\beta_1}\,.
3374 Indeed~$\Var[Z_R]=2R/\sigma^2$ and~$\Cov[-\sigma\Bw(Y),Z_R]=Y$ on the interval. A shift of 
cite road 117 at length~$s$ & \eqref{d:units}\\
cite road 118 g the support & \eqref{d:red}, \eq
cite road 119  its location & \eqref{g:dual}\\
cite road 120 length, shift & \eqref{h:sizes}, \
cite road 121 ir difference & \eqref{h:U}\\
cite road 122 s coefficient & \eqref{h:resp}, \e
cite road 123 ment at a cut & \eqref{i:X}, \eqre
cite road 124 s and samples & \eqref{x:measure}\
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import fitz; print(fitz.__doc__[:48])
    ^^^^^^^^^^^
ModuleNotFoundError: No module named 'fitz'

1
cross_refs: 736 cross-unit citations (362 in proofs) over 187 unit pairs; 24 range citation(s); 0 candidate cycle(s) in 0 component(s); 0 undefined, 0 duplicate label(s), 0 missing input(s); 600 labels; aux read; tables in out/xref-short2
cycle	length	cycle_path	units	crosses_units	edge_contexts
id	citing_unit	citing_file	citing_line	conte
… [987 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:33</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:53:42*

````text
exec
await eval(load('b'))("pdftotext -layout out/planar.pdf out/t2.txt; python3 - <<'PY'\nimport re\ns=open('out/t2.txt').read().split('\\f'); l=[]\nfor i,t in enumerate(s[2:-2],3):\n a=t.splitlines()\n for j,k in enumerate(a):\n  if j>1 and len(k.strip())<=14 and re.search(r'[a-zA-Z].*[.!?]$',k) and len(k)-len(k.lstrip())<9 and len(a[j-1])>=55:l.append((i,a[j-1][-38:].strip(),k.strip()))\nprint(len(l));print('\\n'.join(f'{i} ...{k} {j}' for i,k,j in l)[:4880])\nPY\nsed -n '145,164p;203,217p;230,241p' src/layers.tex; sed -n '16,22p' src/marks.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:

64
3 ...osts ng(t), so the vertical difference is dt (u).
4 ...oughout, with no assumption that Q has order n1/3 .
10 ...r (Figure 2) of a finite planar graph, impossible.
13 ...t most C(1 + kH )ηl2 edges since eH is bounded.
16 ...bility bounded by (5.1) times ℓ2 . Sum over j.
26 ...rministic function of b − a, convex in that variable.
31 ...ius. The sum satisfies (10.6) by (Ca ) since 4b1 < a.
31 ...most C exp(−c1 h). The summation is as in (3.13).
32 ...estriction holds at all radii used, up to Cn.
34 ...1) as n → ∞ since the lag interval has length one.
34 ...and use differentiability to reach it at small cost.
35 ...s of K have first component at least β by (10.2).
35 ...q are uniformly bounded above and away from zero.
36 ...stays in the band and has S|v|1 + O(1) edges.
39 ...+ 2λ2 m2 , which proves the assertion since λm → 0.
42 ...Rescaling to norm one preserves Hölder continuity.
43 ...o does Q/w, since dt (u)/u ≤ Cu1/4 for small u > 0.
44 ...an excess of at least c(n + w|i − j|) over ℓ.
48 ...neighborhoods and positive association of misses.
48 ...is, first control its total transverse motion.
49 ...step sizes in the integer list bounded by 12C0 + 1.
49 ...al shifts and use lower semicontinuity for (16.2).
50 ...There is no penalty at the prescribed endpoint.
52 ...ependence across strips give E[X 2 ] ≤ CL′′ k 1+2ρ .
53 ...eorem 9.1 gives the claimed 1/2-Hölder continuity.
54 ...so freeing the start instead gives the same law.
57 ...its initial point by w sites, in every moment.
67 ...obability of the following event is at most Cm−γ .
68 ...sits are between the crossings in path order.
69 ...t 1/2. Thus 2K intervals of radius W/H suffice.
76 ...on about the existence of an infinite- strip limit.
78 ...g and reflecting axes, to obtain (1.1) and (1.2).
79 ...curvature bound (23.16) nor the powers in (23.17).
79 ...finition 24.2 specify which walks must be compared.
79 ...bounded below up to a logarithm almost surely.
82 ...secondary costs also agree on ordinary edges.
84 ...ependent extension only for estimating probabilities.
85 ...s a uniform stretched exponential tail by summation.
86 ...X), so take ϵ to lose at most half the right side.
87 ...rsist under arbitrary changes in other layers.
89 ...Z, R and the law, for all sufficiently large n.
90 ...ntifies the strip up to boundedly many choices.
90 ...tersections below mean common ordinary edges.
91 ...y many integer translates of N0 spaced by ⌊Wr /2⌋.
92 ...he following two conditions in a given environment.
92 ...k at most 8C0 Qr has a common ordinary edge in Qz .
92 ...s at most (C0 + 4)Wr . Use the packing assumption.
94 ...1B | F]. Use Cauchy–Schwarz and (26.3) with j = 2.
94 ...s through the cut at o1 have no common ordinary edge.
96 ...terval of whole layers there of length at least s/H.
96 ...s     l                 s   l C M1 .
100 ...ites have edge-disjoint prefixes up to cut i.
101 ...tal charged cost, contradicting strict labe
… [6303 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:42</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:53:53*

````text
exec
await eval(load('b'))("sed -n '139,153p;196,208p;223,232p' src/layers.tex; cat tests/pdfcheck.py; head -23 src/road.tex; rg -n 'impossible|over~\\$j\\$\\.|at most~.C\\(1|that variable|has length one|at small cost|coneform|\\bby~.eqref\\{s:forward|bounded above and away|stays in the band|assertion since|preserves H\\\\|for small~.u>0|neighborhoods and positive|control its total|Thus~.2K\\b|\\bno penalty|order.*sqrt|identifies the strip|intersections below|boundedly many choices|simultaneously in the given|a given environment|a measurable event|encounter witnesses' src/{contact,rate,change,balance,orient,separate,pin,flatness,windows,negative,zero,profiles,stability,approach,channels}.tex|cut -c1-159",2070)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2744)
Total output lines: 127

\end{equation}
and then fix~$\lambda$ in~\eqref{l:weight}. These choices use just the law and the slope range.

\subsection{Motion and continuity at one radius}

For a cut site~$o$ write
\begin{equation}\label{l:coords}
 u(x)=(x_1-o_1)/r\,,\qquad y(x)=P_o(x)/W_r\,.
\end{equation}
Divide reduced costs by~$Q_r$ in these coordinates.

\begin{proposition}\label{l:compact}
Fix~$B\ge2$ and take~$L\le r\le N_*/(2B)$. In the square~$[-B,B]^2$ at scale~$r$ the following estimates hold with~$C_B^*=C_B(1+Z_r)^{C_B}$ and~$\alpha=\rho/2$.
\begin{enumerate}
\item All minimum costs between cuts in the square at scaled time separation at least~$1/B$ are bounded in absolute value by~$C_B^*$. Changing a transverse endpoint by at most~$v\le1$ at the same time within the square changes the minimum by at most~$C_B^*(v+L/r)^\alpha$.
With overwhelming probability every site in~$[-n^4,n^4]^2$ in either layer copy admits connections from the initial and to the final face at the rounded heights on its line of slope~$t$, with reduced cost at most~$\mathcal L_n Q_L$ and offset at most~$\mathcal L_n W_L$. This includes any polynomial list of fixed modifications.

At time differences~$l\ge2$ use~\eqref{g:compact} in the shorter strip, for~$l=1$ a horizontal edge and a bounded vertical piece in the interior column, for~$l=0$ the empty connection. Split at maximum offset and use~\eqref{l:lin} and~\eqref{l:sub} at length~$L$, absorbing the logarithm. Sum over sites and modifications, each with the original law. Thus at~\eqref{l:radii} these connections have upper cost and motion~$o(1)$ in scaled units. In a bounded square with bounded~$Z_r$ we can join even sites inside layers at fixed positive scaled time separation with cost and transverse range bounded, using Proposition~\ref{l:compact} between the resulting cuts.

\subsection{Walks with a tilted free terminal}

Use now the tilt~$q$ of~\eqref{h:window}, and set~$t'=t_q$. Denote the quantities defined using~$t'$ by primes. On any interval of whole layers in~$[0,N]$ consider the problem with fixed start at the initial cut and any height at the terminal cut, minimizing~$A'$. This is equivalent to using the terminal price in~\eqref{i:H} and minimizing~$A$, up to an additive constant at each start.

\begin{proposition}\label{l:whole}
Fix~$A_0>0$. With overwhelming probability the following holds simultaneously on all such intervals, at every starting height of absolute value at most~$n^3$ and every~$s_0\in[L,N]$ up to the length of the interval. For every walk of slack~$(\log n)^{A_0}Q'_{s_0}$ and every portion~$\pi$ between cuts at time distance~$s\ge s_0$, with displacement~$w$,
\begin{equation}\label{l:all}
 |P'(w)|\le \mathcal L_n W_s'\,,\qquad |A'(\pi)|\le \mathcal L_n Q_s'\,.
\end{equation}

This holds simultaneously for any polynomial list of environments with the layered product law. For an option
… [5430 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:53:53</summary>

````text
<current_time_reminder>It is 2026-12-13 13:53:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:54:00*

````text
exec
await eval(load('b'))("sed -n '102p' src/contact.tex; sed -n '45p' src/rate.tex; sed -n '36p' src/change.tex; sed -n '77,83p;126,130p' src/separate.tex; sed -n '111p' src/negative.tex; sed -n '25p;42p;48p' src/zero.tex; sed -n '194,202p' src/flatness.tex; sed -n '6,13p' src/road.tex; sed -n '28,46p' src/road.tex|tail -5; sed -n '98,103p' src/approach.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Extend the starts to the left and join the two starts of each type outside the strip. Their order keeps the two joins disjoint. Join the terminal ends to the right. Stopping the arms at first entrance into their balls from outside leaves three disjoint connected sets, each adjacent to both balls and accessible from the outer face. Add an exterior vertex adjacent to all three. Contracting the sets and the two disjoint connected balls gives a~$K_{3,3}$ minor (Figure~\ref{fig:arms}) of a finite planar graph, impossible.
Round consecutive endpoints to mesh~$\eta l$, giving~$C\eta^{-2}$ choices per step. Record~$k_H=\lceil e_H/\eta\rceil$ as well. Their sum is at most~$2n/l$, giving~$\exp(Cn/l)$ lists. Take the edges meeting the~$(k_H+3)\eta l$ neighborhoods of the rounded chords. Each chord uses at most~$C(1+k_H)\eta l^2$ edges since~$e_H$ is bounded.
Mark tiles of side~$\ell$ containing a vertex which is not good. Such a path gives a simple chain of~$j\ge c_2R/\ell$ touching marked tiles. There are~$C(R/\ell)^2 8^j$ possible chains. A fixed fraction of the marks are independent by finite range, each with probability bounded by~\eqref{d:rare} times~$\ell^2$. Sum over~$j$.

Otherwise take~$(n-z_1)/S$ bounded and~$q$ a limit of~$\zeta(1,t)$ with~$g'(t)=p$ in~\eqref{s:terminal}. From each vertex~$x$ in a fixed scaled ball the remainder is within three of optimal with terminal price. Its terminal height~$y$ satisfies~$|y-x_2|=O(S)$ by comparison with a horizontal exit, since the price saves at most~$(\mv-\kappa)|y-x_2|$ and the lower test at radius comparable to~$S+|y-x_2|$ has error~$o(S+|y-x_2|)$. Compare now to the rounded exit of slope~$t$. The local strip tests and~$\Lip f_1=o(1)$ bound the remaining cost before prices minus~$\ell_t$ by~$o(S)$. Split at the switch for earlier vertices, or start at the switch and split at a later vertex. Nonnegativity of the norm minus the support gives~\eqref{s:coneform}. Here~$q_1>0$ and all unit vectors of~$\mathcal K$ have first component at least~$\beta$ by~\eqref{s:forward}.

\step{Placing the middle path}
Let~$\mathbf n_q$ be the counterclockwise unit normal to~$q$, and use the positively oriented coordinates
\begin{equation*}
 \xi=q\cdot X\,,\qquad \eta=\mathbf n_q\cdot X\,.

\step{The replacement}
Join lattice sites nearest~$-2v+\delta\mathbf n_q$ and~$-v+\delta\mathbf n_q$ in scaled coordinates by a shortest coordinate path following their segment within bounded physical distance. Round along the larger coordinate, inserting single steps in the other. It stays in the band and has~$S|v|_1+O(1)$ edges.

Join from~$a_1$ to its start and from its end to~$z'$ by minimizing strip paths. By~\eqref{s:reach} and~$\mu(v)=1$ these cost at most
Each~$x$ has positive probability of being missed. For every~$y\in Y$ the cost at~$(x,y)$ is positive with positive probability. By lower semicontinuity the same holds for the infimum on some neighborhood with~$x$ fixed. Use a fini
… [2927 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:54:01</summary>

````text
<current_time_reminder>It is 2026-12-13 13:54:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:54:39*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('road',[[S`The outer chords on the left have slopes~$t\pm u$, with~$u=w/n$. Their mean cost divided by~$n$ is the height of the dashed secant on the right at~$t$. The middle chord costs~$ng(t)$, so the vertical difference is~$\dd_t(u)$.`,S`The outer chords have slopes~$t\pm u$, where~$u=w/n$. Their mean cost divided by~$n$ is the height of the dashed secant at~$t$. The middle chord costs~$ng(t)$, giving the vertical difference~$\dd_t(u)$.`]])
await M('contact',[[S`Contracting the sets and the two disjoint connected balls gives a~$K_{3,3}$ minor (Figure~\ref{fig:arms}) of a finite planar graph, impossible.`,S`Contract the three sets and the two balls. The resulting~$K_{3,3}$ minor contradicts planarity (Figure~\ref{fig:arms}).`]])
await M('rate',[[S`Round consecutive endpoints to mesh~$\eta l$, giving~$C\eta^{-2}$ choices per step. Record~$k_H=\lceil e_H/\eta\rceil$ as well. Their sum is at most~$2n/l$, giving~$\exp(Cn/l)$ lists.`,S`Round endpoints to mesh~$\eta l$, with~$C\eta^{-2}$ choices per step. Also record~$k_H=\lceil e_H/\eta\rceil$. Their sum is at most~$2n/l$, giving~$\exp(Cn/l)$ lists.`]])
await M('change',[[S`Mark tiles of side~$\ell$ containing a vertex which is not good. Such a path gives a simple chain of~$j\ge c_2R/\ell$ touching marked tiles.`,S`Mark each tile of side~$\ell$ containing a bad vertex. The path gives a simple chain of~$j\ge c_2R/\ell$ touching marked tiles.`]])
await M('balance',[[S`is a deterministic function of~$b-a$, convex in that variable.`,S`is a deterministic convex function of~$b-a$.`]])
await M('orient',[[S`At each radius~$r$ we multiply the failure bound~\eqref{s:fail} by~$C(r^3+J(Cr))$, using the sum of the failure bounds from~$l$ to~$l_1$ at the first radius.`,S`Multiply~\eqref{s:fail} at radius~$r$ by~$C(r^3+J(Cr))$, using the sum of the failure bounds from~$l$ to~$l_1$ at the first radius.`],[S`Indeed for~$h/2<H_x\le h$ with~$h$ dyadic use allowance~$h$ and~\eqref{s:bad} from~$h$ onward, and otherwise Lemma~\ref{c:erase} at~$h$ with event~$H_x>h/2$ of probability at most~$C\exp(-c_1 h)$. The summation is as in~\eqref{c:integrable}.`,S`For dyadic~$h$ and~$h/2<H_x\le h$, use allowance~$h$. On~$\mathcal L_x(h)^c$ apply~\eqref{s:bad}. Otherwise apply Lemma~\ref{c:erase} at~$h$ to~$H_x>h/2$, of probability at most~$C\exp(-c_1 h)$. Sum as in~\eqref{c:integrable}.`],[S`The width restriction holds at all radii used, up to~$C n$.`,S`The width restriction holds up to radius~$C n$.`]])
await M('separate',[[S`After summation over~$z$, imposing~$\mathcal L_z(\sqrt S)$ thus costs~$o(1)$ in integrated probability as~$S\to\infty$. Imposing~$\mathcal G_n$ costs~$o(1)$ as~$n\to\infty$ since the lag interval has length one.`,S`Summing over~$z$, we lose~$o(1)$ in integrated probability as~$S\to\infty$. For~$\mathcal G_n$ the loss is~$o(1)$ as~$n\to\infty$ since the lag interval has length one.`],[S`We need a path of type~$2$ for the translated family~$1$ to use. The incoming displacements may occupy a cone. We place the path along an extreme direction and use differentiability to reach it at small cost.`,S`The translated family~$1$ needs a path of type~$2$. We place it along an extreme direction of the incoming cone and use differentiability to reach it at small cost.`],[S`Here~$q_1>0$ and all unit vectors of~$\mathcal K$ have first component at least~$\beta$ by~\eqref{s:forward}.`,S`Here~$q_1>0$ and~$e_1\ge\beta$ for unit~$e\in\mathcal K$ by~\eqref{s:forward}.`],[S`Join lattice sites nearest~$-2v+\delta\mathbf n_q$ and~$-v+\delta\mathbf n_q$ in scaled coordinates by a shortest coordinate path following their segment within bounded physical distance. Round along the larger coordinate, inserting single steps in the other. It stays in the band and has~$S|v|_1+O(1)$ edges.`,S`Join the sites nearest~$-2v+\delta\mathbf n_q$ and~$-v+\delta\mathbf n_q$ in scaled coordinates by a shortest path. Round along the larger coordinate, inserting single steps in the other. The path stays within bounded physical distance of the segment, hence in the band, and has~$S|v|_1+O(1)$ edges.`]])
await M('pin',[[S`Thus~$b_*\le C mH^2/l+2\lambda^2m^2$, which proves the assertion since~$\lambda m\to0$.`,S`Thus~$b_*\le C mH^2/l+2\lambda^2m^2$. Now use~$\lambda m\to0$.`]])
await M('flatness',[[S`This estimate gives a H\"older inverse to~$\zeta$ on the circle by the chart argument for~\eqref{f:angle}. Strict convexity gives a unique maximizer for~$\mu^*(q)=\sup_{\mu(v)\le1} q\cdot v$, $q\ne0$, hence it equals~$\nabla\mu^*(q)$. Its unit direction corresponds to~$q/\mu^*(q)$ under this inverse. Rescaling to norm one preserves H\"older continuity.`,S`The chart argument for~\eqref{f:angle} now gives a H\"older inverse to~$\zeta$ on the circle. For~$q\ne0$ strict convexity gives a unique maximizer~$\nabla\mu^*(q)$ in~$\mu^*(q)=\sup_{\mu(v)\le1}q\cdot v$. Apply this inverse to~$q/\mu^*(q)$ and rescale to~$\mu$-norm one to recover the maximizer H\"older continuously.`]])
await eval(load('b'))("sed -n '29,36p' src/change.tex; sed -n '52,54p' src/separate.tex; sed -n '45,59p' src/road.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:










\begin{equation}\label{d:avoid}
 C\exp(-c_1 R/L^{C_3})\,.
\end{equation}
This event can be tested using only edges internal to~$B(p,C_*R)$, increasing~$C_*$ by a fixed factor.
\end{lemma}

\begin{proof}
Mark each tile of side~$\ell$ containing a bad vertex. The path gives a simple chain of~$j\ge c_2R/\ell$ touching marked tiles. There are~$C(R/\ell)^2 8^j$ possible chains. A fixed fraction of the marks are independent by finite range, each with probability bounded by~\eqref{d:rare} times~$\ell^2$. Sum over~$j$.
\end{proposition}

Choose paths measurably and fix a large integer~$S$. By~\eqref{s:contact} we may use the allowance~$H_z$ equal to three plus the sum of weights incident to~$z$. For~$H_z\le C_1\sqrt S$ use~\eqref{s:bad} with~$l=\sqrt S$, and above this cutoff use~\eqref{s:big}. Summing over~$z$, we lose~$o(1)$ in integrated probability as~$S\to\infty$. For~$\mathcal G_n$ the loss is~$o(1)$ as~$n\to\infty$ since the lag interval has length one.
\caption{The outer chords have slopes~$t\pm u$, where~$u=w/n$. Their mean cost divided by~$n$ is the height of the dashed secant at~$t$. The middle chord costs~$ng(t)$, giving the vertical difference~$\dd_t(u)$.}\label{fig:chord}
\end{figure}

The random change to compare with~\eqref{intro:second} comes from a crossing of a strip of length~$n$. A path starts at height~$i$ on the left face, chooses its destination on the right face and receives a credit~$q$ per unit of net height gained. Write~$F_{n,q}(i)$ for the minimum cost. Theorem~\ref{c:stat} shows that moving the start by~$w$ changes this minimum by at most~$C\sqrt w$ in~$L^2$. The constant is independent of~$n$ when the tilt~$q$ stays in a compact subinterval of~$(-\mu(e_2),\mu(e_2))$.

Balancing the two changes suggests a cost scale~$Q=R(n,t)$ and a transverse scale~$W$ given by
\begin{equation}\label{intro:units}
 n\dd_t(W/n)=Q\,,\qquad W=Q^2\,.
\end{equation}
Write~$\nearest{v}=\lfloor v+1/2\rfloor$ and~$T_{n,t}=T(0,(n,\nearest{nt}))$. Our first main step is Theorem~\ref{w:natural}. Without assuming any curvature, we obtain
\begin{equation*}
 \Var[T_{n,t}]\asymp R(n,t)^2\qquad (n\ge1,\ |t|\le1)\,.
\end{equation*}
Thus if~$\dd_t(u)$ is of order~$u^p$ near zero, the variance has exponent~$2(p-1)/(2p-1)$. For~$p=2$ this gives~$2/3$. The second main step is to prove quadratic behavior at \emph{every} slope. We return to the same strip experiment and measure the effect of separating two groups of starts to leading order.


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:54:39</summary>

````text
<current_time_reminder>It is 2026-12-13 13:54:39 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 13:54:44 UTC

The first checks found 600 distinct labels and no broken internal links or cross-reference cycles. I’m now reviewing the printed pages for awkward breaks and tightening a few long statements. Those checks cover the writing and navigation, not the validity of the proof.

*Tool call — 2026-12-13 13:55:06*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('separate',[[S`Choose paths measurably and fix a large integer~$S$. By~\eqref{s:contact}`,S`Choose paths measurably and fix a large integer~$S$. To impose~$\mathcal L_z(\sqrt S)$, by~\eqref{s:contact}`]])
await M('flatness',[[S`Apply this inverse to~$q/\mu^*(q)$ and rescale to~$\mu$-norm one to recover the maximizer H\"older continuously.`,S`Its direction is~$\zeta^{-1}(q/\mu^*(q))$. Normalizing in~$\mu$ preserves H\"older continuity.`]])
await M('windows',[[S`Now~$w/n$ tends to zero at a power rate by~\eqref{f:rough}. So does~$Q/w$, since~$\dd_t(u)/u\le C u^{1/4}$ for small~$u>0$.`,S`By~\eqref{f:rough}, $w/n$ decays at a power rate, hence so does~$Q/w=\dd_t(w/n)/(w/n)\le C(w/n)^{1/4}$.`]])
await M('negative',[[S`Each~$x$ has positive probability of being missed. For every~$y\in Y$ the cost at~$(x,y)$ is positive with positive probability. By lower semicontinuity the same holds for the infimum on some neighborhood with~$x$ fixed. Use a finite cover by compact neighborhoods and positive association of misses.`,S`Each~$x$ is missed with positive probability. Indeed for any~$y\in Y$ the cost at~$(x,y)$ has positive probability of being positive, hence so does its infimum on some compact neighborhood by lower semicontinuity. Use a finite cover and positive association of misses.`]])
await M('zero',[[S`There is no penalty at the prescribed endpoint.`,S`The endpoint incurs no penalty.`]])
await M('natural',[[S`The common secant argument at the end of the proof of Theorem~\ref{u:regshape} gives the claimed~$1/2$-H\"older continuity.`,S`The common secants in Theorem~\ref{u:regshape} now give~$1/2$-H\"older continuity.`]])
await L('profiles',[[S`Fix a bounded slope interval. At length`,S`Fix a bounded slope interval. Even on a much longer path, the first~$s$ columns have transverse and cost scales~$W_s,Q_s$. We use this to bound the effect of moving the start by~$w$ sites by~$C_l\sqrt w$ in every~$L^l$.`]])
await M('stability',[[S`For the late crossing use the last visit to the left column and then the first subsequent visit to the right column. Thus all middle visits are between the crossings in path order.`,S`For the late crossing go from the last visit to its left column to the next visit to its right column. All middle visits lie between these crossings.`],[S`The remaining portions are disjoint, each of mass at least~$1/2$. Thus~$2K$ intervals of radius~$W/H$ suffice.`,S`The remainders are disjoint with mass at least~$1/2$ each. Thus~$2K$ intervals suffice.`]])
await M('smoothing',[[S`Averaging the length avoids any assumption about the existence of an infinite-strip limit.`,S`Averaging the length avoids assuming an infinite-strip limit.`],[S`Apply Theorem~\ref{w:natural}, Proposition~\ref{d:positive} and~\eqref{u:tail}, interchanging and reflecting axes, to obtain~\eqref{main:size} and~\eqref{main:tail}.`,S`By lattice symmetry, Theorem~\ref{w:natural}, Proposition~\ref{d:positive} and~\eqref{u:tail} give~\eqref{main:size}--\eqref{main:tail}.`]])
await M('identity',[[S`The options in Definition~\ref{i:options} specify which walks must be compared.`,S`Definition~\ref{i:options} lists the walks to compare.`],[S`At unbounded intermediate heights the tilted prefix cost grows linearly while the tilted remainder is bounded below up to a logarithm almost surely.`,S`Almost surely, as~$|y|\to\infty$ the tilted prefix cost grows linearly while the tilted remainder is bounded below up to a logarithm.`]])
await eval(load('b'))("sed -n '18,29p' src/change.tex; rg -n -o '.{0,46}(contact|uniformly|the scale).{0,35}' src/road.tex|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:











We have
\begin{equation}\label{d:rare}
 \PP(\mathcal U_x^c)+\PP(\mathcal D_x^c)
 \le C\exp(-c_1 h/L^{C_2})\,.
\end{equation}
For the lower test use~\eqref{b:tail} and~\eqref{b:length}. For the upper, move endpoints inward by~$O(h)$ to secure margin~$h$ on all sides and divide the chord into~$O(L)$ steps of length~$\le c_2 h$, rounded to the lattice. Require free costs within~$h/L$ of the norm. Proposition~\ref{b:ordinary} gives~\eqref{d:rare} for small~$\xi$. For small~$c_2$ the paths stay inside except with exponentially small probability by~\eqref{b:length}. Rounding costs~$O(L)$ and prescribed end connections cost~$O(h)$ by~\eqref{b:pres}. Polynomial counts are absorbed.

Call~$x$ good if both tests pass and~$\PP(\mathcal D_x\mid\text{weights outside the internal edges of }B_x)\ge0.99$. This is local and~\eqref{d:rare} still bounds failure by Markov's inequality, with adjusted constants.

\begin{lemma}\label{d:find}
For~$R\ge100\ell$ the probability that~$B(p,2R)$ contains a path of diameter at least~$R/2$ on which no vertex is good is at most
\begin{equation}\label{d:avoid}
64:d Sly~\cite{BSS,BSS2} proved concentration at the scale~$\sqrt{\Var[T]}$ and a power impro
70:Sections~\ref{contacts}--\ref{q:natural} identify the fl
75:ete near an optimal path. We call such places contacts. Sections~\ref{contacts}--\ref{re
75:delay. The proof makes a fast crossing near a contact. If competition persists far beyon
83:We use this argument twice. The first contact estimate (Theorem~\ref{c:main}) gi
83:ef{s:orient}--\ref{f:flat}. This improves the contact estimate itself (Proposition~\ref{

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:55:06</summary>

````text
<current_time_reminder>It is 2026-12-13 13:55:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:55:36*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await L('layers',[[S`Divide reduced costs by~$Q_r$ in`,S`In these coordinates divide reduced costs by~$Q_r$. For~$B\ge2$ write~$C_B^*=C_B(1+Z_r)^{C_B}$ and set~$\alpha=\rho/2$.`],[S`Fix~$B\ge2$ and take~$L`,S`For~$L\le r\le N_*/(2B)$ the following hold in~$[-B,B]^2$ at scale~$r$.`],[S`\item All minimum costs between cuts`,S`\item Minimum costs between cuts at time separation at least~$1/B$ are bounded in absolute value by~$C_B^*$. Moving one endpoint transversely by at most~$v\le1$ within the square changes the minimum by at most~$C_B^*(v+L/r)^\alpha$.`],[S`\item Every walk with endpoints`,S`\item For walks with endpoints in the square and cost at most~$B$, all heights and subwalk costs are bounded in absolute value by~$C_B^*$. Visits within time~$v\le1$ of each other differ in height by at most~$C_B^*(v+L/r)^\alpha$.`],[S`Fix~$A_0>0$. With overwhelming probability`,S`Fix~$A_0>0$. With overwhelming probability the following holds for all such intervals, starting heights in~$[-n^3,n^3]$ and~$L\le s_0\le N$. On a walk of slack at most~$(\log n)^{A_0}Q'_{s_0}$ every portion~$\pi$ between cuts at time distance~$s\ge s_0$, with displacement~$w$, satisfies`],[S`For~$s_0=L$ all visits`,S`For~$s_0=L$ each layer stays within transverse distance~$\mathcal L_n W_L'$ of the line of slope~$t'$ from its starting site. For lengths at most~$n$ these bounds also hold in unprimed units.`],[S`We now remove the logarithms`,S`We remove the logarithms near a specified visit. Fix~$B\ge2$ and~$Z,R,A_0$. Take~$r$ in~\eqref{l:radii}, $0<\upsilon<\lambda_1/2$ and~$s_*=r n^\upsilon$.`],[S`Take~$r$ in~\eqref{l:radii}, $0<\upsilon`,S`Suppose~$Z_r\le Z$ at~$o$. An ordinary walk with slack at most~$B Q_r$ for its endpoints visits a cut at~$o'$ with~$|u(o')|\le1$, $|y(o')|\le R$. On either side where it extends at least~$2s_*$ from~$o'$, assume its transverse displacement from~$o'$ at cut distances~$s\in[s_*,2s_*]$ is at most~$(\log n)^{A_0}W_s$.`],[S`On each such side up to`,S`On each such side up to distance~$B r$ the scaled heights and subwalk costs are bounded in absolute value by~$C$. The motion over scaled times at most~$v\le1$ is bounded by`],[S`Here~$B\ge2$, $Z,R,A_0$`,S`For large~$n$ the constant depends only on~$B,Z,R$ and the law.`]])
await L('approach',[[S`As the lag and layer`,S`As the lag and layer in~\eqref{i:X} vary, we count places where \emph{some} nearly optimal pair can approach. A local change forces all such pairs to meet in a short strip while keeping the disjoint prefixes of one pair. This leaves only boundedly many possible strips.`],[S`Given~$M_0\ge1$, $\xi>0$, there are a band`,S`Given~$M_0\ge1$ and~$\xi>0$, one can choose such a band and change, a constant~$H_{\max}$ and a deterministic~$h\in[2M_0 Q_r,H_{\max} Q_r]$ as follows. On inputs in an event~$G_z^*$ tested in~$\mathcal N_1$ of probability at least~$1-\xi$, the new field satisfies the following with conditional probability at least~$1/2$.`],[S`\item Any segment in~$\mathcal N_1$ between`,S`\item In~$\mathcal N_1$ a segment joining~$\mathcal N_0$ to~$|P_z|\ge3W_r-2$ in either order has reduced cost at least~$4H_{\max} Q_r$.`],[S`Apply Lemma~\ref{e:make} with`,S`Apply Lemma~\ref{e:make} with~$M_0=100 C_0$. Let~$F_z(C_0)$ require both of the following.`]])
await L('marks',[[S`With overwhelming probability every fixed option`,S`With overwhelming probability each fixed option minimum differs from~$M_J$ by at most~$\mathcal L_n Q_L$ and at every lag`],[S`For fixed~$B_1$ every optional walk`,S`For fixed~$B_1$, optional walks of value at most~$M_J+(\log n)^{B_1}Q_L$ have heights in~$[-n^2,n^2]$ and transverse motion at most~$\mathcal L_n W_L$ in layer~$i$. Replacing this layer and removing the displacement gives ordinary walks of slack at most~$\mathcal L_n Q_L$, preserving heights before any displacement at~$i$ and after any displacement at~$i+1$.`]])
await eval(load('b'))("rg -n 'eta_0|le.*R_0|\\bQ\\x27' src/marks.tex | head -6; python3 tests/textlint.py |grep -E '^(bad|cont|comma)' | head; tail -12 out/planar-build.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:




152:Fix~$R_0,D_0,\eta_0$ as in Section~\ref{o:sec} and any~$\omega_0>0$. There exist~$\sigma,c_5>0$ such that up to mass~$C n^{-c_5}$ the following hold at locations of positive mass.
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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:55:36</summary>

````text
<current_time_reminder>It is 2026-12-13 13:55:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:55:52*

````text
exec
let M=eval(load('multiEdit')),S=String.raw
await M('layers',[[S`each layer stays within transverse distance`,S`the walk in each layer stays within transverse distance`],[S`On either side where it extends at least~$2s_*$ from~$o'$, assume its transverse displacement from~$o'$ at cut distances~$s\in[s_*,2s_*]$ is at most~$(\log n)^{A_0}W_s$.`,S`Consider either side of~$o'$ on which the walk extends at least~$2s_*$ and its transverse displacement from~$o'$ at cut distances~$s\in[s_*,2s_*]$ is at most~$(\log n)^{A_0}W_s$.`]])
await M('separate',[[S`To impose~$\mathcal L_z(\sqrt S)$, by~\eqref{s:contact} we may use the allowance~$H_z$ equal to three plus the sum of weights incident to~$z$.`,S`To impose~$\mathcal L_z(\sqrt S)$ use~\eqref{s:contact} with allowance~$H_z$ equal to three plus the sum of weights incident to~$z$.`]])
await M('channels',[[S`We seek a change of weights, confined to a specified union of boxes in the common region, with the following conclusions simultaneously in the given environments.`,S`We seek a change in a union of boxes in the common region such that the following hold in all the environments.`],[S`We give one measurable event ensuring success for all data.`,S`One measurable event will ensure success for all data.`]])
await M('exchange',[[S`Average the right side and use~\eqref{x:none} and~\eqref{x:measure}. This proves~\eqref{i:exchange}, hence~\eqref{R} with the coefficient in~\eqref{i:coefficient} by the calculation in Section~\ref{i:goal}.`,S`Averaging the right side and applying~\eqref{x:none} and~\eqref{x:measure} proves~\eqref{i:exchange}. Section~\ref{i:goal} gives~\eqref{R} with coefficient~\eqref{i:coefficient}.`]])
await eval(load('reviewbuild'))(250)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:






57550
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:55:52</summary>

````text
<current_time_reminder>It is 2026-12-13 13:55:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:55:52</summary>

````text
<command_sessions>running 57550</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:55:58*

````text
exec
text(await tools.write_stdin({session_id:57550,chars:"",yield_time_ms:3000}));await eval(load("b"))("grep -E 'Warning:|Overfull|^!|Underfull' out/planar.log|head -18; sed -n '25,58p' tests/pdfcheck.py; tail -7 out/planar.tex; grep -onE '(\\$H_[sl]\\b|H_s\\(|H_l\\(|K_i\\b|\\$|\\bP_0\\b|\\$\\\\zeta\\$)' src/layers.tex|grep -v '\\$$'|head; wc -l src/*.tex | tail -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"3a3df2","wall_time_seconds":0.00000532,"exit_code":0,"original_token_count":329,"output":"planar words 47462 lines 5335 labels 600\nOutput written on planar.pdf (120 pages, 1120119 bytes).\nPages:           120\nFile size:       1120119 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords have\n60:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n111:\\newlabel{fig:arms}{{2}{11}{The graph after cont\n180:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n220:\\newlabel{fig:tilt}{{3}{25}{Extension in the ori\n299:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n333:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n523:\\newlabel{fig:pairs}{{6}{69}{A pair charged by b\n548:\\newlabel{fig:layers}{{7}{72}{The experiment in \n589:\\newlabel{j:dyadic}{{23.14}{78}{Comparison on su\n590:\\newlabel{j:log}{{23.15}{78}{Comparison on succe\n591:\\newlabel{main:shape}{{23.16}{78}{Comparison on \n607:\\newlabel{fig:jump}{{8}{80}{The same piece in th\n688:\\newlabel{fig:forcing}{{9}{92}{A pair witnessing\n708:\\newlabel{fig:offset}{{10}{95}{Three radii in~\\e\n771:\\newlabel{fig:target}{{11}{106}{Controlling the \n797:\\newlabel{fig:four}{{12}{111}{The crossings for \n817:\\newlabel{fig:splice}{{13}{114}{Splicing at a co\n841:\\newlabel{fig:nested}{{14}{118}{Two radii, with \n"}
   a['bad']+=1
   bad.append((i,d))
text=subprocess.run(['pdftotext','-layout',path,'-'],capture_output=True,check=True).stdout.decode()
pages=text.split('\f')[:n]
print(path,n,'pages,',len(dests),'named destinations,',a)
print('23 em or fewer chars on last line of a page',[(i,t.strip().split('\n')[-1].strip()) for i,t in enumerate(pages,1) if t.strip() and len(t.strip().split('\n')[-1].strip())<24][:20])
print('Possible artifacts',[(i,m[0]) for i,t in enumerate(pages,1) for m in re.finditer(r'\?\?|[Cc]hecking|[Dd]raft|\bTODO\b|[Pp]roposed proof|�',t)][:12])
print('p2 links to sections',sorted(set(x for d,x in toc if d.startswith('section'))))
print('short pages',[(i,len(t.splitlines())) for i,t in enumerate(pages,1) if len(t.splitlines())<28])
print('bad links',bad[:20])
assert not bad and n==len(pages)

\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J.\ Appl.\ Probab.\ \textbf{22} (1985), 556--569.

\bibitem{zhang} Y.~Zhang, \emph{Shape fluctuations are different in different directions}, Ann.\ Probab.\ \textbf{36} (2008), 331--362, \href{https://arxiv.org/abs/math/0512537}{arXiv:math/0512537}.
\end{thebibliography}

\end{document}
  7355 total

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:55:58</summary>

````text
<current_time_reminder>It is 2026-12-13 13:55:58 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:55:58</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:56:08*

````text
exec
await eval(load("b"))("rg -n 'clearpage|newpage|enlarge|pagebreak|Needspace|\\\\vspace|\\\\linespread|vfill' out/planar.tex|head -33; sed -n '1,56p' assemble.py; pdftotext -layout -f 119 -l 119 out/planar.pdf -|tail -11; rg -n 'At~.x=0. the|\\. .*gap\\b|~.\\\\zeta_\\*' out/planar.tex|cut -c1-90; sed -n '280,307p' src/match.tex|tail -9; ls -1 out |head -40")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

83:  \par\Needspace{8\baselineskip}\addvspace{2.2ex}%
86:  \vspace{.5ex}\hrule height .35pt\nobreak
142:\clearpage
145:\clearpage
492:Within distance~$C_4 r$ of either singleton start or end of~$I$ use~\eqref{c:band} directly, giving~$C\epsilon r^3$. Elsewhere fix the lag. Suppose one filling realizes the event on the left. With conditional probability at least~$1/2$ a fresh filling connects all pairs in the enlarged square at cost~$\le C_5 r$, by~\eqref{b:pres}. We claim that every such filling gives~$E_x(Cr,c)$.
498:Thus whenever the conditional probability on the left is positive it is at most~$\epsilon$ and the enlarged contact has conditional probability at least~$1/2$. Average and sum.
904:Until the end of Section~\ref{u:pen} we work along these records. In particular~$Q$ in this argument is the enlarged scale in~\eqref{u:Z}, which can be much greater than~$R(n,t)$.
1354:Test lower bounds locally by~\eqref{b:tail}, excluding cheap paths to the enlarged boundary by~\eqref{b:length}. Use~\eqref{b:pres} for prescribed connections. For upper bounds move endpoints inward by at most~$2\delta r+2$ to distance at least~$\delta r$ from the faces. Cut the chord into~$O(1/\delta)$ steps of length at most~$c_2\delta r$ and round. By Proposition~\ref{b:ordinary} and~\eqref{b:length}, for small~$c_2$ paths in the enlarged square and strip with errors at most~$\delta^2 r$ exist except with probability as in~\eqref{s:fail}, including polynomial union bounds. Add short connections and~$O(1/\delta)$ for rounding. In the plane the two-sided test holds without the width restriction.
2047:Use fixed large~$m$ in the outward comparison, allowing both new starts in~$[-n-m,n+m]$ with unchanged offers. In the ordinary field this enlargement changes expected minima by less than any inverse power, uniformly for~$|c|\le 3\delta Q$, $0<\delta\le1$. Indeed on unit cells of indices~$i_1,i_2$ a reduced lower bound including lag is
2096:If some fixed~$x$ is hit with probability~$p_0>0$, enlarge~$Y$ to~$Y+[-1,1]$. By translation invariance any sequence of distinct points tending to~$x$ then has hitting probabilities at least~$p_0$ eventually. Pairwise independence by Lemma~\ref{n:ind} and a second moment bound give hits arbitrarily close almost surely. Closedness forces a hit at~$x$ almost surely for the enlarged interval, a contradiction.
2319:Unless otherwise specified,~$|t|\le1$. Constants may depend on the slope interval when it is enlarged. With~$P(v)=v_2-tv_1$, write
2393:For sufficiently large~$r$, this gives~\eqref{d:ratio} with exponents~$(\alpha_--1)/(2p_0-1)$ and~$(\alpha_+-1)/(2p_1-1)$. Use~\eqref{w:growth} also for the stated lower exponent and enlarge constants for bounded smaller lengths.
2527:Indeed on the enlarged slope interval~$|e_t'|$ is bounded by~$C_{C_0}\dd_t(B u_s)/(B u_s)$, by the secant estimate just used and~\eqref{d:both}--\eqref{d:power}.
4278:Take~$D$ larger than ten times both transverse constants
… [5615 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:56:08</summary>

````text
<current_time_reminder>It is 2026-12-13 13:56:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:56:15*

````text
exec
await eval(load('b'))("rg -n -o '.{0,26}(p_[01]|b_l(?![[:alpha:]])|\\\\zeta(?!_)|T_0|(?<!\\w)K_i|H_([ls][^a-z]|\\{s[+_\\}]))).{0,22}' -P $(sed -n '21,33{s@^@src/@;s@$@.tex@;p}' layout); cat edit/notation.py|head -159",3310)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

rg: PCRE2: error compiling pattern at offset 97: unmatched closing parenthesis
# Work on the exact frozen source spans. Leave all snapshots and canonical files untouched.
from pathlib import Path
import collections,json,hashlib,re,sys
freeze=Path("freeze/v1")
man=(freeze/'planar.tex').read_bytes()
assert hashlib.sha256(man).hexdigest()=='25809666e4ecd82503370d23c3647f77abba34bf46365f1dd12e6b0ef9e2ee26'
L=['']+man.decode().splitlines()
a=json.loads(Path('edit/author.json').read_text())
D=json.loads((freeze/'planar.json').read_text())
D['00']=[1,97,'']
scope=Path('edit/preview')
scope.mkdir(exist_ok=True)
def patch(k,before,after):
 assert before in L[k],(k,before,L[k])
 L[k]=L[k].replace(before,after)
def put(k,j,s):
 L[k]=s.strip()
 for i in range(k+1,j+1): L[i]=None
def sub(k,j,pat,s,require=True):
 n=0
 for i in range(k,j+1):
  if L[i] is None:continue
  L[i],m=re.subn(pat,s if callable(s) else lambda g:s,L[i])
  n+=m
 if require:assert n>0,(k,j,pat,s)
 return n
def rep(k,j,before,after,require=True):
 return sub(k,j,re.escape(before),after,require)
def here(k,before,after):patch(k,before,after)
def pair(k,j,*pairs):
 for u,v in pairs:rep(k,j,u,v)
# First apply scoped author preferences, preserving the original anchors.
for old,new in a['variance']+a['shape']:
 old=old.rstrip('\n')
 first=old.split('\n')[0]
 hit=[i for i,l in enumerate(L) if l and first in l]
 assert len(hit)==1,(first,hit)
 i=hit[0];j=i+old.count('\n')
 if i!=j:
  for k,(b,f) in enumerate(zip(old.split('\n'),new.split('\n'))):
   if len(new.split('\n'))!=len(old.split('\n')):break
   patch(i+k,b,f)
  if len(new.split('\n'))!=len(old.split('\n')):put(i,j,'\n'.join(L[i:j+1]).replace(old,new))
 else:patch(i,old,new)
put(*D['front'][:2],a['front'])
put(*D['intro'][:2],a['intro'])
patch(154,'Consider three destinations','Put~$g(t)=\\mu(1,t)$ for~$t\\in\\R$. Consider three destinations')
patch(2224,"yielding the standard deviation lower bound",r"giving the lower bound on the variance in~\eqref{w:eqv}")
for i in range(1,97):
 if re.match(r'^\\(?:newcommand|DeclareMathOperator)\{\\(?:N|eps|osc|Ent|vol|sgn)\}',L[i]) or i==81: L[i]=None
patch(70 if r'\mv' in (L[70] or '') else 69,r'\mu_{\mathrm v}',r'\mu_\perp')
patch(71,r'\newcommand{\dd}',r'''\newcommand{\nearest}[1]{\lfloor #1\rceil}
\newcommand{\Rbar}{\overline R}
\newcommand{\dd}''')
patch(772,r'$z_n=(n,[nt])$ and~$T_{n,t}=T(0,z_n)$',r'and~$T_{n,t}=T(0,(n,[nt]))$')
for v in ['v','nt','hn','an',r'(1+2\tau)n','n|t|','st','Nt']:
 rep(772,3333,'['+v+']',r'\nearest{'+v+'}')
# Upper scale and slope
for k,j in [(758,1277),(1627,2234)]:
 sub(k,j,r'B(?=\(|_|\$|/R)',r'\Rbar')
pair(1808,2234,(r'\ell_*',r'\widetilde\ell'),('p_*',r'\widetilde p'))
pair(2128,2234,('Q_L',r'Q^{(L)}'),('w_L',r'w^{(L)}'),('p_L',r'\widetilde p^{(L)}'),(r'\ell_L',r'\widetilde\ell^{(L)}'))
# The dual is concave, with the original sign.
for k,j in [(229,229),(2506,2596),(2976,3530),(4305,4314)]:
 sub(k,j,r"h(?=\((p|q)|'+)"
… [6100 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:56:15</summary>

````text
<current_time_reminder>It is 2026-12-13 13:56:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:56:24*

````text
exec
await eval(load("b"))("rg -n -o -P '.{0,26}(?:p_[01]|b_l(?![[:alpha:]])|\\\\zeta(?!_)|T_0|(?<!\\w)K_i|H_[ls][^a-z]|H_\\{s[+_\\}]).{0,22}' $(sed -n '20,33{s@^@src/@;s@$@.tex@;p}' layout); sed -n '159,259p' edit/notation.py; sed -n '72,88p' src/doubling.tex; rg -n -o '.{0,19}(Q_\\{?[lL]|p_L|C_i|mathcal [HL]_n).{0,11}' src/{natural,identity,marks}.tex | head -29")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/doubling.tex:86:exponents~$(\alpha_--1)/(2p_0-1)$ and~$(\alpha_+-1)
src/doubling.tex:86:/(2p_1-1)$. Use~\eqref{w:gro
src/layers.tex:74:e transverse increments, $T_0=\sum_i |w_i|/W_l$ and
src/layers.tex:74: by~$W_s$ is at most~$H+2 T_0$, since~$l\le2s$. Als
src/layers.tex:80: C (Z_r+\log(H+T_0))^C V^{1/3} Q_l\,.
src/layers.tex:82:ounding powers of~$\log(2+T_0)$ by~$C(1+\sqrt{T_0})
src/layers.tex:84: \theta T_0 Q_l+C_\theta(Z_r+\log
src/layers.tex:87:erms sum to at least~$c_2 T_0 Q_l$, absorbing the f
src/layers.tex:90: \sum_i K(b_i,w_i)\ge c_3 T_0 Q_l-C Q_l\,.
src/layers.tex:92:d bound to absorb~$\theta T_0 Q_l$, starting with r
src/layers.tex:94: use~$H+2$ in place of~$H+T_0$ and concatenate.
src/exchange.tex:137:nges are inside~$\mathcal H_s$ by~$2^{1-B}\le h$ and
src/exchange.tex:161:t (-3.19,1.42) {$\mathcal H_s$};
src/exchange.tex:168:H_r$ and inside~$\mathcal H_s$. For an earlier decis
rep(5085,5086,'hs',r'h\,s')
# Names used across statements, proofs and diagrams.
rep(814,827,'D',r'\delta')
rep(1098,1100,'Z_n',"J_n'")
rep(2464,2488,'H_s','H^{(s)}')
pair(2643,2712,('s_0','L_0'),('s_j','L_j'),('s_m','L_m'))
pair(2712,2740,('z_0','x_0'),('z_j','x_j'),('z_{j-1}','x_{j-1}'))
sub(3265,3278,r'(?<![A-Za-z\\])U(?![A-Za-z])','Y^*')
rep(3273,3276,'V_0',r'\widetilde V')
pair(3286,3318,(r'A(p,\lambda)',r'a_\lambda(p)'),(r'A(p,r\lambda)',r'a_{r\lambda}(p)'),('A_0','a_0'),('$A$',r'$a_\lambda$'))
put(4454,4455,r's=\alpha r/K\,,\qquad w=W_s\,.')
sub(4459,4621,r'(?<![A-Za-z\\])([QW])(?![A-Za-z_])',lambda g:g[1]+'_r')
pair(4525,4553,(r't_j^{(l)}',r'\theta_j^{(l)}'),(r't_{j-1}^{(l)}',r'\theta_{j-1}^{(l)}'))
pair(4565,4574,('c_j',"a_j'"),('c_J',"a_J'"))
rep(4879,4880,'D _','D_')
# Expected values and second moments.
def expect(k,j,x,bracket='',pre=''):
 lhs=r'\E'+pre+(' ' if x[:1].isalpha() else '')+x
 if x==' (X_s)_+':x=x[1:]
 rhs=r'\E'+pre+bracket+'['+x+bracket+']'
 rep(k,j,lhs,rhs)
for k,j,x in [
(221,3027,r'\min(U_A,U_B+c)'),(3027,3027,r'\min(U_A^d,U_B+c)'),
(224,224,r'\phi((U_A-U_B)/Q)'),(248,248,'T(0,z)'),(248,248,r'\tau_e'),
(261,264,'Z'),(266,266,'Y'),(266,266,r'e^{\pm\lambda Y}'),(266,266,r'e^{\pm\lambda(Y-\E[Y])}'),
(343,343,r"\min(u_1',u_2+c)"),(343,343,r"\min(u_1,u_2+c)"),
(1188,1188,'Y_k'),(1402,1986,'L_m(c)'),(1588,1588,'D_n(0,y)'),
(1612,1612,r'K(\widehat F_{i-m}(a-m),\widehat F_0(a))'),(1612,1612,r'K(\widehat F_i(a),\widehat F_0(a))'),
(1673,1673,'|X|'),(1675,1675,'X_+'),(1675,1675,'X'),(2026,2028,'N_k'),
(2101,2101,r'\mathcal A_1(x,x+v+\sigma r)'),(2208,2208,'X^2'),(2224,2224,'T_{N,t}'),
(2271,2414,'X_s'),(2271,2271,' (X_s)_+'),(2403,2403,'|X_s|^l'),
(2628,2628,r'Z_\eta'),(2628,2628,'Z_0'),(3037,3543,r'\phi(\Delta/Q)'),
(3050,3050,r'\Delta_d^2'),(3050,3050,r'\Delta^2'),
(3117,3124,r'\varrho(\Delta)'),(3122,3122,r'\varrho(\,\cdot-\Delta)'),
(3182,3182,'F_{s,q}(0)'),(3194,3194,'V_N^*'),(3236,3236,'F_{n,p}(0)'),
(3265,3265,'Y^*'),(3528,3528,r'\Lambda_o'),(3541,3541,r'\bar X_{\bar o}'),
(3659,3659
… [6633 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:56:24</summary>

````text
<current_time_reminder>It is 2026-12-13 13:56:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:56:31*

````text
exec
await eval(load('b'))("rg -n -o '.{0,14}(?:\\\\beta_[01]|\\\\alpha_[+-]|[^a-zA-Z]b_1\\b|\\bh\\([pq]\\)|\\bH_[ls]|\\bD_[0i]\\b|\\bC_[0i]\\b).{0,20}' src/{doubling,profiles,crossings,stability,response,smoothing}.tex|head -55; sed -n '57,74p' src/road.tex; sed -n '78,100p' src/basic.tex; cat notes/v1read.md|head -5")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/smoothing.tex:37:~$c D\min\{D^{\alpha_--1},Q\}$. This follo
src/smoothing.tex:138:idetilde V\le C_0\,,\qquad
src/smoothing.tex:139:lde V(Y_-)\ge-C_0\,,
src/response.tex:31:t. For fixed~$C_0$ an exit at vertica
src/profiles.tex:19: c B^{\alpha_-}Q_s\le E_s(B)&\le C
src/profiles.tex:19: B^{\alpha_+}Q_s\qquad(Bu_s\le u
src/profiles.tex:20:C(1+|y|/W_s)^{\alpha_+}Q_s\qquad(y\in\R)\,
src/profiles.tex:22:s\le C u_s^{1-\alpha_+}$ by~\eqref{d:power
src/profiles.tex:22:e5s$, $|y|\le C_0 B W_s$ with~$B u_s$
src/profiles.tex:22:depending on~$C_0$. Changing~$l,y$ by
src/profiles.tex:24: C_{C_0}a E_s(B)\,.
src/profiles.tex:26:ounded by~$C_{C_0}\dd_t(B u_s)/(B u_s
src/profiles.tex:28:site faces, $l=b_1-a_1\ge2$.
src/profiles.tex:60::power} with~$\alpha_->1$ to bound this by
src/profiles.tex:105: are at most~$C_0 N+v$ outside probab
src/profiles.tex:162:e line for~$B=C_0 v$, outside probabi
src/stability.tex:55:eta>0$ with~$2\beta_1\le1-\eta$ in~\eqref
src/stability.tex:78: s\ge C_0 m\,,\qquad 1\le R\l
src/stability.tex:111:$. Then~$n\ge C_0 m$ and~$\epsilon\le
src/stability.tex:131:rge for~$s\ge C_0 m$ and~$\lambda Q\l
src/stability.tex:218:ed parameter~$D_0$ at length~$l_j$ ab
src/stability.tex:225:ef{a:ind} at~$D_0$, $\lambda=C_5 m^{\
src/doubling.tex:7:For~$1<|t|\le C_0$, reflect and inter
src/doubling.tex:44:hin distance~$C_0 k$ are at least the
src/doubling.tex:44:r each fixed~$C_0$. Thus~$\E[X_s]\ge\
src/doubling.tex:71:There are~$1<\alpha_-\le \alpha_+<\infty$
src/doubling.tex:71:, $0<\beta_0\le\beta_1<1/2$ and~
src/doubling.tex:74: c(v/u)^{\alpha_-}\le \dd_t(v)/\dd_t(
src/doubling.tex:74:)&\le C(v/u)^{\alpha_+}\qquad (0<u\le v\le
src/doubling.tex:75: c(s/r)^{\beta_0}\le Q_s/Q_r&\le C(s
src/doubling.tex:75:/r)^{\beta_1}\qquad(1\le r\le s)
src/doubling.tex:77:One can take~$\beta_0\ge1/10$.
src/doubling.tex:86:h exponents~$(\alpha_--1)/(2p_0-1)$ and~$(
src/doubling.tex:86:\alpha_+-1)/(2p_1-1)$. Use~\
src/doubling.tex:107: least~$c|x|^{\alpha_-}$ by~\eqref{d:both}
src/doubling.tex:112:t least~$c D^{\alpha_-}$ if~$|x|\ge D$. Fo
src/doubling.tex:188:s^2}\le C k^{2\beta_1}\,.
src/doubling.tex:190:e~$k$ since~$2\beta_1<1$.
\end{equation*}
Thus if~$\dd_t(u)$ is of order~$u^p$ near zero, the variance has exponent~$2(p-1)/(2p-1)$. For~$p=2$ this gives~$2/3$. The second main step is to prove quadratic behavior at \emph{every} slope. We return to the same strip experiment and measure the effect of separating two groups of starts to leading order.

\paragraph{Scope.}
The atom condition matters even for bounded, strictly positive weights. Let~$\nu$ give probability~$p\in(\vec p_c,1)$ to one and~$1-p$ to two. The limit shape then has a flat edge, and the variance in the diagonal direction stays bounded (see Zhang~\cite[(1.11)]{zhang}). Under~\eqref{U}, an atom at a positive minimum can still have mass greater than~$1/2$. In particular the proof must allow arbitrarily long paths made entirely of minimum-weight edges. W
… [4506 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:56:31</summary>

````text
<current_time_reminder>It is 2026-12-13 13:56:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:56:40*

````text
exec
await eval(load("b"))("rg -n -o '.{0,26}\\\\beta_[01].{0,22}' out/planar.tex; sed -n '29,54p' src/basic.tex; sed -n '25,45p' src/contact.tex; head -25 src/negative.tex|head -14; sed -n '88,96p' src/separate.tex; grep -onE '.{0,26}((\\W|[0-9])e\\^\\{|\\be\\^[a-zA-Z]|\\\\Var\\b[^[]).{0,15}' out/planar.tex|head -20")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2378:-\le \alpha_+<\infty$, $0<\beta_0\le\beta_1<1/2$ and~$u
2382: c(s/r)^{\beta_0}\le Q_s/Q_r&\le C(s/r
2382:)^{\beta_1}\qquad(1\le r\le s)\,
2384:One can take~$\beta_0\ge1/10$.
2495:[X_{ks}]}{Q_s^2}\le C k^{2\beta_1}\,.
2497:ble for large~$k$ since~$2\beta_1<1$.
2882:Choose~$\eta>0$ with~$2\beta_1\le1-\eta$ in~\eqref{d
 \le C n\lambda^2\E[Z]
\end{align*}
for~$|\lambda|\le b/2$. Indeed an increase requires~$e$ on the old minimizer~$\pi$ and is bounded by the independent~$\tau'_e$. Integrating the derivative of~$\lambda^{-1}\log\E[\exp(\pm\lambda Y)]$ from zero gives~$\log\E[\exp(\pm\lambda(Y-\E[Y]))]\le C n\lambda^2$. This gives~\eqref{b:tail} for~$Y$. By~\eqref{b:length} and~\eqref{b:pres} the restriction changes the answer with exponentially small probability for large~$C_0$, hence changes the mean exponentially little by Cauchy--Schwarz. This suffices for~$u\le c_1 n$, and a prescribed path suffices above that range.

For the mean use the planar fact that every continuous curve~$\eta$ from~$0$ to~$2z$ has a chord of displacement~$z$. Indeed~$\eta(t)-\eta(s)-z$ on the boundary of~$0\le s\le t\le1$ traces an arc from~$-z$ to~$z$, its negative and a point. If nonvanishing it winds an odd number of times, so it must vanish inside. This is the planar case of the chord partition argument based on the Hobby--Rice theorem~\cite{HR}.

An interpolated geodesic to~$2z$ stays in a ball of radius~$C n$, and every pair in the ball costs at least its mean minus~$C\sqrt{n\log(2+n)}$, outside probability~$O(n^{-4})$. Cut at vertices nearest in path order to the ends of the chord. The middle displacement and the sum of the two others are both~$z+O(1)$. By subadditivity the three means sum to at least~$2a(z)-C$. Thus~$a(2z)\ge2a(z)-C\sqrt{n\log(2+n)}$. Iteration gives~\eqref{b:mean}.
\end{proof}

\subsection{Heavy edges}\label{b:heavysec}

Call an edge heavy if~$\tau_e\ge v_*$, choosing~$v_*>\Tmin$ with positive upper tail. Add one to each heavy weight, obtaining~$T^+,\mu^+$.

\begin{lemma}\label{b:strict}
For every~$v\in\R^2$,
\begin{equation}\label{b:strictest}
 \mu^+(v)-\mu(v)\ge c|v|\,,\qquad \mu(v)-\Tmin |v|_1\ge c|v|\,.
\end{equation}
Any walk~$\pi$ from~$x$ to~$y$ has at least~$T^+(x,y)-T(\pi)$ heavy traversals.
\end{lemma}

\begin{proof}
The assertion about a walk follows by testing it in the increased weights. For the norm comparison apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\cite[Definition~1.2]{J} with normals~$\pm e_1$. With probability at least~$1-C\exp(-c|z|)$ every new geodesic to~$z$ uses at least~$c|z|$ such bonds. Testing it in the old field gives the first comparison on passing to the limit. The second follows since an old geodesic pays at least~$\Tmin |z|_1+(v_*-\Tmin)(T^+(0,z)-T(0,z))$.
\end{proof}

\subsection{Product inequ
… [3121 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:56:40</summary>

````text
<current_time_reminder>It is 2026-12-13 13:56:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:56:51*

````text
exec
let M=eval(load('multiEdit')),S=String.raw
await M('doubling',[[S`with exponents~$(\alpha_--1)/(2p_0-1)$ and~$(\alpha_+-1)/(2p_1-1)$.`,S`with exponents~$(\alpha_\pm-1)/(2\alpha_\pm-1)$.`],[S`\beta_0`,S`\beta_-`,3],[S`\beta_1`,S`\beta_+`,4]])
await M('stability',[[S`\beta_1`,S`\beta_+`]])
await eval(load('b'))("rg -n 'hm|^ *(\\\\begin\\{figure|\\\\centering|\\\\begin\\{proof|\\\\begin\\{(remark|proposition|lemma)\\})' src/{channels,marks}.tex |head -20; sed -n '79,87p' src/flatness.tex; sed -n '95,99p' src/00.tex; rg -n 'preprint|pinned|Draft|unproved|untested' out/planar.tex | cut -c1-124; head -7 src/road.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



src/marks.tex:16:\begin{lemma}\label{m:optional}
src/marks.tex:24:\begin{proof}
src/marks.tex:36:\begin{lemma}\label{m:strict}
src/marks.tex:48:\begin{proof}
src/marks.tex:87:\begin{proof}
src/marks.tex:88:Proposition~\ref{l:whole} with~$s_0=N$ gives cost and terminal displacement bounds in primed units up to polylogarithmic factors, since slack for the given start is no greater. Split at any visit and use~\eqref{l:lin} for the same position bound there. Apply Lemma~\ref{o:cylinder} with~$D=\infty$, $H=n^{h_\vartheta}$ and~$\Gamma_0 h_\vartheta<\min(\vartheta,1/20)$, since~$N/L\ge n^{1/20}$.
src/marks.tex:137:\begin{proof}[Proof of~\eqref{i:sumX}]
src/marks.tex:151:\begin{proposition}\label{m:good}
src/marks.tex:163:\begin{proof}
src/channels.tex:30:\begin{proposition}\label{v:main}
src/channels.tex:91:\begin{lemma}\label{v:diff}
src/channels.tex:98:\begin{proof}
src/channels.tex:117:\begin{figure}[tb]
src/channels.tex:118:\centering
src/channels.tex:167:\begin{lemma}\label{v:switch}
src/channels.tex:174:\begin{proof}
src/channels.tex:182:\begin{proof}[Proof of Proposition~\ref{v:main}]
 \fill[window!45] (0,-1.65) rectangle (9.5,1.65);
 \fill[window] (0,-.52) rectangle (9.5,.52);
 \fill[upperline!16] (1.55,-1.65) rectangle (2.25,1.65);
 \fill[upperline!16] (7.25,-1.65) rectangle (7.95,1.65);
 \foreach \y/\h in {1.65/{q+\exp(L-l)},.52/{q+\exp(-l)},0/q,-.52/{q-\exp(-l)},-1.65/{q-\exp(L-l)}}{
  \draw[thin,guide] (0,\y)--(9.5,\y);
  \node[left=3pt] at (0,\y) {$\h$};}
 \draw[pathA] (1.12,-2.14) .. controls (1.34,-1.94) and (1.45,-1.8) .. (1.55,-1.65)
  .. controls (1.85,-1.20) and (1.95,-.75) .. (2.25,-.52)
\DeclareMathOperator{\clip}{clip}
\DeclareMathOperator{\epi}{epi}
\date{}
\begin{document}
\markboth{Fluctuations and curvature in planar first-passage percolation}{}
2178:Fix a small~$r>0$ and set~$v_0=v+4\sigma r$. Choose a positive rational~$\tau<1/4$ sufficiently small depending on~$r$,
3173:\begin{equation}\label{h:pinned}
3709:For~$v\le n$ use~\eqref{h:pinned}, unchanged at fixed multiples of~$N_*$ with error~$O(n^{1/12})=o(Q_L)$. For~$v>n$ pre
3970:Use~\eqref{g:trial} and~\eqref{h:pinned} with error~$o(Q_l)$. For the range split at an extreme visit and use~\eqref{l:
5302:\bibitem{AB} S.~Armstrong and A.~Bou-Rabee, \emph{Curvature and variance in lattice first-passage percolation}, \href{h
5306:\bibitem{ABG} S.~Armstrong and A.~Bou-Rabee, \emph{Geodesics and the limit shape in planar first-passage percolation}, 
\clearpage
\thispagestyle{plain}
\tableofcontents
\clearpage
\markboth{1\enspace Introduction}{}

\subsection{The shape and the size of the fluctuations}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:56:51</summary>

````text
<current_time_reminder>It is 2026-12-13 13:56:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:57:01*

````text
exec
await eval(load('bv'))([1,2],670,'planar');await eval(load('figv'))("planar",92,65,283,1.36,'out')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:57:01</summary>

````text
<current_time_reminder>It is 2026-12-13 13:57:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:57:10*

````text
exec
await eval(load('b'))("rg -n '^(#|\\*)' audit/opus-v1-report.md|head -48; cat STYLE.md|head -48; sed -n '20,37p' src/basic.tex; cat notes/v1read.md|sed -n '6,9p'")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1:# Notation audit: *Fluctuations and curvature in planar first-passage percolation*
3:**Verdict.** Each statement reads cleanly on its own, but the paper has run out of letters. About twenty symbols carry three to six unrelated meanings across the 31 sections. The ones worth fixing are the collisions inside a single proof, or between a result and the place it is applied. `\sd` appears 8 times in 7 places, and every one converts mechanically.
7:## 1. Replace `sd` with `Var`
26:**Traps in this conversion**
34:## 2. Real conflicts (fix first)
121:## 3. Missing or late definitions, and inconsistent conventions
152:## 4. Section-local collisions (cheap fixes)
179:## 5. Figures
187:## 6. Typesetting
194:## 7. Matters of taste
207:**Coverage**
House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce risk of misunderstanding, schematic labels exact on proofs. No claim of review in paper. Record self-check and status in research/README.md.
Checks. Use src/00.tex preamble with build script. tex single source paragraphs, dollar inline, display environments equation[*] align[*] multline, not backslash bracket, tie reference numbers and inline math; display final punctuation with thin space. Draft alternate letters for the same object only if explicit. Prevent empty headings and stranded proof starts. Check every rendered page before release plus all changed pages during writing. Aim statements ≤100 words, ≤4 references; all hypotheses survive. No Lean claims, agent vocabulary or nicknames in math. Commands b and tx e
… [4326 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:57:10</summary>

````text
<current_time_reminder>It is 2026-12-13 13:57:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:57:15*

````text
exec
await eval(load('b'))("sed -n '34,151p' audit/opus-v1-report.md|grep -E '(^\\||^\\*\\*|^\\* |^[-0-9])'|cut -c1-143; sed -n '189,215p' audit/opus-v1-report.md; sed -n '23,36p' src/flatness.tex; sed -n '17,26p' src/basic.tex; sed -n '64,76p' src/basic.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1. **e used as a number or exponent.**
2. **p\* means both a probability and a slope.**
3. **B(·,·) means both a majorant and a box.**
4. **κ means both a margin and the response coefficient.**
5. **h has at least six meanings.**
6. **P_0 has four meanings and two conflicting definitions.**
7. **Q_L means different things in §17 and §22 onward.**
8. **§8.3 applies Prop 3.6 with swapped letters.**
9. **$C_i(y)$ is a function, (24.6)–(24.8).** It is used in §28 (`:4262`, `:4291`) next to the numbered constants $C_1,C_2$, for example in 
10. **T in §27 and §31.**
11. **D clashes with strip distances.**
12. **g used as a dummy variable.**
---
- **Fig. 3 (`:1030`, `:1038`), in the proof of Lemma 8.1.**
- **`:2531`, proof of Prop 19.3.** "Tolerance $l^{-1/10}$" uses an l that is not defined there, and r is already taken in that paragraph. Write
- **Transverse time constant.**
- **Scaled coordinates.** They appear as (r,y) in §6–7, (r,Y) in §8, (r,x) in §14, (u,y) in §25 and §30, and (a,y) in (29.1). Use (u,y) 
- **Rounding.** $[v]=\lfloor v+1/2\rfloor$ (`:772`) clashes with segments [0,z] and with every interval.
- **$z_n$.** $z_n=(n,[nt])$ (`:772`) contradicts $z_j=(N,j)$ from (2.6), which (13.6) follows. Drop $z_n$ and write $T_{n,t}=T(0,(n,[nt]))$.
- **o(1) and ω in §30.**
- **Positive and negative parts.** $z^\pm$ is defined at `:2323` and used in (18.9), while the rest of the paper writes $(\cdot)_+$. Use $(z_1)
- **Numbered constants.** `:238` says $c_1, c_2, \dots$ are generic. Some are then given fixed values: $c_0=1/4$ in (6.15), $c_1=1/10$ and $C_1
- **Hypothesis tags.**
- **Densest display, (24.8).** $\widetilde K_i^{z_i(b)}(y-d\alpha_i(y),w)$ nests a lag-dependent superscript. Set $z=z_i(b)$ first.
---
- `\sign` and `\sgn` are both declared (`:90`, `:93`); only `\sign` is used. `\eps`, `\osc`, `\Ent` and `\vol` are unused.
- `\log^2 n` (`:1085`, `:1981`) vs `(\log n)^C` elsewhere: pick one.
- "iid" at `:2276`; mixed `\dots` and `\ldots`.
- Starred subscripts mean nothing consistent. At least remove them where the bare letter has another meaning in the same section: $T_*$, $P_*$, $p_*$.

## 7. Matters of taste

- **Tail parameter:** it is v in (1.2), u in (2.3), x in (6.3), and v again in §18–19. Unify on u. This matters most in Prop 18.4 and Cor 18.5 (p. 55), where "v ≥ 1" sits beside the coordinates $(v_1, P(v))$.
- **Greek look-alikes:**
  - $\varsigma=dg'$ (`:2253`) looks like σ.
  - ϱ (`:3114`) looks like ρ.
  - ϕ and φ are both in use.
- **a(z):** used only in §2; write $\E T(0,z)$, which also avoids the clash with the covers $a(x)$ in §20.
- **ζ:** it is the support map, but also an exponent in (22.2) and (24.1). Rename the exponent.
- **Fraktur 𝔡:** fine as it is.

---

**Coverage**
- **planar.tex:** all 5,208 lines, read in 22 contiguous ranges (1–240, 241–480, …, 4801–5040, 5041–5208).
- **planar.pdf:** pages 1–2, 18, 19, 23, 28, 41, 51 and 55. I used these to confirm printed pages, t
… [2681 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:57:15</summary>

````text
<current_time_reminder>It is 2026-12-13 13:57:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:57:24*

````text
exec
await eval(load("b"))("sed -n '1,17p;54,68p' src/basic.tex; sed -n '1,25p' src/contact.tex; pdftotext -layout -f 118 -l 119 out/planar.pdf - | head -38; rg -n '^(\\\\[^ ]+\\{(center|center\\*)|\\\\[A-Z])' src/front.tex; cat src/firstsmooth.tex|tail -17")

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
Thus almost surely there are only finitely many paths of bounded cost from each site. A geodesic, a path attaining minimum cost, exists also in any connected subgraph. Subadditivity of~$a(z)=\E[T(0,z)]$, the bound~$a(z)\le|z|_1\E[\tau_e]$ and~\eqref{b:length} give the norm~$\mu$ in Section~\ref{intro}, with~$c|z|\le\mu(z)\le a(z)$ and all the symmetries of the square.

\begin{proposition}\label{b:ordinary}
For~$z\ne0$, $n=|z|$ and~$u\ge1$,
\begin{align}
\subsection{Product inequalities}\label{b:product}

We use positive association for increasing or for decreasing events, and the van den Berg--Kesten inequality~\cite{BK} for disjoint occurrence. In particular the probability of realizing a list of upper bounds on costs by walks with disjoint edge sets is at most the product of the individual probabilities. The classes of walks and the bounds on each walk must be deterministic. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.

\subsection{Strips}\label{b:strips}

Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
\begin{equation}\label{b:D}
 s_i=(0,i)\,,\qquad z_j=(N,j)\,,\qquad D_N(i,j)=d(s_i,z_j)\,.
\end{equation}
Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.

Near the diagonal the tilt along the face of an ordinary strip may be too large for the estimates of Section~\ref{contacts}. We also use oblique strips~$0\le l\le N$ with~$(l,j)=(x_1+\epsilon x_2,x_2)$. In these coordinates the steps are
\begin{equation}\label{b:oblique}
 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
… [4612 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:57:24</summary>

````text
<current_time_reminder>It is 2026-12-13 13:57:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:57:46*

````text
exec
let M=eval(load('multiEdit')),S=String.raw
await M('front',[[S`Fluctuations and curvature in planar\\[3pt] first-passage percolation`,S`Fluctuations and curvature in\\[3pt] planar first-passage percolation`],[S`We assume an exponential moment and that the mass at the minimum is below the percolation threshold, ordinary for a zero minimum and oriented otherwise.`,S`The weights have a finite exponential moment. We assume that the mass at the minimum lies below the ordinary bond percolation threshold if the minimum is zero, and below the oriented threshold otherwise.`],[S`with a stretched exponential tail for fluctuations on scale~$n^{1/3}$`,S`with a stretched exponential tail for fluctuations on the scale~$n^{1/3}$`]])
await M('road',[[S`Sections~\ref{contacts}--\ref{q:natural} identify the fluctuation scale. Sections~\ref{d:sec}--\ref{x:sec} determine it through the response formula of Theorem~\ref{h:response}. We deduce Theorem~\ref{th:main} from that formula in Section~\ref{j:sec}. Its proof in Sections~\ref{i:sec}--\ref{x:sec} uses the variable scales in~\eqref{intro:units} throughout, with no assumption that~$Q$ has order~$n^{1/3}$.`,S`Sections~\ref{contacts}--\ref{q:natural} identify the fluctuation scale in terms of the shape. Sections~\ref{d:sec}--\ref{x:sec} determine the shape through the response formula of Theorem~\ref{h:response}. Section~\ref{j:sec} deduces Theorem~\ref{th:main} from this formula. Its proof in Sections~\ref{i:sec}--\ref{x:sec} uses the variable scales in~\eqref{intro:units} throughout.`],[S`The random change to compare with~\eqref{intro:second} comes from a crossing of a strip of length~$n$. A path starts at height~$i$ on the left face, chooses its destination on the right face and receives a credit~$q$ per unit of net height gained. Write~$F_{n,q}(i)$ for the minimum cost.`,S`To compare~\eqref{intro:second} with a random change in cost, cross a strip of length~$n$ from height~$i$ on the left face to any site on the right. Credit the path~$q$ per unit of net height gained. Write~$F_{n,q}(i)$ for the minimum cost.`]])
await M('basic',[[S`We use positive association for increasing or for decreasing events, and the van den Berg--Kesten inequality~\cite{BK} for disjoint occurrence. In particular the probability of realizing a list of upper bounds on costs by walks with disjoint edge sets is at most the product of the individual probabilities. The classes of walks and the bounds on each walk must be deterministic.`,S`We use positive association for monotone events of the same kind and the van den Berg--Kesten inequality~\cite{BK}. In particular the probability of realizing upper cost bounds on edge-disjoint walks is at most the product of the individual probabilities, for deterministic classes of walks and bounds.`],[S`A geodesic, a path attaining minimum cost, exists also in any connected subgraph.`,S`A path of minimum cost, called a geodesic, exists in any connected subgraph.`],[S`When a consistent choice is required, use independent uniform~$[1,2]$ secondary edge weights, independent of the primary field, and minimize lexicographically.`,S`For consistent choices minimize lexicographically, using a fresh independent field of uniform~$[1,2]$ secondary weights.`]])
await eval(load('b'))("sed -n '29,34p;66,75p' src/flatness.tex; sed -n '6,22p' src/upper.tex; sed -n '76,89p' src/upper.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:





\begin{lemma}\label{f:obst}
Under~\eqref{f:interval}, for either choice in Section~\ref{s:m}, with one sufficiently large constant~$m$ in the second choice,
\begin{equation}\label{f:obstruction}
 H_0^2\ge c w/m
\end{equation}
\begin{equation}\label{f:shrinkbd}
 U_q(l)\le (1-\epsilon/M(l))V_q(l-L(l))
\end{equation}
with the following choices.
\begin{enumerate}
\item Assuming~$(\cts_a)$ for any fixed~$a>0$, take~$M(l)=l/(\log l)^4$ and~$L(l)=10\log l$.
\item Assuming~$(\cts_{200})$, take~$M(l)=1$ and~$L(l)$ a sufficiently large fixed constant.
\end{enumerate}
\end{lemma}

 \dd_t(u)=\frac{g(t+u)+g(t-u)}{2}-g(t)\,.
\end{equation}
This expression makes sense even when a tangent at~$t$ has yet to be found. The comparison of Section~\ref{contacts} singles out~$\sqrt w$ as a scale for the random change of the cost. Equating the two gives a candidate~$R$ for the fluctuations and~$R^2$ for the transverse distance.

For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$\Rbar(s,t)$ by
\begin{equation}\label{u:R}
 s\dd_t\left(\frac{R(s,t)^2}{s}\right)=R(s,t)\,,\qquad
 \Rbar(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t)\,.
\end{equation}
We use the majorant to ensure a decrease at smaller lengths. Later we will show that one may dispense with it. Recall~$T_{n,t}=T(0,(n,\nearest{nt}))$, with~$\nearest{v}=\lfloor v+1/2\rfloor$.

\begin{theorem}\label{u:upper}
Under~\eqref{U}, uniformly on every bounded interval of slopes, for integer~$n\ge1$ and~$x\ge1$,
\begin{equation}\label{u:tail}
 \PP\big(|T_{n,t}-n g(t)|> C x^2 \Rbar(n,t)\big)\le \exp(-x)\,.
\end{equation}
The constant may depend on the interval and~$\rho$.
Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
\begin{align*}
 \Var[T_{n,t}]&\le C\big(n^{2\chi}+n|t-t_0|\big)\,,\\
 |\E[T_{n,t}]-n g(t)|&\le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
\end{align*}
Throughout~$|nt-nt_0|\le H n^{2\chi}$ these bounds are~$C_H n^{2\chi}$ and~$C_H n^\chi$, respectively.
\end{corollary}
\begin{proof}[Proof assuming Theorem~\ref{u:upper}]
Take~$0<\rho\le\chi$. Substitution in~\eqref{u:R} using the lower bound on~$\dd_{t_0}$ gives~$R(s,t_0)\le C s^\chi$, hence~$\Rbar(s,t_0)\le C s^\chi$. Apply~\eqref{u:change} and integrate~\eqref{u:tail}.
\end{proof}

\subsection{A sequence of counterexamples}\label{u:record}

At integer length~$s$ let~$A(s)$ be the infimum of the numbers~$a\ge1$ for which, for every~$|t|\le1$ with~$st\in\Z$ and every~$x\ge1$,

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:57:46</summary>

````text
<current_time_reminder>It is 2026-12-13 13:57:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:57:54*

````text
exec
await eval(load('b'))("rg -n 'Under~|Assume~\\\\eqref\\{U\\}|~\\\\eqref\\{U\\}.+uniform' out/planar.tex|cut -c1-172; sed -n '1,30p' src/upper.tex; sed -n '1,35p' src/balance.tex; sed -n '1,23p' src/firstsmooth.tex; rg -n 'label\\{(l:ends|l:short|l:compact|l:center|l:coords|l:local)|\\\\beta_[01]' $(sed -e 's@^@src/@' -e 's@$@.tex@' layout)|cut -c1-144")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

129:Assume~\eqref{U}. Uniformly for~$z\in\Z^2\setminus\{0\}$,
202:The atom condition matters even for bounded, strictly positive weights. Let~$\nu$ give probability~$p\in(\vec p_c,1)$ to one and~$1-p$ to two. The limit shape then has 
205:For the prediction of one-third fluctuations and its relation to exactly solvable models, see Auffinger, Damron and Hanson~\cite[Chapter~3]{ADH}. Under~\eqref{U}, the l
272:Throughout the paper we assume~\eqref{U}. Positive constants~$c,C$ may change at each occurrence and are uniform in translations and the indicated directions. We use nu
421:Assume~\eqref{U}. There is~$a>0$ such that
554:Under~\eqref{U}, $(\mathsf I_{1/20})$ holds.
675:Under~\eqref{U}, $(\mathsf I_K)$ implies~$(\cts_a)$ for each~$0<a<K$.
815:Under~\eqref{U}, uniformly on every bounded interval of slopes, for integer~$n\ge1$ and~$x\ge1$,
873:Suppose~$\dd_{t_0}(u)\ge c_0 u^p$ for all sufficiently small~$u>0$, with~$p>1$. Write~$\chi=(p-1)/(2p-1)$. Under~\eqref{U}, for bounded~$t$,
1136:With uniform Lipschitz bounds this gives tightness. Under~\eqref{u:sympen} we obtain for all minimizers at zero
1140:with~$J_n'$ bounded in probability independently of~$M,\lambda$, taking~$n\to\infty$ first. Under~\eqref{u:asympen} replace~$M-1/4$ by~$1/4$ and~$2M\lambda+M/w'$ by~$C
1258:Under~\eqref{U}, for each~$0<\rho<1/3$,
1677:Under~\eqref{U}, for some~$2\le P<\infty$ and~$c>0$,
1702:Under~\eqref{f:interval}, for either choice in Section~\ref{s:m}, with one sufficiently large constant~$m$ in the second choice,
1817:Under~\eqref{U}, uniformly in~$q$ as above,
1821:Under~$(\cts_{200})$ we have, for some~$\alpha>0$,
1847:Under~\eqref{U}, $(\mathsf I_K)$ holds for every fixed~$K>0$. Consequently~$(\cts_a)$ holds for every fixed~$a>0$.
1885:Under~\eqref{U}, uniformly for~$n\ge1$,
3114:Under~\eqref{U} there are~$\zeta_*\in(0,1/100)$ and~$a,\theta>0$ such that for every sufficiently large~$n=k^{20}$ and every~$|t|\le1$ there is a number~$\Gamma_{n,t}\
\section{How a second difference sets a scale}\label{u:scales}

Consider a chord of displacement~$(s,st)$. Moving its far end up and down by~$w$ changes the average of the two shape costs by
\begin{equation}\label{u:dd}
 s\dd_t(w/s)\,,\qquad
 \dd_t(u)=\frac{g(t+u)+g(t-u)}{2}-g(t)\,.
\end{equation}
This expression makes sense even when a tangent at~$t$ has yet to be found. The comparison of Section~\ref{contacts} singles out~$\sqrt w$ as a scale for the random change of the cost. Equating the two gives a candidate~$R$ for the fluctuations and~$R^2$ for the transverse distance.

For real~$s\ge1$ define~$R(s,t)>0$ and, for fixed~$0<\rho<1/2$, its increasing majorant~$\Rbar(s,t)$ by
\begin{equation}\label{u:R}
 s\dd_t\left(\frac{R(s,t)^2}{s}\right)=R(s,t)\,,\qquad
 \Rbar(s,t)=\sup_{1\le m\le s}(s/m)^\rho R(m,t)\,.
\end{equation}
We use the majorant to ensure a decrease at smaller lengths. Later we will show that one may dispense with it. Recall~$T_{n,t}=T(0,(n,\nearest{nt}))
… [4404 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:57:54</summary>

````text
<current_time_reminder>It is 2026-12-13 13:57:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:01*

````text
exec
await eval(load('b'))("rg -n 'u:dd|intro:second|under~\\\\eqref\\{U\\}|\\\\psi|B\\(n,t\\)' src/{upper,trials,balance}.tex|cut -c1-213; sed -n '74,91p' src/contact.tex; head -7 src/rate.tex; head -13 src/change.tex; sed -n '71,86p' src/flatness.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/upper.tex:4:\begin{equation}\label{u:dd}
 J(h)\le C\exp\left(\frac{C h}{(\log(2+h))^a}\right)
 \qquad(h\ge1)\,.
\end{equation}
The constants are uniform in the two strip conventions, the lengths and the offers above. They can depend on~$\kappa$ and the law.
\end{theorem}
Sections~\ref{rates} and~\ref{redraw} prove this estimate. In~\eqref{c:integrable} a contact at allowance~$h$ will cost a factor~$\exp(-c_1 h)$, so any subexponential bound on~$J(h)$ would suffice. The logarithmic power will matter in Section~\ref{s:orient}.

For fixed starts and strip we have the preliminary bound
\begin{equation}\label{c:apriori}
 J(h)\le C_{N,I_1,I_2}(1+h)^3\,.
\end{equation}
Indeed, from any one start, routes within~$3h$ of optimal for that start stay within radius~$C(N+h+Y)$, with~$\PP(Y>u)\le C\exp(-c_1u)$. Compare with a horizontal crossing. At transverse distance~$r\ge N$ the crossing costs at least~$(\mv-\kappa/2)r-CN$ before prices except with probability~$C\exp(-c_1 r)$ by~\eqref{b:tail}. Thus~\eqref{c:lip} bounds the terminal displacement, then~\eqref{b:length} bounds the radius, erasing loops up to each visit. This gives attainment and all cost moments, also for~$V$ from any vertex. Count the area and use~\eqref{c:band}.

\subsection{The order of contacts}\label{c:top}

\begin{lemma}\label{c:order}
In a common field, at the same lag and allowance, any two contacts~$x,y$ satisfy
\begin{equation}\label{c:plan}
\section{One fast crossing and two disjoint crossings}\label{rates}

To locate a contact, follow a minimizing tail and redraw a square farther along it. A large saving there should settle the competition. Two later strict witnesses would have to make comparable savings on disjoint prefixes. We need the probability of one fast path to dominate that of two disjoint paths, even when each of the two is allowed an extra~$Mh$.

\subsection{The cost of a small saving}\label{r:rate}

For a rational vector~$v$ with~$\mx{v}=1$ let~$D$ be a positive integer such that~$Dv$ is integral. Define
\section{Locating a contact after a local change}\label{redraw}

\begin{proposition}\label{d:imp}
Under~\eqref{U}, $(\mathsf I_K)$ implies~$(\cts_a)$ for each~$0<a<K$.
\end{proposition}

This proposition and Proposition~\ref{r:initial} give Theorem~\ref{c:main}. The counting idea is to make the old contact recognizable in a new field with the same law. At distance of order~$R$ along a minimizing tail we redraw a square. Success has conditional probability at least~$\exp(-1.2bh)$ and puts the contact on a list of total expected size~$O(R^4)$ after integration over the lag. Summing over the~$O(R^2)$ possible squares then gives~\eqref{d:goodcontrib}.

Keep~\eqref{r:choice}. We choose the geometric constants~$K_0,C_0,C_7$ first, then~$M$, then~$\xi$ small and~$h$ large. We need the old distances in the square within~$O(h)$ of the norm. Failure at a given square can be more likely than the saving we seek, so we search along
… [924 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:01</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:08*

````text
exec
await eval(load('b'))('rg -n "(u:dd|[a-zA-Z]pproaches|\\bCauchy--Schwarz)" out/planar.tex |grep u:dd; sed -n \'48,60p\' src/upper.tex; sed -n \'146,151p\' src/flatness.tex; sed -n \'164,169p\' src/flatness.tex; head -23 src/zero.tex')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

801:\begin{equation}\label{u:dd}
 \Rbar(s,t)\le C s^\rho R(s,t)^{1-2\rho}\,.
\end{equation}
\end{lemma}

\begin{proof}
The even convex function~$\dd_t$ vanishes at zero, is bounded by~$Cu$ for~$u>0$ and bounded below by~$cu$ for large~$u$. Dividing the left side in~\eqref{u:RA} by the candidate value, dilation by~$b$ increases the ratio by a factor at least~$b$ once positive. This gives existence, uniqueness and~\eqref{u:rough}. Test~$R_A,\sqrt r R_A$ at length~$rs$ and~$bR_A,b^2R_A$ at parameter~$bA$, using convexity at zero. Taking suprema gives the assertions for~$\Rbar_A$, splitting at~$m=s$. For the last bound interpolate~$R(m,t)\le\min(R(s,t),C\sqrt m)$.
\end{proof}

\begin{lemma}\label{u:shift}
For~$\delta=|t'-t|$,
\begin{equation}\label{u:change}
 \Rbar_A(s,t')\le C\big(\Rbar_A(s,t)+A\sqrt{s \delta}\big)\,,\qquad
 \Rbar_A(s,t)\asymp \Rbar_A(s,1/t)\,.
Under~\eqref{U}, uniformly in~$q$ as above,
\begin{equation}\label{f:initial}
 U_q(l)\le C\exp\big(-c(\log l)^3\big)\,.
\end{equation}
Under~$(\cts_{200})$ we have, for some~$\alpha>0$,
\begin{equation}\label{f:finalW}

In particular the unit ball is strictly convex, since a segment would make~$g'$ constant on an interval after lattice symmetries. For fixed~$\gamma,K>0$ and unit vectors~$e,e'$, for large~$s$,
\begin{equation}\label{f:angle}
 \mu(e)-\zeta(e')\cdot e\le s^{-\gamma}
 \quad\Longrightarrow\quad
 |e-e'|\le(\log s)^{-K}\,.
\section{Zero costs in consecutive strips}\label{z:zero}

Two independent locally finite sets without fixed atoms cannot meet. Yet a long geodesic must join many nearly zero costs in consecutive strips. To quantify this, first control its total transverse motion.

\subsection{A counting estimate for large errors}\label{z:sparse}

\begin{lemma}\label{z:count}
Suppose~$Z_j(i)\ge0$, $i\in\Z$, are independent across~$j=1,\ldots,k$ and satisfy~$\PP(Z_j(i)>v)\le C\exp(-c_1 v^\omega)$ for~$v\ge1$. For every~$\epsilon>0$ there is~$C_\epsilon$ such that with probability tending to one as~$k\to\infty$ the following holds for all integer sequences starting at~$i_0=0$,
\begin{equation}\label{z:sparsebd}
 \sum_{j=1}^k Z_j(i_{j-1})
 \le C_\epsilon k+\epsilon\sum_{j=1}^k|i_j-i_{j-1}|\,.
\end{equation}
The probability bound depends only on the tail constants and~$\epsilon$.
\end{lemma}

\begin{proof}
For a dyadic bound~$D$ on~$k+\sum|i_j-i_{j-1}|$, choose~$l$ visits by specifying their times, signs and displacement magnitudes of total at most~$D$. By independence across strips, the chance of~$l$ values above~$v$ along any such list is at most
\begin{equation*}
 (C D/l)^{C l}\exp(-c_1 l v^\omega)
\end{equation*}
for large~$v$. Take dyadic~$v\ge v_0$ and~$l=\lceil D/v^3\rceil$, omitting~$l>k$. For large~$v_0$ the bound is at most~$\exp(-c_2 l v^\omega)$. Reducing~$\omega$ to at most one and splitting at~$v=D^{1/3}$ gives a sum at most~$C\log(2D)\exp(-c_3 D^{\omega/3})$, summable over dyadic~$D\ge k$. Off these events take the least ad
… [143 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:08</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:26*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await L('upper',[[S`Consider a chord of displacement`,S`Return to the balance in~\eqref{intro:units}. At length~$s$, shifting the endpoint by~$\pm w$ costs~$s\dd_t(w/s)$ on average in the norm. Theorem~\ref{c:stat} gives the scale~$\sqrt w$ for the random change. Neither estimate requires a tangent.`,6],[S`We use the majorant`,S`The majorant gives a power decrease at shorter lengths. Section~\ref{q:natural} will remove it. Recall~$T_{n,t}=T(0,(n,\nearest{nt}))$.`],[S`At a putative counterexample`,S`If the bound fails, take~$Q$ much larger than~$R(n,t)$ and choose~$w$ by~$n\dd_t(w/n)=Q$. Then~$w\ll Q^2$, so moving the starts has small integrated expense in these units. Smooth penalties at both ends turn the comparison into an identity between two derivatives. This forces the limiting penalized cost to be deterministic. We first control shorter chords of nearby slopes. Section~\ref{u:short} rules out unbounded~$x$ and Section~\ref{u:pen} completes the proof.`]])
await M('balance',[[S`$|p|\le7\mv/8$`,S`$|p|\le7\mu(e_2)/8$`],[S`We are left with bounded~$x$ in~\eqref{u:fail}. To differentiate with respect to a lattice endpoint, replace it by the center of a smooth penalty. A penalty at each end also allows us to compare free paths and strip crossings.`,S`We are left with bounded~$x$ in~\eqref{u:fail}. To differentiate in a lattice endpoint we use it as the center of a smooth penalty. Penalizing both ends also lets us compare free paths with strip crossings.`]])
await M('negative',[[S`We start the proof of Proposition~\ref{w:cheap}. Suppose the assertion fails. There is then a sequence`,S`If Proposition~\ref{w:cheap} fails, there is a sequence`]])
await M('zero',[[S`To quantify this, first control its total transverse motion.`,S`First control the total transverse motion.`],[S`For every~$\epsilon>0$ there is~$C_\epsilon$ such that with probability tending to one as~$k\to\infty$ the following holds for all integer sequences starting at~$i_0=0$,`,S`Given~$\epsilon>0$, with probability tending to one as~$k\to\infty$ every integer sequence starting at~$i_0=0$ satisfies`],[S`The probability bound depends only on the tail constants and~$\epsilon$.`,S`The bounds depend only on the tail constants and~$\epsilon$.`]])
await eval(load('b'))('head -12 src/upper.tex; sed -n \'139,145p\' src/flatness.tex; head -10 src/intro.tex; rg -n -o "u:dd|p_[01]|\\\\\\\\beta_[01]" src/{doubling,profiles,crossings,stability,response,smoothing}.tex || true')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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
\begin{equation}\label{f:smallB}
 H_0/Q\le C\big(\sqrt\eta+\exp(-(1-2\rho)L/2)\big)\,.
\end{equation}
In the first case~$m\le C M$ and~$M \exp(-(1-2\rho)L)\to0$, contradicting~\eqref{f:obstruction} for small~$\epsilon$. In the second fix~$m$ first, then take~$\epsilon$ small and~$L$ large for the same contradiction.
\end{proof}

\begin{corollary}\label{f:firstwidth}
\section{Introduction}\label{intro}

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(x,y)$ for the infimum of the sums of the weights along paths from~$x$ to~$y$. Subadditivity gives the time constant
\begin{equation*}
 \mu(z)=\lim_{k\to\infty}\frac{\E[T(0,kz)]}{k}\qquad(z\in\Z^2)\,.
\end{equation*}
Extend~$\mu$ to~$\R^2$ by homogeneity and continuity. Its unit ball is the \emph{limit shape}.

Let~$\Tmin=\inf\supp\nu$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on~$\Z^2$, respectively. The oriented steps are the two coordinate vectors~$e_1,e_2$. We assume
\begin{equation}\label{U}\tag{U}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:26</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:29*

````text
exec
await eval(load('reviewbuild'))(500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:


26310
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:30</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:30 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:30</summary>

````text
<command_sessions>running 26310</command_sessions>
````

</details>

*Tool call — 2026-12-13 13:58:33*

````text
exec
text(await tools.write_stdin({session_id:26310,chars:"",yield_time_ms:5000}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"0096de","wall_time_seconds":0.000005941,"exit_code":0,"original_token_count":329,"output":"planar words 47346 lines 5330 labels 599\nOutput written on planar.pdf (120 pages, 1119388 bytes).\nPages:           120\nFile size:       1119388 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords have\n60:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n111:\\newlabel{fig:arms}{{2}{11}{The graph after cont\n179:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n220:\\newlabel{fig:tilt}{{3}{25}{Extension in the ori\n298:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n332:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n522:\\newlabel{fig:pairs}{{6}{69}{A pair charged by b\n547:\\newlabel{fig:layers}{{7}{72}{The experiment in \n588:\\newlabel{j:dyadic}{{23.14}{78}{Comparison on su\n589:\\newlabel{j:log}{{23.15}{78}{Comparison on succe\n590:\\newlabel{main:shape}{{23.16}{78}{Comparison on \n606:\\newlabel{fig:jump}{{8}{80}{The same piece in th\n687:\\newlabel{fig:forcing}{{9}{92}{A pair witnessing\n707:\\newlabel{fig:offset}{{10}{95}{Three radii in~\\e\n770:\\newlabel{fig:target}{{11}{106}{Controlling the \n796:\\newlabel{fig:four}{{12}{111}{The crossings for \n816:\\newlabel{fig:splice}{{13}{114}{Splicing at a co\n840:\\newlabel{fig:nested}{{14}{118}{Two radii, with \n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:34</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:34 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:34</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 13:58:40 UTC

The revised proofs and bibliography are in place. I’ll render the paper in small batches at low priority to check all the pages, then inspect the diagrams and the corrected formulas at reading size.

*Tool call — 2026-12-13 13:58:40*

````text
exec
await eval(load('checkpages'))(1,20,184)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:41</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:41 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:47*

````text
exec
await eval(load('checkpages'))(21,40,184)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:47</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:52*

````text
exec
await eval(load('checkpages'))(41,60,184)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:52</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:55*

````text
exec
await eval(load('checkpages'))(61,80,184)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:55</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:58:58*

````text
exec
await eval(load('checkpages'))(81,100,184)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:58:59</summary>

````text
<current_time_reminder>It is 2026-12-13 13:58:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:59:02*

````text
exec
await eval(load('checkpages'))(101,120,184)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:59:03</summary>

````text
<current_time_reminder>It is 2026-12-13 13:59:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:59:15*

````text
exec
await eval(load('b'))("pdftotext -layout out/planar.pdf out/t2.txt; python3 - <<'PY'\nimport re\na=open('out/t2.txt').read().split('\\f')[:120];\nfor i,t in enumerate(a,1):\n c=t.strip('\\n').splitlines()[1:];b=[s for s in c if s.strip()];\n if i in (27,29,55,77) or (i>1 and len(b[0].strip())<=16) or (i>75 and i<=119 and len(b)<30):print(i,b[0][:48],' ... ',b[-1][-47:]);\n if i<78: continue\n print(i,*[k.strip() for j,k in enumerate(b) if 1<len(k.strip())<=24 and re.search(r'[a-zA-Z].*[.!?]$',k) and len(k)-len(k.lstrip())<9 and len(b[j-1])>=55],sep=' | ')\nPY\nrg -n '^(The|For|Any|Write|Use|Given|Since|Set|At|Here|Now)' src/exchange.tex |cut -c1-159",1360)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:

11                                              typ  ...  onal probability at least 1/2. Average and sum.
20                                                   ...                                               2u
27 The one-step comparison. In physical units take   ...   .                                       (8.18)
29 Proof. Take |t| ≤ 1 and set Q = R(n, t), R = R(n  ...  is nondecreasing and odd, this proves (9.7).
41    Choose  ...  below 3/2. Apply (13.14) with l = (γ/6) log s.
55 Proof. For the lower bound in (18.6) integrate o  ...  preceding estimate.
58                                                   ...  prescribed paths.
77 Proof. First work on [−R, R], R ≥ 2, and write J  ...                                               λ2
78
79 | in (23.17).
80
81 | constraint or a lag.
82 | edges.
83
84 | probabilities. | by summation.
85
86 | right side. | set α = ρ/2.
87 | layers.
88
89 | most (log n)A0 Ws .
90 | edges.
91 | least 1/2. | by ⌊Wr /2⌋.
92 | edge in Qz . | assumption.
93 | with j = 2.
94 | ordinary edge. | the tilted terminal.
95                                 o1  ...  hout ,      A(π) ≤ HQs .                 (27.9)
95 | connections at u ± 2r.
96 | at least s/H. | determine them. | on its exterior. | C M1 .
97 | information by Fz .
98
99 | are simultaneous.
100 | repair assertion. | cut i. | labels.
101
102
103
104
105
106
107
108 | completions.
109 | by D1 (v + L/r)α . | the law. | range D0 ≥ D1 . | diameter at most w0 /10.
110 | in sample k ′ .
111 | in w0 .
112 | terminal price.
113                                                   ...                           Dk,k
113 | by Proposition 25.4. | most δr .
114 | Proposition 24.3.
115 | surely.
116 | that Ξr can affect. | four intervals. | often.
117 | test fails.
118 | covered by Pr .
119 31.6    Cancellation  ...  proof of Theorem A.
119 | proof of Theorem A.
120 References  ...       331–362, arXiv:math/0512537.
120 | Soc. 16 (1965), 665–670.
3:Use the two independent samples of Section~\ref{i:goal} and radii~\eqref{m:radii}. Return to physical costs. Use the product of the two measures in~\eqref{m:
9:For a \emph{fixed} pair of sites we use two operations.
18:The swap cancels terms in~\eqref{i:exchange}. The change lets us count how often a swap is possible. We will swap at the first successful radius in decreasi
33:For every~$\delta_1,D'>0$ there is~$Z$ such that with probability at least~$1-C n^{-D'}$ every pair of sites passes~$E_r$ on at least a fraction~$1-\delta_1
37:For fixed sites and~$I,r$ there are at most~$C(1+r/h_I)$ arrangements on~$I$. Only dyadic radii at least~$h_I$ matter, also for the intervals at distances~$
48:For~$h_I=L$ the threshold in~\eqref{x:test} is at least~$n^{\lambda(1/20-h_0/4)}$. The polynomially many modifications in all arrangements have product marg
59:For the decision use
71:The swap~$\sigma_r$ permutes second indices in all assignments, so preserves~$J_r$. It preserves~$A_r$ and maps~$\mathcal F
… [2116 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:59:15</summary>

````text
<current_time_reminder>It is 2026-12-13 13:59:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:59:26*

````text
exec
await eval(load('b'))("sed -n '72,84p;126,134p;169,180p;217,245p' src/exchange.tex; rg -n 'by summation|an independent extension|right side|in other layers|at most~.\\\\tau|in scaled units|bounded above.*zero' src/layers.tex |cut -c1-600; sed -n '149,176p;184,195p;218,230p' src/approach.tex |cut -c1-490; sed -n '9,23p;86,97p;111,135p' src/encounters.tex|cut -c1-375",2414)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3387)
Total output lines: 156

\end{proof}

Thus on a sufficiently spaced decreasing list, swapping at the first~$G_r$ and doing nothing if there is none defines a law-preserving involution. We must bound the weight of the last case.

\subsection{Which decisions can the change affect?}

Choose~$\delta_*=1/200$ and~$D'$ so large by~\eqref{i:det} that a simultaneous exception of probability~$C n^{-D'}$ has measure at most~$C n^{-2}$. Take~$Z$ by Lemma~\ref{x:freq} for fraction~$\delta_*$, then~$D_0,D$ by Proposition~\ref{y:main}. Use Proposition~\ref{m:good} with~$R_0=4$, range~$D_0$, $\eta_0=1/16$ to obtain~$\xi$ for test (a). Choose~$w_0$, then use the proposition again at~$\eta_0=w_0/10$ for~$\xi'$ in (b). Take~$h$ small as in Proposition~\ref{y:main}, requiring also that~\eqref{m:window} including optional errors be strictly below~$w_0$. Choosing~$\eta$ below fixes~$\Xi_r,p_*$.

Fix a positive integer~$B$ sufficiently large, in particular~$2^{1-B}\le h$. For~$r\in\mathcal D$ put
\begin{equation}\label{x:guard}
 P_r=\bigcap_{\substack{s\in\mathcal D\\s\ge 2^B r}}
       \ \bigcap_{I\text{ in }\eqref{y:four}\text{ at }r} E(I,s)\,.
\end{equation}
On~$\mathcal U\cap L_r$, conditional on the input, with probability at least~$p_*/2$ the change~$\Xi_r$ has the following consequences, up to null sets.
\begin{enumerate}
\item $G_r$ holds after the change.
\item The two vectors~\eqref{y:vector} in the original assignments are individually preserved.
\item For every~$s\in\mathcal D$ with~$s\ge 2^B r$, both~$L_s$ and~$G_s$ have their original truth values.
\end{enumerate}
\end{lemma}

\begin{proof}
\end{figure}

\subsection{Counting before the first success}

For a fixed list~$r_1>\cdots>r_J$ from~$\mathcal D$ with consecutive ratios at least~$2^B$, let~$j_*$ be the first~$j$ with~$G_{r_j}$, or~$J+1$ for none. Write
\begin{equation*}
 a_j=\sum_{i<j}\one_{L_{r_i}}\,.
\end{equation*}
Thus~$a_{j_*}$ counts available changes strictly before the first success.

\begin{lemma}\label{x:exp}
There exists~$\varrho>1$ such that uniformly over the list
for some~$c_4>0$, using~\eqref{x:measure} with exponent sufficiently small compared with~$c_B\log \varrho$ and~$c_B c$.

\subsection{Cancellation}

\begin{proof}[Proof of Theorem~\ref{h:response}]
Fix a sampled list for now. For each fixed pair of sites separately, use the law-preserving involution of Lemma~\ref{x:decision} on~$\{j_*\le J\}$. With
\begin{equation*}
 Z_{o,\bar o}=X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}
\end{equation*}
we have~$|Z_{o,\bar o}|\le\Lambda_o\bar\Lambda_{\bar o}$. The involution reverses its sign and preserves this bound. Denoting the new difference by~$\Delta'$ gives
\begin{align*}
 &\E\big[\one_{\{j_*\le J\}} Z_{o,\bar o}\phi(\Delta/Q)\big]\\
 &\hspace{12mm}
 =\tfrac12\E\big[\one_{\{j_*\le J\}}Z_{o,\bar o}
                 \big(\phi(\Delta/Q)-\phi(\Delta'/Q)\big)\big]\,.
\end{align*}
Since~$|\Delta
… [6806 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:59:26</summary>

````text
<current_time_reminder>It is 2026-12-13 13:59:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:59:54*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('smoothing',[[S`The proof of Theorem~\ref{h:response} uses the variable scales~$Q_s,W_s$ and the estimates of Parts II and III. In particular it uses neither the curvature bound~\eqref{main:shape} nor the powers in~\eqref{j:third}.`,S`We prove Theorem~\ref{h:response} with the variable scales~$Q_s,W_s$ of Parts II and III. We do not use~\eqref{main:shape} or~\eqref{j:third}.`]])
await M('identity',[[S`An \emph{option} at~$o$ for class~$J$ is any one of the following choices without a label constraint or a lag.`,S`An \emph{option} at~$o$ for class~$J$ is one of the following, ignoring labels and lag.`],[S`The secondary costs also agree on ordinary edges.`,S`Ordinary secondary costs agree too.`]])
await M('layers',[[S`Free tests use an independent extension only for estimating probabilities.`,S`Use a free extension only to bound probabilities.`],[S`where~$\lambda>0$ is fixed and sufficiently small. The subscript~$r$ denotes a radius about~$o$, and~$I$ always an interval in~\eqref{l:shell}. For each~$L\le r\le N_*$ this maximum has a uniform stretched exponential tail by summation.`,S`where~$\lambda>0$ is fixed and small, $r$ a radius about~$o$ and~$I$ as in~\eqref{l:shell}. Summation gives a uniform stretched exponential tail for~$L\le r\le N_*$.`],[S`By~\eqref{d:power} all three costs are bounded by~$C E_l(X)$, so take~$\epsilon$ to lose at most half the right side.`,S`All three costs are at most~$C E_l(X)$ by~\eqref{d:power}, so small~$\epsilon$ costs at most half this gain.`],[S`In these coordinates divide reduced costs by~$Q_r$. For~$B\ge2$ write~$C_B^*=C_B(1+Z_r)^{C_B}$ and set~$\alpha=\rho/2$.`,S`Use cost unit~$Q_r$. For~$B\ge2$ set~$C_B^*=C_B(1+Z_r)^{C_B}$ and~$\alpha=\rho/2$.`]])
await M('approach',[[S`On inputs in an event~$G_z^*$ tested in~$\mathcal N_1$ of probability at least~$1-\xi$, the new field satisfies the following with conditional probability at least~$1/2$.`,S`On an input event~$G_z^*$ in~$\mathcal N_1$ of probability at least~$1-\xi$, the output satisfies all three conditions with conditional probability at least~$1/2$.`],[S`Every pair of walks, one for each problem, with slack at most~$8 C_0 Q_r$ has a common ordinary edge in~$\mathcal Q_z$.`,S`Any two walks, one per problem, of slack at most~$8 C_0 Q_r$ share an ordinary edge in~$\mathcal Q_z$.`],[S`Indeed the tower property bounds the sum by~$\theta^{-1}\E[Z\one_B\mid\mathcal F]$. Use Cauchy--Schwarz and~\eqref{e:mom} with~$j=2$.`,S`The sum is at most~$\theta^{-1}\E[Z\one_B\mid\mathcal F]$. Apply Cauchy--Schwarz and~\eqref{e:mom} at~$j=2$.`]])
await M('encounters',[[S`They have slack at most~$P_n^* Q_L$, and their prefixes through the cut at~$o_1$ have no common ordinary edge.`,S`They have slack at most~$P_n^* Q_L$ and share no ordinary edge up to the cut at~$o_1$.`],[S`Write~$\mathcal E$ for the set of encounters. The last condition replaces the control otherwise provided by the tilted terminal.`,S`Write~$\mathcal E$ for this set. The last condition replaces the control from a terminal tilt.`],[S`Each pair has an ordinary edge in common in every interval of whole layers there of length at least~$s/H$.`,S`Each pair shares an ordinary edge in every interval of whole layers there of length at least~$s/H$.`],[S`The estimate is uniform over the prices. It applies conditionally on any exterior weights that determine them.`,S`The bound is uniform in the prices, also conditional on exterior weights determining them.`],[S`For estimates we may extend the internal weights to a fresh independent plane.`,S`For estimates extend the weights independently to the plane.`]])
await eval(load('b'))('rg -n "persist under|an ordinary edge|the exterior information|the four intervals|attempts|intervals\\.\\$|holds often|test fails|Q_r\\$\\.|the motion" src/{layers,exchange}.tex|cut -c1-143|tail -17')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:






src/exchange.tex:12:\item The \emph{change}~$\Xi_r$ of Proposition~\ref{y:main} acts on the four intervals~\eqref{y:four} in~$|y|<D-1$ and leav
src/exchange.tex:92:Here~$\PP_\Xi$ uses only the fresh randomness conditional on the input. These tests are functions only of the four interval
src/exchange.tex:96:Here~$h_I=r/2$ or~$r$, both above~$L$. Failure of~$P_r$ implies~$U_I>Z 2^{B\lambda/2}$ for one of these intervals, of proba
src/exchange.tex:104:Only~$A_r$ uses interior data. The original approaching walks enter the proof that this event holds often.
src/exchange.tex:116:Restrict to positive weight. By the two applications of Proposition~\ref{m:good}, require approaching walks and tests (a),
src/exchange.tex:137:For~$s\ge2^B r$ the changes are inside~$\mathcal H_s$ by~$2^{1-B}\le h$ and monotonicity of~$W_r$ (Figure~\ref{fig:nested}
src/layers.tex:192:For modified layers take the larger~$Z_r$ for the two fields. The walk bounds and~\eqref{l:short} allow the displacement of 

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 13:59:55</summary>

````text
<current_time_reminder>It is 2026-12-13 13:59:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 13:59:59*

````text
exec
await eval(load('b'))("sed -n '55,71p;110,117p' src/exchange.tex; sed -n '51,68p;251,263p' src/match.tex; sed -n '191,193p' src/layers.tex; sed -n '86,95p' src/approach.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\item All four assignments~$(k,k')$ are confined.
\item The exterior arrays match for the two assignments with each fixed second index~$k'$.
\item At each fixed first index~$k$, the values of~$\Delta$ for the two choices of~$k'$ differ by at most~$4 Q_r$.
\end{enumerate}
For the decision use
\begin{equation}\label{x:G}
 G_r^0=\left\{\PP(A_r\cap J_r^c\mid\mathcal F_r)=0\right\}\,,
 \qquad G_r=A_r\cap G_r^0\,.
\end{equation}
Integrate against fresh variables in the holes. The tests use comparisons of countably many finite walks, including secondary minimizations. Thus~$G_r^0$ is an exterior test and~$G_r$ implies~$J_r$ almost surely.

\begin{lemma}\label{x:decision}
Up to null sets,~$G_r$ is invariant under~$\sigma_r$ and also under~$\sigma_l$ for~$l\in\mathcal D$ and~$l\le h r$. On~$G_r$, applying~$\sigma_r$ interchanges the two vectors in~\eqref{y:vector}, preserves their product weight and changes~$\Delta$ of the first sample by at most~$4 Q_r$.
\end{lemma}

\begin{proof}
The swap~$\sigma_r$ permutes second indices in all assignments, so preserves~$J_r$. It preserves~$A_r$ and maps~$\mathcal F_r$ to itself, hence preserves~$G_r^0$. A smaller swap as specified leaves the exterior unchanged by~$W_l\le W_r$ and preserves~$A_r$. On~$J_r$ the assignments with the same second index have identical holes and matching exterior arrays. Apply Proposition~\ref{i:equal} and item~3.
\begin{equation}\label{x:many}
 \#\{r\in\mathcal D:L_r\text{ holds}\}\ge0.9|\mathcal D|\,.
\end{equation}
\end{proposition}

\begin{proof}
Restrict to positive weight. By the two applications of Proposition~\ref{m:good}, require approaching walks and tests (a),(b) of Section~\ref{y:sec} with combined exceptional fraction at most~$\delta_*$, and~\eqref{m:close} for all options. Their discarded mass is bounded by a negative power by independence and~\eqref{m:mass} at sufficiently small exponent. Impose also the simultaneous estimates preceding Proposition~\ref{y:main}. At \emph{every} radius with~$E_r$,~\eqref{m:window} and the choice of~$h$ now give confinement even if the intersection test fails.

on~\eqref{l:shell} about the center with~$\lambda$ as in~\eqref{l:weight}, in both original samples and all assignments before changes with original holes. On the layer immediately following the central cut include every modification of Definition~\ref{i:options}.

A completion is admissible if~\eqref{y:Z} holds in~$|u|\le h$ for all assignments including modifications. Test whole layers, including~$|y|>D$. Since~$hr,r$ are division points in~\eqref{l:shell}, Proposition~\ref{l:compact} applies everywhere before changes. Require attainment including secondary minimizations, as holds almost surely under product laws, fixed interchanges and changes of bounded density.

\step{Original samples}
For a sufficiently large fixed~$C_*$ put~$\varepsilon_n=(\log n)^{C_*} Q_L/Q_r$ and~$\eta_n=(\log n)^{C_*}W_L/W_r$. Both tend to zero uniformly over the
… [5366 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:00:00</summary>

````text
<current_time_reminder>It is 2026-12-13 14:00:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:00:07*

````text
exec
await eval(load('b'))("sed -n '5,32p' src/match.tex; sed -n '54,66p' src/layers.tex; rg -n -o '.{0,31}\\b[CD]_[i0]|.{0,30}\\\\Gamma_0.{0,20}|P_\\*\\b|\\b[CD]\\^J\\b.{0,30}' src/{identity,marks,match}.tex|tail -26")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{The four assignments}

For two independent samples as in Section~\ref{i:match} fix~$o,\bar o$ in their respective sets~\eqref{i:sites}. Identify the samples near these sites by integer translation, matching cuts and layer copies. For~$r\in\mathcal D$ of~\eqref{m:radii} use coordinates~\eqref{l:coords} in each sample,
\begin{equation*}
 u=(v_1-o_1)/r\,,\qquad y=P(v-o)/W_r\,,
\end{equation*}
\emph{Divide all primary costs and prices in this section, including~$M_J,D^J,H,\Delta$, by~$Q_r$} unless physical units are explicit. Write~$\mathcal A$ for scaled reduced cost. Thus~\eqref{i:short} uses level~$M_J+4 b_L/Q_r$.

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

Call an assignment \emph{confined} if every walk in~\eqref{i:short} relative to its own ordinary minimum uses both windows~$\mathcal W_\pm$ and stays in~$|y|<D/2$ between them. Exterior arrays \emph{match} if arrivals~$D^J$ agree up to a constant for each~$J$ on~$\mathcal W_-$, and continuations~$H$ agree up to a constant on~$\mathcal W_+$. Require this for both lexicographic coordinates separately.

For confined systems with matching arrays and identical holes Proposition~\ref{i:equal} gives equality of the vectors
\begin{equation}\label{y:vector}
 (X_o,X_o^{\rm abs},Y_o,\Lambda_o)
\end{equation}
in physical units. Indeed all modified costs also agree on the relevant walks since~$d/W_r=o(1)$ and cutoffs translate with the centers. We use almost sure uniqueness of the selected walks.

 \chi(s,r)=\max(s/r,r/s)\,,\qquad
 Z_r=\max_I Z_I\,\chi(h_I,r)^{-\lambda}\,,
\end{equation}
where~$\lambda>0$ is fixed and small, $r$ a radius about~$o$ and~$I$ as in~\eqref{l:shell}. Summation gives a uniform stretched exponential tail for~$L\le r\le N_*$.

\begin{lemma}\label{l:joined}
Fix~$0<\gamma<\rho/4$, $0<\epsilon<1/10$ and use a sufficiently small relative tolerance in Lemma~\ref{l:one}. There is~$\lambda>0$ such that~\eqref{l:lin}--\eqref{l:up} hold within time distance~$s$ of~$o$, for~$L\le s\le N_*$ and~$L\le l\le 2s$, with error
\begin{equation}\label{l:joint}
 E_*(x,y)=C(Z_r+\log H^{(s)}(x,y))^C
      \chi(s,r)^\gamma(1+s/l)^\gamma Q_l\,.
\end{equation}
Use whole layers inside the range and replace~$u_*$ by~$u_*/2$ for the upper estimate.
\end{lemma}
src/match.tex:65:i,\xi'\le1$ and 
… [1105 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:00:08</summary>

````text
<current_time_reminder>It is 2026-12-13 14:00:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:00:38*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('layers',[[S`All bounds on pieces in a given interval of layers persist under arbitrary changes in other layers.`,S`Changes outside the interval leave these bounds intact.`]])
await L('match',[[S`For two independent samples as`,S`Fix~$o,\bar o$ in~\eqref{i:sites} in two independent samples as in Section~\ref{i:match}. Identify their neighborhoods by translation, matching cuts and layer copies. For~$r$ in~\eqref{m:radii} use~$u=(v_1-o_1)/r$ and~$y=P(v-o)/W_r$ in each sample.`,4],[S`\emph{Divide all primary`,S`\emph{Use~$Q_r$ as cost unit throughout this section} unless physical units are explicit. This scales all primary costs and prices, including~$M_J,D^J,H,\Delta$. Thus~$\mathcal A=A/Q_r$ and the threshold in~\eqref{i:short} is~$M_J+4 b_L/Q_r$.`],[S`For a sufficiently large fixed`,S`Fix~$C_*$ large and set~$\varepsilon_n=(\log n)^{C_*} Q_L/Q_r$ and~$\eta_n=(\log n)^{C_*}W_L/W_r$. By~\eqref{w:growth} both vanish uniformly in~$r$. Require the following.`],[S`\item Every ordinary walk of slack`,S`\item Every ordinary walk of slack at most one for either problem visiting~$|y|\le1$ at a cut in~$|u|\le1/16$ stays in~$|y|\le D_1$ for~$|u|\le8$. There subwalk costs have absolute value at most~$D_1$ and transverse motion over times~$v\le1$ is at most~$D_1(v+L/r)^\alpha$.`],[S`On~\eqref{y:Z} these hold`,S`On~\eqref{y:Z} these hold simultaneously with overwhelming probability by Lemma~\ref{m:optional}, Section~\ref{l:ends} and Lemma~\ref{l:center} with~$B=10,R=1$, including its final observation. Only~$Z$ and the law determine~$D_1$.`],[S`In each original sample require`,S`In each sample require ordinary walks~$\pi_A,\pi_B$ of slack at most~$\varepsilon_n$ in their respective problems, with~$|y|\le\eta_n$ at the central transition and no common ordinary edge before it. Impose two tests with~$0<\xi,\xi'\le1$, $D_0\ge D_1$.`],[S`\item[(b)] Among the same walks`,S`\item[(b)] For these walks of slack also at most~$\xi'$, the central heights have diameter at most~$w_0/10$.`]])
await L('exchange',[[S`Use the two independent samples`,S`Return to physical costs in the two samples of Section~\ref{i:goal}, with radii~\eqref{m:radii}. Take the product of the measures~\eqref{m:measure}, writing events for their indicators. By independence and~\eqref{m:mass},`],[S`Integrate against fresh variables`,S`Integrate over fresh variables in the holes. The tests compare countably many finite walks, including secondary minimizations. Thus~$G_r^0$ uses only the exterior and~$G_r$ implies~$J_r$ almost surely.`],[S`The four intervals are members`,S`The four intervals belong to~\eqref{l:shell}. Thus~$P_r$ checks precisely the parts of earlier inner tests affected by~$\Xi_r$.`],[S`Here~$\PP_\Xi$ uses`,S`Here~$\PP_\Xi$ averages over fresh randomness given the input. Both tests use only the four intervals.`],[S`Only~$A_r$ uses`,S`Only~$A_r$ uses interior data. The approaching walks will show that~$L_r$ holds often.`],[S`For a fixed list~$r_1`,S`Fix a list~$r_1>\cdots>r_J$ from~$\mathcal D$ with consecutive ratios at least~$2^B$. Let~$j_*$ be the first~$j$ with~$G_{r_j}$, or~$J+1$ if none. Put~$a_j=\sum_{i<j}\one_{L_{r_i}}$, so~$a_{j_*}$ counts available changes strictly before the first success.`,5],[S`Fix a sampled list for now.`,S`Fix the sampled list. For each pair of sites use the involution of Lemma~\ref{x:decision} on~$\{j_*\le J\}$. It reverses the sign of~$Z_{o,\bar o}=X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}$ and preserves the bound~$|Z_{o,\bar o}|\le\Lambda_o\bar\Lambda_{\bar o}$. Denote the new difference by~$\Delta'$. Since the involution preserves the law,`,5],[S`Since~$|\Delta'-\Delta|`,S`On success~$|\Delta'-\Delta|\le4 Q_{r_{j_*}}$, and~$Q_r/Q\le C (r/n)^{1/10}\le C n^{-h_0/80}$ by~\eqref{w:growth} and~\eqref{m:radii}. The Lipschitz bound and summation over pairs give`,5]])
await eval(load('b'))('head -12 src/match.tex; tail -23 src/exchange.tex')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




\section{Matching two exterior problems}\label{y:sec}

Cut a short interval out of each of two samples. Our aim is to make the exterior costs on its faces agree up to additive constants. Section~\ref{v:sec} gives only approximate control. We leave a band of unchanged layers next to each face, where an intersection of paths will convert that approximation into an exact identity. To decide where to exchange intervals we will need the identity even when part of the interior is subsequently replaced.

\subsection{The four assignments}

Fix~$o,\bar o$ in~\eqref{i:sites} in two independent samples as in Section~\ref{i:match}. Identify their neighborhoods by translation, matching cuts and layer copies. For~$r$ in~\eqref{m:radii} use~$u=(v_1-o_1)/r$ and~$y=P(v-o)/W_r$ in each sample.
\emph{Use~$Q_r$ as cost unit throughout this section} unless physical units are explicit. This scales all primary costs and prices, including~$M_J,D^J,H,\Delta$. Thus~$\mathcal A=A/Q_r$ and the threshold in~\eqref{i:short} is~$M_J+4 b_L/Q_r$.

For large~$D$, $0<w_0<1/4$ and a small fixed dyadic number~$h=2^{-j}<1/16$, put
\begin{equation}\label{y:regions}
 \begin{split}
 \E_*\big[\mathfrak m(j_*=J+1)\big]\le C n^{-c_4}
\end{equation}
for some~$c_4>0$, using~\eqref{x:measure} with exponent sufficiently small compared with~$c_B\log \varrho$ and~$c_B c$.

\subsection{Cancellation}

\begin{proof}[Proof of Theorem~\ref{h:response}]
Fix the sampled list. For each pair of sites use the involution of Lemma~\ref{x:decision} on~$\{j_*\le J\}$. It reverses the sign of~$Z_{o,\bar o}=X_o\bar Y_{\bar o}-Y_o\bar X_{\bar o}$ and preserves the bound~$|Z_{o,\bar o}|\le\Lambda_o\bar\Lambda_{\bar o}$. Denote the new difference by~$\Delta'$. Since the involution preserves the law,
\begin{align*}
 &\E\big[\one_{\{j_*\le J\}} Z_{o,\bar o}\phi(\Delta/Q)\big]\\
 &\hspace{12mm}
 =\tfrac12\E\big[\one_{\{j_*\le J\}}Z_{o,\bar o}
                 \big(\phi(\Delta/Q)-\phi(\Delta'/Q)\big)\big]\,.
\end{align*}
On success~$|\Delta'-\Delta|\le4 Q_{r_{j_*}}$, and~$Q_r/Q\le C (r/n)^{1/10}\le C n^{-h_0/80}$ by~\eqref{w:growth} and~\eqref{m:radii}. The Lipschitz bound and summation over pairs give
\begin{equation*}
 \left|\sum_{o,\bar o}\E\left[Z_{o,\bar o}\phi(\Delta/Q)\right]\right|
 \le C n^{-h_0/80}\mathfrak m(1)+\mathfrak m(j_*=J+1)\,.
\end{equation*}
The left side does not depend on the sampled list. Averaging the right side and applying~\eqref{x:none} and~\eqref{x:measure} proves~\eqref{i:exchange}. Section~\ref{i:goal} gives~\eqref{R} with coefficient~\eqref{i:coefficient}.
\end{proof}

Section~\ref{j:sec} now gives the curvature bound and the fluctuation estimates. This completes the proof of Theorem~\ref{th:main}.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:00:39</summary>

````text
<current_time_reminder>It is 2026-12-13 14:00:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:00:44*

````text
exec
await eval(load("reviewbuild"))(6200);await eval(load('b'))('pdftotext -layout -f 118 -l 119 out/planar.pdf - | tail -22; grep -on "p_[01]" src/doubling.tex||:; grep -nE "(Underfull|Overfull|Warning)" out/planar.log|head')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.2 seconds
Output:

planar words 47212 lines 5315 labels 599
Output written on planar.pdf (120 pages, 1118411 bytes).
Pages:           120
File size:       1118411 bytes
24:\newlabel{th:main}{{A}{1}{Fluctuations and curvat
25:\newlabel{main:size}{{1.1}{1}{Fluctuations and cu
26:\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu
41:\newlabel{fig:chord}{{1}{3}{The outer chords have
60:\newlabel{b:length}{{2.1}{6}{Passage times and cr
111:\newlabel{fig:arms}{{2}{11}{The graph after cont
179:\newlabel{u:record}{{6.2}{20}{A sequence of coun
220:\newlabel{fig:tilt}{{3}{25}{Extension in the ori
298:\newlabel{fig:cone}{{4}{35}{A switch in scaled c
332:\newlabel{fig:widths}{{5}{40}{The widths in~\eqr
522:\newlabel{fig:pairs}{{6}{69}{A pair charged by b
547:\newlabel{fig:layers}{{7}{72}{The experiment in 
588:\newlabel{j:dyadic}{{23.14}{78}{Comparison on su
589:\newlabel{j:log}{{23.15}{78}{Comparison on succe
590:\newlabel{main:shape}{{23.16}{78}{Comparison on 
606:\newlabel{fig:jump}{{8}{80}{The same piece in th
688:\newlabel{fig:forcing}{{9}{92}{A pair witnessing
708:\newlabel{fig:offset}{{10}{95}{Three radii in~\e
772:\newlabel{fig:target}{{11}{106}{Controlling the 
794:\newlabel{fig:four}{{12}{110}{The crossings for 
816:\newlabel{fig:splice}{{13}{114}{Splicing at a co
838:\newlabel{fig:nested}{{14}{117}{Two radii, with 

                                                       
                          E 1{j∗ ≤J} Zo,ō ϕ(∆/Q)
                                   = 12 E 1{j∗ ≤J} Zo,ō ϕ(∆/Q) − ϕ(∆′ /Q) .
                                                                           
31 Choosing the exchange without bias                                                       119


On success |∆′ − ∆| ≤ 4Qrj∗ , and Qr /Q ≤ C(r/n)1/10 ≤ Cn−h0 /80 by (14.3) and (28.9). The
Lipschitz bound and summation over pairs give


                             E [Zo,ō ϕ(∆/Q)] ≤ Cn−h0 /80 m(1) + m(j∗ = J + 1) .
                      X

                      o,ō

The left side does not depend on the sampled list. Averaging the right side and applying (31.13)
and (31.1) proves (24.21). Section 24.5 gives (22.9) with coefficient (24.22).

   Section 23 now gives the curvature bound and the fluctuation estimates. This completes the
proof of Theorem A.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:00:47</summary>

````text
<current_time_reminder>It is 2026-12-13 14:00:47 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:00:54 UTC

I’ve checked the page layouts and caught two old symbols in the denominators of the scale comparison in Section 18. Both now use the same exponents as the numerators. The last part of the proof spills onto a short page, so I’m tightening that section while keeping the cancellation calculation visible.

*Tool call — 2026-12-13 14:00:57*

````text
exec
await eval(load('b'))("sed -n '18,74p;85,112p;171,218p' src/exchange.tex; sed -n '194,215p;229,245p' src/match.tex",2870)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3608)
Total output lines: 172

The swap cancels terms in~\eqref{i:exchange}. The change lets us count how often a swap is possible. We will swap at the first successful radius in decreasing order. For this to be an involution the swap must preserve every earlier failure.

\subsection{Interval tests invariant under swaps}

Extend by independent layers as in Section~\ref{l:sec}, identifying the intervals~$I$ of~\eqref{l:shell}. For~$E(I,r)$ require in both samples after \emph{any subset} of the swaps~$\sigma_l$ with~$l\in\mathcal D$, $l\le r$,
\begin{equation}\label{x:test}
 Z_I\le Z\chi(h_I,r)^\lambda\,.
\end{equation}
Include the empty subset. For the single layer from the central cut to the next, impose this also on every modified version used in~\eqref{i:short}, computed in each such arrangement. Write
\begin{equation}\label{x:split}
 E_r=\bigcap_I E(I,r)=A_r\cap B_r\,,
\end{equation}
where~$A_r$ uses the intervals in~$|u|\le h$ and~$B_r$ the others. The boundaries~$\pm h$ are division points for large~$n$. The test~$A_r$ uses all heights there and is invariant under every indicated swap since the swaps are commuting involutions.

\begin{lemma}\label{x:freq}
For every~$\delta_1,D'>0$ there is~$Z$ such that with probability at least~$1-C n^{-D'}$ every pair of sites passes~$E_r$ on at least a fraction~$1-\delta_1$ of~$\mathcal D$. The choice of~$Z$ is independent of the fixed transverse bound~$D$.
\end{lemma}

\begin{proof}
For fixed sites and~$I,r$ there are at most~$C(1+r/h_I)$ arrangements on~$I$. Only dyadic radii at least~$h_I$ matter, also for the intervals at distances~$[0,L]$. Each arrangement has product law. Omitting modifications put
\begin{equation}\label{x:U}
 U_I=\sup_{r\in\mathcal D}\chi(h_I,r)^{-\lambda/2}
      \max_{\text{arrangements for }r,\ \text{both samples}} Z_I\,.
\end{equation}
Lemma~\ref{l:one} gives a uniform stretched exponential tail by summing
\begin{equation*}
 C(1+r/h_I)\exp\big(-c z^\omega \chi(h_I,r)^{\lambda\omega/2}\big)
\end{equation*}
over dyadic radii. The~$U_I$ are independent and a failure requires~$U_I>Z\chi(h_I,r)^{\lambda/2}$. Repeat the proof of Lemma~\ref{l:freq} with exponent~$\lambda/2$ and sum over site pairs.

For~$h_I=L$ the threshold in~\eqref{x:test} is at least~$n^{\lambda(1/20-h_0/4)}$. The polynomially many modifications in all arrangements have product marginals, so Lemma~\ref{l:one} excludes their failures with overwhelming probability.
\end{proof}

\subsection{The success test}

Let~$\mathcal F_r$ be the sigma field outside the two holes~$\mathcal H_r$, including exterior heights at the same times. Let~$J_r$ require
\begin{enumerate}
\item All four assignments~$(k,k')$ are confined.
\item The exterior arrays match for the two assignments with each fixed second index~$k'$.
\item At each fixed first index~$k$, the values of~$\Delta$ for the two choices of~$k'$ differ by at most~$4 Q_r$.
\end{e
… [8630 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:00:57</summary>

````text
<current_time_reminder>It is 2026-12-13 14:00:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:01:16*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await M('match',[[S`We leave a band of unchanged layers next to each face, where an intersection of paths will convert that approximation into an exact identity. To decide where to exchange intervals we will need the identity even when part of the interior is subsequently replaced.`,S`In an unchanged band next to each face, an intersection will turn this approximation into an identity. To choose the exchange we need the identity to survive a later replacement in the interior.`],[S`Relative`,S`Relative`,0],[S`Cut a short interval out of each of two samples. Our aim is to make the exterior costs on its faces agree up to additive constants.`,S`Cut an interval out of each of two samples. We want the exterior costs on its faces to agree up to additive constants.`],[S`In sample~$k'$ use an ordinary minimum from the same height at~$-h$ to the rounded equal transverse height at~$h$. This costs at most~$\delta_r$ by the short upper bound and stays within~$\delta_r$ by motion. Adjust the part from~$h$ to~$1/8$ to reach the original site there at extra cost at most~$\delta_r$.`,S`In sample~$k'$ join the same site at~$-h$ to the rounded equal transverse height at~$h$. By the short upper bound and motion a minimizer costs at most~$\delta_r$ and moves at most~$\delta_r$. Adjust the piece up to~$1/8$ to rejoin the walk there at extra cost at most~$\delta_r$.`],[S`Correct the first endpoint using the minimum to the same site at~$-7/16$ and the last using the minimum from the same site at~$7/16$. This costs at most~$\delta_r$ extra by Proposition~\ref{l:compact}.`,S`Correct the endpoints by minimizing up to the old site at~$-7/16$ and from the old site at~$7/16$. By Proposition~\ref{l:compact} this costs at most~$\delta_r$ extra.`],[S`Use Proposition~\ref{v:main} eight times with test exceptions below~$\eta/8$. Given passing inputs, independent fresh choices give simultaneous success for some entries of the eight lists with probability at least~$2^{-8}$. Each fixed combination acts on disjoint coordinates across constructions, hence has bounded joint density. A uniform choice from the product of the lists succeeds with probability at least~$2^{-8}$ divided by the product of their size bounds. Any witnesses for these inputs give this lower bound, with the same changes working for every admissible completion.`,S`Apply Proposition~\ref{v:main} eight times with exceptions below~$\eta/8$. Given passing inputs, with probability at least~$2^{-8}$ the independent fresh choices yield a successful entry on each list. Every fixed combination acts on disjoint coordinates, so has bounded joint density. Uniform selection succeeds with probability at least~$2^{-8}$ divided by the product of the list size bounds, with the same changes for every admissible completion.`],[S`\ref{y:main}]


Given~$\xi$`,S`\ref{y:main}]
Given~$\xi$`]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:01:16</summary>

````text
<current_time_reminder>It is 2026-12-13 14:01:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:01:41*

````text
exec
let M=eval(load('multiEdit')),L=eval(load("onelines")),S=String.raw
await L('exchange',[[S`Lemma~\ref{l:one} gives a uniform stretched`,S`Summing the bounds~$C(1+r/h_I)\exp(-c z^\omega \chi(h_I,r)^{\lambda\omega/2})$ from Lemma~\ref{l:one} over dyadic radii gives a uniform stretched exponential tail. The~$U_I$ are independent and a failure requires~$U_I>Z\chi(h_I,r)^{\lambda/2}$. Repeat the proof of Lemma~\ref{l:freq} with exponent~$\lambda/2$ and sum over site pairs.`,5],[S`For any~$\eta_1>0$, for sufficiently`,S`Given~$\eta_1>0$ take~$B$ sufficiently large. For fixed sites and~$r$, with probability at least~$1-\eta_1$ both tests pass,`],[S`Here~$h_I=r/2$`,S`Since~$h_I=r/2$ or~$r$, failure of~$P_r$ requires~$U_I>Z 2^{B\lambda/2}$ on one of the four intervals. This probability tends uniformly to zero. By~\eqref{x:density} the mean failure probability after the change is at most~$C_\Xi\PP(P_r^c)$. Use Markov's inequality.`],[S`Define~$K_r$ on the input`,S`Let~$K_r$ require that after~$\Xi_r$ both~$G_r^0$ and~$P_r$ hold and each sample's exterior arrays match its original ones. Since~$\Xi_r$ and the arrays use no data in the holes, $\PP_\Xi(K_r)$ is~$\mathcal F_r$-measurable. Set`,2],[S`The four assignments are then confined.`,S`All four assignments are then confined. Arrays with common second index match the same original arrays, and~\eqref{y:drop} gives the~$4Q_r$ bound. This proves~$J_r$ for almost every completion with~$A_r$, hence~$G_r^0$ after the change. Requiring~$P_r$ as well loses at most~$p_*/2$ by~\eqref{x:safe}. Thus~$L_r$ holds except on a fraction below~$0.1$.`],[S`On~$\mathcal U\cap L_r$, conditional`,S`On~$\mathcal U\cap L_r$, conditionally on the input, the following hold after~$\Xi_r$ with probability at least~$p_*/2$, up to null sets.`],[S`\item $G_r$ holds after`,S`\item $G_r$ holds.`],[S`\item The two vectors~\eqref{y:vector}`,S`\item Both vectors~\eqref{y:vector} in the original assignments are unchanged.`],[S`\item For every~$s\in\mathcal D$ with`,S`\item For~$s\in\mathcal D$, $s\ge 2^B r$, the indicators of~$L_s$ and~$G_s$ are unchanged.`],[S`For~$s\ge2^B r$ the changes`,S`For~$s\ge2^B r$ the changes lie in~$\mathcal H_s$ since~$2^{1-B}\le h$ and~$W_r\le W_s$ (Figure~\ref{fig:nested}). Thus~$\mathcal F_s$ is untouched. Each affected interval test of~$A_s$ holds before and after the change by~$P_r$. This preserves even a negative decision of~$A_s$, giving item~3 by~\eqref{x:G} and~\eqref{x:op}.`],[S`\caption{Two radii`,S`\caption{Two radii, enlarged near the center. The swap interchanges the whole rectangle~$\mathcal C_r$. The change acts only in the four shaded portions, outside~$\mathcal H_r$ and inside~$\mathcal H_s$. For an earlier decision at~$s$ all exterior data remain intact and~$P_r$ covers the four affected interval tests.}\label{fig:nested}`],[S`To allow arbitrarily large spacing`,S`Partition decreasing~$\mathcal D$ into blocks of~$2B$ radii, discarding the last incomplete block. Draw one of the first~$B$ entries uniformly and independently in each block, independently of the samples. This ensures the spacing with~$J\ge c_B\log n$. For each pair in~$\mathcal U$ the expected number of failed~$L$ tests is at most~$0.1|\mathcal D|/B\le J/4$. The exponential bound for independent indicators gives, averaging over lists,`]])
await eval(load("reviewbuild"))(6200);await eval(load('b'))('pdftotext -layout -f 118 -l 119 out/planar.pdf - | tail -24')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.3 seconds
Output:


planar words 47091 lines 5308 labels 599
Output written on planar.pdf (119 pages, 1117133 bytes).
Pages:           119
File size:       1117133 bytes
24:\newlabel{th:main}{{A}{1}{Fluctuations and curvat
25:\newlabel{main:size}{{1.1}{1}{Fluctuations and cu
26:\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu
41:\newlabel{fig:chord}{{1}{3}{The outer chords have
60:\newlabel{b:length}{{2.1}{6}{Passage times and cr
111:\newlabel{fig:arms}{{2}{11}{The graph after cont
179:\newlabel{u:record}{{6.2}{20}{A sequence of coun
220:\newlabel{fig:tilt}{{3}{25}{Extension in the ori
298:\newlabel{fig:cone}{{4}{35}{A switch in scaled c
332:\newlabel{fig:widths}{{5}{40}{The widths in~\eqr
522:\newlabel{fig:pairs}{{6}{69}{A pair charged by b
547:\newlabel{fig:layers}{{7}{72}{The experiment in 
588:\newlabel{j:dyadic}{{23.14}{78}{Comparison on su
589:\newlabel{j:log}{{23.15}{78}{Comparison on succe
590:\newlabel{main:shape}{{23.16}{78}{Comparison on 
606:\newlabel{fig:jump}{{8}{80}{The same piece in th
688:\newlabel{fig:forcing}{{9}{92}{A pair witnessing
708:\newlabel{fig:offset}{{10}{95}{Three radii in~\e
772:\newlabel{fig:target}{{11}{106}{Controlling the 
794:\newlabel{fig:four}{{12}{110}{The crossings for 
812:\newlabel{fig:splice}{{13}{113}{Splicing at a co
838:\newlabel{fig:nested}{{14}{117}{Two radii, enlar

 [9] D. Elboim, Small ball probabilities for the passage time in planar first-passage percolation,
     arXiv:2406.10971v2 (2025).

[10] C. R. Hobby and J. R. Rice, A moment problem in L1 approximation, Proc. Amer. Math.
     Soc. 16 (1965), 665–670.

[11] A. Jacquet, Geodesics cross any pattern in first-passage percolation without any moment
     assumption and with possibly infinite passage times, arXiv:2310.04091 (2023).

[12] H. Kesten, Aspects of first passage percolation, in École d’Été de Probabilités de Saint-Flour
     XIV–1984, Lecture Notes in Math. 1180, Springer, 1986, 125–264.

[13] C. M. Newman and M. S. T. Piza, Divergence of shape fluctuations in two dimensions, Ann.
     Probab. 23 (1995), 977–1005.

[14] F. Rassoul-Agha, X. Shen, R. Zhang and G. Zheng, Coalescence and fluctuations of
     O’Connell–Yor polymers via the free-energy correlation profile, arXiv:2609.02064 (2026).

[15] J. van den Berg and H. Kesten, Inequalities with applications to percolation and reliability, J.
     Appl. Probab. 22 (1985), 556–569.

[16] Y. Zhang, Shape fluctuations are different in different directions, Ann. Probab. 36 (2008),
     331–362, arXiv:math/0512537.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:01:44</summary>

````text
<current_time_reminder>It is 2026-12-13 14:01:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:01:47*

````text
exec
await eval(load('bv'))([1,78,118],760,'planar')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:




````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:01:48</summary>

````text
<current_time_reminder>It is 2026-12-13 14:01:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:01:57*

````text
exec
await eval(load('b'))("pdftotext -layout out/planar.pdf out/tfinal.txt; python3 - <<'PY'\nimport re,xml.etree.ElementTree as ET,subprocess\nroot=ET.fromstring(subprocess.check_output(['pdftotext','-bbox-layout','out/planar.pdf','-']))\nfor i,t in enumerate(root.findall('.//{*}page'),1):\n words=t.findall('.//{*}word');\n for w in words:\n  if w.text=='Figure':print(i,int(float(w.get('xMin'))),int(float(w.get('yMin'))))\n if i>2:\n  y=max(float(w.get('yMax')) for w in words)\n  if y<657:print('low',i,int(y))\nPY\nrg 'warn|bad|[Oo]verfull' -i out/planar.log|tail -3; grep -onE '.{0,14}((\\W|[0-9])e\\^\\{|\\be\\^[a-zA-Z]|\\\\Var\\b[^[]).{0,15}' out/planar.tex|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
  File "/home/scott/miniforge3/lib/python3.13/xml/etree/ElementTree.py", line 1348, in XML
    parser.feed(text)
    ~~~~~~~~~~~^^^^^^
xml.etree.ElementTree.ParseError: not well-formed (invalid token): line 515, column 88
\inf@bad=\count193
Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
89:eMathOperator{\Var}{Var}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:01:59</summary>

````text
<current_time_reminder>It is 2026-12-13 14:01:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:02:08*

````text
exec
store("figcoords",String.raw`async()=>await eval(load('b'))("pdftotext -layout out/planar.pdf out/tfinal.txt; python3 - <<'PY'\nimport re,xml.etree.ElementTree as ET,subprocess\nroot=ET.fromstring(re.sub(b'[\\x00-\\x08\\x0b-\\x1f]',b'',subprocess.check_output(['pdftotext','-bbox-layout','out/planar.pdf','-'])))\nfor i,t in enumerate(root.findall('.//{*}page'),1):\n words=t.findall('.//{*}word');\n for w in words:\n  if w.text=='Figure':print(i,int(float(w.get('xMin'))),int(float(w.get('yMin'))))\n if i>2:\n  y=max(float(w.get('yMax')) for w in words)\n  if y<657:print('low',i,int(y))\nPY\npdffonts out/planar.pdf |head -12")`)
await eval(load("figcoords"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

3 75 324
11 75 190
24 75 458
25 75 221
35 75 557
35 88 650
40 75 496
40 396 615
69 75 208
69 495 409
low 70 656
72 75 490
80 75 199
80 284 510
92 75 200
93 397 78
95 75 199
low 105 643
106 75 225
110 75 301
110 464 518
111 218 291
111 256 510
112 275 469
113 75 185
113 250 578
117 75 205
name                                 type              encoding         emb sub uni object ID
------------------------------------ ----------------- ---------------- --- --- --- ---------
FJMSNK+LMRoman17-Regular             Type 1            Custom           yes yes yes     12  0
IGQHZS+LMRoman10-Bold                Type 1            Custom           yes yes yes     13  0
UULTMP+LMRoman10-Regular             Type 1            Custom           yes yes yes     14  0
YAFJTT+LMMathItalic10-Regular        Type 1            Custom           yes yes yes     15  0
UWSOVB+LMRoman7-Regular              Type 1            Custom           yes yes yes     16  0
KZPPCF+LMMathItalic7-Regular         Type 1            Custom           yes yes yes     17  0
XTFAEX+LMRoman12-Bold                Type 1            Custom           yes yes yes     19  0
NIBMXX+MSBM10                        Type 1            Builtin          yes yes yes     20  0
YJRPZO+LMRoman8-Regular              Type 1            Custom           yes yes yes     21  0
NRFBOQ+LMMathItalic8-Regular         Type 1            Custom           yes yes yes     22  0

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:09</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:02:16*

````text
exec
store("figlist",[[3,154,367],[11,69,238],[25,70,268],[35,388,602],[40,307,538],[69,69,252],[72,293,532],[80,69,245],[92,69,241],[95,69,247],[106,69,257],[110,69,352],[113,69,228],[117,69,254]])
store("viewfiglist",`async(a,b,s=1.17)=>{for(let [p,t,e] of load("figlist").slice(a-1,b))await eval(load('figv'))("planar",p,t,e,s,"out")}`)
await eval(load("viewfiglist"))(1,7,1.3)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:








````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:16</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:02:21*

````text
exec
await eval(load("viewfiglist"))(8,14,1.3)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:








````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:21</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:02:33*

````text
exec
await eval(load('b'))(`python3 tests/pdfcheck.py out/planar.pdf; grep -onE '.{0,14}((\\W|[0-9])e\\^\\{|\\be\\^[a-zA-Z]|\\\\Var\\b[^[]).{0,14}' out/planar.tex|head; python3 tests/notation.py out/planar.tex|head -4; grep -n -iE 'warning:|Missing character|box \\(.*pt|^!' out/planar.log |head; python3 tests/textlint.py |grep -E '^(bad|cont|comma)' | head; cat ../rewrite/PLAN.md|head -15; python3 - <<'PY'
from pathlib import Path
import re
s=Path('out/planar.tex').read_text()
t=Path('freeze/v1/planar.tex').read_text()
for i,src in enumerate([t,s]):
 print(i,{env:src.count(r'\\begin{'+env+'}') for env in ['maintheorem','theorem','proposition','lemma','corollary','definition','proof','figure']})
def ls(t):return set(re.findall(r'\\\\label\\{([^}]+)\\}',t))
print('removed',ls(t)-ls(s),'added',ls(s)-ls(t))
print('old macros',re.findall(r'\\\\[sS]d\\b|(?:^|[^a-zA-Z])e\\^\\{',s))
PY`);await eval(load('xrefbook'))("planar","short2");await eval(load("checkbk"))(load("bsh8")+" front road channels match exchange")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

out/planar.pdf 119 pages, 876 named destinations, Counter({'good': 1410, 'urls': 12})
23 em or fewer chars on last line of a page [(1, '1'), (2, '2'), (6, 'e'), (18, 'T (0, (n, ⌊nt⌉)).'), (20, '2u'), (24, 'Q'), (26, 'as P(P1 = υ) = 0.'), (30, 'width restriction.'), (31, '(log log n)4'), (36, '|y−a0 |≤3l'), (37, 'take L = ⌈(log n)16 ⌉.'), (48, 'depending on ϵ.'), (51, 'This gives (17.5).'), (54, 'One can take β− ≥ 1/10.'), (55, 'preceding estimate.'), (58, 'prescribed paths.'), (62, 'Ql'), (67, 'Q/(20 m).'), (69, '\x01'), (74, 'Q                     Q')]
Possible artifacts []
p2 links to sections [1, 6, 8, 12, 16, 18, 21, 23, 28, 30, 32, 36, 39, 43, 45, 48, 50, 53, 57, 61, 65, 71, 74, 79, 83, 89, 93, 99, 103, 107, 114, 119]
short pages []
bad links []
89:eMathOperator{\Var}{Var}
out/planar.tex 5308 lines
Probabilistic operators Counter({'\\E': 116, '\\PP': 71, '\\Var': 15, '\\Cov': 5})
Unused macros
Every variance occurrence:
Planned rewrite after the final lattice version
=============================================

The author wants a compact beautiful public-facing rewrite of growth.tex (isotropic setting), no draft tag and no 'sd'. Keep 9 sections, close to 25pp, main result/any constants and inputs unchanged. Check every original label, strengthen clarity where the formalization ledger identified a subtlety. Do not edit the pinned version, other Lean files or research archive entries. This manuscript gets its own version after finishing the lattice paper. Write for probabilists. No new research. No independent review of this new paper was requested. No attribution line specified. Use existing palette, thin head rule, 11pt Latin Modern. All math diagrams drawn inside document with TikZ.

Read all 837 lines of the pinned manuscript (sha256 2b8d81a4c56c36b61d931f4c1be9f2c800199c5ed0b1d85dd019cba59f1046ce, see ../growth-v2.inventory) and the existing findings from the other project reported in lean/ledger/{FINDINGS,DEVIATIONS}.md on 2026-12-13. R1 R2 R3 are already-existing reports on that file. No audit of another project performed. Loci below refer to that pinned copy.

§1. Strongest tool for introduction is expected square difference ≤ C(1+|a-b|) and a heuristic two-line calculation q² ≤ C sqrt(nq). Present proof bottleneck as making a fast passage that only one source can reach cheaply, then controlling contacts by measuring arrival times. State upper theorem within half page. Background including AB's exponent and conditions (check primary source). Keep inspiration RSZZ credit. No lower bound implied in constant-density case. Define norm \ps, use variance Var(T_s) with parentheses, explain deduction by integration of tails/elementary comparison in a line. State C>0. Justify measurability and equivalence distance/speed arguments concisely before use. Natural T vs d, Sigma_n, deterministic m,M. Avoid conflicting preamble macro \Sd. Define the strip including closed face layer. Do not confuse dis
… [4074 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:34</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:02:39*

````text
exec
await eval(load('checkpages'))(78,98,161)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:






















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:39</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:02:44*

````text
exec
await eval(load('checkpages'))(99,119,166);text([load('epfreeze'),load('otsarchive')])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:






















["async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")","async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:44</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:44 UTC.</current_time_reminder>
````

</details>

---

### Scott — 2026-12-13 14:02:49 UTC

The lean agent reports that the last part of the paper is a bit terse. I want you to consider expanding it, but not too much. Maybe an extra 10-20 pages? He writes:   - The draft's §§24–31 are terse. The readers found no mathematical error, but they list 47 steps there that are informal or
    not written out. The heaviest: 
    - the hypotheses of i:equal are informal, and three sections consume it;
    - some statements quantify over uncountably many objects inside a probability;
    - lexicographic minimizers are assumed to be attained and almost surely unique, without proof;
    - the first-success involution is written only as a remark.

<details><summary>Context added by the Codex harness — 2026-12-13 14:02:49</summary>

````text
<current_time_reminder>It is 2026-12-13 14:02:49 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:02:58 UTC

I’ll fold this into the final lattice draft. I’ll find the readers’ 47 items, check them against the current text, and aim for 10–20 additional pages in Sections 24–31. I’ll give the matching hypotheses, measurability, minimizer selection and first-success involution explicit statements and proofs.

*Tool call — 2026-12-13 14:03:00*

````text
exec
text([load("ff"),load("ep")]);await eval(load('ff'))("pwd; git status --short --branch; git log -6 --oneline; cat AGENTS.md|head -85; ls -1; ls -d /home/scott/data/fpp*; ls lean/ledger; rg -n -l 'i:equal|first.success involution|47 steps|[Uu]ncountably' --glob '!research/**' --glob '!*.tex' | head -55")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}"]
/home/scott/FPP-fluctuations
## main...origin/main
80192e7 Link the first planar manuscript to its corrections and restore two section references
701e49d Correct the second difference factor and clarify the order of exponents for archived drafts
9c90143 HQ: status refresh 13:34 UTC
713c3f8 HQ: status refresh 13:32 UTC
46c45ba HQ: status refresh 13:30 UTC
a1c71dd HQ: status refresh 13:28 UTC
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
  uncommitted, and stops at its stop condition or 
… [4962 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:05:53</summary>

````text
<current_time_reminder>It is 2026-12-13 14:05:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:05:57*

````text
exec
text([load("ff"),load("ep")]);await eval(load('ff'))("pwd; git status --short --branch; git log -6 --oneline; ls -1; ls -d /home/scott/data/fpp*; ls lean/ledger; rg -n -l 'i:equal|first.success involution|47 steps|[Uu]ncountably' --glob '!research/**' --glob '!*.tex' | head -55",1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}"]
/home/scott/FPP-fluctuations
## main...origin/main
80192e7 Link the first planar manuscript to its corrections and restore two section references
701e49d Correct the second difference factor and clarify the order of exponents for archived drafts
9c90143 HQ: status refresh 13:34 UTC
713c3f8 HQ: status refresh 13:32 UTC
46c45ba HQ: status refresh 13:30 UTC
a1c71dd HQ: status refresh 13:28 UTC
AGENTS.md
CLAUDE.md
README.md
docs
hq
lean
paper
research
/home/scott/data/fpp-lean
/home/scott/data/fpp-review
/home/scott/data/fpp-timestamps
DECISIONS.md
DEVIATIONS.md
ERRATA.md
FINDINGS.md
landings.jsonl

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:05:57</summary>

````text
<current_time_reminder>It is 2026-12-13 14:05:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:04*

````text
exec
await eval(load('b'))('if [ ! -e edit/pre47 ]; then mkdir -p edit/pre47/src; cp out/planar.{tex,pdf,aux,log,json,toc} edit/pre47/; cp out/tfinal.txt edit/pre47/; for f in 00 $(cat layout); do cp src/$f.tex edit/pre47/src/; done; fi; ls -l edit/pre47; tail -12 layout; cat notes/count.md',1900)
await eval(load('ff'))(`git fetch origin main --quiet; git log -4 --oneline origin/main; ls /home/scott/data/fpp-review; ls /home/scott/data/fpp-lean; rg -l 'i:equal|first.success involution|47 steps|[Uu]ncountably' /home/scott/data/fpp-{lean,review} -g '*.md' -g '*.tsv' --no-ignore -g '!**/research/**' -g '!**/.lake/**' | head -55`,1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.9 seconds
Output:

total 2060
-rw-r-----+ 1 scott scott   89916 Dec 13 14:06 planar.aux
-rw-r-----+ 1 scott scott    3758 Dec 13 14:06 planar.json
-rw-r-----+ 1 scott scott   41870 Dec 13 14:06 planar.log
-rw-r-----+ 1 scott scott 1117133 Dec 13 14:06 planar.pdf
-rw-r-----+ 1 scott scott  414300 Dec 13 14:06 planar.tex
-rw-r-----+ 1 scott scott   14442 Dec 13 14:06 planar.toc
drwxr-x---+ 2 scott scott    4096 Dec 13 14:06 src
-rw-r-----+ 1 scott scott  412772 Dec 13 14:06 tfinal.txt
stability
response
smoothing
identity
layers
approach
encounters
marks
channels
match
exchange
bibliography
09:34 UTC. New observation improving Encounters v1 Theorem B. To bound E|E|^j ≤ n^epsilon for ALL fixed j, offset each terminal grid z by u=r ceil(o_1/r)+2r in [o_1+2r,o_1+3r), still u−4r≤o_1. Transverse coordinate multiple floor W_r nearest line through o; use all z. Original witnesses satisfy E_z(C0) at good radius by l:center and l:ends with fixed C0. Choose test G_z in e:moment after C0 at arbitrarily small fixed failure probability. Per given o the weight sets for tests G_z at dyadic r are disjoint [o1+2r,o1+4r], independence. Union/fraction over o with arbitrarily high n^−D. Use terminal range n^{.95+θ/10}..n^{.95+θ/5}, θ small after j,ε and original λ; Z frequency holds with required constants and poly log motion etc. Therefore E|E|^j≤C_j (n^{2θ/5}log n)^j+o(1). Uniform prices. This removes old rare event and moving geometry to terminal range. For o:many first show probability of any encounter with δ many failures ≤ n^−c by same C8 chain as original (without terminal level). Apply Cauchy. For Marks late, diameter and other rare events simply apply Cauchy times |E| to arbitrary events of polynomially small probability. No restoration needed at finest scales. Conditional estimates for parent->child unchanged. Need adjust encounter formulation φ R_* motion bound endpoint when s_*=r n^υ+cut small and 2 s_* ≤R_*.
09:40. src/layers, approach, encounters written. Earlier label references exactly b:product e:trial for layered at all s multiple L between L,N_*, use g:trial and h:pinned. l:lin,...up costs for interval h_I≤2N_* with l:sub all offsets log H, Z_I local stretched exp. l:shell, l:weight Z_r about o, l:freq all sites with q fraction at l:radii choose Z after D,δ,λ1,λ2. l:joined and l:joint for lengths in any fixed enlargement when Z_r bounded and beyond center, proof sum cross annuli uses γ. l:compact fixed B square, α=ρ/2, L≤r≤N_*/(2B) all heights & motion, holder min at separation ≥1/B (incl change endpoint). l:short deterministic extension just after Lemma holds optional shift and short negative arbitrary visits within time v; ordinary minimum equal rounded bounded y upper via short, neighborhoods unchanged. l:ends polynomial locations bounded-cost connections polylog Q_L. l:whole q-terminal all s0≤l at ordinary walks slack polylog Q_s0 primed; unprimed up to n. l:center deterministic contraction using Z_r alone, with inpu
… [4231 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:06</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:12*

````text
exec
store("planread",`async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:"source /home/scott/data/fpp-lean/env.sh && "+cmd,workdir:"/home/scott/data/fpp-lean/notes/plan",max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}`)
await eval(load("planread"))(`ls -lh planar; rg -n -i 'terse|informal|47|equal|unique|measure|involution' PLANAR.md; wc -l planar/map-G*.md`)
await eval(load('b'))('wc -wl src/{identity,layers,approach,encounters,marks,channels,match,exchange}.tex; cat notes/v2read.md | tail -7',950)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

total 540K
-rw-r-----+ 1 scott scott 5.7K Dec 13 12:53 READER-BRIEF.md
-rw-r-----+ 1 scott scott  73K Dec 13 12:52 labels.json
-rw-r-----+ 1 scott scott  53K Dec 13 13:12 map-A.md
-rw-r-----+ 1 scott scott  47K Dec 13 13:10 map-B.md
-rw-r-----+ 1 scott scott  44K Dec 13 13:10 map-C.md
-rw-r-----+ 1 scott scott  40K Dec 13 13:08 map-D.md
-rw-r-----+ 1 scott scott  38K Dec 13 13:13 map-E.md
-rw-r-----+ 1 scott scott  47K Dec 13 13:12 map-F.md
-rw-r-----+ 1 scott scott  49K Dec 13 13:27 map-G1.md
-rw-r-----+ 1 scott scott  58K Dec 13 13:39 map-G2.md
-rw-------+ 1 scott scott  68K Dec 13 12:52 planar_stmts.json
36:  (`Measure.pi` of `gaussianReal`). The Gaussian library that Mathlib lacks at the pin (drift shift, derivatives under `E`,
43:- **Estimate.** About 10 hours from Scott's go to the four seals at the lattice campaign's measured throughput (§9),
45:- **Main risks.** The response formula: the draft is terse in §§24–31, and the readers list 47 informal or unstated steps
46:  there (none a mathematical error found so far). The heaviest are `i:equal` (informal hypotheses, used by three blocks),
47:  uncountable quantifiers inside probabilities (`v:main`, `y:main`, all lags), almost-sure uniqueness of lexicographic
48:  minimizers for every derived field, and the first-success involution (stated in the draft only as a remark).
71:Theorem `th:main` (planar l.127–147), under (U) (l.117–125). All constants depend only on the law. The
74:carriers. They will be elaborated transiently and audited against l.117–147 before Scott sees the final text.
114:theorem evariance_and_mean_passageTime_oneThird_of_useful (F : Measure ℝ≥0) [IsProbabilityMeasure F]
115:    (hexp …) (huse₀ …) (huse …) (P : Measure (Config 1)) [IsProbabilityMeasure P]
130:theorem measure_abs_passageTime_sub_gt_le_of_useful … :
195:measured ratio of the lattice campaign (0.39 Lean lines per TeX byte).
205:| G1 | identity, layers, approach, encounters | 61 | 2 | 37.2k (30–45k) | 11 | strip fields, refill laws, `apertureRefill` section integrals, BK/FKG | everything: layered walks, telescoping, `i:equal` (informal hypotheses), tests, moment induction, nested conditioning |
206:| G2 | marks, channels, matching, exchange | 90 | 7 | 37.3k (+20–30% risk on the matching geometry) | 10 | swaps as coordinate permutations (`infinitePi_map_piCongrLeft`), `measurePreserving_array_adaptive_swap` (to generalize), the quantile sampler of `IntCondition` | everything: marks and the reduction to `i:sumX/i:sumY/i:mass`, prescribed costs along curves (`v:main`), the four assignments and `y:main`, swap-invariant tests, availability of the change, the first-success involution and the cancellation |
225:- No Monge inequality in oblique strips (`corTime`) exists; P-A3 builds it, B and C consume it (map-A, map-B).
240:  lines (map-G2); `measurePreserving_array_adaptive_swap` generalizes to the first-success involution (map-G2).
308:hypotheses are informal: `i:equal
… [5191 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:12</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:15*

````text
exec
await eval(load("planread"))(`rg -n '^#{1,4} ' planar/map-G*.md; sed -n '303,324p' PLANAR.md`)
text([load("b"),load("br"),load("multiEdit"),load("onelines")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

planar/map-G2.md:1:# map-G2: planar.tex lines 4236-5169 (sections m:sec, v:sec, y:sec, x:sec)
planar/map-G2.md:27:## 1. Item table
planar/map-G2.md:29:### 1a. m:sec, "Where a layer contributes" (l.4236-4414)
planar/map-G2.md:54:### 1b. v:sec, "Prescribing a cost along a curve" (l.4415-4621)
planar/map-G2.md:80:### 1c. y:sec, "Matching two exterior problems" (l.4622-4924)
planar/map-G2.md:113:### 1d. x:sec, "Choosing the exchange without bias" (l.4925-5169)
planar/map-G2.md:144:## 1e. Objects Lean needs, with proposed carriers (task a)
planar/map-G2.md:191:## 1f. Dependency graph (task b)
planar/map-G2.md:222:## 1g. Exact maps, involutions and conditional laws (task c)
planar/map-G2.md:240:## 1h. Gaps, ambiguities and unstated steps (task d)
planar/map-G2.md:317:## 2. Hypothesis watch
planar/map-G2.md:338:## 3. Direction watch
planar/map-G2.md:350:## 4. Packets
planar/map-G2.md:373:## 5. Risks
planar/map-G2.md:406:## 6. Summary
planar/map-G1.md:1:# map-G1: planar.tex lines 3333-4234 (BLOCK G1: identity, layers, approach, encounters)
planar/map-G1.md:20:## 0. Main findings
planar/map-G1.md:40:## 1. Item table
planar/map-G1.md:111:## 1a. Objects Lean needs and proposed carriers (task item a)
planar/map-G1.md:140:## 1b. Dependency graph (task item b)
planar/map-G1.md:175:## 1c. Exact measure-preserving maps and conditional laws (task item c)
planar/map-G1.md:194:## 1d. Gaps, ambiguities and unstated steps (task item d)
planar/map-G1.md:262:## 2. Hypothesis watch
planar/map-G1.md:282:## 3. Direction watch
planar/map-G1.md:295:## 4. Packets
planar/map-G1.md:330:## 5. Risks
### Phase 4 — §§24–31 (the response formula): blocks G1, G2

Packets of `map-G1.md` §4 (11: LAYERED, TEL, OPTIONS, LTESTS, LCOMPACT, LWHOLE, MAKE, MOMENT, ENC-COUNT, ENC-RENEW,
ENC-MANY) and `map-G2.md` §4 (10: Repair, Mass, Change, Tubes, Assign, Compete, Splice, Swap, Avail, Cancel). Before any of
them, three statements are frozen with an Opus pre-audit, because three later blocks consume them and their source
hypotheses are informal: `i:equal` with an explicit two-sided transfer lemma, `v:main` as a measurable witness event, and
`y:main` with its full constant order.

Internal spine, fixed in Phase 0:
`h:response` ⇐ {`i:sumX`, `i:sumY`, `i:mass`, `i:exchange`} (l.3530–3545, a short assembly). Then
`i:sumX`, `i:sumY`, `i:mass` are proved in marks (§28) from layers, approach and encounters (§§25–27), and
`i:exchange` ⇐ `i:equal` (§24) + channels, matching and exchange (§§29–31).

Formalization rule for this phase: every "conditional on the exterior" object (`𝓕_r`, `G_r^0`,
`P_T`, `K_r`) is written by splitting the product space into the hole coordinates and the rest and
integrating over the hole coordinates explicitly (Fubini on `Measure.pi`). There is no abstract
conditional expectation. "Fresh randomness" is an extra independent product factor. The swaps `σ_r`
are coordinate permutations, and their law preservation is a `MeasurePrese
… [1152 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:15</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:18*

````text
exec
await eval(load('planread'))('sed -n \'194,261p\' planar/map-G1.md',4200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## 1d. Gaps, ambiguities and unstated steps (task item d)

- **D1 (3362) Attainment.** "Attainment and integrability follow as after (h:layer)." The tail argument of 3010 is for a
  full crossing. Here it must be redone for half-infinite problems: arrivals with +inf at missing sites, continuations with
  the unbounded linear terminal H_m=-delta y, options, and modified layers containing auxiliary weights. One line of TeX,
  about 300 lines of Lean (counted in row 4).
- **D2 (3371-3373) Monotone labels.** "Composition from ordered sets make D_i^A - D_i^B nondecreasing." This needs I_A
  entirely below I_B (h:spacing gives it) and a corollary: the difference of two min-plus compositions with a Monge kernel
  is monotone. `isMonge_of_isMinPlus` assumes real values and attained minima. At i>=1 all values are finite, which is
  enough; state the lemma only for i>=1, as the paper does.
- **D3 (3380) Truncation of z.** "In this coupling alone replace abs(z)>n^3 by the corresponding infinity." The proof of
  `i:tel` does not quantify the effect. It changes V_i^- only when a minimizer reaches heights near n^3, so it belongs in
  the C_D n^{-D} term via h:crude tails. About 150 lines; not stated.
- **D4 (proof of i:tel; 3438 "All choices are countable").** Joint measurability in (ω,b) and integrability of D_i^* on
  [-n^4,n^4] are not argued. Needed for Fubini (C4).
- **D5 (3462-3463) Uniqueness of lexicographic optimizers.** The text says "Distinct simple layered crossings use distinct
  sets of ordinary edges. Thus choices are unique almost surely." Two facts are missing: (i) the lexicographic minimum is
  attained, because secondary cost >= 1 per ordinary edge leaves finitely many candidates, and this is not said; (ii) the
  countable union over pairs of edge sets. "Share their continuation from every common vertex in a layer copy" also needs
  optimal substructure with prices at the ends.
- **D6 (3473) Common cut.** "A common cut means equality of the two transition sites, including equality of the final sites
  at m." This defines Y_o for walks that never meet before m. It is consistent, but the Lean definition must include the
  final cut explicitly.
- **D7 (3447-3456, 3457) Null sets of lags.** "Strictness conditions can always be taken up to null sets of the lag." The
  primary law may have atoms under (U), so ties D^A(y)=D^B(y)+b do occur, but only at countably many b for each sample.
  Equality statements such as row 15 then hold only for almost every v (3521). Lean must carry "for a.e. v" and then
  integrate.
- **D8 (3497-3503) Hypotheses of Prop i:equal are informal.** (1) "pass through these windows": the copy at a cut and the
  treatment of displaced options at cuts i and i+1 are not specified. (2) "interior costs ... agree, including the modified
  costs ... for each cutoff in the cell": this must include the auxiliary weights on the vacated band, and the slope-t line
  that defines K~ (t is c
… [3786 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:18</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:20*

````text
exec
await eval(load('planread'))('sed -n \'240,316p\' planar/map-G2.md',5100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## 1h. Gaps, ambiguities and unstated steps (task d)

No mathematical error found. The block is consistent, but very terse; these are the places a formalizer will stop.

1. (4249, 4253) "All statements are simultaneous" and "at any lag": uncountably many lags b. Needs an explicit reduction:
   after the height bounds, V_i^+-(b), V(b) are minima of finitely many functions constant or affine in b, so
   uniform-in-b bounds follow from finitely many comparisons. Unstated.
2. (4260) "Undo each fixed displacement by translating the future. This preserves the product law": requires that
   each fixed-cutoff modified layer (G1 Def i:options: translate down by d below the cutoff, auxiliary fill) is a
   coordinate map of iid inputs. "Fixed" = fixed option; the union over polynomially many options/heights is implicit.
3. (4271, 4289) "almost every lag": Lean statement form must be chosen (recommend: w.o.p., for all b outside a finite
   tie set). A ∀ᵐ b inside "with overwhelming probability" needs joint measurability in (sample, b).
4. (4296-4300) m:cut: infinite and clipped cutoffs are covered by one sentence; explicit case split needed.
5. (4301-4303) "A common vertex in a layer copy would allow exchanging the remaining prefixes with unchanged total
   charged cost": the charged cost involves labels/displacements; that the exchange respects them is not argued.
6. (4262, 4304, 4334) P_* is a polylog whose exponent grows (P_*' at 4262); B_0 and A_0 are fixed "accordingly".
   Lean needs a `Polylog` class with closure lemmas, and an explicit order: constants of m:uniform/m:lag, then B_0.
7. (4348-4350) "Otherwise the selected walks agree from a common edge ... Exactly one retained Y_o then equals one":
   uses uniqueness of lex minimizers and that two minimizers sharing an edge with a common free terminal coincide
   afterwards; not stated.
8. (4353-4357 vs 4362) (lambda_1, lambda_2, upsilon) are chosen twice: a temporary choice near 19/20 inside m:discard,
   then reset by m:radii. Keep them as separate parameters in Lean.
9. (4444-4449) v:main: "for every admissible choice of data some member" is not a measurable event as written; the
   paper's remedy ("one measurable event ensuring success for all data", 4449) should be the Lean statement:
   exists measurable E ⊆ input × fresh, ν(E_x) >= 1/2 on passing inputs, E implies ∀ data ∃ member. "Admissible data"
   = v:curves bounds with the fixed D, delta_0 and offsets in [-D,D]; not defined in one place.
10. (4489) "conditional change of Section q:test" is a coupling in q:test; the use here needs a map with fresh
    randomness, exterior fixed, per candidate box, and v:boxlow "with just this change" in every environment.
11. (4499-4501) candidate boxes overlap (grid floor(w), radius D_1 w); each candidate change is computed from the
    original field and only disjoint choices are combined. The combined change is the product of independent box
    conditioning
… [4470 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:20</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:06:24 UTC

I found both reader reports. They list 18 items in Sections 24–27 and 29 in Sections 28–31. I’ll track each one against the revised text and put the longer proofs where later sections depend on them.

*Tool call — 2026-12-13 14:06:25*

````text
exec
await eval(load("ff"))('cat AGENTS.md',1650)
await eval(load("b"))("cat src/identity.tex",4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2319)
Total output lines: 115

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
  state `DRAFT_SORRY` until it is se
… [19042 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:25</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:29*

````text
exec
await eval(load("b"))("head -130 src/response.tex; cat src/00.tex | head -105; rg -n 'h:crude|b:strips|secondary|h:layer|lexicographic' src/{basic,response,strips}.tex",3900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\contentsgroup{From the response formula to curvature}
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
The heights are integers. Both~$F$ and~$F_{N,q}$ are stationary. They are bounded above by a prescribed horizontal path and below by the free minimum with this tilt. For fixed~$C_0$ an exit at vertical distance above~$CN+v$ with tilted cost at most~$C_0N+c_2v$ has probability at most~$C\exp(-c_3(N+v))$ for large~$C$ and small~$c_2$ by~\eqref{b:t
… [12036 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:29</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:06:32*

````text
exec
await eval(load("b"))("sed -n '1,112p' src/match.tex; sed -n '1,68p' src/basic.tex",3750)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3963)
Total output lines: 180

\section{Matching two exterior problems}\label{y:sec}

Cut an interval out of each of two samples. We want the exterior costs on its faces to agree up to additive constants. Section~\ref{v:sec} gives only approximate control. In an unchanged band next to each face, an intersection will turn this approximation into an identity. To choose the exchange we need the identity to survive a later replacement in the interior.

\subsection{The four assignments}

Fix~$o,\bar o$ in~\eqref{i:sites} in two independent samples as in Section~\ref{i:match}. Identify their neighborhoods by translation, matching cuts and layer copies. For~$r$ in~\eqref{m:radii} use~$u=(v_1-o_1)/r$ and~$y=P(v-o)/W_r$ in each sample.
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

Call an assignment \emph{confined} if every walk in~\eqref{i:short} relative to its own ordinary minimum uses both windows~$\mathcal W_\pm$ and stays in~$|y|<D/2$ between them. Exterior arrays \emph{match} if arrivals~$D^J$ agree up to a constant for each~$J$ on~$\mathcal W_-$, and continuations~$H$ agree up to a constant on~$\mathcal W_+$. Require this for both lexicographic coordinates separately.

For confined systems with matching arrays and identical holes Proposition~\ref{i:equal} gives equality of the vectors
\begin{equation}\label{y:vector}
 (X_o,X_o^{\rm abs},Y_o,\Lambda_o)
\end{equation}
in physical units. Indeed all modified costs also agree on the relevant walks since~$d/W_r=o(1)$ and cutoffs translate with the centers. We use almost sure uniqueness of the selected walks.

\subsection{The required change}

We change weights outside the holes before making assignments, seeking the following for all four assignments and every admissible completion.
\begin{enumerate}
\item[(i)] The assignment~$(k,k')$ is confined and its ordinary minima satisfy
\begin{equation}\label{y:drop}
 |M_J^{k,k'}-(M_J^k-S_*)|\le1\,,\qquad J=A,B\,,
\end{equation}
for a common~$S_*$. The values on the right 
… [12150 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:32</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:06:57</summary>

**Checking tie-proof details**

**Formalizing interior-record transfer**

</details>

*Tool call — 2026-12-13 14:06:59*

````text
exec
text([load("te"),load("tx"),load("reviewbuild"),load("checkbk")])
await eval(load("b"))("cat src/marks.tex",3350)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (name,s)=>await eval(load(\"be\"))(\"src/\"+name+\".tex\",s)","async (name,s,mode=\">>\")=>await eval(load(\"bf\"))(\"src/\"+name+\".tex\",s,mode)","async (ms=7000)=>await eval(load('b'))(\"set -o pipefail; bash run.sh all | grep -v '^unused'; grep -nE 'label\\\\{(fig:|u:record|th:main|main:|b:length|j:dyadic|j:log)' out/planar.aux|cut -c1-52\",800,ms)","async (names=\"*\")=>await eval(load(\"b\"))(\"f=/home/scott/.codex/skills/exposition-standards/scripts; files=\\\"\"+names.split(\" \").map(w=>\"src/\"+w+\".tex\").join(' ')+\"\\\"; python3 $f/check_shape.py $files | grep -vE '  ok  |within' | tail -22; python3 $f/check_vocabulary.py $files | head -24\")"]
\section{Where a layer contributes}\label{m:sec}

Both the cost change and the first common cut in Section~\ref{i:sec} are supported on encounters. To prove this we locate the cutoff when moving the displacement changes the minimum.

Use primes for units at~$t'=t_q$, and recall~\eqref{h:tilts}. We will repeatedly use
\begin{equation}\label{m:units}
 Q_L/Q\le C n^{-1/200}\,,\qquad d/W\le C n^{-1/100}\,,\qquad
 c n^{\zeta_*/10}Q\le Q_N'\le C n^{\zeta_*/2}Q\,,
\end{equation}
by~\eqref{w:growth} at both slopes. In particular~$|\delta|d\le C Q_L$ for~$\delta=q-p$.

\subsection{Repair in one layer}

Use Definition~\ref{i:options} at any layer~$i$, extending cutoffs to~$|z|\le n^3$ and both infinities. All statements are simultaneous.

\begin{lemma}\label{m:optional}
With overwhelming probability each fixed option minimum differs from~$M_J$ by at most~$\mathcal L_n Q_L$ and at every lag
\begin{equation}\label{m:uniform}
 |V_i^\pm(b)-V(b)|\le \mathcal L_n Q_L\,.
\end{equation}
For fixed~$B_1$, optional walks of value at most~$M_J+(\log n)^{B_1}Q_L$ have heights in~$[-n^2,n^2]$ and transverse motion at most~$\mathcal L_n W_L$ in layer~$i$. Replacing this layer and removing the displacement gives ordinary walks of slack at most~$\mathcal L_n Q_L$, preserving heights before any displacement at~$i$ and after any displacement at~$i+1$.
\end{lemma}

\begin{proof}
Undo each fixed displacement by translating the future. This preserves the product law and changes the terminal price by at most~$|\delta|d$. Proposition~\ref{l:whole} with~$s_0=L$ and polynomial unions gives the height and motion bounds relative to each option minimum, since slack for the walk's own start is no larger. In these fields for all pairs at one layer of heights bounded by~$2n^2$ with transverse displacement at most~$\mathcal L_n W_L$, the minimum has absolute reduced cost at most~$\mathcal L_n' Q_L$ by~\eqref{l:sub} and~\eqref{g:upper}. Thus replacing the layer in either optimum, changing the displacement by at most~$d$, proves the minimum comparison. Reapply the bounds at enlarged tolerance to get the repair assertion.

For the lower bound in~\eqref{m:uniform} drop label constraints. For the upper bound in~\eqref{i:minus} use an ordinary minimizer of~$D_i+H_i$ and from the assigne
… [11027 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:06:59</summary>

````text
<current_time_reminder>It is 2026-12-13 14:06:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:07:03*

````text
exec
text([load("be"),load("bf")])
await eval(load("b"))("cat run.sh; rg -n 'label\\{(b:monge|i:)' src/basic.tex; tail -12 out/planar.toc")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (file,trans)=>{let prev=await eval(load(\"br\"))(file); let next=trans(prev);if(next===prev||typeof next!=\"string\") throw Error(\"unchanged or not string\"); await eval(load(\"bf\"))(file,next)}","async (file,t,mode=\">\")=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load('b'))('cat '+mode+' '+file+\" <<'__B_END__'\\n\"+t.trimEnd()+'\\n__B_END__')}"]
#!/bin/bash
set -eu
name=test
if test $# -eq 0 || test "$1" = all; then name=planar; fi
python3 assemble.py "$@"
cd out
nice -n 12 latexmk -silent -pdf -pdflatex="pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S" "$name.tex" > "$name-build.txt" 2>&1 || { tail -30 "$name.log";exit 1; }
grep -E 'Warning:|Overfull|^!|Output written' "$name.log" | grep -vE 'Reference .*undefined|Citation .*undefined'|head -18 || true
pdfinfo "$name.pdf" | grep -E '^Pages|^File size'
73:\begin{equation}\label{b:monge}
\contentsline {subsection}{\numberline {30.3}Which curves and which costs?}{109}{subsection.683}%
\contentsline {subsection}{\numberline {30.4}Which crossings must a competitor use?}{111}{subsection.688}%
\contentsline {subsection}{\numberline {30.5}Comparison with the original walks}{112}{subsection.694}%
\contentsline {subsection}{\numberline {30.6}Localization and exact identities}{113}{subsection.701}%
\contentsline {section}{\numberline {31}Choosing the exchange without bias}{114}{section.704}%
\contentsline {subsection}{\numberline {31.1}Interval tests invariant under swaps}{114}{subsection.709}%
\contentsline {subsection}{\numberline {31.2}The success test}{115}{subsection.714}%
\contentsline {subsection}{\numberline {31.3}Which decisions can the change affect?}{115}{subsection.720}%
\contentsline {subsection}{\numberline {31.4}How often the change is available}{116}{subsection.725}%
\contentsline {subsection}{\numberline {31.5}Counting before the first success}{117}{subsection.733}%
\contentsline {subsection}{\numberline {31.6}Cancellation}{118}{subsection.738}%
\contentsline {section}{References}{119}{section*.739}%

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:07:03</summary>

````text
<current_time_reminder>It is 2026-12-13 14:07:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:07:15*

````text
exec
let pending=await Promise.all(["G1","G2"].map(async k=>{let src=(await tools.exec_command({cmd:`cat /home/scott/data/fpp-lean/notes/plan/planar/map-${k}.md`,max_output_tokens:32000})).output; let items=src.split(/## 1[hd]\. Gaps, ambiguities and unstated steps \(task d\)/)[1].split('## 2.')[0].split(k==="G1"?/^- \*\*D\d+ /m:/^\d+\. /m).slice(1).map(s=>s.trim().replace(/\*\*/g,'').replace(/\s+/g,' '));store("map"+k,items);return items.length}));text(pending);
store("tracker",`async(data={},print=true)=>{let rs=load("reports47")||{};Object.assign(rs,data);store("reports47",rs);let v=["v2. Expansion, private working checklist for the 47 reader observations.\\n"];for(let g of ["G1","G2"]){load("map"+g).forEach((q,i)=>{let key=g[1]+"."+(i+1);v.push(key+" "+(rs[key]||"OPEN")+" | "+q.slice(0,100))})}await eval(load("bf"))("notes/47.txt",v.join("\\n"));if(print)text(v.filter(q=>q.includes("OPEN")).length+" remaining")}`)
await eval(load("tracker"))()

````
<details><summary>Output</summary>

````text
Script failed
Wall time 0.0 seconds
Output:

Script error:
TypeError: Cannot read properties of undefined (reading 'split')
    at exec_main.mjs:1:277
    at async Promise.all (index 0)
    at async exec_main.mjs:1:13
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:07:15</summary>

````text
<current_time_reminder>It is 2026-12-13 14:07:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:07:23*

````text
exec
for(let k of ["G1","G2"]){let src=(await tools.exec_command({cmd:`sed -n '${k==="G1"?"194,261":"240,316"}p' /home/scott/data/fpp-lean/notes/plan/planar/map-${k}.md`,max_output_tokens:6000})).output; let items=src.split(k==="G1"?/^- \*\*D\d+ /m:/^\d+\. /m).slice(1).map(s=>s.trim().replace(/\*\*/g,'').replace(/\s+/g,' '));store("map"+k,items);text(items.length)}
store("tracker",`async(data={},print=true)=>{let rs=load("reports47")||{};Object.assign(rs,data);store("reports47",rs);let v=["v2. Expansion, private working checklist for the 47 reader observations.\\n"];for(let g of ["G1","G2"]){load("map"+g).forEach((q,i)=>{let key=g[1]+"."+(i+1);v.push(key+" "+(rs[key]||"OPEN")+" | "+q.slice(0,100))})}await eval(load("bf"))("notes/47.txt",v.join("\\n"));if(print)text(v.filter(q=>q.includes("OPEN")).length+" remaining")}`)
await eval(load("tracker"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

18
29

47 remaining
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:07:23</summary>

````text
<current_time_reminder>It is 2026-12-13 14:07:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:07:57*

````text
exec
store("spliceB",`async (file,list)=>await eval(load("te"))(file,s=>{for(let [x,y,t] of list){let i=s.indexOf(x);let j=y?s.indexOf(y,i+x.length):s.length;if(i===-1||j===-1||s.indexOf(x,i+1)!==-1) throw Error("not found or duplicated "+x);let u=typeof t==="function"?t(s.slice(i,j)):t;s=s.slice(0,i)+u+s.slice(j)}return s})`)
const S=String.raw,L=eval(load('onelines'));
await L("identity",[
["The arrivals~",S`The arrivals~$D_i^J$ use only layers before the cut and the continuation~$H_i$ only layers after it. We record the facts about minimization that we will also need after changing fields.

\begin{lemma}[Choice of walks]\label{i:choicewalk}
The finite values in~\eqref{i:D}--\eqref{i:level} are attained and have moments of every order at fixed sites. Give each ordinary edge an independent secondary weight, uniform on~$[1,2]$ and independent of the primary weights. Transitions and end prices have secondary cost zero. Almost surely the lexicographic minima are attained and unique. Two selected walks with the same terminal problem continue together from any common vertex in the same layer copy.
\end{lemma}

\begin{proof}
\step{Escape to infinity}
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

All these assertions concern countably many sites and finite walks. A minimum and its choice are measurable by enumerating the walks, taking the infimum of primary costs, then the infimum of secondary sums on the attaining set and the first attaining index. Use fixed defaults on exceptional sets. The conclusions persist under any countable list of changes whose output laws are absolutely continuous with respect to the product law.`],
["For~$i\\ge1$ the sites",S`For~$i\ge1$ the sites with label one form a lower interval. Indeed the cost between cuts~$0$ and~$i$ satisfies~\eqref{b:monge} by composition. For~$y<y'$ take minimizing starts for~$D_i^B(y)$ and~$D_i^A(y')$. The latter lies strictly below the former by~\eqref{h:spacing}. Uncrossing keeps the sum of the initial prices and gives
\begin{equation*}
 D_i^A(y)+D_i^B(y')\le D_i^B(y)+D_i^A(y')\,.
\end{equation*}
Thus~$D_i^A-D_i^B$ is nondecreasing. Write~$z_i(b)$ for the last height with label one, allowing~$\pm\infty$. At~$i=0$ extend labels to missing sites by cutting off halfway between~$\max I_A$ and~$\min I_B$ rounded down.`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:07:57</summary>

````text
<current_time_reminder>It is 2026-12-13 14:07:57 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:08:03 UTC

Section 24 now proves that minimizing walks exist, that the secondary weights select a unique walk even when passage times have atoms, and that two selected walks with the same terminal problem stay together after meeting. I’ll use that last fact to justify the first common cut in Section 28.

*Tool call — 2026-12-13 14:08:27*

````text
exec
const S=String.raw,L=eval(load('onelines'));
await L("identity",[
["To compare with~",S`To compare with~$P_{i+1}$ change only layer~$i$. For a cutoff~$z$ translate down by~$d$ the old edges with midpoint~$(iL+u,v)$ satisfying~$v-tu\le z+1/2$. Leave the others in place and fill vacancies from an independent auxiliary field, common to all cutoffs for the layer. Denote the reduced kernel by~$\widetilde K^{(i)}_z$. In this coupling alone replace~$|z|>n^3$ by the corresponding infinity, translating everything or nothing.

For clarity, let~$a=v-tu$ at an \emph{output} edge~$e$, and let~$e^\uparrow$ denote its translate up by~$d$. At a finite cutoff the output weight is
\begin{equation}\label{i:fill}
 \begin{cases}
  \tau_{e^\uparrow}&a\le z+1/2-d\,,\\
  \tau_e^{\mathrm{aux}}&z+1/2-d<a\le z+1/2\,,\\
  \tau_e&a>z+1/2\,.
 \end{cases}
\end{equation}
All the input coordinates used here are distinct. Thus each fixed change preserves the product law, including either infinite cutoff. The same holds for any fixed displacement on translating all the subsequent layers to undo it. In this translation only the terminal price changes, by at most~$|\delta|d$. In particular Lemma~\ref{i:choicewalk} applies to these problems, using secondary weights transported by the same rule if needed. No independence between different choices is required.

Given the other layers, the cutoff~$z_i(b)$ is determined by the past, so the changed layer still has its original law. With~$z=z_i(b)$ compare`],
["For~$|b|\\le n^4$ the terms",S`The truncation of the cutoff costs nothing in this expectation calculation. For each value of the past, both possible constructions in~\eqref{i:minus}, with and without truncation, have the conditional law of~$P_i(b)$. We will later show directly that truncated cutoffs give no contribution with overwhelming probability.

For~$|b|\le n^4$ the terms have polynomially bounded moments, uniformly in the prices. Test a prescribed path from a price-zero start, with continuations for either shift. Below, drop the class constraint on the shift and minimize over both choices. Translate the future for each as above and apply~\eqref{h:crude}. The conditional law gives the same bounds for~\eqref{i:minus}.

The values are jointly measurable in the weights and~$b$. The labels compare measurable functions, each cutoff has countable range, and for each choice the costs are infima over countably many walks. Thus Fubini applies on the stated interval. Summing~$\E[V_i^*(b)]=\E[P_{i+1}(b)]-\E[P_i(b)]$ leaves the two endpoint terms just compared. Use the tail estimate after~\eqref{h:constant} since~$|b|>n^4$ implies~$|c|>n^4/2$.`],
["Write~$R_o(v)=",S`Write~$R_o(v)=V_i^*(b)$ if these conditions hold, and zero otherwise. For each realization the exceptional lags for strictness lie in the countable set
\begin{equation}\label{i:ties}
 \{D_j^A(w)-D_j^B(w):1\le j\le m,\ w\in\Z\}\,.
\end{equation}
Its translate by~$-\Delta$ is null in~$v$, including for atomic primary laws. We use strict comparisons only outside these sets, whose graphs are measurable by countable union. Put`],
["For the second quantity use",S`For the second quantity choose the two ordinary lexicographic optimizers for~$A,B$ with common secondary weights as in Lemma~\ref{i:choicewalk}. Record their transition heights at cuts~$1,\ldots,m-1$ and their final heights at cut~$m$. A common cut is one at which these heights agree. Let its first index be~$+\infty$ if the heights never agree. Define`],
["A common cut means equality",S`By Lemma~\ref{i:choicewalk}, agreement at one cut implies agreement at every later cut. Thus the first condition is equivalent to disagreement at~$i$ and agreement at~$i+1$, even for~$i+1=m$. At each lag there is just one cutoff. Consequently for every layer`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:08:27</summary>

````text
<current_time_reminder>It is 2026-12-13 14:08:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:09:21*

````text
exec
const S=String.raw
await eval(load('spliceB'))("identity",[["Compare two instances,",S`\subsection{Two estimates for the response}`,S`We give a local criterion for two instances to have identical contributions. They have common~$n,t$ but may have different tilts, lengths, initial sets and prices. Denote the second instance by bars. Translate by~$\bar o-o$, identifying cut~$i+l$ with cut~$\bar i+l$ and cell~$J_o$ with~$J_{\bar o}$.

\begin{definition}[Matching conditions]\label{i:conditions}
Choose two cuts~$0<i_-<i<i+1<i_+\le m$ with corresponding cuts in the second instance. On each choose a nonempty finite window of transition heights~$\mathcal W_\pm$. Specify a common region of ordinary vertices and edges in the intervening layers, keeping both copies of internal cuts. Require the following.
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

The part of a walk between the cuts begins in the entrance copy at~$i_-$ and ends in the exit copy at~$i_+$. Record all its edges, its option, the heights immediately before and after each transition and the two window heights when they belong to the windows. The option fixes the displacement independently of any label. A constraint on such a part can thus be imposed before we decide which class supplies the prefix.

\begin{lemma}[Transfer in both directions]\label{i:transfer}
Assume the matching conditions and attainment as in Lemma~\ref{i:choicewalk}. For class~$J$ let~$F_J$ be the infimum of priced costs subject to a constraint on the intervening part, identical under translation. Use~$+\infty$ for an empty class. Then~$\bar M_J=M_J+a_J+a_H$. If either~$F_J-M_J$ or~$\bar F_J-\bar M_J$ is at most~$4b_L$, then
\begin{equation}\label{i:shift}
 \bar F_J-\bar M_J=F_J-M_J\,.
\end{equation}
It suffices that the constrained minima in this assertion are attained when finite.
\end{lemma}

\begin{proof}
First restrict to parts inside the region with both endpoints in the windows. For a fixed part~$\pi$ from height~$x$ to height~$y$, minimize over the exterior pieces. This gives
\begin{equation}\label{i:part}
 D^J_{i_-}(x)+A(\pi)+H_{i_+}(y)\,.
\end{equation}
The middle term is unchanged by translation, even for the modified layer. The linear subtraction uses the same~$t$ for all tilts and omits the displacement. Thus every such sum increases by~$a_J+a_H$. The lexicographic sums for ordinary parts translate in both coordinates, since the two exterior minima can be taken separately.

Each ordinary minimum in either instance occurs among these restricted parts by item~1. This gives the identity for~$M_J$ and identifies the ordinary minimizing parts in lexicographic order. Now if~$F_J\le M_J+4b_L$, a minimizing part lies in the restriction. It gives
\begin{equation*}
 \bar F_J\le F_J+a_J+a_H\le\bar M_J+4b_L\,.
\end{equation*}
Consequently a minimizer on the second side also belongs to the restriction. Transferring it back proves equality. The argument starts on either side and uses no lower bound on~$F_J-M_J$.
\end{proof}

\begin{proposition}\label{i:equal}
Under Definition~\ref{i:conditions} and the attainment and uniqueness conclusions of Lemma~\ref{i:choicewalk} in both instances,
\begin{equation}\label{i:invariance}
 \bar M_J=M_J+a_J+a_H\,,\qquad
 (\bar X_{\bar o},\bar X_{\bar o}^{\rm abs},\bar Y_{\bar o})
             =(X_o,X_o^{\rm abs},Y_o)\,.
\end{equation}
\end{proposition}

\begin{proof}
The lexicographic comparison in Lemma~\ref{i:transfer} identifies the two selected parts, hence the heights at the two cuts needed to decide~$Y_o$. This proves the assertion for~$Y_o$. Match lags by taking~$b=\Delta+v$ and~$\bar b=\bar\Delta+v$ with~$|v|\le b_L$, omitting the two null sets in~\eqref{i:ties}. Then
\begin{equation*}
 \bar b=b+a_A-a_B\,,\qquad \bar V(\bar b)=V(b)+a_A+a_H\,.
\end{equation*}

\step{Locating the cutoff}
Suppose that the first two sites~$z,z+1$ on either side of the strict cutoff lie as in~\eqref{i:near} with~$z\in J_o$. For a cut~$j$ and height~$w$ the ordinary constrained minimum is~$D_j^J(w)+H_j(w)$. The two near values therefore transfer by~\eqref{i:shift}. At~$z$ add the same continuation to either prefix. If the rival class~$B$ ties or beats~$A$ in the second instance, its uncharged constrained minimum is at most
\begin{equation*}
 \bar M_A+b_L-\bar b=\bar M_B+b_L-v\le\bar M_B+2b_L\,.
\end{equation*}
It transfers back, contradicting the original strict comparison. At~$z+1$ the corresponding allowance for~$A$ is~$b_L+v$. Thus both labels persist. Monotonicity then identifies the cutoff. The same implication from the second instance to the first proves equivalence of the cutoff and near-value tests together.

\step{Testing a displacement}
Keep this cutoff fixed. For each comparison, let~$j$ be the cut of displacement, $w$ the height immediately before it, and~$e\in\{0,1\}$ the choice of displacement~$-de$. The continuation cost at this height, including the displacement, is
\begin{equation*}
 B_e(w)=
 \begin{cases}
 H_{i+1}(w-de)&\text{in~\eqref{i:plus}, }j=i+1\,,\\
 \min_{w'}\{\widetilde K_z^{(i)}(w-de,w')+H_{i+1}(w')\}
     &\text{in~\eqref{i:minus}, }j=i\,.
 \end{cases}
… [982 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:09:21</summary>

````text
<current_time_reminder>It is 2026-12-13 14:09:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:09:38*

````text
exec
const S=String.raw,M=eval(load('multiEdit')),L=eval(load('onelines'));
await M('identity',[[S`Suppose that the first two sites~$z,z+1$ on either side of the strict cutoff lie as in~\eqref{i:near} with~$z\in J_o$.`,S`Suppose that the strict cutoff~$z$ belongs to~$J_o$ and that~\eqref{i:near} holds at~$z,z+1$.`],[S`For class~$J$ let~$F_J$ be the infimum of priced costs subject to a constraint on the intervening part, identical under translation.`,S`For class~$J$ let~$F_J$ be the minimum priced cost subject to a constraint on the intervening part, identical under translation. Assume these constrained minima are attained when finite.`],["It suffices that the constrained minima in this assertion are attained when finite.\n",""]])
await L('identity',[["Independence and~",S`The reference problem satisfies~\eqref{h:spacing} for large~$n$. Thus~\eqref{i:sumY} with test~$1$ gives~$\sum_{\bar o}\E[\bar Y_{\bar o}]=1+O(n^{-c_1})$, and~\eqref{i:mass} bounds both~$|\Gamma_{n,t}|$ and~$\sum_o\E[|X_o|]$ by~$C_\epsilon n^\epsilon$. By independence the signed sum inside~\eqref{i:exchange} is
\begin{equation*}
 \bigg(\sum_o\E[X_o\phi(\Delta/Q)]\bigg)\sum_{\bar o}\E[\bar Y_{\bar o}]
 -\Gamma_{n,t}\sum_o\E[Y_o\phi(\Delta/Q)]\,.
\end{equation*}
Apply~\eqref{i:sumX} and~\eqref{i:sumY} to the unbarred sums. The total error is~$O(n^{-c_1+\epsilon})$, giving~\eqref{R} with~$\epsilon<c_1/2$.`]])
await eval(load("tracker"))({"1.1":"i:choicewalk, i:escape, i:fill","1.2":"after i:C","1.3":"i:tel conditional law gives exact equality for clipping, m:cut negligible","1.4":"i:tel Fubini, i:ties","1.5":"i:choicewalk","1.6":"i:Y","1.7":"i:ties and i:equal","1.8":"i:conditions, i:transfer, i:equal","1.9":"after i:coefficient in i:goal"})
await eval(load("b"))("wc -w src/identity.tex; rg -n '^\\\\(section|subsection|begin\\{(theorem|proposition|lemma|definition))|Z_I|h:pinned|g:jensen|polynomial|simultaneous' src/layers.tex",1520)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:




38 remaining
2892 src/identity.tex
1:\section{Geometry on many nested intervals}\label{l:sec}
3:An estimate with small failure probability at any fixed site may fail at a site chosen by the paths. Instead we will obtain bounds with a fixed constant at most radii, simultaneously at every site. We first test independent intervals on either side of a cut, then join them, allowing larger errors very close to the cut and far from it.
5:\subsection{One interval of layers}
25:\begin{lemma}\label{l:one}
28: E=C_\epsilon\left(Z_I+\log(2+h_I/l)+\log H^{(l)}(x,y)\right)^{C_\epsilon} Q_l
30:with a variable~$Z_I\ge1$ having a uniform stretched exponential tail and measurable using only the ordinary weights of the layers in~$I$.
41:For~$v\le n$ use~\eqref{h:pinned}, unchanged at fixed multiples of~$N_*$ with error~$O(n^{1/12})=o(Q_L)$. For~$v>n$ prescribe a walk of length~$O(s)$ along the chord rounded at the cuts and use~$n Q_L\gg N_*$. Test at~$v=C(z+\log(2+|i|))^C$ and sum over polynomially many pairs per initial cell and all~$i$.
43:Thus at scale~$s$ the error is~$C_\epsilon(z+\log H^{(s)})^{C_\epsilon} Q_s$ outside probability~$C_\epsilon \exp(-c_\epsilon z^\omega)$. For~$s=2^j L$ cover~$I$ by intervals of step~$s$ and length~$8s$ truncated to~$I$. Every subinterval of length in~$[s,2s]$ is covered with comparable units. Increase parameters by~$C\log^{2/\omega}(2+h_I/s)$ and sum. Take~$Z_I$ the first positive integer for which the bounds hold.
46:\subsection{Joining the intervals at a cut}
55: Z_r=\max_I Z_I\,\chi(h_I,r)^{-\lambda}\,,
59:\begin{lemma}\label{l:joined}
104:\begin{lemma}\label{l:freq}
111: V_I=\one_{\{Z_I>Z\}}\big(2+2\lambda^{-1}\log_2(Z_I/Z)\big)
116:\subsection{Contraction from one length to half that length}\label{l:contract}
130:The average relative slope has absolute value at most~$(\rho_1/\rho_2)X u_l$, the first one~$X u_l$. The slopes differ by at least~$2(1-\rho_1/\rho_2)X u_l$ and lie within~$3X u_l$ of~$t$. Apply the triangular integration of~\eqref{g:jensen}. All three costs are at most~$C E_l(X)$ by~\eqref{d:power}, so small~$\epsilon$ costs at most half this gain.
142:\subsection{Motion and continuity at one radius}
150:\begin{proposition}\label{l:compact}
159:Below, $C_B^*$ may increase as a polynomial in~$1+Z_r$. Increase the time range by~$L$ to include full layers if necessary. Lemma~\ref{l:joined} and~\eqref{g:upper} give the first absolute cost bound as slopes are small for large~$n$. In the second assertion allow any fixed polynomial in~$1+Z_r$ as cost bound.
170:For endpoint changes assume~$1+Z_r\le n^{c_*}$ with~$c_*$ small depending on~$B$, since otherwise the absolute cost bounds suffice upon increasing the polynomial as~$r/L\le n$. Every cut portion of a minimizer has relative slope at most~$u_{**}$. Otherwise~\eqref{l:shape} gives cost at least~$c l$ less the additive error by strict convexity, while both error and cost are bounded by~$C_B^*(1+r/l)^\gamma Q_r=o(L)$
… [2683 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:09:38</summary>

````text
<current_time_reminder>It is 2026-12-13 14:09:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:09:44*

````text
exec
await eval(load("b"))("sed -n '5,59p;101,133p;196,219p' src/layers.tex; rg -n -C4 'label\\{g:jensen\\}' src/*.tex; rg -n 'label\\{h:repair\\}|N_\\*' src/response.tex",3160)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{One interval of layers}

Extend past the end cuts by independent layers as needed. For~$|t|\le5/4$ recall that~$K(l,w)=l e_t(w/l)$, $H^{(l)}(x,y)=2+(|Y(x)|+|Y(y)|)/W_l$ for vertical offsets~$Y$ from the reference line, and~$S(x,y)$ is the minimum reduced cost between cuts. On an interval~$I$ of whole layers of total length~$h_I\le2N_*$ use three estimates for small fixed~$\epsilon>0$.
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
with a variable~$Z_I\ge1$ having a uniform stretched exponential tail and measurable using only the ordinary weights of the layers in~$I$.
\end{lemma}

\begin{proof}
First test on time intervals of length at most~$8s$, $L\le s\le2N_*$. For~\eqref{l:lin} use units at~$s$ for all walks therein. Apply~\eqref{d:amp} to their projections from cells of sides~$s,W_s$ at parameter~$z+C_1\log(2+|i|)$ for transverse index~$i$. Sum over cells. For~\eqref{l:shape}--\eqref{l:up} take~$s\le l\le4s$ and apply the free bounds of Lemma~\ref{g:cost}. Use a free extension only to bound probabilities.

For the layered upper bound we have per pair
\begin{equation}\label{l:price}
 \PP\big(S(x,y)+\ell_t(y-x)-T(x,y)>v Q_s\big)
       \le C\exp(-c(n+v)^\omega)\qquad(v\ge1)\,.
\end{equation}
For~$v\le n$ use~\eqref{h:pinned}, unchanged at fixed multiples of~$N_*$ with error~$O(n^{1/12})=o(Q_L)$. For~$v>n$ prescribe a walk of length~$O(s)$ along the chord rounded at the cuts and use~$n Q_L\gg N_*$. Test at~$v=C(z+\log(2+|i|))^C$ and sum over polynomially many pairs per initial cell and all~$i$.

Thus at scale~$s$ the error is~$C_\epsilon(z+\log H^{(s)})^{C_\epsilon} Q_s$ outside probability~$C_\epsilon \exp(-c_\epsilon z^\omega)$. For~$s=2^j L$ cover~$I$ by intervals of step~$s$ and length~$8s$ truncated to~$I$. Every subinterval of length in~$[s,2s]$ is covered with comparable units. Increase parameters by~$C\log^{2/\omega}(2+h_I/s)$ and sum. Take~$Z_I$ the first positive integer for which the bounds hold.
\end{proof}

\subsection{Joining the intervals at a cut}

Fix a cut site~$o$ and use~$Y(x)=P_o(x)=P(x-o)$. On either side of its time cut take independent intervals of layers at time distances
\be
… [6952 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:09:44</summary>

````text
<current_time_reminder>It is 2026-12-13 14:09:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:09:52*

````text
exec
await eval(load("b"))("rg -n 'E_l\\(b\\)|E_[ls]\\(|label\\{d:both\\}|label\\{d:units\\}|label\\{l:radii\\}' src/{doubling,profiles,layers}.tex|head -25; rg -n 'label\\{[eo]:|conditional|packing|C_4|measur|\\\\mathcal H_z|new' src/{approach,encounters}.tex",2600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3139)
Total output lines: 80

src/layers.tex:98:\begin{equation}\label{l:radii}
src/layers.tex:128: K(l,w_1)+K(l,w_2)-K(2l,w_1+w_2)\ge c_4 E_l(X)\,.
src/layers.tex:130:The average relative slope has absolute value at most~$(\rho_1/\rho_2)X u_l$, the first one~$X u_l$. The slopes differ by at least~$2(1-\rho_1/\rho_2)X u_l$ and lie within~$3X u_l$ of~$t$. Apply the triangular integration of~\eqref{g:jensen}. All three costs are at most~$C E_l(X)$ by~\eqref{d:power}, so small~$\epsilon$ costs at most half this gain.
src/layers.tex:136:where~$E_i$ are the three additive errors. In the case of~\eqref{l:jensen} use~$E_l(X)\ge c X Q_l$ and in the remaining cases the bound holds directly. We may instead take~$X=|w_2|/W_l$, which handles the reverse direction of travel from a specified visit. Fix~$\gamma$ for Lemma~\ref{l:joined} so small that
src/profiles.tex:9: K(l,y)=l e_t(y/l)\,,\qquad E_s(B)=s\dd_t(Bu_s)\qquad(l>0,\ B\ge1)\,.
src/profiles.tex:19: c B^{\alpha_-}Q_s\le E_s(B)&\le C B^{\alpha_+}Q_s\qquad(Bu_s\le u_0)\,,\label{g:power}\\
src/profiles.tex:24: C_{C_0}a E_s(B)\,.
src/profiles.tex:54:For~$|w|\le u_* l$ and large~$s$, group pairs by~$i=\lfloor Y(x)/W_s\rfloor$ and the least dyadic~$B\ge1$ with~$|w|\le B W_s$. Then~$Bu_s\le8u_*+u_s$ and~$K(l,w)\ge c E_s(B)$ for~$B>1$ by~\eqref{d:both}--\eqref{d:power}.
src/profiles.tex:58: C a E_s(B)+C_a v^2\sqrt B\,Q_s
src/profiles.tex:130: l g(a_1)+(l'-l)g(a_2)-l'g(y_{j+1}/l')\ge c_1 E_l(b)\,.
src/profiles.tex:134:The two successive pieces cost at least the sum of their free times and at most the strip cost to~$(l',y_{j+1})$ by substitution. For fixed~$j<k$, $2^j s\le l\le2^{j+1}s$, so Lemma~\ref{g:cost} applies on boundedly many time intervals and scales. All three reduced norms are at most~$C E_l(b)$ by~\eqref{d:power}, offsets~$O(b W_l)$. Choose~$c_0$ small for~\eqref{g:above}, then~$\epsilon$ small compared with~$c_1$ in~\eqref{g:jensen}. Each additive error is at most~$c_1 E_l(b)/10$ if the corresponding~$Z\le b^\delta$, $\delta>0$ small, by~\eqref{g:power} for large~$B$. This contradicts~\eqref{g:jensen}. Sum the bounds~$C\exp(-c b^\omega)$ over~$i,j\ge0$.
src/doubling.tex:8:\begin{equation}\label{d:units}
src/doubling.tex:73: e_t(\pm u)&\asymp \dd_t(u)\asymp u\,\varsigma([t-u,t+u])\qquad (0<u\le u_0)\,,\label{d:both}\\
src/encounters.tex:1:\section{Encounters at a fine cut}\label{o:sec}
src/encounters.tex:3:We pass from boxes of width~$W_r$ to a single layer and a window of width~$W_L$. Two uses of Proposition~\ref{e:moment} will be needed. We first shift the boxes in time to make the tests independent at successive radii. Then we count inside a larger box, conditionally on its exterior.
src/encounters.tex:6:\begin{equation}\label{o:scale}
src/encounters.tex:19:\begin{equation}\label{o:walks}
src/encounters.tex:30:\begin{theorem}\label{o:count}
src/encounters.tex:32:\begin{equation}\label{o:total}
src/enc
… [7549 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:09:52</summary>

````text
<current_time_reminder>It is 2026-12-13 14:09:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:10:14*

````text
exec
const S=String.raw,M=eval(load('multiEdit')),L=eval(load('onelines'));
await M('response',[[S`For two cuts at distance~$s\le N_*$`,S`For two cuts at distance~$s\le16 N_*$`],[S`by~\eqref{b:length},~\eqref{b:pres} and Proposition~\ref{b:ordinary}. Subtract the support for the whole chord.`,S`by~\eqref{b:length},~\eqref{b:pres} and Proposition~\ref{b:ordinary}. The factor~$16$ allows for the enlarged intervals of Section~\ref{l:sec}, with~$(16N_*)^{3/4}=o(L)$. Subtract the support for the whole chord.`]])
await L('layers',[
['Extend past the end cuts',S`Extend past the end cuts by independent layers as needed. Fix~$|t|\le5/4$ and a line of slope~$t$ through~$o$. Recall that~$K(l,w)=l e_t(w/l)$, $Y(x)=P(x-o)$ and
\begin{equation*}
 H^{(l)}(x,y)=2+(|Y(x)|+|Y(y)|)/W_l\,.
\end{equation*}
Write~$S(x,y)$ for the minimum reduced cost between cuts. On an interval~$I$ of whole layers of total length~$h_I\le2N_*$ use three estimates for small fixed~$\epsilon>0$.`],
["with a variable~$Z_I",S`with a variable~$Z_I=Z_I(o,t)\ge1$ measurable using only the ordinary weights in~$I$. Its stretched exponential tail bound is uniform in~$o,t$ and~$I$.`],
["For~$v\\le n$ use",s=>s.replace("unchanged at fixed multiples of~$N_*$ with error","valid up to~$16N_*$ with error")],
["Thus at scale~$s$ the error",s=>s+S` This choice is measurable. In the first test use the smallest and largest times visited by a finite walk, enlarging the time span to~$L$ if needed. The bound for larger~$l$ follows by the same dyadic covering with uniformly comparable units within each scale. Equivalently one can take the least integer passing the countable tests on those covering intervals.`],
["The average relative slope has",S`The average relative slope has absolute value at most~$(\rho_1/\rho_2)X u_l$, the first one~$X u_l$. Thus the ordered chord slopes~$a_1\le a_2$ differ by at least~$2(1-\rho_1/\rho_2)X u_l$ and lie within~$3X u_l$ of~$t$. Here is the integration in~\eqref{g:jensen} for these equal lengths. The linear terms cancel and the difference on the left of~\eqref{l:jensen} is
\begin{equation*}
 l\int_{a_1}^{a_2}\min(v-a_1,a_2-v)\,\varsigma(\diff v)\,.
\end{equation*}
On the middle third the integrand is at least~$c X u_l$. By doubling, this third has mass comparable to that of~$[t-X u_l,t+X u_l]$. Apply~\eqref{d:both} to obtain~$c l\dd_t(X u_l)=c E_l(X)$. All three costs are at most~$C E_l(X)$ by~\eqref{d:power}, so small~$\epsilon$ costs at most half this gain.`],
["This holds simultaneously for any polynomial list",s=>s.replace('This holds simultaneously for any polynomial list of environments with the layered product law.',S`The probability bounds are uniform for each fixed tilt~$q$ in~\eqref{h:window}. They hold simultaneously for any prescribed polynomial list of such tilts and fields with the layered product law, by a union bound. There are only finitely many lengths~$s$ between cuts. For each, the largest tolerance needed for~$s_0\le s$ is the one at~$s_0=s$ by monotonicity of~$Q_s'$.`)]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:10:14</summary>

````text
<current_time_reminder>It is 2026-12-13 14:10:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:10:21*

````text
exec
const S=String.raw,M=eval(load('multiEdit'));
await M('layers',[[S`Take~$Z_I$ the first positive integer for which the bounds hold. This choice is measurable. In the first test use the smallest and largest times visited by a finite walk, enlarging the time span to~$L$ if needed. The bound for larger~$l$ follows by the same dyadic covering with uniformly comparable units within each scale. Equivalently one can take the least integer passing the countable tests on those covering intervals.`,S`Take~$Z_I$ the first positive integer passing the layered tests on these covering intervals, expressed in the units at their dyadic scales. They concern only countably many finite walks and endpoint pairs in~$I$. Hence this choice is measurable and uses no weight of the free extension.`]])
await eval(load("b"))("sed -n '1,97p;165,192p' src/approach.tex; sed -n '138,236p' src/encounters.tex",5800)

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

\subsection{One saving in a short strip}

A segment's saving is~$-A(\pi)$. For~$L\le l\le N_*$ a multiple of~$L$, with probability at least~$c_1>0$ there is a layered crossing between given sites within one vertical unit of a line of slope~$t$ satisfying
\begin{equation}\label{e:trial}
 A(\pi)\le -c_1 Q_l\,,\qquad \text{vertical distance from the line}\le C_1 
… [16697 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:10:21</summary>

````text
<current_time_reminder>It is 2026-12-13 14:10:21 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:10:27 UTC

The matching argument now has a definition and a two-way transfer lemma. The proof checks a rival prefix with the same continuation and displacement, even if the rival would carry a different label. That’s the step needed to show the cutoff and the signed contribution survive the exchange.

*Tool call — 2026-12-13 14:10:30*

````text
exec
await eval(load("b"))("rg -n 'q:test|[Qq]uantile|quantiles|[Cc]ouple down|conditional.*uniform' $(sed -e 's@^@src/@' -e 's@$@.tex@' layout) | head -23; sed -n '1,57p' src/encounters.tex; cat notes/47.txt|head -18",2140)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/match.tex:75:For every~$Z$ there exist~$D_0,D$ as above. For each~$\xi$ we can choose~$w_0$ so that for every~$\xi'$ the following holds for all sufficiently small dyadic~$h$. Given~$\eta>0$, there are additional tests on~\eqref{y:four} passing with probability at least~$1-\eta$ in the product law, and a random change there of bounded density. For each pair of inputs satisfying the hypotheses and tests, with conditional probability at least~$p_*>0$ the change gives (i)--(ii) for every admissible completion. The bound~$p_*$ is uniform in~$n,r,t$, the prices and the completion.
src/channels.tex:74:Use the conditional change of Section~\ref{q:test}. With just this change require in every environment
src/natural.tex:74:\subsection{The covariance test}\label{q:test}
src/natural.tex:83:For each summand the negative covariance with~$T_*$ is its mean drop on conditioning on~$G_{ji}$. Couple the conditioned weights below the original ones. Sample successively with the same uniforms, keeping the exterior fixed. Given each partial history the density relative to the original law in the next coordinate is proportional to the conditional probability of the decreasing event, a nonincreasing function. The conditional quantile is therefore no larger, also for atoms.
src/approach.tex:92:Take~$k_1$ to make total failure below~$\xi/2$. Couple downwards as in Section~\ref{q:test} in~$\mathcal N_0$, randomizing uniformly in quantile intervals at atoms. The output density is bounded by~$1/F(a)\le \exp(C_B k_1)$. Let~$G_z^*$ require conditional success probability at least~$1/2$ on the given input. It uses only~$\mathcal N_1$ and has probability at least~$1-\xi$.
src/stability.tex:97:Independently mark each retained box with probability~$\theta=m^{-\gamma}/\sqrt{N_0}$. In marked boxes condition on the decreasing event~$E$ in Lemma~\ref{a:box}, coupling weights downwards as in Section~\ref{q:test}. Given the grids and averaging over marks, each density is~$1+\theta(\one_E/\PP(E)-1)$. The product has second moment at most~$(1+\theta^2/p_*)^{N_0}\le\exp(m^{-2\gamma}/p_*)$. Thus conditional total variation is at most~$C m^{-\gamma}$, also after averaging the grids.
src/basic.tex:56:We use positive association for monotone events of the same kind and the van den Berg--Kesten inequality~\cite{BK}. In particular the probability of realizing upper cost bounds on edge-disjoint walks is at most the product of the individual probabilities, for deterministic classes of walks and bounds. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.
\section{Encounters at a fine cut}\label{o:sec}

We pass 
… [5355 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:10:30</summary>

````text
<current_time_reminder>It is 2026-12-13 14:10:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:11:00*

````text
exec
const S=String.raw,M=eval(load('multiEdit')),L=eval(load('onelines'));
await M('approach',[[S`\subsection{One saving in a short strip}`,S`\subsection{Decreasing weights in a finite set}

We use the coupling of Section~\ref{q:test} several times. It will be important to keep the original input, try several changes on it and test each output. We give the construction in this form.

\begin{lemma}\label{e:sampler}
Let~$G$ be a decreasing event of positive probability on a finite set of edges. There is a measurable function of their weights and fresh independent uniforms which decreases weights coordinatewise and leaves all other edges fixed. On product input the output has the law conditioned on~$G$. For a fixed collection of disjoint sets the simultaneous change with separate uniforms has density bounded by the product of the reciprocal probabilities.
\end{lemma}

\begin{proof}
Order the edges. Write~$F$ for the distribution function of one weight. For each input~$x$ and its fresh uniform~$v$ form
\begin{equation*}
 u=F(x-)+v\big(F(x)-F(x-)\big)\,.
\end{equation*}
On product input these are independent uniforms, with~$x=F^{-1}(u)$ almost surely for the left quantile. Indeed an atom spreads its mass uniformly over its quantile interval and the remaining levels are given by~$F$ itself.

Given the already generated output coordinates, let~$g(y)$ be the probability of~$G$ with those coordinates and next value~$y$ fixed, integrating the remaining coordinates with the original law. Use the quantile at~$u$ of
\begin{equation*}
 \frac{g(y)\,\nu(\diff y)}{\int g\,\diff\nu}\,.
\end{equation*}
The function~$g$ is nonincreasing, so this quantile is at most~$F^{-1}(u)$. The distribution functions are measurable in the preceding coordinates and rational levels suffice to take the inverses. Successive conditioning gives the claimed output law. On exceptional inputs or histories where the rule is undefined or would increase a weight, keep the input there. This affects a null set. The density on the given set is~$\one_G/\PP(G)$, and for disjoint sets the densities multiply.
\end{proof}

\subsection{One saving in a short strip}`],
[S`We decrease weights in~$\mathcal N_0$ using only its weights and fresh randomness, with bounded output density relative to the product law.`,S`The input to the test is the full field in~$\mathcal N_1$. We change only~$\mathcal N_0$, using its own weights and fresh uniforms as in Lemma~\ref{e:sampler}. The surrounding weights in~$\mathcal N_1$ enter the test unchanged.`]])
await L('approach',[
['Take~$k_1$ to make total failure',S`Take~$k_1$ to make total failure below~$\xi/2$. Apply Lemma~\ref{e:sampler} to the event defining~$F(a)$. The output density is bounded by~$1/F(a)\le \exp(C_B k_1)$. For given weights~$x$ throughout~$\mathcal N_1$ let~$p(x)$ be the integral over the fresh uniforms of the indicator of items 1--3. These tests are measurable by enumeration of finite walks. Since~$\E[1-p]\le\xi/2$, the input event~$G_z^*=\{p\ge1/2\}$ has probability at least~$1-\xi$.`],
["Use the change separately for each~$z$.",S`Apply the change separately to the original input for each~$z$. A change at~$z$ touches only~$\mathcal Q_z$. If~$\mathcal Q_w$ meets it, the two time coordinates differ by at most~$r$ and the transverse coordinates by at most~$8W_r$. This rectangle can be covered by a fixed number of translates of the packing rectangle, so there are at most~$C_4=C D_*$ such~$w$. For every other~$w$ counted in~$Z$, the test~$G_w^-$ is unchanged. On success at~$z$, Lemma~\ref{e:effect} gives the new~$E_w(C'_0)$ at all these sites, even if the old witnesses visited~$\mathcal Q_z$. Thus on~$E_z(C_0)\cap G_z$, with probability at least~$1/2$ over the fresh uniforms, the output satisfies
\begin{equation*}
 F_z(C_0)\,,\qquad C_4+Z^-\ge Z\ \text{of the input}\,.
\end{equation*}
Integrate first over the uniforms, then use the density bound to return to the original law. By~\eqref{e:mult} and induction,`]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:11:01</summary>

````text
<current_time_reminder>It is 2026-12-13 14:11:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:11:32*

````text
exec
const S=String.raw,M=eval(load('multiEdit')),L=eval(load('onelines'));
await M('encounters',[[S`\step{Old weights}`,S`Here and below we use the following specific version of conditioning. For a fixed set~$C$ of coordinates with exterior information~$\mathcal F_C$, write~$\tau_{C^c}\oplus x$ for the field with interior~$x$. For nonnegative measurable~$f$ put
\begin{equation}\label{o:integral}
 \E[f\mid\mathcal F_C](\tau)
   =\int f(\tau_{C^c}\oplus x)\,\nu^{\otimes C}(\diff x)\,.
\end{equation}
Use the corresponding product law when there are several fields. This is a function of the exterior defined at every input. For nested sets, integration over the smaller one followed by the larger gives the integral over the larger by Fubini. All the tests below are measurable, since infima over walks and assertions about pairs of walks involve countable sets. In particular we can evaluate~\eqref{o:integral} at a sample selected by the behavior of walks \emph{inside}~$C$.

\step{Old weights}`],[S`We take conditional expectations by direct integration over internal weights.`,S`To see precisely what is conditioned on, fix a full old sample and its encounter witnesses. At a regular radius the set of interiors giving (C1)--(C2) has product measure at least~$9/10$. The set giving~$G_z$ has measure at least~$9/10$, since all its coordinates are replaced. On the intersection the old witnesses give~$I_z=1$ in the new sample by Lemma~\ref{o:renew}. This is a lower bound for the integral~\eqref{o:integral}. We never condition the new weights on the old encounter.`]])
await L('encounters',[
["Fix~$C_0$ and use~$I_z",S`Fix~$C_0$ as in Lemma~\ref{o:renew} and use~$I_z=\one_{E_z(C_0)\cap G_z}$ with second moment and exception~$1/10$. At a regular radius of an encounter,`],
["with~$C_3$ independent",S`with~$C_3$ independent of~$\sigma,B_*$. For the first bound sum~$\E[D_z]\le2\E[I_z]$. For the second, sum over the indicated smaller cylinders and use~\eqref{o:integral} twice to obtain
\begin{equation*}
 \sum_w\E[D_{z,w}\mid\mathcal F_z]
 \le 2\E\Big[\one_{B_z}\sum_w I_w\,\Big|\,\mathcal F_z\Big]
 \le 2\sqrt{\xi}\,
       \E\Big[\Big(\sum_w I_w\Big)^2\,\Big|\,\mathcal F_z\Big]^{1/2}\,.
\end{equation*}
Here~\eqref{o:prob} applies to a single event~$B_z$ common to all~$w$. The smaller test boxes lie inside~$\mathcal C_z$. Condition first outside their union for~\eqref{e:mom}, then integrate the remaining coordinates of~$\mathcal C_z$ to bound the last moment. This is the use of~\eqref{e:project} with threshold~$1/2$.`],
["Take~$\\xi$ so small that",S`\step{Choosing the constants and counting}
The geometric estimates and Lemma~\ref{o:renew} first fix~$D,C_0$, the moment bound and hence~$C_3$. The restored walks in Lemma~\ref{o:project} determine a sufficient~$M_0$ using only~$\sigma\le1$ and~$r'\le r$. Take~$\xi$ so small that~$2(C_3\sqrt\xi)^{\delta/4}<1/2$, then~$\sigma$ by~\eqref{o:prob} and finally~$B_*$ by Lemma~\ref{o:project}.

Split dyadic indices modulo a fixed~$b$ with~$2^b\ge B_*$. At an encounter in~\eqref{o:many} some class of length~$j\ge c_b\log n$ has at least~$\delta j/2$ regular failing radii, since fewer than a fraction~$\delta/4$ are irregular. In descending order these give a nested sequence with~$m\ge\delta j/4$. For each of the at most~$2^j$ index sets the probability of at least one such sequence is bounded by its expected count~\eqref{o:seq}. Summing also over the~$b$ classes, the event~$B$ that even one such encounter exists has
\begin{equation*}
 \PP(B)\le C n^{-20}+C b\,2^{-c_b\log n}\,,
\end{equation*}
including the geometric exceptions. The count on the left of~\eqref{o:many} before taking expectation is at most~$|\mathcal E|\one_B$. Apply~\eqref{o:rare} to this product.`]
])
await eval(load("tracker"))({"1.10":"l:one line explicit and uniform","1.11":"h:repair factor 16","1.12":"l:jensen direct integration","1.14":"l:whole uniform tilts and lists","1.15":"e:sampler, e:make p(x)","1.16":"o:integral, o:out","1.17":"o:chain, end of o:many","1.18":"e:moment packing C4 proof","2.10":"e:sampler; describe applications v:boxlow"})

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:




29 remaining
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:11:32</summary>

````text
<current_time_reminder>It is 2026-12-13 14:11:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:11:45</summary>

**Verifying lag-uniform bounds**

</details>

#### Astra — 2026-12-13 14:11:47 UTC

Sections 25–27 now spell out which weights each test reads and how resampling works when the original encounter depends on the very weights being replaced. I’ll apply the same distinction to the tests for all lags and all hole fillings in the last four sections.

*Tool call — 2026-12-13 14:12:19*

````text
exec
const S=String.raw,L=eval(load('onelines')),M=eval(load('multiEdit'));
await L("marks",[
["Use Definition~",S`Use Definition~\ref{i:options} at any layer~$i$, extending cutoffs to~$|z|\le n^3$ and both infinities. There are polynomially many choices of layer, cutoff and displacement. We first impose bounds on this entire list without consulting any labels.`],
["With overwhelming probability each fixed",S`On an event of overwhelming probability each option minimum differs from~$M_J$ by at most~$\mathcal L_n Q_L$ and at every lag`],
["Undo each fixed displacement",S`\step{The list of fields}
For a fixed choice, use~\eqref{i:fill} first, and undo the displacement by translating every subsequent layer up by~$d$, including the modified layer if the displacement precedes it. These are distinct coordinates of independent fields. After translation the problem has the ordinary law up to an additive terminal correction bounded by~$|\delta|d$. This also covers a displacement at the final cut. By Proposition~\ref{l:whole} with~$s_0=L$, in every field on the list the height and motion bounds hold relative to its own minimum, for any fixed polylogarithmic slack in units of~$Q_L$. Indeed the slack for the walk's own start is no larger. The probability assertion follows by a polynomial union, including over the starting sites.

In all these fields, for pairs across one layer of heights bounded by~$2n^2$ and transverse displacement at most~$\mathcal L_n W_L$, the minimum has absolute reduced cost at most~$\mathcal L_n' Q_L$ by~\eqref{l:sub} and~\eqref{g:upper}. Thus we can replace the layer of an ordinary minimizer by a crossing for a prescribed option, moving one endpoint by at most~$d$. The same replacement from an option minimizer gives an ordinary crossing. This proves the minimum comparison. Reapply the motion bounds with the enlarged tolerance to get the repair assertion.

\step{Putting the labels back}`],
["Indeed repair the first layer",s=>s+S`

These deductions apply to every~$b$ on the same measurable event. In particular no union over real lags is needed. After~\eqref{m:uniform} a minimizing walk for either charged value has uncharged cost at most~$M_J+\mathcal L_n Q_L$ in its own class, since~$V(b)\le\min(M_A,M_B+b)$. All its relevant heights lie in~$[-n^2,n^2]$. On this range the label tests compare~$b$ with a finite list of numbers. To decide the clipped cutoff it suffices to add the comparisons for~$|y|\le n^3+1$. Between successive thresholds the charged minima are minima of finitely many affine functions of~$b$, with slopes zero or one. At thresholds we use the specified tie rule.`],
["Fix a lag with strict comparisons.",s=>s.replace("Fix a lag with strict comparisons.",S`Work on the event in Lemma~\ref{m:optional} and omit the countable set~\eqref{i:ties} for this sample.`)],
["Indeed if~$V_i^+< V_i^-",S`To verify~\eqref{m:cut}, measure the height in layer~$i$ after subtracting~$tu$ at horizontal distance~$u$ from its left edge. Suppose first that~$z_i(b)$ is finite and unclipped. If~$y$ is farther than a sufficiently large polylogarithmic multiple of~$W_L$ from the cutoff, the entire piece is on one side of the dividing line, even with a margin of~$2d+2$. This uses the motion bound for both options. On the lower side translation down by~$d$ is cost preserving from the original layer to the modified one, and translation up is its inverse. On the upper side the weights coincide. These facts follow edge by edge from~\eqref{i:fill}.

If~$V_i^+<V_i^-$, a minimizing prefix through~$y$ to~$w$ at~$i+1$ has the same label at both cuts. Indeed a cheaper charged prefix at~$y$ could replace the given one. Translate the piece on the lower side and keep it on the upper side. The resulting endpoint is~$w-d\alpha_{i+1}(w)$ in both cases (Figure~\ref{fig:jump}). With the old suffix this contradicts strict improvement.`],
["by~\\eqref{m:continuation}. Its height",S`by~\eqref{m:continuation}. Its height at~$i$ has the opposite label to~$y$ and differs by at most~$\mathcal L_n W_L$, by applying the two motion bounds from~$w'$ and~$w$. The cutoff lies between the heights, proving~\eqref{m:cut}.

If~$z_i(b)=+\infty$ the translation applies to the whole layer and all labels at~$i$ are one. For~$-\infty$ the layer is unchanged and the labels are zero. In either case the comparison just given works without a distance restriction, and opposite labels at cut~$i$ are impossible. If~$|z_i(b)|>n^3$ is finite, the layer is changed as for the corresponding infinity. Every height at~$i$ in the two comparisons is in~$[-n^2,n^2]$, where the labels are again constant. Thus none of these cases can give strict improvement.`],
["The terms are at least~",S`The terms are at least~$M_A,M_B+b$, giving~\eqref{m:lag}. Finally suppose the two minimizing prefixes to~$z,z+1$ meet at a vertex in a common layer copy. Keep both starts, including their prices and the charge~$b$ at the start of~$B$, and exchange the portions from this vertex to the two sites at cut~$i$. These are ordinary prefixes with no displacement or label constraint along them. Their total charged cost is unchanged. The new~$B$ prefix to~$z$ must cost strictly more than the old~$A$ prefix there, and the new~$A$ prefix to~$z+1$ strictly more than the old~$B$ prefix there. This is impossible.`]
])
await M('marks',[[S`since~$V(b)\le\min(M_A,M_B+b)$`,S`since~$V(b)$ is no greater than either charged class minimum`]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:19</summary>

````text
<current_time_reminder>It is 2026-12-13 14:12:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:12:40*

````text
exec
const S=String.raw,L=eval(load('onelines')),M=eval(load("multiEdit"));
await L('marks',[
["Fix~$B_0$",S`We can now fix the exponent~$B_0$ in~$b_L=(\log n)^{B_0}Q_L$. First obtain~\eqref{m:uniform} using only minimizing walks and the continuation bounds. Apply Lemma~\ref{m:optional} with a fixed tolerance large enough for the walks in that comparison and the proof of~\eqref{m:cut}. This determines the powers in~\eqref{m:lag}. Choose~$B_0$ strictly larger than the powers in~\eqref{m:uniform} and~\eqref{m:lag}, then apply Lemma~\ref{m:optional} once more at tolerance~$4b_L$. Enlargements in this last application do not enter the choice of~$B_0$.`],
["Choose~$0<h_0",s=>s.replace("Choose~",S`The estimates so far apply to each choice in~\eqref{i:choice}. The exponent~$h_\vartheta$ is uniform there, so we may now choose~`).replace("Also, with overwhelming probability,",S`The encounter exponent~$A_0$ in~\eqref{o:scale} will be chosen after the last repair above. With overwhelming probability,`)],
["Otherwise the selected walks",S`Off~$B_{\rm late}$ and the overwhelming exceptions, the selected walks have a common edge between~$N/4$ and~$N/3$. They have the same continuation from a common vertex of that edge by Lemma~\ref{i:choicewalk}. Thus they agree by the next cut, before~$N/2$ for large~$n$. Their first common cut has a unique preceding cut~$i$ and the selected~$A$ height there lies in a unique cell~$J_o$. By the early exclusion and the height bound this~$o$ belongs to~$\mathcal O$. Hence~$\sum_{o\in\mathcal O}Y_o=1$ there and it is always at most one. This proves~\eqref{i:sumY}.`],
["Mass at~",s=>s.replace("For the rest choose",S`For the remaining late layers use Theorem~\ref{o:count} with temporary exponents`)],
[" 19/20<1-\\lambda_2",S` 19/20<1-\lambda_2'<1-\lambda_1'<19/20+\epsilon_1/2`],
["and~$\\upsilon>0$ so small",s=>s.replace(S`$\upsilon>0$ so small that~$R_*<`,S`$0<\upsilon'<\lambda_1'/2$ so small that~$2n^{1-\lambda_1'+\upsilon'}<`)]
])
await eval(load('tracker'))({"1.13":"i:choice m:strict m:ends e:moment o:many schedules","2.1":"m:optional uniform measurable event affine minima","2.2":"i:fill m:optional","2.3":"i:ties m:strict","2.4":"m:cut case split","2.5":"m:strict charged prefixes exchange","2.6":"after m:strict and m:ends","2.7":"late layers after m:late","2.8":"primed exponents before m:discard"})
await eval(load("b"))("wc -w src/{identity,layers,approach,encounters,marks}.tex; rg -n 'h_0|late layers|upsilon' src/marks.tex |head -12; df -h .|tail -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



20 remaining
  2892 src/identity.tex
  2568 src/layers.tex
  2170 src/approach.tex
  2730 src/encounters.tex
  2085 src/marks.tex
 12445 total
104:The estimates so far apply to each choice in~\eqref{i:choice}. The exponent~$h_\vartheta$ is uniform there, so we may now choose~$0<h_0<10^{-4}$ less than the exponent~$h_\vartheta$ of Corollary~\ref{m:long} at~$\vartheta=1/1000$. This fixes~$\zeta_*,a$ by~\eqref{i:choice}, taking for instance~$a=\zeta_*/200$. The encounter exponent~$A_0$ in~\eqref{o:scale} will be chosen after the last repair above. With overwhelming probability,
113:If~$iL<n^{1-h_0/16}$ the two walks just described would start at distance at least~$n^{-a}W$ and reach distance at most~$\mathcal L_n W_L$. But by the same motion bounds each would have transverse change at most
115: \mathcal L_n W_{\max(L,iL)}\le C \mathcal L_n n^{-h_0/80}W=o(n^{-a}W)\,.
126:Mass at~$iL\ge N/2$ implies~$B_{\rm late}$ by disjoint prefixes, apart from overwhelming exceptions. Choose~$0<\epsilon_1<\min(c_3/4,1/100)$. For~$N-iL<n^{19/20+\epsilon_1}$ sum~\eqref{i:det} over~$O(n^{\epsilon_1})$ layers and use~\eqref{m:late}. For the remaining late layers use Theorem~\ref{o:count} with temporary exponents
130:and~$0<\upsilon'<\lambda_1'/2$ so small that~$2n^{1-\lambda_1'+\upsilon'}<n^{19/20+\epsilon_1}$. Each contributing site is an encounter. Use~\eqref{o:rare} with~$B=B_{\rm late}$ and~\eqref{i:det}. Thus for some~$c_4>0$
139: \lambda_1=h_0/8\,,\qquad \lambda_2=h_0/4\,,\qquad \upsilon=h_0/32\,,
140: \qquad \mathcal D=\{r=2^jL:n^{1-h_0/4}\le r\le n^{1-h_0/8}\}\,.
142:The required margin~$2n^{1-3h_0/32}$ is available on~$\mathcal O$. Use separate prices~$D_0^J,H_m$ as in~\eqref{e:value}. For each integer~$j\ge1$ and~$\epsilon>0$,~\eqref{i:det} and~\eqref{o:total} at a smaller exponent give
168: n^{-h_0/2} W_r
177:Repair every walk in~\eqref{i:short} by Lemma~\ref{m:optional}. Its slack is now~$\mathcal L_n Q_L\le n^{-1/1000}Q_N'$. Thus its height before displacement is within~$n^{-h_0}W_N'$ of the ordinary witness of its class at cut~$i$. The displacement costs at most~$d$ in height, and
179: \frac{W_N'}{W_r}\le C n^{\zeta_*+h_0/4}\,,\qquad
180: n^{-h_0}W_N'+\mathcal L_n W_L+d\le n^{-h_0/2} W_r
/dev/md2        1.9T  1.7T   49G  98% /

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:40</summary>

````text
<current_time_reminder>It is 2026-12-13 14:12:40 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:12:44 UTC

The first five sections of the expansion are in place. I’ll run a low-priority LaTeX build now to check how much space they take before expanding the matching and exchange proofs.

*Tool call — 2026-12-13 14:12:44*

````text
exec
await eval(load("reviewbuild"))(1000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:


69040
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:45</summary>

````text
<current_time_reminder>It is 2026-12-13 14:12:45 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:45</summary>

````text
<command_sessions>running 69040</command_sessions>
````

</details>

*Tool call — 2026-12-13 14:12:47*

````text
exec
await eval(load("b"))("cat src/channels.tex",4100)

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

Allow a fixed finite number of product environments agreeing in~$|y|\le D+1$ by edge midpoints. The common weights are independent of all remaining variables, which may be coupled arbitrarily across environments. The data~$f_l,\omega_l$ can use the full sample.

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
For any~$\eta_{\rm in}>0$ there is an input test on the interval with probability at least~$1-\eta_{\rm in}$ of passing, a number~$10H\le S\le C$ and a list of at most~$C$ random changes, all specified without using the curves or offsets. Each change weakly decreases weights and takes the joint law to one of density at most~$C$ relative to the original law. On every passing input, with conditional probability at least~$1/2$ over fresh randomness, for every admissible choice of data some member of the list gives (P1)--(P2).
\end{proposition}

Here~$S$ may depend on~$r,t,\a
… [12472 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:47</summary>

````text
<current_time_reminder>It is 2026-12-13 14:12:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:12:54*

````text
exec
text(await tools.write_stdin({session_id:69040,chars:"",yield_time_ms:1000}))
await eval(load("b"))("grep '^\\\\contentsline {section}' out/planar.toc |tail -11; rg -n 'label\\{v:main|P1|P2|v:main|T_r|y:main|admissible' src/{match,exchange}.tex",1830)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"355b0c","wall_time_seconds":0.000008856,"exit_code":0,"original_token_count":329,"output":"planar words 49665 lines 5477 labels 610\nOutput written on planar.pdf (125 pages, 1149476 bytes).\nPages:           125\nFile size:       1149476 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords have\n60:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n111:\\newlabel{fig:arms}{{2}{11}{The graph after cont\n179:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n220:\\newlabel{fig:tilt}{{3}{25}{Extension in the ori\n298:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n332:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n522:\\newlabel{fig:pairs}{{6}{69}{A pair charged by b\n547:\\newlabel{fig:layers}{{7}{72}{The experiment in \n588:\\newlabel{j:dyadic}{{23.14}{78}{Comparison on su\n589:\\newlabel{j:log}{{23.15}{78}{Comparison on succe\n590:\\newlabel{main:shape}{{23.16}{78}{Comparison on \n615:\\newlabel{fig:jump}{{8}{82}{The same piece in th\n700:\\newlabel{fig:forcing}{{9}{96}{A pair witnessing\n719:\\newlabel{fig:offset}{{10}{99}{Three radii in~\\e\n782:\\newlabel{fig:target}{{11}{111}{Controlling the \n807:\\newlabel{fig:four}{{12}{116}{The crossings for \n827:\\newlabel{fig:splice}{{13}{119}{Splicing at a co\n852:\\newlabel{fig:nested}{{14}{123}{Two radii, enlar\n"}
\contentsline {section}{\numberline {22}The response to separating two groups of starts}{71}{section.417}%
\contentsline {section}{\numberline {23}Brownian boundary data and the second derivative}{74}{section.444}%
\contentsline {section}{\numberline {24}Moving the displacement through the layers}{79}{section.472}%
\contentsline {section}{\numberline {25}Geometry on many nested intervals}{86}{section.522}%
\contentsline {section}{\numberline {26}How many places can two paths approach?}{92}{section.560}%
\contentsline {section}{\numberline {27}Encounters at a fine cut}{97}{section.592}%
\contentsline {section}{\numberline {28}Where a layer contributes}{103}{section.629}%
\contentsline {section}{\numberline {29}Prescribing a cost along a curve}{108}{section.656}%
\contentsline {section}{\numberline {30}Matching two exterior problems}{113}{section.683}%
\contentsline {section}{\numberline {31}Choosing the exchange without bias}{119}{section.716}%
\contentsline {section}{References}{125}{section*.751}%
src/exchange.tex:12:\item The \emph{change}~$\Xi_r$ of Proposition~\ref{y:main} acts on the four intervals~\eqref{y:four} in~$|y|<D-1$ and leaves the holes~$\mathcal H_r$ intact. It uses independent fresh randomness, and for every event~$B$ in the two samples,
src/exchange.tex:74:Choose~$\delta_*=1/200$ and~$D'$ so large by~\eqref{i:det} that a simultaneous exception of probability~$C n^{-D'}$ has measure at most~$C n^{-2}$. Take~$Z$ by Lemma~\ref{x:freq} for f
… [4451 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:54</summary>

````text
<current_time_reminder>It is 2026-12-13 14:12:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:12:54</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 14:13:31*

````text
exec
const S=String.raw,L=eval(load('onelines')),M=eval(load("multiEdit"));
await L('channels',[
["Allow a fixed finite number",s=>s+S` Call any one or two functions satisfying~\eqref{v:curves}, together with offsets in~$[-D,D]$, admissible data. The anchors use the same rounding convention in all environments.`],
["For any~$\\eta_{\\rm in}>0$ there is an input",S`Given~$\eta_{\rm in}>0$, there are a measurable input test of probability at least~$1-\eta_{\rm in}$, a number~$10H\le S\le C$ and a list of at most~$C$ random changes of the common weights on the interval. Each decreases weights weakly and has output density at most~$C$ relative to the joint input law. There is a measurable event~$E$ of inputs and fresh uniforms with the following properties.
\begin{enumerate}
\item For every passing input~$x$, the section~$E_x$ has probability at least~$1/2$.
\item On~$E$, for every admissible choice of data some entry on the list gives (P1)--(P2) in all environments.
\end{enumerate}`],
["Here~$S$ may depend",S`The test, list and event~$E$ are specified without the data. In particular we need no measurability assertion for an intersection over curves. Each change uses just common weights and fresh randomness. Any measurable choice of an entry still has bounded density, by summing over the list. The number~$S$ may depend on~$r,t,\alpha$ and the fixed parameters, and can exceed any prescribed constant.`],
["Use the conditional change",S`For each candidate box and strength, apply Lemma~\ref{e:sampler} to the common weights on that box, with the crossing just specified as conditioning event. Compute this change on the original input, leaving the entire exterior fixed in each of the environments. With just this change require in every environment`],
["Sample randomness for all~",S`Sample separate uniforms for all~$O_D(K^2)$ candidates and strengths. Some candidate boxes overlap. We test each candidate alone and combine outputs only on disjoint boxes. Let~$E$ require the original tests and that every individual output achieves its saving and satisfies~\eqref{v:boxlow}. This event is measurable. The anchors to be tested range over finite sets of sites and the lower bounds concern countably many walks. The probability of any individual output failing, summed over the candidates, is at most~$C_D K^{-18}$. Require the original tests and that~$\PP(E_x)\ge1/2$, integrating only the uniforms at input~$x$. By Markov's inequality this last requirement discards at most~$2C_D K^{-18}$ of the inputs passing the original tests.

List every fixed choice of disjoint candidate boxes in the common region and strengths, at most two boxes per interval. Take the precomputed output in each chosen box, leaving every other coordinate unchanged. Independence of the common weights from the other coordinates and Lemma~\ref{e:sampler} bound the joint density of each entry by~$\exp(2 C_2 K H_2^2)$. The number of entries depends on the fixed parameters alone. For any admissible data, the boxes along the curves are disjoint, and the list contains every choice of strengths in them.`],
["Assume the tests and joint success.",s=>s.replace("Assume the tests and joint success.",S`Fix a point of~$E$ and now choose the data arbitrarily.`)],
["Choose strength~1 for~",S`Choose strength~1 for~$U_{j-1}\le\theta_{j-1}^{(l)}$, strength~2 otherwise. By~\eqref{v:rat} and the choice of~$H_1$, for large~$K$ we have
\begin{equation*}
 D Q_r/K\le B_1 Q_s\,,\qquad C_4 P_K\le B_1\,,\qquad
 2P_K\le H_2/2\,.
\end{equation*}
Thus the target saving at each step lies in~$[3B_1 Q_s,5B_1 Q_s]$. By~\eqref{v:increment} the weaker step saves at most~$2B_1 Q_s$, and the stronger saves at least~$10B_1 Q_s$. Consequently the error~$U_j-\theta_j^{(l)}$ increases when the previous error was nonpositive and decreases otherwise. Until it changes sign its absolute value cannot grow. On crossing zero it has absolute value at most the larger of the step saving and the target saving, at most~$3B_2 Q_s$. Starting at zero gives (Figure~\ref{fig:target})`],
["Portions between runs and at both ends",S`From the first visit to a box to the last, the successive interval indices are nondecreasing. A walk can backtrack within a layer, but the transition between layers is directed. Thus~$a_j'\le a_{j+1}$. The portions between runs and at both ends use old weights, since both ends of a changed edge are box sites in the same tube. Put
\begin{equation*}
 m_0=a_1-1\,,\qquad m_J=K-a_J'\,,\qquad
 m_j=a_{j+1}-a_j'-1\quad(1\le j<J)\,.
\end{equation*}
If consecutive runs use a common interval, the two runs count it twice and~$m_j=-1$ corrects for this. Telescoping gives`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:13:31</summary>

````text
<current_time_reminder>It is 2026-12-13 14:13:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:13:47*

````text
exec
const S=String.raw,L=eval(load('onelines'));
await L('channels',[
["At an end the remote endpoint",S`\step{Every visit is close to the curve}
Write~$x,z$ for the endpoints of such an unchanged portion, taking~$x$ at a box (reverse the names at the initial end). Put~$h=(m+2)s$. Since~$|y(x)|\le D+1$,~\eqref{v:old} on the whole portion gives
\begin{equation}\label{v:motion}
 |P(z-x)|\le C_{D,H} Q_r Q_h+C P_K Q_h^2=o_K(W_r)\,,
\end{equation}
using~$Q_h/Q_r\le C K^{-\rho/4}$. In particular~$|y(z)|\le D+1$, even for a portion at an end, because a box site has~$|y|\le D+O_D(w/W_r)$.

Now split at any visit~$v$ between~$x,z$. Apply~\eqref{v:old} on the two pieces, using one bounded endpoint on each. Their costs sum to at most~$C'_{D,H}Q_r$, so
\begin{equation*}
 c_1\big(|P(v-x)|+|P(z-v)|\big)
 \le C'_{D,H}Q_r Q_h+2P_K Q_h^2\,.
\end{equation*}
This controls motion at every visit, including a return to the same box. Over the intervening times the curve varies by at most~$D h/r\le D K^{-1/4}$. A visit at a changed edge is already within~$O_D(w/W_r)$ of the curve. All visits therefore lie within~$\epsilon$ of the same curve once~$K$ is large. Together with~\eqref{v:one} this proves (P2).`],
["For (P1) use the minimizer",s=>s+S` All choices of~$K$ were uniform over the data, proving the deterministic implication on~$E$.`]
])
await eval(load('tracker'))({"2.9":"v:main E_x","2.10":"e:sampler, v:boxlow","2.11":"list before v:increment","2.12":"v:S through v:target","2.13":"v:lengths","2.14":"v:motion"})
await eval(load('b'))('sed -n \'138,275p\' src/match.tex',4200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



15 remaining
\end{tikzpicture}
\par\medskip
{\small\renewcommand{\arraystretch}{1.15}
\begin{tabular}{@{}clcc@{}}
 \toprule
 Row & Time interval & End heights & Offset\\
 \midrule
 1 & $[-2,-1]$ & $(y_J^k(-2),s_J)$ & $-x_J^k(-2)$\\
 2 & $[-1,-1/2]$ & $(s_J,y_J^{k'}(-1/2))$ & $x_J^{k'}(-1/2)$\\
 3 & $[1/2,1]$ & $(y_A^{k'}(1/2),0)$ & $z_A^{k'}(1/2)$\\
 4 & $[1,2]$ & $(0,y_A^k(2))$ & $-z_A^k(2)$\\
 \bottomrule
\end{tabular}}
\caption{The crossings for assignment~$(k,k')$. The heights at~$u=-1$ are~$s_A=-1$ and~$s_B=1$. Both problems use the same terminal price, so on the right we use only the suffix of~$A$. Thin lines connect the prescribed segments to the windows at~$\pm h$. The hatched bands give exact agreement.}\label{fig:four}
\end{figure}

In Proposition~\ref{v:main} the data bound~$D_c$ depends only on~$C_1$, with separation~$\min(\delta_1,1/2)$. Account for a common shift at most~$1/W_r$ when centering each interval to make the physical anchors identical at~$\pm1$ across samples.

Take~$D>D_c+5$. For each row apply Proposition~\ref{v:main} to each sample and the assignment sharing its weights in~$|y|\le D$ there. In the outer rows these environments coincide. In the inner rows the second environment uses the other sample outside, so the common weights have the required independence. Use identical parameters for both samples in each row. Write~$S_1,\ldots,S_4$ for the gains, $S_*=\sum_i S_i$, $H_*$ for the allowed excess in (P2) and~$\epsilon$ for the accuracy. Thus~$S_i\ge10H_*$. Assume for now the two conclusions (P1)--(P2) of Proposition~\ref{v:main}.

Below~$\delta_r$ denotes an error bound of the form
\begin{equation}\label{y:omega}
 \delta_r=C(h+\epsilon+L/r)^\beta+o(1)\,,
\end{equation}
with~$\beta>0$ decreased as needed, from Proposition~\ref{l:compact},~\eqref{l:short} and the motion bound with~$D_1$. The constant~$C$ may increase a bounded number of times. The~$o(1)$ is uniform in~$r$. These bounds and constants in~$C w_0^\beta$ are independent of~$H_*,S_i$ and the completion.

\subsection{Which crossings must a competitor use?}\label{y:hitsec}

Fix~$(k,k')$ and any admissible completion. Normalize prefixes for~$J$ by subtracting~$M_J^k-c_0^k$ and suffixes by subtracting~$c_0^k$, with superscripts denoting the original sample.

\begin{lemma}\label{y:upper}
For either~$J$ there is an ordinary competitor of priced cost at most
\begin{equation}\label{y:top}
 M_J^k-S_*+\delta_r\,.
\end{equation}
For an ordinary competitor required to use one given site of either window in~\eqref{y:regions}, the same holds with error~$C w_0^\beta+\delta_r$.
\end{lemma}

\begin{proof}
Use~$\pi_J^k$ to~$-2$, the two incoming prescribed crossings for~$J$, the two outgoing ones, and~$\pi_A^k$ from time~2. By the offsets in Figure~\ref{fig:four} it suffices to join the two inside anchors with cost at most
\begin{equation}\label{y:coreup}
 -x_J^{k'}(-1/2)-z_A^{k'}(1/2)+C w_0^\beta+\delta_r\,.
\end{equation}
Use
… [10015 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:13:47</summary>

````text
<current_time_reminder>It is 2026-12-13 14:13:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:13:53*

````text
exec
await eval(load('b'))('sed -n \'81,108p;288,310p\' src/match.tex; cat src/exchange.tex',4980)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5228)
Total output lines: 269

First obtain~$D_1$ from~$Z$, then~$C_1,D_c$ and the range in Lemma~\ref{y:upper}. The bounds after all four visits in Lemma~\ref{y:hit}, including~$C_2$, use only~$Z,C_1,D_c$ and the law. This fixes~$D,D_0$ and the threshold~$H_*$ ensuring all four visits before we choose~$\xi$. The first test gives a separation depending on~$\xi$, which determines the window width~$w_0$. Only after the second test is fixed do we choose~$h$ and the accuracy of the changes.

\subsection{Which curves and which costs?}

Work first in either original sample, suppressing the sample index. Write~$y_J(u)$ for the height of~$\pi_J$ at a cut. Let~$c_0$ be the cost of the suffix of~$\pi_A$ from time zero with terminal price. Define on the two witnesses
\begin{align*}
 x_J(u)&=\text{prefix cost to }u\text{ including price} - M_J+c_0\,,\\
 z_J(u)&=\text{suffix cost from }u\text{ including price} - c_0\,.
\end{align*}
Then~$0\le x_J(u)+z_J(u)\le\varepsilon_n$ and~$z_B(0)=o(1)$. Indeed exchange the suffixes from~$1/2$ onward, adjusting the starting heights on~$[0,1/2]$. By Proposition~\ref{l:compact} and~$|y_J(0)|\le\eta_n$ each suffix is available to the other problem at extra cost~$o(1)$, since terminal prices agree. By optimality and the estimates with~$D_1$,
\begin{equation}\label{y:bounds}
 |y_J(u)|+|x_J(u)|+|z_J(u)|\le C_1\quad (|u|\le3)
\end{equation}
at cuts, with~$C_1$ depending only on~$Z$ and the law.

\begin{lemma}\label{y:sep}
At~$u=-2,-1/2$ we have~$y_B(u)-y_A(u)\ge\delta_1>0$, where~$\delta_1$ can depend also on~$\xi$.
\end{lemma}

\begin{proof}
Suppose~$y_B(u)\le y_A(u)$ at one of these times. Reversal or equality gives a meeting by planarity and the initial order, using a layer where the order changes or the preceding layer at equality. Exchange the remaining walks there. Total cost is preserved, so each new walk has slack~$o(1)$. The new walk for~$A$ follows~$\pi_B$ through~$[-1/4,-1/8]$, sharing no edge there with~$\pi_A$. Both have small height at zero and thus satisfy the bound with~$D_1$, contradicting (a).

For small positive separation~$v$ exchange suffixes from~$u+1/8$ onward, adjusting starting heights on the intervening interval by Proposition~\ref{l:compact}. Total increase is at most~$C(v+L/r)^\alpha$. Each new competitor still has slack below~$\xi$ for small enough~$v$, giving the same contradiction.
\end{proof}

Set~$s_A=-1$, $s_B=1$. Prescribe linear curves with the endpoints and offsets in Figure~\ref{fig:four}. The outer offsets subtract the costs of approaching from sample~$k$. The inner ones restore those costs in sample~$k'$.

\begin{figure}[tb]
 \begin{scope}[xshift=7.32cm]
   \draw[pathB] \lowerpiece;
   \draw[pathA] \upperpiece;
 \end{scope}
\end{tikzpicture}
\caption{Splicing at a common vertex. Line styles indicate which initial problem the prefix belongs to. All weights agree along the interchanged pieces, so
… [17070 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:13:53</summary>

````text
<current_time_reminder>It is 2026-12-13 14:13:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:14:07*

````text
exec
await eval(load('b'))('sed -n \'72,101p\' src/exchange.tex; sed -n \'148,196p\' src/layers.tex; rg -n -C2 \'v:main|y:main\' notes/v1read.md',2050)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2107)
Total output lines: 84

\subsection{Which decisions can the change affect?}

Choose~$\delta_*=1/200$ and~$D'$ so large by~\eqref{i:det} that a simultaneous exception of probability~$C n^{-D'}$ has measure at most~$C n^{-2}$. Take~$Z$ by Lemma~\ref{x:freq} for fraction~$\delta_*$, then~$D_0,D$ by Proposition~\ref{y:main}. Use Proposition~\ref{m:good} with~$R_0=4$, range~$D_0$, $\eta_0=1/16$ to obtain~$\xi$ for test (a). Choose~$w_0$, then use the proposition again at~$\eta_0=w_0/10$ for~$\xi'$ in (b). Take~$h$ small as in Proposition~\ref{y:main}, requiring also that~\eqref{m:window} including optional errors be strictly below~$w_0$. Choosing~$\eta$ below fixes~$\Xi_r,p_*$.

Fix a positive integer~$B$ sufficiently large, in particular~$2^{1-B}\le h$. For~$r\in\mathcal D$ put
\begin{equation}\label{x:guard}
 P_r=\bigcap_{\substack{s\in\mathcal D\\s\ge 2^B r}}
       \ \bigcap_{I\text{ in }\eqref{y:four}\text{ at }r} E(I,s)\,.
\end{equation}
The four intervals belong to~\eqref{l:shell}. Thus~$P_r$ checks precisely the parts of earlier inner tests affected by~$\Xi_r$.

\begin{lemma}\label{x:protect}
Given~$\eta_1>0$ take~$B$ sufficiently large. For fixed sites and~$r$, with probability at least~$1-\eta_1$ both tests pass,
\begin{equation}\label{x:safe}
 P_r\,,\qquad \PP_\Xi(P_r\text{ fails after }\Xi_r)\le p_*/2\,.
\end{equation}
Here~$\PP_\Xi$ averages over fresh randomness given the input. Both tests use only the four intervals.
\end{lemma}

\begin{proof}
Since~$h_I=r/2$ or~$r$, failure of~$P_r$ requires~$U_I>Z 2^{B\lambda/2}$ on one of the four intervals. This probability tends uniformly to zero. By~\eqref{x:density} the mean failure probability after the change is at most~$C_\Xi\PP(P_r^c)$. Use Markov's inequality.
\end{proof}

Let~$K_r$ require that after~$\Xi_r$ both~$G_r^0$ and~$P_r$ hold and each sample's exterior arrays match its original ones. Since~$\Xi_r$ and the arrays use no data in the holes, $\PP_\Xi(K_r)$ is~$\mathcal F_r$-measurable. Set
\begin{equation}\label{x:op}
 L_r=A_r\cap B_r\cap P_r\cap\{\PP_\Xi(K_r)\ge p_*/2\}\,.
\end{equation}
Only~$A_r$ uses interior data. The approaching walks will show that~$L_r$ holds often.

\subsection{How often the change is available}
and then fix~$\lambda$ in~\eqref{l:weight}. These choices use just the law and the slope range.

\subsection{Motion and continuity at one radius}

For a cut site~$o$ write
\begin{equation}\label{l:coords}
 u(x)=(x_1-o_1)/r\,,\qquad y(x)=P_o(x)/W_r\,.
\end{equation}
Use cost unit~$Q_r$. For~$B\ge2$ set~$C_B^*=C_B(1+Z_r)^{C_B}$ and~$\alpha=\rho/2$.

\begin{proposition}\label{l:compact}
For~$L\le r\le N_*/(2B)$ the following hold in~$[-B,B]^2$ at scale~$r$.
\begin{enumerate}
\item Minimum costs between cuts at time separation at least~$1/B$ are bounded in absolute value by~$C_B^*$. Moving one endpoint transversely by at most~$v\le1$ within the square changes the minimum
… [5342 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:14:07</summary>

````text
<current_time_reminder>It is 2026-12-13 14:14:07 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:14:24</summary>

**Checking measurable paired selection**

**Checking sample-b assignments**

</details>

<details><summary>Reasoning summary — 2026-12-13 14:14:36</summary>

**Checking minimizer well-definedness**

</details>

#### Astra — 2026-12-13 14:14:38 UTC

The build is at 125 pages, six more than the working draft. Section 29 now puts the probability bound on a measurable event defined by tests on boxes. Once those tests pass, the argument works for every allowed curve. I’ll use the same structure for the hole fillings in Section 30.

*Tool call — 2026-12-13 14:15:08*

````text
exec
const S=String.raw,L=eval(load('onelines')),M=eval(load("multiEdit"));
await L('match',[
["Fix~$o,\\bar o$",S`Fix~$o,\bar o$ as in~\eqref{i:sites} in two independent samples. The second may be the reference problem of Section~\ref{i:goal}. Label the samples~$1,2$. Their prices, tilts and end cuts need not agree. For~$r$ in~\eqref{m:radii} use~$u=(v_1-o_1)/r$ and~$y=P(v-o)/W_r$ in each sample, with~$\bar o$ replacing~$o$ in the second. Translation by~$\bar o-o$ identifies these coordinates, including the two copies of each cut. The required layers exist in both samples by the margins in~\eqref{i:sites}.`],
["Call an assignment",S`Call an assignment \emph{confined} if every walk in~\eqref{i:short} relative to its own ordinary minimum uses both windows~$\mathcal W_\pm$ and stays in~$|y|<D/2$ between them. Test both sides of any displacement. Exterior arrays \emph{match} if~\eqref{i:windows} holds in the two lexicographic coordinates separately, allowing constants for each class on~$\mathcal W_-$ and a common constant on~$\mathcal W_+$. In particular these arrays are independent of how the holes are filled.`],
["For confined systems",S`For two confined assignments with matching arrays and identical holes, the matching conditions of Definition~\ref{i:conditions} hold. Take the two cuts at~$\pm h$ and the region between them in~$|y|<D/2$. Indeed, if the centers are~$(iL,jd),(\bar iL,\bar j d)$, the translated cutoff is~$\bar z=z+(\bar j-j)d$. The quantities~$v-tu$ in the physical midpoint rule~\eqref{i:fill} increase by exactly the same amount, with time there measured from the beginning of the layer. The same branch of that rule therefore applies. Both the tested midpoint and its upward translate lie in~$|y|<D$ since~$d/W_r=o(1)$, and the auxiliary input at a vacancy is common as well. This accounts for every cutoff in the cell, with or without the displacement.

Consequently, when the minima and selected walks exist as in Lemma~\ref{i:choicewalk}, Proposition~\ref{i:equal} identifies the two vectors`],
["in physical units. Indeed all modified",S`in physical units. The common constant in~\eqref{i:windows} on the right is important here. It cancels when comparing the two lags relative to~$\Delta$.`],
["A completion is admissible",S`A completion is admissible if~\eqref{y:Z} holds in~$|u|\le h$ for all assignments including modifications. Test whole layers, including~$|y|>D$. Since~$hr,r$ are division points in~\eqref{l:shell}, each interval of the test lies entirely inside or outside the time range of the holes. Thus before the changes Proposition~\ref{l:compact} applies in every assignment with any admissible completion.

\step{Attainment under replacement}
Work on original samples satisfying the finiteness conclusions in the proof of Lemma~\ref{i:choicewalk}, in particular finiteness of the set of simple competitors below any fixed level. Include every fixed option and the exterior problems at the window sites. These requirements hold almost surely. For fixed~$n,r$ the holes, the exchange regions and the sets of edges to be changed are finite. Arbitrary replacements of finitely many weights by finite nonnegative weights preserve attainment. Indeed on a simple part the cost changes by at most the sum of the absolute changes to the edge weights, uniformly over the part. For~\eqref{i:fill} only finitely many output coordinates are affected for each cutoff. The same finite-sublevel argument therefore applies after replacement. Secondary weights in~$[1,2]$ again allow erasing cycles and minimizing the second coordinate.

The deterministic comparison below uses the minimum pairs, which exist even if several walks attain them. For the actual exchange we will also need uniqueness. Each fixed exchange permutes independent coordinates. Each random change has output law of bounded density, as proved below. Thus the null set of ties from Lemma~\ref{i:choicewalk} stays null in these laws and, by~\eqref{o:integral}, for almost every exterior and almost every fresh completion.`],
["For every~$Z$ there exist",S`For every~$Z$ there exist~$D_0,D$ as above. For each~$\xi$ choose~$w_0$ so that for every~$\xi'$ the following holds for all sufficiently small dyadic~$h$. Given~$\eta>0$, there are additional tests on~\eqref{y:four} of joint probability at least~$1-\eta$, a random change there of bounded density, and a measurable event of inputs and fresh randomness. For every input satisfying the hypotheses and tests the event has section probability at least~$p_*>0$. On this event the change gives (i)--(ii) for every admissible completion.`],
["The change is a uniform choice",s=>s+S` The constants in the density bound and~$p_*$ may depend on~$\eta$ and all earlier choices, and are uniform in the prices,~$r,t$ and the completion.`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:15:08</summary>

````text
<current_time_reminder>It is 2026-12-13 14:15:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:15:22</summary>

**Defining y coordinates**

</details>

*Tool call — 2026-12-13 14:15:52*

````text
exec
const S=String.raw,L=eval(load('onelines')),M=eval(load('multiEdit'));
await L('match',[
["Suppose~$y_B(u)",S`The starts are strictly ordered. If~$y_B(u)\le y_A(u)$, take the first cut at which the strict order is lost. For equality the two walks use a common exit of the preceding layer. For strict reversal, erase cycles from the two crossings of that layer. Their four ends alternate on the boundary of a rectangle containing both crossings, so the two paths intersect. On the square lattice an intersection gives a common vertex. It belongs to the same layer copy for the two original walks.

Exchange suffixes at this vertex. Prices at the two starts are retained and both terminal prices are the same function of the exit height. Thus the sum of the two priced costs is unchanged. The new slacks are nonnegative and sum to at most~$2\varepsilon_n$. The new walk for~$A$ follows~$\pi_B$ through~$[-1/4,-1/8]$, sharing no edge there with~$\pi_A$. Both have small height at zero and thus satisfy the bound with~$D_1$, contradicting (a).`],
["Take~$D>D_c+5$.",S`Take~$D>D_c+5$. Each row in Figure~\ref{fig:four} prescribes two changes, one for each source of the row weights. More precisely, for a fixed sample~$b\in\{1,2\}$ consider the following two uses of its data.
\begin{enumerate}
\item In rows~1 and~4 take~$k=b$. The weights in the row are those of~$b$ for either choice of~$k'$, because the assignment only replaces layers between~$-1$ and~$1$.
\item In rows~2 and~3 take~$k'=b$. The two choices of~$k$ give environments agreeing in~$|y|\le D$ by midpoints. The common weights from~$b$ are independent of their joint exterior. Both the curves and the offsets for this row depend only on~$b$.
\end{enumerate}
Apply Proposition~\ref{v:main} to each of these eight problems, using identical parameters for both samples in each row. Its entire common region~$|y|\le D_c+1$ in the local coordinates lies in~$|y|<D-1$. The two changes in one row act on different samples. Different rows have disjoint ordinary edge sets, since they consist of whole layers and the shared cuts carry no vertical edges. Thus every walk tested by (P1)--(P2) in one row keeps its cost under the other row changes and under all completions. In an inner row the simultaneous assertion of Proposition~\ref{v:main} covers both choices of exterior, even for walks leaving~$|y|\le D$.

Write~$S_1,\ldots,S_4$ for the gains, $S_*=\sum_i S_i$, $H_*$ for the allowed excess in (P2) and~$\epsilon$ for the accuracy. Thus~$S_i\ge10H_*$. Assume for now the two conclusions (P1)--(P2) of Proposition~\ref{v:main}.`],
["The normalized prefix to first mark",S`\step{The two exterior pieces}
The normalized prefix to first mark and suffix from last mark cost at least~$-C_D$ each. Indeed in sample~$k$ connect the first mark to~$\pi_J^k$ at time~3 and continue. Its suffix there costs~$c_0^k+O(1)$ by~\eqref{y:bounds} and the resulting option costs at least~$M_J^k-\varepsilon_n$. For the reverse comparison connect from~$\pi_J^k$ at~$-3$. Both connections cost at most~$C_D$ by Section~\ref{l:ends} and Proposition~\ref{l:compact}.

Here is why both comparisons are legitimate options in sample~$k$. The retained piece has its original weights up to the mark. A displacement already in the piece is kept. If we stop inside a modified layer, finish it with that same modification in sample~$k$. In the reverse construction, if the retained suffix starts inside this layer, enter without a displacement, as allowed by Definition~\ref{i:options}. When adjoining at a transition keep the height on the specified side, shifting the other height by at most~$d/W_r=o(1)$ if the displacement is retained. If the retained piece has used neither the modification nor the displacement, an ordinary connection suffices. There is no label constraint on the new walk.

\step{Counting the four visits}`],
["Between the marks remove",S`The order of visits to distinct rows is their time order, even if a walk backtracks inside one layer. Between the two extreme marks remove each visited row's first-to-last box segment. At most five complementary pieces remain. They use the completed assignment before the changes, and their endpoints are bounded, so each costs at least~$-C_D$ by the bounds after Proposition~\ref{l:compact}, including options. If~$\mathcal I$ denotes the visited rows and~$b_i$ the removed costs,~\eqref{y:comp} implies
\begin{equation*}
 \sum_{i\notin\mathcal I} S_i+\sum_{i\in\mathcal I}(b_i+S_i)
     \le 1+7 C_D\,.
\end{equation*}
Each summand in the second sum is at least~$-D_c-1$ by (P2), also when~$b_i>-S_i+H_*$. Take~$H_*>1+7C_D+4(D_c+1)$. Since~$S_i\ge10H_*$, no row can be missing and every~$b_i$ is at most~$-S_i+H_*$. Thus~\eqref{v:force} applies in all four rows.`],
["Now the first and last marks",s=>s.replace("Now the first and last marks are in rows~1 and~4.",S`All central marks occur after the visits in row~1 and before those in row~4. Hence the first and last marks are box visits in these two outer rows.`)]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:15:52</summary>

````text
<current_time_reminder>It is 2026-12-13 14:15:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:16:22*

````text
exec
const S=String.raw,L=eval(load('onelines'));
await L('match',[
["Continuing on~$\\pi_l^k$",S`Continue on~$\pi_l^k$. For~$l=J$ the resulting walk costs at least~$M_J^k$. For~$l\ne J$ we claim that it costs more than~$M_J^k+\xi$. Otherwise we have two walks for~$J$ of slack at most~$\xi$, namely this competitor and~$\pi_J^k$. Both pass near zero at the central cut, so both obey the bound with~$D_1\le D_0$. On~$[-5/4,-1]$ the competitor agrees with~$\pi_l^k$. The two approaching walks have no common edge there, contradicting (a).

Subtracting the connection and continuation costs thus gives the first bound of~\eqref{y:outerbound}, since~$\pi_l^k$ has slack at most~$\varepsilon_n=o(1)$. For the second connect from~$\pi_A^k$ at~$3/2$ to the last site of~$B_4$ and use optimality for~$A$ with the common terminal price.`],
["Interchange~$w,w'$ for equality.",S`Here each~$D$ denotes the pair of minimum primary and secondary costs. To obtain the reverse inequality start with a minimizing prefix to~$w'$ in the assignment and one to~$w$ in the original sample. The argument gives a common vertex for this pair too. Antisymmetry of lexicographic order gives equality of the pairs in~\eqref{y:lex}. Subtracting coordinatewise,
\begin{equation*}
 D_{k,k'}^J(w')-D_{k'}^J(w')
       =D_{k,k'}^J(w)-D_{k'}^J(w)\,.
\end{equation*}
This is precisely a constant shift in each coordinate on the earlier window. For suffixes use the second band with~$J=A$ and the common terminal price. The same subtraction gives a shift independent of the class. This proves (ii), the exterior condition in Definition~\ref{i:conditions}.`],
["Apply Proposition~\\ref{v:main} eight times",S`Use the eight applications of Proposition~\ref{v:main} with input exceptions at most~$\eta/8$ each. The additional tests are their eight input tests. These use only the indicated rows. For the random change, generate all eight lists with independent uniforms and choose an entry uniformly on each list, independently of everything else. For fixed entry indices the operations use disjoint sets of independent coordinates, so the density bounds multiply. Averaging gives the same bound for the random change.

\step{One event for all completions}
On inputs with approaching walks choose the first witnessing pair in a fixed enumeration in each sample. The witnesses determine the straight lines, anchors and offsets in Figure~\ref{fig:four}. Form the event that the hypotheses and input tests hold, that the eight events~$E$ of Proposition~\ref{v:main} occur, and that the chosen entries satisfy (P1)--(P2) for these data. All these conditions are measurable. In particular with these specified curves the last tests compare countably many walks to measurable heights and costs. The choice of witnesses is used only in defining the event. The change itself inspects no weights outside the rows.

On every passing input the eight events have joint conditional probability at least~$2^{-8}$ by independence of the fresh uniforms. On their intersection each list has at least one suitable entry. If~$N_1,\ldots,N_8$ bound the list sizes, the section probability is therefore at least
\begin{equation}\label{y:prob}
 p_*=2^{-8}\prod_{i=1}^8 N_i^{-1}\,.
\end{equation*}
The deterministic argument from Lemma~\ref{y:upper} through~\eqref{y:lex} works on this event for every admissible completion. No probability is taken over a universal condition on completions.`.replace(S`\end{equation*}`,S`\end{equation}`)]
])
await eval(load('tracker'))({"2.15":"y:vector after i:fill translation","2.16":"y:lex subtraction","2.17":"i:choicewalk plus y:Z finite replacements and densities","2.18":"y:sep order reversal","2.19":"y:four to y:omega, y:prob","2.20":"y:hit exterior pieces and counting","2.21":"y:outside case split"})

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



8 remaining
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:16:22</summary>

````text
<current_time_reminder>It is 2026-12-13 14:16:22 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:16:26 UTC

Section 30 now shows how the four rows work in both samples, why the changes do not interfere, and how two inequalities in lexicographic order give equality in both cost coordinates. The first-success involution and the weighted counting argument in Section 31 are next.

<details><summary>Reasoning summary — 2026-12-13 14:16:40</summary>

**Checking §30 witness selection**

</details>

*Tool call — 2026-12-13 14:17:05*

````text
exec
const S=String.raw,L=eval(load('onelines')),M=eval(load('multiEdit'));
await L('exchange',[
["under product law, writing~",S`under product law, writing~$\Xi_r$ also for the output. By simple function approximation, for any nonnegative measurable~$f$ of the two samples,
\begin{equation}\label{x:function}
 \E[f(\Xi_r)]\le C_\Xi\E[f]\,.
\end{equation}
The left side averages also over the fresh randomness. These bounds hold for each fixed site pair, with the change depending on that pair and~$r$.`],
["Include the empty subset.",S`Include the empty subset. On the layer immediately following the central cut impose~\eqref{x:test} also after~\eqref{i:fill} for every cutoff in the cell, in each arrangement of the ordinary and auxiliary fields. This is the entire fixed list of modifications in Definition~\ref{i:options}. We test it without using labels, prices or the walks selected by either optimization. Write`],
["where~$A_r$ uses the intervals",S`where~$A_r$ uses the intervals in~$|u|\le h$ and~$B_r$ the others. The boundaries~$\pm h$ are division points for large~$n$. The test~$A_r$ uses all heights of these layers, including exterior heights at the same times. The swaps commute, since on each corresponding pair of coordinates they act by the same transposition or by the identity. Composing with any one of them permutes the subsets tested in~$A_r$. In particular~$A_r$ is invariant under every indicated swap.`],
["For fixed sites and~$I,r$",S`Fix the sites and~$I,r$. An interval at time distances~$[h_I,2h_I]$ from the central cut can only be affected by swaps at radii at least~$h_I$. For the two initial intervals at distances~$[0,L]$ the same assertion follows from~$h_I=L$ and the minimum radius. When~$r\ge h_I$ there are at most~$1+\lfloor\log_2(r/h_I)\rfloor$ dyadic radii between~$h_I$ and~$r$. Taking all subsets therefore gives at most~$2r/h_I$ arrangements on~$I$. For~$r<h_I$ there is just one. Each arrangement is a fixed permutation of coordinates and has product law. Omitting modifications put`],
["Let~$\\mathcal F_r$ be the sigma",S`Let~$\mathcal F_r$ be the sigma field outside the two holes~$\mathcal H_r$, including exterior heights at the same times. Require the attainment and uniqueness of Lemma~\ref{i:choicewalk} in the four assignments, and include this full probability requirement in the event~$J_r$ given by`],
["For the decision use",S`All four assignments are fixed coordinate maps. Confinement fails if some finite walk in a specified option has the required cost but misses a window or leaves the region. This is a countable union. The arrays are measurable by Lemma~\ref{i:choicewalk}. Subtracting their values at one fixed site in each window reduces the matching test to finitely many equalities. Thus~$J_r$ is measurable.

For the decision use`],
["Integrate over fresh variables in the holes.",S`More explicitly, split a realization into exterior~$x$ and interior~$z$ and write~$\rho_r$ for the joint product law of all weights in the two holes, including auxiliary and secondary weights. Then
\begin{equation}\label{x:integral}
 g_r(x)=\int\one_{A_r}(x,z)\one_{J_r^c}(x,z)\,\rho_r(\diff z)\,,
 \qquad G_r^0=\{g_r=0\}\,.
\end{equation}
This is the version~\eqref{o:integral}. It tests only the exterior. In particular~$\PP(G_r\cap J_r^c)=\E[\one_{\{g_r=0\}}g_r]=0$. The separate requirement~$A_r$ in~$G_r$ tests the actual filling.`],
["The swap~$\\sigma_r$ permutes second",S`The swap~$\sigma_r$ permutes the second indices in the four assignments. Hence it preserves~$J_r$ as well as~$A_r$. It acts separately on the exterior and interior coordinates in~\eqref{x:integral}, and its interior permutation preserves~$\rho_r$. Changing variables there gives~$g_r(\sigma_r x)=g_r(x)$, writing~$\sigma_r x$ for the swapped exterior. For~$l\le hr$ the entire region~$\mathcal C_l$ lies inside~$\mathcal H_r$, since~$W_l\le W_r$. Thus~$\sigma_l$ leaves~$x$ fixed and preserves~$A_r$ by the subset test. This proves both invariances.

On~$J_r$ the assignments~$(1,1)$ and~$(2,1)$ have the same hole and matching exterior arrays. So do~$(2,2)$ and~$(1,2)$. Proposition~\ref{i:equal} identifies their respective vectors, as explained at~\eqref{y:vector}. The actual swap sends the original pair~$(1,1),(2,2)$ to~$(1,2),(2,1)$. This exchanges the two vectors, and item~3 controls the change of~$\Delta$.`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:17:05</summary>

````text
<current_time_reminder>It is 2026-12-13 14:17:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:17:55*

````text
exec
const S=String.raw,L=eval(load('onelines'));
await L('exchange',[
["Thus on a sufficiently spaced decreasing list",S`\begin{lemma}[First successful radius]\label{x:first}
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
The fixed swap~$\sigma_{r_j}$ preserves the first factor by Lemma~\ref{x:decision}. It preserves each earlier failure by the other invariance in that lemma, since~$r_j\le h r_i$. Hence it maps~$\mathcal S_j$ to itself up to null sets. The list is finite, so the exceptional sets and their images under the fixed swaps can all be discarded. On~$\mathcal S_j$ the second application of~$\Phi$ then uses the very same swap. On~$\mathcal S_{J+1}=\{j_*=J+1\}$ neither application changes anything.

For any measurable~$B$ the fixed permutations give
\begin{align*}
 \PP(\Phi^{-1}B)
 &=\PP(\mathcal S_{J+1}\cap B)
       +\sum_{j=1}^J\PP(\mathcal S_j\cap\sigma_{r_j}^{-1}B)\\
 &=\PP(\mathcal S_{J+1}\cap B)
       +\sum_{j=1}^J\PP(\mathcal S_j\cap B)=\PP(B)\,.
\end{align*}
The statements on success follow on each piece from Lemma~\ref{x:decision}.
\end{proof}

It remains to show that a suitable list makes the mass of~$\mathcal S_{J+1}$ small. This is where we use the changes~$\Xi_r$.`],
["Choose~$\\delta_*=1/200$",s=>s.replace(S`Choosing~$\eta$ below fixes~$\Xi_r,p_*$.`,S`We choose the test error~$\eta$ in the proof of Proposition~\ref{x:typical} below. This fixes the law of~$\Xi_r$, the lower bound~$p_*$ in~\eqref{y:prob} and the density bound~$C_\Xi$. Only then do we choose a second error~$\eta_1$ and the spacing~$B$.`)],
["Fix a positive integer~$B$",s=>s.replace("Fix a positive integer~$B$ sufficiently large, in particular~",S`For a positive integer~$B$ satisfying~`).replace(S`$\le h$. For~`,S`$\le h$. For~`).replace(S`$2^{1-B}\le h$. For~$r\in\mathcal D$ put`,S`$2^{1-B}\le h$ and for~$r\in\mathcal D$ put`)],
["Require~$E_r$ except",S`Require~$E_r$ except on a fraction~$\delta_*$ by Lemma~\ref{x:freq}. We explain the probability bounds for the two remaining groups of tests. For fixed sites the tests of Proposition~\ref{y:main} at~$r$ use just the layers at time distances~$[r/2,2r]$ on either side of the central cut, in the two samples. At~$4r$ the corresponding range is~$[2r,8r]$. Only the cut is shared, with no ordinary edges in common. Thus within either parity of dyadic indices these tests are independent. If more than a fraction~$\delta_*$ fail, one parity has at least~$\delta_*|\mathcal D|/2$ failures. Summing over subsets bounds the probability by
\begin{equation*}
 2\cdot 2^{|\mathcal D|}\eta^{\delta_*|\mathcal D|/2}\,.
\end{equation*}
Since~$|\mathcal D|\ge c\log n$, choose~$\eta$ small enough to sum over all pairs with exponent~$D'$. With~$p_*,C_\Xi$ now fixed, choose~$\eta_1$ small enough for the same sum and then~$B$ by Lemma~\ref{x:protect}. The second group~\eqref{x:safe} has the same independence by that lemma. Its conditional probability test integrates out the fresh randomness and uses only the four intervals at~$r$.`],
["At each remaining radius",S`At a remaining radius the empty subset and~$\{r\}$ in~$E_r$ give the interval hypotheses of Proposition~\ref{y:main} for all four assignments. Use its measurable event of section probability at least~$p_*$. The exterior arrays then match as required by~$K_r$. Let~$x'$ be the new exterior. For each interior~$z$ with~$A_r(x',z)$ the same two subsets of swaps give the interval tests in the central layers. Thus~$z$ is an admissible completion.

For almost every original input and almost every choice of the change, at~$x'$ the four assignments have the required minima and uniqueness for~$\rho_r$-almost every completion. Indeed under product law the set of exteriors with a positive integral of the exceptional indicator has probability zero by~\eqref{o:integral}. The law of the output exterior is absolutely continuous by~\eqref{x:density}. Integrating first in the randomness of the change gives the assertion for almost every original input. We discard these null sets for all the finitely many site pairs and radii.`],
["All four assignments are then",s=>s.replace(S`All four assignments are then confined.`,S`On the event of Proposition~\ref{y:main} all four assignments are then confined for~$\rho_r$-almost every completion with~$A_r$.`).replace(S`hence~$G_r^0$ after the change.`,S`hence~$g_r(x')=0$ in~\eqref{x:integral}.`)],
["Fix a list~",s=>s.replace(S`Let~$j_*$ be the first~$j$ with~$G_{r_j}$, or~$J+1$ if none.`,S`Since~$2^{-B}\le h$, Lemma~\ref{x:first} applies with first success index~$j_*$.`)],
["For each fixed pair of sites the event",S`To see this before summing over sites, fix~$o,\bar o$ and put~$W_o^*=\Lambda_o\bar\Lambda_{\bar o}$. Use the change~$\Xi_{r_j}$ for this pair only. For the nonnegative function~$f=W_o^*\one_{\{j_*=j\}}\varrho^{a_j}$, Lemma~\ref{x:preserve} gives at each eligible input, up to null sets,
\begin{equation*}
 \E_\Xi[f(\Xi_{r_j})]\ge
 \frac{p_*}{2} W_o^*\,\one_{\mathcal U}\one_{\{j_*>j\}}
       \one_{L_{r_j}}\varrho^{a_j}\,.
\end{equation*}
Indeed all earlier failures persist and all the earlier indicators counted by~$a_j$ are unchanged. The two vectors are unchanged as well. Integrate in the input and apply~\eqref{x:function} to bound the left side by~$C_\Xi\E[f]$. Only now sum over the pairs of sites, giving~\eqref{x:charge}.`],
["Fix the sampled list.",S`Fix the samp
… [930 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



0 remaining
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:17:55</summary>

````text
<current_time_reminder>It is 2026-12-13 14:17:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:17:57*

````text
exec
await eval(load("reviewbuild"))(1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:


78194
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:17:59</summary>

````text
<current_time_reminder>It is 2026-12-13 14:17:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:17:59</summary>

````text
<command_sessions>running 78194</command_sessions>
````

</details>

*Tool call — 2026-12-13 14:18:03*

````text
exec
text(await tools.write_stdin({session_id:78194,chars:"",yield_time_ms:1000}))
text([load("xrefbook"),load("checkpages"),load("bsh8"),load("bv")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"b52287","wall_time_seconds":0.000008626,"exit_code":0,"original_token_count":329,"output":"planar words 51887 lines 5607 labels 616\nOutput written on planar.pdf (129 pages, 1174182 bytes).\nPages:           129\nFile size:       1174182 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords have\n60:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n111:\\newlabel{fig:arms}{{2}{11}{The graph after cont\n179:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n220:\\newlabel{fig:tilt}{{3}{25}{Extension in the ori\n298:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n332:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n522:\\newlabel{fig:pairs}{{6}{69}{A pair charged by b\n547:\\newlabel{fig:layers}{{7}{72}{The experiment in \n588:\\newlabel{j:dyadic}{{23.14}{78}{Comparison on su\n589:\\newlabel{j:log}{{23.15}{78}{Comparison on succe\n590:\\newlabel{main:shape}{{23.16}{78}{Comparison on \n615:\\newlabel{fig:jump}{{8}{82}{The same piece in th\n700:\\newlabel{fig:forcing}{{9}{96}{A pair witnessing\n719:\\newlabel{fig:offset}{{10}{99}{Three radii in~\\e\n784:\\newlabel{fig:target}{{11}{112}{Controlling the \n808:\\newlabel{fig:four}{{12}{117}{The crossings for \n827:\\newlabel{fig:splice}{{13}{121}{Splicing at a co\n858:\\newlabel{fig:nested}{{14}{127}{Two radii, enlar\n"}
["async (name='test',out='test')=>await eval(load('b'))(\"python3 /home/scott/.codex/skills/cross-section-consistency/scripts/cross_refs.py out/\"+name+\".tex --aux out/\"+name+\".aux --unit section --statement-envs maintheorem --out out/xref-\"+out+\"; head out/xref-\"+out+\"/cycles.tsv; head -3 out/xref-\"+out+\"/citations.tsv; cp out/\"+name+\".json out/xref-\"+out+\"/spans.json\")","async (start,end,width=285,name=\"planar\",dir=\"out\",wd=load(\"bdir\"))=>{let base=dir+'/raster/check';let cmd=\"mkdir -p \"+dir+\"/raster; nice -n 15 pdftoppm -f \"+start+\" -l \"+end+\" -scale-to-x \"+width+\" -scale-to-y -1 -png \"+dir+'/'+name+\".pdf \"+base+\"; ls \"+base+\"-*.png | sort\"; let r=await tools.exec_command({cmd,workdir:wd,yield_time_ms:10000}); if(r.exit_code)text(r);let files=r.output.trim().split(\"\\n\").filter(f=>f.startsWith(base)&&Number(f.split('-').pop().split('.')[0])>=start&&Number(f.split('-').pop().split('.')[0])<=end); for(let f of files){image(await tools.view_image({path:wd+\"/\"+f}))}}","intro basic contact rate change upper trials balance firstsmooth orient separate pin flatness windows negative zero natural doubling profiles crossings stability response smoothing identity layers approach encounters marks","async (pages=[1],width=910,name=\"test\")=>{for(let p of pages){let r=await tools.exec_command({cmd:\"pdftoppm -f \"+p+\" -l \"+p+\" -singlefile -scale-to-x \"+width+\" -scale-to-y -1 -png out/\"+name+\".pdf out/page\",workdir:load
… [115 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:03</summary>

````text
<current_time_reminder>It is 2026-12-13 14:18:03 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:03</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 14:18:10 UTC

The revised lattice paper builds at **129 pages**, 12 more than the frozen draft. I’ve made a first pass through all 47 observations. The first-success argument is now a lemma proving that the chosen index stays fixed, the swap undoes itself, and the product law is preserved. I’ll check the revised proofs and page layouts before freezing the PDF.

*Tool call — 2026-12-13 14:18:12*

````text
exec
await eval(load("b"))("wc -wl src/{identity,layers,approach,encounters,marks,channels,match,exchange}.tex; python3 tests/pdfcheck.py out/planar.pdf; python3 tests/notation.py out/planar.tex; cat tests/textlint.py | head -55; sed -n '55,128p' src/exchange.tex",2100)
await eval(load("xrefbook"))("planar","precheck")
await eval(load("checkbk"))(load("bsh8")+" front road channels match exchange")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

Warning: truncated output (original token count: 2337)
Total output lines: 129

   319   2892 src/identity.tex
   267   2568 src/layers.tex
   217   2170 src/approach.tex
   257   2730 src/encounters.tex
   190   2085 src/marks.tex
   233   2323 src/channels.tex
   342   4056 src/match.tex
   288   2610 src/exchange.tex
  2113  21434 total
out/planar.pdf 129 pages, 908 named destinations, Counter({'good': 1498, 'urls': 12})
23 em or fewer chars on last line of a page [(1, '1'), (2, '2'), (6, 'e'), (18, 'T (0, (n, ⌊nt⌉)).'), (20, '2u'), (24, 'Q'), (26, 'as P(P1 = υ) = 0.'), (30, 'width restriction.'), (31, '(log log n)4'), (36, '|y−a0 |≤3l'), (37, 'take L = ⌈(log n)16 ⌉.'), (48, 'depending on ϵ.'), (51, 'This gives (17.5).'), (54, 'One can take β− ≥ 1/10.'), (55, 'preceding estimate.'), (58, 'prescribed paths.'), (62, 'Ql'), (67, 'Q/(20 m).'), (69, '\x01'), (73, 'Brownian motion.')]
Possible artifacts []
p2 links to sections [1, 6, 8, 12, 16, 18, 21, 23, 28, 30, 32, 36, 39, 43, 45, 48, 50, 53, 57, 61, 65, 71, 74, 79, 86, 92, 97, 103, 108, 114, 122, 129]
short pages []
bad links []
out/planar.tex 5607 lines
Probabilistic operators Counter({'\\E': 135, '\\PP': 82, '\\Var': 15, '\\Cov': 5})
Unused macros
Every variance occurrence:
  89 \DeclareMathOperator{\Var}{Var}
 131  \Var[T(0,z)]\asymp |z|^{2/3}\,,\qquad \E[T(0,z)]-\mu(z)\asymp |z|^{1/3}\,.
 197  \Var[T_{n,t}]\asymp R(n,t)^2\qquad (n\ge1,\ |t|\le1)\,.
 205 ncentration at the scale~$\sqrt{\Var[T]}$ and a power improvement on linear variance. Armstrong and Bou-Rabee~\cite
 870  \Var[T_{n,t}]&\le C\big(n^{2\chi}+n|t-t_0|\big)\,,\\
1286  c n^2\le C n w\,\Var[T_{n,t}]\le C n w\, Q^2\,.
1882  \Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2\,.
1895 \ref{q:natural}. In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. In
2282     \le\sqrt{\E[X^2]\,\Var[T_*]}\le C_L k^{1/2+\rho}\sqrt{\Var[T_*]}\,.
2282 [T_*]}\le C_L k^{1/2+\rho}\sqrt{\Var[T_*]}\,.
2284 ther hand~\eqref{u:tail} gives~$\Var[T_*]\le C k^{2\rho} (Q^{(L)})^2$ by~\eqref{q:interval}. Taking~$k$ arbitrarily
2474  \E[X_s]\ge c Q_s\,,\qquad \Var[X_s]\ge c Q_s^2\,,
2477 ~$\E[T(0,z)]-\mu(z)\asymp \sqrt{\Var[T(0,z)]}$ for every nonzero lattice vector~$z$.
2490  c k\le\liminf\frac{\Var[X_{ks}]}{Q_s^2}\le C k^{2\beta_+}\,.
3369 Indeed~$\Var[Z_R]=2R/\sigma^2$ and~$\Cov[-\sigma\Bw(Y),Z_R]=Y$ on the interval. A shift of 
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
  
… [7025 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:13</summary>

````text
<current_time_reminder>It is 2026-12-13 14:18:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:18:18*

````text
exec
await eval(load('b'))('python3 tests/textlint.py | head -55; sed -n \'1,142p\' src/identity.tex|head -123; cat notes/47.txt|tail -11',2620)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 3852)
Total output lines: 189

cite road 112 nd difference & \eqref{intro:secon
cite road 113 terminal tilt & \eqref{b:D}, \eqre
cite road 114  its majorant & \eqref{u:R}\\
cite road 115 rm at~$(1,t)$ & \eqref{u:gradmu}\\
cite road 116 slope~$g'(t)$ & \eqref{d:tangent}\
cite road 117 at length~$s$ & \eqref{d:units}\\
cite road 118 g the support & \eqref{d:red}, \eq
cite road 119  its location & \eqref{g:dual}\\
cite road 120 length, shift & \eqref{h:sizes}, \
cite road 121 ir difference & \eqref{h:U}\\
cite road 122 s coefficient & \eqref{h:resp}, \e
cite road 123 ment at a cut & \eqref{i:X}, \eqre
cite road 124 s and samples & \eqref{x:measure}\
punc basic 25 oordinate and exchangeability to get -- p(|\lambda|\tau'_e)]
 \le C n\lambda^2\E[Z] -- for~$|\lambda|\le b/2$. Indeed an increase re
punc contact 5 racting the linear tilt. The process -- 
 F_{N,q}(i)=\min_j\{D_N(i,j)-q(j-i)\} -- is stationary in~$i$. The following estimate 
punc rate 72 ant slope on~$[0,1/s]$ is bounded by -- \log s}{(\log s)^{1/10}}\le(\log s)^{-1/20} -- for all sufficiently large~$s$. This is~\eqre
punc rate 131 oints along the chord. With~$q=w-u$, -- 
 \mu(q)+\mu(z-q)\le\mu(z)+C_2 h -- by homogeneity and the triangle inequality. I
punc change 42 c$ for which the old field satisfies -- onal path in Lemma~\ref{d:find} is absent.} -- On a minimizing tail from~$p$, between the la
punc upper 123 nates subtract the linear expression -- dot(nr,tnr+w y)\,,\qquad
 \zeta=(g(t)-tp,p) -- from a cost and divide by~$Q$. Call the resul
punc trials 4 $Q$, is bounded in absolute value by -- d
 P(r,y)=P_0(r)+\max(1,r^\alpha)\sqrt{|y|} -- outside probability~$\exp(-v)$, $v\ge1$. To s
punc trials 9 nd~\eqref{u:ampl}. For the other use -- Z\sqrt{s|t'-t|}=Z\sqrt{w|y|}\le Q\sqrt{|y|} -- by~\eqref{u:wbd}. Rounding physical positions
punc trials 20 free cost from the anchor is at most -- 
 C\theta a+C a^\rho\Psi(v/x) -- except with probability at most~$C\exp(-v)$, 
punc trials 36 ree costs between the cells below by -- C\Psi(v/x)\big(a^\rho+P(r+2a,y)\big)-O(1/Q) -- outside probability~$C\exp(-v)$. For~$p_0$ re
punc trials 50 ests with positive errors bounded by -- 
 C k^{-\rho}\Psi(v/x) -- outside probability~$C\exp(-v)$ for~$v\ge1$. 
punc trials 54 ming to at least~$d$ is then at most -- 
 C_{k,C_0,d} \exp(-c(C_0,d) k^{\rho/2} x) -- for large~$n$ at fixed~$k$. Indeed truncate a
punc balance 15 e2$ and for some fixed~$\kappa_0>0$, -- 
 |p_v|\le\mv-\kappa_0 -- for large~$n$. Indeed the ordinary case follo
punc balance 37 extend} the reduced cost is at least -- 
 |Y_2-Y_1|-C-C v_0^2(1+|d_1-d_2|^{1/2}) -- outside probability~$C\exp(-v_0)$. Hence the 
punc balance 98 ween the faces with endpoints~$X,Y$, -- X-a)+\varphi_2(Y-b)\ \ge\ U_N(a,b)-o_\PP(1) -- uniformly over walks in any polynomial-size b
punc balance 114 we obtain for all minimizers at zero -- M-\tfrac14)(|X|+|Y|)\le 2M\lambda+M/w'+J_n' -- wit
… [7626 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:18</summary>

````text
<current_time_reminder>It is 2026-12-13 14:18:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:18:25*

````text
exec
await eval(load('b'))('python3 tests/textlint.py src/{identity,layers,approach,encounters,marks,channels,match,exchange}.tex|head -39; head -110 ../rewrite/PLAN.md',1200)
await eval(load('checkpages'))(79,91,197)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

Warning: truncated output (original token count: 2376)
Total output lines: 59

punc layers 31 :lin}--\eqref{l:up} the common error -- )+\log H^{(l)}(x,y)\right)^{C_\epsilon} Q_l -- with a variable~$Z_I=Z_I(o,t)\ge1$ measurable
punc layers 53 ntervals of layers at time distances -- ,\quad [L,2L]\,,\quad[2L,4L]\,,\quad \ldots -- stopping after covering distances~$N_*$. Put
punc layers 102 a_1<\lambda_2<1/20$ consider the set -- L:n^{1-\lambda_2}\le r\le n^{1-\lambda_1}\} -- of radii with integer indices. In particular~
punc layers 114  interval~$I$ can contribute at most -- >Z\}}\big(2+2\lambda^{-1}\log_2(Z_I/Z)\big) -- to the number of exceptional radii. For every
punc layers 127 ficiently small~$u_{**}<u_*/2$. Take -- 
 \rho_1<\rho_2<\rho_3<1 -- with~$\rho_1$ from~\eqref{g:shrink}. If~$X\ge
punc layers 195 rence at most~$v\le1$ it improves to -- 
 -C_B^*(v+L/r)^\alpha -- by~\eqref{l:lin} with~$L\le l\le vr+2L$. Betw
punc layers 226  form on the displacement is at most -- _t(t'-t)+|q-p|\,|P'(w)|\le \mathcal L_n Q_s -- by~\eqref{g:upper}. This proves the last asse
punc approach 92 east~$a k_1 Q_s$. For~$B\le a\le2B$, -- 
 \exp(-C_B k_1)\le F(a)\le \exp(-c_2 k_1) -- with~$C_B,c_2$ independent of~$D$. Indeed for
punc encounters 89 r$ a grid point accounts for at most -- 
 C(1+r/L)(1+W_r/W_L)\le C n^{2\theta/5} -- locations by~\eqref{w:growth}. Integrate~\eqr
punc encounters 147  locations in this way are used. Set -- u|\le \overline R_0 r,\ |P_z(v)|\le D W_r\} -- in these layers, with~$D>10\overline R_0$ fix
punc encounters 205 nd~$|P_z|\le(D-1)W_r$ throughout. On -- 
 [u-(R_0+1)r,u+(R_0+1)r] -- require cut diameter at most~$\eta_0 W_r/2$ a
punc encounters 209 nder} gives for small~$0<\sigma\le1$ -- 
 \PP(B_z\mid\mathcal F_z)\le\xi -- for large~$n$. Indeed the units at length~$2\
punc marks 66 ly. This gives charged value at most -- +1}(w')-H_{i+1}(w)\le V(b)+\mathcal L_n Q_L -- by~\eqref{m:continuation}. Its height at~$i$ 
punc marks 127 ef{o:count} with temporary exponents -- -\lambda_2'<1-\lambda_1'<19/20+\epsilon_1/2 -- and~$0<\upsilon'<\lambda_1'/2$ so small that~
punc marks 167 at~$o$, have sites at cut~$i$ within -- 
 n^{-h_0/2} W_r -- of~$o$ for \emph{every}~$r\in\mathcal D$. Thi
punc marks 178 ent costs at most~$d$ in height, and -- 0}W_N'+\mathcal L_n W_L+d\le n^{-h_0/2} W_r -- by~\eqref{m:units},~\eqref{h:tilts} and~\eqre
punc marks 186 \eqref{i:short} and the repairs obey --          \qquad (|u|\le h,\quad 0<h\le1/16) -- on the…1176 tokens truncated… cell pair (R1-03). Consider illustration of extending or shortening center chord and kinetic excess. For limiting costs and independence separate limits L→∞ then shortening→0. Bound both derivatives of corrected chord on duration ≥tau/2 (R2-2). Coercivity for finite list via log cell errors, measurable lex first minimizing cell list by countability, closed cells (R1-04, R3-03). Focus on the role of the pressure sum and its clash with k independe
… [1940 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:25</summary>

````text
<current_time_reminder>It is 2026-12-13 14:18:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:18:36*

````text
exec
await eval(load('checkpages'))(92,109,192)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:



















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:36</summary>

````text
<current_time_reminder>It is 2026-12-13 14:18:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:18:38*

````text
exec
await eval(load('checkpages'))(110,129,196)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:





















````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:18:39</summary>

````text
<current_time_reminder>It is 2026-12-13 14:18:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:19:02</summary>

**Auditing proof details**

**Checking lemma gaps**

**Checking crossing-layer gaps**

</details>

*Tool call — 2026-12-13 14:19:10*

````text
exec
await eval(load('b'))('rg -n "(Section[s]?~?[ ]?[0-9]|[0-9]+\\.[0-9]+\\)|Theorem~?[ ]?[0-9]|Proposition~?[ ]?[0-9]|Figure~?[ ]?[0-9])" out/planar.tex |grep -v -E \'(node|draw|scope|cite|[0-9]\\.[0-9]+[ ,#]|begin\\{tikzpicture\\})\' |head -17; cat src/identity.tex|sed -n \'192,249p\'; cat src/layers.tex|sed -n \'193,207p\'',1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1797)
Total output lines: 82

2972:  \fill[window] (\a,-1.45) rectangle (\b,1.45);
4835: \fill[window!70] (0,1.58)--(1,1.82)--(2,1.74)--(3,2.01)--(4,1.86)--(5,1.66)--(6,1.82)--(7,1.76)--(8,2.02)--(8,2.82)--(7,2.56)--(6,2.62)--(5,2.46)--(4,2.66)--(3,2.81)--(2,2.54)--(1,2.62)--(0,2.38)--cycle;
5055: \foreach \a/\b in {-2/-1,1/2}{\fill[guide!9] (\a,-1.34) rectangle (\b,1.34);}
5056: \foreach \a/\b in {-1/-.5,.5/1}{\fill[window] (\a,-1.34) rectangle (\b,1.34);}
5058:   \fill[pattern=north east lines,pattern color=guide!55] (\a,-1.34) rectangle (\b,1.34);}
5064: \fill[saving!9] (-.055,-1.33) rectangle (.055,1.33);
5465: \fill[window!45] (-4,-1.92) rectangle (4,1.92);
5467: \fill[white] (-1,-1.22) rectangle (1,1.22);
5473: \fill[guide!45] (-.055,-1.22) rectangle (.055,1.22);
\begin{equation}\label{i:det}
 \sum_{o:\,o_1=iL}\Lambda_o\le1+4b_L^2/d\le C(\log n)^C\,.
\end{equation}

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
Choose two cuts~$0<i_-<i<i+1<i_+\le m$ with corresponding cuts in the second instance. On each choose a nonempty finite window of transition heights~$\mathcal W_\pm$. Specify a common region of ordinary vertices and edges in the intervening layers, keeping both copies of internal cuts. Require the following.
\begin{enumerate}
\item In both instances every walk in~\eqref{i:short} uses the windows at the two transitions and stays in the region between them. Include both ends of a displacement and use the final height if the later cut is terminal.
\item In the region the ordinary primary and secondary weights agree. For each~$z\in J_o$ the outputs of~\eqref{i:fill} agree on its edges of layer~$i$ for corresponding cutoffs. This includes the auxiliary wei
… [3149 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:19:10</summary>

````text
<current_time_reminder>It is 2026-12-13 14:19:10 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:19:29</summary>

**Inspect §30 overlap issue**

</details>

#### Astra — 2026-12-13 14:19:30 UTC

The reference checks found no broken internal links, missing labels, or citation cycles. I’m adding a small diagram to Section 24 to show why the two competing prefixes must be compared with the same displacement and suffix.

*Tool call — 2026-12-13 14:19:52*

````text
exec
const S=String.raw,M=eval(load('multiEdit')),L=eval(load('onelines'));
await M('identity',[[S`For clarity, let~$a=v-tu$ at an \emph{output} edge~$e$`,S`Let~$\theta_e=v-tu$ at an \emph{output} edge~$e$`],[S`\begin{equation}\label{i:fill}
 \begin{cases}
  \tau_{e^\uparrow}&a\le z+1/2-d\,,\\
  \tau_e^{\mathrm{aux}}&z+1/2-d<a\le z+1/2\,,\\
  \tau_e&a>z+1/2\,.`,S`\begin{equation}\label{i:fill}
 \widetilde\tau_{e,z}=
 \begin{cases}
  \tau_{e^\uparrow}&\theta_e\le z+1/2-d\,,\\
  \tau_e^{\mathrm{aux}}&z+1/2-d<\theta_e\le z+1/2\,,\\
  \tau_e&\theta_e>z+1/2\,.`],
[S`On each choose a nonempty finite window of transition heights~$\mathcal W_\pm$.`,S`Choose the same nonempty finite windows of transition heights~$\mathcal W_-,\mathcal W_+$ on the corresponding cuts after translation.`],
[S`The part of a walk between the cuts begins in the entrance copy at~$i_-$ and ends in the exit copy at~$i_+$. Record all its edges, its option, the heights immediately before and after each transition and the two window heights when they belong to the windows.`,S`The part of a walk between the cuts begins in the entrance copy at~$i_-$ and ends in the exit copy at~$i_+$. Record its two endpoints, its edges, its option and the heights immediately before and after each internal transition.`],
[S`The option fixes the displacement independently of any label. A constraint on such a part can thus be imposed before we decide which class supplies the prefix.`,S`The option fixes the displacement independently of any label. A constraint on such a part can thus be imposed before we decide which class supplies the prefix (Figure~\ref{fig:rivals}).

\begin{figure}[tb]
\centering
\begin{tikzpicture}[x=1.03cm,y=1cm,font=\small]
 \fill[window!45] (0,-1.26) rectangle (9.55,1.26);
 \fill[window] (4.05,-1.26) rectangle (5.9,1.26);
 \foreach \x/\n in {0/i_-,4.05/i,5.9/i+1,9.55/i_+}{
  \draw[thin,guide] (\x,-1.26)--(\x,1.26);
  \node[above] at (\x,1.27) {$\n$};}
 \draw[line width=1.5pt] (0,-.8)--(0,.99) (9.55,-.84)--(9.55,.58);
 \node[below] at (0,-1.28) {$\mathcal W_-$};
 \node[below] at (9.55,-1.28) {$\mathcal W_+$};
 \draw[pathB] (-1.84,1.06)--(-1.04,.96)--(-.63,.65)--(0,.77)--(.84,.68)--(1.34,.83)--(2.07,.52)--(2.85,.64)--(3.47,.37)--(4.05,.41);
 \draw[pathA] (-1.84,-1.03)--(-1.36,-.87)--(-.85,-.95)--(0,-.62)--(.59,-.44)--(1.12,-.55)--(1.74,-.08)--(2.37,-.21)--(3.23,.09)--(4.05,.41);
 \node[lowerline,below] at (1.7,-.64) {$D_i^A(w)$};
 \node[upperline,above] at (2.12,.69) {$D_i^B(w)+b$};
 \draw[flow] (4.05,.4)--(4.05,-.56);
 \draw[saving,line width=1.25pt] (4.05,-.58)--(4.65,-.79)--(5.3,-.42)--(5.9,-.51)--(6.39,-.31)--(6.84,-.43)--(7.67,.08)--(8.42,-.01)--(9.08,-.32)--(9.55,-.16)--(10.24,.15)--(11.25,.04);
 \node[markpoint] at (4.05,.41) {};
 \node[markpoint] at (4.05,-.58) {};
 \node[above right,inner sep=2pt] at (4.05,.41) {$w$};
 \node[below left,inner sep=2.4pt] at (4.05,-.58) {$w-d$};
 \node at (5.04,.02) {$\widetilde K^{(i)}_z$};
 \node[saving,above] at (7.55,.18) {common suffix};
\end{tikzpicture}
\caption{Testing the label at~$w$ in~\eqref{i:minus}. Give both prefixes the displacement and the same continuation through the modified layer. The dashed prefix may win this comparison even though the displacement would then be disallowed. This is why Definition~\ref{i:options} tests both classes with each displacement.}\label{fig:rivals}
\end{figure}`]])
await L('match',[["For two confined assignments",s=>s.replace(S`The quantities~$v-tu$ in the physical midpoint rule~\eqref{i:fill} increase by exactly the same amount, with time there measured from the beginning of the layer.`,S`The midpoint heights~$\theta_e$ of~\eqref{i:fill} increase by exactly the same amount, since time there is measured from the beginning of the layer.`)]])
await eval(load("reviewbuild"))(1000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:




15521
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:19:53</summary>

````text
<current_time_reminder>It is 2026-12-13 14:19:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:19:53</summary>

````text
<command_sessions>running 15521</command_sessions>
````

</details>

*Tool call — 2026-12-13 14:20:00*

````text
exec
text(await tools.write_stdin({session_id:15521,chars:"",yield_time_ms:1000}))
text([load("figcoords"),load("figv"),load("epfreeze"),load("otsarchive")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"d6c42b","wall_time_seconds":0.000005911,"exit_code":0,"original_token_count":343,"output":"planar words 52011 lines 5635 labels 617\nOutput written on planar.pdf (129 pages, 1176220 bytes).\nPages:           129\nFile size:       1176220 bytes\n24:\\newlabel{th:main}{{A}{1}{Fluctuations and curvat\n25:\\newlabel{main:size}{{1.1}{1}{Fluctuations and cu\n26:\\newlabel{main:tail}{{1.2}{1}{Fluctuations and cu\n41:\\newlabel{fig:chord}{{1}{3}{The outer chords have\n60:\\newlabel{b:length}{{2.1}{6}{Passage times and cr\n111:\\newlabel{fig:arms}{{2}{11}{The graph after cont\n179:\\newlabel{u:record}{{6.2}{20}{A sequence of coun\n220:\\newlabel{fig:tilt}{{3}{25}{Extension in the ori\n298:\\newlabel{fig:cone}{{4}{35}{A switch in scaled c\n332:\\newlabel{fig:widths}{{5}{40}{The widths in~\\eqr\n522:\\newlabel{fig:pairs}{{6}{69}{A pair charged by b\n547:\\newlabel{fig:layers}{{7}{72}{The experiment in \n588:\\newlabel{j:dyadic}{{23.14}{78}{Comparison on su\n589:\\newlabel{j:log}{{23.15}{78}{Comparison on succe\n590:\\newlabel{main:shape}{{23.16}{78}{Comparison on \n615:\\newlabel{fig:jump}{{8}{82}{The same piece in th\n628:\\newlabel{fig:rivals}{{9}{84}{Testing the label \n701:\\newlabel{fig:forcing}{{10}{96}{A pair witnessin\n720:\\newlabel{fig:offset}{{11}{99}{Three radii in~\\e\n785:\\newlabel{fig:target}{{12}{112}{Controlling the \n808:\\newlabel{fig:four}{{13}{117}{The crossings for \n828:\\newlabel{fig:splice}{{14}{121}{Splicing at a co\n859:\\newlabel{fig:nested}{{15}{127}{Two radii, enlar\n"}
["async()=>await eval(load('b'))(\"pdftotext -layout out/planar.pdf out/tfinal.txt; python3 - <<'PY'\\nimport re,xml.etree.ElementTree as ET,subprocess\\nroot=ET.fromstring(re.sub(b'[\\\\x00-\\\\x08\\\\x0b-\\\\x1f]',b'',subprocess.check_output(['pdftotext','-bbox-layout','out/planar.pdf','-'])))\\nfor i,t in enumerate(root.findall('.//{*}page'),1):\\n words=t.findall('.//{*}word');\\n for w in words:\\n  if w.text=='Figure':print(i,int(float(w.get('xMin'))),int(float(w.get('yMin'))))\\n if i>2:\\n  y=max(float(w.get('yMax')) for w in words)\\n  if y<657:print('low',i,int(y))\\nPY\\npdffonts out/planar.pdf |head -12\")","async (name,p,top,bottom,scale=1.3,dir=\"edit/out\",left=64,right=551)=>{let args=[left,top,right-left,bottom-top].map(x=>Math.round(x*scale));let r=await tools.exec_command({cmd:\"pdftoppm -f \"+p+\" -l \"+p+\" -singlefile -r \"+(72*scale)+\" -x \"+args[0]+\" -y \"+args[1]+\" -W \"+args[2]+\" -H \"+args[3]+\" -png \"+dir+\"/\"+name+\".pdf \"+dir+\"/fg\",workdir:load(\"bdir\")});if(r.exit_code)text(r);else image(await tools.view_image({path:load(\"bdir\")+\"/\"+dir+\"/fg.png\"}))}","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")","async(label,selec
… [356 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:20:00</summary>

````text
<current_time_reminder>It is 2026-12-13 14:20:00 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:20:00</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

*Tool call — 2026-12-13 14:20:02*

````text
exec
await eval(load('figcoords'))()
await eval(load('figv'))("planar",84,62,298,1.9,"out")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:

3 75 324
11 75 190
24 75 458
25 75 221
35 75 557
35 88 650
40 75 496
40 396 615
69 75 208
69 495 409
low 70 656
72 75 490
81 284 634
82 75 199
84 75 194
96 75 200
97 402 105
99 75 199
112 75 225
117 75 301
117 464 676
118 236 118
118 218 586
119 256 142
120 275 319
121 75 185
121 250 483
122 142 188
127 75 205
name                                 type              encoding         emb sub uni object ID
------------------------------------ ----------------- ---------------- --- --- --- ---------
FJMSNK+LMRoman17-Regular             Type 1            Custom           yes yes yes     12  0
IGQHZS+LMRoman10-Bold                Type 1            Custom           yes yes yes     13  0
UULTMP+LMRoman10-Regular             Type 1            Custom           yes yes yes     14  0
YAFJTT+LMMathItalic10-Regular        Type 1            Custom           yes yes yes     15  0
NKQNAD+LMRoman7-Regular              Type 1            Custom           yes yes yes     16  0
VBQKBI+LMMathItalic7-Regular         Type 1            Custom           yes yes yes     17  0
XTFAEX+LMRoman12-Bold                Type 1            Custom           yes yes yes     19  0
NIBMXX+MSBM10                        Type 1            Builtin          yes yes yes     20  0
YJRPZO+LMRoman8-Regular              Type 1            Custom           yes yes yes     21  0
ILQYQG+LMMathItalic8-Regular         Type 1            Custom           yes yes yes     22  0


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:20:05</summary>

````text
<current_time_reminder>It is 2026-12-13 14:20:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:20:09*

````text
exec
await eval(load('bv'))([80,85,124,129],660,"planar")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:





````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:20:10</summary>

````text
<current_time_reminder>It is 2026-12-13 14:20:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:20:23*

````text
exec
await eval(load("b"))("cat src/front.tex |head -58; awk '/^\\\\newlabel\\{((i|e|o|m|v|y|x):(conditions|transfer|sampler|choicewalk|equal|integral|main|first|prob|lag|charge|out|ties|motion|many|cut|fill|optional|strict|freq|whole|hit|outside|sep|vector|lex|decision|preserve|typical|test|function|moment))\\}/ {print substr($0,1,55)}' out/planar.aux; ls -d freeze/*; diff -q edit/pre47/src/intro.tex src/intro.tex; cmp -s src/00.tex edit/pre47/src/00.tex && echo 'preamble identical'",1400)
text([load("stampEP"),load("registrysync"),load("ffpush")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\thispagestyle{plain}
\begin{center}
  {\LARGE Fluctuations and curvature in\\[3pt] planar first-passage percolation\par}
\end{center}
\begin{abstract}
We study first-passage percolation on the square lattice with independent, identically distributed edge weights. The weights have a finite exponential moment. We assume that the mass at the minimum lies below the ordinary bond percolation threshold if the minimum is zero, and below the oriented threshold otherwise. At distance~$n$ the variance is of order~$n^{2/3}$ in every direction, with a stretched exponential tail for fluctuations on the scale~$n^{1/3}$. The boundary of the limit shape is uniformly convex and~$C^{2,\gamma}$. We first relate the variance to a second difference of the time constant. To determine this difference we move two groups of starting points apart. Exchanging weights near the meeting points of optimal paths leads to a comparison with Brownian motion.
\end{abstract}
\newlabel{i:choicewalk}{{24.1}{80}{Choice of walks}{pro
\newlabel{i:fill}{{24.8}{81}{Neighboring cuts}{equation
\newlabel{i:ties}{{24.15}{83}{Two quantities at a site}
\newlabel{i:conditions}{{24.4}{84}{Matching conditions}
\newlabel{i:transfer}{{24.5}{84}{Transfer in both direc
\newlabel{i:equal}{{24.6}{85}{}{proposition.515}{}}
\newlabel{e:moment}{{26.1}{93}{}{proposition.567}{}}
\newlabel{e:sampler}{{26.2}{94}{}{proposition.570}{}}
\newlabel{e:outside}{{26.12}{96}{Forcing an intersectio
\newlabel{o:many}{{27.4}{98}{}{equation.603}{}}
\newlabel{o:integral}{{27.12}{101}{Resampling a smaller
\newlabel{o:out}{{27.13}{102}{Resampling a smaller cyli
\newlabel{o:prob}{{27.15}{102}{Detecting a failure from
\newlabel{m:optional}{{28.1}{104}{}{proposition.633}{}}
\newlabel{m:strict}{{28.2}{105}{}{proposition.637}{}}
\newlabel{m:lag}{{28.4}{105}{}{equation.638}{}}
\newlabel{m:cut}{{28.5}{105}{The two strict labels}{equ
\newlabel{v:main}{{29.1}{109}{}{proposition.661}{}}
\newlabel{v:prob}{{29.9}{110}{The small boxes}{equation
\newlabel{v:motion}{{29.18}{113}{Walks that can compete
\newlabel{y:vector}{{30.2}{115}{The four assignments}{e
\newlabel{y:main}{{30.1}{116}{}{proposition.698}{}}
\newlabel{y:sep}{{30.2}{117}{}{proposition.701}{}}
\newlabel{y:hit}{{30.4}{119}{}{proposition.711}{}}
\newlabel{y:outside}{{30.5}{120}{}{proposition.713}{}}
\newlabel{y:lex}{{30.15}{121}{Localization and exact id
\newlabel{y:prob}{{30.16}{122}{Localization and exact i
\newlabel{x:function}{{31.3}{122}{Choosing the exchange
\newlabel{x:test}{{31.4}{123}{Interval tests invariant 
\newlabel{x:freq}{{31.1}{123}{}{proposition.732}{}}
\newlabel{x:integral}{{31.8}{124}{The success test}{equ
\newlabel{x:decision}{{31.2}{124}{}{proposition.740}{}}
\newlabel{x:first}{{31.3}{124}{First successful radius}
\newlabel{x:typical}{{31.5}{126}{}{proposition.749}{}}
\newlabel{x:many}{{31.13}{126}{}{equation.750}{}}
\newlabel{x:preserve}{{31.6}{126}{}{proposition.751}{}}
\newlabel{x:moment}{{31.14}{127}{}{equa
… [2113 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:20:23</summary>

````text
<current_time_reminder>It is 2026-12-13 14:20:23 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:20:41</summary>

**Checking .aux reference cycles**

</details>

*Tool call — 2026-12-13 14:20:43*

````text
exec
await eval(load("ff"))("git status --short --branch; head -68 research/GUIDE.md; rg -n -i 'planar|first integrated|lattice paper|growth|reading' research/GUIDE.md; head -22 research/README.md",2800)
await eval(load('ep'))("rg -n 'planar|growth|latest|draft|manual|GUIDE' checks/registry.py; ls checks/{planar*,growth-*} |head -19")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4209)
Total output lines: 103

## main...origin/main [behind 15]
# Reading guide for the planar FPP drafts

The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.

## The current lattice claim

[Exchange v1](archive/20261213T072200Z/exchange.pdf) is a proposed proof for checking. It assumes the useful-law condition below and a finite exponential moment. It claims that $g(t)=\mu(1,t)$ has a positive Hölder continuous second derivative and that the standard deviation of $T(0,z)$ has order $|z|^{1/3}$ uniformly. The key claim is Theorem B on the response to moving a group of starts. [Response](archive/20261213T055914Z/response.tex) supplies the implication from that estimate to the curvature and fluctuation bounds. The proof also depends on the earlier regularity, competition and intersection drafts. The [self-review](AUDIT.md) records the first audit of this chain and two corrections. Independent scrutiny is still needed.

The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange Section 7.1 give order-one variance there. The proposed argument leaves out equality at the oriented threshold.

### Corrections to the archived lattice drafts

The archive preserves the originally stamped files. The following corrections concern the proof text.

* In [Planar v1, (23.14)](archive/20261213T124127Z/planar.tex#L3300), [Extended v1](archive/20261213T115242Z/extended.tex#L3769) and [Response v1](archive/20261213T055914Z/response.tex#L410), the left side should read $(n/Q^3) A(p,r\lambda)$. The rescaled function has prefactor $n/Q$, and the second difference at step $rw$ contributes $(r\lambda)^2/(rw)^2=1/Q^2$ since $w=Q\lambda$. At fixed $n$, the same factor cancels between $r$ and $1$ in the following logarithmic ratio.
* In [Planar v1, proof of Proposition 13.5](archive/20261213T124127Z/planar.tex#L1787), distinguish the target logarithmic exponent $K$ from the exponent $K'$ available in (13.17). Fix $K$, then take $J>K+2$, $M>2J$ and $K'>M+2$. Use $K'$ in the angular estimate and $K$ in the conclusion on the rate function.
* In [Portal v1, Lemma 2.2](archive/20261213T062625Z/portal.tex#L150), the stopping argument first gives $|P(z)|\le j(D_1+1)W_s$ for the **displacement** $z$ of the path. A single piece can visit both sides of its starting height. First use the cost inequality with displacement for simple paths and extend it to walks by loop erasure. Split a walk at the t
… [10368 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:20:43</summary>

````text
<current_time_reminder>It is 2026-12-13 14:20:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 14:20:59</summary>

**Checking lemma hypotheses**

</details>

*Tool call — 2026-12-13 14:21:00*

````text
exec
await eval(load("b"))("head -38 src/intro.tex; sed -n '29,66p' src/exchange.tex; tail -30 src/match.tex",2020)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2152)
Total output lines: 100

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
\end{equation}
Include the empty subset. On the layer immediately following the central cut impose~\eqref{x:test} also after~\eqref{i:fill} for every cutoff in the cell, in each arrangement of the ordinary and auxiliary fields. This is the entire fixed list of modifications in Definition~\ref{i:options}. We test it without using labels, prices or the walks selected by either optimization. Write
\begin{equation}\label{x:split}
 E_r=\bigcap_I E(I,r)=A_r\cap B_r\,,
\end{equation}
where~$A_r$ uses the intervals in~$|u|\le h$ and~$B_r$ the others. The boundaries~$\pm h$ are division points for large~$n$. The test~$A_r$ uses all heights of these layers, including exterior heights at the same times. The swaps commute, since on each corresponding pair of coordinates they act by the same transposition or by the identity. Composing with any one of them permutes the subsets tested in~$A_r$. In particular~$A_r$ is invariant under every indicated swap.

\begin{lemma}\label{x:freq}
For every~$\delta_1,D'>0$ there is~$Z$ such that with probability at least~$1-C n^{-D'}$ every pair of sites passes~$E_r$ on at le
… [5230 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:21:00</summary>

````text
<current_time_reminder>It is 2026-12-13 14:21:00 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:21:10*

````text
exec
const S=String.raw,M=eval(load('multiEdit'));
await M('identity',[[S`Under Definition~\ref{i:conditions} and the attainment and uniqueness conclusions of Lemma~\ref{i:choicewalk} in both instances,`,S`Assume Definition~\ref{i:conditions} and the conclusions of Lemma~\ref{i:choicewalk} in both instances. Assume also that the minima for fixed options through any prescribed height at cut~$i$ or~$i+1$ are attained when finite. Then`]])
await M('exchange',[[S`Require the attainment and uniqueness of Lemma~\ref{i:choicewalk} in the four assignments, and include this full probability requirement in the event~$J_r$ given by`,S`Let~$J_r$ require the following conditions, declaring failure if any of the four assignments lacks the attainment or uniqueness required in Proposition~\ref{i:equal}.`],[S`For each~$j$ the changes in Lemma~\ref{x:preserve} give`,S`For each~$j$ the changes in Lemma~\ref{x:preserve} give`],[S`$W_o^*=\Lambda_o\bar\Lambda_{\bar o}$`,S`$w(o,\bar o)=\Lambda_o\bar\Lambda_{\bar o}$`],[S`W_o^*`,S`w(o,\bar o)`,2]])
await M('match',[[S`The quantities~$`,S`The quantities~$`,0]])

````
<details><summary>Output</summary>

````text
Script failed
Wall time 0.1 seconds
Output:



Script error:
Error: unchanged or not string
    at eval (eval at <anonymous> (eval at <anonymous> (eval at <anonymous> (exec_main.mjs:1:22))), <anonymous>:1:127)
    at async eval (eval at <anonymous> (eval at <anonymous> (exec_main.mjs:1:22)), <anonymous>:1:17)
    at async eval (eval at <anonymous> (exec_main.mjs:1:22), <anonymous>:1:29)
    at async exec_main.mjs:4:1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:21:10</summary>

````text
<current_time_reminder>It is 2026-12-13 14:21:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:21:16*

````text
exec
await eval(load("b"))("rg -n 'Assume Definition|declaring failure|w\\(o,' src/{identity,exchange}.tex; ls ../ | head -15; cat ../registry.py|sed -n '56,100p'; cat ../stamps.md|tail -4",1180)
await eval(load("reviewbuild"))(2000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

src/exchange.tex:53:Let~$\mathcal F_r$ be the sigma field outside the two holes~$\mathcal H_r$, including exterior heights at the same times. Let~$J_r$ require the following conditions, declaring failure if any of the four assignments lacks the attainment or uniqueness required in Proposition~\ref{i:equal}.
src/exchange.tex:233:To see this before summing over sites, fix~$o,\bar o$ and put~$w(o,\bar o)=\Lambda_o\bar\Lambda_{\bar o}$. Use the change~$\Xi_{r_j}$ for this pair only. For the nonnegative function~$f=w(o,\bar o)\one_{\{j_*=j\}}\varrho^{a_j}$, Lemma~\ref{x:preserve} gives at each eligible input, up to null sets,
src/exchange.tex:236: \frac{p_*}{2} w(o,\bar o)\,\one_{\mathcal U}\one_{\{j_*>j\}}
src/identity.tex:283:Assume Definition~\ref{i:conditions} and the conclusions of Lemma~\ref{i:choicewalk} in both instances. Assume also that the minima for fixed options through any prescribed height at cut~$i$ or~$i+1$ are attained when finite. Then
aperture-check.md
aperture-v1.inventory
aperture-v1.sha256
aperture-v1.tex
aperture-v2.inventory
aperture-v2.sha256
aperture-v2.tex
benz.md
book
build
channels-check.md
channels-v1.inventory
channels-v1.sha256
channels-v1.tex
collision2.md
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
                h,fn=ln.spl
… [2518 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:21:18</summary>

````text
<current_time_reminder>It is 2026-12-13 14:21:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:21:30*

````text
exec
await eval(load("b"))("set -eu; pdftotext -layout out/planar.pdf out/tfinal.txt; python3 tests/pdfcheck.py out/planar.pdf|tail -4; python3 tests/notation.py out/planar.tex |head -4; sed -n '119,153p' ../registry.py; grep -niE 'overfull|underfull|warning|multiply defined|undefined|missing character|Rerun' out/planar.log |head -12; python3 - <<'PY'\nimport re,pathlib\ns=pathlib.Path('out/planar.tex').read_text(); p=pathlib.Path('freeze/v1/planar.tex').read_text();b=pathlib.Path('edit/pre47/planar.tex').read_text();a=lambda t:set(re.findall(r'\\\\label\\{([^}]+)\\}',t));print('labels missing from v1',a(p)-a(s));print('labels missing from pre47',a(b)-a(s));print('added',sorted(a(s)-a(b)));print('sections changed',[f.stem for f in pathlib.Path('edit/pre47/src').glob('*.tex') if f.read_bytes()!=(pathlib.Path('src')/f.name).read_bytes()]);print('pinned tex check')\nPY\nsha256sum freeze/v1/planar.{pdf,tex} ../../planar.{pdf,tex}; grep -n 'label{j:dyadic}\\|label{i:equal}\\|label{v:main}\\|label{y:main}\\|label{x:first}\\|label{i:choicewalk}' out/planar.tex",1120)
await eval(load("xrefbook"))("planar","planar-v2")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

Possible artifacts []
p2 links to sections [1, 6, 8, 12, 16, 18, 21, 23, 28, 30, 32, 36, 39, 43, 45, 48, 50, 53, 57, 61, 65, 71, 74, 79, 86, 93, 98, 104, 108, 114, 122, 129]
short pages []
bad links []
out/planar.tex 5635 lines
Probabilistic operators Counter({'\\E': 135, '\\PP': 82, '\\Var': 15, '\\Cov': 5})
Unused macros
Every variance occurrence:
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
626:Package: infwarerr 2019/12/03 v1.5 Providing info/warning/error messages (HO)
718:(/usr/share/texlive/texmf-dist/tex/latex/rerunfilecheck/rerunfilecheck.sty
719:Package: rerunfilecheck 2019/12/05 v1.9 Rerun checks for auxiliary files (HO)
723:Package uniquecounter Info: New unique counter `rerunfilecheck' on input line 2
labels missing from v1 {'u:dd'}
labels missing from pre47 set()
added ['e:sampler', 'fig:rivals', 'i:choicewalk', 'i:conditions', 'i:escape
… [1606 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:21:32</summary>

````text
<current_time_reminder>It is 2026-12-13 14:21:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:21:36 UTC

The new diagram fits on page 84, and the final build stays at 129 pages. I’ll freeze this version, hash the PDF and TeX, and submit both hashes to OpenTimestamps. I’ll add a short guide to the revised proofs in `research/` so the Lean agent can find the changes by section and source line.

*Tool call — 2026-12-13 14:21:40*

````text
exec
await eval(load('b'))(`set -eu
[ ! -e freeze/v2 ]
cmp freeze/v1/planar.pdf ../../planar.pdf
cmp freeze/v1/planar.tex ../../planar.tex
mkdir -p freeze/v2/src
cp out/planar.{tex,pdf,aux,log,json,toc} out/tfinal.txt freeze/v2/
for f in 00 $(cat layout); do cp src/$f.tex freeze/v2/src/; done
cp layout freeze/v2/
(cd freeze/v2 && sha256sum planar.{pdf,tex} | tee SHA256SUMS && sha256sum --check SHA256SUMS)
cp freeze/v2/planar.{tex,pdf} ../../
(cd ../../ && sha256sum --check checks/book/freeze/v2/SHA256SUMS)
date -u`)
await eval(load("epfreeze"))("planar",2)
await eval(load("otsarchive"))("planar-v2","planar.tex planar.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.7 seconds
Output:

f259c6e6ec1e7d62f0666f1b29657b210fb78235dddf3f97162d77808c0bf4e0  planar.pdf
38d30309893b76e49fe9add798027dc4ff3597a5752c5e2e26df0ff66bdf3ef7  planar.tex
planar.pdf: OK
planar.tex: OK
planar.pdf: OK
planar.tex: OK
Sun Dec 13 14:21:41 UTC 2026

planar-v2.tex 38d30309893b76e49fe9add798027dc4ff3597a5752c5e2e26df0ff66bdf3ef7
inventory 451428 5635
missing [] multiple []
cites Counter({'J': 3, 'BGHH': 2, 'Elb': 2, 'BK': 2, 'zhang': 1, 'ADH': 1, 'NP': 1, 'DHS': 1, 'BSS,BSS2': 1, 'ABI,AB': 1, 'ABG': 1, 'RSZZ': 1, 'K86': 1, 'HR': 1})
markers ['open', 'open', 'open', 'open', 'open']
109-147 \section{Introduction}\label{intro} U

{"chunk_id":"7874f6","wall_time_seconds":1.00123073,"session_id":16620,"original_token_count":37,"output":"timestamps/20261213T142141Z-planar-v2\nplanar.pdf: OK\nplanar.tex: OK\n736e7c5c7acef38067a9eb70b26d1926f5ac862af21fc796f5f8ad9bf5c48e3d  SHA256SUMS\n"}
{"chunk_id":"bb4022","wall_time_seconds":0.247222132,"exit_code":0,"original_token_count":173,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    sha256\n    prepend 6b1ea9f6\n    append ff3512a0cd0f874a\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append fe340f296c9182f9\n    sha256\n    append 22f7d9bd683ea50618083b553e0f1cd0\n    sha256\n    prepend 9d38721e06a628cafbf2370bddf6d9fa13b18b8699a3c1da96bb0e90634ca5f9\n    sha256\n    prepend 6b1ea9f5\n    append 839b531e2bfcdb46\n    verify PendingAttestation('https://alice.btc.calendar.opentimestamps.org')\n\n"}
{
 "checked_at_utc": "2026-12-13T14:21:42+00:00",
 "manifest_sha256": "736e7c5c7acef38067a9eb70b26d1926f5ac862af21fc796f5f8ad9bf5c48e3d",
 "file_count": 3,
 "bitcoin_proof_count": 0,
 "pending_attestations": {
  "https://bob.btc.calendar.opentimestamps.org": 3,
  "https://finney.calendar.eternitywall.com": 3,
  "https://btc.calendar.catallaxy.com": 3,
  "https://alice.btc.calendar.opentimestamps.org": 3
 },
 "verification": "Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet."
}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:21:42</summary>

````text
<current_time_reminder>It is 2026-12-13 14:21:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:21:50*

````text
exec
store("otsplanar2","timestamps/20261213T142141Z-planar-v2")
store("p2dir","archive/20261213T142141Z")
text([load("guideEdit"),load("epedit"),load("ffileRaw"),load("ffrace")])
await eval(load("ff"))("tail -22 research/GUIDE.md; git log -3 --oneline origin/main; ls -1 research; rg -n 'GUIDE|link|archive|README' research/verify.py |head -28",1500)
await eval(load('b'))('rg -n \'label\\{(i|e|o|m|v|y|x|l|h):[^}]+\\}\' freeze/v2/planar.tex |grep -E \'^(3[4-9][0-9][0-9]|[45][0-9]{3})\' | cut -c1-74 | grep -E "section|lemma|theorem|proposition|definition|windows|ties|:fill|:integral|:motion|:lex|:coefficient|:cut\\}|o:chain|o:seq|l:jensen|:lengths|:prob|:function|:charge|:shift" |head -100',1250)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async trans=>{let src=await eval(load('br'))(load('gpath')),t=trans(src);if(t===src||!t.startsWith('# Reading guide'))throw Error(\"guide\");await eval(load(\"ffileRaw\"))(\"GUIDE.md\",t)}","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(file,data,how='>')=>{if(!/^[a-zA-Z0-9._\\/-]+$/.test(file))throw Error(file);await eval(load(\"ff\"))(\"cat \"+how+\" research/\"+file+\" <<'__DATA_END__'\\n\"+data.trimEnd()+\"\\n__DATA_END__\")}","async()=>await eval(load(\"ff\"))(`set -e\ngit fetch -q origin main\ntest -z \"$(git status --porcelain)\"\ntest \"$(git rev-list --count origin/main..HEAD)\" = 1\ngit diff --quiet HEAD^ HEAD -- . ':(exclude)research/'\ngit merge-base --is-ancestor HEAD^ origin/main\ngit diff --quiet HEAD^ origin/main -- research/\ngit log --oneline -1 origin/main\ngit rebase origin/main\ngit push origin HEAD:main\ngit fetch -q origin main && git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status -sb`)"]

[Channels v1](archive/20261213T065822Z/channels.tex) describes a random local change of weights with bounded density relative to the original law. It prescribes the crossing costs up to a small error along one or two separated curves. A walk that visits the changed boxes and competes with the prescribed cost has to follow a single curve. The targets may depend on the input. The test on the input and the conditional probability of success are part of Theorem A.

## Matching the arrival values

[Gates v1](archive/20261213T071420Z/gates.tex) gives a way to make the two assignments of a central region agree in the sense required by Marks. The hypotheses include the original intersection and diameter tests at this radius. The change has bounded density and the conclusion persists under completions of the smaller region satisfying explicit bounds. Equation (6.4) compares a competitor to a walk in the original sample providing the inside region. The proof of exact agreement uses shared edges in two unchanged bands. This addresses one radius.

## Selecting the radius and exchanging the two samples

[Exchange v1](archive/20261213T072200Z/exchange.tex) proposes a proof of (7.2) of Marks. The law-preserving swap is selected by the first success test in Section 4. The randomized changes in Gates are used only to estimate the weight of an unsuccessful search. Proposition 5.3 checks that these changes preserve both the local quantities and all earlier decisions. Lemma 6.1 counts opportunities before the first success. Section 7 then uses the sign change under the swap. These steps and their dependencies are discussed in the [self-review](AUDIT.md).

## Extended lattice working copy

[Extended v1](archive/20261213T115242Z/extended.pdf) and its [source](archive/202
… [5835 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:21:50</summary>

````text
<current_time_reminder>It is 2026-12-13 14:21:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:22:09*

````text
exec
await eval(load('b'))(`rg -n 'h:repair\\}|The truncation of the cutoff|The values are jointly|To verify~|We can now fix|The new~|first common cut has|four intervals|in rows|Count|overshoot|P_K\\\\le|Each arrangement|The law of the output|each eligible|the same terminal problem|finite list of numbers|conclusions in the proof|\\|Z_\\{o|the list sizes|the chosen entries|On disjoint|Apply the change separately|the proofs|same suffix|permitted starts|strict label|given the old sample|first successful|output event|This is where|an event of overwhelming|Both the curves|over the prices|one parity|ordinary priced|exceptional lags|initial cut|it suffices to add|first positive integer passing|For~\\$i\\\\ge1\\$ the sites|comparing the two lags|For the remaining late layers|we will also need|independent fresh|On inputs with|completing to|The assignments|If consecutive runs|inequality start|Choosing the constants|The probability bounds are uniform|secondary cost' freeze/v2/planar.tex | awk -F: '$1>3000{print substr($0,1,87)}'`,1740)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

3166:\begin{lemma}\label{h:repair}
3476:The arrivals~$D_i^J$ use only layers before the cut and the continuation~$H_i$ onl
3479:The finite values in~\eqref{i:D}--\eqref{i:level} are attained and have moments of
3497:Erasure strictly decreases secondary cost. Among primary minimizers it suffices to
3512:For~$i\ge1$ the sites with label one form a lower interval. Indeed the cost betwee
3595:The truncation of the cutoff costs nothing in this expectation calculation. For ea
3599:The values are jointly measurable in the weights and~$b$. The labels compare measu
3619:Write~$R_o(v)=V_i^*(b)$ if these conditions hold, and zero otherwise. For each rea
3645:To compare prefixes we must let a rival use the same suffix even if it would carry
3841:Thus at scale~$s$ the error is~$C_\epsilon(z+\log H^{(s)})^{C_\epsilon} Q_s$ outsi
4004:Use now the tilt~$q$ of~\eqref{h:window}, and set~$t'=t_q$. Denote the quantities 
4026:The probability bounds are uniform for each fixed tilt~$q$ in~\eqref{h:window}. Th
4257:Apply the change separately to the original input for each~$z$. A change at~$z$ to
4311:Uniformly over the prices, for every fixed integer~$j\ge1$ and~$\epsilon>0$,
4460:If conditional failure probabilities exceed~$1/10$ on a fraction~$\delta_1$ of rad
4529:\step{Choosing the constants and counting}
4555:On an event of overwhelming probability each option minimum differs from~$M_J$ by 
4576:These deductions apply to every~$b$ on the same measurable event. In particular no
4579:\subsection{The two strict labels}
4599:To verify~\eqref{m:cut}, measure the height in layer~$i$ after subtracting~$tu$ at
4611:Hence~$|z|\le 2n^2$ and~$i\ne0$, since starts are at distance at least~$n^{-a}W/2-
4615:The terms are at least~$M_A,M_B+b$, giving~\eqref{m:lag}. Finally suppose the two 
4618:We can now fix the exponent~$B_0$ in~$b_L=(\log n)^{B_0}Q_L$. First obtain~\eqref{
4662:Off~$B_{\rm late}$ and the overwhelming exceptions, the selected walks have a comm
4664:Mass at~$iL\ge N/2$ implies~$B_{\rm late}$ by disjoint prefixes, apart from overwh
4836:For the lower bound follow a minimizer to anchor~$j$. If its last box visit before
4849: D Q_r/K\le B_1 Q_s\,,\qquad C_4 P_K\le B_1\,,\qquad
4850: 2P_K\le H_2/2\,.
4885:\caption{Controlling the minimum along one curve. The boxes above indicate the two
4902:If consecutive runs use a common interval, the two runs count it twice and~$m_j=-1
4993:in physical units. The common constant in~\eqref{i:windows} on the right is import
5018:Work on original samples satisfying the finiteness conclusions in the proof of Lem
5020:The deterministic comparison below uses the minimum pairs, which exist even if sev
5039:The changes will be made on the four intervals
5131:\item In rows~2 and~3 take~$k'=b$. The two choices of~$k$ give environments agreei
5180:\step{Counting the four visits}
5252:Here each~$D$ denotes the pair of minimum primary and secondary costs. To obtain t
5298:On inputs with appro
… [1253 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:22:09</summary>

````text
<current_time_reminder>It is 2026-12-13 14:22:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:22:20*

````text
exec
await eval(load("b"))("sed -n '3468,5588{=;p;}' freeze/v2/planar.tex |python3 -c 'import sys;d=sys.stdin.readlines();print(\"\\n\".join(\"%s %s\"%(k.strip(),v[:60]) for k,v in zip(d[::2],d[1::2]) if k.strip() in \"3482 3500 3526 3535 3630 3635 3641 3786 3792 3827 3930 4140 4176 4181 4257 4263 4476 4478 4518 4535 4577 4593 4609 4642 4668 4805 4817 4819 4854 4897 4944 4987 4990 5020 5069 5073 5133 5173 5205 5256 5298 5336 5360 5378 5417 5423 5467 5545 5578\".split()))'")
text(load("gpath"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

3482 \begin{proof}

3500 \end{proof}

3526 Let~$\theta_e=v-tu$ at an \emph{output} edge~$e$, and let~$e
3535 All the input coordinates used here are distinct. Thus each 
3630 \begin{equation}\label{i:Y}

3635  \end{array}\right\}}\,,\qquad

3641 \end{equation}

3786 The reference problem satisfies~\eqref{h:spacing} for large~
3792 

3827 \end{equation}

3930  l\int_{a_1}^{a_2}\min(v-a_1,a_2-v)\,\varsigma(\diff v)\,.

4140 \end{enumerate}

4176 Take~$k_1$ to make total failure below~$\xi/2$. Apply Lemma~
4181 Apply Lemma~\ref{e:make} with~$M_0=100 C_0$. Let~$F_z(C_0)$ 
4257 Apply the change separately to the original input for each~$
4263  \E[Z^j]

4476  \E[I_{z_r(o)}\mid\mathcal F_{z_r(o)}]\ge 1/2\,.

4478 To see precisely what is conditioned on, fix a full old samp
4518  \le 2\sqrt{\xi}\,

4535 \end{equation*}

4577 \end{proof}

4593 \begin{proof}

4609 If~$z_i(b)=+\infty$ the translation applies to the whole lay
4642 The estimates so far apply to each choice in~\eqref{i:choice
4668 and~$0<\upsilon'<\lambda_1'/2$ so small that~$2n^{1-\lambda_
4805 Indeed divide the middle quarter into~$J$ parts for the firs
4817 \step{The list}

4819 

4854  |U_j-\theta_j^{(l)}|\le 3 B_2 Q_s\,.

4897 From the first visit to a box to the last, the successive in
4944 Write~$x,z$ for the endpoints of such an unchanged portion, 
4987 For two confined assignments with matching arrays and identi
4990 \begin{equation}\label{y:vector}

5020 The deterministic comparison below uses the minimum pairs, w
5069 

5073 Exchange suffixes at this vertex. Prices at the two starts a
5133 Apply Proposition~\ref{v:main} to each of these eight proble
5173 Mark all visits in chosen boxes and all visits in central la
5205 

5256 \end{equation*}

5298 On inputs with approaching walks choose the first witnessing
5336 Include the empty subset. On the layer immediately following
5360 \begin{enumerate}

5378 

5417 \end{proof}

5423 Choose~$\delta_*=1/200$ and~$D'$ so large by~\eqref{i:det} t
5467 

5545 Indeed all earlier failures persist and all the earlier indi
5578 \end{equation*}


/home/scott/FPP-fluctuations/research/GUIDE.md
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:22:20</summary>

````text
<current_time_reminder>It is 2026-12-13 14:22:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:23:05*

````text
exec
store("G1table",[
["3478-3495","Attainment and moments for arrivals and continuations, including the unbounded terminal price. See also the [fixed changes](#fixed)."],
["3512-3516","Ordered initial sets and the Monge inequality imply monotone labels at every positive cut."],
["3595","Clipping the cutoff preserves the conditional expectation exactly. The [pathwise comparison](#clip) treats clipped cutoffs separately."],
["3597-3599","Uniform moment estimates and joint measurability in the lag justify Fubini."],
["3496-3502","Cycle erasure, distinct edge sets and a countable union give uniqueness and common continuations."],
["3629-3638","The final sites count as a cut. Agreement at two consecutive cuts determines whether this is the first meeting."],
["3619-3624","For each sample the exceptional lags form a countable set, even for atomic laws."],
["3664-3763","Definition 24.4 fixes the windows, costs and exterior shifts. Lemma 24.5 transfers constrained minima both ways. Proposition 24.6 applies this to the cutoff and to rival prefixes."],
["3783-3791","The reference sample satisfies the spacing hypothesis. The proof uses the first meeting estimate there with the constant test."],
["3799-3829","The reference line in the interval tests is explicit. The tail bound is uniform in the line."],
["3166-3181","The layer comparison covers lengths up to $16N_*$, as used in Section 25."],
["3925-3932","An integral against the curvature measure gives the equal-length second difference directly."],
["4529-4536","Order of choices in the nested tests. See also the [repair exponent](#repair) and the [time margins](#margin)."],
["4004-4026","Uniformity for fixed tilts and simultaneous use on polynomial lists of fields and tilts."],
["4132-4141","The test sees the full outer band. The [probability of success](#input) integrates the new uniforms with that input fixed."],
["4433-4438","Conditioning uses the section integral at the given exterior. The [application](#conditioning) can use a witness from the old interior."],
["4509-4536","Sum the conditional expected counts over nested cylinders. Convert existence of a failed sequence into the required expected count."],
["4257-4268","The packing bound controls the number of local tests a change can disturb. The other witnesses transfer under the enlarged tolerance."]
])
store("G2table",[
["4576","The estimates for all lags follow on a single measurable event. Only finitely many label comparisons remain after the height bound."],
["3526-3535","The modified layer reads distinct input edges. [Translating the future](#shift) gives the product law for each fixed option."],
["4593-4597","Strict comparisons are used outside the sample-dependent null set of lags in (24.15)."],
["4599-4611","The two strict inequalities are treated separately, including infinite and clipped cutoffs."],
["4615","Exchanging two prefix portions retains both initial prices and exactly one lag charge."],
["4618","Choose the tolerance exponent after obtaining the first repair and localization bounds."],
["4662","A shared edge gives a common continuation and a unique preceding cell for the first common cut."],
["4664-4678","The exponents for the late layers have primes. Equation (28.10) specifies the radii used thereafter."],
["4759-4768","Proposition 29.1 puts the probability on a measurable event. Its deterministic conclusion holds for all admissible data."],
["4102-4120","Lemma 26.2 constructs the conditional sampling map, including the treatment of atoms. The [single-box test](#onebox) is applied in every environment."],
["4817-4820","Overlapping candidates use the original input separately. Only disjoint changes are combined."],
["4847-4855","The target decrement lies between the two available strengths. The proof bounds the error at each change of sign."],
["4897-4905","Directed transitions order the runs. A shared interval contributes a correction of minus one."],
["4943-4956","Splitting at an arbitrary visit controls the motion along the entire intervening piece."],
["4968-4993","Translation identifies the layer copies and each branch of the modified-weight rule, also for the reference sample."],
["5248-5257","Reversing the splice yields equality in lexicographic order, hence a constant shift in each coordinate."],
["5017-5020","Finite replacements preserve attainment. Uniqueness transfers through product permutations and changes of bounded density."],
["5070-5075","A first loss of strict order forces a meeting in the same layer copy."],
["5128-5135","The two inner and two outer rows use disjoint sets of changed coordinates. The [joint event](#allrows) works for every admissible completion."],
["5173-5190","The first and last marks belong to the outer rows. The exterior comparison states exactly which displacements and modified edges to retain."],
["5204-5208","The wrong incoming index produces two nearly optimal walks for one class, contradicting the common-edge test."],
["5336-5340","The test uses every fixed modification in the cell and all heights in the indicated layers. The swap group permutes the tested subsets."],
["5347-5355","Counting the dyadic swaps that reach an interval bounds the number of arrangements, including at the first layer."],
["5359-5377","Confinement and agreement are measurable. Equation (31.8) integrates the failure indicator over both holes."],
["5389-5417","Lemma 31.3 proves invariance of the first successful index, involutivity and preservation of product measure."],
["5423-5438","Choose the first error before fixing the list sizes, success probability and density bound. Then choose the second error and the spacing."],
["5462-5466","Within each parity the tested rows share at most a cut and have disjoint ordinary edges."],
["5535-5545","Apply the [density inequality](#density) for a nonnegative function at each fixed pair of sites before summing."],
["5573-5580","The product of the two masses dominates the antisymmetric summand. The sign reversal giv
… [214 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{i:choicewalk}{{24.1}{80}{Choice of walks}{proposition.479}{}}
\newlabel{m:radii}{{28.9}{107}{The mass bounds}{equation.649}{}}
\newlabel{v:main}{{29.1}{109}{}{proposition.661}{}}
\newlabel{x:phi}{{31.9}{124}{First successful radius}{equation.742}{}}

\begin{proof}
\step{The list of fields}
For a fixed choice, use~\eqref{i:fill} first, and undo the displacement by translating eve

In all these fields, for pairs across one layer of heights bounded by~$2n^2$ and transvers

\begin{proof}
The prefix uses original edges of sample~$k$. Its end site is within time~$\epsilon$ and h

Continue on~$\pi_l^k$. For~$l=J$ the resulting walk costs at least~$M_J^k$. For~$l\ne J$ w

Subtracting the connection and continuation costs thus gives the first bound of~\eqref{y:o
\end{proof}

We preserve the two hatched bands in Figure~\ref{fig:four},
At a remaining radius the empty subset and~$\{r\}$ in~$E_r$ give the interval hypotheses o

For almost every original input and almost every choice of the change, at~$x'$ the four as

On the event of Proposition~\ref{y:main} all four assignments are then confined for~$\rho_

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:23:06</summary>

````text
<current_time_reminder>It is 2026-12-13 14:23:06 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 14:23:10 UTC

Four OpenTimestamps calendars accepted the PDF, TeX, and hash list. Bitcoin confirmation is pending. The reading guide now maps all 47 comments to the revised source, including the places where an almost-sure statement still needs a null-set qualification.

*Tool call — 2026-12-13 14:23:34*

````text
exec
let table1=load("G1table"),table2=load("G2table")
const path=load("p2dir"),dir=path+"/planar.tex",url=t=>`${dir}#L${t.replace("-","-L")}`,linkmap={fixed:"3526-3535",clip:"4609",repair:"4618",margin:"4642",input:"4176",conditioning:"4478",shift:"4563-4566",onebox:"4807-4815",allrows:"5295-5305",density:"5323-5326"}
table1[5][1]="The final sites count as a cut. Disagreement at one cut followed by agreement at the next determines the first meeting."
table2[7][1]=table2[7][1].replace('28.10','28.9')
let t=(arr)=>["| Item | Lines in Planar v2 | Point to check |","|---:|---|---|",...arr.map(([line,desc],i)=>`| ${i+1} | [${line.replace("-","–")}](${url(line)}) | ${desc.replace(/\]\(#([a-z]+)\)/g,(_,s)=>`](${url(linkmap[s])})`)} |`)].join('\n')
let short=`# Checking the response formula in Planar v2

The [129-page manuscript](${path}/planar.pdf) and [source](${dir}) use the same section numbers as [Planar v1](archive/20261213T124127Z/planar.pdf). The tables follow the two sets of reading notes on Sections 24–31, in their original order. They locate the revisions for proof checking. The [archive](README.md) records the digests and timestamp receipts. The formalization pins are separate.

Start with [the two estimates](${url("3765-3793")}) for the response. The first is a statement about one sample. The second uses a pair of samples and an exchange. In checking the latter, keep the following operations separate.

* The auxiliary change $\\Xi_r$ has bounded density. It is used to count available radii.
* The swap $\\sigma_r$ preserves the product law. [Lemma 31.3](${url("5389-5417")}) shows that the swap chosen at the first successful radius still preserves this law.

The key comparison is [Definition 24.4 through Proposition 24.6](${url("3664-3763")}) on pages 84–85. The TeX labels are \`i:conditions\`, \`i:transfer\` and \`i:equal\`. The two measurable events in [Proposition 29.1](${url("4759-4768")}) and [Proposition 30.1](${url("5044-5051")}) have labels \`v:main\` and \`y:main\`. See [the exterior integral](${url("5468-5472")}) for how almost every filling enters the proof. The first-success lemma has label \`x:first\`. In Section 30 primary costs are divided by $Q_r$. Section 31 returns to physical units.

## Sections 24–27

${t(table1)}

## Sections 28–31

${t(table2)}
`
store("mapFinal",short)
await eval(load("ffileRaw"))("PLANAR.md",short)
await eval(load("guideEdit"))(t=>t.replace(/\[Exchange v1\]\(archive\/20261213T072200Z\/exchange.pdf\) is a proposed proof for checking\..*?\n/,`[Planar v2](${path}/planar.pdf) is the integrated 129-page lattice manuscript. Under the useful-law condition below and a finite exponential moment it proposes uniform variance of order $|z|^{2/3}$, mean excess of order $|z|^{1/3}$ and positive Hölder continuous curvature. Page 1 gives the precise assumptions and conclusions. Section 22 states the response formula, Section 23 uses it to deduce the main theorem, and Sections 24–31 give the proposed proof of the formula. The [source map](PLANAR.md) locates the revisions to those sections for checking. The earlier [self-review](AUDIT.md) covers the predecessor papers through Exchange. Independent mathematical scrutiny is still needed.\n`).replace("[Planar v1](archive/20261213T124127Z/planar.pdf) and its",`[Planar v2](${path}/planar.pdf) and its [TeX source](${dir}) are the revised manuscript. The editorial read of v1 by Fable and the notation read by Opus led to changes throughout, including the corrections above. The second draft keeps both two-sided bounds in (1.1), uses variance notation throughout, and gives the geometric conclusion directly. It includes 15 figures. The [reading notes for Sections 24–31](PLANAR.md) point to the expanded proofs, including the matching conditions and the first successful swap. These reviews were for exposition and notation.\n\n[Planar v1](archive/20261213T124127Z/planar.pdf) and its`))
await eval(load("epedit"))("checks/registry.py",t=>t.replace('The first complete short draft, with the hypotheses and theorem on page 1.','The 129-page second draft includes the matching and exchange proofs in Sections 24–31.').replace("The [separate lattice pins]", "The [source map for Sections 24–31](PLANAR.md) lists all 47 revisions requested for proof checking. The [separate lattice pins]"))
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:




53 versions, 22 batches, 52 direct confirmations
53 PDF and TeX pairs checked. 52 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
53 PDF and TeX pairs checked. 52 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? PLANAR.md
?? archive/20261213T142141Z/

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 14:23:35</summary>

````text
<current_time_reminder>It is 2026-12-13 14:23:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 14:23:44*

````text
exec
await eval(load('ff'))(`git fetch origin main -q; git log -3 --oneline origin/main; git diff --stat HEAD origin/main -- research; head -13 research/PLANAR.md; rg -n '^\\||\\[Planar v2\\]' research/GUIDE.md|grep -E 'Planar v2'|head -2; python3 - <<'PY'
from pathlib import Path
import re
f=Path('research/PLANAR.md')
s=f.read_text()
a=re.findall(r'^\\| (\\d+) \\|',s,re.M)
assert [int(i) for i in a]==list(range(1,19))+list(range(1,30))
for src,start,end in re.findall(r'\\]\\((archive/[^)]+\\.tex)#L(\\d+)(?:-L(\\d+))?\\)',s):
 x=(f.parent/src).read_text().splitlines();i=int(start)-1;j=int(end or start)
 assert 0<=i<j<=len(x)
 if not x[i].strip() or not x[j-1].strip():print('blank end',start,end,x[i][:35])
assert 'undefined' not in s
print('47 items',len(re.findall(r'#L\\d+',s)),'source references')
PY`,950)

````


---

[index](README.md) · [previous](part-010.md) · [next](part-012.md)
