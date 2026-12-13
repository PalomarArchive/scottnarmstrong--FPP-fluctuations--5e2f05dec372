# Astra session, part 13 of 15 (2026-12-13 16:28:27 – 2026-12-13 18:15:37 UTC)

[index](README.md) · [previous](part-012.md) · [next](part-014.md)
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

## A fixed number of strips in Proposition 18.7

[Planar v2, lines 2481–2492](archive/20261213T142141Z/planar.tex#L2481-L2492). Keep the moment estimates and the variance lower bound. The remaining mean bound follows directly from them.

Concatenate $k$ greedy crossings as in Lemma 18.2. Their total reduced cost $H$ is a sum of independent copies of $X_s$ and $H\ge X_{ks}$. For $S=H-k\mathbb E[X_s]$, independence gives $\mathbb E[S^2]\ge ck Q_s^2$ and $\mathbb E[S^4]\le C k^2 Q_s^4$. Thus

$$
c\sqrt{k}\, Q_s
\le \frac{(\mathbb E[S^2])^{3/2}}{2(\mathbb E[S^4])^{1/2}}
\le \tfrac12\mathbb E[|S|]=\mathbb E[S_-]
\le k\mathbb E[X_s]+\mathbb E[(X_{ks})_-]
\le k\mathbb E[X_s]+C k^{\beta_+} Q_s .
$$

Here we used Hölder's inequality and $\mathbb E[S]=0$, then nonnegativity in (18.5), the negative-part moment bound at length $ks$ and (18.8). Since $\beta_+<1/2$, one sufficiently large fixed $k$ gives the claim, uniformly in $s$ and the slope. The last paragraph of the proposition is unchanged.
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

The maximum dominates the average over $R_j$, so

$$
\mathfrak m(\Pi_j)-\mathfrak m(\Pi_{j-1})
\le \alpha\mathfrak m(\Pi_{j-1}\ell_j\mathbf 1_{\mathcal U^c})
\le \alpha(1+\alpha)^{j-1}\mathfrak m(\mathcal U^c).
$$

Sum to get $\mathfrak m(\Pi_J)\le\mathfrak m(1)+Cn^{-c_1/2}$. On $\mathcal U$ with no success, concavity of the logarithm gives 
… [3405 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:28:27</summary>

````text
<current_time_reminder>It is 2026-12-13 16:28:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:28:44*

````text
exec
text([load("ffdir"),load('checkPmap2')?.slice(0,1984),load("checkboth")?.slice(0,1108)]);await eval(load("sim"))("head -8 ../../freeze/v2/SHA256SUMS;stat -c '%y %n' fable.jsonl;ls -l fable.err; grep -n -F 'research' /home/scott/FPP-fluctuations/AGENTS.md | head -6")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-fluctuations","set -eu\ncd research\npython3 - <<'PY'\nfrom pathlib import Path\nfrom collections import defaultdict, Counter\nimport re, gzip, subprocess, hashlib\nold=Path('archive/20261213T142141Z/planar.tex')\ncur=Path('archive/20261213T145302Z/planar.tex')\nbase=Path('archive/20261213T124127Z/planar.tex')\na=old.read_text().splitlines(); b=cur.read_text().splitlines()\nassert b==a[:4955]+a[4959:]\ns=Path('PLANAR.md').read_text()\nassert 'Lines in Planar v2' not in s\np=Path('/home/scott/FPP-exponents/endpoint/checks/book/out/pagemap/planar.pdf')\nassert p.read_bytes()==cur.with_suffix('.pdf').read_bytes()\nassert p.with_suffix('.tex').read_bytes()==cur.read_bytes()\ndef pages(num):\n st=set()\n for n in num.split(', '):\n  ends=list(map(int,n.split('–')))\n  st.update(range(ends[0],ends[-1]+1))\n return st\ninks=defaultdict(set)\nwith gzip.open(p.with_suffix('.synctex.gz'),'rt') as f:\n for l in f:\n  if l.startswith('{'):sheet=int(l[1:])\n  if l.startswith('x1,'):\n   num=int(l[3:l.index(':')])\n   y=int(l.split(',')[-1])\n   if 3900000<y<48800000:inks[num].add(sheet)\ncnt=Counter()\nnums=[]\nfor line in s.splitlines():\n if not re.match(r'\\| \\d+ \\| ',line):continue\n cols=line.split('|')[1:-1]\n assert len(cols)==5,line\n nums.append(int(cols[0]))\n for src,col in zip([base,cur],cols[1:3]):\n  t=re.fullmatch(r'\\s*\\[([0-9–]+)\\]\\((.+?)#L(\\d+)(?:-L(\\d+))?\\)\\s*',col)\n  assert t and t[2]==str(src),col\n  assert [int(t[3]),int(t[4] or t[3])]==[min(pages(t[1])),max(pages(t[1]))],col\n  cnt[str(src)]+=1\n page_set=set()\n for lo,hi in re.findall(str(cur)+r'#L(\\d+)(?:-L(\\d+))?',line):\n  for k in range(int(lo),int(hi or lo)+1):page_set.update(inks[k])\n assert page_set==pages(cols[3].strip()),(cols,page_set)\nassert nums==list(range(1,19))+list(range(1,30))\nprint('Checked both sources and printed page ranges for all',len(nums),'entries',cnt)\nprint('Total source links (incl. background & secondary references)',len(re.findall(r'\\.tex#L',s)))\nPY\ngit diff --stat\ngit diff --check","set -eu\ngit merge-base --is-ancestor 610ac5f829d204d4e56170028a7efce199ae2fc7 origin/main\ngit merge-base --is-ancestor 7a07ca2a80c2fa2bd7318a0754e90084ab8ef04b origin/main\ngit merge-base --is-ancestor 2ac5df9a7f039d4ea58efe8788639f11fbf438be origin/main\nroot=/home/scott/FPP-exponents/endpoint/checks\nfor a in 20261213T145302Z/planar 20261213T142141Z/planar 20261213T144830Z/growth; do\ncase $a in 20261213T145302Z/planar) d=book/freeze/v3;; *planar) d=book/freeze/v2;; *growth) d=rewrite/freeze/v3;; esac\nfor ext in tex pdf;do git show origin/main:research/archive/$a.$ext | cmp - $root/$d/$(basename \"$a\").$ext;git show origin/main:research/archive/$a.$ext | sha256sum;done\ngit show origin/main:research/archive/$a.pdf | pdfinfo - |grep -E 'Title|Pages'\n(git show origin/main:research/archive/$(dirname \"$a\")/SHA256SUMS | cmp - $root/$d/SHA256SUMS)\ngit cat-file -s origin/main:research/arc
… [602 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:28:44</summary>

````text
<current_time_reminder>It is 2026-12-13 16:28:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:28:58*

````text
exec
store("simparts",["lag","switch","finite","positive","translate","join","curv","boxes","greedy","twice"])
store('simbase',`# Shorter arguments for Planar v2

The line links point to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same arguments apply to [Planar v3](archive/20261213T145302Z/planar.pdf). Its only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and the formalization inputs remain frozen.

These proposed proofs use the cited inputs as stated. They leave the hypothesis (U), the variance and bias estimates and the fluctuation tail unchanged. For the main reductions, start with [the switch](#follow-the-second-path-in-lemma-113), [the choice of boxes](#use-one-conditioning-event-per-box-in-proposition-291) and [the choice of radii](#choose-one-deterministic-list-in-section-31). The comparison of nearby tilts in Section 23 also improves the Hölder exponent obtained from the same approximation error.`)
store("simasm",`async (file="working.md",pieces=load('simparts'),intro=load('simbase'))=>{let s=[intro.trim()];for(let i of pieces){const q=(await eval(load("br"))("audit/simplify-v2/"+i+".md")).trim();if(!q)throw Error(i);s.push(q)}let f=s.join("\\n\\n")+"\\n";await eval(load('simpwrite'))(file,f);return f}`)
store('simassembled',await eval(load('simasm'))());await eval(load('sim'))('wc -wl working.md; pandoc --version|head -1; pandoc -f gfm+tex_math_dollars -t json working.md | python3 -c \'import json,sys;r=json.load(sys.stdin);print([i["c"][1][0] for i in r["blocks"] if i["t"]=="Header"])\';ls -l fable.*|cut -c1-69')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


  261  2909 working.md
pandoc 3.13
['shorter-arguments-for-planar-v2', 'integrate-out-the-lag-in-proposition-83', 'follow-the-second-path-in-lemma-113', 'a-linear-bound-for-short-intervals-in-lemma-154', 'a-fixed-number-of-strips-in-proposition-187', 'count-shifts-once-in-corollary-217', 'bound-the-cost-of-one-cut-by-the-cost-of-all-cuts', 'compare-the-centres-and-scales-together-in-section-23', 'use-one-conditioning-event-per-box-in-proposition-291', 'choose-one-deterministic-list-in-section-31', 'reuse-two-comparisons-in-the-proof-of-the-response-formula']
-rw-r-----+ 1 scott scott       0 Dec 13 15:49 fable.err
-rw-r-----+ 1 scott scott 1789547 Dec 13 16:28 fable.jsonl
-rw-r-----+ 1 scott scott     392 Dec 13 15:49 fable.md
-rw-r-----+ 1 scott scott      21 Dec 13 15:49 fable.start

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:28:59</summary>

````text
<current_time_reminder>It is 2026-12-13 16:28:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:29:17*

````text
exec
store("simpvalid",String.raw`from pathlib import Path
import subprocess as sp,re,sys,json,collections
s=Path(sys.argv[1]).read_text()
res=json.loads(sp.check_output(['pandoc','-f','gfm+tex_math_dollars','-t','json'],input=s,text=True))
heads=[];links=[];math=[]
def read(x):
 if type(x)==list:
    for c in x:read(c)
 if type(x)==dict:
    if x.get('t')=='Header':heads.append(x['c'][1][0])
    if x.get('t')=='Math':math.append((x['c'][0]['t'],x['c'][1]))
    if x.get('t')=='Link':links.append(x['c'][2][0])
    if 'c' in x:read(x['c'])
read(res['blocks'])
assert all(u[1:] in heads for u in links if u.startswith('#'))
p=Path('/home/scott/FPP-fluctuations/research')
v2=(p / 'archive/20261213T142141Z/planar.tex').read_text().splitlines()
v3=(p / 'archive/20261213T145302Z/planar.tex').read_text().splitlines()
assert v3==v2[:4955]+v2[4959:]
count=0
for l in links:
 if l.startswith('#'):continue
 path,sep,frag=l.partition('#')
 assert (p/path).is_file(),path
 if sep:
    a,_,b=frag.partition('-')
    start=int(a[1:]); end=int((b or a)[1:])
    assert start>=1 and start<=end<=len(v2)
    if start==4956 and end==4959:continue
    shift=4 if start>=4960 else 0
    assert v2[start-1:end]==v3[start-1-shift:end-shift],(start,end)
    count+=1
assert len(set(heads))==len(heads)
actual=sum(4 if typ=='DisplayMath' else 2 for typ,_ in math)
assert s.count('$')==actual,(actual,s.count('$'))
assert not any("$$" in f for _,f in math)
print(len(heads),'headings,',len(links),'links,',count,'identical cross-version source ranges,',len(math),'expressions')
m=[]
for typ,formula in math:
 if typ=='DisplayMath':
    m.append('\\['+formula+'\\]')
 else:m.append('$'+formula+'$')
pre=r'\documentclass{article}\usepackage{amsmath,amssymb,mathtools}\pagestyle{empty}\setlength{\textwidth}{34in}\setlength{\paperwidth}{36in}\begin{document}'
src=pre+'\n\n'+'\n\n'.join(m)+'\n'+r'\end{document}'+'\n'
Path('expressions.tex').write_text(src)
k=sp.run(['pdflatex','-no-shell-escape','-draftmode','-halt-on-error','-interaction=nonstopmode','expressions.tex'],capture_output=True,text=True)
if k.returncode:
 print(k.stdout[-900:]);sys.exit(1)
print('All expressions passed TeX in draft mode.')
`)
await eval(load('simpwrite'))('validate.py',load('simpvalid')); await eval(load('sim'))('python3 validate.py working.md; ls -1 expressions.*');await eval(load('tmstatus'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


11 headings, 31 links, 24 identical cross-version source ranges, 294 expressions
All expressions passed TeX in draft mode.
expressions.aux
expressions.log
expressions.tex

neon.exit
1990 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:29:18</summary>

````text
<current_time_reminder>It is 2026-12-13 16:29:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:29:27*

````text
exec
await eval(load('vs'))('1060,1096p;870,896p;1238,1263p',2500);await eval(load('sim'))("date -u; stat -c '%s %n' fable.jsonl; ls *.end")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   870	 \Var[T_{n,t}]&\le C\big(n^{2\chi}+n|t-t_0|\big)\,,\\
   871	 |\E[T_{n,t}]-n g(t)|&\le C\big(n^\chi+\sqrt{n|t-t_0|}\big)\,.
   872	\end{align*}
   873	Throughout~$|nt-nt_0|\le H n^{2\chi}$ these bounds are~$C_H n^{2\chi}$ and~$C_H n^\chi$, respectively.
   874	\end{corollary}
   875	\begin{proof}[Proof assuming Theorem~\ref{u:upper}]
   876	Take~$0<\rho\le\chi$. Substitution in~\eqref{u:R} using the lower bound on~$\dd_{t_0}$ gives~$R(s,t_0)\le C s^\chi$, hence~$\Rbar(s,t_0)\le C s^\chi$. Apply~\eqref{u:change} and integrate~\eqref{u:tail}.
   877	\end{proof}
   878	
   879	\subsection{A sequence of counterexamples}\label{u:record}
   880	
   881	At integer length~$s$ let~$A(s)$ be the infimum of the numbers~$a\ge1$ for which, for every~$|t|\le1$ with~$st\in\Z$ and every~$x\ge1$,
   882	\begin{equation}\label{u:trial}
   883	 \PP\big(|T_{s,t}-s g(t)|>\Rbar_{a x}(s,t)\big)\le \exp(-x)\,.
   884	\end{equation}
   885	Continuity in~\eqref{u:ampl} makes the infimum admissible. By Proposition~\ref{b:ordinary} and the length one term~$\Rbar_{ax}\ge c s^\rho(ax)^2$, we have~$A(s)\le C s^{1/4-\rho/2}\sqrt{\log(2+s)}$. Boundedness suffices by~\eqref{u:ampl} and~\eqref{u:change}, interchanging axes for steeper slopes and rounding~$st$ last.
   886	
   887	Otherwise put~$\alpha=(1-\rho)/4$, $\gamma_0=1/2+2\alpha<1$. Choose records~$n$ with~$A=A(n)\to\infty$ and
   888	\begin{equation}\label{u:reg}
   889	 A(s)\le A\max(1,(s/n)^\alpha)\qquad(s\ge1)\,.
   890	\end{equation}
   891	Indeed, starting from any running maximum, maximize~$A(s)/s^\alpha$ at or beyond it, using decay at infinity. At such~$n$ take~$t,x$ witnessing failure with~$A/2$. Write
   892	\begin{equation}\label{u:Z}
   893	 Z=A x\,,\qquad Q=\Rbar_Z(n,t)\,.
   894	\end{equation}
   895	Since~$\Rbar_{Z/2}(n,t)\ge Q/4$, for~$c_0=1/4$ this gives
   896	\begin{equation}\label{u:fail}
  1060	\begin{figure}[ht]
  1061	\centering
  1062	\begin{tikzpicture}[x=2.26cm,y=1.40cm,font=\small]
  1063	 \fill[window!68] (1.12,-1.4) -- (1.92,-1.4) -- (-.32,1.4) -- (-1.12,1.4) -- cycle;
  1064	 \draw[guide] (1.12,-1.4) -- (-1.12,1.4) node[above] {$r=r_1$};
  1065	 \draw[guide] (1.92,-1.4) -- (-.32,1.4) node[above] {$r=r_2$};
  1066	 \draw[flow,guide] (-1.93,0) -- (2.60,0) node[below left=2pt] {original time};
  1067	 \draw[flow,guide] (-1.75,-1.37) -- (-1.75,1.55) node[above] {$Y$};
  1068	 \draw[pathA] (.76,-.95) -- (.78,-.63) -- (.69,-.61) -- (.43,-.1) -- (.49,.14) -- (.22,.32) -- (.23,.58) -- (.04,.95);
  1069	 \draw[flow,saving] (-1.24,-.95) -- node[midway,below] {$a$} (.76,-.95);
  1070	 \draw[flow,saving] (.04,.95) -- node[midway,above] {$a$} (2.04,.95);
  1071	 \draw[trace] (-1.24,-.95) -- (2.04,.95);
  1072	 \node[markpoint,label=below left:{$(r_1,Y_1)$}] at (.76,-.95){};
  1073	 \node[markpoint,label=above right:{$(r_2,Y_2)$}] at (.04,.95){};
  1074	 \foreach \x/\y in {-1.24/-.95,2.04/.95}{\draw[fill=white] (\x,\y) circle [radius=1.8pt];}
  1075	\en
… [3411 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:29:27</summary>

````text
<current_time_reminder>It is 2026-12-13 16:29:27 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:29:45</summary>

**Checking stationarity covariance identity**

**Exploring derivative-free covariance**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:30:00</summary>

**Triangulating shift bounds**

**Defining correlation C(t)**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:30:12</summary>

**Deriving mesh energy bounds**

**Bounding secant remainders**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:30:26</summary>

**Bounding D² error**

**Deriving finite-shift control**

</details>

*Tool call — 2026-12-13 16:30:32*

````text
exec
await eval(load('tmstatus'))(); await eval(load("b"))("sed -n '326,353p' freeze/v2/planar.tex; grep -n -E 'wbd|w.(/|=).*Lambda|u:adapted|p_v=' freeze/v2/planar.tex | head -15")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

neon.exit
2050 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0


\subsection{Strips}\label{b:strips}

Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
\begin{equation}\label{b:D}
 s_i=(0,i)\,,\qquad z_j=(N,j)\,,\qquad D_N(i,j)=d(s_i,z_j)\,.
\end{equation}
Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.

Near the diagonal the tilt along the face of an ordinary strip may be too large for the estimates of Section~\ref{contacts}. We also use oblique strips~$0\le l\le N$ with~$(l,j)=(x_1+\epsilon x_2,x_2)$. In these coordinates the steps are
\begin{equation}\label{b:oblique}
 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
\end{equation}
In the oblique strip boundary vertices can have degree two. In either chart~$\mu$ acts on physical displacements and~$\mv$ denotes its value on the vector corresponding to a unit increase of the height. Physical~$\ell^1$ length is at most three times the coordinate maximum norm. In a rectangle of width at least two, any two vertices can be joined inside it in at most~$C$ times their coordinate distance in steps. Replace missing vertical steps by paths through an adjacent column. In the oblique strip this also works at width one.

Crossings in opposite orders on the two faces meet by planarity, extending the ends horizontally if necessary. Exchanging tails gives the Monge inequality
\begin{equation}\label{b:monge}
 D_N(i,j)+D_N(i',j')\le D_N(i,j')+D_N(i',j)
 \qquad(i<i',\ j<j')\,.
\end{equation}
This property is preserved by adding endpoint prices and by composing two such costs via minimization over an intermediate height, since the order must reverse in at least one factor.

For consistent choices minimize lexicographically, using a fresh independent field of uniform~$[1,2]$ secondary weights. Cycles cost strictly positive secondary weight and distinct simple paths with a common start have different edge sets. Thus the choice is almost surely unique and consistent on subpaths. With a fixed terminal price paths continue together once they meet. Prices are primary unless specified otherwise.

\contentsgroup{Moving the starting points}
\section{Two competing families of paths}\label{contacts}

A path starts at~$s_i$ and chooses any point on the opposite face. It receives a credit~$q$ per unit of net height gained. We call the minimum a \emph{flat cost} because the destination is free after subtracting the linear tilt. The process
911: |p|+Q/w\le\mv\,.\label{u:wbd}
953:by~\eqref{u:wbd}. Rounding physical positions adds at most~$C\max(1,r^\alpha)Z/Q$ to~$P$, with~$Z/Q\le C n^{-\rho}$. If~$w/n$ is bounded below, the bound~$C M^{\gamma_0}\Psi(v/x)$ holds in \emph{all} directions for distances at most~$Mn$, $M\ge1$. Indeed~$Q\ge c(Z\sqrt n+Z
… [2170 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:30:32</summary>

````text
<current_time_reminder>It is 2026-12-13 16:30:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:30:50</summary>

**Choosing proof approach**

</details>

*Tool call — 2026-12-13 16:30:50*

````text
exec
await eval(load("tmstatus"))();await eval(load('vs'))('899,916p;1027,1037p',810)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

neon.exit
2065 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

   899	Until the end of Section~\ref{u:pen} we work along these records. In particular~$Q$ in this argument is the enlarged scale in~\eqref{u:Z}, which can be much greater than~$R(n,t)$.
   900	
   901	\subsection{A symmetric choice of width}\label{u:sym}
   902	
   903	Choose~$u>0$ and~$p$ by
   904	\begin{equation}\label{u:width}
   905	 \dd_t(u)=Q/n\,,\qquad w=nu\,,\qquad p=\frac{g(t+u)-g(t-u)}{2u}\,.
   906	\end{equation}
   907	There is a unique~$u$ since~$\dd_t$ increases strictly once positive. We have
   908	\begin{align}
   909	 &x=o(n)\,,\qquad Q=o(n)\,,\qquad w=O(n)\,,\nonumber\\
   910	 &c Z^2 n^\rho\le Q\,,\qquad c Q\le w\le Q^2/Z^2\,,\qquad
   911	 |p|+Q/w\le\mv\,.\label{u:wbd}
   912	\end{align}
   913	Indeed~\eqref{u:fail} implies~$Q\le C(\sqrt{n\log(2+n)}+\sqrt{nx}+x)$, giving both little-oh estimates by the length one term. The secants~$p\pm Q/w$ are bounded by~$\mv$ in absolute value. Finally~$Q\ge R_Z(n,t)$ gives~$n\dd_t(Q^2/(Z^2 n))\ge Q$, as required.
   914	
   915	In coordinates~$(r,y)$ a lattice site has physical coordinates
   916	\begin{equation}\label{u:coord}
  1027	Take~$\sigma=0$ if~$d_*>0$ or~$|p|\le7\mu(e_2)/8$. Otherwise take~$\sigma=\sign t$. Use the coordinates
  1028	\begin{equation}\label{u:orient}
  1029	 l=x_1+\sigma x_2\,,\qquad j=x_2\,,\qquad
  1030	 v=(-\sigma,1)\,,\qquad \Lambda=1+\sigma t\,.
  1031	\end{equation}
  1032	In these coordinates the transverse slope and time constant are~$p_v=\zeta\cdot v$ and~$\mv=\mu(v)$, respectively. We have~$1\le\Lambda\le2$ and for some fixed~$\kappa_0>0$,
  1033	\begin{equation}\label{u:strict}
  1034	 |p_v|\le\mv-\kappa_0
  1035	\end{equation}
  1036	for large~$n$. Indeed the ordinary case follows from~\eqref{u:wbd}. In the other case put~$m=\mu(e_2)$. Then~$|p-p_0|\le Q/w\le m/8$ by~\eqref{u:coerc}. Thus~$m\ge(\zeta_0)_1\ge|p_0|\ge3m/4$ by~\eqref{u:support}, so~$5m/8\le\zeta_1\le9m/8$. As~$p$ has the sign of~$t$, $|p_v|\le3m/8$ while~$\mv\ge m$.
  1037	

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:30:50</summary>

````text
<current_time_reminder>It is 2026-12-13 16:30:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:31:15*

````text
exec
store("lagenergy",String.raw`## Integrate out the lag in Proposition 8.3

[Pages 26–27, lines 1145–1206](archive/20261213T142141Z/planar.tex#L1145-L1206). Keeping the first offer fixed gives an estimate before taking any limit. Write $F=U_N$ and choose a minimizing pair $X,Y$ by a fixed tie rule. Set

$$
D_1=\varphi_1'(X-a),\qquad D_2=\varphi_2'(Y-b),\qquad D=D_1+D_2.
$$

All are bounded. For $0<h\le1$ compare centers $(a,b)$ and $(a+h,b)$. In physical units the offers before the lag are $p_v i+Q\varphi_1(i/w'-a)$ and $p_v i+Q\varphi_1(i/w'-a-h)$. Strict convexity and (8.9) allow Proposition 3.6. For $B=M_0+1$ the first offer wins on a subinterval of $[-BhQ,BhQ]$ of length exactly

$$
Q\big(Bh+F(a+h,b)-F(a,b)\big),
$$

since the difference of the minima before the lag is bounded by $M_0hQ$. On this whole subinterval use the same first minimizer. Its endpoint expense under a shift by $\pm1$ is $\pm QD/w'+O(Q/(w')^2)$.

Integrate (3.14) first with starts restricted to $[-L,L]$ and all starts allowed in the new field. The same length formula holds for the restricted minima. At fixed $N$ send $L$ to infinity. The expected difference tends to zero by equality of the unrestricted laws and monotone convergence using Lemma 8.2. The selected endpoints stabilize and (3.13) bounds the integrated loss uniformly. Using both signs and dividing by $Q^2/w'$ gives

$$
\left|\mathbb E[(Bh+F(a+h,b)-F(a,b))D]\right|\le C(h/w'+w'/Q^2).
$$

Rotate the strip by $\pi$. The coordinates become $(-Y,-X)$ up to a common translation which we include in the centers. Since $\varphi_2(s)=\varphi_1(-s)$, the rotated minimizer gives $-D$ and the new second center corresponds to $(a,b-h)$. Add the two comparisons to obtain the same bound on

$$
\left|\mathbb E[(F(a+h,b)-F(a,b-h))D]\right|.
$$

On any compact rectangle $K$ the difference in parentheses is $-hD$ up to $O_K(h^2)$ in $L^1(da\,db)$ for every realization. Indeed, testing the minimizer at both shifts gives

$$
\Delta_h^2 F-Ch^2\le F(a+h,b)-F(a,b)+hD_1\le Ch^2,
$$

where $\Delta_h^2$ is the centered second difference in $a$. Its integral over $K$ is $O_K(h^2)$ by cancellation and the Lipschitz bound at the two ends. Apply the same argument to the backward shift in $b$. Hence

$$
\int_K\mathbb E[D^2]\le C_K\left(h+\frac1{w'}+\frac{w'}{hQ^2}\right).
$$

Take $h=\sqrt{w'}/Q$, which tends to zero by (6.16). On almost every diagonal the Lipschitz function $F$ has derivative $-D$ almost everywhere, by testing the same minimizer in both directions. Integration along these lines and Cauchy–Schwarz show that $F(a+s,b+s)-F(a,b)$ tends to zero in mean square integrated over $K$ for each fixed $s$. Pass to any locally uniform limit in law, first for rational $s$ and a countable exhaustion by rectangles. Continuity gives (8.17) simultaneously everywhere. The proof of determinism and convexity is unchanged.`)
await eval(load("simpwrite"))('energy.md',load('lagenergy'));await eval(load("b"))("grep -E 'newlabel\\{(u:inv|u:avg|g:power|g:upper|n:nonneg|h:tilts)\\}' freeze/v2/planar.aux");await eval(load('tmstatus'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


\newlabel{u:avg}{{8.16}{27}{Balance at the two ends}{equation.170}{}}
\newlabel{u:inv}{{8.17}{27}{Balance at the two ends}{equation.171}{}}
\newlabel{n:nonneg}{{15.2}{45}{}{equation.289}{}}
\newlabel{g:power}{{19.3}{57}{Uniform comparison with the norm}{equation.351}{}}
\newlabel{g:upper}{{19.4}{57}{Uniform comparison with the norm}{equation.352}{}}
\newlabel{h:tilts}{{22.4}{71}{Layers and tilts}{equation.422}{}}

neon.exit
2085 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:31:15</summary>

````text
<current_time_reminder>It is 2026-12-13 16:31:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:31:22*

````text
exec
await eval(load("covsimp"))();text(ALL_TOOLS.filter(t=>t.name.includes("up_next")))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

fable claude-fable-5-2
2091 events; 5635 lines matching response 25 tools; last [('Read', 5211, 215), ('Read', 5426, 210)]   errors []
first missing []
exit: running
neon gemini-4-neon-xhigh
1988 events; 5635 lines in successful read requests 13 tools; last [('read_file', 5351, 5635), ('read_file', 4985, 5010)] (19, 'agent_response', 'DONE')  errors []
first missing []
exit: 0

[]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:31:22</summary>

````text
<current_time_reminder>It is 2026-12-13 16:31:22 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 16:31:26 UTC

In §8, fixing the first offer makes the length of its winning lag interval explicit. That removes the auxiliary random lag and the limit of the winning indicator. I also checked a finite-length version that bounds the mean square of the diagonal derivative before taking a limit.

*Tool call — 2026-12-13 16:31:35*

````text
exec
store("lagenergy",load('lagenergy').replace(String.raw`On almost every diagonal the Lipschitz function $F$ has derivative $-D$ almost everywhere, by testing the same minimizer in both directions. Integration along these lines and Cauchy–Schwarz show that $F(a+s,b+s)-F(a,b)$ tends to zero in mean square integrated over $K$ for each fixed $s$. Pass to any locally uniform limit in law, first for rational $s$ and a countable exhaustion by rectangles.`,String.raw`Split any fixed diagonal shift $s$ into $m$ equal steps. Testing the minimizers at both ends of each step and summing bounds the $L^2$ norm of $F(a+s,b+s)-F(a,b)$ over $K$ and the field by

$$
2|s|\left(\int_{K'}\mathbb E[D^2]\right)^{1/2}+C_K s^2/m,
$$

where $K'$ contains all intermediate translates. Let $n$ and then $m$ tend to infinity. The increments are uniformly bounded. Pass to any locally uniform limit in law, first for rational $s$ and a countable exhaustion by rectangles.`))
await eval(load("simpwrite"))('energy.md',load('lagenergy'));await eval(load('tmstatus'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


neon.exit
2102 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:31:36</summary>

````text
<current_time_reminder>It is 2026-12-13 16:31:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:31:40*

````text
exec
await eval(load('vs'))('2212,2320p',3450);await eval(load('sim'))("cat working.md |grep -E '^#|\\[Page'|cut -c1-160")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  2212	By Proposition~\ref{w:cheap} take a subsequence and fixed~$h,\eta>0$ giving~\eqref{w:cheapbd}. By~\eqref{s:stripbd} and Corollary~\ref{w:loc} we may require the crossing to stay in its strip within a fixed transverse window in units~$W$, decreasing~$\eta$ if needed. This is a decreasing event. Bounded height rounding costs~$o_\PP(Q)$ by free comparison and~\eqref{s:stripbd}.
  2213	
  2214	By repeating the cheap crossing we can make a whole cell of endpoints favorable. The variance test of Section~\ref{u:smooth}, with cells in place of edges, will then force growth at least as~$k^{1/2-\rho}$ in~\eqref{q:interval}.
  2215	
  2216	\subsection{Steps on a longer fixed scale}\label{q:steps}
  2217	
  2218	Let~$L$ be a large fixed integer to be chosen and put
  2219	\begin{equation*}
  2220	 N=L n\,,\qquad Q^{(L)}=\Rbar(N,t)\,,\qquad N\dd_t(w^{(L)}/N)=Q^{(L)}\,.
  2221	\end{equation*}
  2222	Define~$\widetilde p^{(L)},\widetilde\ell^{(L)}$ as in~\eqref{w:sec} at~$N,Q^{(L)},w^{(L)}$. We have
  2223	\begin{equation}\label{q:WL}
  2224	 L^\rho Q\le Q^{(L)}\le2 L^\rho Q\,,\qquad
  2225	 L^\rho W\le w^{(L)}\le4 L^{2\rho} W\,,\qquad
  2226	 |\widetilde p^{(L)}-\widetilde p|\le C/Q\,.
  2227	\end{equation}
  2228	Test~$L^\rho W$ in the width equation using convexity at zero. The upper bound follows from~\eqref{w:bounds} at~$N$, and the slopes differ by at most~$Q/W+Q^{(L)}/w^{(L)}$. Section~\ref{w:cell} applies in these units uniformly in~$L$. Use half-open unit cells along each face.
  2229	
  2230	Consider~$k$ successive strips of length~$N$ and the free passage time~$T_*=T_{kN,t}$, taking~$n\to\infty$ first at fixed~$L,k$. Cut a selected geodesic at first visits to the successive intermediate faces. Write~$x_j$ for the transverse positions of the cuts including the endpoints. Write~$T_j$ for the cost of the~$j$th piece and~$v_j$ for its displacement.
  2231	
  2232	\begin{lemma}\label{q:typ}
  2233	With probability at least~$1/2$ for all large~$k$ and then all large~$n$,
  2234	\begin{align}
  2235	 &\max_{0\le j\le k}|x_j|\le C_L k^{2\rho}\,,\label{q:cutbound}\\
  2236	 &|x_j-x_{j-1}|\le C_1\quad\text{and}\quad
  2237	 T_j-\widetilde\ell^{(L)}(v_j)\ge-C_1 Q^{(L)}\quad\text{for at least }k/2\text{ indices }j\,.\label{q:many}
  2238	\end{align}
  2239	The constant~$C_1$ is independent of~$L,k$.
  2240	\end{lemma}
  2241	
  2242	\begin{proof}
  2243	Apply Corollary~\ref{w:loc} at length~$kN$ with cost scale~$\Rbar(kN,t)=k^\rho Q^{(L)}$ by~\eqref{q:interval}. By~\eqref{u:tail} the total reduced cost is bounded in probability. The width is at most~$4 k^{2\rho}L^\rho w^{(L)}$ by~\eqref{w:bounds} and~\eqref{q:WL}. Thus~\eqref{q:cutbound} holds with probability at least~$0.9$.
  2244	
  2245	In units~$Q^{(L)}$ with centering~$\widetilde\ell^{(L)}$, total cost is at most~$C\sqrt k$ with probability at least~$0.95$ by~\eqref{u:tail} and~\eqref{u:timeB}. On the window in~\eqref{q:cutbound},~\eqref{s:stripbd} and
… [9476 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:31:40</summary>

````text
<current_time_reminder>It is 2026-12-13 16:31:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:32:00</summary>

**Simplifying §17’s long-chord bound**

**Testing dyadic chain collapse**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:32:17</summary>

**Refining tangent-centering bounds**

**Fixing width \(W^{(L)}\)**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:32:24</summary>

**Union-bounding entrance cells**

</details>

*Tool call — 2026-12-13 16:32:26*

````text
exec
await eval(load('tmstatus'))();await eval(load("b"))("grep -E 'newlabel\\{(q:many|q:cutbound|q:WL|q:interval|z:count|u:inv|e:sampler|h:gauss)\\}' freeze/v2/planar.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

neon.exit
2142 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

\newlabel{u:inv}{{8.17}{27}{Balance at the two ends}{equation.171}{}}
\newlabel{z:count}{{16.1}{48}{}{proposition.299}{}}
\newlabel{q:interval}{{17.2}{51}{Removing the supremum over shorter lengths}{equation.312}{}}
\newlabel{q:WL}{{17.3}{51}{Steps on a longer fixed scale}{equation.314}{}}
\newlabel{q:cutbound}{{17.4}{51}{}{equation.316}{}}
\newlabel{q:many}{{17.5}{51}{}{equation.317}{}}
\newlabel{h:gauss}{{22.4}{74}{}{proposition.440}{}}
\newlabel{e:sampler}{{26.2}{94}{}{proposition.570}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:32:26</summary>

````text
<current_time_reminder>It is 2026-12-13 16:32:26 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:32:33*

````text
exec
await eval(load('sim'))("python3 - <<'PY'\nimport json,collections\nct=collections.Counter();details=[]\nfor l in open('fable.jsonl'):\n d=json.loads(l); k=d['type'],d.get('subtype','');ct[k]+=1\n if d['type']=='assistant':details.append([s.get('type') for s in d['message']['content']])\nprint(ct,details[-5:])\nPY\nls *.exit; date -u")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Counter({('system', 'thinking_tokens'): 2083, ('assistant', ''): 31, ('user', ''): 26, ('rate_limit_event', ''): 7, ('system', 'init'): 1}) [['tool_use'], ['tool_use'], ['tool_use'], ['tool_use'], ['thinking']]
neon.exit
Sun Dec 13 16:32:33 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:32:33</summary>

````text
<current_time_reminder>It is 2026-12-13 16:32:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:32:44*

````text
exec
text(load("simassembled"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

# Shorter arguments for Planar v2

The line links point to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same arguments apply to [Planar v3](archive/20261213T145302Z/planar.pdf). Its only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and the formalization inputs remain frozen.

These proposed proofs use the cited inputs as stated. They leave the hypothesis (U), the variance and bias estimates and the fluctuation tail unchanged. For the main reductions, start with [the switch](#follow-the-second-path-in-lemma-113), [the choice of boxes](#use-one-conditioning-event-per-box-in-proposition-291) and [the choice of radii](#choose-one-deterministic-list-in-section-31). The comparison of nearby tilts in Section 23 also improves the Hölder exponent obtained from the same approximation error.

## Integrate out the lag in Proposition 8.3

[Pages 26–27, lines 1145–1201](archive/20261213T142141Z/planar.tex#L1145-L1201). Keep the first offer fixed. Only the interval of lags on which it wins will matter.

At a point of almost sure differentiability take the scaled endpoints $X,Y$ of a fixed tie-broken minimizer for $U_N(a,b)$. Put $D_N=\varphi_1'(X-a)+\varphi_2'(Y-b)$. Jointly with the cost function, $D_N$ converges in law to $P_1+P_2$. Indeed, testing the same endpoints at $(a+s,b+t')$ bounds the increment above by

$$
-s\varphi_1'(X-a)-t'\varphi_2'(Y-b)+C(s^2+(t')^2).
$$

Pass to any joint subsequential limit of the function and the bounded derivatives, testing rational increments. Differentiability identifies both derivatives.

For fixed $h>0$ offer first $a$, then $a+h$, with the same $b$. In physical units the offers are $p_v i+Q\varphi_1(i/w'-a)$ and $p_v i+Q\varphi_1(i/w'-a-h)$ before adding the lag. Strict convexity and (8.9) allow Proposition 3.6. Write $M=M_0+1$. The physical difference of minima before the lag is bounded by $M_0hQ$, even after restricting both sets of starts to $[-L,L]$. Thus on $[-MhQ,MhQ]$ the length of the winning interval for the first offer, after removing the restriction, is exactly

$$
hQ\left(M+\frac{U_N(a+h,b)-U_N(a,b)}h\right).
$$

On this entire interval use the same first minimizer. Its endpoint expense under a shift by $\pm1$ is $\pm QD_N/w'+O(Q/(w')^2)$. Integrate (3.14) first with truncated starts and all starts in the new field. At fixed $N$ send $L$ to infinity. The expected difference tends to zero by equality of the unrestricted laws and monotone convergence using Lemma 8.2. The selected endpoints stabilize and (3.13) bounds the integrated loss uniformly. The two signs give

$$
\left|\mathbb E\left[\left(M+\frac{U_N(a+h,b)-U_N(a,b)}h\right)D_N\right]\right|
\le C\left(\frac1{w'}+\frac{w'}{hQ^2}\right).
$$

Let $n\to\infty$ at fixed $h$, using (6.16), then let $h\downarrow0$. All factors are bounded. This gives (8.12) directly.
… [17976 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:32:44</summary>

````text
<current_time_reminder>It is 2026-12-13 16:32:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:32:54*

````text
exec
await eval(load('tmstatus'))();await eval(load('sim'))("git status --short --branch -- .|head; wc -l *.md |tail -1; llv=$(wc -c <fable.jsonl); echo \"$llv bytes so far\"")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

neon.exit
2165 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

fatal: not a git repository (or any of the parent directories): .git
  846 total
1827685 bytes so far

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:32:54</summary>

````text
<current_time_reminder>It is 2026-12-13 16:32:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:33:23*

````text
exec
store("simrev",`async(file,ps)=>{let f=await eval(load('br'))("audit/simplify-v2/"+file+".md"); for(let [a,b] of ps){if(f.indexOf(a)<0)throw Error(a);f=f.replaceAll(a,b)} await eval(load("simpwrite"))(file+".md",f);return f}`)
let rev=eval(load('simrev')),r=String.raw
await rev('lag',[[r`For fixed $h>0$ offer first $a$, then $a+h$, with the same $b$.`,r`For fixed $h>0$ compare centers $(a,b)$ and $(a+h,b)$.`],[r`$M=M_0+1$` ,r`$B=M_0+1$`],[r`[-MhQ,MhQ]`,r`[-BhQ,BhQ]`],[r`left(M+`,r`left(B+`], [r`to zero by equality of the unrestricted laws`,r`to zero by equality of the unrestricted laws`],[r`Let $n\to\infty$ at fixed $h$, using (6.16), then let $h\downarrow0$. All factors are bounded. This gives (8.12) directly.`,r`Let $n\to\infty$ at fixed $h$, using (6.16), then let $h\downarrow0$. The difference quotient is bounded by $M_0$ and its limit is $-P_1$. Thus $\mathbb E[(M_0+1-P_1)(P_1+P_2)]=0$, exactly (8.12).`]])
await rev("switch",[[r`The support at $e+u$ has defect`,r`In particular $|e+u|\ge cS$. The support at $e+u$ has defect`],[r`and the other price varies`,r`and the remaining term $f_1$ varies`],[r`By Theorem 9.1 and the preceding comparison,`,r`Expand $\mu(v-w)$ at $v$ by Theorem 9.1. As $|w|/|v|\le\sqrt2/A$, the local tests and the preceding comparison give`],[r`off $\mu(w)+o(S)$`,r`from the original cost $\mu(w)+o(S)$`],[r`The final conditioning in Proposition 11.2 still works, even for an edge used twice. This keeps its lower probability independent of $m$ above the cutoff.`,r`As in Proposition 11.2, require all fresh weights there and on the two connectors to be at most $\tau_*+\eta_S$ with $C_D S^2\eta_S\le1$. This costs at most one unit in total even if a connector repeats a middle edge. Its probability is bounded below independently of $m$ above the cutoff.`]])
await rev("positive",[["Planar v2, lines","Page 57, lines"],[r`c\sqrt{k}\, Q_s
\le`,r`\begin{aligned}
c\sqrt{k}\, Q_s &\le`],[r`\le k\mathbb E[X_s]+`,r`\\
&\le k\mathbb E[X_s]+`],[r`Q_s .
$$`,r`Q_s.
\end{aligned}
$$`]])
await rev("curv",[["Planar v2, lines","Page 78, lines"],["centres","centers"],["centre","center"],[r`as in the paper. Since`,r`with $b_0=\min(1/4,\chi/4)$ as in the paper. Since`]])
await rev("twice",[[r`Take lengths $l\le l'\le3l$ and their physical slopes $a,b$. Let $\bar a$ be the weighted average.`,r`Take lengths $l\le l'\le3l$ and their physical slopes $a,a'$. Let $\bar a$ be the weighted average.`],[r`+l'g(b)`,r`+l'g(a')`],[r`where $b$ in the paper denotes the dyadic size with`,r`where the dyadic size $b$ satisfies`],["The following checks suffice.","There are three points to check."]])
await rev("boxes",[["costs motion at least","requires transverse motion of at least"],["height $T$", "saving threshold $T$"],["even if a sampled weight happens to stay equal.", "even when conditioning leaves their weights unchanged."],[r`In one tube use cost units $Q_s$, writing $u_j=U_j/Q_s$.`,r`For one tube let $u_j=U_j/Q_s$ be the minimum cost to anchor $j$ in units of $Q_s$, with the walk confined to that tube.`],["Completing to anchor $h$ bounds the cost up to the visit below by $u_h-P$.","The walk up to this visit costs at least $u_h-P$, since it can be completed to anchor $h$ for at most $P$."]])
await rev("greedy",[["The maximum dominates the average over $R_j$, so",r`Average over $R_j$. The maximum is at least $\alpha\mathfrak m(\Pi_{j-1}\ell_j\mathbf 1_{\mathcal U})$. Since the contribution removed at the chosen radius is at least this large,`],[r`The list is fixed before sampling.`,r`The list is fixed before sampling and $2^{-B}\le h$, as required by Lemma 31.3.`]])
store('simassembled',await eval(load('simasm'))());await eval(load('sim'))('python3 validate.py working.md; sed -n "90,99p" working.md');await eval(load('tmstatus'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:









Traceback (most recent call last):
  File "/home/scott/FPP-exponents/endpoint/checks/book/audit/simplify-v2/validate.py", line 35, in <module>
    assert s.count('$')==actual,(actual,s.count('$'))
           ^^^^^^^^^^^^^^^^^^^^
AssertionError: (658, 661)
[Page 57, lines 2481–2492](archive/20261213T142141Z/planar.tex#L2481-L2492). Keep the moment estimates and the variance lower bound. The remaining mean bound follows directly from them.

Concatenate $k$ greedy crossings as in Lemma 18.2. Their total reduced cost $H$ is a sum of independent copies of $X_s$ and $H\ge X_{ks}$. For $S=H-k\mathbb E[X_s]$, independence gives $\mathbb E[S^2]\ge ck Q_s^2$ and $\mathbb E[S^4]\le C k^2 Q_s^4$. Thus

$$
\begin{aligned}
c\sqrt{k}\, Q_s &\le \frac{(\mathbb E[S^2])^{3/2}}{2(\mathbb E[S^4])^{1/2}}
\le \tfrac12\mathbb E[|S|]=\mathbb E[S_-]
\\
&\le k\mathbb E[X_s]+\mathbb E[(X_{ks})_-]

neon.exit
2176 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:33:23</summary>

````text
<current_time_reminder>It is 2026-12-13 16:33:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:33:28*

````text
exec
await eval(load('sim'))("python3 - <<'PY'\nfrom pathlib import Path\nfor p in Path('.').glob('*.md'):\n if p.name.startswith(('fable','neon')):continue\n for i,l in enumerate(p.read_text().splitlines()):\n  if l.count('$')%2: print(p,i+1,l[:300])\nPY\ncat positive.md; wc -l *.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

positive.md 16 $
energy.md 43 $
energy.md 45 $
working.md 103 $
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
$

Here we used Hölder's inequality and $\mathbb E[S]=0$, then nonnegativity in (18.5), the negative-part moment bound at length $ks$ and (18.8). Since $\beta_+<1/2$, one sufficiently large fixed $k$ gives the claim, uniformly in $s$ and the slope. The last paragraph of the proposition is unchanged.
   35 boxes.md
    9 common.md
   29 curv.md
   47 energy.md
    2 fable.md
   20 finite.md
   38 greedy.md
   20 join.md
   26 lag.md
  279 neon-simplifications.md
    2 neon.md
   18 positive.md
   32 switch.md
   13 translate.md
   18 twice.md
  264 working.md
  852 total

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:33:28</summary>

````text
<current_time_reminder>It is 2026-12-13 16:33:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:33:34*

````text
exec
store("simrev",load("simrev").replace('replaceAll(a,b)','replaceAll(a,()=>b)'))
for(let f of ['energy','positive'])await eval(load("simrev"))(f,[['\n$\n','\n$$\n']])
store("lagenergy",await eval(load("br"))('audit/simplify-v2/energy.md'));store("simassembled",await eval(load("simasm"))());await eval(load('sim'))('python3 validate.py working.md; python3 validate.py energy.md; wc -w working.md; ls -l fable.err fable.jsonl');await eval(load('tmstatus'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:




11 headings, 31 links, 24 identical cross-version source ranges, 308 expressions
All expressions passed TeX in draft mode.
1 headings, 1 links, 1 identical cross-version source ranges, 47 expressions
All expressions passed TeX in draft mode.
3007 working.md
-rw-r-----+ 1 scott scott       0 Dec 13 15:49 fable.err
-rw-r-----+ 1 scott scott 2158837 Dec 13 16:33 fable.jsonl

neon.exit
2176 fable.jsonl
planar-v2-fable %5409 remaining-after-exit=off pane-dead=0

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:33:35</summary>

````text
<current_time_reminder>It is 2026-12-13 16:33:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:33:38*

````text
exec
await eval(load('covsimp'))();await eval(load("sim"))("stat -c '%s %y' fable.jsonl; date -u;grep -n '^(#\\|\\$\\$)' energy.md|head -14")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

fable claude-fable-5-2
2176 events; 5635 lines matching response 25 tools; last [('Read', 5211, 215), ('Read', 5426, 210)]   errors []
first missing []
exit: running
neon gemini-4-neon-xhigh
1988 events; 5635 lines in successful read requests 13 tools; last [('read_file', 5351, 5635), ('read_file', 4985, 5010)] (19, 'agent_response', 'DONE')  errors []
first missing []
exit: 0

2158837 2026-12-13 16:33:16.093765519 +0000
Sun Dec 13 16:33:38 UTC 2026

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:33:38</summary>

````text
<current_time_reminder>It is 2026-12-13 16:33:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:33:45*

````text
exec
await eval(load("b"))("ls freeze/v2 |head -20; ls out/pagemap|head -13; sed -n '1,18p' audit/simplify-v2/lag.md;rg -n 'B=M|MhQ|\\bM\\+' audit/simplify-v2/lag.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

SHA256SUMS
layout
planar.aux
planar.json
planar.log
planar.pdf
planar.tex
planar.toc
src
tfinal.txt
GUIDE.md
PLANAR.md
log.synctex
planar.aux
planar.log
planar.pdf
planar.synctex.gz
planar.tex
planar.toc
## Integrate out the lag in Proposition 8.3

[Pages 26–27, lines 1145–1201](archive/20261213T142141Z/planar.tex#L1145-L1201). Keep the first offer fixed. Only the interval of lags on which it wins will matter.

At a point of almost sure differentiability take the scaled endpoints $X,Y$ of a fixed tie-broken minimizer for $U_N(a,b)$. Put $D_N=\varphi_1'(X-a)+\varphi_2'(Y-b)$. Jointly with the cost function, $D_N$ converges in law to $P_1+P_2$. Indeed, testing the same endpoints at $(a+s,b+t')$ bounds the increment above by

$$
-s\varphi_1'(X-a)-t'\varphi_2'(Y-b)+C(s^2+(t')^2).
$$

Pass to any joint subsequential limit of the function and the bounded derivatives, testing rational increments. Differentiability identifies both derivatives.

For fixed $h>0$ compare centers $(a,b)$ and $(a+h,b)$. In physical units the offers are $p_v i+Q\varphi_1(i/w'-a)$ and $p_v i+Q\varphi_1(i/w'-a-h)$ before adding the lag. Strict convexity and (8.9) allow Proposition 3.6. Write $B=M_0+1$. The physical difference of minima before the lag is bounded by $M_0hQ$, even after restricting both sets of starts to $[-L,L]$. Thus on $[-BhQ,BhQ]$ the length of the winning interval for the first offer, after removing the restriction, is exactly

$$
hQ\left(B+\frac{U_N(a+h,b)-U_N(a,b)}h\right).
$$

13:For fixed $h>0$ compare centers $(a,b)$ and $(a+h,b)$. In physical units the offers are $p_v i+Q\varphi_1(i/w'-a)$ and $p_v i+Q\varphi_1(i/w'-a-h)$ before adding the lag. Strict convexity and (8.9) allow Proposition 3.6. Write $B=M_0+1$. The physical difference of minima before the lag is bounded by $M_0hQ$, even after restricting both sets of starts to $[-L,L]$. Thus on $[-BhQ,BhQ]$ the length of the winning interval for the first offer, after removing the restriction, is exactly

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:33:45</summary>

````text
<current_time_reminder>It is 2026-12-13 16:33:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:33:56*

````text
exec
let py=load("checkPmap2").split("cnt=Counter")[0].split("s=Path('PLANAR.md')")[1].split("\n").slice(2).join("\n").replace('assert p.read_bytes()==cur.with_suffix(\'.pdf\').read_bytes()','').replace('assert p.with_suffix(\'.tex\').read_bytes()==cur.read_bytes()','')
store('simpage',`from pathlib import Path\nfrom collections import defaultdict, Counter\nimport re, gzip\n${py}\nfor line in Path('working.md').read_text().splitlines():\n l=re.search(r'^\\[(Page[^,]*), lines ([0-9–]+)\\]',line)\n if l:\n   idx=pages(l[2]); sheets=sorted(set.union(*(inks[j if j<=4955 else j-4] for j in idx)));print(l[2],l[1],sheets)\n`)
await eval(load("simpwrite"))('pageref.py',load('simpage'));await eval(load('sim'))('python3 pageref.py');await eval(load('tmstatus'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


1145–1201 Pages 26–27 [26, 27]
1482–1566 Pages 34–36 [34, 35, 36]
2084–2098 Page 48 [48]
2481–2492 Page 57 [57]
3000–3008 Page 69 [69]
3295–3324 Pages 75–76 [75, 76]
3394–3432 Page 78 [78]
4739–4955 Pages 109–113 [109, 110, 111, 112, 113]
5521–5569 Pages 127–128 [126, 127, 128]

fable.exit
neon.exit
2179 fable.jsonl

fable result success
fable-simplifications.md 1750 bc442f81e2860b8e68360befe8a5e04075e0c803c228062af979ff72a603d0e3
# Simplification search for "Fluctuations and curvature in planar FPP" (Planar v2)

**Verdict.** I found no sound replacement for any whole section block: every large shortcut I tested fails at a specific point, listed i
Closed fable

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:33:56</summary>

````text
<current_time_reminder>It is 2026-12-13 16:33:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:34:05*

````text
exec
store("verifyreview",`set -eu
for a in fable neon; do
  test -s "$a-simplifications.md"
  printf '%s started %s ended %s exit %s\\n' "$a" "$(cat "$a.start")" "$(cat "$a.end")" "$(cat "$a.exit")"
  test "$(cat "$a.exit")" = 0
  if tmux has-session -t "=planar-v2-$a" 2>/dev/null;then exit 2; else echo "planar-v2-$a closed";fi
  (cd "$a"; sha256sum --quiet -c ../../../freeze/v2/SHA256SUMS)
  sha256sum "$a-simplifications.md"
done
tmux list-panes -a -F '#{session_name} #{pane_id} #{pane_current_path} #{pane_current_command} #{pane_dead}'|grep -E 'planar-v2|FPP-exponents|/simplify-v2|%5409 |%5410 ' || true
python3 - <<'PY'
import os,pathlib
d=str(pathlib.Path.cwd())+'/'
left=[]
for p in pathlib.Path('/proc').glob('[0-9]*/cwd'):
 try:q=os.readlink(p)
 except OSError:continue
 if q.startswith(d):left.append((str(p),q))
print("Processes left in either reviewer directory",left)
PY`)
await eval(load('sim'))(load("verifyreview"));await eval(load('covsimp'))();await eval(load('sim'))('cat fable-simplifications.md',4200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

fable started 2026-12-13T15:49:14Z ended 2026-12-13T16:33:54Z exit 0
planar-v2-fable closed
bc442f81e2860b8e68360befe8a5e04075e0c803c228062af979ff72a603d0e3  fable-simplifications.md
neon started 2026-12-13T15:49:14Z ended 2026-12-13T16:15:57Z exit 0
planar-v2-neon closed
b27ec003dd511ec2a775fa6443a2f38d5dce36db1b6d15b3222e4c07bc50f305  neon-simplifications.md
Processes left in either reviewer directory []

fable claude-fable-5-2
2179 events; 5635 lines matching response 25 tools; last [('Read', 5211, 215), ('Read', 5426, 210)]  success errors []
first missing []
exit: 0
neon gemini-4-neon-xhigh
1988 events; 5635 lines in successful read requests 13 tools; last [('read_file', 5351, 5635), ('read_file', 4985, 5010)] (19, 'agent_response', 'DONE')  errors []
first missing []
exit: 0

# Simplification search for "Fluctuations and curvature in planar FPP" (Planar v2)

**Verdict.** I found no sound replacement for any whole section block: every large shortcut I tested fails at a specific point, listed in section D. What survives is one medium-size ready replacement (in §8.3), three small ready economies, and one optional reorganisation. I found no mathematical error in the manuscript, at the depth of a single careful read with spot-checks of exponents.

## A. Ready replacements, ranked

### A1. Finite-n form of the balance step in Proposition `u:det` (lines 1145–1210)

**(i) Target.** This replaces three things:
- the Rademacher/Fubini differentiability of the random limit (1145–1148);
- the joint weak limits `u:grad` and `u:wins`, including the argument that P(P₁=υ)=0 (1161–1174);
- the "absolutely continuous on lines" passage to `u:inv` (1202–1207).

The lag construction `u:two`, the one-step comparison, the truncation in L, the estimate `u:avg`, the reversal and the Monge/convexity paragraph (1212) are all kept.

**(ii) Statement.** Fix n and work in the setting of lines 1086–1113. Let M₀ ≥ ‖φᵢ′‖∞ and M₂ ≥ ‖φᵢ″‖∞. Let (X*,Y*)(a,b) be the tie-rule minimiser of `u:penmin`, and put γ = (γ₁,γ₂) = (−φ₁′(X*−a), −φ₂′(Y*−b)). Then for every unit square S of centres and 0<ξ≤1:

- ∬_S E[(γ₁+γ₂)²] da db ≤ C(ξ + 1/w′ + w′/(ξQ²)).
- ∬_S E|U_N(a+s,b+s) − U_N(a,b)| da db ≤ s·sup_{S′}(∬_{S′} E[(γ₁+γ₂)²])^{1/2} for s ≥ 0.

**Proof.**
1. *Semiconcavity.* Testing (X*,Y*) at other centres and Taylor-expanding the penalties gives U(a+σ,b+τ) ≤ U(a,b) + σγ₁ + τγ₂ + ½M₂(σ²+τ²). So γ = ∇U wherever the M₀-Lipschitz function U is differentiable, which is almost everywhere for each realisation.
2. *The win indicator is exact.* The two-offer minimum in `u:two` equals min(U(a−ξ,b), U(a+ξ,b)+2ξυ). So the first offer wins strictly iff D < υ, where D = [U(a−ξ,b) − U(a+ξ,b)]/(2ξ) ∈ [−M₀,M₀]. On that event every minimising route is a minimiser for centres (a−ξ,b), and Proposition `c:shift` allows "any minimising path". Ties are null in υ. Integrating υ over [−M₀−1, M₀+1], the left side of `u:avg` is exactly |E[(M₀+1−D)(γ₁+γ₂)(a−ξ,b)]|.
… [8622 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:34:05</summary>

````text
<current_time_reminder>It is 2026-12-13 16:34:05 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 16:34:10 UTC

Both reports are saved. I verified that `planar-v2-fable` and `planar-v2-neon` are closed and that no processes remain in either reviewer directory. I left the other tmux sessions alone.

Both reviewers independently found a way to simplify §8. Neither reported a mathematical error. Fable flagged §§27–30 as a consistency read, so this pass gives narrower assurance there. I’ll finish checking the proposed replacements against the text.

*Tool call — 2026-12-13 16:34:13*

````text
exec
await eval(load('vs'))('1870,1896p;1924,1939p;2390,2440p;2499,2512p;2524,2538p;2776,2827p;4096,4127p',4800);await eval(load('b'))('rg -n "d:allwalk|z:count|k:variation|w:low\\}|w:cells|u:power|k:pairs|g:strip\\}|s:strip\\}|e:sampler|e:trial|f:rough" freeze/v2/planar.tex | cut -c1-127',1750)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  1870	 c n^{1/6}\le R(n,t)\le \Rbar(n,t)\le C n^{1/2-\xi}\,,
  1871	 \qquad \xi=\frac1{4P-2}\,,\quad |t|\le1\,.
  1872	\end{equation}
  1873	The lower bound uses only~\eqref{u:smoothness} with~$\epsilon=1/4$. The upper bound uses~\eqref{f:power}. Both extend to bounded slopes by~\eqref{u:change} and symmetry. By strict convexity, on each such interval~$|g'|\le\mv-\kappa$ for some~$\kappa>0$. Thus~\eqref{s:stripbd} is available throughout the interval.
  1874	
  1875	\section{Fluctuations at the scale of a single second difference}\label{w:intrinsic}
  1876	
  1877	The bound in Theorem~\ref{u:upper} uses an entire interval of lengths. We now show that the length at which the cost is measured suffices, and obtain a matching lower bound. We keep~$\rho=1/10$ and~$|t|\le1$.
  1878	
  1879	\begin{theorem}\label{w:natural}
  1880	Under~\eqref{U}, uniformly for~$n\ge1$,
  1881	\begin{equation}\label{w:eqv}
  1882	 \Var[T_{n,t}]\asymp R(n,t)^2\asymp\Rbar(n,t)^2\,.
  1883	\end{equation}
  1884	For some~$\eta>0$ and all sufficiently large~$n$,
  1885	\begin{equation}\label{w:neg}
  1886	 \PP\big(T_{n,t}<ng(t)-\eta R(n,t)\big)\ge\eta\,.
  1887	\end{equation}
  1888	For all real~$s\ge r\ge1$,
  1889	\begin{equation}\label{w:growth}
  1890	 c(s/r)^\rho\le R(s,t)/R(r,t)\le\sqrt{s/r}\,,\qquad R(s,t)\ge c s^{1/4}\,.
  1891	\end{equation}
  1892	The norm on the unit circle is of class~$C^{1,1/2}$.
  1893	\end{theorem}
  1894	
  1895	We prove the theorem in Section~\ref{q:natural}. In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. Indeed, to recover the second difference from the variance, put~$s=u/\dd_t(u)^2$. Then~$R(s,t)=u/\dd_t(u)$ and~\eqref{w:growth} allows us to round~$s$.
  1896	
  1924	
  1925	Use~$(r,x)$ for~$(nr,tnr+w x)$. Through Section~\ref{q:natural}, reduce costs by subtracting~$\widetilde\ell$ on the displacement and dividing by~$Q$. The reduced norm is~$r f(x/r)$ for~$r>0$, with~$f$ as in~\eqref{u:coerc}. Thus
  1926	\begin{equation}\label{w:f}
  1927	 |f(v)|\le |v|\quad(|v|\le1)\,,\qquad
  1928	 f(v)\ge |v|\quad(|v|\ge1)\,,\qquad r f(x/r)\ge|x|-2r\,.
  1929	\end{equation}
  1930	Write~$\COST^n_h(x,y)$ for the reduced cost in a strip of length~$N=\nearest{hn}$ from transverse position~$x$ on the first face to~$y$ on the last. The heights are~$wx$ and~$tN+wy$, required to be integers. Other arguments are assigned value~$+\infty$.
  1931	
  1932	At fixed~$h>0$, bounded changes of~$N$ or of rounded physical heights change costs on bounded transverse windows by~$o_\PP(1)$ uniformly, by~\eqref{s:stripbd}, free comparison and~\eqref{b:pres} for polynomially many short connections. Consecutive strips use one line of slope~$t$ for centering and independent fields. Comparing laws by integer translation leaves a common phase shift of~$O(1/w)$.
  1933	
  1934	\subsection{Estimates on cells}\label{w:cell}
  1935	
  1936	By~\eqref{u:tail},~\eqref{u:timeB} and~\eqref{
… [18444 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:34:13</summary>

````text
<current_time_reminder>It is 2026-12-13 16:34:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:34:37</summary>

**Refining arbitrary-cut proof**

**Refining drawdown stopping**

**Refining cutwise stopping**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:34:48</summary>

**Bounding marked path segments**

</details>

*Tool call — 2026-12-13 16:34:50*

````text
exec
await eval(load('vs'))('2668,2777p;314,329p;1940,1956p',3700);await eval(load("b"))("grep -E 'newlabel\\{(d:allwalk|w:regime|w:caps|w:cells|w:low|w:f|w:sec|w:pair|d:amp|k:variation|k:prod|d:price|k:var|w:loc|q:typ|z:chain|d:tangent|d:units)\\}' freeze/v2/planar.aux")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

   314	 \mu^+(v)-\mu(v)\ge c|v|\,,\qquad \mu(v)-\Tmin |v|_1\ge c|v|\,.
   315	\end{equation}
   316	Any walk~$\pi$ from~$x$ to~$y$ has at least~$T^+(x,y)-T(\pi)$ heavy traversals.
   317	\end{lemma}
   318	
   319	\begin{proof}
   320	The assertion about a walk follows by testing it in the increased weights. For the norm comparison apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\cite[Definition~1.2]{J} with normals~$\pm e_1$. With probability at least~$1-C\exp(-c|z|)$ every new geodesic to~$z$ uses at least~$c|z|$ such bonds. Testing it in the old field gives the first comparison on passing to the limit. The second follows since an old geodesic pays at least~$\Tmin |z|_1+(v_*-\Tmin)(T^+(0,z)-T(0,z))$.
   321	\end{proof}
   322	
   323	\subsection{Product inequalities}\label{b:product}
   324	
   325	We use positive association for monotone events of the same kind and the van den Berg--Kesten inequality~\cite{BK}. In particular the probability of realizing upper cost bounds on edge-disjoint walks is at most the product of the individual probabilities, for deterministic classes of walks and bounds. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.
   326	
   327	\subsection{Strips}\label{b:strips}
   328	
   329	Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
  1940	\end{equation}
  1941	outside probability~$\exp(-v)$, $v\ge1$. Indeed~$\sqrt{w|x|}\le Q\sqrt{|x|}$ and bounded rounding contributes at most~$C v^2/Q$.
  1942	
  1943	\begin{lemma}\label{w:caps}
  1944	From an anchor to a square of side~$\theta a$ centered directly ahead of it at time~$a$, $0<a\le1$, the free reduced costs to all lattice vertices of that square are at most
  1945	\begin{equation}\label{w:cap}
  1946	 C a^\rho v^2
  1947	\end{equation}
  1948	outside probability~$C\exp(-v)$ for~$v\ge1$ and~$n$ sufficiently large depending on~$a$. Here~$\theta>0$ is fixed and small. This holds also in reverse, and for endpoints on opposite strip faces at distance~$\nearest{an}$ it holds for strip costs up to a further event of probability tending to zero.
  1949	\end{lemma}
  1950	
  1951	\begin{proof}
  1952	Use Lemma~\ref{u:connect} with~\eqref{w:pair}, absorbing rounding by~$Q\ge c n^\rho$, then~\eqref{s:stripbd}.
  1953	\end{proof}
  1954	
  1955	\begin{lemma}\label{w:cells}
  1956	Fix~$h>0$. For any~$i,j\in\Z$, for all endpoints with~$x\in[i,i+1]$, $y\in
… [10429 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:34:50</summary>

````text
<current_time_reminder>It is 2026-12-13 16:34:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:35:14</summary>

**Deriving multi-path variation bound**

**Verifying ordered-path counts**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:35:28</summary>

**Correcting cap extension**

**Counting ordered arrays**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:35:35</summary>

**Refining the positivity argument**

</details>

#### Astra — 2026-12-13 16:35:37 UTC

Fable suggested combining the estimates for walks in §§14, 16, 18 and 20. I found a way to do that by restarting the §18 stopping rule at each marked visit. The same count then controls transverse motion and negative cost across all the pieces, even for several disjoint paths. I’m checking the probability bound for that last case, since it could also shorten the proof of Theorem 20.1.

<details><summary>Reasoning summary — 2026-12-13 16:35:58</summary>

**Simplifying path construction**

**Removing the eta term**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:36:06</summary>

**Checking cell coding bounds.**

</details>

*Tool call — 2026-12-13 16:36:52*

````text
exec
store("simstop",String.raw`## Stop also at marked visits in Sections 14–20

The stopping argument in [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2391-L2439) works before the doubling theorem. Restarting at marked visits gives the variation estimate at the same time. This replaces the counting argument of Lemma 16.1 in both its uses and removes the large-variation case from Theorem 20.1.

### A bound for several paths

Work first in the [secant coordinates of Section 14](archive/20261213T142141Z/planar.tex#L1908-L1953) at large integer length $n$. For a path of displacement $z$ write

$$
r=z_1/n,\qquad x=P(z)/w,\qquad A_*=(T(\pi)-\widetilde\ell(z))/Q.
$$

Prescribe one unit square in these coordinates for each of $p$ starts. With probability at least $1-C\exp(-cv)$ for $v\ge1$, the following holds for every family of $p$ nonempty, simple, pairwise edge-disjoint paths from the respective squares. Divide each path anywhere at marked vertices into nonempty segments. Let $k$ count all segments, and let $A,r$ denote the sums of $A_*,r$ over the whole paths. Then

$$
A\ge c\sum_{\text{segments }I}\big(|x(I)|+(-A_*(I))_+\big)-C_0 r-C(v+k).
$$

The single coefficient of the signed $r$ is positive. The constants are independent of $p$, the squares and the marks. At the later use in Section 18 the same bound holds in the tangent coordinates with $w=W_n$, $Q=Q_n$ and $\ell_t$.

### Proof

Fix $D$ large and $a=D^{4/5}$. Tile the scaled plane by squares of small fixed side. From any one tile, except with probability $C\exp(-c D^\omega)$, segments with $|r|\le1$, $|x|\le D+1$ cost at least $-a/2$ in reduced units and at least $20a$ if $|x|\ge D$ or $r=-1$.

Indeed, cover the possible ends by $O(D)$ tiles. Use Lemma 14.3 to extend both ends by **one** time unit, so anchor displacements are $(r+2+O(\theta),x+O(\theta))$ for small tile size $\theta$. Their time lies in $[1/2,4]$. The secant norm is at least $|x|-C$ by (14.8). Formula (14.9) and the two connections with tail parameter $D^{1/10}$ cost an error at most $C D^{1/5}(1+\sqrt D)=o(a)$. At $r=-1$, nonnegative weights give the lower bound $(ng(t)-C(D+1)w)/Q\to\infty$ at fixed $D$. This proves the test. For the later tangent version the change on each connection is bounded by (14.7), and the tangent norm is nonnegative with lower bound $cD^{\alpha_-}$ at the large transverse exits by (18.6)–(18.7). Only this later application uses doubling.

On each path stop on reaching $|r|=1$, $|x|\ge D$, $A_*\le-a$, **or the next mark**, always measuring from the last stop. Include the endpoint as a mark. A step decreases $A_*$ by at most $C/Q$, so every stopped piece costs at least $-2a$ and has $|x|\le D+1$. Call it bad if it costs at most $-a$, or exits transversely or at $r=-1$ for less than $10a$.

Write $j$ for the number of stopped pieces over all paths, $b$ for the number of bad ones and $l$ for the number of good transverse or backward exits. All remaining pieces advance by one except for at most $k$ endings at marks. Hence

$$
j\le r+2l+2b+2k,\qquad
A\ge 12al-2aj\ge4aj-6ar-12a(b+k).
$$

For fixed $j$, cutting the ordered list into $p$ paths gives at most $2^j$ compositions. There are boundedly many first tiles for each path, at most $CD$ possible next tiles per step and at most $2^j$ bad index sets. In each specified bad tile require only existence of the corresponding cheap piece with the indicated displacement bounds. Drop the stopping rule and any conditions on earlier costs. These decreasing events have edge-disjoint witnesses, even if a tile occurs repeatedly. By [Section 2.2](archive/20261213T142141Z/planar.tex#L323-L325) the probability of some list with $b>(j+v)/100$ is bounded by

$$
\sum_{j\ge p}(CD)^j\big(C\exp(-c D^\omega)\big)^{(j+v)/100}
\le C'\exp(-c'v).
$$

Choose $D$ once and then $n$ sufficiently large. The resulting lower bound is $A\ge3aj-6ar-Ca(v+k)$. Every marked segment is a union of stopped pieces. The sum in the claim is at most $(D+1+2a)j$, proving the estimate. In particular no count of possible locations for the marks is needed.

### Applications

* **[Lemma 14.4](archive/20261213T142141Z/planar.tex#L1955-L1977) and [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2395-L2402).** For one segment erase loops first, retaining the displacement. This gives (14.11) with exponential tails for bounded time, and (18.9) in the tangent case, keeping the original treatment of nonintegral and bounded lengths. Reverse and rotate for a prescribed final square. For a subgraph take the actual shortfall there.
* **[Proposition 16.2](archive/20261213T142141Z/planar.tex#L2132-L2149).** Mark the first hits of consecutive faces on the discrete geodesic. With $v=k$, $r=k$ and $A\le C\sqrt k$, the sum of absolute transverse increments is at most $C'k$ except with probability $C\exp(-ck)$ on this cost event. Impose this closed bound before passing to the epigraph limit. Rounding heights down then adds at most $k$ to the variation. This replaces the application of [Lemma 16.1](archive/20261213T142141Z/planar.tex#L2106-L2121) to the limit copies.
* **[Lemma 17.1](archive/20261213T142141Z/planar.tex#L2232-L2250).** Keep (17.4). Apply the same estimate to the free geodesic in the units at $N=Ln$ with $v=k$. The cost bound $C\sqrt k$ yields total variation plus total negative cost at most $C'k$. The constants are uniform in $L$ by (17.3) and (14.5). This gives (17.5) by counting, without a comparison to independent strip errors.
* **[Lemma 20.6](archive/20261213T142141Z/planar.tex#L2791-L2821).** Use the tangent estimate at $l=\lfloor s/m\rfloor$, marking the $m$ pieces. Take $v=m$. The time is at most $2m$ and the cost at most $C m^{3/4}$ in these units. There are at most $C m^{5/4}$ initial cells by (14.3), absorbed in the exponential bound. Rounding adds at most $m$. For a bounded set of smaller integral $l$ one can instead work at $l_0$ with bounded scale ratios.
* **[Theorem 20.1](archive/20261213T142141Z/planar.tex#L2714-L27
… [1173 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


4 headings, 11 links, 11 identical cross-version source ranges, 103 expressions
All expressions passed TeX in draft mode.
1003 stopping.md
\newlabel{u:power}{{6.4}{20}{}{proposition.122}{}}
\newlabel{s:strip}{{10.1}{31}{}{proposition.195}{}}
\newlabel{w:bounds}{{14.7}{43}{Coordinates and centering}{equation.275}{}}
\newlabel{g:strip}{{19.1}{58}{}{proposition.354}{}}
\newlabel{k:crowd}{{20.1}{61}{}{proposition.373}{}}
\newlabel{k:positive}{{20.2}{62}{}{proposition.375}{}}
\newlabel{k:dual}{{20.3}{63}{}{proposition.380}{}}
\newlabel{k:pairs}{{20.5}{64}{}{proposition.383}{}}
\newlabel{k:variation}{{20.6}{64}{}{proposition.386}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:36:52</summary>

````text
<current_time_reminder>It is 2026-12-13 16:36:52 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:37:12</summary>

**Auditing the new lemma**

**Checking the variation bound**

</details>

#### Astra — 2026-12-13 16:37:23 UTC

The disjoint-path count works. The bad pieces have edge-disjoint witnesses, and the number of ways to divide a list of \(j\) pieces among the paths is at most \(2^j\). This removes the separate large-variation case in Theorem 20.1. In §16, the same bound controls the positions and costs before passage to the limit. I’ll put the proof in the research notes on `main` and leave both frozen manuscripts unchanged.

<details><summary>Reasoning summary — 2026-12-13 16:37:45</summary>

**Refining multiple-path simplification**

**Verifying endpoint proof**

</details>

<details><summary>Reasoning summary — 2026-12-13 16:37:51</summary>

**Estimating long-excursion costs**

</details>

*Tool call — 2026-12-13 16:37:53*

````text
exec
await eval(load('b'))('rg -n "(u:power|a:main|a:small\\}|a:diam|k:pairs|k:product|k:pos\\}|k:variation|d:price|s:stripbd|w:low\\}|z:count\\}|q:many\\}|x:moment|u:avg|e:sampler)" freeze/v2/planar.tex |cut -c1-144',2050)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

867:\begin{corollary}\label{u:power}
1189:\begin{equation}\label{u:avg}
1353:\begin{equation}\label{s:stripbd}
1612:By rotation these have the law of~$F_{n,q}(-y)$ as processes in~$y$. For~$q=p-\lambda/2$, with probability tending to one every optimizing 
1633:by Proposition~\ref{b:ordinary},~\eqref{s:stripbd} and the prescribed path second moment. Where~$|g'(y/n)|\le\mv-3\kappa/2$ the adjacent di
1710:Indeed~$(a-i)/n$ is a convex combination of~$t_\pm$ with coefficients in~$[1/4,3/4]$. Join successive chords of those slopes with the corre
1873:The lower bound uses only~\eqref{u:smoothness} with~$\epsilon=1/4$. The upper bound uses~\eqref{f:power}. Both extend to bounded slopes by~
1932:At fixed~$h>0$, bounded changes of~$N$ or of rounded physical heights change costs on bounded transverse windows by~$o_\PP(1)$ uniformly, b
1952:Use Lemma~\ref{u:connect} with~\eqref{w:pair}, absorbing rounding by~$Q\ge c n^\rho$, then~\eqref{s:stripbd}.
1957:\begin{equation}\label{w:low}
1995:Omitting infinity, the limit is upward closed in cost. It defines a lower semicontinuous extended cost~$\COST_h$ with finite lower bounds o
2022:over the recorded pairs. For large integer~$h$ and displacements~$\pm h$ the reduced norm is~$h$. By~\eqref{w:pair} and~\eqref{s:stripbd} t
2046:by~\eqref{w:low}. Summing tails bounds~$\sup_{i_1}(Z_{i_1}-|i_1|)$ in every fixed moment. A central test pair gives the same control above 
2106:\begin{lemma}\label{z:count}
2139:Indeed cut a central free geodesic at length~$kn$ on its first visits to intermediate faces. By~\eqref{w:pair} its reduced cost is at most~
2141:By~\eqref{w:low} for the limiting costs, with probability tending to one as~$k\to\infty$ every such sequence satisfies
2145:Indeed the total~$q_0$ term vanishes, and one applies Lemma~\ref{z:count} with~$\epsilon<c_1/2$ for the coefficient in~\eqref{w:low}. The n
2190:Conversely any candidate below~$-rQ$ must with high probability have terminal position in a fixed bounded scaled window. Indeed~\eqref{w:lo
2212:By Proposition~\ref{w:cheap} take a subsequence and fixed~$h,\eta>0$ giving~\eqref{w:cheapbd}. By~\eqref{s:stripbd} and Corollary~\ref{w:lo
2237: T_j-\widetilde\ell^{(L)}(v_j)\ge-C_1 Q^{(L)}\quad\text{for at least }k/2\text{ indices }j\,.\label{q:many}
2245:In units~$Q^{(L)}$ with centering~$\widetilde\ell^{(L)}$, total cost is at most~$C\sqrt k$ with probability at least~$0.95$ by~\eqref{u:tai
2249:with errors~$Z_j$ measurable in the respective independent strips. Summing and applying Lemma~\ref{z:count} with~$\epsilon<c_1/2$ bounds th
2263:At each end cover the outer interval by~$O(1+L^{2\rho})$ cells of small fixed width. Connect each to the point one time unit inside at its 
2279:If an old step in~\eqref{q:many} starts in the specified cell, the cost decreases by at least~$2Q^{(L)}$ using~\eqref{q:verylow} between it
2346:The minimizing height has all moments by~\eqref{b:tail},~\eqref{b:pres} and~$\mv-|p|\ge\kappa$.
… [2874 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:37:53</summary>

````text
<current_time_reminder>It is 2026-12-13 16:37:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:38:01*

````text
exec
await eval(load('b'))('for p in 126 127 128;do echo "Page $p";pdftotext -layout -f "$p" -l "$p" freeze/v2/planar.pdf - |grep -E "Counting before|Selecting a list|Lemma 31.7|Cancellation|31.5. |31.16|first success|count|list";done; sed -n \'3034,3048p\' freeze/v2/planar.tex; sed -n \'1,10p\' audit/simplify-v2/energy.md')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Page 126
Proposition 31.5. With the choices just made there is a set U of sample and site pairs such
Page 127
31.5    Counting before the first success
Fix a list r1 > · · · > rJ from D with consecutive ratios at least 2B . Since 2−B ≤ h, Lemma 31.3
applies with first success index j∗ . Put aj = i<j 1Lri , so aj∗ counts available changes strictly
before the first success.
Lemma 31.7. There exists ϱ > 1 such that uniformly over the list
Indeed all earlier failures persist and all the earlier indicators counted by aj are unchanged. The
   Each available change increases the count by one. Thus
Page 128
Selecting a list. Partition decreasing D into blocks of 2B radii, discarding the last incomplete
gives, averaging over lists,
On {j∗ = J + 1, aJ+1 ≥ J/2} we have aj∗ ≥ J/2. Apply Lemma 31.7 for each list. We obtain
                                       E∗ m(j∗ = J + 1) ≤ Cn−c4                            (31.16)
31.6    Cancellation
Proof of Theorem 22.1. Fix the sampled list. For each pair of sites set Zo,ō = Xo Ȳō − Yo X̄ō .
The left side does not depend on the sampled list. Averaging the right side and applying (31.16)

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
\end{proo
… [665 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:38:02</summary>

````text
<current_time_reminder>It is 2026-12-13 16:38:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:38:17</summary>

**Checking the marked inequality**

</details>

*Tool call — 2026-12-13 16:38:38*

````text
exec
let rev=eval(load('simrev')),r=String.raw
await rev('stopping', [
['The single coefficient of the signed $r$ is positive.','Here $C_0>0$ and the total time $r$ is signed.'],
[r`The secant norm is at least $|x|-C$`,r`The norm after the secant subtraction is at least $|x|-C$`],
[r`For the later tangent version the change on each connection is bounded by (14.7), and the tangent norm is nonnegative with lower bound $cD^{\alpha_-}$ at the large transverse exits by (18.6)–(18.7). Only this later application uses doubling.`,r`For the tangent version used after Section 18.1, the change in each connection cost is bounded by (14.7). Now $ne_t(\pm u_n)/Q_n\ge c$ by (18.6). Convexity at zero gives a reduced norm at least $c|x|$ for $|x|\ge r>0$, and it is nonnegative elsewhere. Only this later application uses doubling.`],
[r`Impose this closed bound before passing to the epigraph limit. Rounding heights down then adds at most $k$ to the variation.`,r`The total negative part is at most $C'k$ as well, so each piece has cost in a fixed compact interval at fixed $k$. Use the strip comparison as at line 2139. The original costs plus $o(1)$ are admissible epigraph heights. Impose the closed variation bound before taking the limit. Rounding heights down then adds at most $k$ to the variation.`],
[r`Lemma 20.2 with $\eta=0$`,r`[Lemma 20.2](archive/20261213T142141Z/planar.tex#L2686-L2705) with $\eta=0$`],
[r`For a bounded set of smaller integral $l$ one can instead work at $l_0$ with bounded scale ratios.`,r`For $l$ below the cutoff $l_0$, work at $l_0$ with bounded scale ratios.`],
[r`Here the number of marked segments is $km$.`,r`Here the number of marked segments is $km$ and the total scaled time is at most $2km$.`],
[r`even if a tile occurs repeatedly.`,r`even if a tile occurs repeatedly.`],
[r`Fix $D$ large and $a=D^{4/5}$.`,r`Fix $D$ large and $a=D^{4/5}$.`],
[r`every such family with total cost at most $kmQ_l$ has $V(h)\le C_\delta km$, including rounding on the mesh $\delta W_l$.`,r`every such family with total reduced cost at most $kmQ_l$ has $V(h)\le C_\delta km$, including rounding on the mesh $\delta W_l$.`],
[r`The probability of total cost at most`,r`The probability of total reduced cost at most`]])
store("smallreuse",r`## Two preliminary results to use throughout

**Comparison with a free path.** Prove the tail bound of [Lemma 19.1](archive/20261213T142141Z/planar.tex#L2526-L2532) directly in [Lemma 10.1](archive/20261213T142141Z/planar.tex#L1351-L1360) under the earlier hypothesis $|g'(t)|\le\mu_\perp-\kappa$. This bounds $|t|$ in terms of $\kappa$ by [Section 10](archive/20261213T142141Z/planar.tex#L1325-L1330).

For $n\ge C_1v$ use the same proof at both ends starting at radius $v$ for large $v$. With $\delta=r^{-1/10}$, summing (10.4) over dyadic $r\ge cv$ costs at most $C\exp(-c v^{3/5})$. The errors of the supporting vectors sum to $O(v^{-1/50})$. A return between the two balls would cost order $n$ between visits to the same ball, against an upper bound $O(v)$. The prescribed end connections cost $O(v)$ except with exponentially small probability by (2.2) over $O(v^2)$ possible vertices. For $n<C_1v$ prescribe the whole path. Thus $D-T$ has a uniform stretched exponential tail. Taking $v=(\log n)^C$ gives the earlier conclusion. Use [strict convexity](archive/20261213T142141Z/planar.tex#L1873) only later to cover all bounded slopes.

**Conditional sampling.** Move [Lemma 26.2](archive/20261213T142141Z/planar.tex#L4102-L4118) to [Section 2.2](archive/20261213T142141Z/planar.tex#L323-L325). Cite it for the [covariance estimate](archive/20261213T142141Z/planar.tex#L2277), the [sparse change](archive/20261213T142141Z/planar.tex#L2919) and the existing uses in Sections 26 and 29. This gives one proof of the coupling for atomic laws, including the measurable sampling map and the density for simultaneous changes.`)
await eval(load('simpwrite'))('early.md',load('smallreuse'));await eval(load('b'))('grep -E "newlabel\\{(b:pres|w:sec|u:inv|s:tests|b:product|x:form|j:mean)\\}" freeze/v2/planar.aux')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



\newlabel{b:pres}{{2.2}{6}{Passage times and crossings}{equation.25}{}}
\newlabel{b:product}{{2.2}{7}{Product inequalities}{subsection.32}{}}
\newlabel{u:inv}{{8.17}{27}{Balance at the two ends}{equation.171}{}}
\newlabel{s:tests}{{10.1}{30}{Local estimates in a strip}{subsection.191}{}}
\newlabel{w:sec}{{14.6}{43}{Coordinates and centering}{equation.274}{}}
\newlabel{j:mean}{{23.7}{75}{The cost at one joining column}{equation.453}{}}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:38:38</summary>

````text
<current_time_reminder>It is 2026-12-13 16:38:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:38:42*

````text
exec
text(load("lagenergy"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## Integrate out the lag in Proposition 8.3

[Pages 26–27, lines 1145–1206](archive/20261213T142141Z/planar.tex#L1145-L1206). Keeping the first offer fixed gives an estimate before taking any limit. Write $F=U_N$ and choose a minimizing pair $X,Y$ by a fixed tie rule. Set

$$
D_1=\varphi_1'(X-a),\qquad D_2=\varphi_2'(Y-b),\qquad D=D_1+D_2.
$$

All are bounded. For $0<h\le1$ compare centers $(a,b)$ and $(a+h,b)$. In physical units the offers before the lag are $p_v i+Q\varphi_1(i/w'-a)$ and $p_v i+Q\varphi_1(i/w'-a-h)$. Strict convexity and (8.9) allow Proposition 3.6. For $B=M_0+1$ the first offer wins on a subinterval of $[-BhQ,BhQ]$ of length exactly

$$
Q\big(Bh+F(a+h,b)-F(a,b)\big),
$$

since the difference of the minima before the lag is bounded by $M_0hQ$. On this whole subinterval use the same first minimizer. Its endpoint expense under a shift by $\pm1$ is $\pm QD/w'+O(Q/(w')^2)$.

Integrate (3.14) first with starts restricted to $[-L,L]$ and all starts allowed in the new field. The same length formula holds for the restricted minima. At fixed $N$ send $L$ to infinity. The expected difference tends to zero by equality of the unrestricted laws and monotone convergence using Lemma 8.2. The selected endpoints stabilize and (3.13) bounds the integrated loss uniformly. Using both signs and dividing by $Q^2/w'$ gives

$$
\left|\mathbb E[(Bh+F(a+h,b)-F(a,b))D]\right|\le C(h/w'+w'/Q^2).
$$

Rotate the strip by $\pi$. The coordinates become $(-Y,-X)$ up to a common translation which we include in the centers. Since $\varphi_2(s)=\varphi_1(-s)$, the rotated minimizer gives $-D$ and the new second center corresponds to $(a,b-h)$. Add the two comparisons to obtain the same bound on

$$
\left|\mathbb E[(F(a+h,b)-F(a,b-h))D]\right|.
$$

On any compact rectangle $K$ the difference in parentheses is $-hD$ up to $O_K(h^2)$ in $L^1(da\,db)$ for every realization. Indeed, testing the minimizer at both shifts gives

$$
\Delta_h^2 F-Ch^2\le F(a+h,b)-F(a,b)+hD_1\le Ch^2,
$$

where $\Delta_h^2$ is the centered second difference in $a$. Its integral over $K$ is $O_K(h^2)$ by cancellation and the Lipschitz bound at the two ends. Apply the same argument to the backward shift in $b$. Hence

$$
\int_K\mathbb E[D^2]\le C_K\left(h+\frac1{w'}+\frac{w'}{hQ^2}\right).
$$

Take $h=\sqrt{w'}/Q$, which tends to zero by (6.16). Split any fixed diagonal shift $s$ into $m$ equal steps. Testing the minimizers at both ends of each step and summing bounds the $L^2$ norm of $F(a+s,b+s)-F(a,b)$ over $K$ and the field by

$$
2|s|\left(\int_{K'}\mathbb E[D^2]\right)^{1/2}+C_K s^2/m,
$$

where $K'$ contains all intermediate translates. Let $n$ and then $m$ tend to infinity. The increments are uniformly bounded. Pass to any locally uniform limit in law, first for rational $s$ and a countable exhaustion by rectangles. Continuity gives (8.17) simultaneously everywhere. The proof of determinism and convexity is unchanged.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:38:42</summary>

````text
<current_time_reminder>It is 2026-12-13 16:38:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:38:56</summary>

**Clarifying the absolute bound**

</details>

*Tool call — 2026-12-13 16:39:32*

````text
exec
let rev=eval(load('simrev')),r=String.raw
await rev('energy',[
["1145–1206","1145–1207"],["#L1145-L1206","#L1145-L1207"],["by a fixed tie rule.", "by a fixed enumeration of the finite paths. This makes the choice measurable jointly in the centers and the field."],
["All are bounded.", r`Let $M_0$ bound $|D_i|$, $i=1,2$.`],
[r`Its endpoint expense under a shift by $\pm1$ is`,r`With the common terminal price of [line 1181](archive/20261213T142141Z/planar.tex#L1181), the linear terms cancel and its endpoint expense under a shift by $\pm1$ is`],
[r`Rotate the strip by $\pi$. The coordinates become $(-Y,-X)$ up to a common translation which we include in the centers.`,r`Rotate the strip by $\pi$, using the rotated tie rule. The height pair becomes $(j_0-j,j_0-i)$ for any fixed integer $j_0$. Thus $(-Y,-X)$ acquires the common translation $(j_0-tN/\Lambda)/w'$, which we include in both centers.`],
[r`where $\Delta_h^2$ is the centered second difference in $a$. Its integral over $K$ is $O_K(h^2)$ by cancellation and the Lipschitz bound at the two ends.`,r`where $\Delta_h^2 F=F(a+h,b)+F(a-h,b)-2F(a,b)$. The absolute error is at most $3Ch^2-\Delta_h^2 F$. The integral of the second difference over $K$ is $O_K(h^2)$ by cancellation and the Lipschitz bound at the two ends.`],
[r`On any compact rectangle $K$ the difference`,r`On any compact rectangle $K$ in the two centers, the difference`]
])
await rev("early",[[r`For $n\ge C_1v$ use the same proof at both ends starting at radius $v$ for large $v$.`,r`For large $v$ and $n\ge C_1v$, follow the full-plane argument of Lemma 10.1 at both ends starting at radius $v$.`],[r`A return between the two balls would cost order $n$ between visits to the same ball, against an upper bound $O(v)$.`,r`If the geodesic reached the terminal ball and then returned to the initial one, the cost between visits to the initial ball would be at least $cn$ by the large-scale test, violating the local upper bound $O(v)$.`]])
await rev('stopping',[[r`For a path of displacement $z$ write`,r`For a path $\pi$ of displacement $z$ write`],[r`Divide each path anywhere at marked vertices into nonempty segments. Let $k$ count all segments, and let $A,r$ denote the sums of $A_*,r$ over the whole paths. Then`,r`Mark any vertices in path order, including both endpoints. Let $k$ be the total number of nonempty segments between successive marks. Let $A$ and $R$ be the sums of $A_*$ and $r$ over all the paths. Then`],[r`-C_0 r-C(v+k)`,r`-C_0 R-C(v+k)`],[r`the total time $r$ is signed.`,r`the total time $R$ is signed.`],[r`j\le r+2l`,r`j\le R+2l`],[r`-6ar`,r`-6aR`],[r`$r=k$ and $A\le`,r`$R=k$ and $A\le`],[r`All remaining pieces advance by one except for at most $k$ endings at marks.`,r`Each piece outside these two classes advances by one unless it ends at a mark. There are at most $k$ such exceptions, and every piece advances by at least $-1$.`]])
store("simparts2",["stopping","energy","switch","finite","positive","translate","join","curv","boxes","greedy","early","twice"])
store("simbase2",r`# Shorter arguments for Planar v2

The links refer to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same proposals apply to [Planar v3](archive/20261213T145302Z/planar.pdf), whose only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and formalization inputs remain unchanged.

The largest saving comes from [one stopping argument for several paths](#stop-also-at-marked-visits-in-sections-1420). It controls the cost and motion between arbitrarily marked visits. In the proof of Theorem 20.1 it disposes of the arrays with large variation before any array is counted.

Three further changes simplify the geometry at [a switch](#follow-the-second-path-in-lemma-113), the [prescribed crossings](#use-one-conditioning-event-per-box-in-proposition-291) and the [choice of radii](#choose-one-deterministic-list-in-section-31). The [balance estimate](#integrate-out-the-lag-in-proposition-83) works at finite length. Comparing [nearby tilts](#compare-the-centers-and-scales-together-in-section-23) improves the Hölder exponent obtained from the same approximation error.

These are proposed replacement arguments, conditional on the cited inputs. The hypotheses and fluctuation estimates of Theorem A stay the same.`)
store("scopeend",r`## Which arguments to keep

Both reviews found that the two passes through Sections 10–13 serve different purposes. In the first pass the dyadic errors in the supporting vectors need only be summed above a growing cutoff. At fixed cutoff the proof sums $j^{-b_1/5}$, where $b_1=a/10$. The initial contact estimate supplies too small an exponent. The [improved contact estimate](archive/20261213T142141Z/planar.tex#L1839-L1858) makes this summable, allowing a fixed translation before the small parameters in [Section 15](archive/20261213T142141Z/planar.tex#L2042-L2055) and [Section 16](archive/20261213T142141Z/planar.tex#L2190-L2192) are chosen.

Keep the [fractional covers](archive/20261213T142141Z/planar.tex#L2750-L2787). Two paths can hit a representative path at different vertices. In [Lemma 21.6](archive/20261213T142141Z/planar.tex#L2990-L2998) one needs a common pair of vertices for the same minimization problem. The mass argument also controls exceptional pairs after conditioning on the exterior.

[Corollary 6.4](archive/20261213T142141Z/planar.tex#L867-L877) and [Theorem 21.1](archive/20261213T142141Z/planar.tex#L2834-L2849) are independent consequences worth retaining. Neither is required to deduce Theorem A.

### Scope of the review

Fable and Neon XHigh each reviewed the TeX source through Section 31. Both found the lag identity and identified results outside the direct proof of Theorem A. Fable suggested combining the estimates on cells and paths. The marked stopping argument above develops this suggestion for several paths. Neon proposed following
… [1007 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:






18 headings, 63 links, 52 identical cross-version source ranges, 467 expressions
All expressions passed TeX in draft mode.
1145–1207 Pages 26–27 [26, 27]
1482–1566 Pages 34–36 [34, 35, 36]
2084–2098 Page 48 [48]
2481–2492 Page 57 [57]
3000–3008 Page 69 [69]
3295–3324 Pages 75–76 [75, 76]
3394–3432 Page 78 [78]
4739–4955 Pages 109–113 [109, 110, 111, 112, 113]
5521–5569 Pages 127–128 [126, 127, 128]
4799 working.md
['shorter-arguments-for-planar-v2', 'stop-also-at-marked-visits-in-sections-1420', 'a-bound-for-several-paths', 'proof', 'applications', 'integrate-out-the-lag-in-proposition-83', 'follow-the-second-path-in-lemma-113', 'a-linear-bound-for-short-intervals-in-lemma-154', 'a-fixed-number-of-strips-in-proposition-187', 'count-shifts-once-in-corollary-217', 'bound-the-cost-of-one-cut-by-the-cost-of-all-cuts', 'compare-the-centers-and-scales-together-in-section-23', 'use-one-conditioning-event-per-box-in-proposition-291', 'choose-one-deterministic-list-in-section-31', 'two-preliminary-results-to-use-throughout', 'reuse-two-comparisons-in-the-proof-of-the-response-formula', 'which-arguments-to-keep', 'scope-of-the-review']
## Stop also at marked visits in Sections 14–20

The stopping argument in [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2391-L2439) works before the doubling theorem. Restarting at marked visits gives the variation estimate at the same time. This replaces the counting argument of Lemma 16.1 in both its uses and removes the large-variation case from Theorem 20.1.

### A bound for several paths

Work first in the [secant coordinates of Section 14](archive/20261213T142141Z/planar.tex#L1908-L1953) at large integer length $n$. For a path $\pi$ of displacement $z$ write

$$
r=z_1/n,\qquad x=P(z)/w,\qquad A_*=(T(\pi)-\widetilde\ell(z))/Q.
$$

Prescribe one unit square in these coordinates for each of $p$ starts. With probability at least $1-C\exp(-cv)$ for $v\ge1$, the following holds for every family of $p$ nonempty, simple, pairwise edge-disjoint paths from the respective squares. Mark any vertices in path order, including both endpoints. Let $k$ be the total number of nonempty segments between successive marks. Let $A$ and $R$ be the sums of $A_*$ and $r$ over all the paths. Then

$$
A\ge c\sum_{\text{segments }I}\big(|x(I)|+(-A_*(I))_+\big)-C_0 R-C(v+k).
$$


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:06</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:11*

````text
exec
text([load('sim'),load('simparts2'),load('simbase2'),load('simassembled2')?.length,load('simasm'),load('simrev')]);await eval(load('sim'))("python3 validate.py working.md; python3 pageref.py;wc -w working.md; pandoc -f gfm+tex_math_dollars -t json working.md | python3 -c 'import json,sys;r=json.load(sys.stdin);print([i[\"c\"][1][0] for i in r[\"blocks\"] if i[\"t\"]==\"Header\"])';head -28 working.md",1450)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:

["async(cmd,max=1700,wait=5000)=>{let r=await tools.exec_command({cmd,workdir:load('simplroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}",["stopping","energy","switch","finite","positive","translate","join","curv","boxes","greedy","early","twice"],"# Shorter arguments for Planar v2\n\nThe links refer to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same proposals apply to [Planar v3](archive/20261213T145302Z/planar.pdf), whose only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and formalization inputs remain unchanged.\n\nThe largest saving comes from [one stopping argument for several paths](#stop-also-at-marked-visits-in-sections-1420). It controls the cost and motion between arbitrarily marked visits. In the proof of Theorem 20.1 it disposes of the arrays with large variation before any array is counted.\n\nThree further changes simplify the geometry at [a switch](#follow-the-second-path-in-lemma-113), the [prescribed crossings](#use-one-conditioning-event-per-box-in-proposition-291) and the [choice of radii](#choose-one-deterministic-list-in-section-31). The [balance estimate](#integrate-out-the-lag-in-proposition-83) works at finite length. Comparing [nearby tilts](#compare-the-centers-and-scales-together-in-section-23) improves the Hölder exponent obtained from the same approximation error.\n\nThese are proposed replacement arguments, conditional on the cited inputs. The hypotheses and fluctuation estimates of Theorem A stay the same.",34492,"async (file=\"working.md\",pieces=load('simparts'),intro=load('simbase'))=>{let s=[intro.trim()];for(let i of pieces){const q=(await eval(load(\"br\"))(\"audit/simplify-v2/\"+i+\".md\")).trim();if(!q)throw Error(i);s.push(q)}let f=s.join(\"\\n\\n\")+\"\\n\";await eval(load('simpwrite'))(file,f);return f}","async(file,ps)=>{let f=await eval(load('br'))(\"audit/simplify-v2/\"+file+\".md\"); for(let [a,b] of ps){if(f.indexOf(a)<0)throw Error(a);f=f.replaceAll(a,()=>b)} await eval(load(\"simpwrite\"))(file+\".md\",f);return f}"]
18 headings, 63 links, 52 identical cross-version source ranges, 467 expressions
All expressions passed TeX in draft mode.
1145–1207 Pages 26–27 [26, 27]
1482–1566 Pages 34–36 [34, 35, 36]
2084–2098 Page 48 [48]
2481–2492 Page 57 [57]
3000–3008 Page 69 [69]
3295–3324 Pages 75–76 [75, 76]
3394–3432 Page 78 [78]
4739–4955 Pages 109–113 [109, 110, 111, 112, 113]
5521–5569 Pages 127–128 [126, 127, 128]
4799 working.md
['shorter-arguments-for-planar-v2', 'stop-also-at-marked-visits-in-sections-1420', 'a-bound-for-several-paths', 'proof', 'applications', 'integrate-out-the-lag-in-proposition-83', 'follow-the-second-path-in-lemma-113', 'a-linear-bound-for-short-intervals-in-lemma-154', 'a-fixed-number-of-strips-in-proposition-187',
… [2947 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:12</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:14*

````text
exec
await eval(load('sim'))("cat stopping.md energy.md scope.md",4400);text([load("ff"),load("epedit"),load("registrysync"),load("ffpush"),load("ffrace")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

## Stop also at marked visits in Sections 14–20

The stopping argument in [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2391-L2439) works before the doubling theorem. Restarting at marked visits gives the variation estimate at the same time. This replaces the counting argument of Lemma 16.1 in both its uses and removes the large-variation case from Theorem 20.1.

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

Write $j$ for the number of stopped pieces over all paths, $b$ for the numb
… [11956 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:14</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:19*

````text
exec
await eval(load('sim'))("cat switch.md finite.md positive.md translate.md join.md curv.md boxes.md greedy.md early.md twice.md",6300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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

The connector stays in the square of radius $DS$ for a large fixed multiple $D$ of $A$, by testing at its first possible exit. With simple pieces the travers
… [17332 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:19</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:25*

````text
exec
text([load("vs"),load("verifyreview"),load("ffchecklinks"),load("checkboth")]);await eval(load("ff"))("git status --short --branch; head -10 research/README.md; head -5 research/PLANAR.md; test ! -f research/SIMPLIFICATIONS.md || echo exists; git log -1 --oneline");await eval(load("ep"))("rg -n 'PLANAR.md|GUIDE.md|GROWTH.md|write_text|shutil' checks/registry.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

["async (sel, max=2800)=>{if(!/^[0-9,;p$]+$/.test(sel))throw Error('ranges'); await eval(load(\"b\"))(\"nl -ba freeze/v2/planar.tex | sed -n '\"+sel+\"'\",max)}","set -eu\nfor a in fable neon; do\n  test -s \"$a-simplifications.md\"\n  printf '%s started %s ended %s exit %s\\n' \"$a\" \"$(cat \"$a.start\")\" \"$(cat \"$a.end\")\" \"$(cat \"$a.exit\")\"\n  test \"$(cat \"$a.exit\")\" = 0\n  if tmux has-session -t \"=planar-v2-$a\" 2>/dev/null;then exit 2; else echo \"planar-v2-$a closed\";fi\n  (cd \"$a\"; sha256sum --quiet -c ../../../freeze/v2/SHA256SUMS)\n  sha256sum \"$a-simplifications.md\"\ndone\ntmux list-panes -a -F '#{session_name} #{pane_id} #{pane_current_path} #{pane_current_command} #{pane_dead}'|grep -E 'planar-v2|FPP-exponents|/simplify-v2|%5409 |%5410 ' || true\npython3 - <<'PY'\nimport os,pathlib\nd=str(pathlib.Path.cwd())+'/'\nleft=[]\nfor p in pathlib.Path('/proc').glob('[0-9]*/cwd'):\n try:q=os.readlink(p)\n except OSError:continue\n if q.startswith(d):left.append((str(p),q))\nprint(\"Processes left in either reviewer directory\",left)\nPY","cd research && python3 - <<'PY'\nfrom pathlib import Path\nimport re\nfor doc in ['GUIDE.md','README.md','GROWTH.md','PLANAR.md','AUDIT.md']:\n s=Path(doc).read_text()\n targets=[u for u in re.findall(r'\\]\\(([^)]+)\\)',s) if not u.startswith(('https://','http://','#'))]\n print(doc,len(targets))\n for target in targets:\n    f,_,anchor=target.partition('#')\n    assert Path(f).is_dir() if f.endswith('/') else Path(f).is_file(),target\n    if anchor and anchor.startswith('L'):\n        lo,*hi=map(lambda z:int(z[1:]),anchor.split('-'))\n        assert 1 <= lo <= (hi or [lo])[0] <= len(Path(f).read_text().splitlines()),target\nprint('All local targets and source ranges exist')\nPY","set -eu\ngit merge-base --is-ancestor 610ac5f829d204d4e56170028a7efce199ae2fc7 origin/main\ngit merge-base --is-ancestor 7a07ca2a80c2fa2bd7318a0754e90084ab8ef04b origin/main\ngit merge-base --is-ancestor 2ac5df9a7f039d4ea58efe8788639f11fbf438be origin/main\nroot=/home/scott/FPP-exponents/endpoint/checks\nfor a in 20261213T145302Z/planar 20261213T142141Z/planar 20261213T144830Z/growth; do\ncase $a in 20261213T145302Z/planar) d=book/freeze/v3;; *planar) d=book/freeze/v2;; *growth) d=rewrite/freeze/v3;; esac\nfor ext in tex pdf;do git show origin/main:research/archive/$a.$ext | cmp - $root/$d/$(basename \"$a\").$ext;git show origin/main:research/archive/$a.$ext | sha256sum;done\ngit show origin/main:research/archive/$a.pdf | pdfinfo - |grep -E 'Title|Pages'\n(git show origin/main:research/archive/$(dirname \"$a\")/SHA256SUMS | cmp - $root/$d/SHA256SUMS)\ngit cat-file -s origin/main:research/archive/$a.pdf\ndone\ngit show origin/main:paper/growth.tex | cmp - \"$root/rewrite/original.tex\"\ngit show origin/main:research/GROWTH.md | cmp - research/GROWTH.md\ngit show origin/main:research/PLANAR.md | cmp - research/PLANAR.md\ngit status --short --branch\n"]
## main...origi
… [4395 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:25</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:28*

````text
exec
await eval(load('vs'))('1908,1977p;2391,2441p;2686,2748p',6100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  1908	It will be convenient to have estimates also at lengths where~$\Rbar/R$ may be large. Suppose
  1909	\begin{equation}\label{w:regime}
  1910	 R(n,t)\le Q\,,\qquad C_*^{-1}\Rbar(n,t)\le Q\le C_*\Rbar(n,t)\,.
  1911	\end{equation}
  1912	Use the symmetric choice
  1913	\begin{equation}\label{w:sec}
  1914	 n\dd_t(w/n)=Q\,,\qquad
  1915	 \widetilde p=\frac{g(t+w/n)-g(t-w/n)}{2w/n}\,,\qquad
  1916	 \widetilde\ell(v)=g(t)v_1+\widetilde p\,P(v)\,,
  1917	\end{equation}
  1918	where~$P(v)=v_2-tv_1$. As in~\eqref{u:wactual},
  1919	\begin{equation}\label{w:bounds}
  1920	 R(n,t)^2\le w\le Q R(n,t)\le Q^2\,,\qquad
  1921	 |\widetilde p-g'(t)|\le Q/w\,.
  1922	\end{equation}
  1923	By~\eqref{f:rough}, $w/n$ decays at a power rate, hence so does~$Q/w=\dd_t(w/n)/(w/n)\le C(w/n)^{1/4}$.
  1924	
  1925	Use~$(r,x)$ for~$(nr,tnr+w x)$. Through Section~\ref{q:natural}, reduce costs by subtracting~$\widetilde\ell$ on the displacement and dividing by~$Q$. The reduced norm is~$r f(x/r)$ for~$r>0$, with~$f$ as in~\eqref{u:coerc}. Thus
  1926	\begin{equation}\label{w:f}
  1927	 |f(v)|\le |v|\quad(|v|\le1)\,,\qquad
  1928	 f(v)\ge |v|\quad(|v|\ge1)\,,\qquad r f(x/r)\ge|x|-2r\,.
  1929	\end{equation}
  1930	Write~$\COST^n_h(x,y)$ for the reduced cost in a strip of length~$N=\nearest{hn}$ from transverse position~$x$ on the first face to~$y$ on the last. The heights are~$wx$ and~$tN+wy$, required to be integers. Other arguments are assigned value~$+\infty$.
  1931	
  1932	At fixed~$h>0$, bounded changes of~$N$ or of rounded physical heights change costs on bounded transverse windows by~$o_\PP(1)$ uniformly, by~\eqref{s:stripbd}, free comparison and~\eqref{b:pres} for polynomially many short connections. Consecutive strips use one line of slope~$t$ for centering and independent fields. Comparing laws by integer translation leaves a common phase shift of~$O(1/w)$.
  1933	
  1934	\subsection{Estimates on cells}\label{w:cell}
  1935	
  1936	By~\eqref{u:tail},~\eqref{u:timeB} and~\eqref{u:change}, the error from the norm of the free cost for a fixed displacement~$(r,x)$ with bounded physical slope, in units of~$Q$, is at most
  1937	\begin{equation}\label{w:pair}
  1938	 C v^2\big(\widehat P_0(r)+\sqrt{|x|}\big)\,,\qquad
  1939	 \widehat P_0(r)=\begin{cases}r^\rho&0<r\le1\,,\\ \sqrt r&r\ge1\,,\end{cases}
  1940	\end{equation}
  1941	outside probability~$\exp(-v)$, $v\ge1$. Indeed~$\sqrt{w|x|}\le Q\sqrt{|x|}$ and bounded rounding contributes at most~$C v^2/Q$.
  1942	
  1943	\begin{lemma}\label{w:caps}
  1944	From an anchor to a square of side~$\theta a$ centered directly ahead of it at time~$a$, $0<a\le1$, the free reduced costs to all lattice vertices of that square are at most
  1945	\begin{equation}\label{w:cap}
  1946	 C a^\rho v^2
  1947	\end{equation}
  1948	outside probability~$C\exp(-v)$ for~$v\ge1$ and~$n$ sufficiently large depending on~$a$. Here~$\theta>0$ is fixed and small. This holds also in reverse, and for
… [11663 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:28</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:33*

````text
exec
await eval(load('vs'))('1121,1207p;2104,2150p;2231,2250p;2669,2685p;2791,2821p',5900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  1121	
  1122	\begin{lemma}\label{u:tight}
  1123	The minima in~\eqref{u:penmin} are attained and integrable for large~$n$. The functions~$U_N$ are tight for local uniform convergence. For centers in compact windows the minimizing endpoints and all scaled transverse positions of their strip paths are bounded in probability.
  1124	\end{lemma}
  1125	
  1126	\begin{proof}
  1127	Use~\eqref{u:global} with~$\epsilon=1/4$ and~\eqref{u:penlb} for attainment and an integrable lower bound. Test a free geodesic at~$X=0$, $j$ nearest to~$tN/\Lambda$. By~\eqref{u:pair} and~\eqref{u:trim},
  1128	\begin{equation*}
  1129	 U_N(0,0)\le 2\lambda_N+\|\varphi'_2\|_\infty/w'+O_\PP(1)\,.
  1130	\end{equation*}
  1131	With uniform Lipschitz bounds this gives tightness. Under~\eqref{u:sympen} we obtain for all minimizers at zero
  1132	\begin{equation}\label{u:collapse}
  1133	 (M-\tfrac14)(|X|+|Y|)\le 2M\lambda+M/w'+J_n'
  1134	\end{equation}
  1135	with~$J_n'$ bounded in probability independently of~$M,\lambda$, taking~$n\to\infty$ first. Under~\eqref{u:asympen} replace~$M-1/4$ by~$1/4$ and~$2M\lambda+M/w'$ by~$C\lambda+C/w'$ independently of~$\delta,\lambda$. Shifting centers by~$O(1/w')$ changes only rounding constants. On compact sets~\eqref{u:global} bounds the endpoints in probability and cutting at visits bounds all path positions.
  1136	\end{proof}
  1137	
  1138	\subsection{Balance at the two ends}\label{u:bal}
  1139	
  1140	\begin{proposition}\label{u:det}
  1141	Every subsequential limit of~$U_N$ is a deterministic convex function of~$b-a$.
  1142	\end{proposition}
  1143	
  1144	\begin{proof}
  1145	Suppose~$U_N\Rightarrow U_\infty$ locally uniformly. Let~$M_0\ge1$ bound both penalty derivatives. At almost every~$(a,b)$ the limit is almost surely differentiable by Rademacher and Fubini. There put
  1146	\begin{equation*}
  1147	 P_1=-\partial_a U_\infty(a,b)\,,\qquad P_2=-\partial_b U_\infty(a,b)\,.
  1148	\end{equation*}
  1149	We will use two competing penalties at the first end to show
  1150	\begin{equation}\label{u:zero}
  1151	 \E[(P_1+P_2)(M_0+1-P_1)]=0\,.
  1152	\end{equation}
  1153	Reversing the strip gives a second identity. Their sum will be the negative of a square.
  1154	
  1155	\step{Choosing one end by a lag}
  1156	Here we use the divergence of~$A(n)$. Since~$w'/Q^2\le Z^{-2}$ by~\eqref{u:wbd} and~$Z\ge A(n)$, we may take~$\xi\downarrow0$ with~$w'/(\xi Q^2)\to0$. Replace the first penalty by
  1157	\begin{equation}\label{u:two}
  1158	 \min\big(\varphi_1(X-a+\xi),\,\varphi_1(X-a-\xi)+2\xi \upsilon\big)\,,
  1159	 \qquad |\upsilon|\le M_0+1\,.
  1160	\end{equation}
  1161	For an independent uniform~$\upsilon$ in this interval let~$X_\upsilon,Y_\upsilon$ minimize and~$A_\upsilon$ denote a first-offer win. Jointly with the cost function and~$\upsilon$,
  1162	\begin{equation}\label{u:grad}
  1163	 \big(\varphi'_1(X_\upsilon-a),\varphi'_2(Y_\upsilon-b)\big)
  1164	 \ \Longrightarrow\ (P_1,
… [13309 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:33</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:38*

````text
exec
await eval(load('vs'))('1886,1908p;2215,2231p;2325,2389p;4739,4770p;4813,4849p;4870,4955p',5500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  1886	 \PP\big(T_{n,t}<ng(t)-\eta R(n,t)\big)\ge\eta\,.
  1887	\end{equation}
  1888	For all real~$s\ge r\ge1$,
  1889	\begin{equation}\label{w:growth}
  1890	 c(s/r)^\rho\le R(s,t)/R(r,t)\le\sqrt{s/r}\,,\qquad R(s,t)\ge c s^{1/4}\,.
  1891	\end{equation}
  1892	The norm on the unit circle is of class~$C^{1,1/2}$.
  1893	\end{theorem}
  1894	
  1895	We prove the theorem in Section~\ref{q:natural}. In particular~$\Var[T_{n,t}]\asymp n^{2/3}$ at a slope exactly when~$\dd_t(u)\asymp u^2$ there. Indeed, to recover the second difference from the variance, put~$s=u/\dd_t(u)^2$. Then~$R(s,t)=u/\dd_t(u)$ and~\eqref{w:growth} allows us to round~$s$.
  1896	
  1897	\begin{proposition}\label{w:cheap}
  1898	Fix~$C_*<\infty$. Along any sequence~$n\to\infty$, $|t|\le1$ with~$\Rbar(n,t)\le C_*R(n,t)$, there are a further subsequence, a fixed rational~$h>0$ and~$\eta>0$ such that
  1899	\begin{equation}\label{w:cheapbd}
  1900	 \PP\big(T_{\nearest{hn},t}<\nearest{hn}g(t)-\eta R(n,t)\big)\ge\eta\,.
  1901	\end{equation}
  1902	\end{proposition}
  1903	
  1904	Sections~\ref{n:negative} and~\ref{z:zero} prove the proposition by contradiction. If a central crossing could never beat the time constant in the limit, all limiting costs would lie above one linear function. After subtracting it, long paths of small cost would require zero-cost crossings that join up in consecutive strips. We show that the zeros are either too sparse for this or so numerous as to violate Proposition~\ref{p:small}. Then we use cheap crossings to rule out slow growth of~$\Rbar$ over long ranges, which would be necessary if~$\Rbar/R$ were unbounded.
  1905	
  1906	\subsection{Coordinates and centering}\label{w:coord}
  1907	
  1908	It will be convenient to have estimates also at lengths where~$\Rbar/R$ may be large. Suppose
  2215	
  2216	\subsection{Steps on a longer fixed scale}\label{q:steps}
  2217	
  2218	Let~$L$ be a large fixed integer to be chosen and put
  2219	\begin{equation*}
  2220	 N=L n\,,\qquad Q^{(L)}=\Rbar(N,t)\,,\qquad N\dd_t(w^{(L)}/N)=Q^{(L)}\,.
  2221	\end{equation*}
  2222	Define~$\widetilde p^{(L)},\widetilde\ell^{(L)}$ as in~\eqref{w:sec} at~$N,Q^{(L)},w^{(L)}$. We have
  2223	\begin{equation}\label{q:WL}
  2224	 L^\rho Q\le Q^{(L)}\le2 L^\rho Q\,,\qquad
  2225	 L^\rho W\le w^{(L)}\le4 L^{2\rho} W\,,\qquad
  2226	 |\widetilde p^{(L)}-\widetilde p|\le C/Q\,.
  2227	\end{equation}
  2228	Test~$L^\rho W$ in the width equation using convexity at zero. The upper bound follows from~\eqref{w:bounds} at~$N$, and the slopes differ by at most~$Q/W+Q^{(L)}/w^{(L)}$. Section~\ref{w:cell} applies in these units uniformly in~$L$. Use half-open unit cells along each face.
  2229	
  2230	Consider~$k$ successive strips of length~$N$ and the free passage time~$T_*=T_{kN,t}$, taking~$n\to\infty$ first at fixed~$L,k$. Cut a selected geodesic at first visits to the successive intermediate faces. Write~$x_j$ for the transverse positions of 
… [17796 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:38</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:43*

````text
exec
await eval(load('vs'))('4770,4816p;5460,5523p',3550);await eval(load('sim'))('cat validate.py')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  4770	
  4771	Let~$K$ be a large power of two, fixed independently of~$n$. Use~$K$ equal time intervals, with units
  4772	\begin{equation}\label{v:small}
  4773	s=\alpha r/K\,,\qquad w=W_s\,.
  4774	\end{equation}
  4775	All dyadic divisions are at cuts for large~$n$. By~\eqref{w:growth},
  4776	\begin{equation}\label{v:rat}
  4777	 Q_s/Q_r\le C K^{-\rho}\,,\qquad K Q_s/Q_r\ge\sqrt{\alpha K}\,.
  4778	\end{equation}
  4779	Write~$P_K$ for a sufficiently large fixed power of~$\log K$. Bounds as~$K$ grows hold uniformly for sufficiently large~$n$ depending on~$K$.
  4780	
  4781	Place anchors at each division time. For each curve and interval take the line of slope~$t$ nearest the curve at the midpoint on a transverse grid of spacing~$\lfloor w\rfloor$. There are~$O_D(K)$ candidates per interval by~\eqref{w:growth}. Use a box in the middle quarter with transverse radius~$D_1w$ about this line for fixed~$D_1$ chosen below. Change only edges with both endpoints there in those layers. The chosen boxes lie inside the respective disjoint tubes
  4782	\begin{equation*}
  4783	 \mathcal T_l=\{(a,y):|y-f_l(a)|\le\delta_0/10\}\,,
  4784	\end{equation*}
  4785	since curve variation per interval is at most~$D W_r/K\le2D w$ in physical units and~$w/W_r\to0$.
  4786	
  4787	\step{Original weights}
  4788	In every environment require
  4789	\begin{enumerate}
  4790	\item From any initial anchor of one short interval there are connections to every site of the box and from there to the final anchor of the interval, of reduced cost at most~$P_K Q_s$ each. These can be taken within transverse range~$P_K w$ of the line of the box, hence inside~$\mathcal T_l$.
  4791	\item For every segment of the original walk graph staying within~$m$ successive intervals with at least one endpoint in~$|y|\le D+1$, writing~$\Delta P$ for its physical transverse displacement,
  4792	\begin{equation}\label{v:old}
  4793	 A(\pi)\ge c_1|\Delta P|/Q_{ms}-P_K Q_{ms}\,,\qquad 1\le m\le K\,.
  4794	\end{equation}
  4795	\end{enumerate}
  4796	In item~1 test every candidate and all anchors within~$(2D+3)w$ of the line.
  4797	
  4798	These tests fail with probability at most~$\eta_{\rm in}/3$ for large~$K,n$. For item~1 use~\eqref{l:sub} about each candidate line, with~\eqref{l:up} for cost and~\eqref{l:lin} split at a transverse extreme for range. Sites inside layers use also Section~\ref{l:ends} at cost~$\mathcal L_n Q_L=o(Q_s)$ and offset~$o(w)$ for fixed~$K$. Translate first if needed. For~\eqref{v:old} apply~\eqref{d:amp} to projections from either endpoint in~$O_D(K)$ cells per interval and length. Stretched exponential tails absorb all polynomial counts in~$K$.
  4799	
  4800	\step{Two strengths}
  4801	For strength~$i$ condition a box on a crossing between the rounded central sites on its two faces, of cost at most~$-H_i Q_s$, $H_i\ge1$. The event is decreasing with probability at least
  4802	\begin{equation}\label{v:price}
  4803	 \e
… [10167 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:43</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:46*

````text
exec
await eval(load('vs'))('300,325p;1330,1350p;1458,1514p;1561,1575p;3388,3432p',4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4558)
Total output lines: 164

   300	for~$|\lambda|\le b/2$. Indeed an increase requires~$e$ on the old minimizer~$\pi$ and is bounded by the independent~$\tau'_e$. Integrating the derivative of~$\lambda^{-1}\log\E[\exp(\pm\lambda Y)]$ from zero gives~$\log\E[\exp(\pm\lambda(Y-\E[Y]))]\le C n\lambda^2$. This gives~\eqref{b:tail} for~$Y$. By~\eqref{b:length} and~\eqref{b:pres} the restriction changes the answer with exponentially small probability for large~$C_0$, hence changes the mean exponentially little by Cauchy--Schwarz. This suffices for~$u\le c_1 n$, and a prescribed path suffices above that range.
   301	
   302	For the mean use the planar fact that every continuous curve~$\eta$ from~$0$ to~$2z$ has a chord of displacement~$z$. Indeed~$\eta(t)-\eta(s)-z$ on the boundary of~$0\le s\le t\le1$ traces an arc from~$-z$ to~$z$, its negative and a point. If nonvanishing it winds an odd number of times, so it must vanish inside. This is the planar case of the chord partition argument based on the Hobby--Rice theorem~\cite{HR}.
   303	
   304	An interpolated geodesic to~$2z$ stays in a ball of radius~$C n$, and every pair in the ball costs at least its mean minus~$C\sqrt{n\log(2+n)}$, outside probability~$O(n^{-4})$. Cut at vertices nearest in path order to the ends of the chord. The middle displacement and the sum of the two others are both~$z+O(1)$. By subadditivity the three means sum to at least~$2a(z)-C$. Thus~$a(2z)\ge2a(z)-C\sqrt{n\log(2+n)}$. Iteration gives~\eqref{b:mean}.
   305	\end{proof}
   306	
   307	\subsection{Heavy edges}\label{b:heavysec}
   308	
   309	Call an edge heavy if~$\tau_e\ge v_*$, choosing~$v_*>\Tmin$ with positive upper tail. Add one to each heavy weight, obtaining~$T^+,\mu^+$.
   310	
   311	\begin{lemma}\label{b:strict}
   312	For every~$v\in\R^2$,
   313	\begin{equation}\label{b:strictest}
   314	 \mu^+(v)-\mu(v)\ge c|v|\,,\qquad \mu(v)-\Tmin |v|_1\ge c|v|\,.
   315	\end{equation}
   316	Any walk~$\pi$ from~$x$ to~$y$ has at least~$T^+(x,y)-T(\pi)$ heavy traversals.
   317	\end{lemma}
   318	
   319	\begin{proof}
   320	The assertion about a walk follows by testing it in the increased weights. For the norm comparison apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\cite[Definition~1.2]{J} with normals~$\pm e_1$. With probability at least~$1-C\exp(-c|z|)$ every new geodesic to~$z$ uses at least~$c|z|$ such bonds. Testing it in the old field gives the first comparison on passing to the limit. The second follows since an old geodesic pays at least~$\Tmin |z|_1+(v_*-\Tmin)(T^+(0,z)-T(0,z))$.
   321	\end{proof}
   322	
   323	\subsection{Product inequalities}\label{b:product}
   324	
   325	We use positive association for monotone events of the same kind and t
… [14350 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:46</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:42:55*

````text
exec
await eval(load('vs'))('1420,1458p;1484,1495p;3251,3281p;3347,3361p;3433,3440p',2400);await eval(load('sim'))(load('verifyreview'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

  1420	 \sum_{j\ge\log_2(m/100)} j^{-b_1/5}=o(1)\qquad(m\to\infty)\,,
  1421	\end{equation*}
  1422	since~$b_1=20$. For~\eqref{s:firstm}, above~$r_0$ use~$\mathcal G_n$, giving a sum of~$O((\log n/r_0)^{1/50})$. Between~$m/100$ and a fixed multiple of~$r_0$ the sum is at most
  1423	\begin{equation*}
  1424	 C\big(1+\log\log\log n\big)(\log\log n)^{-b_1/5}=o(1)\,.
  1425	\end{equation*}
  1426	In either case apply~\eqref{s:forward} to conclude.
  1427	\end{proof}
  1428	
  1429	\section{A gain from separating the starts}\label{s:separate}
  1430	
  1431	Under the assumptions of Section~\ref{s:m}, translate family~$1$ by~$-m e_2$ and leave family~$2$ fixed. The coupling in the proof of Proposition~\ref{c:shift} applies unchanged with~$\sigma=-m$. In the new field allow at least the transferred routes, with endpoint terms exceeding the old ones by at most~$\epsilon_{\rm end}\ge0$ in total. Denote the minimum by~$U'$. We will find a saving at a fixed scale and then make the expected expense of lost edges smaller by increasing~$m$.
  1432	
  1433	\subsection{The transfer expense}\label{s:loss}
  1434	
  1435	\begin{lemma}\label{s:losslem}
  1436	There is a nonnegative~$L_m(c)$ from the old field bounding the increase of edge costs on any subset of the traversals of a route of cost at most~$U+3$ that has its own strict type throughout and visits each vertex at most twice. In particular~$U'\le U+\epsilon_{\rm end}+L_m(c)$ for almost every lag, almost surely. For the growing choice of~$m$,
  1437	\begin{equation}\label{s:lossbd}
  1438	 \int_\R \E[L_m(c)]\,\diff c=o(1)\,.
  1439	\end{equation}
  1440	For the constant choice the upper limit as~$n\to\infty$ of this integral tends to zero as~$m\to\infty$.
  1441	\end{lemma}
  1442	
  1443	\begin{proof}
  1444	The downward vertical ray from the end of a path from the upper start must meet any disjoint crossing from the lower start. Otherwise extending the path by this ray to the bottom of a large rectangle would give disjoint connections of alternating boundary points. Extend the starts and ends past the faces if necessary and erase loops. Rays here are geometric.
  1445	
  1446	If an edge out of~$x$ on a route of type~$1$ loses its copy, an endpoint of the edge~$m$ below has a strict prefix of type~$2$. Its start is higher and the prefix disjoint from the route. The ray argument gives a vertex on the route within one of~$x_1$ horizontally and at least~$m-1$ below~$x_2$, contradicting Lemma~\ref{s:orientlem} under its tests. For type~$2$ use an upward ray.
  1447	
  1448	Let~$H_x$ be ten plus the sum of strip weights incident to vertices within three horizontally and~$m+3$ vertically of~$x$. This bounds the conflicting weight and the distance in passage time to the opposite type, even at a face. Since~$D(x)+V(x)\le U+3$ we may take
  1449	\begin{equation}\label{s:lossdef}
  1450	 L_m(c)=2\sum_x H_x\one_{E_x(H_x,c)}
  1451	 \big(\one_{\mathcal L_x(m/100)^c}+\on
… [5916 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:42:55</summary>

````text
<current_time_reminder>It is 2026-12-13 16:42:55 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 16:42:59 UTC

I checked the proposed replacements against both editions. All 52 cited proof passages match after accounting for the four lines removed in v3. I’ll put the proposals in a separate note on `main` and leave the frozen papers and Lean inputs unchanged.

*Tool call — 2026-12-13 16:43:13*

````text
exec
await eval(load('b'))('rg -n "increasing in|nondecreasing in|increases with|label\\{j:" freeze/v2/planar.tex | head -40; rg "(j:third|j:dyadic|j:curv|j:error|w:regime|q:WL|n:finite|z:fixed|k:variation|d:allwalk|z:count|k:prod|v:total|v:bridge|v:one|d:mean0|w:growth|s:detour|b:strictest|w:bounds|s:bad|u:wbd|u:inv|k:positive|d:positive|m:mass|x:density|v:rat|v:price|v:boxlow|v:prob|w:f|w:pair|d:both|d:ratio|u:penlip|c:integrable|x:good|j:BM|s:dual)" freeze/v3/planar.aux|grep -E "^\\\\\\\\newlabel" |cut -c1-90',1950)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1997:Vanishing mesh gives invariance in law under simultaneous translations, and rotation gives invariance under~$(x,y)\mapsto(-y,-x)$. Consecutive strips have independent limits by Section~\ref{w:coord}. Events of hitting compact sets are positively associated, as are events of missing them. Indeed the distance from the epigraph to a compact set is continuous and increasing in the weights before taking limits. Approximate the distance tests by continuous monotone functions. This applies also after linear subtraction and to costs unbounded below by exhaustion. We use disjoint occurrence only before taking limits.
2707:For finitely many deterministic families~$\mathcal A_i$ of walks and nonnegative~$f_i(\pi)$ nonincreasing in cost for each walk,
3249:\section{Brownian boundary data and the second derivative}\label{j:sec}
3254:\begin{equation}\label{j:cost}
3260:           \big\{\mathcal K(Y)-xY+B(Y)\big\}\Big]\,,\qquad 1\le R\le\infty\,,\label{j:value}\\
3261: \mathcal H_n(x)&=\frac nQ\left(\psi(p)-\psi(p+x/Q)-\frac{t x}{Q}\right)\,.\label{j:dual}
3264:\begin{equation}\label{j:profile}
3269:\begin{lemma}\label{j:loc}
3272: \|\mathcal K(0)\|_{L^r}+\|V_R\|_{L^r}&\le C_r\,,\label{j:bound}\\
3275: &\le C_r \exp(-c_r R^\omega)\,.\label{j:out}
3291:\begin{equation}\label{j:mean}
3295:\begin{lemma}\label{j:join}
3301:\begin{equation}\label{j:single}
3311:\begin{equation}\label{j:match}
3328:\begin{proposition}\label{j:BM}
3330:\begin{equation}\label{j:compare}
3351:\begin{proposition}\label{j:CM}
3353:\begin{equation}\label{j:curv}
3366:\begin{equation}\label{j:shift}
3379:This coefficient is nondecreasing in~$Y$. Taking the largest maximizer in ties,~$Y^*$ is nondecreasing in~$G_I$ by comparison of the two optimizers. With the other variables fixed, let~$G_I'$ be an independent copy and~$Y^{*\prime}$ its maximizer. In this conditional law
3392:\subsection{Comparison on successive tilt intervals}\label{j:iterate}
3401:\begin{equation}\label{j:error}
3412: &=J''(0)+O(u+\epsilon_n u^{-2})\,.\label{j:dyadic}
3415:\begin{equation}\label{j:log}
3439:\begin{equation}\label{j:third}
\newlabel{b:strictest}{{2.5}{7}{}{equation.31}{}}
\newlabel{c:integrable}{{3.13}{12}{Moving the starting points}{equation.64}{}}
\newlabel{u:wbd}{{6.16}{21}{A symmetric choice of width}{equation.130}{}}
\newlabel{u:penlip}{{8.9}{25}{From free paths to strip crossings}{equation.160}{}}
\newlabel{u:inv}{{8.17}{27}{Balance at the two ends}{equation.171}{}}
\newlabel{s:dual}{{10.1}{30}{The direction of a path at a contact}{equation.188}{}}
\newlabel{s:bad}{{10.6}{31}{Tests at a random contact}{equation.198}{}}
\newlabel{s:detour}{{11.3}{34}{}{proposition.219}{}}
\newlabel{w:growth}{{14.3}{43}{}{equation.269}{}}
\newlabel{w:regime}{{14.5}{43}{Coordinates and centering}{equation.273}{}}
\newlabel{w:bounds}{{14.7}{43}{Coordinates and centering}{equation.275}{}}
\newlabel{w:f}{{14.8}{44}{Coordinates and centering}{equation.276}{}}
\newlabel{w:
… [1785 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:43:13</summary>

````text
<current_time_reminder>It is 2026-12-13 16:43:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:43:16*

````text
exec
await eval(load('vs'))('5227,5298p;5523,5569p',3050);await eval(load("b"))("rg -n 'R\\(s,t\\)|\\\\label\\{u:R\\}' freeze/v2/planar.tex | head -20")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  5227	\begin{equation}\label{y:slack}
  5228	 s_{k'}\le x_l^{k'}(-1/2)+\mathcal A(\pi_0)+z_A^{k'}(1/2)+\delta_r\,.
  5229	\end{equation}
  5230	Heights on~$|u|\le8$ are bounded by the witness estimates outside~$[-1/2,1/2]$ and Proposition~\ref{l:compact} inside. Choose~$D_0$ to include them.
  5231	
  5232	For the full priced value~$V$ add~\eqref{y:outerbound}, the segment costs with offsets and the short joining costs. Rows~1 and~4 cancel~$x_l^k(-2),z_A^k(2)$. The remaining offsets are exactly those in~\eqref{y:slack}. Thus
  5233	\begin{equation}\label{y:key}
  5234	 V-(M_J^k-S_*)\ge s_{k'}+(\xi/2)\one_{\{l\ne J\}}-\delta_r\,.
  5235	\end{equation}
  5236	
  5237	\subsection{Localization and exact identities}
  5238	
  5239	Equations~\eqref{y:top},~\eqref{y:key} give~\eqref{y:drop} with error~$\delta_r$. Walks in~\eqref{i:short} have at most~$4b_L/Q_r=o(1)$ further excess, so~$l=J$ and~$s_{k'}\le\xi'$ for small errors. By test (b) the restored height at zero is within~$w_0/10$ of that of~$\pi_J^{k'}$. Lemma~\ref{y:restore} puts both window heights within~$w_0/10+\delta_r$ of zero. This and~$C_2<D/2$ give (i).
  5240	
  5241	\step{Prescribed sites}
  5242	For any~$w\in\mathcal W_-$ concatenate a lexicographically minimal prefix in the assignment with a minimizing continuation. By Lemma~\ref{y:upper} its excess above~$M_J^k-S_*$ is at most~$C w_0^\beta+\delta_r$. For this smaller than~$\xi/4$ and~$\delta_r$ small,~\eqref{y:key} gives~$l=J$ and a restored walk of slack at most~$\xi$ in sample~$k'$. The prefix agrees with it in the first band of~\eqref{y:bands} and stays in~$|y|<D/2$ from there to the window. Likewise use a minimizing prefix and lexicographically minimal suffix from the later window with the second band.
  5243	
  5244	In sample~$k'$ ordinary minima through these sites cost at most~$M_J^{k'}+C w_0^\beta+\delta_r$. Adjust~$\pi_J^{k'}$ between~$-1/2,1/2$ by Proposition~\ref{l:compact} on either side of the site, since its height there is within~$\delta_r$ of zero. All such minimizers satisfy the~$D_1$ bound by their window visit. Take~$D>2D_1+2$.
  5245	
  5246	\step{Splicing}
  5247	For fixed~$J$ the prefix to~$w$ above shares an edge in the first band with every lexicographically minimal prefix in sample~$k'$ to any~$w'\in\mathcal W_-$. Apply test (a) to the restored walk and the original walk through~$w'$. From a shared vertex to the window both pieces use the same environment. Interchange them as in Figure~\ref{fig:splice}, even if the common edge was traversed in opposite directions. Thus
  5248	\begin{equation}\label{y:lex}
  5249	 D_{k,k'}^J(w')+D_{k'}^J(w)
  5250	 \ \le_{\rm lex}\ D_{k,k'}^J(w)+D_{k'}^J(w')\,.
  5251	\end{equation}
  5252	Here each~$D$ denotes the pair of minimum primary and secondary costs. To obtain the reverse inequality start with a minimizing prefix to~$w'$ in the assignment and one to~$w$ in the original sample. The argument gives a common vertex for this
… [9488 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:43:16</summary>

````text
<current_time_reminder>It is 2026-12-13 16:43:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 16:43:34</summary>

**Checking section 8 inequality**

</details>

*Tool call — 2026-12-13 16:43:35*

````text
exec
text([load("simpwrite"),load("simbase2")]);await eval(load('vs'))('3325,3348p;5305,5326p;5444,5457p',1930)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (file,t)=>{if(!/^[a-z0-9._-]+$/.test(file))throw Error(file);await eval(load('sim'))(\"umask 077; cat > \"+file+\" <<'__SIMP__'\\n\"+t.trimEnd()+\"\\n__SIMP__\")}","# Shorter arguments for Planar v2\n\nThe links refer to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same proposals apply to [Planar v3](archive/20261213T145302Z/planar.pdf), whose only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and formalization inputs remain unchanged.\n\nThe largest saving comes from [one stopping argument for several paths](#stop-also-at-marked-visits-in-sections-1420). It controls the cost and motion between arbitrarily marked visits. In the proof of Theorem 20.1 it disposes of the arrays with large variation before any array is counted.\n\nThree further changes simplify the geometry at [a switch](#follow-the-second-path-in-lemma-113), the [prescribed crossings](#use-one-conditioning-event-per-box-in-proposition-291) and the [choice of radii](#choose-one-deterministic-list-in-section-31). The [balance estimate](#integrate-out-the-lag-in-proposition-83) works at finite length. Comparing [nearby tilts](#compare-the-centers-and-scales-together-in-section-23) improves the Hölder exponent obtained from the same approximation error.\n\nThese are proposed replacement arguments, conditional on the cited inputs. The hypotheses and fluctuation estimates of Theorem A stay the same."]
  3325	
  3326	\subsection{A common Brownian comparison}
  3327	
  3328	\begin{proposition}\label{j:BM}
  3329	Assume Theorem~\ref{h:response}. For some~$\chi>0$ and all sufficiently large~$n$, uniformly in~$|t|,|x|\le1$, we have
  3330	\begin{equation}\label{j:compare}
  3331	 \left|\mathcal H_n(x)-J(x,\sqrt{2\Gamma}\,\Bw)\right|\le C n^{-\chi}\,.
  3332	\end{equation}
  3333	Moreover~$0<c\le\Gamma\le C$ uniformly in~$n,t$.
  3334	\end{proposition}
  3335	
  3336	\begin{proof}
  3337	Use~\eqref{j:match}. For either process restrict to~$|Y|\le R=(\log n)^D$ with expected error~$O(n^{-1})$ by~\eqref{j:out} for~$D$ large. Recall the upper bound on~$\Gamma$ in Lemma~\ref{h:kappa}.
  3338	
  3339	Round each~$WY$ down to the grid of spacing~$\lceil n^{-\beta/2}W\rceil$ based at zero. At each occupied point keep the least price~$\mathcal K(Y)-xY$ among the assigned sites. Only the profile evaluation moves, with expected error at most~$C(1+R)^{1/4}n^{-\beta/8}$ by~\eqref{g:holder}. There are at most~$n^\beta$ occupied points with spacing at least~$s_*$. Condition on prices and~$N$, multiply prices by~$Q$ and apply Proposition~\ref{h:gauss}. Brownian scaling gives the approximation since~$\Gamma$ is common over~$N,q$.
  3340	
  3341	\step{Why the variance is bounded away from zero}
  3342	Without the Brownian input the flat crossing has a strictly positive mean excess. At~$x=0$ the function~$\mathcal H
… [3216 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:43:35</summary>

````text
<current_time_reminder>It is 2026-12-13 16:43:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:44:04*

````text
exec
await eval(load('simrev'))("stopping",[["## Stop also at marked visits in Sections 14–20","## Stopping at marked visits"],["The stopping argument in [Proposition 18.4]", "In Sections 14–20 one can use the stopping argument of [Proposition 18.4]"],["2439) works before the doubling theorem.", "2439) even before the doubling theorem."],["The total negative part is at most","The sum of the negative parts is at most"],["Rounding heights down then adds", "Rounding the transverse positions down then adds"],[String.raw`Use $k$ paths and $m=\lfloor\gamma k\rfloor$ marks per path,`,String.raw`Erase loops and mark the first visits at the cuts as in the paper. Use $k$ paths and $m=\lfloor\gamma k\rfloor$ segments per path,`],["The starts cost at most", "The starts allow at most"],["The ordered partition count", "The partition count for the ordered columns"]]);await eval(load("simrev"))("twice",[[" This change saves little space. Theorem 21.1 is worth keeping for the separate conclusions on concentration and shared edges.",""]])
store("simbase2",load("simbase2").replace("The largest saving comes from [one stopping argument for several paths](#stop-also-at-marked-visits-in-sections-1420). It controls the cost and motion between arbitrarily marked visits. In the proof of Theorem 20.1 it disposes of the arrays with large variation before any array is counted.", "A [single stopping argument](#stopping-at-marked-visits) controls the cost and transverse motion of several paths between arbitrarily marked visits. It replaces separate counting arguments in Sections 16, 17 and 20. In Theorem 20.1 it rules out large variation before we count any arrays."))
await eval(load('simpwrite'))('curv.md',String.raw`## Compare the centers and scales together in Section 23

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

gives $\int_a^b a_0=f'(b)-f'(a)$ on passing to the limit. Invert $f'=(g')^{-1}$ as in (23.16). Only the base point $p$ enters the strip comparison. No regularity of the approximating family in $p$ is required.`)
store('simassembled2',await eval(load('simasm'))("working.md",[...load('simparts2'),'scope'],load('simbase2')));await eval(load("sim"))("python3 validate.py working.md; python3 pageref.py;head -15 working.md; wc -w working.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:





18 headings, 63 links, 52 identical cross-version source ranges, 478 expressions
All expressions passed TeX in draft mode.
1145–1207 Pages 26–27 [26, 27]
1482–1566 Pages 34–36 [34, 35, 36]
2084–2098 Page 48 [48]
2481–2492 Page 57 [57]
3000–3008 Page 69 [69]
3295–3324 Pages 75–76 [75, 76]
3394–3432 Page 78 [78]
4739–4955 Pages 109–113 [109, 110, 111, 112, 113]
5521–5569 Pages 127–128 [126, 127, 128]
# Shorter arguments for Planar v2

The links refer to the [source](archive/20261213T142141Z/planar.tex) of the [129-page second draft](archive/20261213T142141Z/planar.pdf). The same proposals apply to [Planar v3](archive/20261213T145302Z/planar.pdf), whose only change is the removal of [four repeated lines](archive/20261213T142141Z/planar.tex#L4956-L4959). The manuscripts and formalization inputs remain unchanged.

A [single stopping argument](#stopping-at-marked-visits) controls the cost and transverse motion of several paths between arbitrarily marked visits. It replaces separate counting arguments in Sections 16, 17 and 20. In Theorem 20.1 it rules out large variation before we count any arrays.

Three further changes simplify the geometry at [a switch](#follow-the-second-path-in-lemma-113), the [prescribed crossings](#use-one-conditioning-event-per-box-in-proposition-291) and the [choice of radii](#choose-one-deterministic-list-in-section-31). The [balance estimate](#integrate-out-the-lag-in-proposition-83) works at finite length. Comparing [nearby tilts](#compare-the-centers-and-scales-together-in-section-23) improves the Hölder exponent obtained from the same approximation error.

These are proposed replacement arguments, conditional on the cited inputs. The hypotheses and fluctuation estimates of Theorem A stay the same.

## Stopping at marked visits

In Sections 14–20 one can use the stopping argument of [Proposition 18.4](archive/20261213T142141Z/planar.tex#L2391-L2439) even before the doubling theorem. Restarting at marked visits gives the variation estimate at the same time. This replaces the counting argument of Lemma 16.1 in both its uses and removes the large-variation case from Theorem 20.1.

### A bound for several paths
4880 working.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:44:04</summary>

````text
<current_time_reminder>It is 2026-12-13 16:44:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:44:11*

````text
exec
text([load("checkPmap2"),load("epfile"),load("simplroot")]);await eval(load("b"))("ls -lh out/pagemap/PLANAR.md; cmp out/pagemap/PLANAR.md /home/scott/FPP-fluctuations/research/PLANAR.md || true; rg 'newlabel\\{(x:many|x:typical|x:preserve|s:fail|s:stripbd|i:equal|j:dual|g:holder|k:crowd|u:timeR|d:amp|u:penmin|j:match)' freeze/v3/planar.aux");await eval(load("ep"))("sed -n '48,78p;112,133p;152,165p;177,202p' checks/registry.py")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["set -eu\ncd research\npython3 - <<'PY'\nfrom pathlib import Path\nfrom collections import defaultdict, Counter\nimport re, gzip, subprocess, hashlib\nold=Path('archive/20261213T142141Z/planar.tex')\ncur=Path('archive/20261213T145302Z/planar.tex')\nbase=Path('archive/20261213T124127Z/planar.tex')\na=old.read_text().splitlines(); b=cur.read_text().splitlines()\nassert b==a[:4955]+a[4959:]\ns=Path('PLANAR.md').read_text()\nassert 'Lines in Planar v2' not in s\np=Path('/home/scott/FPP-exponents/endpoint/checks/book/out/pagemap/planar.pdf')\nassert p.read_bytes()==cur.with_suffix('.pdf').read_bytes()\nassert p.with_suffix('.tex').read_bytes()==cur.read_bytes()\ndef pages(num):\n st=set()\n for n in num.split(', '):\n  ends=list(map(int,n.split('–')))\n  st.update(range(ends[0],ends[-1]+1))\n return st\ninks=defaultdict(set)\nwith gzip.open(p.with_suffix('.synctex.gz'),'rt') as f:\n for l in f:\n  if l.startswith('{'):sheet=int(l[1:])\n  if l.startswith('x1,'):\n   num=int(l[3:l.index(':')])\n   y=int(l.split(',')[-1])\n   if 3900000<y<48800000:inks[num].add(sheet)\ncnt=Counter()\nnums=[]\nfor line in s.splitlines():\n if not re.match(r'\\| \\d+ \\| ',line):continue\n cols=line.split('|')[1:-1]\n assert len(cols)==5,line\n nums.append(int(cols[0]))\n for src,col in zip([base,cur],cols[1:3]):\n  t=re.fullmatch(r'\\s*\\[([0-9–]+)\\]\\((.+?)#L(\\d+)(?:-L(\\d+))?\\)\\s*',col)\n  assert t and t[2]==str(src),col\n  assert [int(t[3]),int(t[4] or t[3])]==[min(pages(t[1])),max(pages(t[1]))],col\n  cnt[str(src)]+=1\n page_set=set()\n for lo,hi in re.findall(str(cur)+r'#L(\\d+)(?:-L(\\d+))?',line):\n  for k in range(int(lo),int(hi or lo)+1):page_set.update(inks[k])\n assert page_set==pages(cols[3].strip()),(cols,page_set)\nassert nums==list(range(1,19))+list(range(1,30))\nprint('Checked both sources and printed page ranges for all',len(nums),'entries',cnt)\nprint('Total source links (incl. background & secondary references)',len(re.findall(r'\\.tex#L',s)))\nPY\ngit diff --stat\ngit diff --check","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)","/home/scott/FPP-exponents/endpoint/checks/book/audit/simplify-v2"]
-rw-r-----+ 1 scott scott 16K Dec 13 15:00 out/pagemap/PLANAR.md
out/pagemap/PLANAR.md /home/scott/FPP-fluctuations/research/PLANAR.md differ: byte 543, line 3
\newlabel{u:timeR}{{6.5}{19}{}{equation.115}{}}
\newlabel{u:penmin}{{8.5}{25}{From free paths to strip crossings}{equation.156}{}}
\newlabel{s:fail}{{10.4}{30}{Local estimates in a strip}{equation.194}{}}
\newlabel{s:stripbd}{{10.5}{31}{}{equation.196}{}}
\newlabel{d:amp}{{18.9}{55}{}{equation.338}{}}
\newlabel{g:holder}{{19.16}{61}{}{equation.370}{}}
\newlabel{k:crowd}{{20.1}{61}{}{proposition.373}{}}
\newlabel{j:dual}{{23.3}{75}{Brownian boundary data and the second derivativ
… [7941 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:44:11</summary>

````text
<current_time_reminder>It is 2026-12-13 16:44:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:44:17*

````text
exec
await eval(load('vs'))('2060,2099p;2481,2494p;3295,3325p',2980);await eval(load('b'))('git status -sb --untracked-files=no | head; diff -u out/pagemap/PLANAR.md /home/scott/FPP-fluctuations/research/PLANAR.md | head -15',650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

  2060	For a compact interval~$Y$ let
  2061	\begin{equation*}
  2062	 \mathcal Z_Y=\{x:\mathcal A_1(x,y)=0\text{ for some }y\in Y\}\,.
  2063	\end{equation*}
  2064	This set is closed by~\eqref{n:nonneg} and compactness of~$Y$.
  2065	
  2066	\begin{lemma}\label{n:ind}
  2067	For two separated compact intervals~$I,J$ the events of~$\mathcal Z_Y$ hitting~$I,J$, respectively, are independent.
  2068	\end{lemma}
  2069	
  2070	\begin{proof}
  2071	The minima in~\eqref{n:pen} converge jointly in law to
  2072	\begin{equation*}
  2073	 S(I,Y)=\min_{x,y}\big\{\mathcal A_1(x,y)+M\dist(x,I)+M\dist(y,Y)\big\}
  2074	\end{equation*}
  2075	and its counterpart for~$J$. Indeed~\eqref{n:coerc} gives tightness of minimizing endpoints. In a realization of closed-set convergence every limit of optimizers is optimal by the two approximation properties and continuity of penalties. By~\eqref{n:nonneg} the minimum vanishes exactly on a hit.
  2076	
  2077	Take~$\delta\downarrow0$ through common continuity levels. On the event that both discrete minima are at most~$\delta$, up to probability vanishing as~$n\to\infty$ then~$\delta\downarrow0$, both are at least~$-\delta$ and their starts are in the neighborhoods of Lemma~\ref{n:nomeet}, by nonnegativity in the limit and the penalties. By that lemma the paths are disjoint up to another vanishing probability. They witness disjoint occurrence, so
  2078	\begin{equation*}
  2079	 \PP(S(I,Y)=S(J,Y)=0)\le\PP(S(I,Y)=0)\PP(S(J,Y)=0)\,.
  2080	\end{equation*}
  2081	Positive association gives the reverse inequality.
  2082	\end{proof}
  2083	
  2084	\begin{lemma}\label{n:finite}
  2085	If there is no deterministic pair~$(x,y)$ with~$\mathcal A_1(x,y)=0$ almost surely, then~$\mathcal Z_Y$ is locally finite almost surely and contains no fixed point with positive probability. The same holds for the projection on the terminal face with a bounded closed starting interval.
  2086	\end{lemma}
  2087	
  2088	\begin{proof}
  2089	Each~$x$ is missed with positive probability. Indeed for any~$y\in Y$ the cost at~$(x,y)$ has positive probability of being positive, hence so does its infimum on some compact neighborhood by lower semicontinuity. Use a finite cover and positive association of misses.
  2090	
  2091	If some fixed~$x$ is hit with probability~$p_0>0$, enlarge~$Y$ to~$Y+[-1,1]$. By translation invariance any sequence of distinct points tending to~$x$ then has hitting probabilities at least~$p_0$ eventually. Pairwise independence by Lemma~\ref{n:ind} and a second moment bound give hits arbitrarily close almost surely. Closedness forces a hit at~$x$ almost surely for the enlarged interval, a contradiction.
  2092	
  2093	Each point thus has a closed neighborhood~$I_0$ with positive probability of being missed. Count by~$N_k$ the hits among its~$2^k$ equal subintervals. The indicators are pairwise independent by shrinking slightly and taking limits since fixed endpoints are missed alm
… [6121 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:44:18</summary>

````text
<current_time_reminder>It is 2026-12-13 16:44:18 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:44:20*

````text
exec
await eval(load('vs'))('3055,3083p;3090,3125p;3164,3182p;3291,3295p',2050)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  3055	\section{The response to separating two groups of starts}\label{h:sec}
  3056	
  3057	Return to the integrated comparison of Section~\ref{contacts}. Insert a function of the lag and move a whole group of points at once. We will see that, to leading order, the expected minimum changes as if a single Gaussian increment had been added to the prices of that group.
  3058	
  3059	\subsection{Layers and tilts}
  3060	
  3061	Fix~$|t|\le1$ and~$p=g'(t)$, with the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref{g:dual}. For large integers~$k$ and a fixed~$\zeta_*\in(0,1/100)$ we use the lengths, displacement and tilts
  3062	\begin{align}
  3063	 n&=k^{20}\,,\qquad L=k^{19}\,,\qquad Q=Q_n\,,\qquad W=W_n\,,\qquad d=\lfloor W_L\rfloor\,,\label{h:sizes}\\
  3064	 N&=mL\,,\qquad M=\lceil n^{1+\zeta_*}/L\rceil\,,\qquad M\le m<2M\,,\label{h:long}\\
  3065	 q&=p+x/Q\,,\qquad |x|\le1\,.\label{h:window}
  3066	\end{align}
  3067	The choice of powers makes the layers short enough that~$d/W$ tends to zero at a power rate, yet long enough to make the cost of joining layers negligible compared with~$Q$.
  3068	
  3069	We write~$Q_s(t')=R(s,t')$, $W_s(t')=Q_s(t')^2$ when the slope differs from~$t$. Uniformly for these tilts, for large~$n$,
  3070	\begin{equation}\label{h:tilts}
  3071	 |t_q-t|\le C u_n\,,\qquad
  3072	 Q_s(t_q)\asymp Q_s\quad(1\le s\le n)\,,\qquad
  3073	 Q_s(t_q)\le C\sqrt{s/n}\,Q\quad(s\ge n)\,.
  3074	\end{equation}
  3075	Indeed on each side of~$t$ an interval of length~$u_n$ has~$\varsigma$ mass comparable to~$1/Q$ by~\eqref{d:both}. Doubling increases it by a factor bounded away from one by Theorem~\ref{d:doubling}. Thus~$|t_q-t|\le C u_n$, so~$|t_q|\le5/4$. For~$s\le n$, $u_s\ge u_n$, hence the masses at radius~$u_s$ around~$t,t_q$ are comparable. For large~$s$ this gives~$s\dd_{t_q}(u_s)\asymp Q_s$ and the middle estimate follows by convexity at zero. Use compactness at bounded lengths and~\eqref{u:timeR} above~$n$.
  3076	
  3077	Divide the strip into~$m$ independent strips of length~$L$, called layers. Each joining column has two copies with vertical edges omitted. Allow a directed transition of cost zero from each exit to the entrance at the same height in the next layer. Ordinary edges are undirected. Call joining columns and exterior faces \emph{cuts}. Walks between cuts use just the intervening layers. Omitting transitions projects a walk to an ordinary lattice walk preserving cost and displacement.
  3078	
  3079	Write~$D_L^{(i)}$ for the distance across layer~$i$, $0\le i<m$. The layered profile is
  3080	\begin{equation}\label{h:layer}
  3081	 F(y)=\min_{y_0=y,\,y_1,\ldots,y_m}
  3082	 \ \sum_{i=0}^{m-1}\big(D_L^{(i)}(y_i,y_{i+1})-q(y_{i+1}-y_i)\big)\,.
  3083	\end{equation}
  3090	 \min I_B-\max I_A\ge n^{-a}W\,,
  3091	\end{equation}
  3092	and any real prices~$f_A,f_B$ on these sets. Put
  3093	\begin{align}
  3094	 U_A&=\min_{y\in I_A}\{f_A(y)+F(y)\}\,,&
  3095	 U_B&
… [4131 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:44:20</summary>

````text
<current_time_reminder>It is 2026-12-13 16:44:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:44:27*

````text
exec
await eval(load('b'))('rg -n "1/64|h:join|h:pinned|g:strip\\}|g:root\\}" freeze/v2/planar.tex | head -55',1970)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2526:\begin{lemma}\label{g:strip}
2558:For the strip upper bound apply Lemma~\ref{g:strip} at each pair with allowance~$C v^C Q_s$. The factor~$Q_s\ge c s^{1/4}$ absorbs the polynomial count per group since~$BW_s\le C s$. For bounded~$s$ use prescribed paths.
2572:by~\eqref{w:neg} and Lemma~\ref{g:strip}. A bounded change in rounding costs a bounded amount in probability for the free metrics by~\eqref{b:pres}.
2582:\begin{proposition}\label{g:root}
2658:For large~$w<W_N$ choose integer~$s\le N$ with~$W_s\asymp w$ by~\eqref{w:growth}. By Proposition~\ref{g:root} the first hits of column~$s$ lie within~$B W_s$ of the reference line for~$B=C_0 v$, outside probability~$C\exp(-c v^\omega)$. From either start join by a strip crossing to the hit of the other path and follow its suffix. Use the free lower bound for the old prefix. Linear terms cancel. If~$B u_s$ is small, Lemma~\ref{g:cost} and~\eqref{g:upper} give
2698:For small~$\eta\ge0$ the free expression inside braces is at least~$c_2|P(z)|/W_l-V$ with~$V$ of uniform exponential tail by Proposition~\ref{d:allwalk}. Let~$Z_\eta$ be its minimum. The positive parts of strip and free minima have bounded second moments by~\eqref{g:compact} at a central competitor. Thus~$|P(z)|/W_l\le C((Z_\eta)_++V)$ at the minimizer is tight. On bounded windows in these units Lemma~\ref{g:strip} holds simultaneously with error~$o_\PP(Q_l)$ by a polynomial union bound. Hence~$Z_0$ and the strip minimum differ by~$o(1)$ in mean by uniform integrability.
3168:\begin{equation}\label{h:pinned}
3169: 0\le S(x,y)+\ell_t(y-x)-T(x,y)\le C(s/L)L^{1/64}
3172:\begin{equation}\label{h:join}
3174:       \le C_{B,r} m L^{1/64}\le C_{B,r} n^{1/12}\,.
3179:Cut a free geodesic at first hits of the successive intermediate columns. Except with stretched exponentially small probability its length is at most~$Cs$ and all free distances in the resulting ball differ from their norms by at most~$C s^{3/4}$, by~\eqref{b:length},~\eqref{b:pres} and Proposition~\ref{b:ordinary}. The factor~$16$ allows for the enlarged intervals of Section~\ref{l:sec}, with~$(16N_*)^{3/4}=o(L)$. Subtract the support for the whole chord. Using a piece and both complementary parts, each piece's norm exceeds the support by at most~$C's^{3/4}=o(L)$. Thus each has absolute slope at most three by strict convexity. Apply Lemma~\ref{g:strip} with allowance~$L^{1/64}$ over polynomially many endpoints. Concatenate and use projection for the reverse bound.
3181:For~\eqref{h:join} cut a minimizing ordinary path in the ball of radius~$CN$ given by Proposition~\ref{g:root} and its proof. Subtract~$\psi(q)z_1+q z_2$. Testing the rounded endpoint of slope~$t_q$ gives total cost at most~$C N^{3/4}$ after subtraction by Proposition~\ref{b:ordinary} and Lemma~\ref{g:strip}. Repeat the argument over polynomially many starts. On exceptions use~\eqref{h:layer} and its moment bounds. Finally~$m L^{1/64}\le C n^{1/20+\zeta_*+19/1280}$.
3203
… [2018 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:44:27</summary>

````text
<current_time_reminder>It is 2026-12-13 16:44:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:44:37*

````text
exec
await eval(load('vs'))('2522,2534p;2582,2604p;3080,3088p',1350)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  2522	Indeed on the enlarged slope interval~$|e_t'|$ is bounded by~$C_{C_0}\dd_t(B u_s)/(B u_s)$, by the secant estimate just used and~\eqref{d:both}--\eqref{d:power}.
  2523	
  2524	A uniform stretched exponential tail means~$\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$ and fixed~$C,c,\omega>0$. We may decrease~$\omega$ at different uses. Write~$D(a,b)$ for the strip cost between~$a,b$ on opposite faces, $l=b_1-a_1\ge2$.
  2525	
  2526	\begin{lemma}\label{g:strip}
  2527	Uniformly over pairs with bounded physical slope, the difference~$D(a,b)-T(a,b)$ has a uniform stretched exponential tail.
  2528	\end{lemma}
  2529	
  2530	\begin{proof}
  2531	For~$l\ge C_1 v$ repeat Lemma~\ref{s:strip} from radius~$v$ at both ends. Sum~\eqref{s:fail} over dyadic~$r\ge c v$ at~$\delta=r^{-1/10}$. A return across distance~$l-2v$ would violate the upper bound~$O(v)$ between visits to the same ball for large~$C_1$. Prescribed end connections cost~$O(v)$ by~\eqref{b:pres} summed over~$O(v^2)$ vertices. For~$l<C_1 v$ use a prescribed path throughout.
  2532	\end{proof}
  2533	
  2534	Fix a reference line of slope~$t$ and denote by~$Y(x)$ the vertical offset of a site~$x$ from the line. In particular~$Y(y)-Y(x)=P(y-x)$. For~$s\ge2$ set
  2582	\begin{proposition}\label{g:root}
  2583	Uniformly in~$N$ and~$1\le s\le N$, for~$B\ge1$,
  2584	\begin{equation}\label{g:hits}
  2585	 \PP\left(
  2586	 \begin{array}{c}
  2587	 \text{some such path visits a site }z\text{ with}\\
  2588	 s\le z_1\le\min(2s,N)\,,\quad |P(z)|>B W_s
  2589	 \end{array}\right)\le C\exp(-c B^\omega)\,.
  2590	\end{equation}
  2591	All visits are included. Also
  2592	\begin{equation}\label{g:flat}
  2593	 \PP\big(|F_{N,p}(0)-N\psi(p)|>B Q_N\big)\le C\exp(-c B^\omega)\,.
  2594	\end{equation}
  2595	\end{proposition}
  2596	
  2597	\begin{proof}
  2598	For~\eqref{g:flat} use~\eqref{g:compact} at the central endpoint and Corollary~\ref{d:many}. At~$N=1$ the tilted cost is the horizontal weight.
  2599	
  2600	\step{Fixed angular tolerance}
  2601	A visit with~$|z|\ge r$ and angle to~$(1,t)$ above~$\delta>0$ costs probability at most~$C_\delta \exp(-c_\delta r^\omega)$. Indeed lengths are at most~$C_0 N+v$ outside probability~$C\exp(-c(N+v))$ by~\eqref{b:length} and~\eqref{b:pres}. For tilted paths first bound the terminal height by~$C_1 N+c_1 v$ in absolute value with the same type of error using~$\mv-|p|\ge\kappa$ as in Lemma~\ref{d:nonnegative}. Take~$c_1$ small so the resulting bound on raw cost suffices.
  2602	
  2603	This proves the claim for~$r>2C_0N$. Otherwise impose the tests of Section~\ref{s:tests} at zero at each dyadic radius~$s\in[c_2 r,C_3 N]$, with tolerance~$s^{-1/10}$. Choose~$C_3$ so that the last ball contains the paths. The width restriction holds and errors sum as required. For tilted paths the terminal norm minus support is at most~$C N^{9/10}$ by comparison with the rounded central chord. Thus the terminal direction approaches t
… [1056 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:44:37</summary>

````text
<current_time_reminder>It is 2026-12-13 16:44:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:02*

````text
exec
await eval(load('simpwrite'))('join.md',String.raw`## Bound the cost of any subset of cuts

[Pages 75–76, lines 3295–3324](archive/20261213T142141Z/planar.tex#L3295-L3324). One extension of [Lemma 22.2](archive/20261213T142141Z/planar.tex#L3164-L3182) gives the full estimate (23.8), with no change to the averaging interval.

In the profile bound (22.13) allow $M\le m<3M$, keeping $q$ as in (22.3). This still gives $mL\le N_*$ for large $n$. Impose only a subset $\mathcal C$ of the internal layer cuts. Between successive retained cuts use an ordinary strip, omitting vertical edges at its two faces. Couple all these profiles $F^{\mathcal C}$ by common edge weights. For every fixed $B,r$ in the lemma,

$$
\left\|\max_{\mathcal C}\max_{|y|\le n^B}
\frac{F^{\mathcal C}(y)-F_{mL,q}(y)}{1+|\mathcal C|}\right\|_{L^r}
\le C_{B,r}L^{1/64}.
$$

Projection gives the lower bound zero. In the proof of (22.13) mark the first visits of an ordinary minimizer to **all** internal cuts, together with the actual endpoints. The same proof bounds the absolute slopes of consecutive chords by three. Every chord with intermediate marks omitted has slope a weighted average of these. Apply [Lemma 19.1](archive/20261213T142141Z/planar.tex#L2526-L2532) at allowance $L^{1/64}$ to all pairs of sites of bounded slope on distinct cuts in the prescribed balls. There are polynomially many pairs. For any choice of cuts, concatenate just $1+|\mathcal C|$ strip crossings. The tilt telescopes. On the common exceptional event, all profiles lie between the ordinary and fully layered values, so the same moment bounds apply.

Now $n=kL$, $N=mL$ with $M\le m<2M$ and $m+k<3M$. The profile in length $n+N$ with the single cut at $n$ has value $V_N^*$ at zero, since the two strips use disjoint edge sets. Its expected excess is at most $2CL^{1/64}\le C'n^{1/16}$. This proves Lemma 23.2. The response theorem is still used only on its original range.`)
store('simassembled2',await eval(load('simasm'))("working.md",[...load('simparts2'),'scope'],load('simbase2')));await eval(load("sim"))("python3 validate.py working.md; python3 pageref.py;wc -w working.md;rg -n 'n\\^\\{1/12\\}|(averaging|weaker|layered)' working.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.8 seconds
Output:



18 headings, 64 links, 53 identical cross-version source ranges, 480 expressions
All expressions passed TeX in draft mode.
1145–1207 Pages 26–27 [26, 27]
1482–1566 Pages 34–36 [34, 35, 36]
2084–2098 Page 48 [48]
2481–2492 Page 57 [57]
3000–3008 Page 69 [69]
3295–3324 Pages 75–76 [75, 76]
3394–3432 Page 78 [78]
4739–4955 Pages 109–113 [109, 110, 111, 112, 113]
5521–5569 Pages 127–128 [126, 127, 128]
4960 working.md
200:[Pages 75–76, lines 3295–3324](archive/20261213T142141Z/planar.tex#L3295-L3324). One extension of [Lemma 22.2](archive/20261213T142141Z/planar.tex#L3164-L3182) gives the full estimate (23.8), with no change to the averaging interval.
210:Projection gives the lower bound zero. In the proof of (22.13) mark the first visits of an ordinary minimizer to **all** internal cuts, together with the actual endpoints. The same proof bounds the absolute slopes of consecutive chords by three. Every chord with intermediate marks omitted has slope a weighted average of these. Apply [Lemma 19.1](archive/20261213T142141Z/planar.tex#L2526-L2532) at allowance $L^{1/64}$ to all pairs of sites of bounded slope on distinct cuts in the prescribed balls. There are polynomially many pairs. For any choice of cuts, concatenate just $1+|\mathcal C|$ strip crossings. The tilt telescopes. On the common exceptional event, all profiles lie between the ordinary and fully layered values, so the same moment bounds apply.
369:Fable and Neon XHigh each reviewed the TeX source through Section 31. Both found the lag identity and identified results outside the direct proof of Theorem A. Fable suggested combining the estimates on cells and paths. The marked stopping argument above develops this suggestion for several paths. Neon proposed following the second prefix, using one strength of conditioning and exploiting the layered comparison at the join. The proofs above incorporate further changes, including the test of the unchanged interval in Section 29 and the deterministic selection in Section 31.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:03</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:10*

````text
exec
await eval(load('b'))('rg "newlabel\\{(h:window|h:long|h:join|h:repair|g:strip|d:price|s:forward|d:nonnegative|k:variation|k:prod|v:switch|v:main|e:sampler|i:conditions|x:first|k:separation|j:join|u:det|u:tight|c:shift|w:caps|w:cells|u:RA|j:single|s:strip)" freeze/v3/planar.aux');await eval(load('ff'))("git status --porcelain --branch; git log -1 --oneline origin/main; git remote get-url origin | sed -E 's#(https?://)([^@]+)@#\\1***@#'");text(load('covsimp'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\newlabel{c:shift}{{3.6}{12}{}{proposition.65}{}}
\newlabel{u:RA}{{6.3}{19}{Comparison between lengths and directions}{equation.112}{}}
\newlabel{u:tight}{{8.2}{25}{}{proposition.162}{}}
\newlabel{u:det}{{8.3}{26}{}{proposition.165}{}}
\newlabel{s:forward}{{10.2}{30}{The direction of a path at a contact}{equation.189}{}}
\newlabel{s:strip}{{10.1}{31}{}{proposition.195}{}}
\newlabel{s:stripbd}{{10.5}{31}{}{equation.196}{}}
\newlabel{w:caps}{{14.3}{44}{}{proposition.279}{}}
\newlabel{w:cells}{{14.4}{44}{}{proposition.281}{}}
\newlabel{d:nonnegative}{{18.2}{54}{}{proposition.330}{}}
\newlabel{d:price}{{18.10}{55}{A bound for all walks from a cell}{equation.339}{}}
\newlabel{g:strip}{{19.1}{58}{}{proposition.354}{}}
\newlabel{k:prod}{{20.3}{62}{How many disjoint crossings can be cheap?}{equation.377}{}}
\newlabel{k:product}{{20.6}{64}{}{equation.384}{}}
\newlabel{k:variation}{{20.6}{64}{}{proposition.386}{}}
\newlabel{h:long}{{22.2}{71}{Layers and tilts}{equation.420}{}}
\newlabel{h:window}{{22.3}{71}{Layers and tilts}{equation.421}{}}
\newlabel{h:repair}{{22.2}{73}{}{proposition.434}{}}
\newlabel{h:join}{{22.13}{73}{}{equation.436}{}}
\newlabel{j:join}{{23.2}{75}{}{proposition.454}{}}
\newlabel{j:single}{{23.8}{75}{}{equation.455}{}}
\newlabel{i:conditions}{{24.4}{84}{Matching conditions}{proposition.506}{}}
\newlabel{e:sampler}{{26.2}{94}{}{proposition.570}{}}
\newlabel{v:main}{{29.1}{109}{}{proposition.661}{}}
\newlabel{v:switch}{{29.3}{113}{}{proposition.683}{}}
\newlabel{x:first}{{31.3}{124}{First successful radius}{proposition.741}{}}

## main...origin/main
5c90f3b Verify Planar v3 and Growth v3 against Bitcoin block 979994
https://github.com/scottnarmstrong/FPP-fluctuations.git

async()=>await eval(load('sim'))("python3 - <<'PY'\n"+String.raw`from pathlib import Path
import json,re,collections
n=5635
for name in ['fable','neon']:
 tx=Path(name+'/planar.tex').read_text().splitlines(); see=set(); pdf=set(); calls=[]; errors=[]; total=0; last=''; state=''
 for line in open(name+'.jsonl'):
  try:d=json.loads(line)
  except ValueError:continue
  total+=1
  if name=='fable':
   if d.get('type')=='system' and d['subtype']=='init':print(name,d['model'])
   if d.get('type') in ['user','assistant']:
    for sub in d['message']['content']:
     if sub['type']=='tool_use':
      a=sub['input'];calls.append((sub.get('name'),a.get('offset',0),a.get('limit',0)))
     if sub['type']!='tool_result':continue
     if sub.get('is_error'):errors.append(str(sub['content'])[:132])
     if isinstance(sub['content'],str):
      for l in sub['content'].splitlines():
       m=re.match(r'(\d+)\t(.*)',l)
       if m and int(m[1])<=n and tx[int(m[1])-1]==m[2]:see.add(int(m[1]))
   if d.get('type')=='result':state=d.get('subtype')
  else:
   if d.get('event')=='init':print(name,d['init']['model'])
   if d.get('event')=='step_update':
    ev=d['step_update'];last=(ev.get('step_index'),ev.get('step_type'),ev.get('state'))
    if
… [793 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:10</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:10 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 16:45:15 UTC

I found a way to keep the full \(n^{1/16}\) estimate in Lemma 23.2. The proof of Lemma 22.2 already controls the slope between any two cuts, so we can charge only for the cuts we use. The original averaging interval stays intact. The same section also gives a better curvature estimate by comparing nearby tilts at the same length.

*Tool call — 2026-12-13 16:45:20*

````text
exec
await eval(load("epedit"))("checks/registry.py",s=>s.replace("all 47 revisions requested for proof checking. The [separate lattice pins]", "all 47 revisions requested for proof checking. A [note on proof simplifications](SIMPLIFICATIONS.md) gives shorter arguments for Planar v2 and v3. The [separate lattice pins]"))
await eval(load("ff"))("set -eu; test ! -f research/SIMPLIFICATIONS.md; install -m 0644 "+load('simplroot')+"/working.md research/SIMPLIFICATIONS.md; python3 - <<'PY'\nfrom pathlib import Path\np=Path('research/PLANAR.md');s=p.read_text();line='The formalization pins are separate.';assert s.count(line)==1 and 'SIMPLIFICATIONS.md' not in s;p.write_text(s.replace(line,line+' A [separate note](SIMPLIFICATIONS.md) proposes shorter proofs, including the choices of boxes in Section 29 and radii in Section 31.'))\nPY")
await eval(load("registrysync"))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:



55 versions, 24 batches, 55 direct confirmations
55 PDF and TeX pairs checked. 55 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
55 PDF and TeX pairs checked. 55 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M PLANAR.md
 M README.md
?? SIMPLIFICATIONS.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:21</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:21 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:27*

````text
exec
await eval(load("ff"))(load('checkPmap2'));await eval(load("ff"))(load("ffchecklinks").replace("'GUIDE.md'","'SIMPLIFICATIONS.md','GUIDE.md'"));await eval(load("ff"))("git diff --stat;git status --short;git diff --check;git add -- research/SIMPLIFICATIONS.md && git diff --cached --check; git diff -- research/README.md research/PLANAR.md |grep -E '^[+-]' | cut -c1-800; wc -l research/SIMPLIFICATIONS.md; sha256sum research/SIMPLIFICATIONS.md");await eval(load('covsimp'))()

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:

Checked both sources and printed page ranges for all 47 entries Counter({'archive/20261213T124127Z/planar.tex': 47, 'archive/20261213T145302Z/planar.tex': 47})
Total source links (incl. background & secondary references) 118
 research/PLANAR.md | 2 +-
 research/README.md | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

SIMPLIFICATIONS.md 58
GUIDE.md 49
README.md 322
GROWTH.md 53
PLANAR.md 124
AUDIT.md 5
All local targets and source ranges exist

 research/PLANAR.md | 2 +-
 research/README.md | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 M research/PLANAR.md
 M research/README.md
?? research/SIMPLIFICATIONS.md
--- a/research/PLANAR.md
+++ b/research/PLANAR.md
-The two tables compare the passages that prompted the 47 comments with the revised arguments. Each table follows the order of the corresponding reading notes. Page numbers refer to the printed pages of v3 and include the additional references in the last column. The [archive](README.md) records the digests and timestamp receipts. The formalization pins are separate.
+The two tables compare the passages that prompted the 47 comments with the revised arguments. Each table follows the order of the corresponding reading notes. Page numbers refer to the printed pages of v3 and include the additional references in the last column. The [archive](README.md) records the digests and timestamp receipts. The formalization pins are separate. A [separate note](SIMPLIFICATIONS.md) proposes shorter proofs, including the choices of boxes in Section 29 and radii in Section 31.
--- a/research/README.md
+++ b/research/README.md
-- For the square lattice begin with [planar.pdf](archive/20261213T145302Z/planar.pdf) or its [planar.tex](archive/20261213T145302Z/planar.tex) source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [source map for Sections 24–31](PLANAR.md) lists all 47 revisions requested for proof checking. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.
+- For the square lattice begin with [planar.pdf](archive/20261213T145302Z/planar.pdf) or its [planar.tex](archive/20261213T145302Z/planar.tex) source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [source map for Sections 24–31](PLANAR.md) lists all 47 revisions requested for proof checking. A [note on proof simplifications](SIMPLIFICATIONS.md) gives shorter arguments for Planar v2 and v3. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.
371 research/SIMPLIFICATIONS.md
bca66f089af5a86cbbef8f86f2139ace23c282142049bed13f75cd55c37f0a46  research/SIMPLIFICATIONS.md

fable claude-fable-5-2
2179 events; 5635 lines matching response 25 tools; last [('Read', 5211, 215), ('Read', 5426, 210)]  
… [257 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:28</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:34*

````text
exec
await eval(load('sim'))('rg -n "^#|^(\\*\\*)?(Scope|Caveat|Limit|Warning|I did not|Errors|Gap)" fable-simplifications.md neon-simplifications.md | cut -c1-240',1650);await eval(load('ff'))("git diff --stat HEAD; git remote -v | cut -d' ' -f1 | cut -d '\t' -f1 | head -2; git log -1 --pretty=oneline; git status -sb")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

neon-simplifications.md:7:## Part 1: Ready Replacements (Ranked by Improvement)
neon-simplifications.md:9:### 1. Direct heavy-edge replacement along $\pi_2$ for Lemma `s:detour` (Section 11.3)
neon-simplifications.md:63:### 2. Single-strength (0/1) feedback control and dropping interior curve tracking in Section 29 (`v:sec`, Proposition `v:main`)
neon-simplifications.md:110:### 3. Direct fixed-shift comparison eliminating the $\xi$-perturbed lag problem in Proposition `u:det` (Section 8.3)
neon-simplifications.md:144:### 4. Unifying Lemma `a:separate` (Section 21.3) with Lemma `o:cylinder` item 1 (Section 27.2), and pruning unused Theorem `a:main`
neon-simplifications.md:169:### 5. Unifying the slope-contraction / triangular-integral Jensen lemma between `g:root` (Section 19.2) and `l:contract` (Section 25.3)
neon-simplifications.md:200:### 6. Staying in layered strips throughout Section 23 (`j:sec`) to eliminate Lemma `j:join`
neon-simplifications.md:231:## Part 2: Incomplete Proposals
neon-simplifications.md:238:## Part 3: Most Tempting Failed Shortcuts (and Where Each Fails)
neon-simplifications.md:269:## Part 4: Mathematical Soundness Report
neon-simplifications.md:275:## Coverage Record
fable-simplifications.md:1:# Simplification search for "Fluctuations and curvature in planar FPP" (Planar v2)
fable-simplifications.md:5:## A. Ready replacements, ranked
fable-simplifications.md:7:### A1. Finite-n form of the balance step in Proposition `u:det` (lines 1145–1210)
fable-simplifications.md:34:### A2. Results off the dependency chain of Theorem A
fable-simplifications.md:45:### A3. One strip-comparison lemma instead of two
fable-simplifications.md:55:### A4. State the monotone conditional sampler once
fable-simplifications.md:61:## B. Optional reorganisation (not fully written out)
fable-simplifications.md:70:## C. Possible mathematical problems
fable-simplifications.md:83:## D. Tempting shortcuts that fail, with the first failure point
fable-simplifications.md:107:## E. Coverage

 research/PLANAR.md          |   2 +-
 research/README.md          |   2 +-
 research/SIMPLIFICATIONS.md | 371 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 373 insertions(+), 2 deletions(-)
origin
origin
5c90f3b568a73f2a0198ccf8a27bdd258f16f196 Verify Planar v3 and Growth v3 against Bitcoin block 979994
## main...origin/main
 M research/PLANAR.md
 M research/README.md
A  research/SIMPLIFICATIONS.md

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:34</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:40*

````text
exec
await eval(load('sim'))("sed -n '61,117p' fable-simplifications.md;sed -n '269,283p' neon-simplifications.md",1350);await eval(load('ff'))(`python3 - <<'PY'
from pathlib import Path
p=Path("research/PLANAR.md")
s=p.read_text()
a="The formalization pins are separate. A [separate note](SIMPLIFICATIONS.md) proposes shorter proofs, including the choices of boxes in Section 29 and radii in Section 31."
assert a in s
p.write_text(s.replace(a,"The formalization pins are separate.\\n\\nThe [simplification note](SIMPLIFICATIONS.md) proposes shorter arguments for choosing boxes in Section 29 and radii in Section 31."))
PY
git diff --check HEAD; git status --short`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1652)
Total output lines: 60

## B. Optional reorganisation (not fully written out)

**Unify the two "all walks from a cell" layers.** `w:cells`/`w:loc` (1955–1977) with `z:count` (2106–2121) duplicate `d:allwalk` (2395–2439) with `k:variation` (2793–2815) in a different unit system.

- The proof of `d:allwalk` only needs linear coercivity of the reduced norm: the threshold 20a = 20D^{4/5} is far below c·D. So it runs verbatim in the units of `w:regime` with the secant form.
- First failure of a naive merge: before `d:doubling` the tangent-reduced norm need not be coercive on both sides. The switch from secant to tangent costs |x| in reduced units, which is the same order as the main term. The unified lemma must therefore carry a hypothesis of the form "reduced norm ≥ c|x| − Cr".
- `z:count` is also applied to independent limit copies at lines 2141–2145. Either keep it for that use, or prove the variation bound before passing to the limit.
- Net saving is about 40 lines. I rate it optional because it adds a hypothesis to a central lemma.

## C. Possible mathematical problems

None found. In particular I checked:

- the exponent arithmetic in `f:shrink`, `h:join`, `h:gauss`, `m:units`, `m:close`, and the final iteration (`j:log`);
- the endpoint accounting in `i:tel`;
- the law preservation in `c:shift` and `i:fill`;
- the invariances in `x:decision` and `x:first`;
- the record construction `u:reg`;
- the supporting-line argument for `u:vert`.

The intricate deterministic comparisons in §§27–30 were read for consistency, not re-derived line by line.

## D. Tempting shortcuts that fail, with the first failure point

1. **Pigeonhole thresholds (as in `e:make`) instead of the rate function in §4.** `r:onevstwo` needs the cost of an extra saving Mh to be at most bh/100 at the level −log P ≈ bh with b→0. Without convexity one can find a threshold with small increment, but cannot place it at that level: the Gaussian bound cS²/ℓ is too weak a floor, and the best level reachable has b far above 1. Convexity of I_v, and hence `r:tube`, is doing real work.

2. **A single pass in §§10–13.** Constant m needs Σ_j δ_{2^j}^{1/5} < ∞ over dyadic radii, which requires a > 20 in (𝖢_a). `r:initial` cannot give K above about 1/4, since `r:cover` forces η ≳ (log n)^{−1/2}. Using only the deterministic tests 𝒢_n forces m ≳ log n. Then the recursion of `f:firstwidth` has factors 1−ε/M(l) with M ≳ l, and their product over l/log l steps does not decay. Decay needs M = o(l/log l).

3. **Avoiding the second pass after `f:initial`.** Several later uses need only super-polylog decay of W/n, which `f:initial` gives. But `n:nomeet` (2050–2055) and the end …302 tokens truncated…ula `p:pinchange` then has an error of order E[(D(k,a−m) − D(k,a))²], which is not small compared with b_*. The soft pin gives λ²m².

8. **Ramsey or Menger instead of fractional covers in `a:net`.** Exception
… [2493 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:40</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:45*

````text
exec
await eval(load("ff"))(load('checkPmap2'));await eval(load("ff"))(load("ffchecklinks").replace("'GUIDE.md'","'SIMPLIFICATIONS.md','GUIDE.md'"));await eval(load('sim'))('python3 validate.py /home/scott/FPP-fluctuations/research/SIMPLIFICATIONS.md && cmp working.md /home/scott/FPP-fluctuations/research/SIMPLIFICATIONS.md');await eval(load("ffpush"))("Record proposed proof simplifications for Planar v2 and v3")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.7 seconds
Output:

Checked both sources and printed page ranges for all 47 entries Counter({'archive/20261213T124127Z/planar.tex': 47, 'archive/20261213T145302Z/planar.tex': 47})
Total source links (incl. background & secondary references) 118
 research/PLANAR.md | 2 ++
 research/README.md | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

SIMPLIFICATIONS.md 58
GUIDE.md 49
README.md 322
GROWTH.md 53
PLANAR.md 124
AUDIT.md 5
All local targets and source ranges exist

18 headings, 64 links, 53 identical cross-version source ranges, 480 expressions
All expressions passed TeX in draft mode.

 research/PLANAR.md          |   2 +
 research/README.md          |   2 +-
 research/SIMPLIFICATIONS.md | 371 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 374 insertions(+), 1 deletion(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   c3c40af..5ff7133  HEAD -> main
5ff71335c90b0aa17f03e3de9683eb4dccd9eab2
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:48</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 16:45:53*

````text
exec
await eval(load("ff"))(load("checkboth"));await eval(load("ff"))("set -eu; git show origin/main:research/SIMPLIFICATIONS.md|cmp - "+load("simplroot")+"/working.md; git show -1 --stat --oneline; git status -sb; git diff --exit-code origin/main -- research; git diff --exit-code HEAD^ HEAD -- research/archive paper lean; git merge-base --is-ancestor HEAD origin/main; git show origin/main:research/SIMPLIFICATIONS.md|sha256sum;git show origin/main:research/README.md | head -3");await eval(load("sim"))(load('verifyreview'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:

fa360b7ab513230ceccf806fb89c977577551691f507e9f6956d63febe32773b  -
6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d  -
Title:           Fluctuations and curvature in planar first-passage percolation
Pages:           129
1176163
38d30309893b76e49fe9add798027dc4ff3597a5752c5e2e26df0ff66bdf3ef7  -
f259c6e6ec1e7d62f0666f1b29657b210fb78235dddf3f97162d77808c0bf4e0  -
Title:           Fluctuations and curvature in planar first-passage percolation
Pages:           129
1176408
3d38cdf2d0d7f03530233eeb9685bd13b2ae8b6297509e7011b15750a281d355  -
47906c764ba66af0183f3a880b169a4eedfdc8712cc0ff97dc5f3e9f7e8920ad  -
Title:           Two sources and the fluctuation scale in planar first-passage percolation
Pages:           28
481736
## main...origin/main

5ff7133 Record proposed proof simplifications for Planar v2 and v3
 research/PLANAR.md          |   2 +
 research/README.md          |   2 +-
 research/SIMPLIFICATIONS.md | 371 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 374 insertions(+), 1 deletion(-)
## main...origin/main
bca66f089af5a86cbbef8f86f2139ace23c282142049bed13f75cd55c37f0a46  -
# Planar first-passage percolation research

**43 drafts and 12 earlier versions.** Last receipt check 2026-12-13 at 16:17:10 UTC. Individual Bitcoin proofs have been checked for 55 of 55 PDFs.

fable started 2026-12-13T15:49:14Z ended 2026-12-13T16:33:54Z exit 0
planar-v2-fable closed
bc442f81e2860b8e68360befe8a5e04075e0c803c228062af979ff72a603d0e3  fable-simplifications.md
neon started 2026-12-13T15:49:14Z ended 2026-12-13T16:15:57Z exit 0
planar-v2-neon closed
b27ec003dd511ec2a775fa6443a2f38d5dce36db1b6d15b3222e4c07bc50f305  neon-simplifications.md
Processes left in either reviewer directory []

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 16:45:54</summary>

````text
<current_time_reminder>It is 2026-12-13 16:45:54 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 16:46:00 UTC

Both tmux sessions are closed. I verified that no reviewer processes remain and saved both reports. I’ll continue closing my agents as soon as their work is finished.

The [proof simplifications](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/SIMPLIFICATIONS.md) are now on `main` in [commit 5ff7133](https://github.com/scottnarmstrong/FPP-fluctuations/commit/5ff71335c90b0aa17f03e3de9683eb4dccd9eab2).

The strongest proposals unify several arguments in §§14–20, simplify the switch construction in §11, and streamline §§29 and 31.

Neither reviewer reported a mathematical error. Fable reviewed §§27–30 for consistency without rederiving every step. The proposed replacements still need independent verification.

Both frozen manuscripts and the Lean inputs remain unchanged.

<details><summary>Context added by the Codex harness — 2026-12-13 17:00:56</summary>

````text
<developer_instructions># Instructions

Be extremely persistent. Use your 24-hour time budget fully to produce the best answer you can. Keep improving and verifying your work before submitting your final answer.

Before ending your turn, ask yourself what you would do next if the user simply replied “keep going.” If that would meaningfully improve, complete, or verify the requested result and is within scope, do it now and reassess.

You will be given a deadline to complete your task. Make sure to be as thorough as possible within that time budget. You can use clock.curr_time to check current time after long periods of thinking.</developer_instructions>

The task deadline is 2026-12-14 17:00:56 UTC.
````

</details>

---

### Scott — 2026-12-13 17:00:56 UTC

how much of a simplification are we talking about here? how many pages will it save?

<details><summary>Context added by the Codex harness — 2026-12-13 17:00:56</summary>

````text
<current_time_reminder>It is 2026-12-13 17:00:56 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:01:00 UTC

I’ll check the actual page layout and the length of the proposed replacements, so I can give you a page estimate and distinguish it from the mathematical simplification.

*Tool call — 2026-12-13 17:01:04*

````text
exec
text([load("b"),load("sim"),load("ff"),load("vs"),load("bdir"),load("simplroot")]);text(await tools.exec_command({cmd:`pwd; ls -la /home/scott/FPP-exponents/endpoint/checks/book/freeze/v3/ |head -40;ls -la /home/scott/FPP-exponents/endpoint/checks/book/out; cat /home/scott/FPP-fluctuations/AGENTS.md | head -65; ls /home/scott/FPP-exponents/endpoint/checks/book/`}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

["async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async(cmd,max=1700,wait=5000)=>{let r=await tools.exec_command({cmd,workdir:load('simplroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}","async (sel, max=2800)=>{if(!/^[0-9,;p$]+$/.test(sel))throw Error('ranges'); await eval(load(\"b\"))(\"nl -ba freeze/v2/planar.tex | sed -n '\"+sel+\"'\",max)}","/home/scott/FPP-exponents/endpoint/checks/book","/home/scott/FPP-exponents/endpoint/checks/book/audit/simplify-v2"]
{"chunk_id":"fd96eb","wall_time_seconds":0.00001645,"exit_code":0,"original_token_count":2232,"output":"/home/scott\ntotal 2216\ndrwxr-x---+ 3 scott scott    4096 Dec 13 14:52 .\ndrwxr-x---+ 5 scott scott    4096 Dec 13 14:52 ..\n-rw-r-----+ 1 scott scott     154 Dec 13 14:52 SHA256SUMS\n-rw-r-----+ 1 scott scott     271 Dec 13 14:52 layout\n-rw-r-----+ 1 scott scott   92328 Dec 13 14:52 planar.aux\n-rw-r-----+ 1 scott scott    3758 Dec 13 14:52 planar.json\n-rw-r-----+ 1 scott scott   41931 Dec 13 14:52 planar.log\n-rw-r-----+ 1 scott scott 1176163 Dec 13 14:52 planar.pdf\n-rw-r-----+ 1 scott scott  451086 Dec 13 14:52 planar.tex\n-rw-r-----+ 1 scott scott   14548 Dec 13 14:52 planar.toc\ndrwxr-x---+ 2 scott scott    4096 Dec 13 14:52 src\n-rw-r-----+ 1 scott scott  451159 Dec 13 14:52 tfinal.txt\ntotal 5204\ndrwxr-x---+ 14 scott scott    4096 Dec 13 14:57 .\ndrwxr-x---+ 12 scott scott    4096 Dec 13 13:09 ..\n-rw-r-----+  1 scott scott   82799 Dec 13 14:20 fg.png\n-rw-r-----+  1 scott scott    1337 Dec 13 13:03 firstpage.aux\n-rw-r-----+  1 scott scott   39214 Dec 13 13:03 firstpage.log\n-rw-r-----+  1 scott scott  203415 Dec 13 13:03 firstpage.pdf\n-rw-r-----+  1 scott scott    6279 Dec 13 13:03 firstpage.tex\n-rw-r-----+  1 scott scott   16690 Dec 13 12:36 lint0.txt\n-rw-r-----+  1 scott scott   13485 Dec 13 12:37 lint1.txt\n-rw-r-----+  1 scott scott  167584 Dec 13 14:20 page.png\ndrwxr-x---+  2 scott scott    4096 Dec 13 15:00 pagemap\n-rw-r-----+  1 scott scott     758 Dec 13 12:38 pdfcheck1\n-rw-r-----+  1 scott scott     424 Dec 13 14:52 planar-build.txt\n-rw-r-----+  1 scott scott   92328 Dec 13 14:52 planar.aux\n-rw-r-----+  1 scott scott   30191 Dec 13 14:52 planar.fdb_latexmk\n-rw-r-----+  1 scott scott   78775 Dec 13 14:52 planar.fls\n-rw-r-----+  1 scott scott    3758 Dec 13 14:52 planar.json\n-rw-r-----+  1 scott scott   41931 Dec 13 14:52 planar.log\n-rw-r-----+  1 scott scott 1176163 Dec 13 14:52 planar.pdf\n-rw-r-----+  1 scott scott  451086 Dec 13 14:52 
… [7165 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:01:04</summary>

````text
<current_time_reminder>It is 2026-12-13 17:01:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:01:13*

````text
exec
await eval(load("b"))("nl -ba freeze/v2/planar.tex | head -215; cat freeze/v3/layout; cat freeze/v3/planar.json|head -60; tail -35 freeze/v3/planar.log; cat run.sh",3460)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4693)
Total output lines: 353

     1	\documentclass[11pt,letterpaper]{article}
     2	\usepackage[T1]{fontenc}
     3	\usepackage{lmodern}
     4	\usepackage{amsmath,amsthm,amssymb,mathtools,bm}
     5	\usepackage[margin=1.05in]{geometry}
     6	\usepackage{microtype}
     7	\usepackage{booktabs,array,enumitem}
     8	\usepackage{xcolor,tikz}
     9	\usetikzlibrary{arrows.meta,calc,positioning,decorations.pathreplacing,patterns}
    10	\usepackage[font=small,labelfont=bf,labelsep=period]{caption}
    11	\usepackage{fancyhdr,needspace}
    12	\definecolor{paperlink}{RGB}{0,0,114}
    13	\definecolor{lowerline}{RGB}{23,73,125}
    14	\definecolor{upperline}{RGB}{169,68,31}
    15	\definecolor{guide}{RGB}{100,106,115}
    16	\definecolor{saving}{RGB}{0,104,89}
    17	\definecolor{window}{RGB}{214,231,236}
    18	\tikzset{flow/.style={-{Stealth[length=2.1mm]},line width=.73pt},
    19	 pathA/.style={draw=lowerline,line width=1.25pt,line join=round},
    20	 pathB/.style={draw=upperline,line width=1.25pt,line join=round,dash pattern=on 5pt off 1.8pt},
    21	 trace/.style={draw=guide,densely dashed},markpoint/.style={fill=black,circle,inner sep=1.25pt}}
    22	\usepackage[hypertexnames=false]{hyperref}
    23	\hypersetup{colorlinks=true,linktoc=all,linkcolor=paperlink,citecolor=paperlink,
    24	 urlcolor=paperlink,pdfstartview=FitH,bookmarksopen=true,bookmarksopenlevel=0,
    25	 pdftitle={Fluctuations and curvature in planar first-passage percolation},
    26	 pdfsubject={Passage times, geodesics and regularity of the limit shape on the square lattice.}}
    27	\usepackage{bookmark}
    28	\setlist[itemize]{leftmargin=2em,itemsep=.25em,topsep=.35em}
    29	\setlist[enumerate]{leftmargin=2.25em,itemsep=.25em,topsep=.35em}
    30	\setlength{\parindent}{1.25em}
    31	\setlength{\parskip}{0pt}
    32	\setlength{\emergencystretch}{1em}
    33	\setlength{\headheight}{14pt}
    34	\pagestyle{fancy}
    35	\fancyhf{}
    36	\fancyhead[L]{\small\nouppercase{\leftmark}}
    37	\fancyhead[R]{\small\thepage}
    38	\renewcommand{\sectionmark}[1]{\markboth{\thesection\enspace #1}{}}
    39	\renewcommand{\headrulewidth}{.35pt}
    40	\setcounter{tocdepth}{1}
    41	\setcounter{secnumdepth}{2}
    42	\newtheorem{maintheorem}{Theorem}
    43	\renewcommand{\themaintheorem}{\Alph{maintheorem}}
    44	\newtheorem{proposition}{Proposition}[section]
    45	\newtheorem{lemma}[proposition]{Lemma}
    46	\newtheorem{corollary}[proposition]{Corollary}
    47	\newtheorem{theorem}[proposition]{Theorem}
    48	\theoremstyle{definition}
    49	\newtheorem{definition}[proposition]{Definition}
    50	\theoremstyle{remark}
    51	\newtheorem{remark}[proposition]{Remark}
    52	\numberwithin{equation}{section}
    53	\allowdisplaybreaks[1]
    54	\interfootnotelinepenalty=10000
    55	\clubpenalty=5000
    56	\widowpenalty=5000
    57	\displaywidowpenalty=4000
    58	\raggedbottom
   
… [10991 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:01:13</summary>

````text
<current_time_reminder>It is 2026-12-13 17:01:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:01:23*

````text
exec
let r=await tools.exec_command({cmd:"umask 077; mktemp -d .page-probe-XXXXXXXX",workdir:load('simplroot')}); store("ppdir",load('simplroot')+"/"+r.output.trim());text(load('ppdir'));store("pp",`async(cmd,max=2300,wait=10000)=>{let r=await tools.exec_command({cmd:'umask 077; '+cmd,workdir:load('ppdir'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}`);store("ppf",`async(f,t,append=false)=>await eval(load('pp'))("cat "+(append?">>":">")+" "+f+" <<'__PROBE__'\\n"+t.trimEnd()+"\\n__PROBE__")`);await eval(load('pp'))(`ln -s ../../../freeze/v2 v2;ln -s ../../../freeze/v3 v3;ln -s ../../../out/pagemap src; cat ../pageref.py; ls src | head; grep -E '\\\\(newpage|clearpage|pagebreak|enlargethispage|includegraphics|input|include\\b)' v2/planar.tex;rg -n '^(#|\\* \\*)' ../working.md |cut -c1-118;rg -n '\\\\(begin\\{figure\\}|end\\{figure\\}|step\\b|subsection|section)\\b' v2/planar.tex|awk -F: '($1>=1480&&$1<=1575)||($1>=4760&&$1<=4960)||($1>=5490&&$1<=5635)'`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

/home/scott/FPP-exponents/endpoint/checks/book/audit/simplify-v2/.page-probe-bqJflBbd
from pathlib import Path
from collections import defaultdict, Counter
import re, gzip
p=Path('/home/scott/FPP-exponents/endpoint/checks/book/out/pagemap/planar.pdf')


def pages(num):
 st=set()
 for n in num.split(', '):
  ends=list(map(int,n.split('–')))
  st.update(range(ends[0],ends[-1]+1))
 return st
inks=defaultdict(set)
with gzip.open(p.with_suffix('.synctex.gz'),'rt') as f:
 for l in f:
  if l.startswith('{'):sheet=int(l[1:])
  if l.startswith('x1,'):
   num=int(l[3:l.index(':')])
   y=int(l.split(',')[-1])
   if 3900000<y<48800000:inks[num].add(sheet)

for line in Path('working.md').read_text().splitlines():
 l=re.search(r'^\[(Page[^,]*), lines ([0-9–]+)\]',line)
 if l:
   idx=pages(l[2]); sheets=sorted(set.union(*(inks[j if j<=4955 else j-4] for j in idx)));print(l[2],l[1],sheets)
GUIDE.md
PLANAR.md
log.synctex
planar.aux
planar.log
planar.pdf
planar.synctex.gz
planar.tex
planar.toc
\clearpage
\clearpage
\clearpage
1:# Shorter arguments for Planar v2
11:## Stopping at marked visits
15:### A bound for several paths
31:### Proof
55:### Applications
57:* **[Lemma 14.4](archive/20261213T142141Z/planar.tex#L1955-L1977) and [Proposition 18.4](archive/20261213T142141Z/p
58:* **[Proposition 16.2](archive/20261213T142141Z/planar.tex#L2132-L2149).** Mark the first hits of consecutive faces
59:* **[Lemma 17.1](archive/20261213T142141Z/planar.tex#L2232-L2250).** Keep (17.4). Apply the same estimate to the fr
60:* **[Lemma 20.6](archive/20261213T142141Z/planar.tex#L2791-L2821).** Use the tangent estimate at $l=\lfloor s/m\rfl
61:* **[Theorem 20.1](archive/20261213T142141Z/planar.tex#L2714-L2748).** Erase loops and mark the first visits at the
63:## Integrate out the lag in Proposition 8.3
111:## Follow the second path in Lemma 11.3
144:## A linear bound for short intervals in Lemma 15.4
165:## A fixed number of strips in Proposition 18.7
184:## Count shifts once in Corollary 21.7
198:## Bound the cost of any subset of cuts
214:## Compare the centers and scales together in Section 23
257:## Use one conditioning event per box in Proposition 29.1
293:## Choose one deterministic list in Section 31
332:## Two preliminary results to use throughout
340:## Reuse two comparisons in the proof of the response formula
359:## Which arguments to keep
367:### Scope of the review
1488:\subsection{The geometry near a switch}\label{s:cone}
1499:\step{A common supporting vector}
1508:\step{Placing the middle path}
1541:\step{The side of~$\pi_2$}
1546:\step{Reaching the band}
1555:\step{The replacement}
1569:\section{Pinning the destination}\label{s:pin}
4769:\subsection{The small boxes}
4787:\step{Original weights}
4800:\step{Two strengths}
4817:\step{The list}
4822:\subsection{Controlling the accumulated error}
4888:\subsection{Walks that can compete}
4943:\step{Every visit is close to the curve}
5521:\subsection{Counting before the fir
… [72 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:01:23</summary>

````text
<current_time_reminder>It is 2026-12-13 17:01:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:01:30*

````text
exec
await eval(load('pp'))(String.raw`rg -n 'clearpage|^\\(begin|end)\{figure\}|^\\caption|^\\begin\{thebibliography\}' v2/planar.tex | cut -c1-90; nl -ba v2/planar.tex|sed -n '1202,1220p;1351,1360p;2999,3010p;4851,4869p;5570,5598p';nl -ba ../working.md | sed -n '38,332p' |awk 'NF>1'|cut -c1-72`,3800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 4532)
Total output lines: 328

142:\clearpage
145:\clearpage
156:\begin{figure}[htb]
186:\caption{The outer chords have slopes~$t\pm u$, where~$u=w/n$. Their mean cost divided
187:\end{figure}
454:\begin{figure}[ht]
470:\caption{The graph after contraction, before adding the exterior vertex. The vertices~
471:\end{figure}
1060:\begin{figure}[ht]
1076:\caption{Extension in the original coordinates, drawn schematically. Labels on the fa
1077:\end{figure}
1519:\begin{figure}[ht]
1538:\caption{A switch in scaled coordinates, schematically. The two incoming paths approa
1539:\end{figure}
1742:\begin{figure}[htb]
1765:\caption{The widths in~\eqref{f:West}. If~$U_q(l-L)$ is barely larger than~$U_q(l)$, 
1766:\end{figure}
2968:\begin{figure}[tb]
2987:\caption{A pair charged by both paths. The bracket marks the middle half of the origi
2988:\end{figure}
3116:\begin{figure}[htb]
3147:\caption{The experiment in Theorem~\ref{h:response} takes place to the right of the t
3148:\end{figure}
3548:\begin{figure}[tb]
3576:\caption{The same piece in the two layers, drawn after subtracting the slope~$t$. If 
3577:\end{figure}
3680:\begin{figure}[tb]
3704:\caption{Testing the label at~$w$ in~\eqref{i:minus}. Give both prefixes the displace
3705:\end{figure}
4196:\begin{figure}[tb]
4225:\caption{A pair witnessing the first condition of~$F_z(C_0)$. The dotted parts of the
4226:\end{figure}
4345:\begin{figure}[tb]
4363:\caption{Three radii in~\eqref{o:move}, with~$r$ the smallest. Time is measured from 
4364:\end{figure}
4857:\begin{figure}[tb]
4885:\caption{Controlling the minimum along one curve. The boxes above indicate the two po
4886:\end{figure}
5080:\begin{figure}[tb]
5123:\caption{The crossings for assignment~$(k,k')$. The heights at~$u=-1$ are~$s_A=-1$ an
5124:\end{figure}
5259:\begin{figure}[tb]
5289:\caption{Splicing at a common vertex. Line styles indicate which initial problem the 
5290:\end{figure}
5490:\begin{figure}[tb]
5518:\caption{Two radii, enlarged near the center. The swap interchanges the whole rectang
5519:\end{figure}
5596:\clearpage
5600:\begin{thebibliography}{99}
  1202	By Fubini and absolute continuity on lines, first on almost every line and then by continuity,
  1203	\begin{equation}\label{u:inv}
  1204	 U_\infty(a+s,b+s)=U_\infty(a,b)
  1205	 \qquad(a,b,s\in\R)
  1206	\end{equation}
  1207	in the same realization.
  1208	
  1209	\step{Determinism}
  1210	At fixed centers restrict endpoints and paths to~$|Y|\le L$ throughout. This changes the answer with probability tending to zero as~$L\to\infty$ after~$n\to\infty$ by Lemma~\ref{u:tight}. At centers shifted by~$\lceil4L w'\rceil/w'$ use the translated window. Restricted minima are independent. For a bounded strictly increasing continuous transform of the two unrestricted minima, say~$\arctan$, their limiting covariance thus tends to zero with~$L$. But by~\eqref{u:inv} it equals the variance at
… [12323 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:01:30</summary>

````text
<current_time_reminder>It is 2026-12-13 17:01:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:01:36*

````text
exec
await eval(load('pp'))(String.raw`rg -n 'textheight|topmargin|topskip|footskip' v3/planar.log | head;nl -ba ../working.md | sed -n '15,64p'|cut -c1-132; nl -ba v2/planar.tex | sed -n '5571,5595p;4387,4416p;3914,3936p'`,1780)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2397)
Total output lines: 132

780:* \textheight=643.20256pt
783:* \topmargin=-33.38628pt
786:* \topskip=11.0pt
787:* \footskip=30.0pt
    15	### A bound for several paths
    16	
    17	Work first in the [secant coordinates of Section 14](archive/20261213T142141Z/planar.tex#L1908-L1953) at large integer length
    18	
    19	$$
    20	r=z_1/n,\qquad x=P(z)/w,\qquad A_*=(T(\pi)-\widetilde\ell(z))/Q.
    21	$$
    22	
    23	Prescribe one unit square in these coordinates for each of $p$ starts. With probability at least $1-C\exp(-cv)$ for $v\ge1$, 
    24	
    25	$$
    26	A\ge c\sum_{\text{segments }I}\big(|x(I)|+(-A_*(I))_+\big)-C_0 R-C(v+k).
    27	$$
    28	
    29	Here $C_0>0$ and the total time $R$ is signed. The constants are independent of $p$, the squares and the marks. At the later 
    30	
    31	### Proof
    32	
    33	Fix $D$ large and $a=D^{4/5}$. Tile the scaled plane by squares of small fixed side. From any one tile, except with probabili
    34	
    35	Indeed, cover the possible ends by $O(D)$ tiles. Use Lemma 14.3 to extend both ends by **one** time unit, so anchor displacem
    36	
    37	On each path stop on reaching $|r|=1$, $|x|\ge D$, $A_*\le-a$, **or the next mark**, always measuring from the last stop. Inc
    38	
    39	Write $j$ for the number of stopped pieces over all paths, $b$ for the number of bad ones and $l$ for the number of good tran
    40	
    41	$$
    42	j\le R+2l+2b+2k,\qquad
    43	A\ge 12al-2aj\ge4aj-6aR-12a(b+k).
    44	$$
    45	
    46	For fixed $j$, cutting the ordered list into $p$ paths gives at most $2^j$ compositions. There are boundedly many first tiles
    47	
    48	$$
    49	\sum_{j\ge p}(CD)^j\big(C\exp(-c D^\omega)\big)^{(j+v)/100}
    50	\le C'\exp(-c'v).
    51	$$
    52	
    53	Choose $D$ once and then $n$ sufficiently large. The resulting lower bound is $A\ge3aj-6aR-Ca(v+k)$. Every marked segment is 
    54	
    55	### Applications
    56	
    57	* **[Lemma 14.4](archive/20261213T142141Z/planar.tex#L1955-L1977) and [Proposition 18.4](archive/20261213T142141Z/planar.tex#
    58	* **[Proposition 16.2](archive/20261213T142141Z/planar.tex#L2132-L2149).** Mark the first hits of consecutive faces on the di
    59	* **[Lemma 17.1](archive/20261213T142141Z/planar.tex#L2232-L2250).** Keep (17.4). Apply the same estimate to the free geodesi
    60	* **[Lemma 20.6](archive/20261213T142141Z/planar.tex#L2791-L2821).** Use the tangent estimate at $l=\lfloor s/m\rfloor$, mark
    61	* **[Theorem 20.1](archive/20261213T142141Z/planar.tex#L2714-L2748).** Erase loops and mark the first visits at the cuts as i
    62	
    63	## Integrate out the lag in Proposition 8.3
    64	
  3914	\subsection{Contraction from one length to half that length}\label{l:contract}
  3915	
  3916	For three visits to cuts with consecutive time increments~$l,l$ denote the transverse increments by~$w_1,w_2$. Set
  3917	\begin{equation
… [4270 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:01:36</summary>

````text
<current_time_reminder>It is 2026-12-13 17:01:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:01:46*

````text
exec
await eval(load('ppf'))('old.py',String.raw`from collections import defaultdict
import gzip,statistics
P=defaultdict(list)
with gzip.open('src/planar.synctex.gz','rt') as f:
 for s in f:
  if s.startswith('{'):p=int(s[1:])
  if s.startswith('x1,'):
   l=int(s[3:s.index(':')]);y=int(s.split(',')[-1])/65536.
   if 75<y<723:P[l+4*(l>=4956)].append((p-1)+(y-75.89)/643.2)
def ran(a,b):
 v=[x for i in range(a,b+1) for x in P[i]]
 return max(v)-min(v)+.02, min(v),max(v)
regions=[(1145,1207),(1497,1562),(1519,1539),(1965,1969),(2104,2121),(2139,2145),(2245,2249),(2405,2438),(2687,2704),(2723,2747),(2803,2814),(2089,2097),(2483,2492),(3005,3007),(3307,3307),(3404,3428),(4824,4855),(4857,4886),(4937,4955),(5522,5569),(5586,5594)]
for a,b in regions: print(a,b,'',*(round(x,2) for x in ran(a,b)))`);await eval(load('pp'))("python3 old.py; nl -ba v2/planar.tex|sed -n '1358,1360p;1964,1970p;2920,2924p'|cut -c1-90; sed -n '1,55p' ../fable-simplifications.md |cut -c1-125")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:


1145 1207  1.33 25.37 26.68
1497 1562  1.87 33.75 35.6
1519 1539  0.3 34.52 34.8
1965 1969  0.19 43.83 44.0
2104 2121  0.44 47.54 47.96
2139 2145  0.33 48.3 48.62
2245 2249  0.18 50.84 51.0
2405 2438  0.94 54.48 55.4
2687 2704  0.48 61.09 61.55
2723 2747  0.58 61.93 62.49
2803 2814  0.37 63.83 64.18
2089 2097  0.3 47.1 47.38
2483 2492  0.22 56.25 56.46
3005 3007  0.17 68.68 68.84
3307 3307  0.13 75.02 75.13
3404 3428  0.62 77.22 77.82
4824 4855  1.0 110.42 111.4
4857 4886  0.27 111.03 111.28
4937 4955  0.48 112.46 112.92
5522 5569  1.2 125.92 127.1
5586 5594  0.23 127.41 127.63
  1358	\begin{proof}
  1359	Use full-plane tests about both endpoints at all dyadic radii above~$(\log n)^D$ wi
  1360	\end{proof}
  1964	\begin{proof}
  1965	As in Lemma~\ref{u:local}, for~$w|i-j|\le C'_h n$ cover each band by boundedly many
  1966	\begin{equation*}
  1967	 |i-j|-C_h-C_h v^2(1+\sqrt{|i-j|})
  1968	\end{equation*}
  1969	except with probability~$C_h \exp(-v)$. Take~$v$ a small multiple of~$(D+|i-j|)^{1/
  1970	\end{proof}
  2920	
  2921	Given the old field on the witness event with a successful test, the chance that no
  2922	\begin{equation*}
  2923	 (1-c\theta)^{m/2}\le\exp(-c_1 m^{\eta/2-3\gamma/2})\,.
  2924	\end{equation*}
# Simplification search for "Fluctuations and curvature in planar FPP" (Planar v2)

**Verdict.** I found no sound replacement for any whole section block: every large shortcut I tested fails at a specific poin

## A. Ready replacements, ranked

### A1. Finite-n form of the balance step in Proposition `u:det` (lines 1145–1210)

**(i) Target.** This replaces three things:
- the Rademacher/Fubini differentiability of the random limit (1145–1148);
- the joint weak limits `u:grad` and `u:wins`, including the argument that P(P₁=υ)=0 (1161–1174);
- the "absolutely continuous on lines" passage to `u:inv` (1202–1207).

The lag construction `u:two`, the one-step comparison, the truncation in L, the estimate `u:avg`, the reversal and the Monge/

**(ii) Statement.** Fix n and work in the setting of lines 1086–1113. Let M₀ ≥ ‖φᵢ′‖∞ and M₂ ≥ ‖φᵢ�

- ∬_S E[(γ₁+γ₂)²] da db ≤ C(ξ + 1/w′ + w′/(ξQ²)).
- ∬_S E|U_N(a+s,b+s) − U_N(a,b)| da db ≤ s·sup_{S′}(∬_{S′} E[(γ₁+γ₂)²])^{1/2} for s ≥ 0.

**Proof.**
1. *Semiconcavity.* Testing (X*,Y*) at other centres and Taylor-expanding the penalties gives U(a+σ,b+τ) ≤ U(a,b) + σγ�
2. *The win indicator is exact.* The two-offer minimum in `u:two` equals min(U(a−ξ,b), U(a+ξ,b)+2ξυ). So the first offe
3. *Replace D by −γ₁.* Step 1 at (a−ξ,b) and at (a+ξ,b) gives −γ₁(a−ξ,b) − M₂ξ ≤ D ≤ −γ₁(a+ξ,
4. *Combine.* With `u:avg`, ∫|E[(M₀+1+γ₁)(γ₁+γ₂)]| da ≤ C(ξ + 1/w′ + w′/(ξQ²)). The rotation of line 11
5. *Integrate along the diagonal.* For almost every (a,b), U(a+s,b+s) − U(a,b) = ∫₀ˢ(γ₁+γ₂)(a+σ,b+σ)dσ. Cauch

**Determinism at finite n.** Take ξ→0 with w′/(ξQ²)→0 as at line 1156. Let s=⌈4Lw′⌉/w′ and let ε_L be the p

**(iii) Check against uses.** Downstream uses only "the li
… [1232 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:01:47</summary>

````text
<current_time_reminder>It is 2026-12-13 17:01:47 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:01:52 UTC

My first estimate is **about 3 pages** out of 129. The switch argument in §11 and the repeated path estimates in §§14–20 look like the biggest savings. I’ll test that in LaTeX’s page-counting mode, keeping the figures and the expanded explanations in the final sections. No new PDF will be produced.

*Tool call — 2026-12-13 17:02:03*

````text
exec
await eval(load('pp'))(String.raw`nl -ba v2/planar.tex | sed -n '2276,2279p;2430,2444p;2686,2705p;2714,2748p;2790,2818p;2917,2920p;3040,3054p;3928,3942p;4620,4623p'|cut -c1-160;for x in 's:band' 's:coneform' 'd:price' 'z:count' 'z:sparse' 'x:exp' 'x:charge' 'x:none' 'x:moment' 'k:pos' 'k:array' 'v:S' 'v:increment' 'u:avg' 'u:grad' 'u:two' 'u:wins' 'u:zero' 'u:inv' 'v:diff' 'j:log';do echo -n "$x ";grep -n "{$x}" v2/planar.tex | cut -d: -f1 |xargs;done;ls -1 -- *.pdf || true`,2800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

  2276	
  2277	For each summand the negative covariance with~$T_*$ is its mean drop on conditioning on~$G_{ji}$. Couple the conditioned weights below the original ones.
  2278	
  2279	If an old step in~\eqref{q:many} starts in the specified cell, the cost decreases by at least~$2Q^{(L)}$ using~\eqref{q:verylow} between its ends. Keep t
  2430	\end{equation*}
  2431	which yields~\eqref{d:amp}. There are a bounded number of first squares, at most~$C D$ choices of each subsequent square, and at most~$2^j$ lists of the 
  2432	\begin{equation*}
  2433	 C\sum_{j\ge1}(C D)^j\big(C\exp(-cD^\omega)\big)^{(j+v)/100}
  2434	 \le C'\exp(-c'v)
  2435	\end{equation*}
  2436	by fixing~$D$ sufficiently large and then taking~$m\ge m_0(D)$.
  2437	
  2438	For any real~$m\ge1$ apply the result at length~$\max\{m_0,\lceil m\rceil\}$ and use~\eqref{w:growth} to adjust the constants. Rotation and reversal prov
  2439	\end{proof}
  2440	
  2441	The following consequences also apply to walks confined to strips. For measurability there take the actual largest shortfall over such walks.
  2442	
  2443	\begin{corollary}\label{d:region}
  2444	Suppose~$s\ge1$, $k,D,v\ge1$. In a fixed region of side lengths~$ks,DkW_s$ in coordinates~$(v_1,P)$, except with probability~$C(1+D)k^2\exp(-c v k)$, eve
  2686	\begin{lemma}\label{k:positive}
  2687	There are~$\delta,\eta,\lambda,b>0$ such that for any sufficiently large~$l$, any~$l'\in\{l,l+1\}$ and a specified interval of initial heights of length~
  2688	\begin{equation}\label{k:pos}
  2689	 \E\left[\exp\left(-\lambda\inf_\pi
  2690	     \left\{\frac{A(\pi)}{Q_l}-\eta\frac{|P(z)|}{W_l}\right\}\right)\right]\le \exp(-b)\,.
  2691	\end{equation}
  2692	The infimum uses paths in the full plane with the given starts, ending~$l'$ columns to the right, with arbitrary terminal height and displacement~$z$. Th
  2693	\end{lemma}
  2694	
  2695	\begin{proof}
  2696	In the strip at~$\eta=0$ the mean from one start in units~$Q_l$ exceeds~$c_1>0$ by Proposition~\ref{d:positive}. Minimizing over the interval loses at mo
  2697	
  2698	For small~$\eta\ge0$ the free expression inside braces is at least~$c_2|P(z)|/W_l-V$ with~$V$ of uniform exponential tail by Proposition~\ref{d:allwalk}.
  2699	
  2700	Thus~$\E[Z_\eta]\ge\E[Z_0]-C\eta$ stays positive for small~$\eta$. Use
  2701	\begin{equation*}
  2702	 \exp(-\lambda u)\le1-\lambda u+\tfrac12\lambda^2 u^2\exp(\lambda(-u)_+)
  2703	\end{equation*}
  2704	with the negative exponential moment and positive second moment to choose~$\lambda>0$ small. Reducing the interval only increases the infimum.
  2705	\end{proof}
  2714	\begin{proof}[Proof of Theorem~\ref{k:crowd}]
  2715	Take~$m=\lfloor\gamma k\rfloor\ge\gamma k/2$ with~$\gamma$ small, $k_0$ large. Put~$l=\lfloor s/m\rfloor$ and cut at columns~$0=L_0<\cdots<L_m=s$ with sp
  2716	
  2717	Let~$y_0$ be the center of~$I$ and~$y_{ij}$ the height of crossing~$i$ at cut~$L_j$. Record
  2718	\begin{equati
… [6527 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:02:03</summary>

````text
<current_time_reminder>It is 2026-12-13 17:02:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:02:27*

````text
exec
await eval(load("ppf"))("measure.py",String.raw`from pathlib import Path
import shutil,re,sys,subprocess as sp,os
src=['']+Path('v2/planar.tex').read_text().splitlines()
notes=['']+Path('../working.md').read_text().splitlines()
assert src[1:4956]+src[4960:]==Path('v3/planar.tex').read_text().splitlines()
def old(a,b=None):
    if b==None: b=a
    return '\n'.join(src[a:b+1])
def note(a,b=None):
    if b==None: b=a
    s='\n'.join(notes[a:b+1]);s=re.sub(r'\[([^\]]*)\]\(archive/[^)]+\)',r'\1',s)
    s=re.sub(r'\*\*(.*?)\*\*',r'\\emph{\1}',s)
    s=re.sub(r'\n+\$\$\n(.*?)\n\$\$\n*',r'\n\\begin{equation*}\n\1\n\\end{equation*}\n',s,flags=re.S)
    s=s.replace('§','\\S').replace('–','--').replace('’',"'").strip()
    return s
def use(file):
    s=Path(file+'.py').read_text()
    exec(compile(s,file+'.py','exec'),globals())
def apply(a,b,s):
    assert a<=b and all(i not in changed for i in range(a,b+1)),(a,b)
    changed[a]=s
    for i in range(a+1,b+1):changed[i]=None
def before(a,s):add[a]=s
def gen(name,opts):
    global changed,add,options
    options=set(opts.split(','))
    changed={};add={}
    if 'v2' not in options:apply(4956,4959,'')
    for f in ('major','minor','side'):
        if f in options:use(f)
    add[98]=r'\newcommand{\measurepage}[1]{\typeout{PROBE #1 \thepage\space\the\pagetotal\space\the\pagegoal}}'
    points=[1138,1215,1351,1362,1488,1569,1955,1972,2084,2101,2151,2232,2252,2391,2443,2483,2496,2526,2534,2686,2750,2791,2817,2834,3000,3010,3054,3166,3184,3295,3310,3394,3438,3914,3943,4387,4417,4739,4800,4822,4888,4937,4962,5521,5571,5596,5600,5635]
    strings=[]
    for i in range(1,len(src)):
        if i in points:strings.append(r'\measurepage{'+str(i)+'}')
        if i in add:strings.append(add[i])
        if i in changed:
            if changed[i]!=None:strings.append(changed[i])
        else:strings.append(src[i])
    return '\n'.join(strings)+'\n'
def run(name,opts,npass=1):
    s=gen(name,opts)
    for suf in ('aux','toc'):shutil.copyfile(Path('v2' if 'v2' in options else 'v3')/('planar.'+suf),name+'.'+suf)
    env=os.environ.copy();env['openout_any']='p'
    for k in range(npass):
        r=sp.run(['nice','-n','15','pdflatex','-draftmode','-halt-on-error','-interaction=nonstopmode','-no-shell-escape','-jobname='+name],input=s,capture_output=True,text=True,env=env)
        if r.returncode:
            print(r.stdout[-750:]);raise SystemExit(1)
        log=Path(name+'.log').read_text()
        pages=re.findall(r'\\gdef\s*\\@abspage@last\{(\d+)\}',Path(name+'.aux').read_text())
        print(name,k+1,'pages',pages,'overfull',log.count('Overfull'),'undefined',log.count('undefined'), [l for l in log.splitlines() if l.startswith('PROBE 5596')],flush=True)
        assert not Path(name+'.pdf').exists()
    for l in log.splitlines():
        if 'undefined on input line' in l or 'Overfull' in l:print(l)
if __name__=='__main__':run(sys.argv[1],sys.argv[2],int(sys.argv[3]))
`);await eval(load("pp"))(`python3 measure.py base control 1; rg 'PROBE' base.log|tail -11;tail -6 base.aux`,650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


This is pdfTeX, Version 3.141592653-2.6-1.40.22 (TeX Live 2022/dev/Debian) (preloaded format=pdflatex)
**entering extended mode
LaTeX2e <2021-11-15> patch level 1
L3 programming layer <2022-01-21>
! Emergency stop.
<*> \documentclass[11pt,letterpaper]{article}
                                             
!  ==> Fatal error occurred, no output PDF file produced!
Transcript written on base.log.

\bibcite{NP}{13}
\bibcite{RSZZ}{14}
\bibcite{BK}{15}
\bibcite{zhang}{16}
\@writefile{toc}{\contentsline {section}{References}{129}{section*.762}\protected@file@percent }
\gdef \@abspage@last{129}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:02:27</summary>

````text
<current_time_reminder>It is 2026-12-13 17:02:27 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:02:33*

````text
exec
await eval(load("pp"))(`python3 - <<'PY'
from pathlib import Path
p=Path('measure.py')
s=p.read_text().replace('        r=sp.run','        Path(name+".tex").write_text(s)\\n        r=sp.run').replace("'-jobname='+name],input=s,", "'-jobname='+name,name+'.tex'],").replace('        if r.returncode:', '        Path(name+".tex").unlink()\\n        if r.returncode:')
p.write_text(s)
PY
python3 measure.py base control 1; rg 'PROBE' base.log|tail -11;tail -6 base.aux`,650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.0 seconds
Output:

base 1 pages ['129'] overfull 0 undefined 0 ['PROBE 5596 128 402.4863pt 643.20256pt']
PROBE 4739 109 90.13751pt 643.20256pt
PROBE 4800 110 408.3702pt 643.20256pt
PROBE 4822 111 218.00009pt 643.20256pt
PROBE 4888 112 66.78166pt 440.60829pt
PROBE 4937 113 320.86522pt 643.20256pt
PROBE 4962 113 648.09047pt 643.20256pt
PROBE 5521 126 543.65196pt 643.20256pt
PROBE 5571 127 546.13824pt 460.85074pt
PROBE 5596 128 402.4863pt 643.20256pt
PROBE 5600 129 0.0pt 16383.99998pt
PROBE 5635 129 606.78105pt 643.20256pt
\bibcite{NP}{13}
\bibcite{RSZZ}{14}
\bibcite{BK}{15}
\bibcite{zhang}{16}
\@writefile{toc}{\contentsline {section}{References}{129}{section*.762}\protected@file@percent }
\gdef \@abspage@last{129}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:02:35</summary>

````text
<current_time_reminder>It is 2026-12-13 17:02:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:02:39*

````text
exec
await eval(load('pp'))(`sed -n '64,67p;109,109p;142,142p;291,291p' ../working.md; sed -n '2139,2146p;2696,2700p;4888,4894p;4931,4936p;4960,4963p;' v2/planar.tex;rg 'PROBE' base.log`,1930)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


[Pages 26–27, lines 1145–1207](archive/20261213T142141Z/planar.tex#L1145-L1207). Keeping the first offer fixed gives an estimate before taking any limit. Write $F=U_N$ and choose a minimizing pair $X,Y$ by a fixed enumeration of the finite paths. This makes the choice measurable jointly in the centers and the field. Set

$$
where $K'$ contains all intermediate translates. Let $n$ and then $m$ tend to infinity. The increments are uniformly bounded. Pass to any locally uniform limit in law, first for rational $s$ and a countable exhaustion by rectangles. Continuity gives (8.17) simultaneously everywhere. The proof of determinism and convexity is unchanged.
The connector stays in the square of radius $DS$ for a large fixed multiple $D$ of $A$, by testing at its first possible exit. With simple pieces the traversal count is $O_D(S^2)$. The ray argument at [line 1486](archive/20261213T142141Z/planar.tex#L1486) makes every translated middle edge fresh. As in Proposition 11.2, require all fresh weights there and on the two connectors to be at most $\tau_*+\eta_S$ with $C_D S^2\eta_S\le1$. This costs at most one unit in total even if a connector repeats a middle edge. Its probability is bounded below independently of $m$ above the cutoff.
For the full (P2), each of the two remaining ends spans at most $K^{3/4}$ intervals and costs at most $C_{D,H}Q_r$ by (29.15)–(29.16) with one run. Put $h$ equal to the length of those intervals. From the box end, (29.6) bounds the transverse displacement by $C_{D,H}Q_r Q_h+CPQ_h^2=o_K(W_r)$. Thus both endpoints are in $|y|\le D+1$. Split at any visit and apply (29.6) from the two bounded ends to get the same motion bound there. The curve varies by $O_D(K^{-1/4})$, proving (P2). The minimizer for $u_K$ gives (P1) directly. The common event still precedes every choice of curves and offsets.
Indeed cut a central free geodesic at length~$kn$ on its first visits to intermediate faces. By~\eqref{w:pair} its reduced cost is at most~$C\sqrt k$ with probability at least~$0.95$. For fixed~$k$ restrict cut positions to a compact window losing less than~$0.05$ by Corollary~\ref{w:loc}. Even if pieces leave their strips they cost at least the free distances between cuts, hence at least the strip costs minus~$o_\PP(1)$ uniformly by~\eqref{s:stripbd}. The~$q_0$ terms telescope to~$o(1)$. By Lemma~\ref{w:cells} and the bound on the sum, restrict individual costs to a compact interval losing less than~$0.05$ more. Existence of this chain passes to the independent epigraph limits by compactness, giving~\eqref{z:chain}.

By~\eqref{w:low} for the limiting costs, with probability tending to one as~$k\to\infty$ every such sequence satisfies
\begin{equation*}
 \sum_{j=1}^k |i_j-i_{j-1}|\le C_0 k\,,\qquad i_j=\lfloor x_j\rfloor\,.
\end{equation*}
Indeed the total~$q_0$ term vanishes, and one applies Lemma~\ref{z:count} with~$\epsilon<c_1/2$ for the coefficient in~\eqref{w:low}. The number of th
… [4291 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:02:39</summary>

````text
<current_time_reminder>It is 2026-12-13 17:02:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:03:18*

````text
exec
await eval(load('ppf'))('major.py',String.raw`# Source fragments for page measurements. Figures reserve their original amount of space.
if 'no8' not in options:
    s=note(65,109)
    s=r'Suppose $U_N\Rightarrow U_\infty$ locally uniformly. '+s[s.index('Write $F='):]
    s=s.replace('of line 1181',r"$f_0(j)=-p_v j+Q\varphi_2((j-tN/\Lambda)/w'-b)$").split('Continuity gives')[0]+r'Continuity gives'+'\n'+old(1203,1207)
    apply(1145,1207,s)
if 'no11' not in options:
    apply(1342,1342,old(1342)+r' Require also $d^+(u,v)\ge\mu^+(v-u)-C\delta r$ for the increased weights of Lemma~\ref{b:strict}. These are still independent and satisfy~\eqref{U}.')
    apply(1490,1490,r'The last part of the second prefix has strict type~2. We reach it by leaving the first path well before the switch.')
    s=note(117,140)+'\n\n'+note(142).split(' With simple pieces')[0]
    if 'nofig' not in options:s+='\n\n'+old(1519,1539)
    apply(1497,1562,s)
if 'no14' not in options:
    stmt=note(17,29).split(' At the later')[0]
    p=note(33,53)
    tangent=p[p.index('For the tangent'):p.index('Only this later')]
    p=p[:p.index('For the tangent')]+p[p.index('On each path')-2:]
    before(1955,r'''\subsection{Stopping at marked visits}
'''+stmt[:stmt.index('Prescribe')]+r'''\begin{lemma}\label{w:marked}
'''+stmt[stmt.index('Prescribe'):]+r'''
\end{lemma}

\begin{proof}
'''+p+r'''
\end{proof}
''')
    apply(1965,1969,r'Erase loops, retaining the displacement. Apply Lemma~\ref{w:marked} to one segment with initial point in the specified cell and $0\le R\le h$. This gives~\eqref{w:low} with exponential tails. Reverse and rotate for a prescribed final cell. In a strip take the actual largest shortfall, with minimum one.')
    apply(2104,2122,'')
    apply(2139,2145,old(2139).split(' For fixed')[0]+r''' Mark these visits. By Lemma~\ref{w:marked} with $R=v=k$, on this event up to probability $C\exp(-ck)$,
\begin{equation*}
\sum_{j=1}^k|x_j-x_{j-1}|+\sum_{j=1}^k(-A_*(\pi_j))_+\le C'k.
\end{equation*}
Thus at fixed $k$ both positions and individual costs stay in compact intervals. By~\eqref{s:stripbd}, uniformly on these windows the actual costs plus $o_\PP(1)$ are admissible epigraph heights for the corresponding strips. Impose also the closed bound on the variation and pass to the independent epigraph limits by compactness, since the $q_0$ terms telescope to $o(1)$. This gives~\eqref{z:chain} with
'''+old(2142,2144)+'\nRounding down adds at most $k$ to the variation. The number of these '+old(2145).split('The number of these ')[1])
    apply(2245,2249,old(2245).split(' On the window')[0]+r''' Apply Lemma~\ref{w:marked} in these units with the $k$ pieces and $v=k$. The total variation plus the sum of the negative parts in these units is at most $C'k$ except on an additional event of probability $C\exp(-ck)$. The constants are uniform in $L$ by~\eqref{q:WL}. Counting gives~\eqref{q:many}.''')
    apply(2405,2436,r'''For large integer $m$ the estimate of Lemma~\ref{w:marked} holds in the coordinates $(z_1/m,P(z)/W_m)$ with costs reduced by $\ell_t$ and divided by $Q_m$. Only the test for one piece changes. '''+tangent.replace('For the tangent version used after Section 18.1, the','The').replace('n','n')+r'''The rest of the proof uses only the test and the bounded decrease per edge. For a single walk erase loops first, retaining the same displacement, then apply the estimate with one segment. Since $W_m=Q_m^2$ and the total time is signed, this gives~\eqref{d:amp}.''')
    apply(2687,2687,old(2687).replace(r'\delta,\eta,',r'\delta,'))
    apply(2690,2690,old(2690).replace(r'-\eta\frac{|P(z)|}{W_l}',''))
    apply(2696,2696,old(2696).replace(r' at~$\eta=0$',''))
    apply(2698,2700,old(2698).replace(r'For small~$\eta\ge0$ the','The').replace(r'Z_\eta','Z_0')+'\n\n'+r'The mean of $Z_0$ stays positive. Use')
    apply(2723,2740,old(2723).split(' For fixed')[0]+r''' Erase loops before marking the first visits at the cuts. Apply the tangent version of Lemma~\ref{w:marked} with $k$ paths, $km$ segments and $v=km$. The scaled total time is at most $2km$, and the $(Cm)^k$ choices of initial cells are absorbed into the exponential bound. Thus outside probability $C\exp(-ckm)$ every such family with total reduced cost at most $kmQ_l$ has $V(h)\le Bkm$ after rounding, with $B$ depending on $\delta$ and independent of $\gamma$.

For fixed $h$ the starting cells of all pieces are fixed. By~\eqref{k:prod} and~\eqref{k:pos} the expected supremum of the product of exponentials, dropping terminal restrictions, is at most $\exp(-bkm)$. Thus for this array the probability of total cost at most $\min(1,b/(2\lambda))kmQ_l$ is at most
\begin{equation}\label{k:array}
\exp(-bkm/2).
\end{equation}''')
    apply(2791,2791,'For one path we can allow a wider initial interval. Let~'+old(2791).split(' Let~')[1])
    apply(2803,2814,r'''Apply the tangent version of Lemma~\ref{w:marked} at $l$, with $v=m$ and the $m$ pieces. The time is at most $2m$ and the reduced cost at most $C m^{3/4}$ in these units. There are at most $C m^{5/4}$ possible initial cells by~\eqref{w:growth}, absorbed in the exponential bound. Rounding adds at most $m$. For $l$ below the cutoff $l_0$, work at $l_0$ with bounded scale ratios. In a subgraph use the actual event of failure there.''')
`);await eval(load('pp'))("python3 measure.py early major 1;nl -ba v2/planar.tex |sed -n '2099,2106p;2150,2152p;2251,2253p;2481,2484p'|cut -c1-105",720)

````
<details><summary>Output</summary>

````text
Script running with cell ID 4803
Wall time 1.0 seconds
Output:


````

</details>

---

### Scott — 2026-12-13 17:03:19 UTC

OK then let's not pursue this, let' freeze the manuscript and move on. The next thing i want you to prove: the scaling limit of the fluctuations! Let's get convergence to some sort of KPZ equation in 1+1 dimensions

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:19</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:19 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:03:22 UTC

I’ll leave the 129-page manuscript frozen at its existing Bitcoin timestamp and stop the page experiment. For the new problem, I’ll start by checking which scaling limits the paper’s estimates already imply and what would identify a KPZ limit.

*Tool call — 2026-12-13 17:03:23*

````text
wait
{"cell_id":"4803","yield_time_ms":1000}
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

early 1 pages ['127'] overfull 0 undefined 7 ['PROBE 5596 126 402.4863pt 643.20256pt']
LaTeX Warning: Reference `w:marked' on page 44 undefined on input line 1955.
LaTeX Warning: Reference `w:marked' on page 48 undefined on input line 2110.
LaTeX Warning: Reference `w:marked' on page 50 undefined on input line 2220.
LaTeX Warning: Reference `w:marked' on page 54 undefined on input line 2378.
LaTeX Warning: Reference `w:marked' on page 61 undefined on input line 2671.
LaTeX Warning: Reference `w:marked' on page 62 undefined on input line 2741.
  2099	
  2100	\section{Zero costs in consecutive strips}\label{z:zero}
  2101	
  2102	Two independent locally finite sets without fixed atoms cannot meet. Yet a long geodesic must join
  2103	
  2104	\subsection{A counting estimate for large errors}\label{z:sparse}
  2105	
  2106	\begin{lemma}\label{z:count}
  2150	\end{proof}
  2151	
  2152	\subsection{Superadditivity along the line}\label{z:diagonal}
  2251	
  2252	\begin{lemma}\label{q:event}
  2253	For each of these strips and each entrance cell~$i$ there is a decreasing event of probability at 
  2481	Corollary~\ref{d:many} gives all negative-part moments. For the positive part use the proof of Lem
  2482	
  2483	Suppose~$\E[X_s]/Q_s\to0$ along a sequence with~$s\to\infty$. Concatenate~$k$ greedy crossings as 
  2484	\begin{equation*}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:23</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:23 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:03:30*

````text
exec
await eval(load('pp'))("ls -la; (cd v3 && sha256sum --quiet -c SHA256SUMS); cd ..; pwd");await eval(load("ep"))("pwd;ls -la |head -115; ls checks; find /home/scott/FPP-exponents -name AGENTS.md -print; ls /home/scott |grep -Ei 'landscape|KPZ|fpp|directed|growth|busemann|airy';rg -n 'limit|landscape|KPZ|Brownian' checks/book/SPINE.md|head -30");text(ALL_TOOLS.filter(t=>t.name.includes("up_next")))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

total 328
drwx------+ 2 scott scott  4096 Dec 13 17:03 .
drwxr-x---+ 5 scott scott  4096 Dec 13 17:01 ..
-rw-r-----+ 1 scott scott 92328 Dec 13 17:02 base.aux
-rw-r-----+ 1 scott scott 41743 Dec 13 17:02 base.log
-rw-r-----+ 1 scott scott 14548 Dec 13 17:02 base.toc
-rw-r-----+ 1 scott scott 91508 Dec 13 17:03 early.aux
-rw-r-----+ 1 scott scott 42349 Dec 13 17:03 early.log
-rw-r-----+ 1 scott scott 14536 Dec 13 17:03 early.toc
-rw-r-----+ 1 scott scott  5249 Dec 13 17:03 major.py
-rw-r-----+ 1 scott scott  2977 Dec 13 17:02 measure.py
-rw-r-----+ 1 scott scott   752 Dec 13 17:01 old.py
lrwxrwxrwx  1 scott scott    20 Dec 13 17:01 src -> ../../../out/pagemap
lrwxrwxrwx  1 scott scott    18 Dec 13 17:01 v2 -> ../../../freeze/v2
lrwxrwxrwx  1 scott scott    18 Dec 13 17:01 v3 -> ../../../freeze/v3
/home/scott/FPP-exponents/endpoint/checks/book/audit/simplify-v2

/home/scott/FPP-exponents/endpoint
total 17804
drwxr-x---+  4 scott scott    4096 Dec 13 12:41 .
drwxr-x---+  4 scott scott    4096 Dec 12 17:26 ..
-rw-r-----+  1 scott scott  382057 Dec 13 01:13 aperture.pdf
-rw-r-----+  1 scott scott   67283 Dec 13 01:13 aperture.tex
-rw-r-----+  1 scott scott  266512 Dec 13 06:58 channels.pdf
-rw-r-----+  1 scott scott   26621 Dec 13 06:58 channels.tex
drwxr-x---+ 12 scott scott   12288 Dec 13 15:02 checks
-rw-r-----+  1 scott scott  349953 Dec 12 22:11 contact.pdf
-rw-r-----+  1 scott scott   44701 Dec 12 22:11 contact.tex
-rw-r-----+  1 scott scott  348804 Dec 13 01:43 corridors.pdf
-rw-r-----+  1 scott scott   51643 Dec 13 01:43 corridors.tex
-rw-r-----+  1 scott scott  306722 Dec 13 05:01 crowding.pdf
-rw-r-----+  1 scott scott   43862 Dec 13 05:01 crowding.tex
-rw-r-----+  1 scott scott  270468 Dec 13 04:44 directions.pdf
-rw-r-----+  1 scott scott   23217 Dec 13 04:44 directions.tex
-rw-r-----+  1 scott scott  302935 Dec 13 06:43 encounters.pdf
-rw-r-----+  1 scott scott   39724 Dec 13 06:43 encounters.tex
-rw-r-----+  1 scott scott  316328 Dec 12 18:26 euclidean.pdf
-rw-r-----+  1 scott scott   33062 Dec 12 18:25 euclidean.tex
-rw-r-----+  1 scott scott  317733 Dec 13 07:21 exchange.pdf
-rw-r-----+  1 scott scott   40494 Dec 13 07:21 exchange.tex
-rw-r-----+  1 scott scott 1544188 Dec 13 11:52 extended.pdf
-rw-r-----+  1 scott scott  727857 Dec 13 11:52 extended.tex
-rw-r-----+  1 scott scott  307818 Dec 13 07:13 gates.pdf
-rw-r-----+  1 scott scott   49529 Dec 13 07:13 gates.tex
-rw-r-----+  1 scott scott  481736 Dec 13 14:48 growth.pdf
-rw-r-----+  1 scott scott  102207 Dec 13 14:48 growth.tex
-rw-r-----+  1 scott scott  382613 Dec 13 03:06 intrinsic.pdf
-rw-r-----+  1 scott scott   72885 Dec 13 03:06 intrinsic.tex
-rw-r-----+  1 scott scott  324452 Dec 12 18:49 kicks.pdf
-rw-r-----+  1 scott scott   39524 Dec 12 18:49 kicks.tex
-rw-r-----+  1 scott scott  401263 Dec 12 23:54 lattice.pdf
-rw-r-----+  1 scott scott   75730 Dec 12 23:54 lattice.tex
-rw-r-----+  1 scott scott  306391 Dec 13 06:34 laye
… [8888 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:31</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:03:36*

````text
exec
store('kw',`async (q,r="medium",key=null,disp=true)=>{let a=await tools.web__run({...typeof q==='string'?{search_query:[{q}]}:Array.isArray(q)?{search_query:q.map(x=>({q:x}))}:q,response_length:r});if(key)store("kw"+key,a);if(disp)text(a);return a}`)
await eval(load('kw'))(["directed landscape uniqueness characterization 2026 KPZ fixed point axioms Brownian stationary horizon convergence FPP","2026 arxiv proof of KPZ universality exponents first-passage percolation convergence to directed landscape general models characterization scaling limit","Dauvergne Zhang Tsai KPZ directed landscape characterization via Brownian 2026 noise independent increments"],"long","start")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.0 seconds
Output:

The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
citeturn168academia12 [wordlim: 200] Published: 8 months ago; We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. ... As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics.
Title: The directed landscape in half-space
Authors: Duncan Dauvergne, Lingfu Zhang
Date: Sat Apr 11 04:21:33 2026

We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. This scaling limit is the directed landscape in half-space, a random directed metric in the half-plane indexed by a parameter which determines the strength of the boundary interaction. As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics. We also give an explicit construction of joint stationary measures (or horizons) in half-space for the log-gamma polymer, the KPZ equation, exponential and geometric last passage percolation, and the directed landscape itself.--------------------------------------------------------------------------------
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn168academia13 [wordlim: 200] Published: 2.0 years ago; Title: Characterization of the directed landscape from the KPZ fixed point ... We apply this framework to prove convergence to the directed landscape for a range of models, some without exact solvability: asymmetric exclusion processes with potentially non-nearest neighbour interactions, exotic couplings of ASEP, the random walk and Brownian web distance, and directed polymer models.
Title: Characterization of the directed landscape from the KPZ fixed point
Authors: Duncan Dauvergne, Lingfu Zhang
Date: Tue Dec 17 15:51:18 2024

We show that the directed landscape is the unique coupling of the KPZ fixed point from all initial conditions at all times satisfying three natural properties: independent increments, monotonicity, and shift commutativity. Equivalently, we show that the directed landscape is the unique directed metric on $\mathbb R^2$ with independent increments and KPZ fixed point marginals. This gives a framework for proving convergence to the directed landscape given convergence to the KPZ fixed point. We apply this framework to prove convergence to the directed landscape for a range of models, some without exact solvability: asymmetric exclusion processes with potentially non-nearest neighbour interactions, exotic couplings of ASEP, the random walk and Brownian web distance,
… [32631 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:38</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:03:42*

````text
exec
let s=await eval(load('kw'))({open:[{ref_id:"https://www.math.toronto.edu/ddauver/"}]},"long","dd",false);text(String(s).slice(0,6700));text(typeof s)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Duncan Dauvergne (https://www.math.toronto.edu/ddauver/)
citeturn169view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://www.math.toronto.edu/ddauver/","lineno":null}); Total lines: 75
L0: # Duncan Dauvergne
L1: 
L2: Department of Mathematics
L3: University of Toronto
L4: 40 St. George St.
L5: Toronto, Ontario, M5S2E4 【0†Image: Picture not found】
L6: 
L7: Email: [email redacted]
L8: 
L9: Offices: HU1025 (St. George campus) and DH-3042 (Mississauga)
L10: ### About
L11: 
L12: I am an Assistant Professor in the Department of Mathematics at the University of Toronto. I am broadly interested in probability and related areas. Most of my research these days is centered around understanding the KPZ universality class, with a particular focus on understanding scaling limits (e.g. the directed landscape, directed geodesics, the Airy line ensemble etc.). Generally, I like thinking about any model that involves randomness and geometry.
L13: Here is a fairly recent 【1†CV】 (updated November 2024).
L14: ### Publications and preprints
L15: #### The directed landscape
L16:   * Dauvergne, D. and Zhang, L. Characterization of the directed landscape from the KPZ fixed point. 【2†arXiv link†arxiv.org】.
L17:   * Dauvergne, D. and Virág, B. The directed landscape from Brownian motion. 【3†arXiv link†arxiv.org】.
L18:     * Relevant talk: 【4†Three limits of RSK (March 2024)†www.youtube.com】
L19:   * Das, S., Dauvergne, D., and Virág, B. Upper tail large deviations of the directed landscape. 【5†arXiv link†arxiv.org】.
L20:   * Dauvergne, D. The 27 geodesic networks in the directed landscape. 【6†arXiv link†arxiv.org】.
L21:     * Relevant talk: 【7†Geodesic networks in the directed landscape (Feb 2024)†www.youtube.com】
L22:   * Dauvergne, D. Last passage isometries for the directed landscape. Probab. Theory Related Fields 【8†arXiv link†arxiv.org】.
L23:   * Dauvergne, D and Virág, B. The scaling limit of the longest increasing subsequence. 【9†arXiv link†arxiv.org】.
L24:     * Relevant talk: 【10†The scaling limit of the longest increasing subsequence (Sep 2020)†www.birs.ca】
L25:   * Dauvergne, D. and Zhang, L. Disjoint optimizers and the directed landscape. Mem. Amer. Math. Soc. 【11†arXiv link†arxiv.org】.
L26:     * Relevant talk: 【12†Building the directed landscape (Feb 2021)†www.youtube.com】: The link contains two talks from the One World Probability Seminar. The first is by Bálint Virág, and is a general introduction to random planar growth models, the KPZ universality class, and the world of the directed landscape. The second talk is my own; I go into detail about the construction of the directed landscape and then discuss newer results from the above paper with Lingfu Zhang.
L27:   * Dauvergne, D., Sarkar, S., and Virág, B. Three-halves variation of geodesics in the directed landscape. Ann. Probab. 【13†arXiv link†arxiv.org】.
L28:   * Dauvergne, D., Ortmann, J., and Virág, B. The direc
… [3741 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:43</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:03:48*

````text
exec
store('kwt',`async (q,key=null,r='medium',n=6500,m=415)=>{let a=await eval(load('kw'))(q,r,key,false);text(a.split('-----').filter(t=>t.length>50).map(t=>t.trim().replace(/^[-]+/,'').slice(0,m)).join('\\n').slice(0,n));}`)
await eval(load("kwt"))({literature_search_query:[{q:"directed landscape universal characterization axiomatic KPZ stationary horizon 2026"},{q:"KPZ universality for nonintegrable general first last passage percolation 2026"}]},"lit0","long",6000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Half-space polynuclear growth: KPZ universality (https://aixiv.openai.com/2611.01475/snippet-38-40 ; rewritten summary of https://arxiv.org/abs/2611.01475)
citeturn170academia0 [wordlim: 200] 
Half-space polynuclear growth: KPZ universality states the paper’s central program: construct stationary measures, jointly stationary couplings, and the PNG horizon for half-space PNG, then prove critical-window and fix
Sublinear variance for directed last-passage percolation (https://aixiv.openai.com/0909.1352/snippet-27-33 ; rewritten summary of https://arxiv.org/abs/0909.1352)
citeturn170academia1 [wordlim: 200] 
Sublinear variance for directed last-passage percolation positions the problem within the N^{2/3} universality class: two-dimensional geometric last-passage percolation has variance of order N^{2/3} and transvers
Noise sensitivity in last-passage percolation (https://aixiv.openai.com/2601.05361/snippet-1-25 ; rewritten summary of https://arxiv.org/abs/2601.05361)
citeturn170academia2 [wordlim: 200] 
Noise sensitivity in last-passage percolation — arXiv:2601.05361, by Daniel Ahlberg, Malo Hillairet, and Ekaterina Toropova, dated January 8, 2026 — frames noise sensitivity as a missing property for KPZ-class spatial-grow
KPZ-type fluctuation exponents for interacting diffusions in equilibrium (https://aixiv.openai.com/2011.12812/snippet-51-63 ; rewritten summary of https://arxiv.org/abs/2011.12812)
citeturn170academia3 [wordlim: 200] 
KPZ-type fluctuation exponents for interacting diffusions in equilibrium — the introduction frames the universality problem beyond the exactly solvable interaction V(x)=e^{-x}. It introduces a b
Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments (https://aixiv.openai.com/2610.29966/snippet-1-21 ; rewritten summary of https://arxiv.org/abs/2610.29966)
citeturn170academia4 [wordlim: 200] 
Differentiability of Shape Function for Piecewise Smooth Lagrangians in Poissonian Random Environments — arXiv ID 2610.29966 frames the shape function, or effective 
Comments on David Aldous and Persi Diaconis' "Longest increasing subsequences: from patience sorting to the Baik-Deift-Johansson theorem" (https://aixiv.openai.com/1806.10542/extended-abstract ; rewritten summary of https://arxiv.org/abs/1806.10542)
citeturn170academia5 [wordlim: 200] 
“Comments on David Aldous and Persi Diaconis' \"Longest increasing subsequences: from patience sorting to the Baik-Deift-Joha
Transition to Shocks in TASEP and Decoupling of Last Passage Times (https://aixiv.openai.com/1705.08836/snippet-1-9 ; rewritten summary of https://arxiv.org/abs/1705.08836)
citeturn170academia6 [wordlim: 200] 
Transition to Shocks in TASEP and Decoupling of Last Passage Times — discovery and provenance bridge identifying arXiv ID 1705.08836, author Peter Nejjar, and the visible date March 22, 2026. The title 
Stationary half-space geometric last pas
… [3048 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:49</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:03:55*

````text
exec
await eval(load("kwt"))(['"a framework for proving convergence" "directed landscape" 2026 Dauvergne Virag integrable general, "a characterization"','"directed landscape" KPZ universality 2026 new characterization scaling limit non-integrable "noise"'], "wv2","long",5800)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
citeturn171search0 [wordlim: 200] Published: 5 months ago; Crawled: 6 days ago; International Congress of Mathematicians 2026 ... The fact that in special cases there really does seem to be a limit in (3.7) is suggestive that much more is going on,
Temperature chaos in directed polymers (https://arxiv.org/abs/2607.18194)
citeturn171academia12 [wordlim: 200] Published: 4 months ago; Date: Mon Jul 20 17:35:17 2026 ... The CDRP is driven by white noise and is parametrized by inverse temperature $β$, and is known [Wu '26, Das-Zhu '24] to converge in the zero-temperature limit $β\to \infty$ to the directed landscape constructed in [Dauvergne-Ortmann-Virág '2
Mathematisches Forschungsinstitut Oberwolfach (https://ems.press/content/serial-article-files/51853#page=23)
citeturn171search13 [wordlim: 200] Published: 8 months ago; Characterization of the directed landscape from the KPZ ﬁxed point ... The KPZ (Kardar-Parisi-Zhang) universality class is a loose term for a collection ... Brownian TASEP [6], ... been shown to be the scaling limit of a handful of other integ
8  *S. Parekh* (https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E82F7BCFC85E6E2C91B5DDBAEDF18140/S2050509426102205a.pdf/div-class-title-hierarchy-of-kpz-limits-arising-from-directed-random-walk-models-in-random-media-div.pdf#page=8)
citeturn171search14 [wordlim: 200] Published: 7 months ago; Crawled: 2 weeks ago; The Tracy-Widom GUE distribution is the one-point marginal of a space-tim
The directed landscape is a black noise (https://arxiv.org/abs/2404.16801)
citeturn171academia15 [wordlim: 200] Published: 2.6 years ago; Title: The directed landscape is a black noise ... This decoupling result provides one answer to the question of what happens to the driving noise in the limit under the KPZ scaling, and illustrates a type of noise sensitivity for systems in the KPZ universality class.
Titl
OWR-2025-26 (https://oa.tib.eu/renate/server/api/core/bitstreams/bde27a27-7329-4cae-a142-3c181230e7ae/content#page=23)
citeturn171search16 [wordlim: 200] Published: 1.1 years ago; Crawled: 6 months ago; **Characterization of the directed landscape from the KPZ fixed point** ... The KPZ fixed point is the scaling limit for random growth models in this class, and arises as a marginal of the directed landscape. 
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/full/10.1137/25M1805643)
citeturn171search1 [wordlim: 200] Published: 5 months ago; Crawled: 2 weeks ago; The KPZ equation (1.1) is a stochastic partial differential equation, which, like all the models (PNG, TASEP, ballistic deposition, Eden model boundaries, directe
Shocks, instability, and the twenty netw
… [2848 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:03:56</summary>

````text
<current_time_reminder>It is 2026-12-13 17:03:56 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:04:00*

````text
exec
let s=await eval(load('kw'))({open:[{ref_id:'https://arxiv.science/authors/Duncan%20Dauvergne'},{ref_id:"https://arxiv.org/abs/2412.13032"}]},'long','dd1',false);text(s.slice(0,4700))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.6 seconds
Output:

Duncan Dauvergne | arXiv Science (https://arxiv.science/authors/Duncan%20Dauvergne)
citeturn172view0 [wordlim: 200] Crawled: 3 weeks ago; Content type: text/html; Source: open({"ref_id":"https://arxiv.science/authors/Duncan%20Dauvergne","lineno":null}); Total lines: 139
L0: 【0†Skip to content】【1†arXiv Science】【2†Search papers】【3†arXiv subjects】【4†Connections】【5†Your collection】【6†About】【7†⌕ Search】
L1: 
L2: arXiv subjects
L3: 
L4: # Duncan Dauvergne
L5: 
L6: Publications and source records attributed to Duncan Dauvergne.
L7: 
L8: [Button: Copy page link]
L9: 
L10: At least 19 records Linked to original sources
L11: 
L12: arXiv 2026
L13: ### 【8†Down-the-middle isometries for the Airy and KPZ sheets】
L14: We find a new coupling between the Airy sheet $\mathcal{S}$ and the Airy line ensemble $\{ \mathcal{A}_n \}_{n \in \mathbb{N}}$, which we call the down-the-middle isometry. In this coupling, the Airy sheet is encoded by last passage values that start at $\mathcal{A}_k(0)$ for some $k \in \mathbb{N}$ and end on the top line $\mathcal{A}_1$.
L15: Using this coupling, we give a new construction of the (extended) Airy sheet as a scaling limit of Brownian last passage percolation and study coalescence of geodesics in the directed landscape. This coupling extends to discrete polymers and last passage percolation models, as well as to the KPZ line ensemble and KPZ sheet.
L16: math.PR【8†↗】
L17: 
L18: arXiv 2026
L19: ### 【9†The directed landscape from Brownian motion】
L20: We construct an almost sure bijection that recovers the directed landscape on the half-plane from a sequence of independent Brownian motions. This map is the natural scaling limit of the Robinson--Schensted--Knuth (RSK) correspondence. The Brownian motions arise as the marginals of the multi-path stationary horizon associated with the directed landscape.
L21: The inverse map is fully explicit and yields a natural coupling in which Brownian last-passage percolation converges in probability to the directed landscape. As an application, we prove that the directed landscape restricted to a strip can be reconstructed from the parabolic Airy line ensemble, resolving a conjecture of the first author and Zhang.
L22: Along the way we develop two new versions of RSK in the semi-discrete setting, introduce a general theory of sorting via Pitman operators that generates a faithful action of the biHecke monoid, and establish key identities for the multi-path stationary horizon for both the directed landscape and Brownian last-passage percolation.
L23: math.PR【9†↗】
L24: 
L25: arXiv 2026
L26: ### 【10†The directed landscape in half-space】
L27: We prove that two half-space models in the KPZ universality class, exponential last-passage percolation and a family of Poisson-avoiding metrics generalizing colored TASEP, converge to a common scaling limit. This scaling limit is the directed landscape in half-space, a random directed metric in the half-plane ind
… [1748 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:04:01</summary>

````text
<current_time_reminder>It is 2026-12-13 17:04:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:04:07*

````text
exec
let s=load("kwdd1");let a=s.indexOf('We provide a framework');text(s.slice(a-180,a+1600));await eval(load("pp"))(`rm -- base.aux base.toc base.log early.aux early.log early.toc major.py measure.py old.py v2 v3 src;cd ..; rmdir -- ${load('ppdir').split('/').pop()}`);await eval(load('ep'))(`ls checks/references; cat checks/review/brownian.md | head -82;rg -n 'limit|landscape|KPZ|RSK' checks/book/notes/ |grep -Ei 'landscape|kpz|scaling limit' |head -40; head -10 /home/scott/KPZ/README.md;ls /home/scott/.codex/skills/coarse-graining; rg -n 'brownian|\\\\label\\{bm:|\\\\label\\{th:|stationary' extended.tex|tail -65`,3660)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

coupling arguments to extend convergence to other models.
L91: 
L92: math.PR【20†↗】
L93: 
L94: arXiv 2022
L95: ### 【21†The scaling limit of the longest increasing subsequence】
L96: We provide a framework for proving convergence to the directed landscape, the central object in the Kardar-Parisi-Zhang universality class. For last passage models, we show that compact convergence to the Airy line ensemble implies convergence to the Airy sheet. In i.i.d. environments, we show that Airy sheet convergence implies convergence of distances and geodesics to their counterparts in the directed landscape.
L97: Our results imply convergence of classical last passage models and interacting particle systems. Our framework is built on the notion of a directed metric, a generalization of metrics which behaves better under limits. As a consequence of our results, we present a solution to an old problem: the scaled longest increasing subsequence in a uniform permutation converges to the directed geodesic.
L98: math.PR【21†↗】
L99: 
L100: arXiv 2022
L101: ### 【22†The directed landscape】
L102: The conjectured limit of last passage percolation is a scale-invariant, independent, stationary increment process with respect to metric composition. We prove this for Brownian last passage percolation. We construct the Airy sheet and characterize it in terms of the Airy line ensemble. We also show that last passage geodesics converge to random functions with Holder-2/3- continuous paths.
L103: This work completes the construction of the central object in the Kardar-Parisi-Zhang universality class, the directed landscape.
L104: math.PR【22†↗】
L105: 
L106: arXiv 2022
L107: ### 【23†The SIR model in a moving population: propagation of infection and herd immunity】
L108: In a collection of p

geodesics.pdf
geodesics.txt
strict.pdf
strict.txt
2026-12-13 08:07. New section after curvature; actually obtain the Brownian approximation as a theorem from Propositions 4.2 + Lemma 3.1 Response at ordinary horizon S=mL with m∈[M,2M). Normalize n=k^20,Q=Q_n,W=Q²~n^2/3 after curvature, p=g'(t). 
1. Variance parameter. Let κ=κ_{n,t} after (R), bounded between c,C by pressure at 0. For every m, q on inward side or equal p, use Gaussian replacement for two prices u=0,v=0 at - or +[W] and 0, plus ordinary profile approximation (join). For centered diff, E|F_{S,q}(w)-F_{S,q}(0)|=2 sqrt(κ w/π)+O(n^-β Q) at that and all w~W. Coupling horizons for nearby n=k^20 windows: S divisible by two L impossible! Use ordinary profiles at different horizons via tilt sandwich at common earlier r using monge, below. Thus compare κ_{n,t} also with limit D(t) using same underlying sequence of tilt p. Uniform dyadic ratios give convergence at rate. Lipschitz comparison in p at same horizon: for q≥p, G_{N,q}(j)-G_{N,q}(i) ≤ G_{N,p}(j)-G_{N,p}(i), i<j, G_{N,p}=F_{N,p}−p·. By Monge optimal terminal q(i) high relative p(j) gives interchange; otherwise directly compare own endpoint
… [10155 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:04:07</summary>

````text
<current_time_reminder>It is 2026-12-13 17:04:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:04:21*

````text
exec
await eval(load('kwt'))(['"KPZ" "universality" "directed landscape" 2026 arxiv uniqueness theorem Robert Seppäläinen Virag resampling Brownian invariant general stationary distance','"KPZ fixed point" Markov generator characterization invariant Brownian motions convergence non integrable last passage TASEP comparison Quastel','"strong KPZ universality" directed landscape 2026 AI proof FPP first passage percolation'], "wv3","long",5300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_2/aop_54_2.pdf#page=4)
citeturn173search12 [wordlim: 200] Published: 9 months ago; 2026, Vol. ... THE GEOMETRY OF COALESCING RANDOM WALKS, THE BROWNIAN WEB DISTANCE AND KPZ UNIVERSALITY ... The Brownian web distance is the scale-invariant limit of this directed metric. ... We conjecture that our limit theorem can be extended to the full
The KPZ fixed point (https://arxiv.org/abs/1701.00018)
citeturn173academia13 [wordlim: 200] Published: 10.0 years ago; Authors: Konstantin Matetski, Jeremy Quastel, Daniel Remenik ... In the KPZ 1:2:3 scaling limit the formula leads in a transparent way to a Fredholm determinant formula, in terms of analogous kernels based on Brownian motion, for the transition probabilities of the scaling invariant Markov pr
One-sided reflected Brownian motions and the KPZ fixed point (https://arxiv.org/abs/2002.02922)
citeturn173academia14 [wordlim: 200] Published: 6.8 years ago; We show that it has integrable transition probabilities, expressed in terms of Hermite polynomials and hitting times of exponential random walks, and that it converges in the 1:2:3 scaling limit to the KPZ fixed point, the scaling invariant Markov proce
Acta Math., 227 (2021), 115–203 (https://intlpress.com/site/pub/files/_fulltext/journals/acta/2021/0227/0001/ACTA-2021-0227-0001-a003.pdf#page=35)
citeturn173search15 [wordlim: 200] Published: 9 months ago; (KPZ ﬁxed point) The KPZ ﬁxed point is the (unique) Markov ... (Convergence of TASEP) Let hε(t, x) be the rescaled height function
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
citeturn173search0 [wordlim: 200] Published: 5 months ago; Crawled: 6 days ago; Once we have a general formula for the transition probabilities of a model in the KPZ class, we can zoom out in the 1:2:3 scaling ... This is the Markov process of heig
From the totally asymmetric simple exclusion process to the KPZ fixed point (https://sites.math.northwestern.edu/~auffing/SNAP/NSSP18Quastel.pdf#page=1)
citeturn173search16 [wordlim: 200] Published: 9.2 years ago; Crawled: 8 months ago; ** These notes are based on the article [Matetski, Quastel, Remenik, *The KPZ fixed point*, 2016] and give a self-contained exposition of construction of the KPZ fixed point w
Acta Mathematica 2021.227.1.3 (https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/11925-ACTA-2021-0227-0001-a003.pdf#page=41)
citeturn173search17 [wordlim: 200] Published: 5.1 years ago; THE KPZ FIXED POINT 155

These properties follow from Theorem 3.13: (i) since h is a limit and therefore a fixed point of the 1:2:3 rescaling and (ii)–(vii) from the analog properties for TASEP. (iii)–(vi) can alternative
The Annals of Probability (https://www.imstat.org/publications/aop/aop_54_3/aop_54_3.pdf#page=12)
citeturn173sear
… [2348 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:04:22</summary>

````text
<current_time_reminder>It is 2026-12-13 17:04:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:04:30*

````text
exec
await eval(load("kwt"))(['arxiv Quastel Sarkar "KPZ fixed point" Dirichlet form comparison Brownian generator', 'KPZ fixed point generator domain Burgers Brownian measure "generator" Quastel Remenik Matetski 2026 "equation"','"KPZ fixed point" "generator" "invariant" "Dirichlet" exclusion 2026 uniqueness weak energy solutions continuous martingale formulation'],"gen","long",5500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

Convergence of exclusion processes and KPZ equation to the KPZ fixed point (https://arxiv.org/abs/2008.06584)
citeturn174academia12 [wordlim: 200] Published: 6.3 years ago; Authors: Jeremy Quastel, Sourav Sarkar ... We show that under the 1:2:3 scaling, critically probing large space and time, the height function of finite range asymmetric exclusion processes and the KPZ equation converge to the KPZ fixed poi
The KPZ fixed point (https://arxiv.org/abs/1701.00018)
citeturn174academia13 [wordlim: 200] Published: 10.0 years ago; Authors: Konstantin Matetski, Jeremy Quastel, Daniel Remenik ... Both the KPZ fixed point and TASEP are shown to be stochastic integrable systems in the sense that the time evolution of their transition probabilities can be linearized through a new Brownian scattering transform and its discre
The KPZ fixed point and Brownian motion share the same null sets (https://arxiv.org/abs/2604.03358)
citeturn174academia14 [wordlim: 200] Published: 8 months ago; We show that the increments of the KPZ fixed point started from arbitrary initial data are \emph{mutually} absolutely continuous with respect to Brownian motion with diffusion parameter $2$ on compacts, extending the one-sided Brownian absolute conti
One-sided reflected Brownian motions and the KPZ fixed point (https://arxiv.org/abs/2002.02922)
citeturn174academia15 [wordlim: 200] Published: 6.8 years ago; Title: One-sided reflected Brownian motions and the KPZ fixed point
Authors: Mihai Nica, Jeremy Quastel, Daniel Remenik
Title: One-sided reflected Brownian motions and the KPZ fixed point
Authors: Mihai Nica, Jeremy Quastel, Daniel Remenik
Date: Fri Feb
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
citeturn174search0 [wordlim: 200] Published: 5 months ago; Crawled: 6 days ago; Another easy thing to check about EW is that the invariant measure is Brownian motion with variance 𝐷2⁢𝜈 plus any 𝑏⁢𝑥. ... where 𝐿 is the generator. ... where ˆA⁡(
From the totally asymmetric simple exclusion process to the KPZ fixed point (https://sites.math.northwestern.edu/~auffing/SNAP/NSSP18Quastel.pdf#page=1)
citeturn174search16 [wordlim: 200] Published: 9.2 years ago; Crawled: 8 months ago; ** These notes are based on the article [Matetski, Quastel, Remenik, *The KPZ fixed point*, 2016] and give a self-contained exposition of construction of the KPZ fixed point w
The KPZ fixed point and Brownian motion share the same null sets (https://arxiv.cnoctave.top/pdf/2604.03358#page=2)
citeturn174search17 [wordlim: 200] Published: 8 months ago; Crawled: 3 weeks ago; In [MQR21], Matetski-Quastel-Remenik constructed the KPZ fixed point as a Markov process in \(t\), and they showed that it is a limit of the height function evolution of the totally asymmetric simple exclusion proc
The KPZ fixed point and Brownian motion share
… [2543 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:04:32</summary>

````text
<current_time_reminder>It is 2026-12-13 17:04:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:04:42*

````text
exec
let s=await eval(load('kw'))({open:[{ref_id:"https://arxiv.org/pdf/2412.13032"},{ref_id:"https://arxiv.org/pdf/2008.06584"}]},'long','dzqs',false);text(s.slice(0,3200));text(s.slice(-1400));await eval(load('ep'))("ls -lh /home/scott/KPZ |head -15; rg -n 'centered|label\\{th:bm\\}|\\\\label\\{bm:' extended.tex|tail -30;head -40 /home/scott/.codex/skills/coarse-graining/SKILL.md ;head -35 /home/scott/.codex/skills/honest-publication/SKILL.md",1310)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/pdf/2412.13032)
citeturn175view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 53; Source: open({"ref_id":"https://arxiv.org/pdf/2412.13032","lineno":null}); Total lines: 3688
L0@P0: Characterization of the directed landscape from the KPZ fixed point
L1@P0: Duncan Dauvergne ∗ Lingfu Zhang †
L2@P0: September 11, 2025
L3@P0: Abstract
L4@P0: We show that the directed landscape is the unique coupling of the KPZ fixed point from all
L5@P0: initial conditions satisfying three natural properties: independent increments, monotonicity, and
L6@P0: shift commutativity. Equivalently, we show that the directed landscape is the unique directed
L7@P0: metric on R
L8@P0: 2 with independent increments and KPZ fixed point marginals. This unifies the two
L9@P0: central objects in the KPZ universality class.
L10@P0: Our main theorem also provides a general framework for proving convergence to the directed
L11@P0: landscape given convergence to the KPZ fixed point. We apply this framework to prove landscape convergence in a range of models: exotic couplings of ASEP and TASEP, the random
L12@P0: walk and Brownian web distances, and a class of non-integrable asymmetric exclusion processes
L13@P0: with the basic coupling that perturb off of TASEP (this final class requires random initial data).
L14@P0: All of our convergence theorems are new except for colored TASEP, where we provide a short
L15@P0: alternative proof.
L16@P0: Contents
L17@P0: 1 Introduction 2
L18@P0: 2 Preliminaries 11
L19@P0: 3 Main characterization: proof of Theorem 1.1 16
L20@P0: 4 Branching point estimation: proof of Proposition 3.11 24
L21@P0: 5 Variants of the characterization theorem 29
L22@P0: 6 Web distances 32
L23@P0: 7 Exclusion processes 36
L24@P0: 8 References 49
L25@P0: ∗Department of Mathematics, University of Toronto, Canada. e-mail: [email redacted]
L26@P0: †The Division of Physics, Mathematics and Astronomy, Caltech, Pasadena, CA, USA. e-mail: [email redacted]
L27@P0: 1
L28@P0-1: arXiv:2412.13032v3 [math.PR] 9 Aug 20251 Introduction
L29@P1: The KPZ (Kardar-Parisi-Zhang) universality class is a broad family of one-dimensional random
L30@P1: growth models and two-dimensional random metric or polymer models that exhibit the same behaviour under rescaling. The past twenty-five years have seen a period of intense and fruitful
L31@P1: research on this class, propelled by the discovery of a handful of exactly solvable models, including
L32@P1: certain exclusion processes, directed polymers, last passage percolation, and the KPZ equation
L33@P1: itself. For background, we refer the reader to [Qua12, Cor12, Rom15, BG16, Zyg22, Gan22] and
L34@P1: references therein.
L35@P1: The KPZ fixed point is the universal scaling limit for growth models in the KPZ class, and the
L36@P1: directed landscape is the universal scaling limit f
… [13958 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:04:43</summary>

````text
<current_time_reminder>It is 2026-12-13 17:04:43 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:04:52 UTC

The natural target here is the **KPZ fixed point**, with the directed landscape as its random evolution kernel. At fixed edge law, we scale distance by \(n\), transverse position by \(n^{2/3}\), and centered passage time by \(n^{1/3}\). I’ll treat the earlier FPP estimates as inputs and keep the new argument separate.

*Tool call — 2026-12-13 17:04:59*

````text
exec
let s=await eval(load('kw'))({open:[{ref_id:'https://arxiv.org/abs/2008.06584'},{ref_id:'https://arxiv.org/pdf/2008.06584v4'},{ref_id:"https://arxiv.org/pdf/1701.00018"}]},'long','qz',false);text(s.slice(0,3200));text(s.match(/^.*(generator|Dirichlet form|finite range|backward).*$/gim)?.slice(-15))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

[2008.06584] Convergence of exclusion processes and KPZ equation to the KPZ fixed point (https://arxiv.org/abs/2008.06584)
citeturn176view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2008.06584","lineno":null}); Total lines: 166
L0: 【0†Search】 【1†Submit】 【2†Donate†info.arxiv.org】 【3†Log in】
L1: 
L2: Search arXiv [Input: Search papers by title, author, abstract, or ID...] [Input] [Input]
L3: 
L4: Press Enter to search · 【4†Advanced search】
L5: 
L6: # Mathematics > Probability
L7: 
L8: This paper has been withdrawn by Jeremy Quastel
L9: 
L10: [Submitted on 14 Aug 2020 (【5†v1】), last revised 7 May 2025 (this version, v7)]
L11: # Title:Convergence of exclusion processes and KPZ equation to the KPZ fixed point
L12: 
L13: Authors:【6†Jeremy Quastel】, 【7†Sourav Sarkar】
L14: 
L15: View a PDF of the paper titled Convergence of exclusion processes and KPZ equation to the KPZ fixed point, by Jeremy Quastel and Sourav Sarkar
L16: 
L17: 【8†No PDF available, click to view other formats】
L18: > Abstract:We show that under the 1:2:3 scaling, critically probing large space and time, the height function of finite range asymmetric exclusion processes and the KPZ equation converge to the KPZ fixed point, constructed earlier as a limit of the totally asymmetric simple exclusion process through exact formulas.
L19: > Consequently, based on recent results of \cite{wu},\cite{DM20}, the KPZ line ensemble converges to the Airy line ensemble.
L20: > For the KPZ equation we are able to start from a continuous function plus a finite collection of narrow wedges. For nearest neighbour exclusions, we can take (discretizations) of height functions with $h(x)\le C(1+|x|)$. For non-nearest neighbour exclusions, we are restricted at the present time to a class of (random) initial data, dense in continuous functions in the topology of uniform convergence on compacts.
L21: > The method is by comparison of the transition probabilities of finite range exclusion processes and the totally asymmetric simple exclusion processes using energy estimates.
L22: Comments:  | A shift is missing in \eqref{5.14}. This ruins the averaging argument in the lines which follow. Without that, applying Schwartz's inequality the right hand side of (5.9) is O(1) instead of O(\ep^{1/2}). The main estimates (6.1) and (6.2) (and therefore the main results) should be true, but presently there is a gap in the proof
L23: Subjects:  | Probability (math.PR); Mathematical Physics (math-ph)
L24: Cite as:  | 【9†arXiv:2008.06584】 [math.PR]
L25:    | (or 【10†arXiv:2008.06584v7】 [math.PR] for this version)
L26:    | 【11†https://doi.org/10.48550/arXiv.2008.06584†doi.org】 arXiv-issued DOI via DataCite
L27: ## Submission history
L28: 
L29: From: Jeremy Quastel [【12†view email】]
L30: 【5†[v1]】 Fri, 14 Aug 2020 21:58:49 UTC (18 KB)
L31: 【13†[v2]】 Tue, 18 Aug 2020 14:50:45 UTC (18 KB)
L32: 【14†[v3]】 Mon, 5 Oct 2020 21:37
… [1091 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:05:01</summary>

````text
<current_time_reminder>It is 2026-12-13 17:05:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:05:06*

````text
exec
await eval(load('kwt'))(['"KPZ fixed point" "Dirichlet form" new 2026 energy estimates TASEP asymmetric finite range exclusion comparison convergence Tsai','"KPZ fixed point" "comparison" generator energy 2026 Quastel Aggarwal Sarkar fixed gap 2026 ASEP non-nearest neighbor virag','"stationary" "characterization" "KPZ fixed point" generator 2026 scaling fixed point uniqueness abstract KPZ growth axioms first passage arxiv'], "compp","long",5300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

SCALING LIMIT OF THE (https://www.math.columbia.edu/~milind/papers/colored_ASEP_S6V_scaling_limit.pdf#page=2)
citeturn177search12 [wordlim: 200] Published: 1.1 years ago; was introduced and named the KPZ fixed point, using exact determinantal formulas for TASEP ... Quastel-Sarkar later extended this to the
uncolored ASEP (and KPZ equation) in [QS22], by a careful comparison of its generator to that of
uncolor
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
citeturn177search0 [wordlim: 200] Published: 5 months ago; Crawled: 6 days ago; We describe some of the surprising mathematics that has developed in the last quarter century out of the study of one-dimensional random growth models. ... There is a s
Differential equations for the KPZ and periodic KPZ fixed points (https://sites.lsa.umich.edu/baik/wp-content/uploads/sites/1324/2024/08/KPZdiff.pdf#page=1)
citeturn177search13 [wordlim: 200] Published: 4.3 years ago; The KPZ fixed point is a 2d random field, conjectured to be the universal limiting fluctuation field for the height function of models in the KPZ universality class. ... Discussions on the diffe
1 Introduction (https://sites.lsa.umich.edu/baik/wp-content/uploads/sites/1324/2024/08/PTASEPpropertiesarXive.pdf#page=2)
citeturn177search14 [wordlim: 200] Published: 6.3 years ago; Crawled: 8 months ago; The limit, the KPZ fixed point, was constructed recently by Matetski, Quastel and Remenik, [30] and also by Dauvergne, Ortmann and Virag [17]. ... As a result, the relaxation time limit of the one-point dis
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/full/10.1137/25M1805643)
citeturn177search1 [wordlim: 200] Published: 5 months ago; Crawled: 2 weeks ago; KPZ growth models like PNG don’t really have an invariant measure because there is a nontrivial height shift. ... ## 6 FAQ. ... The KPZ equation (1.1) is a stocha
# KPZ FIXED POINT CONVERGENCE OF THE ASEP AND STOCHASTIC SIX-VERTEX MODELS (https://accelresearching.com/accel-zinc-picolinate-50mg/?_=%2Fpdf%2F2412.18117%23nLw79nwZb1b3uPkZUsgpm5M%3D#page=1)
citeturn177search15 [wordlim: 200] Published: 2.0 years ago; Crawled: 6 days ago; # KPZ FIXED POINT CONVERGENCE OF THE ASEP AND STOCHASTIC SIX-VERTEX MODELS ... We consider the stochastic six-vertex (S6V) model and asymm
INTRODUCTION TO KPZ (https://www.isibang.ac.in/~athreya/archive/spde/kpzquastel.pdf#page=1)
citeturn177search16 [wordlim: 200] Published: 14.8 years ago; JEREMY QUASTEL ... Dynamic scaling exponent 6 ... KPZ fixed point 20 ... Comparison 30
INTRODUCTION TO KPZ

JEREMY QUASTEL

CONTENTS

1. A physical introduction 2  
1.1. KPZ/Stochastic Burgers/Scaling exponent 2  
1.2. Physical derivation 3  
1.3. Scaling 4 
arXiv Troller (https://arxiv-troller.com
… [2348 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:05:07</summary>

````text
<current_time_reminder>It is 2026-12-13 17:05:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:05:14*

````text
exec
await eval(load('kwt'))(['"the directed landscape from Brownian motion" "stationary" multipath arxiv limit Busemann','"Stationary horizon" KPZ "invariance" Markov Pitman Brownian characterization common Airy sheet "intertwining"'], 'dv0',"medium",3650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The directed landscape from Brownian motion (https://www.researchgate.net/publication/404958552_The_directed_landscape_from_Brownian_motion)
citeturn178search0 [wordlim: 200] Published: 6 months ago; Crawled: 3 months ago; theory of multi-path Busemann functions for the directed landscape. ... That is, for any t<z, the path π[t,z]has maximal length among all path τ from (t, π(t)) ... way to take a limit of L
University of Chicago Probability and Statistical Physics Seminar (https://math.uchicago.edu/~probstatphys/)
citeturn178search1 [wordlim: 200] Crawled: 3 days ago; Title: The stationary horizon as a universal object for KPZ models ... The SH is a coupling of Brownian motions with drifts, indexed by the real line, and it describes the unique coupled invariant measures for the directed landscape.
Probability Theory and Related Fields (https://www.math.utah.edu/~firas/Papers/KPZBusemanns.pdf#page=2)
citeturn178search12 [wordlim: 200] Published: 10 months ago; 1.1 Invariant measures of the KPZ equation ... 1.4.1 The O’Connell-Yor polymer and intertwining . . . . . . . . . . . . . . . . . . . . . . . . ... 1.4.3 Stationary horizon and KPZ universality . . . . . . . . . . . . . . . . . . . . . . . . . . .
The stationary horizon as the central multi-type invariant measure in the KPZ universality class (https://www.researchgate.net/publication/371684676_The_stationary_horizon_as_the_central_multi-type_invariant_measure_in_the_KPZ_universality_class)
citeturn178search2 [wordlim: 200] Published: 3.5 years ago; Crawled: 3 months ago; ability for the running maximum of Brownian motion [110, Theorem 4.24 and Exercise
The directed landscape (https://pith.science/paper/1812.00309)
citeturn178search3 [wordlim: 200] Published: 8.0 years ago; Crawled: last week; This table labels the abstract only (arXiv listing abstract v7). ... The conjectured limit of last passage percolation is a scale-invariant, independent, stationary increment process with respect to metric composition.  | background 0.96  | 0.05  | 0.34  | speculative 
Top arXiv papers (https://scirate.com/?date=2026-10-02&page=188&range=56)
citeturn178search4 [wordlim: 200] Crawled: today; @misc{2609.35124, author = {Manan Bhatia}, title = {{A} non-trivial dynamics on the directed landscape}, year = {2026}, eprint = {2609.35124}, note = {arXiv:2609.35124v1} }[Button: Copy Citation] ... We prove the existence of a non-trivial continuous stationary reversible dynamics on the
The starting point of a directed geodesic is special (https://sex8x8.com/__proxy/arxiv.org/pdf/2609.39675#page=3)
citeturn178search13 [wordlim: 200] Crawled: last month; The proof of singularity relies on the fact that the asymptotic fluctuations of rescaled geodesic increments near the starting point are different than those of increments near an interior point, Theorem 4.8, established using sharp upper tai
The starting point of a directed geodesic is special (h
… [698 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:05:15</summary>

````text
<current_time_reminder>It is 2026-12-13 17:05:15 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:05:25*

````text
exec
let s=await eval(load('kw'))({find:[{ref_id:'https://arxiv.org/pdf/2412.13032',pattern:'stationary'},{ref_id:'https://arxiv.org/pdf/2412.13032',pattern:'Theorem 1.1.'}]},"long","zdf",false);text(s.slice(0,3200));text(s.match(/^.*(1.1.|axiom|stationary|marginal).*$/gim)?.slice(-22))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/pdf/2412.13032)
citeturn179view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 53; Source: find({"ref_id":"https://arxiv.org/pdf/2412.13032","pattern":"stationary"}); Total lines: 3688
L750@P14: A quantitative comparison with Brownian motion for A was first achieved in [CHH23, Theorem
L751@P14: 1.1] (see also [Ham22] for an earlier comparison to Brownian bridge). In that paper the authors
L752@P14: showed that dν
L753@P14: dµ ∈ L
L754@P14: p
L755@P14: (µ) for all p < ∞, a result that would also suffice for our purposes.
L756@P14: 2.3 The stationary horizon
L757@P14: We end the preliminary section by describing the stationary measure for the directed landscape.
L758@P14: This stationary measure is the stationary horizon, constructed in [Bus24, SS23] and connected
--------------------------------------------------------------------------------
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/pdf/2412.13032)
citeturn179view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 53; Source: find({"ref_id":"https://arxiv.org/pdf/2412.13032","pattern":"Theorem 1.1."}); Total lines: 3688
L170@P3: independent increments and KPZ fixed point marginals.
L171@P3: Setting some notation, for an upper semicontinuous function f ∶ R → R∪{−∞}, we write (htf, t ≥ 0)
L172@P3: for the KPZ fixed point evolution started from the initial condition f. When we use this notation
L173@P3: for random f, we always assume that the KPZ fixed point evolution is independent of f. Here and
L174@P3: throughout the paper, we write Q4
L175@P3: ↑
L176@P3: = Q4 ∩ R
L177@P3: 4
L178@P3: ↑
L179@P3: .
L180@P3: Theorem 1.1. Suppose that M ∶ Q4
L181@P3: ↑ → R is a random function satisfying:
L205@P3: and we would recover a directed landscape defined only on the strip R × I.
L206@P3: 2. The KPZ fixed point marginal assumption can be alternately phrased as saying that for fixed
L207@P3: p ∈ Q2, we have M(p; ⋅)
L208@P3: d
L209@P3: = L(p; ⋅). Johansson and Rahman [JR21] and Liu [Liu22] derived
L210@P3: different exact formulas for this law, neither of which is a special case of the KPZ fixed point
L211@P3: formula. Theorem 1.1 can alternately be viewed as a uniqueness theorem for the directed
L212@P3: landscape given either the Johansson-Rahman or Liu multi-time formulas.
L213@P3-4: 4We also give an alternate version of Theorem 1.1 that characterizes the directed landscape as the
L214@P4: unique coupling of the KPZ fixed point satisfying certain natural conditions. This version, while
L215@P4: not difficult to show given Theorem 1.1, may better demonstrate how the characterization links
L216@P4: back to couplings of discrete models.
L217@P4: Let NW ⊂ UC0 be the set of functions f ∶ R → R∪{−∞} such that {x ∶ f(x) > −∞} is a finite subset
L218@P4: of Q, and f(R) ⊂ 
… [1699 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:05:26</summary>

````text
<current_time_reminder>It is 2026-12-13 17:05:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:05:45</summary>

**Setting up shared Brownian**

</details>

*Tool call — 2026-12-13 17:05:46*

````text
exec
text((load('kwqz')||'').slice(-2600));await eval(load('ep'))("cat checks/scope.md |head -35; sed -n '7502,7546p;7593,7642p' extended.tex",1900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

pendent Brownian motion height functions (or discrete versions of it). But Brownian motions are not
L99@P1: invariant for Hopf’s formula (see [FM00] for the computation). Our story has a stronger parallel in the
L100@P1: dispersionless (ν → 0) limit of the (integrated) Korteweg-de Vries (KdV) equation
L101@P1: ∂th = λ(∂xh)
L102@P1: 2 + ν∂3
L103@P1-2: xh.THE KPZ FIXED POINT 3
L104@P2: Brownian motions are invariant for all ν (at least in the periodic case [QV08]). But as far as we are
L105@P2: aware, the zero dispersion limit has only been done on a case by case basis, with no general formulas.
L106@P2: One can imagine that the various schemes lead to different weak solutions of the ill-posed HamiltonJacobi equation ∂th = λ(∂xh)
L107@P2: 2
L108@P2: , with only the vanishing viscosity solution being characterized so far,
L109@P2: through the entropy condition in its various manifestations. However, in our situation, where h(t, x)
L110@P2: is locally Brownian in x, it is far from clear that the notion of weak solution can have any meaning
L111@P2: whatsoever.
L112@P2: The KPZ fixed point is given by a variational formula (see Thm. 4.18), analogous to (1.3), but with a
L113@P2: residual forcing noise, the Airy sheet. Unfortunately, our techniques do not allow us to characterize
L114@P2: this noise. Instead, we obtain a complete description of the Markov field h(t, x) itself through the exact
L115@P2: calculation of its transition probabilities. These transition probabilities are given in (4.7) and define the
L116@P2: invariant Markov process.
L117@P2: The strong KPZ universality conjecture (still wide open) is that this fixed point is the limit under
L118@P2: the scaling (1.1) for any model in the class, loosely characterized by having: 1. Local dynamics; 2.
L119@P2: Smoothing mechanism; 3. Slope dependent growth rate (lateral growth); 4. Space-time random forcing
L120@P2: with rapid decay of correlations. Alternatively, convergence to the fixed point can be taken as the
L121@P2: definition of the KPZ universality class.
L122@P2: Universal fixed points are a theme in probability and statistical physics: 2d critical Ising, SLE,
L123@P2: Liouville quantum gravity/Brownian map, the Brownian web, and the continuum random tree have
L124@P2: offered asymptotic descriptions for huge classes of models. In general, these have been obtained as
L125@P2: non-linear transformations of Brownian motions or Gaussian free fields, and their description relies to a
L126@P2: large degree on symmetry - often conformal invariance.
L127@P2: In the case of φ
L128@P2: 4
L129@P2: d

# Scope of proof checks

The request concerns the planar fluctuation upper bound in the FPP-variance project. Work in a separate local directory, retain earlier files, and use only read access to the project. No pushing, publishing, changes to shared environments, or heavy formalization build. The target in the planar isotropic case is a uniform upp
… [6909 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:05:46</summary>

````text
<current_time_reminder>It is 2026-12-13 17:05:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:06:04</summary>

**Formulating lowest-path duality**

</details>

*Tool call — 2026-12-13 17:06:06*

````text
exec
let s=await eval(load('kw'))({find:[{ref_id:"https://arxiv.org/pdf/1701.00018",pattern:"Fredholm determinant"},{ref_id:"https://arxiv.org/pdf/1701.00018",pattern:"scattering transform"},{ref_id:"https://arxiv.org/pdf/1701.00018",pattern:"Brownian hitting"}]},'long','mqr',false);text(s.slice(0,4800));text(s.match(/^.*(4\.7|Theorem 4|4.1[012]|scattering).*$/gim)?.slice(-26))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

The KPZ fixed point (https://arxiv.org/pdf/1701.00018)
citeturn180view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 51; Source: find({"ref_id":"https://arxiv.org/pdf/1701.00018","pattern":"Fredholm determinant"}); Total lines: 7282
L0@P0: THE KPZ FIXED POINT
L1@P0: KONSTANTIN MATETSKI, JEREMY QUASTEL, AND DANIEL REMENIK
L2@P0: ABSTRACT. An explicit Fredholm determinant formula is derived for the multipoint distribution of the
L3@P0: height function of the totally asymmetric simple exclusion process (TASEP) with arbitrary right-finite
L4@P0: initial condition. The method is by solving the biorthogonal ensemble/non-intersecting path representation
L5@P0: found by [Sas05; BFPS07]. The resulting kernel involves transition probabilities of a random walk forced
L6@P0: to hit a curve defined by the initial data.
L7@P0: In the KPZ 1:2:3 scaling limit the formula leads in a transparent way to a Fredholm determinant
L8@P0: formula, in terms of analogous kernels based on Brownian motion, for the transition probabilities of
L9@P0: the scaling invariant Markov process at the centre of the KPZ universality class. The formula readily
L10@P0: reproduces known special self-similar solutions such as the Airy1 and Airy2 processes. The process takes
L143@P2: versions, the Airy processes [Joh00; Joh03; Sas05; BFPS07; BFP07; BFP10]. In this article, motivated
L144@P2: by the probabilistic interpretation of the path integral forms of the kernels in the Fredholm determinant
L145@P2: formulas for these processes, and exploiting the skew time reversibility of TASEP, we are able to obtain
L146@P2: a general formula in which the TASEP kernel is given by a transition probability of a random walk
L147@P2: forced to hit the initial data.
L160@P3: equations hold. This is done by obtaining a uniform bound on the local Hölder β < 1/2 norm of the
L161@P3: approximating Markov fields. The proof is in Appx.C.2. Sec. 4 opens with the introduction of the
L162@P3: Brownian scattering transform, which is the main ingredient in our Fredholm determinant formulas for
L163@P3: the KPZ fixed point, while Sec. 4.2 gives the general formulas for the transition probabilities of the KPZ
L243@P4: particular, there is a rightmost particle)2,3and let n1, . . . , nm be distinct positive integers. Then for
L244@P4: t > 0 we have
L245@P4: P(Xt(nj ) > aj , j = 1, . . . , m) = det(I − χ¯aKtχ¯a)
L246@P4: `
L247@P4: 2({n1,...,nm}×Z)
L248@P4: , (2.5)
L249@P4: where det is the Fredholm determinant (see (A.1) for the definition),
L250@P4: Kt(ni, xi; nj , xj ) = −Q
L251@P4: nj−ni
L252@P4: (xi, xj )1ni<nj +
L253@P4: Xnj
L254@P4: k=1
L255@P4: Ψ
L256@P4: ni
L257@P4: ni−k
L258@P4: (xi)Φnj
L259@P4: nj−k
L260@P4: (xj ), (2.6)
L261@P4: and where4
L262@P4: Q(x, y) = 1
L263@P4: 2
L264@P4: x−y
L265@P4: 1x>y
L266@P4: and5, for k ≤ n − 1,
L267@P4: Ψ
L268@P4: n
L269@P4: k
L270@P4: (x) = 1
L271@P4: 2πi
L272@P4: I
L273@P4: Γ0
L274@P4: dw
L
… [3312 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:06:08</summary>

````text
<current_time_reminder>It is 2026-12-13 17:06:08 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:06:20</summary>

**Checking determinant antisymmetry**

</details>

*Tool call — 2026-12-13 17:06:22*

````text
exec
text(load("kwmqr").split('L2920@P20').pop().slice(0,3200));text(load("kwmqr").split('L3054@P21')[1].slice(0,2700))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

: In (3.26) we defined the extended version of the Brownian scattering transform, which in view of
L2921@P20: (4.2) can be written
L2922@P20: K
L2923@P20: hypo(h)
L2924@P20: t,ext = −e
L2925@P20: (xj−xi)∂
L2926@P20: 2
L2927@P20: 1xi<xj + (S
L2928@P20: hypo(h
L2929@P20: x,−)
L2930@P20: t,x−xi
L2931@P20: )
L2932@P20: ∗St,−x+xj
L2933@P20: + (St,x−xi)
L2934@P20: ∗S
L2935@P20: hypo(h
L2936@P20: x,+)
L2937@P20: t,−x+xj
L2938@P20: − (S
L2939@P20: hypo(h
L2940@P20: x,−)
L2941@P20: t,x−xi
L2942@P20: )
L2943@P20: ∗S
L2944@P20: hypo(h
L2945@P20: x,+)
L2946@P20: t,−x+xj
L2947@P20: . (4.5)
L2948@P20: For fixed t, and after conjugating by
L2949@P20: ϑf(xi, u) = ϑi(u)f(xi, u) with ϑi(u) = (1 + u
L2950@P20: 2
L2951@P20: )
L2952@P20: 2i
L2953@P20: (4.6)
L2954@P20: and cutting off by χa (see (2.4)), the Brownian scattering transform is continuous on UC:
L2955@P20: 21Thm. 4.1 also asks for the kernel to be conjugated by ϑ, but as can be seen from the arguments in Appx. A, this is not
L2956@P20: necessary for the single-time kernel.
L2957@P20: 22The derivation in [QR19] takes a different route, starting with known path integral kernel formulas for the Airy2 process
L2958@P20: and passing to limits. These known formulas themselves arise from the exact TASEP formulas for step initial data. Here we
L2959@P20: have started from general initial data and derived K
L2960@P20: hypo(h)
L2961@P20: t
L2962@P20: in a multi-point formula at a later time. Specializing the present
L2963@P20: derivation to the one-point case, the two routes are linked through time inversion, as explained around (2.12).
L2964@P20: 23[QR19] works with the epi version of K
L2965@P20: hypo(h)
L2966@P20: t
L2967@P20: , which is defined by considering the hitting probabilities of the epigraph
L2968@P20: of a lower semicontinuous function (see (3.13)), and only in the case t = 1, but the proof can be adapted straightforwardly.
L2969@P20: That paper also works under an additional regularity assumption on the barrier function, the more general setting which we
L2970@P20-21: work with here can be handled as in Appx. A.THE KPZ FIXED POINT 22
L2971@P21: Theorem 4.1. For fixed a1, . . . , am > −∞ and t > 0, h 7−→ ϑχaK
L2972@P21: hypo(h)
L2973@P21: t,ext χaϑ
L2974@P21: −1
L2975@P21: is a continuous map
L2976@P21: from UC into the trace class operators on L
L2977@P21: 2
L2978@P21: ({x1, · · · , xm} × R).
L2979@P21: Moreover, a UC function h can be recovered from its Brownian scattering transform K
L2980@P21: hypo(h)
L2981@P21: t,ext :
L2982@P21: Theorem 4.2. (Inversion Formula) For any h ∈ UC,
L2983@P21: lim
L2984@P21: t&0
L2985@P21: detI − χaK
L2986@P21: hypo(h)
L2987@P21: t,ext χa
L2988@P21: 
L2989@P21: L2({x1,...,xm}×R)
L2990@P21: =
L2991@P21: Ym
L2992@P21: j=1
L2993@P21: 1h(xj )≤aj.
L2994@P21: The fact that the kernel appearing in Thm. 4.1 is trace class will be proved in Appx. A; the continuity
L2995@P21: stated in the result follows from the arguments in App
… [2949 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:06:22</summary>

````text
<current_time_reminder>It is 2026-12-13 17:06:22 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:06:37</summary>

**Checking transform signs**

</details>

*Tool call — 2026-12-13 17:06:39*

````text
exec
text(load("kwmqr").match(/^.*(3.26|4\.2\)|the limit|S.*hypo).*$/gim)?.slice(-22))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["L3026@P21: x1 < · · · < xm, we have","L3073@P21: is just an upside down version of the Brownian scattering transform introduced in (4.2),","L3159@P22: where the last equality follows from using the epi version of the expansion (4.2) split at x = 0. As a","L3172@P22: to pass to the limit and obtain (4.9). The difficulty is that in this Fredholm determinant we are missing","L3926@P29: dµ(x1)· · · dµ(xn) det [K(xi, xj )]n","L2919@P20: (4.2) as `1 → ∞ and `2 → ∞.","L2920@P20: In (3.26) we defined the extended version of the Brownian scattering transform, which in view of","L2921@P20: (4.2) can be written","L3073@P21: is just an upside down version of the Brownian scattering transform introduced in (4.2),"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:06:39</summary>

````text
<current_time_reminder>It is 2026-12-13 17:06:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:06:50*

````text
exec
text([load("ep"),load("epfile")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:06:50</summary>

````text
<current_time_reminder>It is 2026-12-13 17:06:50 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:07:04</summary>

**Setting up endpoint tilt**

</details>

*Tool call — 2026-12-13 17:07:05*

````text
exec
text(load("kwmqr").split('L2920')[0].slice(-1500))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

6662@P45: (X). However, the derivation of
L6704@P45: is invertible. Thus, using (D.5), we deduce that detI − K
L6705@P45: 
L6706@P45: is the same as
L6707@P45: detI−(I+N
L6708@P45: 1/2W+N1/2
L6709@P45: )
L6710@P45: −1N1/2W(n)KdW−N1/2
L6711@P45: 
L6712@P45: with W
L6713@P45: (n)
L6714@P45: i,j = Wi,n1j=n. Using the cyclic property
L6715@P45: of the Fredholm determinant we deduce now that det(I − K) = det(I − Ke) with
L6716@P45: Ke = K
L6717@P45: dW−N1/2
L6718@P45: (I + N
L6719@P45: 1/2W+N1/2
L6720@P45: )
L6721@P45: −1N1/2W(n)
L6722@P45: .
L6723@P45: Since only the last column of W(n)is non-zero, the same holds for Ke, and thus
L6724@P45: det(I − K) = det(I − Ken,n)L2(X). (D.6)
L6725@P45: Our goal is thus to compute Ken,n. We have, for 0 ≤ k ≤ n − i,
L6726@P45: h
L6727@P45: (N
--------------------------------------------------------------------------------
The KPZ fixed point (https://arxiv.org/pdf/1701.00018)
citeturn180view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 51; Source: find({"ref_id":"https://arxiv.org/pdf/1701.00018","pattern":"scattering transform"}); Total lines: 7282
L2910@P20: can write p0,z(no hit h on [0, `], `, u) as p0,z(`, u) − p0,z(hit h on [0, `], `, u) which is just e
L2911@P20: `∂2
L2912@P20: (z, u) −
L2913@P20: R `
L2914@P20: 0
L2915@P20: pz(τ ∈ ds)e
L2916@P20: (`−s)∂
L2917@P20: 2
L2918@P20: (B(τ ), u). Therefore the right hand side of (4.1) goes to the right hand side of
L2919@P20: (4.2) as `1 → ∞ and `2 → ∞.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:07:05</summary>

````text
<current_time_reminder>It is 2026-12-13 17:07:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:07:13*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:07:13 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:07:13</summary>

````text
<current_time_reminder>It is 2026-12-13 17:07:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:07:25*

````text
exec
text([load("kwmqr").length]);await eval(load("ep"))("sed -n '134,165p;212,242p' extended.tex; head -50 checks/registry.py",1460)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[18847]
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
 \frac{T((0,i),z_n+(0,j))-T(0,z_n)-p(j-i)}{\sqrt w}\,.
\end{equation}
Interpolate linearly in each variable on each square of the grid. A two-sided Brownian motion starts at zero and has independent standard Brownian motions on the two half-lines.

\begin{maintheorem}[The two ends]\label{th:bm}
Assume~\eqref{U}. There is a positive H\"older continuous function~$\sigma$ on~$[-1,1]$ such that if~$t\to t_*$, $w\to\infty$ and~$w/n^{2/3}\to0$, then
\begin{equation}\label{main:bm}
 Z_{n,w}(u,v)\ \Longrightarrow\
 \sigma(t_*)\big(\Bw_1(u)+\Bw_2(v)\big)
\end{equation}
in the topology of uniform convergence on compact sets, with independent two-sided Brownian motions~$\Bw_1,\Bw_2$. Along any subsequence on which~$X_{z_n}$ converges in law the convergence holds jointly, with~$X_{z_n}$ having a limit independent of the two Brownian motions.
\end{maintheorem}

This leaves open the identification, and even the uniqueness, of the limiting law of the passage time at a fixed pair of rescaled endpoints.

\section{Passage times and crossings}\label{basics}

The proof uses two properties of the weight law at quite different points. The exponential moment gives concentration on the scale of the square root of the distance. Usefulness ensures that a long geodesic contains a positive density of edges whose weights can be decreased. We begin by separating these inputs.

A walk may repeat edges. Its cost~$T(\pi)$ counts their weights wit
… [5219 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:07:25</summary>

````text
<current_time_reminder>It is 2026-12-13 17:07:25 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:07:40</summary>

**Developing local influence estimates**

</details>

*Tool call — 2026-12-13 17:07:40*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:07:40 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:07:40</summary>

````text
<current_time_reminder>It is 2026-12-13 17:07:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:07:53</summary>

**Identifying law from determinants**

</details>

*Tool call — 2026-12-13 17:07:53*

````text
exec
text(load("kwmqr").split('L2920')[0].slice(-1550));text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

el into one of a kernel acting on L
L6661@P45: 2
L6662@P45: (X). However, the derivation of
L6704@P45: is invertible. Thus, using (D.5), we deduce that detI − K
L6705@P45: 
L6706@P45: is the same as
L6707@P45: detI−(I+N
L6708@P45: 1/2W+N1/2
L6709@P45: )
L6710@P45: −1N1/2W(n)KdW−N1/2
L6711@P45: 
L6712@P45: with W
L6713@P45: (n)
L6714@P45: i,j = Wi,n1j=n. Using the cyclic property
L6715@P45: of the Fredholm determinant we deduce now that det(I − K) = det(I − Ke) with
L6716@P45: Ke = K
L6717@P45: dW−N1/2
L6718@P45: (I + N
L6719@P45: 1/2W+N1/2
L6720@P45: )
L6721@P45: −1N1/2W(n)
L6722@P45: .
L6723@P45: Since only the last column of W(n)is non-zero, the same holds for Ke, and thus
L6724@P45: det(I − K) = det(I − Ken,n)L2(X). (D.6)
L6725@P45: Our goal is thus to compute Ken,n. We have, for 0 ≤ k ≤ n − i,
L6726@P45: h
L6727@P45: (N
--------------------------------------------------------------------------------
The KPZ fixed point (https://arxiv.org/pdf/1701.00018)
citeturn180view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 51; Source: find({"ref_id":"https://arxiv.org/pdf/1701.00018","pattern":"scattering transform"}); Total lines: 7282
L2910@P20: can write p0,z(no hit h on [0, `], `, u) as p0,z(`, u) − p0,z(hit h on [0, `], `, u) which is just e
L2911@P20: `∂2
L2912@P20: (z, u) −
L2913@P20: R `
L2914@P20: 0
L2915@P20: pz(τ ∈ ds)e
L2916@P20: (`−s)∂
L2917@P20: 2
L2918@P20: (B(τ ), u). Therefore the right hand side of (4.1) goes to the right hand side of
L2919@P20: (4.2) as `1 → ∞ and `2 → ∞.

{"current_time":"2026-12-13 17:07:53 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:07:53</summary>

````text
<current_time_reminder>It is 2026-12-13 17:07:53 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:08:14</summary>

**Splitting Z(f) at origin**

**Choosing equal-square contours**

</details>

*Tool call — 2026-12-13 17:08:15*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:08:15 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:08:15</summary>

````text
<current_time_reminder>It is 2026-12-13 17:08:15 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:08:21 UTC

I’ve found a promising way to test a possible limit. The [KPZ fixed point formula](https://arxiv.org/abs/1701.00018) uses probabilities that Brownian paths hit a height profile. I’m checking whether the Brownian estimates from the earlier work determine how those probabilities evolve. The hard part is handling several tests in the same random environment.

*Tool call — 2026-12-13 17:08:24*

````text
exec
text([load("epedit"),load("epfile")]);await eval(load('ep'))("umask 077; mkdir -p checks/limit/refs; cd checks/limit; ls -la; command -v pdftotext; df -h . | tail -1")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(p,t,mode=\">>\")=>await (async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)})(`cat ${mode} ${p} <<'ENDX'\n${t}\nENDX`)"]
total 20
drwxr-x---+  3 scott scott  4096 Dec 13 17:08 .
drwxr-x---+ 13 scott scott 12288 Dec 13 17:08 ..
drwxr-x---+  2 scott scott  4096 Dec 13 17:08 refs
/usr/bin/pdftotext
/dev/md2        1.9T  1.7T   37G  98% /

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:08:24</summary>

````text
<current_time_reminder>It is 2026-12-13 17:08:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:09:12*

````text
exec
store("kroot","/home/scott/FPP-exponents/endpoint/checks/limit");store("k",`async(cmd,max=2300,wait=5000)=>{let r=await tools.exec_command({cmd:"umask 077; "+cmd,workdir:load('kroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}`);store("kf",`async(f,t,append=false)=>await eval(load('k'))("cat "+(append?">>":">")+" "+f+" <<'__KPROOF__'\\n"+t.trimEnd()+"\\n__KPROOF__")`);store('kr',`async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output`);store('ke',`async(f,func)=>{let t=await eval(load('kr'))(f);let s=func(t);if(s==t||!s)throw Error('unused '+f);await eval(load('kf'))(f,s)}`)
await eval(load("kf"))('program.md',String.raw`2026-12-13 17:08 UTC. User wants 1+1 KPZ scaling limit planar FPP. Stop other projects. Earlier frozen TeX left untouched. Treat all earlier claims as assumptions with exact labels when possible. Major idea (personal proposal in this turn, check exhaustively). Work max-plus, variance 2 Brownian stationarity. Normalize parabola -x^2/t, reverse action U* B(x)=inf_y B(y)-K_t(x,y), mean current H(0)-H'(0)=t slope^2/4 on variance-two BM of any drift. Need tightness of K, spatial locality (also from microscopic coupling), independent time slabs, uniform moment parabolic tails and this one Brownian preservation law. Show universality via MQR scattering. For barrier f bounded above by M-c x² define Z_{λ,μ}(f)=Lebesgue height Brownian integral testing B hits hypograph, weighting e^{λ B(-R)+μ B(R)-(λ²+μ²)R}, R→∞. For real λ,μ>0 equivalent 1/(λ+μ) E exp((λ+μ) max_x (f(x)-B(x)-2μ x_+-2λ x_-)). KPZ evolution K*f=H. AIM e^{-(λ³+μ³)t/3} Z(H_t) continuous martingale for every real pair AND every minor (sum rates).
1. Single transform: small t=ε³, use exact max-plus duality ∃y B(y)≤K*f(y) iff ∃x B'(x)≤f(x). B' also BM modulo height. Change in weights between endpoints H=B vs H'=B' is via boundary local currents. Factorize by finite range independence through tiny buffers (r=ε^{2-small}) with 5+ independent subsegments: expand exp of tilted B' increments through cubic, some untouched subsegment, hence factorizes out boundary even when tilting. Need integrate common height variable first. For fixed real λ,μ obtain boundary multiplier C_L(λ)C_R(μ)+o(t). Compute universal C via λ+μ=0 (opposite weights) yields product=1, and derivative in μ there gives expected current at origin under homogeneous input slope -2λ = tλ². Use polynomial identity coefficients over bounded real λ,μ, no complex errors. Can apply to *compact* input f then extend by monotone convergence. Or exact via locality for fixed t and long buffer with infinitesimal analytic tilts. Need exponential moments of short kernels only on high side, current negative via fast one-point slow bound. Can localize/truncate. 
2. Higher minors via quadratic covariation of these continuous martingales. For t step condition past and reveal independent small spatial cells of K using lattice approximate construction. On high event changing each cell affects output on only short interval I; factor difference of Z via Brownian Markov into product incoming and outgoing factors, integral over crossings, rank-one to relative o(1). Uniform projective continuity via monotonicity and coupling conditioned BM over/above a deterministic barrier from z,z' (nonnegative difference ≤z'-z). Need no explicit rate: microscopic product independent entries and positive association of all real Z imply total quadratic variation energy measured by sum over successive reveals is exactly Var(Z_{base}), finite as integrate along martingale; residual rank one o(1) even if input BMs have rough contacts. Technical issue: conditional averaging over unrevealed cells needs projective ratios evaluated at past (known) vs updated profile, random coefficients. Prove deterministic for close profiles near generic touching location, by projective ratio continuity across barriers or monotone perturbation. Alternative: independent copy covariance identity resampling ONE ordered scalar weight at a time (many); use only finite site blocks via stopped/threshold or BK estimates, manage bad events. Need handle off-diagonal far and tails |x| large, rare events. 
3. MQR formula (arxiv:1701.00018) (4.7) and (4.2) with extended kernels. For fixed compact initial peaks, t>0 profiles continuous parabolic; stop t on [δ,T] when >M-cx², to have bounded determinant martingales. Extend for spectral parameters with Re>0 via analytic continuation of stopped expectation. Contour λ,μ with Re λ²=Re μ²=s0>0 (hyperbola endpoints diagonals) balances unknown exponential heat factors. For growth of Z add barrier one spatial interval at time, use exponential Brownian hitting martingale from each boundary + survival, bound via outer negative parabolic envelope. Equivalently local integral at anchor x in each cell with interval width ~(1+|λ|+|μ|)^-2. Gives at most exponential linear growth on contour, with e^{τ λ^3/3} integrable. Then finite rank sums / integration recover extended MQR Airy kernel. Every determinant at remaining time τ=T-t+η is combination of minors times diagonal exponentials, also with extra fixed heat term and conjugations. By uniform trace/Fredholm expansion on stopped set it is martingale. Bounded by 1 via known formula hence unstop, use η↓0 to identify all finite dimensional height distributions for finite combinations of narrow wedges. Then Dauvergne–Zhang arxiv:2412.13032 Thm 1.1 + Markov to obtain directed landscape, uniqueness. 
No dependence on withdrawn Quastel-Sarkar arxiv:2008.06584. Check arguments before reporting. No other reviewers unless explicitly asked. No tmux required. Maintain detailed records of exact inputs and validation.`)
await eval(load('k'))(`cd refs; for a in 1701.00018 2412.13032 1812.00309;do curl --fail --max-time 22 -sS -L https://arxiv.org/pdf/$a -o "$a.pdf" && pdftotext -layout "$a.pdf" "$a.txt";done;ls -lh`,450,700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:



16488
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:09:13</summary>

````text
<current_time_reminder>It is 2026-12-13 17:09:13 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:09:13</summary>

````text
<command_sessions>running 16488</command_sessions>
````

</details>

*Tool call — 2026-12-13 17:09:20*

````text
exec
text(await tools.write_stdin({session_id:16488,chars:"",yield_time_ms:1000}));await eval(load('k'))("cd refs;rg -n '4\\.1\\)|4\\.2\\)|3\\.26\\)|S[t,]∣|4\\.7\\)|3\\.10\\)|Theorem 4\\.5' 1701.00018.txt|head -33; rg -n 'Theorem 1\\.1' 2412.13032.txt| head -3")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"ef1c94","wall_time_seconds":0.000009488,"exit_code":0,"original_token_count":92,"output":"total 3.2M\n-rw-r-----+ 1 scott scott 1.1M Dec 13 17:09 1701.00018.pdf\n-rw-r-----+ 1 scott scott 267K Dec 13 17:09 1701.00018.txt\n-rw-r-----+ 1 scott scott 732K Dec 13 17:09 1812.00309.pdf\n-rw-r-----+ 1 scott scott 231K Dec 13 17:09 1812.00309.txt\n-rw-r-----+ 1 scott scott 806K Dec 13 17:09 2412.13032.pdf\n-rw-r-----+ 1 scott scott 189K Dec 13 17:09 2412.13032.txt\n"}
121:calculation of its transition probabilities. These transition probabilities are given in (4.7) and define the
171:fixed point (in (4.7) and Prop. 4.3); readers mostly interested in the physical implications may wish to
1000:          St,x (z) =               dw e 3 w +xw +zw = t−1/3 e 3t2 − t Ai(−t−1/3 z + t−4/3 x2 ),                          (3.10)
1097:w± (xε /t, uε /t). Keeping in mind that S−t,x = (St,x )∗ , from (3.10) we see then that as, ε & 0, the
1214:see (4.2) below and the proof sketch that follows it (note also that in this formula the function h+0
1225:                           Kt,ext 0 = −e(xj −xi )∂ 1xi <xj + e−xi ∂ Kt                        e          .              (3.26)
1269:for xj < 0. But note that in (3.26) exj ∂ appears to the right of Kt        0
1346:                                                                     `1 ,`2 St,−`2 ,                                      (4.1)
1350:where St,x = exp{x∂ 2 + 3t ∂ 3 } are defined by the kernels in (3.10). Before the limit, the right hand
1352:side of (4.1) is exactly Kt      1 2
1355:(4.1) follows from Thm. 4.1 below21, in trace class in L2 ([a, ∞)) for any fixed a ∈ R
1358:               Kt         = (St,x           ) St,−x + (St,x )∗ St,−x               − (St,x          ) St,−x               (4.2)
1381:R`               (`−s)∂ 2 (B(τ ), u). Therefore the right hand side of (4.1) goes to the right hand side of
1383:(4.2) as `1 → ∞ and `2 → ∞.
1384:   In (3.26) we defined the extended version of the Brownian scattering transform, which in view of
1385:(4.2) can be written
1435:      Ph0 (h(t, x1 ) ≤ a1 , . . . , h(t, xm ) ≤ am ) = det I − χa Kt,ext 0 χa 2           ,     (4.7)
1466:  K−t is just an upside down version of the Brownian scattering transform introduced in (4.2),
1494:                                                                 expansion (4.2) split atx = 0. As a
1497:consequence, the right hand side of (4.7) can be written as det I − Kt/2                      K−t/2                  (after
1517:Theorem 4.5. (Symmetries) Let h(t, x; h0 ) denote the KPZ fixed point with initial data h0 ∈ UC.
1534:to follow directly from the fixed point formula (4.7) (see also Thm. 4.4 in the case of (iii)), and the
1569:   To show that pm (a1 , . . . , am ) −→ 1 at the desired speed as all ai → ∞ one can use (4.7) together
1695:4.4. Recovery of the Airy processes. Although the determinantal formula (4.7) used in the definition
1716:CFP10]. However, using (4.
… [850 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:09:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:09:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:09:20</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:09:38</summary>

**Localizing mixed cumulants**

</details>

*Tool call — 2026-12-13 17:09:38*

````text
exec
await eval(load('k'))(`cd refs;sed -n '980,1015p;1325,1369p;1384,1408p' 1701.00018.txt; sed -n '166,200p' 2412.13032.txt`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 2733)
Total output lines: 141

                         St,x = exp{x∂ 2 + 3t ∂ 3 },          x, t ∈ R2 \ {x < 0, t = 0},                (3.9)
satisfying Ss,x St,y = Ss+t,x+y as long as all subscripts avoid {x < 0, t = 0}. We can think of
them as unbounded operators with domain C0∞ (R). It is somewhat surprising that they even make
sense for x < 0, t 6= 0, but it is just an elementary consequence of the following explicit kernel
                                                                 1 3
                                                                   w −zw
                                                     1
and basic properties of the Airy function17 Ai(z) = 2πi
                                                        R
                                                          h dw e         . The St,x act by convolution
                                                                 3



   17h is the positively oriented contour going from e−iπ/3 ∞ to eiπ/3 ∞ through 0.
                                                           THE KPZ FIXED POINT                                                16
               R∞                                     R∞
St,x f (z) =    −∞ dy St,x (z, y)f (y) =                  −∞ dy St,x (z − y)f (y) where, for t > 0,
                              Z
                         1                  t   3     2                   2x3    zx
          St,x (z) =               dw e 3 w +xw +zw = t−1/3 e 3t2 − t Ai(−t−1/3 z + t−4/3 x2 ),                          (3.10)
                        2πi    h

and S−t,x = (St,x )∗ , or S−t,x (z, y) = S−t,x (z − y) = St,x (y − z). From this we get directly the
identity (St,x )∗ St,−x = I, which we will use often without reference.
                                                                                            epi(X )
  In addition to St,x we need to introduce the limiting version of S̄t,n 0 . It will actually be more
convenient for us to introduce the hypograph variant of this operator first, since it is the one that will
show up more often in our formulas: For h ∈ UC we define
                           hypo(h)                                          
                          St,x (v, u) = EB(0)=v St,x−τ (B(τ ), u)1τ <∞                             (3.11)
where B(x) is a Brownian motion with diffusion coefficient 2 and τ is the hitting time of the hypograph
                                  hypo(h)
of h18,19. Note that, trivially, St,x (v, u) = St,x (v, u) for v ≤ h(0). The fact that the expectation
                                                                hypo(h)
in (3.11) is finite will be proved in Appx. A. St,x  really depends only on the values of h on [0, ∞),
the rescaled (multi-time) TASEP height function (hε (t1 , ·), . . . , hε (tm , ·)) converges in distribution in
UCm to the (multi-time) KPZ fixed point (h(t1 , ·), . . . , h(tm , ·)) with in
… [6141 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:09:39</summary>

````text
<current_time_reminder>It is 2026-12-13 17:09:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:09:54</summary>

**Bounding K’s tails directly**

</details>

*Tool call — 2026-12-13 17:09:55*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("sed -n '3400,3461p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:09:55 UTC"}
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
In particular~$g'$ is Lipschitz, so~$g''$ is H\"older continuous of exponent~$\gamma$. At~$t=1$ the charts agree to second order since~$g(t)=t g(1/t)$ gives~$g''(t)=t^{-3}g''(1/t)$ for~$t>1$. Reflect at~$t=-1$. Parametrize the boundary of the limit shape by~$z(t)=(1,t)/g(t)$. Then
\begin{equation*}
 |\det(z'(t),z''(t))|=\frac{g''(t)}{g(t)^3}\,.
\end{equation*}
The speed is bounded above and away from zero on each compact chart. The curvature is therefore bounded below by a positive consta
… [1996 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:09:55</summary>

````text
<current_time_reminder>It is 2026-12-13 17:09:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:10:09</summary>

**Checking dyadic expansion**

</details>

*Tool call — 2026-12-13 17:10:11*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("sed -n '530,540p' refs/2412.13032.txt;rg -n 'fixed point|normalization|scaling' refs/2412.13032.txt |head -35",850)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:10:11 UTC"}
Warning: truncated output (original token count: 977)
Total output lines: 46


2.1    The directed landscape and the KPZ fixed point

Let UC be the set of all upper semicontinuous functions from R → R̄. A function f is in UC if and
only if its hypograph
                                hypo(f ) = {(x, t) ∈ R × R̄ ∶ t ≤ f (x)}
is closed. We equip UC with a local Hausdorff metric

                             dH,loc (f, g) ∶= dH (E(hypo(fn ), E(hypo(f )).

in the Hausdorff metric on closed subsets of R × [−1, 1], where E ∶ R × R̄ → R × [−1, 1] is the map
1:                                          Characterization of the directed landscape from the KPZ fixed point
13:                                                      We show that the directed landscape is the unique coupling of the KPZ fixed point from all
16:                                                  metric on R2 with independent increments and KPZ fixed point marginals. This unifies the two
19:                                                  landscape given convergence to the KPZ fixed point. We apply this framework to prove land-
56:haviour under rescaling. The past twenty-five years have seen a period of intense and fruitful
61:The KPZ fixed point is the universal scaling limit for growth models in the KPZ class, and the
62:directed landscape is the universal scaling limit for metrics and polymer models. The KPZ fixed
64:the reverse is also true: that the directed landscape can be constructed from the KPZ fixed point.
67:Random growth and the KPZ fixed point.
68:To describe the KPZ fixed point, we first consider one particular growth model: the asymmetric
86:converges as ϵ → 0 to a limiting Markov process (ht , t ≥ 0) known as the KPZ fixed point. The
87:st…127 tokens truncated…ix-vertex model [ACH24b]. The directed landscape is connected to the KPZ fixed point through
161:is a KPZ fixed point started from f at time 0, and so the directed landscape gives a coupling of
162:the KPZ fixed point, simultaneously from all times and all initial conditions.
167:The directed landscape contains much more information than the KPZ fixed point. Indeed, through
168:formula (6) it gives a coupling of the KPZ fixed point simultaneously from all initial conditions
172:independent increments and KPZ fixed point marginals.
174:for the KPZ fixed point evolution started from the initial condition f . When we use this notation
175:for random f , we always assume that the KPZ fixed point evolution is independent of f . Here and
183:  3. (KPZ fixed point marginals) For any p = (x, t) ∈ Q2 , and y1 , . . . , yk , s1 , . . . , sk ∈ Q with each
194:  2. The KPZ fixed point marginal assumption can be alternately phrased as saying that for fixed
197:     different exact formulas for this law, neither of which is a special case of the KPZ fixed point
203:unique coupling of the KPZ fixed point satisfying certain natural condi
… [549 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:10:11</summary>

````text
<current_time_reminder>It is 2026-12-13 17:10:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:10:21*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:10:21 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:10:21</summary>

````text
<current_time_reminder>It is 2026-12-13 17:10:21 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:10:42</summary>

**Designing the independent-block model**

**Enforcing local clipping bounds**

**Bounding ratios via stopping**

</details>

*Tool call — 2026-12-13 17:10:42*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:10:42 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:10:42</summary>

````text
<current_time_reminder>It is 2026-12-13 17:10:42 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:11:02</summary>

**Establishing continuity of rλ**

**Defining deterministic profile class**

</details>

*Tool call — 2026-12-13 17:11:04*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:11:04 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:11:04</summary>

````text
<current_time_reminder>It is 2026-12-13 17:11:04 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:11:08 UTC

I have a candidate argument for one Brownian test. With variance-two Brownian normalization, the expected transform should multiply by \(\exp(t(\lambda^3+\mu^3)/3)\), exactly the cubic factor in the KPZ formula. I’m now checking whether local changes in the FPP environment make the extra terms cancel for determinants of several tests.

*Tool call — 2026-12-13 17:11:54*

````text
exec
await eval(load("kf"))('program.md',String.raw`17:11. Stronger approach developed. 1. Single transform exact ALL steps by formal cumulant argument at FIXED time s. X variance-2 Brownian centered X(0)=0, Y(x)=inf_z{X(z)-K_s(x,z)}. D_i=X(i)-Y(i), \bar Y=Y-Y(0) also BM by fact from Planar. Need D_i exp tails some rate, positive all exp. Positive follows from Planar 18.4 after curvature, optimise m≈s u^{-3/2} obtain P(K_s≥u-c z²/s) ≤ C exp(-cu^{3/2}/√s) for scaled offsets (or extended B); negative D(0)<-u means D(x)<-u/2 throughout [0,cu] except exp(-cu) by BM X and \bar Y. But D(x)≥K_s(x,x); independent local strip competitors of bounded cost spaced by const available by geometry → exp(-cu). Fixed f compact peaks: M=sup(f-\bar Y); U=M+D(0)=sup(f*K-X). Write
F_R=log E exp(λ(X(-R)-Y(0))+μ(X(R)-Y(0))+u M - R(λ²+μ²)).
F^0_R uses Y in place of X at both endpoints. F^0 is independent of R beyond support f by Brownian increments. Coefficients of F_R−F_R^0 from multilinear cumulants after X(±R)=Y(±R)+D(±R). Contributions containing D and at least one of M or opposite side vanish to all orders R→∞. For a fixed order k, split Y(-R)-Y(0) into k+2 macroscopic increments so an empty interval gives separation. Joint law of D at points, Y increments, M is mixing to any polynomial prec across macroscopic gaps via independent strips and localization. Products have polynomial moment growth in R. Thus difference→C_L(λ)+C_R(μ) formally (pure coefficients have limits by analyticity of F_R at u=0). Set u=0, μ=-λ, F=0 exactly. ∂μ at μ=-λ gives tilted expectation of D(0) for drift -2λ near 0. Limit sλ² by Brownian current. Hence each C=s λ³/3. Need convergence with derivatives at origin for F_R with u=0, since D(0) remote optimization; also u=λ+μ: exponential of (λ+μ)U. Truncate optimizing X to [-R,R] with error O(exp(-cR²)) in small exponential moments for U,D via exponent tails low D and K upper. Consequently analytic convergence around zero by comparing truncations at successive integer R (heat compensator growth exp(CR), normalizing). Likewise near any λ,μ>0 (need only positive all exp of U). Derivatives at u=0 not involving M use log branches near 1. Tilt maxima equals E of Z, X tilt has drifts 2λ outward left and 2μ outward right. Extend deterministic compact USC to parabolic by monotone. Martingale for Z.
2. Determinant covariance identity for arbitrary finite real tests via positive comparisons to reference a=a0<min λ,μ. For perturbation of h upward on tiny I, approximate by finite grid heights. Derivative wrt height at x in I is product e^{x(λ²-μ²)} H^L_λ(x,h(x)) H^R_μ(x,h(x)) where H=e^{λ z}P^z_{drift 2λ}(survives over the side), grid. Ratio r=H_λ/H_a for λ>a is nondecreasing log-Lip λ−a in starting height z. Proof: BM conditioned above finite barriers at grid to far T with endpoint tilt 2a. Change in z by b≥0 changes terminal law monotonically by [0,b], using sequential truncated transitions and log concavity of survival. Ratio is terminal exponential moment times constant. Approximate continuum ratio by evaluating at z=h(x)+δ, continuous for continuous h, parabolic envelope and side barriers, then let δ↓0 by uniform Lipschitz. Gives continuity uniform as h varies locally uniformly in compact class and changes are small; no rarity assumption at grazing height. At far x use bound by lifting to M+1 in inward direction (global upper envelope M-cx²) and M-cx²+1 outward, so derivative ratio bounded by C exp(C|x|-c' x²); enough no quantitative modulus. Thus change of Z_{λμ} under any ordered modification on I of a profile near h is coefficient v_{λμ}(x;h) times change of Z_{aa}, up to ω times latter, and v rank one. 
For fixed time u>0, past h=f*K_u in compact class ± quadratic, polynomial local Hölder norm. Step t small, approximate K_t on |y|≤L=log^C(1/t) by prelimit using independent cells (spatial strips radius r=t^α, α<2/3). Output at y from starts within r and weights within 2r, clip to h(y)±t^{αγ/2}, linearly interpolate, taper to unchanged h outside L. Monotone in all weights with common sign. Changing each block only affects short I length O(r). True and approximate outputs agree over window except superpoly in t by wandering plus moment bounds; Z errors L² superpoly via envelope and Gaussian tails (use weak subsequential coupling). Conditional covariance of Z entries for prelimit clipped output decomposes over blocks as sum of expected conditional covariance over each block of averages over later independent blocks. By product association, v±ω comparisons persist after averaging and give v_i v_j times corresponding reference conditional variance up to ω times it. Thus difference of swapped covariances bounded by o(1)Var of reference + superpolynomial. Sum in time, use martingale L² isometry/reference, localize past indicator to compact classes. Yields [Z_ij,Z_kl]=[Z_il,Z_kj]. Itô for finite determinants cancels cross terms. No rates needed.
3. MQR contour: Eq (4.1),(4.5),(4.7) including conjugated heat term. For compact f insert Airy contours w=√(1+y²)+iy, Re w²=1. For unbounded parabolic envelopes bound Z via extending barrier one short spatial cell at a time (length O((1+|λ|+|μ|)^-2)), at anchor x end weight factor e^{x(λ²-μ²)}; survival e^{λ z} minus expected e^{λ h(x-τ)-λ²τ}, bounded by e^{Reλ z}+e^{Reλ M}; growth controlled by outer negative parabolic. For finite subcontours stopped path envelopes, analytic continuation of real determinant martingales to Re λ,μ>0 via local boundedness. Then normalized by MQR factors, universal transition determinant bounded by 1. Unstop. DZ Theorem 1.1 uses multi-time wedge. 
Formulas in refs/1701.00018.txt lines 980-1025, 1200-1235 and 1325-1440, 2412.13032.txt lines 177-200. No downloaded reference PDFs go in repo.`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:11:54</summary>

````text
<current_time_reminder>It is 2026-12-13 17:11:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:12:01*

````text
exec
await eval(load('k'))(`cd refs;sed -n '1198,1239p;1336,1397p;1500,1538p' 1701.00018.txt;sed -n '544,594p' 2412.13032.txt;rg -n 'scaling|composition|Airy sheet' 1812.00309.txt |head -15`,3300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 4251)
Total output lines: 209

                                        0) )                                             0) ) ∗
for all y ≥ 0, we have St,−L                   ≡ 0, and then we may rewrite (St,L                ) St,−L as
                                               hypo((θL hL −            hypo((θL hL +
                                                         0) ) ∗                   0) )
                             I − (St,L − St,L               ) (St,−L − St,−L             ).
                                                     THE KPZ FIXED POINT                                                    19

The crucial fact, first discovered in [QR19], is that the last expression depends on L only through hL
                                                                                                     0,
                              hypo(hL
                                    0)
and it actually equals Kt                with
                               hypo(h0 )                      hypo(h−
                                                                    0 ) ∗               hypo(h+
                                                                                              0 )
                             Kt            = I − (St,0 − St,0          ) (St,0 − St,0               ),                  (3.25)
see (4.2) below and the proof sketch that follows it (note also that in this formula the function h+0
appearing in the last operator no longer needs to be truncated in any way). Furthermore, it was shown
                                                                                                    hypo(hL )
in [QR19] (for a more restricted class of h0 ) that we can take L → ∞ on Kt             0
                                                                                          . More precisely,
                                                                               L
and in the context of the initial data h0 ∈ UC of the present paper, since h0 −→ h0 in UC, by Thm. 4.1
                                           hypo(h0 )
this kernel converges in trace norm to Kt            . The limiting (extended) Brownian scattering operator
can then be written as20
                              hypo(h )                   2                       2   hypo(h0 ) xj ∂ 2
                           Kt,ext 0 = −e(xj −xi )∂ 1xi <xj + e−xi ∂ Kt                        e          .              (3.26)
We sometimes also refer to the one-point kernel (3.25) as the Brownian scattering operator since it is
clear how to obtain one from the other. As we mentioned, by Lem. 3.4 we can interchange limits on the
left hand side of (3.23). So we have shown:
Theorem 3.8. Let h0 ∈ UC and let hε0 be rescaled TASEP height functions converging to h0 in UC.
Let x1 , . . . , xm , a1 , . . . , am ∈ R. Then
                                                 
… [10033 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:12:02</summary>

````text
<current_time_reminder>It is 2026-12-13 17:12:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:12:07*

````text
exec
await eval(load('kwt'))(['"Brownian scattering" martingale characterization KPZ fixed point universal theory KdV Pimentel local Brownian invariance martingales 2026', '"KPZ fixed point" eigenfunctions martingale "scattering" characterization determinant exterior powers probability Quastel','"strong KPZ universality" martingales brownian "directed landscape" 2026 FPP "first passage" arxiv'], "mart","long",4500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

Acta Math., 227 (2021), 115–203 (https://intlpress.com/site/pub/files/_fulltext/journals/acta/2021/0227/0001/ACTA-2021-0227-0001-a003.pdf#page=38)
citeturn181search12 [wordlim: 200] Published: 9 months ago; k. matetski, j. quastel and d. remenik ... The Brownian scattering transform linearizes the time evolution of the ﬁxed point tran- ... As shown in §3, the Fredholm determinant maps this linear ﬂow to the M
The KPZ fixed point (https://arxiv.org/abs/1701.00018)
citeturn181academia13 [wordlim: 200] Published: 10.0 years ago; Authors: Konstantin Matetski, Jeremy Quastel, Daniel Remenik ... In the KPZ 1:2:3 scaling limit the formula leads in a transparent way to a Fredholm determinant formula, in terms of analogous kernels based on Brownian motion, for the transition probabilities of the scaling invariant Markov pr
The KPZ fixed point formula [M.-Quastel-Remenik, 2017] (https://lsp.icbs.cn/upload/164-1719351853-Matetski-ICBS-2024.pdf#page=15)
citeturn181search14 [wordlim: 200] Published: 2.5 years ago; Crawled: last year; The KPZ fixed point formula [M.-Quastel-Remenik, 2017] ... with the determinant taken on L²({x₁, ..., x_M} × ℝ). ... - K is a kernel defined via the Brownian scattering transform
The KPZ fixed point fo
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/full/10.1137/25M1805643)
citeturn181search0 [wordlim: 200] Published: 5 months ago; Crawled: 2 weeks ago; The strong KPZ universality conjecture says that we will get the same answer for any model in the class. ... First, note that the underlying space ℤ>0 in which th
Acta Mathematica 2021.227.1.3 (https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/11925-ACTA-2021-0227-0001-a003.pdf#page=38)
citeturn181search15 [wordlim: 200] Published: 5.1 years ago; QUASTEL AND D. ... The Brownian scattering transform linearizes the time evolution of the fixed point transition probabilities: at the level of Brownian scattering operators, the time flow is linear, satisfying the Lax eq
Ergodicity of the KPZ Fixed Point (https://www.icts.res.in/sites/default/files/urs2019-2019-01-28-Leandro-Pimentel.pdf#page=2)
citeturn181search16 [wordlim: 200] Published: 7.9 years ago; Crawled: 2 weeks ago; # The KPZ Fixed Point and Stochastic Integrability ... where \(K=K(h_0,y,t)\) is the Brownian Scattering operator as introduced by Matetski, Quastel and Remenik (2017).
# The KPZ Fixed Point and Stochas
Acta Mathematica 2021.227.1.3 (https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/11925-ACTA-2021-0227-0001-a003.pdf#page=1)
citeturn181search17 [wordlim: 200] Published: 5.1 years ago; Jeremy Quastel ... Representation of the kernel as a hitting probability ........ ... Brownian scattering theory ................................... ... KPZ fixed point formula .....................................
Acta Ma
KP(Z) (https://www.cambridge.org/core/se
… [1548 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:12:09</summary>

````text
<current_time_reminder>It is 2026-12-13 17:12:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:12:16*

````text
exec
await eval(load('k'))(`nl -ba ../../planar.tex|sed -n '109,142p;327,350p;2304,2324p;2441,2478p;2510,2574p;2631,2667p;3213,3248p';rg -n 'newlabel\\{(b:monge|w:natural|h:gauss|h:minima|g:rough|g:flat|d:amp|main:size|main:tail|d:region|g:compact|g:hits|g:root|h:window)' ../book/freeze/v3/planar.aux`,4700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5116)
Total output lines: 270

   109	\section{Introduction}\label{intro}
   110	
   111	Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$. Write~$T(x,y)$ for the infimum of the sums of the weights along paths from~$x$ to~$y$. Subadditivity gives the time constant
   112	\begin{equation*}
   113	 \mu(z)=\lim_{k\to\infty}\frac{\E[T(0,kz)]}{k}\qquad(z\in\Z^2)\,.
   114	\end{equation*}
   115	Extend~$\mu$ to~$\R^2$ by homogeneity and continuity. Its unit ball is the \emph{limit shape}.
   116	
   117	Let~$\Tmin=\inf\supp\nu$. Write~$p_c=1/2$ and~$\vec p_c$ for the critical probabilities of ordinary and oriented bond percolation on~$\Z^2$, respectively. The oriented steps are the two coordinate vectors~$e_1,e_2$. We assume
   118	\begin{equation}\label{U}\tag{U}
   119	 \E[\exp(b\tau_e)]<\infty\ \text{for some }b>0\,,
   120	 \qquad
   121	 \begin{cases}
   122	  \nu(\{0\})<p_c &\text{if }\Tmin=0\,,\\
   123	  \nu(\{\Tmin\})<\vec p_c &\text{if }\Tmin>0\,.
   124	 \end{cases}
   125	\end{equation}
   126	We call the condition on the atom at~$\Tmin$ \emph{usefulness}. We write~$|z|$ for the Euclidean norm and~$\asymp$ for two inequalities up to positive constant factors.
   127	
   128	\begin{maintheorem}[Fluctuations and curvature]\label{th:main}
   129	Assume~\eqref{U}. Uniformly for~$z\in\Z^2\setminus\{0\}$,
   130	\begin{equation}\label{main:size}
   131	 \Var[T(0,z)]\asymp |z|^{2/3}\,,\qquad \E[T(0,z)]-\mu(z)\asymp |z|^{1/3}\,.
   132	\end{equation}
   133	For every~$v\ge1$,
   134	\begin{equation}\label{main:tail}
   135	 \PP\big(|T(0,z)-\mu(z)|>C v^2 |z|^{1/3}\big)\le\exp(-v)\,.
   136	\end{equation}
   137	The boundary of the limit shape is uniformly convex and~$C^{2,\gamma}$ for some~$\gamma>0$.
   138	\end{maintheorem}
   139	
   140	The constants depend only on~$\nu$. Uniform convexity means that the curvature is bounded below by a positive constant. We assume no regularity of the limit shape.
   141	
   142	\clearpage
   327	\subsection{Strips}\label{b:strips}
   328	
   329	Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
   330	\begin{equation}\label{b:D}
   331	 s_i=(0,i)\,,\qquad z_j=(N,j)\,,\qquad D_N(i,j)=d(s_i,z_j)\,.
   332	\end{equation}
   333	Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.
   334	
   335	Near the diagonal the tilt along the face of an ordinary strip may be too large for the estimates of Section~\ref{contacts}. We also use oblique strips~$0\le l\le N$ with~$(l,j)=(x_1+\epsilon x_2,x_2)$. In these coordinates the steps are
   336	\begin{equation}\label{b:oblique}
   337	 \pm(1,0)\,,\qquad \pm(1,\epsilon)\,,\qquad \epsilon\in\{-1,1\}\,.
   338	
… [15950 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:12:16</summary>

````text
<current_time_reminder>It is 2026-12-13 17:12:16 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:12:24*

````text
exec
await eval(load('k'))("nl -ba ../../planar.tex|sed -n '2572,2632p;3058,3075p;3195,3217p;3326,3337p'",2330)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  2572	by~\eqref{w:neg} and Lemma~\ref{g:strip}. A bounded change in rounding costs a bounded amount in probability for the free metrics by~\eqref{b:pres}.
  2573	
  2574	\subsection{Uniformity in the remaining length}
  2575	
  2576	For~$|p|<\mv$ write
  2577	\begin{equation}\label{g:dual}
  2578	 \psi(p)=\min_{t\in\R}(g(t)-pt)\,,\qquad g'(t_p)=p\,,\qquad \psi'(p)=-t_p\,.
  2579	\end{equation}
  2580	The derivative follows by testing at neighboring minimizers. Let~$t=t_p$. Consider minimizing paths from zero for~$F_{N,p}(0)$ in the strip, or geodesics to~$(N,\nearest{Nt})$ in the strip or the full plane. In the fixed endpoint strip problem take~$N\ge2$.
  2581	
  2582	\begin{proposition}\label{g:root}
  2583	Uniformly in~$N$ and~$1\le s\le N$, for~$B\ge1$,
  2584	\begin{equation}\label{g:hits}
  2585	 \PP\left(
  2586	 \begin{array}{c}
  2587	 \text{some such path visits a site }z\text{ with}\\
  2588	 s\le z_1\le\min(2s,N)\,,\quad |P(z)|>B W_s
  2589	 \end{array}\right)\le C\exp(-c B^\omega)\,.
  2590	\end{equation}
  2591	All visits are included. Also
  2592	\begin{equation}\label{g:flat}
  2593	 \PP\big(|F_{N,p}(0)-N\psi(p)|>B Q_N\big)\le C\exp(-c B^\omega)\,.
  2594	\end{equation}
  2595	\end{proposition}
  2596	
  2597	\begin{proof}
  2598	For~\eqref{g:flat} use~\eqref{g:compact} at the central endpoint and Corollary~\ref{d:many}. At~$N=1$ the tilted cost is the horizontal weight.
  2599	
  2600	\step{Fixed angular tolerance}
  2601	A visit with~$|z|\ge r$ and angle to~$(1,t)$ above~$\delta>0$ costs probability at most~$C_\delta \exp(-c_\delta r^\omega)$. Indeed lengths are at most~$C_0 N+v$ outside probability~$C\exp(-c(N+v))$ by~\eqref{b:length} and~\eqref{b:pres}. For tilted paths first bound the terminal height by~$C_1 N+c_1 v$ in absolute value with the same type of error using~$\mv-|p|\ge\kappa$ as in Lemma~\ref{d:nonnegative}. Take~$c_1$ small so the resulting bound on raw cost suffices.
  2602	
  2603	This proves the claim for~$r>2C_0N$. Otherwise impose the tests of Section~\ref{s:tests} at zero at each dyadic radius~$s\in[c_2 r,C_3 N]$, with tolerance~$s^{-1/10}$. Choose~$C_3$ so that the last ball contains the paths. The width restriction holds and errors sum as required. For tilted paths the terminal norm minus support is at most~$C N^{9/10}$ by comparison with the rounded central chord. Thus the terminal direction approaches that of~$(1,t)$ uniformly by strict convexity. Compare to the whole chord by doubling radii from any visit as in Lemma~\ref{s:strip}. The errors of supporting vectors sum to~$O(r^{-1/50})$. Their map on the circle has uniformly continuous inverse.
  2604	
  2605	\step{A large displacement forces a change of slope}
  2606	First apply Proposition~\ref{d:allwalk} at length~$N$ from zero and from each cell of transverse index~$i$ and time range~$[0,N]$, with parameters~$b$ and~$b+C_4\log(2+|i|)$, $b\ge1$. Outside probability~$C\exp(-c b)$ cutting at any visit~$z$ 
… [6200 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:12:24</summary>

````text
<current_time_reminder>It is 2026-12-13 17:12:24 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:12:42</summary>

**Choosing an admissible cut**

**Deriving the drift decomposition**

</details>

*Tool call — 2026-12-13 17:12:43*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:12:43 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:12:43</summary>

````text
<current_time_reminder>It is 2026-12-13 17:12:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:12:58</summary>

**Comparing near-matched horizons**

</details>

*Tool call — 2026-12-13 17:12:59*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("sed -n '1878,1895p;2534,2550p;3186,3197p;3288,3294p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:12:59 UTC"}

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
Fix a reference line of slope~$t$ and denote by~$Y(x)$ the vertical offset of a site~$x$ from the line. In particular~$Y(y)-Y(x)=P(y-x)$. For~$s\ge2$ set
\begin{equation}\label{g:H}
 H^{(s)}(x,y)=2+(|Y(x)|+|Y(y)|)/W_s\,.
\end{equation}

\begin{lemma}\label{g:cost}
Fix~$\epsilon>0$ and a time interval of length~$8s$. There is~$Z\ge1$ with a uniform stretched exponential tail such that for every pair~$x,y$ there with~$s\le l=y_1-x_1\le4s$, $w=P(y-x)$, one has
\begin{align}
 T(x,y)-\ell_t(y-x)&\ge(1-\epsilon)K(l,w)-E\,,\label{g:below}\\
 D(x,y)-\ell_t(y-x)&\le(1+\epsilon)K(l,w)+E\quad (|w|\le u_* l)\,,\label{g:above}\\
 E&=C_\epsilon\big(Z+\log H^{(s)}(x,y)\big)^{C_\epsilon}Q_s\,.\nonumber
\end{align}
Here~$u_*>0$ is fixed and sufficiently small. The upper bound holds also for free costs.
\end{lemma}

\begin{proof}
For~$|w|\le u_* l$ and large~$s$, group pairs by~$i=\lfloor Y(x)/W_s\rfloor$ and the least dyadic~$B\ge1$ with~$|w|\le B W_s$. Then~$Bu_s\le8u_*+u_s$ and~$K(l,w)\ge c E_s(B)$ for~$B>1$ by~\eqref{d:both}--\eqref{d:power}.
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
\subsection{The cost at one joining column}

Put~$m_s(q)=\E[F_{s,q}(0)]$ at deterministic lengths. By~\eqref{g:flat},
\begin{equation}\label{j:mean}
 |m_s(q)-s \psi(q)|\le C Q_s(t_q)\,.
\end{equation}


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:12:59</summary>

````text
<current_time_reminder>It is 2026-12-13 17:12:59 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:13:12</summary>

**Deriving quantitative shift bounds**

</details>

*Tool call — 2026-12-13 17:13:12*

````text
exec
text([load("kroot")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:13:12</summary>

````text
<current_time_reminder>It is 2026-12-13 17:13:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:13:32</summary>

**Setting up shear comparison**

**Resolving slope conventions**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:13:43</summary>

**Deriving the all-walk estimate**

</details>

*Tool call — 2026-12-13 17:13:43*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:13:43 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:13:43</summary>

````text
<current_time_reminder>It is 2026-12-13 17:13:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:14:04</summary>

**Refining covariance localization**

</details>

*Tool call — 2026-12-13 17:14:05*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:14:05 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:14:05</summary>

````text
<current_time_reminder>It is 2026-12-13 17:14:05 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:14:08 UTC

The joint-test calculation has a useful cancellation. Changing the height at one location splits each Brownian hitting probability into a left factor and a right factor. That gives a rank-one matrix, whose two-by-two minors vanish. I’m checking that the cancellation survives when a whole block of lattice weights changes and the limiting profile is rough.

*Tool call — 2026-12-13 17:15:06*

````text
exec
await eval(load('kf'))('program.md',String.raw`17:14. Can avoid all Extended results. Use **Planar v3 inputs only** z lattice. Notations below ell_θ = g(θ) time + p P, p=g'(θ), g''>0, P=height-θ time. Scale H_n=(ell-T)/(b n^{1/3}) max-plus, transverse a n^{2/3}, with g'' a²/(2b)=1 and σ² a/b²=2 ⇒ a³=2σ²/(g'')², b=g''a²/2. Uniform for θ_n→θ in chart [-1,1]. Inputs: Theorem A uniform (1.2), shape C² uniform positive curvature; §18 conventions bounded slopes, Q_s≈s^1/3 (23.17), W_s=Q_s². Prop18.4 (18.9) all walks, Lemma19.1 D vs T, Lemma19.2(19.9) bounds in windows, Prop19.3 root (19.12) actual chord / free tilted (19.13), Theorem19.4 increments (19.15),(19.16); Prop22.4 (22.15) for ordinary profiles, positivity Prop23.3 (common response Γ from Theorem22.1). Can also use 22.2 or simple direct single cut via Lemma19.1. 
- Existence σ(θ)=lim sqrt(2Γ_{n,θ}) positive uniform on n=k^20. By (22.15) and mean-zero stationary cost F_{N,p}(i)=min_j(D_N(i,j)-p(j-i)), for w≈n^2/3 two price 0 tests give sqrt(π/2w) E|F(w)-F(0)|=σ_n+O(n^-β). For n,n' with ratio ≤1.2 choose close admissible ordinary horizons N=mL etc within Δ=O(n^19/20), N≈1.5 n^{1+ζ}. Couple fields. F longer − shorter −Δψ(p) at i=0,w has expectation of absolute value O(log^C n (Δ+1)^1/3)+o(1): extend shorter by tilted Δ crossing, lower cut longer at first hit, use (18.9) with high parameter log^2 n for remainder from polynomial window (19.12); on exception (19.13). Thus uniform power dyadic Cauchy, continuous (monotone tilt bound via Monge, or continuous approximants), implicit σ² as variance. For arbitrary scaling n take nearest twentieth power ν ~ n in Brownian approx with p_n - q = d b/(a n^1/3) small |d| fixed. Expected min with arbitrary thresholds and 0 as extra anchor determines finite marginals via derivative. 19.4 tight. 
- Invariance B'(x)=inf_z(B(z)-K_τ(x,z)) centered BM with same drift d. Use r~τ n multiple L, N and N+r admissible, minimize D_r(i,j)-q(j-i)+F_N(j) with independent continuation. Diff from F_{N+r,q} bounded O(n^1/12) in L^p by (22.13) sandwiched between ordinary and fully layered. j0≈θr. Subtract F_N(j0)+r(g(θ)-qθ) and normalize, gives Y(x)-d x. Localize j by all walks at scale small c τ, + (19.16) Brownian growth; UI via upper central test, lower tails. Both F converge to same centered BM. Current E D(0)=τ d²/4 via average N as in 23.2 or simpler: stationarity for all τ ⇒ additive mean. For τ large optimize limit with leading parabola and pointwise bounds or use averaged horizons. Averaging over M≤m<2M−r/L, telescope O(Q_N r/N)=o(n^1/3) by (19.13). ψ(q)=g(θ)-qθ-(p-q)^2/(2g'')+o(n^-2/3). Need drift only zero invariance and small d for current.
- Tight continuous K on 4d s<t, free costs interpolated in shifted columns then time. To compare p,p' to q with gap macroscopic, physical difference d=|P(p'-p)|, r=|Δtime|, l=max(2,r,ceil d^1.5). For 4l<gap use first hit at column 3l ahead of earlier by geodesic from one p. Actual chord slope θ+O(R n^-1/3) for endpoints size R, visits relative to θ at scale O((R+v)l^2/3) by (19.12); apply Lemma19.2 to both short pieces and triangle. Very large offsets where >u*l use prescribed local paths since l≤C(R+v)^3. Get all L^p increment bounds polynomial R (|x-x'|^.5+|s-s'|^.333) by interpolation. Or apply (19.9) uniformly across bounded-slope pairs along each of O(R+v) lines from each start to candidate windows. Kolmogorov. In limit K(0,z) = -z²/τ+O(t^1/3) stretched exponential by (1.2) with chord expansion. Parabolic envelope simultaneous for continuum layers:
For each τ, all walks in time [0,τn] or with forward disp ≤τn from a scaled fixed transverse interval of length τ^2/3 on first face, or ending on last face (rotated), upper reward ≤ C u τ^1/3 -c |x-y|²/τ, failure ≤C exp(-c u^1.5); prelimit for fixed bounded |x-y|, unbounded use linear tangent beyond chosen width. Use Prop18.4 at m=τn/k with parameter k≥u^1.5, cover O(k^2) cells. Simultaneously obtain C k^2/3 -c k^1/3|x-y|/τ^2/3; choose k≈small times |x-y|³/τ²; extend to continuum. Prefix/suffix cut at any site yields same confinement at high probability for optimizer. Time slab independence via strip D vs free T. Exact metric composition via free geodesic cut. Uniformly t in [a,T], |x| up to R both ends, polynomial Holder constants and ±quadratic tails by covering+fixed-point tail, interpolation.
- Localization: fixed τ and large R, approximate X increments and D at finitely many points |x|≤R by independent sets for groups separated cR intervals (e.g. at empty gap in cumulant proof). Prelimit BM test minimize using strips restricted enlarged transverse regions r=cR/4. Restrict start/outputs by cap or compact, BM increments typical ≤small R² + small |y-x|², K(x,x) lower by (19.9), upper prefix+suffix (18.9) exclude optimizer outside tube except O(R^-A) all A. Independence groups since weights in disjoint spatial blocks, Brownian increments too. Transfer via weak limit (or compact maxima approximated by truncation, independent copies, moment convergence to coupled limits). Similar for lower tail D use many disjoint spatial intervals O(1), P(K(x,x)≥-C constant by local test in restricted tube)≥1/2, gives exp tail at u via BM argument.
- Small time covariance: h in compact class ℋ_A (±quadratics and polynomial local Hölder) on [δ,T]. Choose L=log^2(1/τ), radius r=τ^1/4≫ τ^2/3. Use finite output grid on [-L-1,L+1], for each y prelimit optimize h(x)+K(x,y) with x, paths restricted to |P-y|≤2r scaled. Clip perturbation to ±τ^{αγ/2} (α=1/4), taper, interpolate perturbations. Uniform closeness to true on event failure O(τ^A) from 18.9 all prefix/suffix + (19.9) diagonal via union over τ^2/3 spatial cells (not micro). Can use only finitely many near input starts on a grid, endpoints on lattice rounded. h change on 2r ≤polylog r^γ, comparison to diagonal competitor y for upper/lower true. Clip equality at grid incl far taper deterministic; tail Z beyond L superpoly by upper envelope. First let lattice→∞ for fixed grids then mesh→0
… [401 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:15:06</summary>

````text
<current_time_reminder>It is 2026-12-13 17:15:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:15:16</summary>

**Auditing proof components**

</details>

*Tool call — 2026-12-13 17:15:18*

````text
exec
text([load("bdir"),load("epedit")]);await eval(load('k'))("ls -lah; sed -n '1394,1443p;1688,1716p' refs/1701.00018.txt; sed -n '1,140p' ../book/STYLE.md",1840)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/book","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
Warning: truncated output (original token count: 2477)
Total output lines: 89

total 40K
drwxr-x---+  3 scott scott 4.0K Dec 13 17:09 .
drwxr-x---+ 13 scott scott  12K Dec 13 17:08 ..
-rw-r-----+  1 scott scott  17K Dec 13 17:15 program.md
drwxr-x---+  2 scott scott 4.0K Dec 13 17:09 refs
   21Thm. 4.1 also asks for the kernel to be conjugated by ϑ, but as can be seen from the arguments in Appx. A, this is not
necessary for the single-time kernel.
    22The derivation in [QR19] takes a different route, starting with known path integral kernel formulas for the Airy process
                                                                                                                        2
and passing to limits. These known formulas themselves arise from the exact TASEP formulas for step initial data. Here we
                                                       hypo(h)
have started from general initial data and derived Kt          in a multi-point formula at a later time. Specializing the present
derivation to the one-point case, the two routes are linked through time inversion, as explained around (2.12).
    23[QR19] works with the epi version of Khypo(h) , which is defined by considering the hitting probabilities of the epigraph
                                               t
of a lower semicontinuous function (see (3.13)), and only in the case t = 1, but the proof can be adapted straightforwardly.
That paper also works under an additional regularity assumption on the barrier function, the more general setting which we
work with here can be handled as in Appx. A.
                                                  THE KPZ FIXED POINT                                                               22

                                                                                         hypo(h)
Theorem 4.1. For fixed a1 , . . . , am > −∞ and t > 0, h 7−→ ϑχa Kt,ext                            χa ϑ−1 is a continuous map
from UC into the trace class operators on L2 ({x1 , · · · , xm } × R).
                                                                                                                   hypo(h)
  Moreover, a UC function h can be recovered from its Brownian scattering transform Kt,ext                                   :
Theorem 4.2. (Inversion Formula) For any h ∈ UC,
                                                                                       m
                                 hypo(h)
                                                                                         Y
                 lim det I − χa Kt,ext χa 2                                        =           1
… [4762 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:15:18</summary>

````text
<current_time_reminder>It is 2026-12-13 17:15:18 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:15:39</summary>

**Formulating the continuity argument**

</details>

*Tool call — 2026-12-13 17:15:39*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:15:39 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:15:39</summary>

````text
<current_time_reminder>It is 2026-12-13 17:15:39 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:15:55</summary>

**Defining the stopping time**

</details>

*Tool call — 2026-12-13 17:15:55*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:15:55 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:15:55</summary>

````text
<current_time_reminder>It is 2026-12-13 17:15:55 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:16:16</summary>

**Writing explicit cumulant formulas**

</details>

*Tool call — 2026-12-13 17:16:17*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:16:17 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:16:17</summary>

````text
<current_time_reminder>It is 2026-12-13 17:16:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:16:35</summary>

**Deriving cell-partition bounds**

**Bounding left-factor growth**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:16:44</summary>

**Bounding interval contributions**

**Bounding transformed kernels**

</details>

*Tool call — 2026-12-13 17:16:45*

````text
exec
text(await tools.clock__curr_time({}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:16:45 UTC"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:16:45</summary>

````text
<current_time_reminder>It is 2026-12-13 17:16:45 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:16:50 UTC

I now have a route from the local cancellation to the full transition law. It uses positive association to sum the errors from changing many blocks. If that estimate holds, the determinant formula identifies the height process, and [Dauvergne–Zhang’s characterization](https://arxiv.org/abs/2412.13032) would identify the full passage-time field. I’m checking the estimates before treating this as a proof.

<details><summary>Reasoning summary — 2026-12-13 17:17:08</summary>

**Checking product-minima independence**

**Constructing finite-grid coupling**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:17:20</summary>

**Comparing covariance via monotonicity**

**Deriving projective ratio derivative**

</details>

*Tool call — 2026-12-13 17:17:25*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("sed -n '139,166p' refs/2412.13032.txt; rg -n 'Tracy|Baik|GOE|Airy2|Airy2 process|Airy processes|GUE' refs/1701.00018.txt|head -18;rg -n 'GUE|Tracy|Airy2|Airy process' refs/1812.00309.txt|head -16")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:17:25 UTC"}
If we replace TASEP by a general ASEP in (3) then the triangle inequality (4) is still valid. However,
the metric dΠ is no longer a geodesic space, and the variational formula (5) (which is closely related
to the geodesic property) no longer holds.
Just as TASEP and other growth models converge to the KPZ fixed point, random metrics also
have a KPZ scaling limit. Indeed, if we define

                   dϵΠ (x, s; y, t) = ϵ1/2 dΠ (2ϵ−1 x, 2ϵ−3/2 s; 2ϵ−1 y, 2ϵ−3/2 t) + ϵ−1 (t − s)

then dϵΠ converges as ϵ → 0 to the random function L ∶ R4↑ → R, R4↑ ∶= {(x, s; y, t) ∈ R4 ∶ s < t}
known as the directed landscape, constructed in [DOV22] two years after the construction of


                                                        3
the KPZ fixed point and with a completely different method. For the basic coupling of TASEP
and ASEP, directed landscape convergence was recently proven by Aggarwal, Corwin, and Hegde
[ACH24b]. Since [DOV22], convergence to the directed landscape has also been shown for classical
last passage percolation models [DOV22, DV21b], the KPZ equation [Wu23], and the stochastic
six-vertex model [ACH24b]. The directed landscape is connected to the KPZ fixed point through
a limiting version of (5). For f ∈ UC0 , the process
                                     ht f (x) = sup f (y) + L(y, 0; x, t)                                 (6)
                                               y∈R

is a KPZ fixed point started from f at time 0, and so the directed landscape gives a coupling of
the KPZ fixed point, simultaneously from all times and all initial conditions.


1.1   Main results: characterization theorems

19:                                                 reproduces known special self-similar solutions such as the Airy1 and Airy2 processes. The process takes
46:                                           4.4. Recovery of the Airy processes                                                                                26
85:through the work of Tracy and Widom [TW08-09]), exact one point distributions are known for the
94:distributions of a few special self-similar solutions, the Airy processes.
144:rely on exact solutions for a couple of special initial conditions to obtain the asymptotic Tracy-Widom
145:distributions FGUE and FGOE [TW94; TW96], the Baik-Rains distribution FBR [BR01], and their spatial
146:versions, the Airy processes [Joh00; Joh03; Sas05; BFPS07; BFP07; BFP10]. In this article, motivated
313:leading to the Tracy-Widom FGUE and FGOE one-point distributions, and then later to the Airy processes
327:for the Airy2 process (see also [PS11, App. A]), and later extended to the Airy1 process in [QR13a]
1563:p1 (ai ) = P(A2 (x) − (x − xi )2 ≤ −h0 (x) + ai ∀ x ∈ R), where A2 (x) is the Airy2 process (see
1567:FGUE . Hence we have pm (a1 , . . . , am ) . exp{− 12      |ai |3 } as any ai → −∞, proving the lower bound
1583:2 − FGOE (41/3 (ai
… [2183 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:17:25</summary>

````text
<current_time_reminder>It is 2026-12-13 17:17:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:17:36*

````text
exec
text([load("kroot"),load("epedit"),load("kr"),load("checkboth")?.length]);await eval(load('k'))("wc -w program.md;sed -n '1695,1706p' refs/1701.00018.txt; sed -n '191,207p;219,248p' refs/2412.13032.txt;rg -n 'Theorem 4\\.18|Theorem 4\\.20|Corollary 4\\.19' refs/1701.00018.txt")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output",1144]
2513 program.md
4.4. Recovery of the Airy processes. Although the determinantal formula (4.7) used in the definition
of the KPZ fixed point looks imposing, we easily recover several of the classical Airy processes26
by starting with special initial data for which the hitting times are explicit, and observing the spatial
process at time t = 1.
   Start by considering the UC function du (u) = 0, du (x) = −∞ for x 6= u, known as a narrow
wedge at u. It leads to the Airy2 process (sometimes simply the Airy process):
                                  h(1, x; du ) + (x − u)2 = A2 (x)                  (sometimes simply A(x)). (4.14)
Flat initial data h0 ≡ 0, on the other hand, leads to the Airy1 process:
                                                    h(1, x; 0) = 21/3 A1 (2−2/3 x).                                      (4.15)
Finally the UC function hh-f (x) = −∞ for x < 0, hh-f (x) = 0 for x ≥ 0, called wedge or half-flat
initial data, leads to the Airy2→1 process:
                                   h(1, x; hh-f ) + x2 1x<0 = A2→1 (x).
   paper. We could replace it with any countable dense subset of R. Note also that we could
   have replaced Q4↑ with Q4↑ ∩ (R × I)2 for any open interval I ⊂ R; the proof does not change
   and we would recover a directed landscape defined only on the strip R × I.
  2. The KPZ fixed point marginal assumption can be alternately phrased as saying that for fixed
                                d
     p ∈ Q2 , we have M(p; ⋅) = L(p; ⋅). Johansson and Rahman [JR21] and Liu [Liu22] derived
     different exact formulas for this law, neither of which is a special case of the KPZ fixed point
     formula. Theorem 1.1 can alternately be viewed as a uniqueness theorem for the directed
     landscape given either the Johansson-Rahman or Liu multi-time formulas.

                                                      4
We also give an alternate version of Theorem 1.1 that characterizes the directed landscape as the
unique coupling of the KPZ fixed point satisfying certain natural conditions. This version, while
not difficult to show given Theorem 1.1, may better demonstrate how the characterization links
back to couplings of discrete models.
Let NW ⊂ UC0 be the set of functions f ∶ R → R ∪ {−∞} such that {x ∶ f (x) > −∞} is a finite subset
of Q, and f (R) ⊂ Q ∪ {−∞}. In words, NW is the set of all finite rational combinations of narrow
  4. (Shift commutativity) For all s < t ∈ Q, f ∈ NW, c ∈ Q, Ks,t (f + c) = Ks,t f + c.

Then there exists a directed landscape L such t
… [1982 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:17:36</summary>

````text
<current_time_reminder>It is 2026-12-13 17:17:36 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:17:41*

````text
exec
await eval(load('k'))("sed -n '204,225p' refs/2412.13032.txt;rg -n 'Proposition 3.2|Theorem 1.4|Theorem 1.3|Theorem 6.1' refs/2412.13032.txt |head -15;sed -n '1790,1802p' refs/1701.00018.txt; sed -n '1,57p' ../book/NOTATION.md")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

not difficult to show given Theorem 1.1, may better demonstrate how the characterization links
back to couplings of discrete models.
Let NW ⊂ UC0 be the set of functions f ∶ R → R ∪ {−∞} such that {x ∶ f (x) > −∞} is a finite subset
of Q, and f (R) ⊂ Q ∪ {−∞}. In words, NW is the set of all finite rational combinations of narrow
wedges.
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

209:Theorem 1.3. Consider a family of random operators Ks,t ∶ NW → UC0 , s ≤ t ∈ Q such that:
230:  2. The marginal condition 1 in Theorem 1.3 is different from condition 3 in Theorem 1.1: condi-
232:     wedge initial condition, whereas 1 in Theorem 1.3 asks only for fixed-time marginals, but
250:In the statement of Theorem 1.3, we have restricted our initial conditions to the (essentially arbi-
254:Corollary 1.5. In the setting of Theorem 1.3, consider f ∈ UC0 satisfying
362:in the limit, allowing us to apply Theorem 1.3 to prove directed landscape convergence.
365:versions of Theorem 1.3.1-4. All these couplings become equivalent in the KPZ limit. We note
382:Theorem 1.3 from Theorem 1.1 in Section 5. This section also contains a technical extension of
383:Theorem 1.3 that we will use to study general exclusion processes in Theorem 7.7, where random
503:solution to Burgers’ equation using a set of axioms similar to some of those in our Theorem 1.3.
729:This follows, for example, from the modulus of continuity in [DV21a, Theorem 1.4] and the one-
1489:In this section we prove Theorem 1.3, Corollary 1.5, and a technical variant of Theorem 1.3 that
1528:Proof of Theorem 1.3. We first show that for any f ∈ NW and s ∈ Q,
1578:Here the inequality uses monotonicity of K, the first equality uses Theorem 1.3, and the final
1582:We now state and prove a technical variant of Theorem 1.3. First, let H be the set of continuous
                                           A(x + x0 , y + y0 ) = A(x, y).                                               (4.17)
   – New non-obvious distributional symmetries of the Airy sheet have been discovered and conjectured
     recently (see [BGW19, Secs. 1.5, 1.6]).
    By repeate
… [2472 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:37</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:19:40*

````text
exec
text([load("k"),load("kf"),load("ke"),load("kr"),load('ep'),load("ff")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max=2300,wait=5000)=>{let r=await tools.exec_command({cmd:\"umask 077; \"+cmd,workdir:load('kroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}","async(f,t,append=false)=>await eval(load('k'))(\"cat \"+(append?\">>\":\">\")+\" \"+f+\" <<'__KPROOF__'\\n\"+t.trimEnd()+\"\\n__KPROOF__\")","async(f,func)=>{let t=await eval(load('kr'))(f);let s=func(t);if(s==t||!s)throw Error('unused '+f);await eval(load('kf'))(f,s)}","async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output","async(cmd)=>{const a=await tools.exec_command({cmd,workdir:\"/home/scott/FPP-exponents/endpoint\"});text(a.output);if(a.session_id)text(a.session_id)}","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:40</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:19:42*

````text
exec
await eval(load("k"))("cat program.md; sed -n '204,235p' refs/2412.13032.txt",7700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2026-12-13 17:08 UTC. User wants 1+1 KPZ scaling limit planar FPP. Stop other projects. Earlier frozen TeX left untouched. Treat all earlier claims as assumptions with exact labels when possible. Major idea (personal proposal in this turn, check exhaustively). Work max-plus, variance 2 Brownian stationarity. Normalize parabola -x^2/t, reverse action U* B(x)=inf_y B(y)-K_t(x,y), mean current H(0)-H'(0)=t slope^2/4 on variance-two BM of any drift. Need tightness of K, spatial locality (also from microscopic coupling), independent time slabs, uniform moment parabolic tails and this one Brownian preservation law. Show universality via MQR scattering. For barrier f bounded above by M-c x² define Z_{λ,μ}(f)=Lebesgue height Brownian integral testing B hits hypograph, weighting e^{λ B(-R)+μ B(R)-(λ²+μ²)R}, R→∞. For real λ,μ>0 equivalent 1/(λ+μ) E exp((λ+μ) max_x (f(x)-B(x)-2μ x_+-2λ x_-)). KPZ evolution K*f=H. AIM e^{-(λ³+μ³)t/3} Z(H_t) continuous martingale for every real pair AND every minor (sum rates).
1. Single transform: small t=ε³, use exact max-plus duality ∃y B(y)≤K*f(y) iff ∃x B'(x)≤f(x). B' also BM modulo height. Change in weights between endpoints H=B vs H'=B' is via boundary local currents. Factorize by finite range independence through tiny buffers (r=ε^{2-small}) with 5+ independent subsegments: expand exp of tilted B' increments through cubic, some untouched subsegment, hence factorizes out boundary even when tilting. Need integrate common height variable first. For fixed real λ,μ obtain boundary multiplier C_L(λ)C_R(μ)+o(t). Compute universal C via λ+μ=0 (opposite weights) yields product=1, and derivative in μ there gives expected current at origin under homogeneous input slope -2λ = tλ². Use polynomial identity coefficients over bounded real λ,μ, no complex errors. Can apply to *compact* input f then extend by monotone convergence. Or exact via locality for fixed t and long buffer with infinitesimal analytic tilts. Need exponential moments of short kernels only on high side, current negative via fast one-point slow bound. Can localize/truncate. 
2. Higher minors via quadratic covariation of these continuous martingales. For t step condition past and reveal independent small spatial cells of K using lattice approximate construction. On high event changing each cell affects output on only short interval I; factor difference of Z via Brownian Markov into product incoming and outgoing factors, integral over crossings, rank-one to relative o(1). Uniform projective continuity via monotonicity and coupling conditioned BM over/above a deterministic barrier from z,z' (nonnegative difference ≤z'-z). Need no explicit rate: microscopic product independent entries and positive association of all real Z imply total quadratic variation energy measured by sum over successive reveals is exactly Var(Z_{base}), finite as integrate along martingale; residual rank one o(1) even if input BMs have rough contacts
… [16019 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:42</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:19:45*

````text
exec
await eval(load("k"))("ls -la; ls -la ../../planar*; head -155 ../../planar.tex; cat ../book/STYLE.md",4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

total 40
drwxr-x---+  3 scott scott  4096 Dec 13 17:09 .
drwxr-x---+ 13 scott scott 12288 Dec 13 17:08 ..
-rw-r-----+  1 scott scott 17391 Dec 13 17:15 program.md
drwxr-x---+  2 scott scott  4096 Dec 13 17:09 refs
-rw-r-----+ 1 scott scott 1176163 Dec 13 14:52 ../../planar.pdf
-rw-r-----+ 1 scott scott  451086 Dec 13 14:52 ../../planar.tex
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
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcomm
… [7558 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:45</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:19:50*

````text
exec
await eval(load('k'))(`p=../../planar.tex; grep -nE '\\\\(section|subsection|begin\\{(proposition|lemma|theorem)\\})' $p | grep -E '^([3-6][0-9]{3})' | head -146`,3900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
4327:\subsection{Shifting the test boxes}
4380:\subsection{Comparison inside a cylinder}
4387:\begin{lemma}\label{o:cylinder}
4418:\subsection{Resampling a smaller cylinder}\label{o:resample}
4462:\begin{lemma}\label{o:renew}
4480:\subsection{Det
… [1965 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:50</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:50 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:19:54*

````text
exec
await eval(load('k'))(`p=../../planar.tex; grep -nE '\\\\(section|subsection|begin\\{(proposition|lemma|theorem)\\})' $p | grep -E '^2[0-9]{3}' | tail -58;sed -n '3055,3083p;3162,3185p;3208,3232p;3290,3325p;3351,3362p' $p`,4300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

2001:\begin{lemma}\label{n:support}
2025:\subsection{Separation at small costs}\label{n:soft}
2035:\begin{lemma}\label{n:nomeet}
2058:\subsection{The projection of the set of zeros}\label{n:projection}
2066:\begin{lemma}\label{n:ind}
2084:\begin{lemma}\label{n:finite}
2100:\section{Zero costs in consecutive strips}\label{z:zero}
2104:\subsection{A counting estimate for large errors}\label{z:sparse}
2106:\begin{lemma}\label{z:count}
2123:\subsection{A deterministic line of zeros}
2125:\begin{proposition}\label{z:fixed}
2152:\subsection{Superadditivity along the line}\label{z:diagonal}
2195:\section{Removing the supremum over shorter lengths}\label{q:natural}
2216:\subsection{Steps on a longer fixed scale}\label{q:steps}
2232:\begin{lemma}\label{q:typ}
2252:\begin{lemma}\label{q:event}
2268:\subsection{The covariance test}\label{q:test}
2304:\section{Adjacent intervals of slopes}\label{d:sec}
2325:\begin{theorem}\label{d:doubling}
2329:\subsection{Comparison with a free endpoint}
2338:\begin{lemma}\label{d:nonnegative}
2391:\subsection{A bound for all walks from a cell}\label{d:all}
2395:\begin{proposition}\label{d:allwalk}
2467:\subsection{Positive mean even with a free endpoint}
2471:\begin{proposition}\label{d:positive}
2497:\section{Costs and paths near one end of a long crossing}\label{g:profiles}
2501:\subsection{Uniform comparison with the norm}
2526:\begin{lemma}\label{g:strip}
2539:\begin{lemma}\label{g:cost}
2574:\subsection{Uniformity in the remaining length}
2582:\begin{proposition}\label{g:root}
2633:\subsection{The profile as the start varies}
2637:\begin{theorem}\label{g:rough}
2669:\section{How many disjoint crossings can be cheap?}\label{k:many}
2673:\begin{theorem}\label{k:crowd}
2686:\begin{lemma}\label{k:positive}
2750:\subsection{Covering the whole family}\label{k:cover}
2756:\begin{lemma}\label{k:dual}
2778:\begin{lemma}\label{k:pairs}
2789:\subsection{A bound on the variation at successive cuts}
2793:\begin{lemma}\label{k:variation}
2823:\section{Small intervals and nearly optimal paths}\label{a:sec}
2834:\begin{theorem}\label{a:main}
2851:\subsection{Control of all visits}
2858:\begin{lemma}\label{a:control}
2875:\subsection{A sparse change of weights}\label{a:sparse}
2883:\begin{lemma}\label{a:box}
2897:\begin{proposition}\label{a:compare}
2936:\subsection{Separation in a middle slab}
2940:\begin{lemma}\label{a:separate}
2960:\subsection{All endpoint pairs at once}\label{a:all}
2964:\begin{lemma}\label{a:net}
\section{The response to separating two groups of starts}\label{h:sec}

Return to the integrated comparison of Section~\ref{contacts}. Insert a function of the lag and move a whole group of points at once. We will see that, to leading order, the expected minimum changes as if a single Gaussian increment had been added to the prices of that group.

\subsection{Layers and tilts}

Fix~$|t|\le1$ and~$p=g'(t)$, with the notation of~\eqref{d:units},~\eqref{d:tangent} and~\eqref
… [8568 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:54</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:19:58*

````text
exec
await eval(load('k'))(`p=../../planar.tex; sed -n '2304,2325p;2391,2418p;2497,2566p;2574,2606p;2633,2658p;3104,3123p;3190,3208p;3326,3343p' $p`,4900)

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

Indeed cover the second points by~$O(D)$ squares. Extend at both ends by two units using Lemma~\ref{w:caps} at length~$2m$, allowing~$O(1)$ for changing to the tangent by~\
… [13596 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:19:58</summary>

````text
<current_time_reminder>It is 2026-12-13 17:19:58 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:20:07*

````text
exec
await eval(load('k'))(`p=refs/1701.00018.txt; sed -n '969,1013p;1195,1244p;1325,1444p;1674,1713p' $p`,4900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 5030)
Total output lines: 255

                                                                                       −1/2 to the right

of L. This is the UC cutoff at L. The LC cutoff of g at L is just minus the UC cutoff of −g.

   The following will be proved in Appx. C.1:
Lemma 3.4. (Finite propagation speed) Suppose that X0ε satisfies (3.4) with h0 ∈ UC. There are
ε0 > 0 and C < ∞, δ > 0 independent of ε ∈ (0, ε0 ) such that the difference of (3.7) computed with
                                                                2     3
initial data X0ε and with initial data X0ε,L is bounded by Ce−( 3 −δ)L .

3.3. Limiting operators. The limits are stated in terms of an (almost) group of operators
                         St,x = exp{x∂ 2 + 3t ∂ 3 },          x, t ∈ R2 \ {x < 0, t = 0},                (3.9)
satisfying Ss,x St,y = Ss+t,x+y as long as all subscripts avoid {x < 0, t = 0}. We can think of
them as unbounded operators with domain C0∞ (R). It is somewhat surprising that they even make
sense for x < 0, t 6= 0, but it is just an elementary consequence of the following explicit kernel
                                                                 1 3
                                                                   w −zw
                                                     1
and basic properties of the Airy function17 Ai(z) = 2πi
                                                        R
                                                          h dw e         . The St,x act by convolution
                                                                 3



   17h is the positively oriented contour going from e−iπ/3 ∞ to eiπ/3 ∞ through 0.
                                                           THE KPZ FIXED POINT                                                16
               R∞                                     R∞
St,x f (z) =    −∞ dy St,x (z, y)f (y) =                  −∞ dy St,x (z − y)f (y) where, for t > 0,
                              Z
                         1                  t   3     2                   2x3    zx
          St,x (z) =               dw e 3 w +xw +zw = t−1/3 e 3t2 − t Ai(−t−1/3 z + t−4/3 x2 ),                          (3.10)
                        2πi    h

and S−t,x = (St,x )∗ , or S−t,x (z, y) = S−t,x (z − y) = St,x (y − z). From this we get directly the
identity (St,x )∗ St,−x = I, which we will use often without reference.
                                                                                            epi(X )
  In addition to St,x we need to introduce the limiting version of S̄t,n 0 . It will actually be more
convenient for us to introduce the hypograph variant of this operator first, since it is the one that will
show up more often in our formulas: For h ∈ UC we define
                           hypo(h)                                          
                          St,x (v, u) = EB(
… [16240 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:20:07</summary>

````text
<current_time_reminder>It is 2026-12-13 17:20:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:20:12*

````text
exec
text([load("kw"),load("kwt"),load("stamp"),load("registrysync"),load("ffpush"),load('kroot'),load("b")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async (q,r=\"medium\",key=null,disp=true)=>{let a=await tools.web__run({...typeof q==='string'?{search_query:[{q}]}:Array.isArray(q)?{search_query:q.map(x=>({q:x}))}:q,response_length:r});if(key)store(\"kw\"+key,a);if(disp)text(a);return a}","async (q,key=null,r='medium',n=6500,m=415)=>{let a=await eval(load('kw'))(q,r,key,false);text(a.split('-----').filter(t=>t.length>50).map(t=>t.trim().replace(/^[-]+/,'').slice(0,m)).join('\\n').slice(0,n));}",null,"async()=>{await eval(load(\"ep\"))(\"python checks/registry.py && cd /home/scott/FPP-fluctuations/research && sha256sum --quiet --check SHA256SUMS && python3 verify.py && /home/scott/FPP-exponents/endpoint/checks/ots-env/bin/python verify.py --receipts && git status --short -- .\")}","async(message)=>{if(!/^[A-Za-z0-9.,() /+-]+$/.test(message))throw Error(message); await eval(load(\"ff\"))(`set -eu\n[ \"$(git branch --show-current)\" = main ]\ntest -z \"$(git status --porcelain -- . ':(exclude)research/')\"\ngit fetch -q origin main\ngit diff --quiet HEAD origin/main -- research/ || { echo upstream-research-changed; exit 1; }\ngit merge --ff-only origin/main --quiet\ngit add -- research/\ngit diff --cached --stat | tail -7\ngit diff --cached --check -- research/GUIDE.md research/README.md research/verify.py research/index.json\ngit commit --quiet -m \"${message}\" -- research/\ngit push origin HEAD:main\ngit fetch -q origin main\ngit merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status --short --branch`)}","/home/scott/FPP-exponents/endpoint/checks/limit","async(cmd,max_output_tokens=3800,wait=10000)=>{let r=await tools.exec_command({cmd,workdir:load(\"bdir\"),max_output_tokens,yield_time_ms:wait});text(r.output); if (r.exit_code!==0) text(r.exit_code||r.session_id)}"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:20:12</summary>

````text
<current_time_reminder>It is 2026-12-13 17:20:12 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:20:17 UTC

I’ve traced the candidate proof back to specific estimates in the frozen paper. I’ll write it separately and state exactly which estimates it assumes. That will let us check the new KPZ argument on its own, even while the lattice proofs remain under review.

*Tool call — 2026-12-13 17:20:20*

````text
exec
await eval(load('kwt'))(['"Brownian scattering" martingales KPZ characterization fixed point directed landscape 2026 universality locality','2026 characterization KPZ fixed point stationary Brownian spatial independence martingale problem limit lattice first passage percolation','"KPZ fixed point" 2026 universal directed landscape criteria scaling limits Brownian motion arxiv','site:arxiv.org first passage percolation convergence directed landscape lattice 2026 curvature fluctuation'], 'search2','long',5300,360)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:

The directed landscape in half-space (https://arxiv.org/abs/2604.10020)
citeturn182academia12 [wordlim: 200] Published: 8 months ago; Date: Sat Apr 11 04:21:33 2026 ... As part of our analysis, we characterize the half-space directed landscape in terms of the half-space KPZ fixed point, and prove convergence of geodesics. We also give an explicit construc
The KPZ Fixed Point and the Directed Landscape (https://arxiv.org/abs/2409.14920)
citeturn182academia13 [wordlim: 200] Published: 2.2 years ago; Title: The KPZ Fixed Point and the Directed Landscape ... The term 'KPZ' stands for the initials of three physicists, namely Kardar, Parisi and Zhang, which, in 1986 conjectured the existence of universal scaling
Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn182academia14 [wordlim: 200] Published: 2.0 years ago; This gives a framework for proving convergence to the directed landscape given convergence to the KPZ fixed point. We apply this framework to prove convergence to the directed landscape for a
Height function covariance and point-to-line coalescence in the directed landscape (https://arxiv.org/abs/2611.33444)
citeturn182academia15 [wordlim: 200] Published: 2 weeks ago; Date: Tue Nov 24 21:07:41 2026

We prove an integration-by-parts formula for the KPZ fixed point with a deterministic $C_b^1$ terminal reward. ... The proof uses Gaussian integra
Height function covariance and point-to-line coalescence in the directed landscape (https://arxiv.cnoctave.top/pdf/2611.33444#page=1)
citeturn182search16 [wordlim: 200] Crawled: 2 weeks ago; The proof uses Gaussian integration by parts for the O’Connell–Yor polymer, followed by the zero-temperature and directed-landscape limits. ... ** Directed landscape,
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
citeturn182search0 [wordlim: 200] Published: 5 months ago; Crawled: 6 days ago; This is the Markov process of height functions which is 1:2:3 scaling invariant and sits in the middle of the cla
The Martin boundary of the Directed Landscape (https://www.math.utah.edu/~firas/Papers/MBDL.pdf#page=1)
citeturn182search17 [wordlim: 200] Crawled: last month; converge as \(\varepsilon\to 0\) to a universal limit \(\mathfrak h\), known as the *KPZ fixed point*. ... **arXiv:2605.21366v3 [math.PR] 15 Oct 2026** ... * Busemann function, eternal solution, di
Invariant measures and shocks in the KPZ fixed point (https://par.nsf.gov/biblio/10702912-invariant-measures-shocks-kpz-fixed-point)
citeturn182search1 [wordlim: 200] Published: 4 months ago; Crawled: 2 months ago; We show that these measures appear as the L→∞ limit of the (conjectural) stationary measures for the conjectural open KPZ fixed point on [0,L]
Non-existence of three non-coalescing infinite geodesics with th
… [2348 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:20:22</summary>

````text
<current_time_reminder>It is 2026-12-13 17:20:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:20:30*

````text
exec
await eval(load('k'))(`p=refs/2412.13032.txt; sed -n '55,115p;165,202p' $p; ls refs; p=refs/1812.00309.txt; grep -n -i 'tracy\\|Theorem 2.3\\|scaling' $p | head -15`,2100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2232)
Total output lines: 120

growth models and two-dimensional random metric or polymer models that exhibit the same be-
haviour under rescaling. The past twenty-five years have seen a period of intense and fruitful
research on this class, propelled by the discovery of a handful of exactly solvable models, including
certain exclusion processes, directed polymers, last passage percolation, and the KPZ equation
itself. For background, we refer the reader to [Qua12, Cor12, Rom15, BG16, Zyg22, Gan22] and
references therein.
The KPZ fixed point is the universal scaling limit for growth models in the KPZ class, and the
directed landscape is the universal scaling limit for metrics and polymer models. The KPZ fixed
point can be constructed as a marginal of the directed landscape, and one may optimistically hope
the reverse is also true: that the directed landscape can be constructed from the KPZ fixed point.
This is the goal of the present paper.

Random growth and the KPZ fixed point.
To describe the KPZ fixed point, we first consider one particular growth model: the asymmetric
simple exclusion process (ASEP). ASEP is an interacting particle system on Z, but for our purposes
here it will be more convenient to define it directly as a height function evolution (see Section 7 for
the connection to the particle system). Define

                          SRW = {h ∶ Z → Z ∶ h(i) − h(i − 1) = ±1 for all i}.

This is the space of two-sided simple random walk paths on Z. ASEP is a Markov process (ht , t ≥ 0)
on SRW where ht− (x) ↦ ht (x)+2 at rate p if x ∈ Z is a local maximum of ht− and ht− (x) ↦ ht (x)−2 at
rate p+1 if x ∈ Z is a local minimum of ht− (here ht− = lims→t− hs ). This is a natural interface growth
model, where there is an asymmetry (depending on p) causing the interface to drift downwards at
constant rate over time. We have normalized our rates the downward drift is speed 1/2 for any p.
The special case when p = 0 is referred to as TASEP, the totally asymmetric simple exclusion
process. TASEP is one of the most tractable models in the KPZ universality class, and Matetski,
Quastel, and Remenik [MQR21] showed that

                                  hϵt (x) ∶= ϵ1/2 h2ϵ−3/2 t (2ϵ−1 x) + ϵ−1 t                        (1)

converges as ϵ → 0 to a limiting Markov process (ht , t ≥ 0) known as the KPZ fixed point. The
state space for the KPZ fixed point we use in this paper is
                                                                                    f (x)
         UC0 ∶= {f ∶ R → R ∪ {−∞} ∶ f upper semicontinuous, f ≡/ −∞,           lim sup    ≤ 0},     (2)
                                                                               x→±∞  x2
which is the largest space on which ht is almost surely finite at all positive times, see [SV21,
Proposition 6.1].
Since the original work of [MQR21], convergence to the KPZ fixed point has been verified for a
… [5375 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:20:30</summary>

````text
<current_time_reminder>It is 2026-12-13 17:20:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:20:35*

````text
exec
await eval(load("kwt"))({open:[{ref_id:'https://arxiv.org/abs/1812.00309'},{ref_id:'https://arxiv.org/abs/2412.13032'},{ref_id:'https://arxiv.org/abs/1701.00018'}],search_query:[{q:'Matetski Quastel Remenik KPZ fixed point correction erratum theorem 4.1 continuity trace Brownian hitting kernel'},{q:'directed landscape fixed point transition formula Matetski Quastel Remenik equality formula Virág Dauvergne 2026 issue correction'}]},'mainweb','long',4200,500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Acta Mathematica 2021.227.1.3 (https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/11925-ACTA-2021-0227-0001-a003.pdf#page=38)
citeturn183search12 [wordlim: 200] Published: 5.1 years ago; QUASTEL AND D. REMENIK ... The fact that the kernel appearing in Theorem 4.1 is trace class will be proved in Appendix A; the continuity stated in the result follows from the arguments in Appendix B.2. ... The Brownian scattering transform linearizes the time evolution of the fixed point transition probab
Acta Mathematica 2021.227.1.3 (https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/11925-ACTA-2021-0227-0001-a003.pdf#page=36)
citeturn183search13 [wordlim: 200] Published: 5.1 years ago; MATETSKI, J. QUASTEL AND D. REMENIK ... For height functions h in our state space UC of upper semi-continuous functions (see §3.1), define local “hit” and “no-hit” operators by ... where B is a Brownian motion with diffusion coefficient 2. ... Since \(h_{\ell_1,\ell_2}\to h\) in UC, the limit in (4.1) fol
Acta Math., 227 (2021), 115–203 (https://intlpress.com/site/pub/files/_fulltext/journals/acta/2021/0227/0001/ACTA-2021-0227-0001-a003.pdf#page=1)
citeturn183search14 [wordlim: 200] Published: 9 months ago; Konstantin Matetski
Jeremy Quastel ... Daniel Remenik ... Representation of the kernel as a hitting probability . . . . . . ... 4.1. ... KPZ ﬁxed point formula . . . . . . . . . . . . . . . . . . . . . . .
The KPZ fixed point (https://arxiv.org/abs/1701.00018)
citeturn183academia15 [wordlim: 200] Published: 10.0 years ago; Authors: Konstantin Matetski, Jeremy Quastel, Daniel Remenik ... The resulting kernel involves transition probabilities of a random walk forced to hit a curve defined by the initial data. In the KPZ 1:2:3 scaling limit the formula leads in a transparent way to a Fredholm determinant formula, in terms of analogous kernels based on Brownian motion, for the transition probabilit
The KPZ fixed point formula [M.-Quastel-Remenik, 2017] (https://lsp.icbs.cn/upload/164-1719351853-Matetski-ICBS-2024.pdf#page=15)
citeturn183search16 [wordlim: 200] Published: 2.5 years ago; Crawled: last year; The KPZ fixed point formula [M.-Quastel-Remenik, 2017] ... - K is a kernel defined via the Brownian scattering transform
OWR-2025-26 (https://publications.mfo.de/bitstream/handle/mfo/4339/OWR_2025_26.pdf?isAllowed=y&sequence=1#page=23)
citeturn183search17 [wordlim: 200] Published: 1.1 years ago; Crawled: last month; # Characterization of the directed landscape from the KPZ fixed point ... introduced by Matetski, Quastel, and Remenik [5] as the scaling limit of TASEP. ... Brownian TASEP [6], ASEP [1], and the KPZ equation [9]. ... It is this determinantal formula which was used in [5] to define the KPZ fixed poi
Acta Math., 227 (2021), 115–203 (https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1805558170913284097-1805558170913284097-17bfb81f601294029704efb78bf1c743.pdf#page=40)
citeturn183search
… [1248 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:20:37</summary>

````text
<current_time_reminder>It is 2026-12-13 17:20:37 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:20:51</summary>

**Checking covariance derivative bounds**

</details>

*Tool call — 2026-12-13 17:20:52*

````text
exec
await eval(load('k'))(`date -u; ls -la ../book/freeze/v3; cd ../../; ls checks | head -55; sed -n '3168,3188p;3378,3450p' planar.tex`,2100)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 2367)
Total output lines: 163

Sun Dec 13 17:20:52 UTC 2026
total 2216
drwxr-x---+ 3 scott scott    4096 Dec 13 14:52 .
drwxr-x---+ 5 scott scott    4096 Dec 13 14:52 ..
-rw-r-----+ 1 scott scott     154 Dec 13 14:52 SHA256SUMS
-rw-r-----+ 1 scott scott     271 Dec 13 14:52 layout
-rw-r-----+ 1 scott scott   92328 Dec 13 14:52 planar.aux
-rw-r-----+ 1 scott scott    3758 Dec 13 14:52 planar.json
-rw-r-----+ 1 scott scott   41931 Dec 13 14:52 planar.log
-rw-r-----+ 1 scott scott 1176163 Dec 13 14:52 planar.pdf
-rw-r-----+ 1 scott scott  451086 Dec 13 14:52 planar.tex
-rw-r-----+ 1 scott scott   14548 Dec 13 14:52 planar.toc
drwxr-x---+ 2 scott scott    4096 Dec 13 14:52 src
-rw-r-----+ 1 scott scott  451159 Dec 13 14:52 tfinal.txt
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

For~\eqref{
… [5550 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:20:52</summary>

````text
<current_time_reminder>It is 2026-12-13 17:20:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:21:12*

````text
exec
await eval(load('k'))(`p=../book/freeze/v3/planar.aux; grep -E '^\\\\newlabel\\{(main:|j:third|d:allwalk|d:amp|g:(strip|cost|above|below|root\\}|hits|flat|rough|holder)|h:(sizes|long|tilts|beta|gauss|minima|response|repair|join)|j:BM|R\\})' $p; ls -d /home/scott/FPP-exponents/endpoint/checks/limit/*`,1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\newlabel{main:size}{{1.1}{1}{Fluctuations and curvature}{equation.5}{}}
\newlabel{main:tail}{{1.2}{1}{Fluctuations and curvature}{equation.6}{}}
\newlabel{d:allwalk}{{18.4}{55}{}{proposition.337}{}}
\newlabel{d:amp}{{18.9}{55}{}{equation.338}{}}
\newlabel{g:strip}{{19.1}{58}{}{proposition.354}{}}
\newlabel{g:cost}{{19.2}{58}{}{proposition.356}{}}
\newlabel{g:below}{{19.7}{58}{}{equation.357}{}}
\newlabel{g:above}{{19.8}{58}{}{equation.358}{}}
\newlabel{g:root}{{19.3}{59}{}{proposition.363}{}}
\newlabel{g:hits}{{19.12}{59}{}{equation.364}{}}
\newlabel{g:flat}{{19.13}{59}{}{equation.365}{}}
\newlabel{g:rough}{{19.4}{61}{}{proposition.368}{}}
\newlabel{g:holder}{{19.16}{61}{}{equation.370}{}}
\newlabel{h:sizes}{{22.1}{71}{Layers and tilts}{equation.419}{}}
\newlabel{h:long}{{22.2}{71}{Layers and tilts}{equation.420}{}}
\newlabel{h:tilts}{{22.4}{71}{Layers and tilts}{equation.422}{}}
\newlabel{h:response}{{22.1}{72}{Response}{proposition.428}{}}
\newlabel{R}{{22.9}{72}{Response}{equation.429}{}}
\newlabel{h:repair}{{22.2}{73}{}{proposition.434}{}}
\newlabel{h:join}{{22.13}{73}{}{equation.436}{}}
\newlabel{h:beta}{{22.14}{73}{Exchanging distance for Gaussian variance}{equation.438}{}}
\newlabel{h:gauss}{{22.4}{74}{}{proposition.440}{}}
\newlabel{h:minima}{{22.15}{74}{}{equation.441}{}}
\newlabel{j:BM}{{23.3}{76}{}{proposition.458}{}}
\newlabel{main:shape}{{23.16}{78}{Comparison on successive tilt intervals}{equation.468}{}}
\newlabel{j:third}{{23.17}{79}{Comparison on successive tilt intervals}{equation.469}{}}
/home/scott/FPP-exponents/endpoint/checks/limit/program.md
/home/scott/FPP-exponents/endpoint/checks/limit/refs

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:21:12</summary>

````text
<current_time_reminder>It is 2026-12-13 17:21:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:21:25</summary>

**Refining minimal proof inputs**

</details>

#### Astra — 2026-12-13 17:21:28 UTC

The cancellation works with one edge revealed at a time. For each edge, every Brownian test moves in the same direction. That lets me bound the accumulated error by the variance of one reference test, with no factor for the number of edges. I’m now writing out why this still works at a rough Brownian contact.

<details><summary>Reasoning summary — 2026-12-13 17:21:45</summary>

**Developing transfer criterion**

**Refining local coupling**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:22:00</summary>

**Refining one-sided coupling bounds**

**Strengthening joint coupling bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:22:16</summary>

**Refining exact domination**

**Formulating the cohesive criterion**

</details>

*Tool call — 2026-12-13 17:22:19*

````text
exec
text([load("kroot"),load("epedit")]);await eval(load('k'))(`p=../book/freeze/v3/planar.aux; grep -E '^\\\\newlabel\\{(th:main|g:compact|g:rootinc|j:shape|h:(window|join|beta))\\}' $p; ls -a ../book | head -40; command -v pdflatex; command -v pdftotext`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
\newlabel{th:main}{{A}{1}{Fluctuations and curvature}{maintheorem.4}{}}
\newlabel{g:compact}{{19.9}{59}{Uniform comparison with the norm}{equation.359}{}}
\newlabel{g:rootinc}{{19.15}{61}{}{equation.369}{}}
\newlabel{h:window}{{22.3}{71}{Layers and tilts}{equation.421}{}}
\newlabel{h:join}{{22.13}{73}{}{equation.436}{}}
\newlabel{h:beta}{{22.14}{73}{Exchanging distance for Gaussian variance}{equation.438}{}}
.
..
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
/usr/bin/pdflatex
/usr/bin/pdftotext

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:22:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:22:20 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:22:26 UTC

I’m splitting the paper into two parts. The first gives a criterion for identifying the directed landscape from Brownian boundary data and spatial locality. The second checks that criterion for lattice FPP using the frozen estimates. This makes the dependency on the earlier manuscript explicit.

*Tool call — 2026-12-13 17:22:31*

````text
exec
await eval(load("k"))("mkdir -p src out tests; head -50 ../../planar.tex")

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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:22:31</summary>

````text
<current_time_reminder>It is 2026-12-13 17:22:31 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:22:45*

````text
exec
let s=await eval(load("kr"))("head -66 ../../planar.tex".replace("head -66 ",""));s=s.split("\\newcommand{\\Tmin}")[0].replace('Fluctuations and curvature in planar first-passage percolation','From planar first-passage percolation to the directed landscape').replace('Passage times, geodesics and regularity of the limit shape on the square lattice.','A Brownian characterization of the KPZ fixed point and a conditional scaling limit for lattice passage times.')
await eval(load("kf"))("src/00.tex",s+String.raw`\newcommand{\K}{\mathcal K}
\newcommand{\LL}{\mathcal L}
\newcommand{\HH}{\mathcal H}
\newcommand{\BB}{\mathcal B}
\newcommand{\GG}{\mathcal G}
\newcommand{\CC}{\mathbb C}
\newcommand{\QQ}{\mathbb Q}
\newcommand{\FF}{\mathcal F}
\newcommand{\D}{\mathcal D}
\newcommand{\ie}{\mathrm i}
\newcommand{\nearest}[1]{\lfloor #1\rceil}
\newcommand{\eps}{\varepsilon}
\newcommand{\step}[1]{\smallskip\noindent\emph{#1.}\enspace}
\newcommand{\Or}{\mathcal O}
\newcommand{\law}{\overset{\rm law}{=}}
\newcommand{\dd}{\mathfrak d}
\DeclareMathOperator{\Cov}{Cov}
\DeclareMathOperator{\Var}{Var}
\DeclareMathOperator{\supp}{supp}
\DeclareMathOperator{\diam}{diam}
\DeclareMathOperator{\clip}{clip}
\DeclareMathOperator{\dist}{dist}
\DeclareMathOperator{\Rea}{Re}
\DeclareMathOperator{\Ima}{Im}
\makeatletter
\renewcommand*\l@section{\@dottedtocline{1}{0pt}{2.25em}}
\makeatother
\date{}
\begin{document}
\markboth{From planar first-passage percolation to the directed landscape}{}
\thispagestyle{plain}
\begin{center}
  {\LARGE From planar first-passage percolation\\[3pt] to the directed landscape\par}
\end{center}`)
await eval(load('k'))('tail -43 src/00.tex')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


\displaywidowpenalty=4000
\raggedbottom

\newcommand{\R}{\mathbb R}
\newcommand{\Z}{\mathbb Z}
\newcommand{\E}{\mathbb E}
\newcommand{\PP}{\mathbb P}
\newcommand{\one}{\mathbf 1}
\newcommand{\diff}{\mathop{}\!\mathrm d}
\newcommand{\K}{\mathcal K}
\newcommand{\LL}{\mathcal L}
\newcommand{\HH}{\mathcal H}
\newcommand{\BB}{\mathcal B}
\newcommand{\GG}{\mathcal G}
\newcommand{\CC}{\mathbb C}
\newcommand{\QQ}{\mathbb Q}
\newcommand{\FF}{\mathcal F}
\newcommand{\D}{\mathcal D}
\newcommand{\ie}{\mathrm i}
\newcommand{\nearest}[1]{\lfloor #1\rceil}
\newcommand{\eps}{\varepsilon}
\newcommand{\step}[1]{\smallskip\noindent\emph{#1.}\enspace}
\newcommand{\Or}{\mathcal O}
\newcommand{\law}{\overset{\rm law}{=}}
\newcommand{\dd}{\mathfrak d}
\DeclareMathOperator{\Cov}{Cov}
\DeclareMathOperator{\Var}{Var}
\DeclareMathOperator{\supp}{supp}
\DeclareMathOperator{\diam}{diam}
\DeclareMathOperator{\clip}{clip}
\DeclareMathOperator{\dist}{dist}
\DeclareMathOperator{\Rea}{Re}
\DeclareMathOperator{\Ima}{Im}
\makeatletter
\renewcommand*\l@section{\@dottedtocline{1}{0pt}{2.25em}}
\makeatother
\date{}
\begin{document}
\markboth{From planar first-passage percolation to the directed landscape}{}
\thispagestyle{plain}
\begin{center}
  {\LARGE From planar first-passage percolation\\[3pt] to the directed landscape\par}
\end{center}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:22:45</summary>

````text
<current_time_reminder>It is 2026-12-13 17:22:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:23:26*

````text
exec
await eval(load("kf"))('src/02.tex',String.raw`\section{A Brownian criterion for the directed landscape}\label{sec:criterion}

Write~$K_{s,t}(x,y)$ for a random continuous function of~$(x,s;y,t)\in\R^4_\uparrow=\{s<t\}$, and~$K_t=K_{0,t}$. Its forward and backward actions are
\begin{equation}\label{eq:actions}
 \K_{s,t} f(y)=\sup_x\{f(x)+K_{s,t}(x,y)\}\,,\qquad
 \K^*_{s,t} g(x)=\inf_y\{g(y)-K_{s,t}(x,y)\}\,.
\end{equation}
We also suppress the initial zero in these operators. Assume stationarity under space and time translations, independence of the restrictions to time intervals with disjoint interiors, and the composition law
\begin{equation}\label{eq:composition}
 K_{s,t}(x,y)=\sup_z\{K_{s,u}(x,z)+K_{u,t}(z,y)\}\qquad(s<u<t)\,.
\end{equation}
Independence concerns the whole field between the two times. Here are the three additional hypotheses of the criterion.

\paragraph{Geometry.} For constants~$c,C,\omega>0$, any~$t>0$, interval~$I$ of length~$t^{2/3}$ and~$v\ge1$,
\begin{align}
 \PP\left(\sup_{\substack{0<q\le t\\x\in I,\ y\in\R}}
     \left(K_q(x,y)+c\,\frac{|x-y|^2}{t}\right)> v t^{1/3}\right)
   &\le C\exp(-c v^{3/2})\,,\label{eq:high}\\
 \PP\left(\inf_{x\in I}K_t(x,x)<-v t^{1/3}\right)
   &\le C\exp(-c v^\omega)\,.\label{eq:low}
\end{align}
For some~$\gamma\in(0,1)$ and~$m<\infty$, each fixed~$x$ and~$0<\delta<T$, almost surely
\begin{equation}\label{eq:regular}
 \sup_{\delta\le t\le T,\ k\in\Z}
 (1+|k|)^{-m}\|K_t(x,\cdot)\|_{C^\gamma([k,k+1])}<\infty\,.
\end{equation}
The norm includes the supremum. The exponent~$3/2$ in~\eqref{eq:high} can be replaced by any exponent greater than one.

\paragraph{Local dependence.} A passage between nearby points can be approximated from below using only independent variables near those points. Here is the precise version we use. Take~$t>0$, $\rho\ge1$, $r=\rho t^{2/3}$ and a finite list of pairs~$(x,y)$ with~$|x-y|\le r$. For each~$\eps>0$ one can couple~$K_t$ to independent real variables~$W_1,\ldots,W_N$ with deterministic spatial locations~$z_1,\ldots,z_N$, and form
\begin{equation}\label{eq:local}
 S(x,y)=F_{x,y}\big((W_i)_{|z_i-x|\le C r}\big)
 \quad\text{with each } F_{x,y}\text{ coordinatewise nondecreasing.}
\end{equation}
Except with probability~$\eps$, $S\le K_t+\eps$ on the whole list. In the other direction, for every interval~$I$ of length~$t^{2/3}$ and every~$p<\infty$,
\begin{equation}\label{eq:approx}
 \PP\big(K_t(x,y)>S(x,y)+\eps
       \text{ for some listed pair with }x\in I\big)\le C_p\rho^{-p}+\eps\,.
\end{equation}
The constants are independent of the list. In the application, the variables are negatives of edge weights and the approximation restricts paths to a tube.

\paragraph{Brownian boundary data.} Throughout the paper~$B$ denotes two-sided Brownian motion of variance parameter two, started from zero and independent of the kernel. Put~$B_d(x)=B(x)+dx$. We assume, for every~$t>0$,
\begin{align}
 \K_t^*B(\cdot)-\K_t^*B(0)&\law B(\cdot)\,,\label{eq:invariant}\\
 -\E[\K_t^* B_d(0)]&=t d^2/4\qquad (|d|\le d_0)\label{eq:current}
\end{align}
for some~$d_0>0$. The first identity concerns the increments alone. The second gives the mean change in height, or \emph{current}, for slopes close to zero. The normalization is the one for which~$\sup_z\{-z^2/t-dz\}=td^2/4$.

\begin{maintheorem}[Identification]\label{th:identify}
Under these assumptions~$K$ has the law of the directed landscape.
\end{maintheorem}

We give the proof in Sections~\ref{sec:single}--\ref{sec:fredholm}. It suffices to identify the law at one positive time of the entire profile
\begin{equation}\label{eq:evolution}
 h_t=\K_t f\,,\qquad h_0=f\,,
\end{equation}
for each~$f$ finite on a finite nonempty set and equal to~$-\infty$ elsewhere. Such an~$f$ is a maximum of finitely many narrow wedges. The passage from these laws to the full random kernel is due to Dauvergne and Zhang~\cite[Theorem~1.3]{DZ}.

\subsection{Two consequences of the geometry}\label{sec:envelopes}

Call~$h$ \emph{parabolically bounded above} if~$h(y)\le M-b y^2$ for some~$M\in\R$ and~$b>0$. We always take~$h$ upper semicontinuous and somewhere finite. For~$0<t\le T$, apply~\eqref{eq:high} on the intervals~$t^{2/3}[k,k+1]$ with parameter~$v+C\log(2+|k|)$. Outside probability~$C\exp(-c v^{3/2})$ we have simultaneously for~$0<q\le t$ and all~$x,y$
\begin{equation}\label{eq:envelope}
 K_q(x,y)\le C t^{1/3}\big(v+\log(2+|x|/t^{2/3})\big)-c|x-y|^2/t\,.
\end{equation}
Thus, for deterministic~$h\le M-bx^2$,
\begin{equation}\label{eq:output}
 \K_q h(y)\le M+C_{b,T}(1+V)-b' y^2
       \qquad(0<q\le T)\,,
\end{equation}
where~$b'=b'(b,T)>0$ and~$V$ has all positive exponential moments. Indeed, absorb the logarithm in half of~$b x^2$ and minimize the remaining quadratic. This also proves attainment and continuity of the output for positive times by restriction to compact sets.

For~$h_t$ in~\eqref{eq:evolution}, estimates~\eqref{eq:regular} and~\eqref{eq:output} imply that, almost surely, all~$h_t$ for~$\delta\le t\le T$ belong to a common class
\begin{equation}\label{eq:class}
 \HH_A=\left\{h\in C(\R)\ \colon\ h(y)\le A-y^2/A\,,\
 \|h\|_{C^\gamma([k,k+1])}\le A(1+|k|)^m\quad(k\in\Z)\right\}
\end{equation}
for some finite random~$A\ge1$. Each such class is compact for local uniform convergence. We shall use the polynomial allowance in~\eqref{eq:class} only on intervals of logarithmic size.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:23:26</summary>

````text
<current_time_reminder>It is 2026-12-13 17:23:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:23:47</summary>

**Checking tilt derivative signs**

**Checking truncated derivative control**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:23:57</summary>

**Deriving uniform D decay**

</details>

*Tool call — 2026-12-13 17:24:27*

````text
exec
await eval(load("kf"))('src/03.tex',String.raw`\section{One Brownian hitting probability}\label{sec:single}

For~$\lambda,\mu>0$, write~$a=\lambda+\mu$ and set
\begin{align}
 X_{\lambda,\mu}(x)&=B(x)+2\lambda x_-+2\mu x_+\,,\qquad x_\pm=\max(\pm x,0)\,,\nonumber\\
 Z_{\lambda,\mu}(h)&=\frac1{a}\,\E_B\left[\exp\left(a\sup_x
          \{h(x)-X_{\lambda,\mu}(x)\}\right)\right].\label{eq:transform}
\end{align}
Only the auxiliary Brownian motion is averaged here. Indeed, integrating the indicator that~$z+X_{\lambda,\mu}$ hits the hypograph of~$h$ against~$\exp(az)\diff z$ gives~\eqref{eq:transform}. For~$h(x)\le M-bx^2$,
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

Fix~$t>0$. Write
\begin{equation}\label{eq:YD}
 X=B\,,\qquad Y=\K_t^*X\,,\qquad \bar Y=Y-Y(0)\,,\qquad
 D(x)=X(x)-Y(x)=\sup_z\{K_t(x,z)-X(z)+X(x)\}\,.
\end{equation}
Both~$X$ and~$\bar Y$ are Brownian. No independence between them is assumed.

\begin{lemma}\label{lem:local}
Uniformly in~$x$, $D(x)$ has all positive exponential moments and~$\E[\exp(-c_t D(x))]<\infty$ for some~$c_t>0$. For fixed~$t$, the following approximation holds. Take a bounded number of points divided into two sets, the first to the left of the second, separated by a gap of length at least~$\eta R$ for fixed~$\eta>0$. For each~$p,A<\infty$ one can approximate their~$D$ values with error~$O(R^{-A})$ in~$L^p$ so that the two groups are independent. In each group we may include, unchanged, all~$X$ increments in its convex hull.
\end{lemma}

\begin{proof}
For the upper tail use~\eqref{eq:high} and the supremum of Brownian motion minus a parabola. The latter has all positive exponential moments by the unit interval argument for~\eqref{eq:tailZ}.

For the other tail consider~$D(0)<-u$ with~$u$ large. Except with probability~$C\exp(-c u)$ the oscillations of~$X$ and~$\bar Y$ from zero on~$[0,u]$ are each at most~$u/4$. We would then have~$K_t(x,x)\le D(x)<-u/2$ throughout the interval. Choose a large \emph{fixed}~$\rho$ in~\eqref{eq:approx}. Test the diagonal at points separated by more than~$2C\rho t^{2/3}$. The approximants are independent and each exceeds~$-u/2+1$ with probability at least~$1/2$ by~\eqref{eq:low} and~\eqref{eq:approx}. For~$\eps<1$, the chance of all the diagonal inequalities is at most~$\eps+2^{-\lfloor c_t u\rfloor}$ by the simultaneous upper bound on~$S$. Let~$\eps$ tend to zero. Translation gives the assertion at any~$x$.

Here and below constants for fixed~$t$ may depend on~$t$. Outside probability~$C\exp(-c r^2)$, the supremum defining~$D(x)$ is attained within~$r$ of~$x$, for~$r$ large. Indeed~\eqref{eq:high} and the Gaussian bound on successive unit intervals make the objective at most~$-c' r^2$ farther away, and we just bounded the lower tail of~$D$. This argument for the far objective still works with a bounded additional drift.

Now take~$r$ a sufficiently small fixed multiple of~$\eta R$. Use a fine finite grid in each interval~$[x-r,x+r]$, then replace its kernel values by~\eqref{eq:local} with~$\rho=r/t^{2/3}$, independently of~$X$. Clip the resulting maxima to~$[-R^2,R^2]$. Grid errors in probability can be made arbitrarily small at each~$R$ by continuity. The coupling errors are smaller than any prescribed inverse power by~\eqref{eq:approx} with a sufficiently high exponent and small~$\eps$. Clipping and the tail estimates just proved give the stated~$L^p$ accuracy. The labels used in the two groups lie on opposite sides of the midpoint of the gap. This is also true of the Brownian increments, since~\eqref{eq:YD} uses differences from~$X(x)$.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:24:27</summary>

````text
<current_time_reminder>It is 2026-12-13 17:24:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:24:31 UTC

I found a way to control an integrability issue in the Brownian argument. A very negative change in height at one point would force many well-separated crossings to be slow at once. Independent path restrictions make that event exponentially unlikely. This gives the tail bound needed to differentiate the transform.

*Tool call — 2026-12-13 17:25:05*

````text
exec
await eval(load("kf"))('src/03.tex',String.raw`
\subsection{Separating the endpoints}

Suppose first that~$h=f$ has finite support~$J$ as in~\eqref{eq:evolution}. Define
\begin{equation}\label{eq:dual}
 M=\max_{x\in J}\{f(x)-\bar Y(x)\}\,,\qquad
 U=\sup_z\{\K_t f(z)-X(z)\}=M+D(0)\,.
\end{equation}
The equality just exchanges the two suprema. Let~$R$ be an integer with~$J\subset(-R,R)$. Introduce a third parameter~$u$ and the logarithm, near the origin, of a normalized moment generating function,
\begin{equation}\label{eq:gen}
 G_R=\log\E\left[\exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)
                   +(\lambda+\mu)D(0)+uM\big)\right].
\end{equation}
Let~$G^0$ denote the same expression with~$X(\pm R)$ replaced by~$Y(\pm R)$. Indeed~$Y(\pm R)+D(0)=\bar Y(\pm R)$, so~$G^0$ is independent of~$R$ by the Brownian exponential martingale. At~$u=0$ it vanishes.

\begin{lemma}\label{lem:split}
Near zero~$G_R$ converges locally uniformly in the three complex parameters, with
\begin{equation}\label{eq:split}
 \lim_{R\to\infty}G_R=G^0+L(\lambda)+H(\mu)
\end{equation}
for analytic functions~$L,H$ vanishing at zero.
\end{lemma}

\begin{proof}
\step{Convergence}
For~$x\in J\cup\{0\}$ restrict the supremum for~$D(x)$ to~$[-R,R]$ and clip its value to~$[-R^2,R^2]$. Use these same replacements in~$M$ by writing~$\bar Y(x)=X(x)-D(x)+D(0)$. The replacements fail to agree with the originals with probability at most~$C\exp(-cR^2)$ by Lemma~\ref{lem:local} and its proof. With the replacements, the expectations inside~\eqref{eq:gen} at radii~$R$ and~$R+1$ coincide. The extra Brownian increments integrate to one after normalization.

On a complex polydisc of sufficiently small radius~$\alpha$, the original integrands have~$L^2$ norm at most~$C\exp(CR)$ by Lemma~\ref{lem:local} and Gaussian moments. The replacements give a bound~$C\exp(CR+C\alpha R^2)$. Cauchy--Schwarz therefore bounds the difference of the two original expectations by~$C\exp(-c'R^2)$. Their analytic limit is one at zero. This proves convergence also for the logarithms on a smaller polydisc.

\step{The mixed coefficients}
Expand at zero. A coefficient of degree~$k\ge1$ in the difference~$G_R-G^0$ is a linear combination of joint cumulants of~$k$ variables. By multilinearity and
\begin{equation*}
 X(\pm R)+D(0)=\bar Y(\pm R)+D(\pm R)\,,
\end{equation*}
at least one entry is~$D(-R)$ or~$D(R)$. The remaining entries are drawn from these two variables, $\bar Y(-R),\bar Y(R)$ and~$M$. The variables at the left endpoint are attached to~$\lambda$, those at the right to~$\mu$, and~$M$ to~$u$.

Consider a term with~$D(-R)$ and at least one entry attached to~$\mu$ or~$u$. Fix~$b>0$ with~$J\subset[-b,b]$. Split~$\bar Y(-R)$ into the increment from zero to~$-b$ and increments over~$k+1$ equal intervals between~$-b$ and~$-R$. Expand by multilinearity. In every resulting term one of the intervals is unused (Figure~\ref{fig:gap}). There are entries on both sides. Every increment of~$\bar Y$ on either side is the corresponding increment of~$X$ minus a difference of two~$D$ values. Thus Lemma~\ref{lem:local} gives independent groups up to any inverse power in every fixed~$L^p$ norm. This applies also to~$M$, a Lipschitz function of the increments on~$[-b,b]$.

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.02cm,y=.88cm,font=\small]
 \fill[window] (3,-.48) rectangle (4,1.08);
 \fill[guide!9] (7,-.48) rectangle (9,1.08);
 \draw[thin] (0,0)--(12.1,0);
 \foreach \x in {0,...,7}{\draw (\x,-.1)--(\x,.1);}
 \foreach \x in {8,9,12}{\draw (\x,-.1)--(\x,.1);}
 \foreach \x in {1,2,5}{\draw[pathA] (\x,.33)--++(1,0);}
 \node[markpoint] at (0,0){};
 \node[above] at (0,.18){$D(-R)$};
 \node[below] at (0,-.08){$-R$};
 \node[above,saving] at (3.5,1.06){unused interval};
 \draw[flow,saving] (3.5,1.06)--(3.5,.4);
 \node[below] at (7,-.08){$-b$};
 \node[below] at (8,-.08){$0$};
 \node[below] at (9,-.08){$b$};
 \node[above] at (8,.18){$M$};
 \draw[pathB] (8,.94)--(12,.94);
 \node[above,upperline] at (10.3,1){$\bar Y(R)$};
 \node[below] at (12,-.08){$R$};
 \draw[decorate,decoration={brace,mirror,amplitude=4pt},guide] (-.15,-.67)--(3,-.67);
 \draw[decorate,decoration={brace,mirror,amplitude=4pt},guide] (4,-.67)--(12.15,-.67);
 \node[below,guide] at (1.42,-.8){left group};
 \node[below,guide] at (8.08,-.8){right group};
\end{tikzpicture}
\caption{A term in the cumulant expansion. Each occurrence of~$\bar Y(-R)$ selects only one increment (solid blue). A gap of order~$R$ separates the endpoint change from the central test and the right endpoint, even in a high but fixed degree.}\label{fig:gap}
\end{figure}

A joint cumulant vanishes for two independent nonempty groups, by factorization inside the logarithm. Its expression as a fixed polynomial in joint moments shows that the original term tends to zero, since all the norms grow at most polynomially in~$R$. The same proof applies from the right. Only pure powers of~$\lambda$ or of~$\mu$ can remain. Analytic convergence proves~\eqref{eq:split}.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:25:05</summary>

````text
<current_time_reminder>It is 2026-12-13 17:25:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:25:31*

````text
exec
await eval(load("kf"))('src/03.tex',String.raw`
\subsection{The cubic factor}

\begin{proof}[Proof of Proposition~\ref{prop:one}]
At~$u=0$ and~$\mu=-\lambda$ the expectation inside~\eqref{eq:gen} equals one. For small real~$\lambda$, differentiate first in~$\mu$, then evaluate at this point. The tilted mean of~$X(R)$ is~$-2R\lambda$, which cancels the derivative of the normalizing term. Consequently
\begin{equation}\label{eq:tilt}
 \partial_\mu G_R(\lambda,-\lambda,0)
 =\E\Big[\sup_z\{K_t(0,z)-B(z)+2\lambda\clip(z,-R,R)\}\Big]\,,
\end{equation}
where~$\clip$ denotes projection onto the indicated interval. The tilt adds slope~$-2\lambda$ on both sides of zero up to distance~$R$. The same formula holds for~$\partial_\lambda G_R$ at this point. The suprema converge in~$L^1$ by~\eqref{eq:high}, the Brownian bound with a linear drift and the fixed lower test~$K_t(0,0)$. Equations~\eqref{eq:current} and~\eqref{eq:split} now give
\begin{equation*}
 L'(\lambda)=H'(-\lambda)=t\lambda^2\,.
\end{equation*}
It follows that~$L(z)=H(z)=t z^3/3$. Opposite tilts, which remove the common height in~\eqref{eq:gen}, have determined the multiplier for two arbitrary tilts.

Set~$u=\lambda+\mu=a$. The last two terms in the exponent in~\eqref{eq:gen} become~$aU$. For real positive~$\lambda,\mu$, the normalized endpoint weights give precisely the two outward drifts of~$X_{\lambda,\mu}$ up to distance~$R$ and constant shifts thereafter. Thus the expectation tends to~$a\,\E[Z_{\lambda,\mu}(\K_t f)]$. The convergence follows from~\eqref{eq:output} and the Brownian bound, since the drifts raise the path and agree on every fixed compact set for large~$R$. The corresponding expectation for~$G^0$ is~$a Z_{\lambda,\mu}(f)$.

For clarity, the limiting equality extends from small positive parameters to all positive parameters. The expectations before taking logarithms at~$u=a$ converge locally uniformly on~$\Rea\lambda,\Rea\mu>0$. Repeat the comparison of successive radii, restricting only the supremum for~$U$ in~\eqref{eq:dual} to~$[-R,R]$. There is no need to clip. The restricted value is at most~$U$, which has all positive exponential moments, and equality fails with probability~$O(\exp(-cR^2))$ by the localization at the finitely many starts in~$J$. The Gaussian endpoint factors cost at most~$\exp(CR)$ on compact parameter sets. Analytic continuation of the exponentiated identity~\eqref{eq:split} proves~\eqref{eq:one} for~$f$.

Finally take increasing finite subsets of the graph of~$h$ at its finite heights, dense in that graph in the limit. The suprema against continuous functions increase to the full supremum, both before and after the evolution. Monotone convergence and~\eqref{eq:tailZ}--\eqref{eq:output} finish the proof.
\end{proof}

Let~$\FF_t$ be generated by the kernel on~$[0,t]$, with the usual augmentation. By~\eqref{eq:composition}, independence and Proposition~\ref{prop:one},
\begin{equation}\label{eq:mart}
 M_{\lambda,\mu}(t)=\exp\big(-t(\lambda^3+\mu^3)/3\big)\,Z_{\lambda,\mu}(h_t)
\end{equation}
is a martingale for~\eqref{eq:evolution}. It has a continuous version on~$[0,T]$ whose maximum has every finite moment. Indeed, the bounds~\eqref{eq:output} and~\eqref{eq:tailZ} give the moment assertion and continuity at positive times. At zero, $h_t(x)\ge f(x)+K_t(x,x)$ for each~$x\in J$. By~\eqref{eq:low} the negative part of~$M_{\lambda,\mu}(t)-M_{\lambda,\mu}(0)$ converges to zero in probability, hence in~$L^1$. The mean is constant, giving~$L^1$ continuity. The martingale right limit at zero therefore agrees with the prescribed value. One may first use the raw filtration and then take right limits in the conditional expectation identities.`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:25:31</summary>

````text
<current_time_reminder>It is 2026-12-13 17:25:31 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:25:35 UTC

The single-test argument is written out. Opposite Brownian drifts cancel the unknown common height, and differentiating at that point recovers the cubic factor from the mean current. I’ll now check the step from one test to joint laws, where a one-point calculation alone would leave the coupling undetermined.

<details><summary>Reasoning summary — 2026-12-13 17:25:56</summary>

**Developing Brownian derivative argument**

**Developing endpoint-ratio proof**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:26:04</summary>

**Proving ratio monotonicity**

</details>

*Tool call — 2026-12-13 17:26:39*

````text
exec
await eval(load("kf"))('src/04.tex',String.raw`\section{Changing the height on a short interval}\label{sec:rank}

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
 Z_{\lambda,\mu}(g)=\int\one_{\{\exists x\in J:\ X(x)\le g(x)\}}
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
 \draw[pathA] (5.18,1.64)--(4.85,1.93)--(4.6,1.63)--(4.35,1.67)--(4.1,1.47)--(3.77,1.74)--(3.5,1.66)--(3.25,1.44)--(3,1.47)--(2.84,1.26)--(2.64,1.31)--(2.35,1.6)--(2.1,1.56)--(1.7,1.98)--(1.5,1.7)--(1.2,1.88)--(.87,1.68)--(.45,2.06)--(0,1.96);
 \draw[pathB] (5.18,1.64)--(5.58,1.81)--(5.87,1.5)--(6.18,1.71)--(6.4,1.59)--(6.6,1.78)--(6.95,1.24)--(7.23,1.43)--(7.52,1.19)--(7.84,1.52)--(8.13,1.32)--(8.49,1.53)--(8.82,1.42)--(9.26,1.88)--(9.6,1.68)--(9.98,2.09)--(10.4,1.92);
 \fill (5.18,1.64) circle(1.8pt);
 \draw[flow,lowerline] (4.1,2.35)--node[above]{$H^-_\lambda$}(2.57,2.35);
 \draw[flow,upperline] (6.28,2.35)--node[above]{$H^+_\mu$}(7.81,2.35);
 \node[below] at (0,-.35){$-R$};
 \node[below] at (5.18,-.35){$x$};
 \node[below] at (10.4,-.35){$R$};
 \node[below] at (5.18,1.44){$g(x)$};
\end{tikzpicture}
\caption{A path contributing to the derivative at~$x$ misses the rest of the barrier. Given its height there, its two sides are independent. The spectral parameters enter on opposite sides.}\label{fig:contact}
\end{figure}

\begin{lemma}\label{lem:ratio}
For either sign, $\nu>\alpha$ and~$R_\nu(z)=H_\nu(z)/H_\alpha(z)$,
\begin{equation}\label{eq:ratio}
 0\le\log R_\nu(z+b)-\log R_\nu(z)\le(\nu-\alpha)b\qquad(b\ge0)\,.
\end{equation}
\end{lemma}

\begin{proof}
Run the path with drift~$2\alpha$ from height~$z$ to time~$l$, beyond the last constraint on that side. Conditional on survival, let~$V$ be the terminal height. By change of drift,
\begin{equation*}
 R_\nu(z)=\exp\big(-(\nu^2-\alpha^2)l\big)\,
      \E[\exp((\nu-\alpha)V)\mid\text{survival}]\,,
\end{equation*}
where the expectation uses this conditional law.

Under the survival condition the successive heights form a Markov chain. Its transition density is the drifted Gaussian density multiplied by the indicator of the next constraint and the probability of surviving the remaining constraints, then normalized. The last two factors do not depend on the previous height. The Gaussian likelihood ratio shows that the transition is stochastically increasing in that height. Successive inverse distribution functions using common uniforms show that~$V$ increases stochastically with~$z$.

The same construction expresses all heights as increasing functions of independent uniforms. Hence increasing functions of the heights are positively correlated, by the one-variable covariance inequality and induction. In particular raising the constraints, which conditions on a further increasing event, increases the terminal height stochastically. Starting at~$z+b$ and subtracting~$b$ throughout amounts to lowering the constraints by~$b$ at start~$z$. Thus the new terminal height lies stochastically between the old one and the old one plus~$b$. This proves~\eqref{eq:ratio}.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:26:39</summary>

````text
<current_time_reminder>It is 2026-12-13 17:26:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:27:03*

````text
exec
await eval(load("kf"))('src/04.tex',String.raw`
\subsection{Passing to a continuous barrier}

For a continuous~$h$ bounded above by a parabola, use~\eqref{eq:sides} with all positive times, barrier~$h$ and starting height~$z=h(x)+b$, $b>0$. Both survival probabilities are positive. On a short initial interval there is a gap by continuity. A Brownian motion can then follow a continuous path above the barrier to a height exceeding its global maximum, and from there the positive drift gives positive probability of staying above that maximum.

At each such lifted height the grid probabilities converge to these probabilities when the grids fill the line, the anchors converge to~$x$, and the barriers converge locally uniformly with a common upper parabola. To see this, couple the paths by the same Brownian motion. Strict crossing is detected eventually, and strict avoidance on compact sets is stable. A touch without crossing has probability zero. On each interval~$[1/k,k]$ the minimum gap has a continuous distribution by conditioning on increments after~$1/k$ and retaining the Gaussian height at~$1/k$. There is a gap at zero, and all the paths eventually stay above the common upper bound by the positive drift. This proves the convergence. Grids filling the line here and below have vanishing mesh on every compact interval.

It follows from~\eqref{eq:ratio} that
\begin{equation}\label{eq:sidecontact}
 r^\pm_\nu(x,h)=\lim_{b\downarrow0}
       \frac{H^\pm_\nu(h(x)+b)}{H^\pm_\alpha(h(x)+b)}
\end{equation}
exists in~$(0,\infty)$. In fact the log error from using lift~$b$ is at most~$(\nu-\alpha)b$, for grids as well as in the limit. Thus grid ratios at their actual heights converge to~\eqref{eq:sidecontact} under the same hypotheses. The limiting ratios are continuous in~$(x,h)$ for locally uniform convergence under the given envelope.

\begin{proof}[Proof of Proposition~\ref{prop:rank}]
Set
\begin{equation}\label{eq:v}
 v_{ij}(x,h)=
 \big(\exp(x\lambda_i^2)r^-_{\lambda_i}(x,h)\big)
 \big(\exp(-x\mu_j^2)r^+_{\mu_j}(x,h)\big)\,.
\end{equation}
This has the required rank. We first bound the ratios of the derivatives in~\eqref{eq:derivative} to the reference derivative, uniformly over grids and barriers below~$M-bx^2$. For~$x\ge0$, lift to~$M+1$ on the left and~$M-bx^2+1$ on the right. At either lift the reference survival probability is at least~$1-\exp(-2\alpha)$ by the hitting formula for a Brownian motion of variance two and drift~$2\alpha$. Use monotonicity in~\eqref{eq:ratio} and bound the numerator probability by one. For~$x<0$ interchange sides. This gives
\begin{equation}\label{eq:decay}
 0\le \frac{\partial Z_{ij}/\partial g(x)}
                {\partial Z_*/\partial g(x)}
       \le C\exp(C|x|-c x^2)\,.
\end{equation}
The same bound holds for~$v_{ij}$. Strict inequality of each parameter over~$\alpha$ is useful on the outward side.

On a grid interpolate linearly from~$g_0$ to~$g_1$. All height changes are nonnegative and confined to~$[x-r,x+r]$. Each derivative ratio at a changing site approaches~$v_{ij}(x,h)$ uniformly as~$r\downarrow0$ and the grids fill the line. Indeed, take any such sequence. If the anchors escape to infinity, use~\eqref{eq:decay} with~$M=A+1$, $b=1/A$. Otherwise pass to a subsequence on which the anchors and the corresponding~$h\in\HH_A$ converge. All intermediate barriers converge to the same limit and all changing sites to the same anchor. Apply~\eqref{eq:sidecontact}.

Integrate the derivative comparison and let the grid fill the line, using~\eqref{eq:tailZ} and continuity on compact sets. More explicitly, any violation with a fixed positive relative error along~$r\downarrow0$ persists with half that error on sufficiently fine grids, contradicting the preceding uniform comparison. The bound~\eqref{eq:decay} also covers~$\Delta Z_*=0$ by passage from grids.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:27:03</summary>

````text
<current_time_reminder>It is 2026-12-13 17:27:03 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:27:07 UTC

The rough-contact issue has a useful resolution. At contact, two Brownian survival probabilities can both be zero. Their ratio has a well-defined limit if we first lift the starting point by a small height. I proved a bound on the error that’s uniform over the discrete grids, so the rank-one calculation passes to continuous profiles.

<details><summary>Reasoning summary — 2026-12-13 17:27:22</summary>

**Refining covariance error bounds**

</details>

*Tool call — 2026-12-13 17:28:09*

````text
exec
await eval(load("kf"))('src/05.tex',String.raw`\section{Determinants of Brownian tests}\label{sec:bracket}

For~$h_t$ as in~\eqref{eq:evolution} abbreviate~\eqref{eq:mart} by~$M_{ij}$ and~$M_*$. We prove
\begin{equation}\label{eq:bracket}
 [M_{ij},M_{kl}]=[M_{il},M_{kj}]\,.
\end{equation}
This is the infinitesimal form of the rank calculation. To pass to quadratic covariations we must sum over the randomness in a whole time interval. The number of independent variables used to approximate this randomness can be arbitrarily large.

\subsection{Revealing independent variables}

Suppose~$G$ is a random continuous profile, an increasing function of finitely many independent real variables. Fix~$h\in\HH_A$. Suppose that for every realization~$\|G-h\|_\infty\le r$ and that changing just variable~$n$ affects~$G$ only on~$[z_n-r,z_n+r]$. The locations~$z_n$ are deterministic. For~$U_{ij}=Z_{ij}(G)$, $U_*=Z_*(G)$ we have
\begin{equation}\label{eq:reveal}
 \big|\Cov[U_{ij},U_{kl}]-\Cov[U_{il},U_{kj}]\big|
       \le C_A\epsilon_A(r)\Var[U_*]
\end{equation}
for small~$r$, independently of the number of variables.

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
Put~$L=\log^2(1/\tau)$, $r=\tau^{1/4}$, $d=\tau^{\gamma/8}$. With failure probability~$O_{A,p}(\tau^p)$ for every~$p$, the following hold for all~$|y|\le L+1$:
\begin{equation}\label{eq:confine}
 g(y)=\max_{|x-y|\le r}\{h(x)+K_\tau(x,y)\}\,,\qquad
 |g(y)-h(y)|\le d/2\,.
\end{equation}
In fact use~\eqref{eq:envelope} with~$v=L$ and cover the indicated interval by~$O((L+1)\tau^{-2/3})$ cells in~\eqref{eq:low} with~$v=\tau^{-1/12}$. The diagonal gives~$g(y)\ge h(y)-\tau^{1/4}$. Outside radius~$r$, the loss~$c r^2/\tau=c\tau^{-1/2}$ dominates all powers of~$L$, including the bound for~$|h(y)|$, and the negative upper parabola for~$h(x)$ absorbs the logarithm at infinity. Inside, the oscillation of~$h$ is at most~$C A(2+L)^m r^\gamma=o_A(d)$. This proves both claims.

Use a fine grid on~$[-L-1-r,L+1+r]$ with mesh smaller than~$r/2$, including the endpoints~$\pm(L+1)$ of the output interval. For grid points~$y$ in that interval compute
\begin{equation}\label{eq:clip}
 w(y)=\clip\left(
  \max_{\substack{x\text{ on grid}\\ |x-y|\le r}}\{h(x)+S(x,y)\}-h(y),-d,d\right)
\end{equation}
with~$S$ from~\eqref{eq:local} at~$\rho=r\tau^{-2/3}$. Interpolate~$w$ linearly. Take~$G=h+\phi w$, where~$\phi$ equals one on~$[-L,L]$, decreases linearly to zero at the outer endpoints, and vanishes beyond. The perturbation is taken as zero where~$\phi=0$. Now~$\|G-h\|_\infty\le d$ for \emph{all} realizations. It increases with the variables, and changing one affects only an interval of radius~$(C+2)r$ about its label. Thus~\eqref{eq:reveal} applies with radius~$d+(C+2)r$.

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.05cm,y=1cm,font=\small]
 \fill[window!75] (2.6,.15) rectangle (7.4,2.4);
 \foreach \y in {.15,2.4}{\draw[guide,thin] (.2,\y)--(9.8,\y);}
 \draw[trace] (2.6,.15)--(2.6,2.4) (7.4,.15)--(7.4,2.4);
 \draw[guide] (.2,.15)--(.2,2.4) (9.8,.15)--(9.8,2.4);
 \draw[pathA] (3.25,.15)--(3.55,.47)--(3.35,.93)--(4.05,1.3)--(4.34,1.9)--(4.74,2.4);
 \draw[pathB] (6.2,.15)--(5.85,.54)--(5.14,.91)--(4.84,1.36)--(4.05,1.64)--(4.74,2.4);
 \draw[line width=2.2pt,saving] (4.72,1.15)--(4.9,1.45);
 \draw[flow,saving] (6.62,1.3)--(5,1.3);
 \node[right,saving] at (6.62,1.3){one variable};
 \node[markpoint] at (4.74,2.4){};
 \node[above] at (4.74,2.4){$y$};
 \node[below] at (3.25,.15){$x$};
 \node[below] at (6.2,.15){$x'$};
 \node[left] at (.2,.15){$0$};
 \node[left] at (.2,2.4){$\tau$};
 \draw[decorate,decoration={brace,amplitude=4pt},guide] (2.6,2.95)--(7.4,2.95);
 \node[above,guide] at (5,3.09){possible outputs within $O(r)$ of the variable};
\end{tikzpicture}
\caption{Local approximation on a short time interval. Restrict the starts competing for~$y$, then the variables allowed in each crossing. The height change is clipped \emph{after} maximization. This preserves order for every realization.}\label{fig:tube}
\end{figure}

For fixed~$\tau,h$ take the mesh and~$\eps$ in~\eqref{eq:approx} to zero. In the coupling, the error in replacing~$K_\tau$ by~$S$ is at most~$\eps$ on the whole grid except with limiting upper probability~$O_{A,p}(\tau^p)$ for each~$p$. Indeed~\eqref{eq:approx} costs only the number of spatial cells, independently of the mesh, and~$\rho=\tau^{-5/12}$. With the true kernel the grid maxima converge uniformly to the restricted maxima by continuity on a compact set. On~\eqref{eq:confine} clipping does not alter their limit. Thus, for every~$\eta>0$,
\begin{eq
… [842 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:28:09</summary>

````text
<current_time_reminder>It is 2026-12-13 17:28:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:28:25*

````text
exec
await eval(load("kf"))('src/05.tex',String.raw`
\subsection{The cancellation in a determinant}

\begin{proposition}\label{prop:minors}
Identity~\eqref{eq:bracket} holds. For any two lists of the same length~$k$ the process
\begin{equation}\label{eq:minors}
 \det[M_{ij}(t)]_{i,j=1}^k
  =\exp\left(-\tfrac t3\sum_{i=1}^k(\lambda_i^3+\mu_i^3)\right)
       \det[Z_{ij}(h_t)]_{i,j=1}^k
\end{equation}
is a continuous martingale.
\end{proposition}

\begin{proof}
Partition~$[\delta,T]$ into intervals of length~$\tau$. At a left endpoint~$s$, conditional on~$\FF_s$, the next profile has the law of~$\K_\tau h_s$ with fresh randomness. Hence the conditional expectation of~$\Delta M_{ij}\Delta M_{kl}$ is~$C_\tau(ij,kl;h_s)$ times the two discount factors evaluated at~$s+\tau$. Multiplying the swapped covariance gives exactly the same factor. On the event~$h_s\in\HH_A$ at all left endpoints, the absolute difference of the two sums of conditional expectations is therefore at most
\begin{equation}\label{eq:energy}
 o_{A,T}(1)\sum_s\E\big[(\Delta M_*)^2\mid\FF_s\big]+O_{A,T}(\tau)\,.
\end{equation}
Here the reference discount is bounded below on~$[0,T]$. The sum has bounded expectation by martingale orthogonality. For fixed~$\delta,T$ the probability of the event tends to one uniformly in the partition as~$A\to\infty$ by~\eqref{eq:class}.

These conditional sums converge in probability to the respective covariations over~$[\delta,T]$. For example, for squares the difference from the realized sum has second moment at most~$\sum_s\E[(\Delta M)^4]$ by orthogonality. This tends to zero by continuity and the bounded~$L^2$ norms of the sums of squared increments. The latter follow from the discrete martingale square function inequality and the fourth moment of the maximum. Use polarization for products. Taking the mesh to zero and then~$A$ to infinity proves equality of the covariation increments. Rational endpoints and continuity give~\eqref{eq:bracket} from time zero.

Apply the product rule to each term of the permutation expansion in~\eqref{eq:minors}. Each covariation term for two rows cancels with the term obtained by interchanging their two columns. The other factors coincide and the permutation signs are opposite. The result is a continuous local martingale, and the moment bounds following~\eqref{eq:mart} make it a true martingale on every bounded interval.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:28:25</summary>

````text
<current_time_reminder>It is 2026-12-13 17:28:25 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:28:29 UTC

The joint calculation now gives a candidate martingale identity for every finite determinant of Brownian tests. The next check is analytic. I need to show that these identities recover the actual KPZ transition probabilities, including the heat-kernel term in the multipoint formula.

*Tool call — 2026-12-13 17:28:31*

````text
exec
await eval(load('k'))(`p=refs/1701.00018.txt; sed -n '1342,1364p;1380,1398p' $p; grep -n -i 'right.*cont\\|stochastically cont\\|Feller\\|UC topology\\|Theorem 3.13\\|Lemma 3.1' $p | head -23; p=refs/2412.13032.txt; grep -n 'variational\\|MQR21\\|same law' $p | head -25`,1670)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.2 seconds
Output:

  The Brownian scattering transform is the map which takes h to the t > 0 dependent operator (acting
on suitable subspaces of L2 (R)) introduced in (3.25), which can be written
                                          hypo(h)                        h
                                       Kt           = lim (St,`1 )∗ PHit
                                                                     `1 ,`2 St,−`2 ,                                      (4.1)
                                                      `1 →−∞
                                                       `2 →∞

where St,x = exp{x∂ 2 + 3t ∂ 3 } are defined by the kernels in (3.10). Before the limit, the right hand
                                hypo(h` ,` )
side of (4.1) is exactly Kt      1 2
                                     where h`1 ,`2 is h in [`1 , `2 ] and −∞ otherwise. The existence of
the limit was first proved for a more restricted class in [QR19]. Since h`1 ,`2 −→ h in UC, the limit in
(4.1) follows from Thm. 4.1 below21, in trace class in L2 ([a, ∞)) for any fixed a ∈ R
   It was proved in [QR19] that the limit can also be represented as22,23
                hypo(h)        hypo(hx,− ) ∗                         hypo(hx,+ )         hypo(hx,− ) ∗ hypo(hx,+ )
               Kt         = (St,x           ) St,−x + (St,x )∗ St,−x               − (St,x          ) St,−x               (4.2)
for any choice of splitting point x, where
                                                    hx,± (y) = h(x ± y)                                                   (4.3)
for y ≥ 0; the case x = 0 is just a rewriting of (3.25), while in [QR19] it is shown that the right hand
side does not depend on x. We sketch the idea:
                                      hit h
                               P`No
can write p0,z (no hit h on [0, `], `, u) as p0,z (`, u) − p0,z (hit h on [0, `], `, u) which is just e`∂ (z, u) −
R`               (`−s)∂ 2 (B(τ ), u). Therefore the right hand side of (4.1) goes to the right hand side of
 0 pz (τ ∈ ds)e
(4.2) as `1 → ∞ and `2 → ∞.
   In (3.26) we defined the extended version of the Brownian scattering transform, which in view of
(4.2) can be written
     hypo(h)                    2                hypo(hx,− ) ∗
  Kt,ext       = −e(xj −xi )∂ 1xi <xj + (St,x−xi              ) St,−x+xj
                                                                          hypo(hx,+ )        hypo(hx,− ) ∗ hypo(hx,+ )
                                                      + (St,x−xi )∗ St,−x+xj − (St,x−xi                 ) St,−x+xj .      (4.5)

   For fixed t, and after conjugating by
                          ϑf (xi , u) = ϑi (u)f (xi , u)           with         ϑi (u) = (1 + u2 )2i                      (4.6)
and cutting off by χa (see (2.4)), the Brownian scattering transform is continuous on UC:
   21Thm. 4.1 also asks for the kernel to be conjugated by ϑ, but as can be seen from the arguments in Appx. A, this is not
necessary for the 
… [2775 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:28:31</summary>

````text
<current_time_reminder>It is 2026-12-13 17:28:31 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:28:48</summary>

**Refining local extension**

**Deriving compact Z integral**

</details>

*Tool call — 2026-12-13 17:29:01*

````text
exec
await eval(load('k'))(`p=refs/2412.13032.txt;sed -n '139,164p;540,579p' $p;grep -n 'Lemma 10.2\\|Proposition 10.\\|Theorem 2.3\\|Lemma 10.\\|Lemma 9.' refs/1812.00309.txt |head -27`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

If we replace TASEP by a general ASEP in (3) then the triangle inequality (4) is still valid. However,
the metric dΠ is no longer a geodesic space, and the variational formula (5) (which is closely related
to the geodesic property) no longer holds.
Just as TASEP and other growth models converge to the KPZ fixed point, random metrics also
have a KPZ scaling limit. Indeed, if we define

                   dϵΠ (x, s; y, t) = ϵ1/2 dΠ (2ϵ−1 x, 2ϵ−3/2 s; 2ϵ−1 y, 2ϵ−3/2 t) + ϵ−1 (t − s)

then dϵΠ converges as ϵ → 0 to the random function L ∶ R4↑ → R, R4↑ ∶= {(x, s; y, t) ∈ R4 ∶ s < t}
known as the directed landscape, constructed in [DOV22] two years after the construction of


                                                        3
the KPZ fixed point and with a completely different method. For the basic coupling of TASEP
and ASEP, directed landscape convergence was recently proven by Aggarwal, Corwin, and Hegde
[ACH24b]. Since [DOV22], convergence to the directed landscape has also been shown for classical
last passage percolation models [DOV22, DV21b], the KPZ equation [Wu23], and the stochastic
six-vertex model [ACH24b]. The directed landscape is connected to the KPZ fixed point through
a limiting version of (5). For f ∈ UC0 , the process
                                     ht f (x) = sup f (y) + L(y, 0; x, t)                                 (6)
                                               y∈R

is a KPZ fixed point started from f at time 0, and so the directed landscape gives a coupling of
the KPZ fixed point, simultaneously from all times and all initial conditions.


in the Hausdorff metric on closed subsets of R × [−1, 1], where E ∶ R × R̄ → R × [−1, 1] is the map
E(x, s) = (x, e−∣x∣ s/(1 + ∣s∣)), and the dH metric on the right-hand side above is the usual Hausdorff
metric. It is straightforward to check that UC is a compact Polish space. Setting some notations,
we write δx ∈ UC for the narrow wedge at x, i.e., the function with δx (x) = 0 and δx (y) = −∞ for
y ≠ x. For f ∈ UC and K ⊂ R we also write f ∣K ∈ UC for the function equal to f on K, and −∞ on
K c.
In [MQR21], the KPZ fixed point is constructed as a time-homogeneous Markov process on an
appropriate subset of UC, taking a function f and mapping it to ht f ∈ UC, for any t ≥ 0. More
precisely, in [MQR21] the KPZ fixed point is defined by specifying the translation probabilities

                                                P[ht f ≤ g]                                           (14)

for all functions f, −g ∈ UC with at most linear growth at ±∞ through a Fredholm determinant
formula. This characterizes the law of ht f for fixed t, f , which then characterizes the law of (ht f )t≥0

                                                    11
through the Markov property. The formula for the transition probabilities (14) is tractable enough
to prove that for any f with at most linear growth at ±∞, the map (x, t) ↦ ht f (x) is Hölder-1/2−
in x
… [4222 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:29:01</summary>

````text
<current_time_reminder>It is 2026-12-13 17:29:01 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:29:11*

````text
exec
await eval(load('k'))(`p=refs/2412.13032.txt;sed -n '578,637p' $p;grep -n 'Proposition 10.5\\|Corollary 10.6\\|Proposition 1.6' refs/1812.00309.txt |head`,1440)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

knowing that for any fixed f, g we have the identity f ◇ Lt+s3 ◇ g = f ◇ Ss ◇ g. Without any extra
                                                                               d
structure, this marginal information would not be enough to see that Lt+s3 = Ss , and the bulk of
the proof of Theorem 1.1 is devoted to proving this. The difference between the assumption of
metric composition and the weaker triangle inequality is easier to overcome.

As already alluded to, we can alternately describe the KPZ fixed point directly in terms of the
directed landscape. Indeed, for f ∈ UC, define h0 f = f , and ht f for t > 0 set ht f ∶= f ◇ L0,t
(i.e. equation (6)). Then (ht f )t≥0 is a time-homogeneous Markov process on UC whose transition
probabilities match the Fredholm determinant formula for (14), at least for initial conditions with
linear growth. Moving forward we consider (6) as defining the law of the KPZ fixed point (ht f )t≥0 ,
which allows us to accommodate f which may blow up faster than linearly at ±∞. Equation (6)
also defines one particular coupling of the KPZ fixed point simultaneously from all different initial
conditions. We refer to this as the landscape coupling.
With definition (6) in mind, Sarkar and Virág [SV21] identified the domain on which the KPZ fixed
point is finite at all times, which is the space UC0 from (2).
Proposition 2.3. (Domain of the KPZ fixed point, [SV21, Proposition 6.1]) Let f ∈ UC. Then
f ∈ UC0 if and only if almost surely, ht f (x) < ∞ all x ∈ R, t > 0. Moreover, if f ∈ UC0 then ht f (x)
is continuous on the set x ∈ R, t > 0 and almost surely, ht f ∈ UC0 for all t > 0.

A close relative of Proposition 2.3 is a dominated convergence theorem for the KPZ fixed point.
Proposition 2.4. (DCT for the KPZ fixed point) Suppose that fn → f ∈ UC and that for some
g ∈ UC0 we have fn ≤ g for all n. Then in the landscape coupling, ht fn (x) → ht f (x) a.s., uniformly
                                                                                       d
on compact subsets of (x, t) ∈ R × (0, ∞). In particular, for fixed t > 0, ht fn → ht f as random
variables in UC.

                                                   12
Proposition 2.4 is almost immediate from the following shape theorem for the directed landscape,
which we will refer to frequently to establish basic tail bounds in the paper.
For this proposition and throughout, we write d(x, s; y, t) = (x − y)2 /(t − s).
Proposition 2.5. (Shape theorem for L, [DOV22, Corollary 10.7]) There exists a random constant
R > 0 satisfying P[R > a] < ce−da for universal constants c, d > 0 and all a > 0, such that for all
                                   3/2


u = (x, t; y, t + s) ∈ R4↑ we have

                                                          2(∥u∥2 + 2)
                      ∣[L + d](u)∣ ≤ Rs1/3 log4/3 (                   ) log2/3 (∥u∥2 + 2).
                                                              s

Proofs of Prop
… [1344 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:29:11</summary>

````text
<current_time_reminder>It is 2026-12-13 17:29:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:29:18*

````text
exec
await eval(load('kwt'))(['"KPZ fixed point" "16.4" variational formula Dauvergne Virag Matetski TASEP Fredholm determinant directed landscape','directed landscape Matetski Quastel Remenik variational formula TASEP Theorem 16.4 hypograph convergence 2026 arxiv'], 'varquote','medium',2400,430)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

The scaling limit of the longest increasing subsequence (https://borowiecki.dev/pdf/2104.08210#page=20)
citeturn184search12 [wordlim: 200] Crawled: 3 weeks ago; the limit of coupled TASEP is given by the variational formula with a common directed landscape.

The corresponding limit theorem for a single TASEP was shown by Matetski, Quastel and Remenik (2021), Theorem 3.13. ... - \(\iota_n h_{n,0}\to h_0\), in the hypograph t
Hydrodynamic large deviations of TASEP (https://arxiv.org/abs/2104.04444)
citeturn184academia13 [wordlim: 200] Published: 5.7 years ago; This problem was studied in Jensen (2000) and Varadhan (2004) and was shown to be related to entropy production in the inviscid Burgers equation. ... Our method relies on the explicit formula of Matetski, Quastel, and Remenik (2016) for the transition probabilities of the TASEP.
Title: Hyd
OWR-2025-26 (https://publications.mfo.de/bitstream/handle/mfo/4339/OWR_2025_26.pdf?isAllowed=y&sequence=1#page=23)
citeturn184search14 [wordlim: 200] Published: 1.1 years ago; Crawled: last month; In the present work [4], we give a characterization of the directed landscape from its KPZ fixed point marginals. For a large range of models, this reduces the problem of proving convergence to the directed landscape to proving co
The scaling limit of the longest increasing subsequence (https://borowiecki.dev/pdf/2104.08210#page=122)
citeturn184search15 [wordlim: 200] Crawled: 3 weeks ago; This directed metric corresponds to a rotated version of the exponential last passage metric in the plane, see Remark 6.5. ... For a general initial condition \(f\in\mathcal H\), the standard variational formula implies that ... In the proofs, it will be convenient
TASEP and generalizations: Method for exact solution (https://arxiv.org/abs/2107.07984)
citeturn184academia16 [wordlim: 200] Published: 5.4 years ago; Authors: Konstantin Matetski, Daniel Remenik
Date: Fri Jul 16 15:57:18 2021

The explicit biorthogonalization method, developed in [arXiv:1701.00018] for continuous time TASEP, is generalized to a broad class of determinantal measures which describe the evolution of several i
Acta Mathematica 2021.227.1.3 (https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/11925-ACTA-2021-0227-0001-a003.pdf#page=14)
citeturn184search17 [wordlim: 200] Published: 5.1 years ago; MATETSKI, J. QUASTEL AND D. REMENIK ... **Theorem 2
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:29:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:29:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:29:24*

````text
exec
await eval(load('kwt'))({find:[{ref_id:'https://arxiv.org/pdf/2104.08210',pattern:'limit of coupled TASEP'},{ref_id:'https://arxiv.org/pdf/2104.08210',pattern:'Theorem 16.4'}]}, 'dv','short',1600,1300)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.5 seconds
Output:

The scaling limit of the longest increasing subsequence (https://arxiv.org/pdf/2104.08210)
citeturn185view0 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 134; Source: find({"ref_id":"https://arxiv.org/pdf/2104.08210","pattern":"limit of coupled TASEP"}); Total lines: 8615
L20@P1: 1.5 Outline of the proof . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13
L890@P18: to the same geodesic, and also establish a Kolmogorov-Smirnov test for longest increasing
L891@P18: subsequences in i.i.d. sampling: the limit is the directed geodesic, rather than a Brownian
L892@P18: bridge. These theorems are all consequences of convergence of geodesics in Poisson last
L893@P18: passage percolation, Theorem 1.8.
L894@P18-19: 191.11 The limit of TASEP
L895@P19: For the classical height function representation, let H be the set of functions h : Z 7→ Z so
L896@P19: that h(0) is even, and |h(i)−h(i−1)| = 1 for all i. Continuous-time TASEP ht, t ∈ [0, ∞) is
L897@P19: a Markov process on H in which each local maximum decreases by 2 independently at rate
L898@P19: 1.
L899@P19: There are several natural couplings of TASEP in which all initial conditions are driven by
L900@P19: a same noise. In each, the evolution can be interpreted as a discrete Hamilton-Jaco
The scaling limit of the longest increasing subsequence (https://arxiv.org/pdf/2104.08210)
citeturn185view1 [wordlim: 200] Crawled: today; Content type: application/pdf; Number of pages: 134; Source: find({"ref_id":"https://arxiv.org/pdf/2104.08210","pattern":"Theorem 16.4"}); Total lines: 8615

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:29:25</summary>

````text
<current_time_reminder>It is 2026-12-13 17:29:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:29:28*

````text
exec
text(load("kwdv").split("\n").filter(t=>t.match(/^L9[0123456]\d@/)).join('\n'))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

L900@P19: a same noise. In each, the evolution can be interpreted as a discrete Hamilton-Jacobi equation
L901@P19: in a noisy environment. Next, we construct the scaling limit of the coupling inherited from
L902@P19: exponential last passage percolation.
L903@P19: Let X be an array of independent, mean 1 exponential random variables indexed by even
L904@P19: lattice points, i.e. x ∈ Z
L905@P19: 2 with x1 + x2 ∈ 2Z. For any initial condition h0, we can define a
L906@P19: TASEP evolution ht started from h0 by letting X(κ, x) be the increment between the first
L907@P19: time that h has a local maximum of value κ at location x (if this ever happens) and the time
L908@P19: when h(x) decreases to κ−2. The evolution of TASEP from any initial condition given X is
L909@P19: deterministic. We show that in the scaling of functions (ιnf)(x) = f(2n
L910@P19: 2/3x)/n1/3
L911@P19: , the limit
L912@P19: of coupled TASEP is given by the variational formula with a common directed landscape.
L913@P19: The corresponding limit theorem for a single TASEP was shown by Matetski, Quastel
L914@P19: and Remenik (2021), Theorem 3.13. We start by stating their theorem, reformulated in our
L915@P19: language based on Nica, Quastel and Remenik (2020) and Dauvergne, Ortmann and Virág
L916@P19: (2022).
L917@P19: Theorem 1.19 (Matetski, Quastel and Remenik (2021)). Let T ⊂ (0, ∞) be finite or countable. Let h0 : R → R ∪ {−∞}, h0 6≡ −∞ be fixed and upper semicontinuous. There is a
L918@P19: coupling of copies Xn of X and a directed landscape L so that on an event of probability 1
L919@P19: for all t ∈ T the following holds.
L920@P19: For any deterministic sequence of functions hn,0 ∈ H the TASEP evolution hn,t satisfies
L921@P19: ιn(hn,2nt + nt)(y) → sup
L922@P19: x∈R
L923@P19: [h0(x) + L(x, 0; y, t)] (1.18)
L924@P19: uniformly on compact subsets of y ∈ R as long as
L925@P19: • ιnhn,0 → h0, in the hypograph topology (see Section 7).
L926@P19: • there exists s, a ∈ R such that for all n large enough, ιnhn,0(x) < a + s|x| for all x.
L927@P19: While this theorem is about the Markov process of height functions, our strengthening
L928@P19: is about the driving noise of the discrete Hamilton-Jacobi equation.
L929@P19-20: 20Theorem 1.20 (Scaling limit of coupled TASEP). In the setting of Theorem 1.19, there
L930@P20: is a coupling of Xn,L such that almost surely, (1.18) holds simultaneously for all hn,0, h0
L931@P20: satisfying the bullet points.
L932@P20: In the discrete setting TASEP is the evolution of the boundary of a growing disk in
L933@P20: exponential last passage percolation. In the scaling limit, disk boundaries become straight
L934@P20: lines, and the shapes of disks become second order effects, captured in the optimization
L935@P20: problem (1.18). This phenomenon of interfaces is explored in Section 15. In Section 16, we
L936@P20: use this interface machinery to translate convergence results about exponential last passage
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:29:28</summary>

````text
<current_time_reminder>It is 2026-12-13 17:29:28 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:30:19*

````text
exec
await eval(load("kf"))('src/06.tex',String.raw`\section{Recovering the transition law}\label{sec:fredholm}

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
The left extension has the same bound with~$a_1$ in the last term. Summation gives~\eqref{eq:complex}. On compact subsets of the two half-planes the extra factors are bounded by~$C\exp(Cq)$ and~$a_1,a_2$ are bounded below by a positive constant, so the sum remains locally bounded.

Approximate~$h$ by increasing finite subsets of its graph as after~\eqref{eq:tilt}. These analytic functions form a normal family. All subsequential limits agree for real positive parameters by~\eqref{eq:transform}, hence everywhere by the identity theorem applied in each variable. This gives the extension, the bound and local uniform convergence. In particular the extension is measurable for the profiles used below, which can be approximated on fixed countable grids or are supported on a fixed finite set.
\end{proof}

\subsection{The fixed point formula}

Fix spatial points~$\xi_1<\cdots<\xi_m$ and thresholds~$b_1,\ldots,b_m\in\R$. Let~$\Phi_r(h)$ be the probability that the KPZ fixed point from~$h$ at time~$r>0$ is at most~$b_i$ at every~$\xi_i$. We use the representation of this process by an independent directed landscape~$\LL$,
\begin{equation}\label{eq:DL}
 \mathfrak h_r(h)(y)=\sup_x\{h(x)+\LL(x,0;y,r)\}\,,
\end{equation}
in the normalization of~\cite[Theorem~1.19]{DV} and~\cite[(6)]{DZ}.

Let~$p_s(v,w)$ be the heat kernel of variance~$2s$. On the disjoint union~$E_b$ of the half-lines~$\{i\}\times(b_i,\infty)$, with Lebesgue measure on each, set
\begin{align}
 A_r^h(i,v;j,w)
 &=\int_{\mathcal C}\int_{\mathcal C}
   \exp\left(\tfrac r3(\lambda^3+\mu^3)-\xi_i\lambda^2+\xi_j\mu^2
                         -v\lambda-w\mu\right)
     Z_{\lambda,\mu}(h)\,\frac{\diff\lambda\,\diff\mu}{(2\pi\ie)^2}\,,\label{eq:scatter}\\
 Q_r^h(i,v;j,w)&= A_r^h(i,v;j,w)-\one_{\{i<j\}}p_{\xi_j-\xi_i}(v,w)\,,\label{eq:Q}
\end{align}
where the heat term is zero when~$i\ge j$.

\begin{lemma}\label{lem:formula}
For a parabolically bounded above~$h$,
\begin{equation}\label{eq:Fred}
 \Phi_r(h)=\sum_{k\ge0}\frac{(-1)^k}{k!}\int_{E_b^k}
      \det[Q_r^h(z_i,z_j)]_{i,j=1}^k\,\diff z_1\cdots\diff z_k\,.
\end{equation}
The series is absolutely convergent uniformly for~$h$ below a fixed upper parabola and~$r$ in a compact subinterval of~$(0,\infty)$.
\end{lemma}

\begin{proof}
First let~$h$ consist of finitely many heights in~$[-R,R]$. We check~\eqref{eq:scatter} from~\cite[(3.10), (3.11), (4.5), (4.7)]{MQR}. In that formula the free Airy operator has kernel
\begin{equation*}
 S_{r,x}(z,v)=\int_{\mathcal C}
    \exp\big(r\lambda^3/3+x\lambda^2+(z-v)\lambda\big)
        \,\frac{\diff\lambda}{2\pi\ie}\,.
\end{equation*}
Deformation from the usual Airy rays is justified by cubic decay between the limiting angles~$\pi/4$ and~$\pi/3$ and their negatives. The hitting version replaces~$(x,z)$ by~$(x-\sigma,X(\sigma))$ and averages on a finite first hit from~$z$.

In~\cite[(4.5)]{MQR} split at zero. The three terms following the negative heat term count a left hit, a right hit, and subtract a hit on both sides. Insert the contours at the common height~$z$. The left parameter is~$\lambda$ and the right parameter is~$\mu$. On a side with first hit~$\sigma$ the factor~$\exp(\lambda X(\sigma)-\lambda^2\sigma)$ is the conditional expectation of~$\exp(\lambda X(R)-R\lambda^2)$ run out along that side. The un
… [1576 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:30:19</summary>

````text
<current_time_reminder>It is 2026-12-13 17:30:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:30:42*

````text
exec
await eval(load("kf"))('src/06.tex',String.raw`
\subsection{Stopping and inversion}

\begin{proof}[Proof of Theorem~\ref{th:identify}]
Fix~$T,\eta>0$. By~\eqref{eq:output} there is~$b>0$ such that~$h_t(y)+by^2$ is bounded above almost surely over~$0\le t\le T$ and~$y\in\R$. For~$D$ larger than the corresponding bound for~$f$ let
\begin{equation*}
 \sigma=T\wedge\inf\{t>0\ \colon\ h_t(y)+by^2>D\text{ for some }y\}\,.
\end{equation*}
This is a stopping time by continuity at positive times and right continuity of the filtration. The strict test can be made at rational space and time points to detect~$\{\sigma<s\}$ for~$s\le T$. At~$\sigma$ the profile lies below~$D-by^2$, also if~$\sigma=0$.

Write~$R=T+\eta$ and~$\Lambda=\sum_i(\lambda_i^3+\mu_i^3)/3$ for any two lists of the same length. Optional sampling in Proposition~\ref{prop:minors} gives
\begin{equation}\label{eq:stop}
 \E\left[\exp((R-\sigma)\Lambda)
    \det[Z_{\lambda_i,\mu_j}(h_\sigma)]\right]
   =\exp(R\Lambda)\det[Z_{\lambda_i,\mu_j}(f)]\,.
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
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:30:43</summary>

````text
<current_time_reminder>It is 2026-12-13 17:30:43 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:30:47 UTC

I now have a complete candidate argument for the continuum criterion. It recovers the [Matetski–Quastel–Remenik transition formula](https://arxiv.org/abs/1701.00018) by stopping the height process under a fixed parabola and removing the stop after summing the determinant. I’ll turn to the lattice side, especially whether the Brownian normalization stays fixed as the observation scale changes.

*Tool call — 2026-12-13 17:30:49*

````text
exec
await eval(load('k'))(`wc -clw src/*.tex; grep '^\\\\newlabel{[bg]:\\(pres\\|ordinary\\|strip\\|shape\\|compact\\|dual\\)' ../book/freeze/v3/planar.aux; grep -nE '\\\\label\\{c:stat|F_\\{N,p\\}\\(|\\\\psi\\(q\\)' ../../planar.tex |head -15`,1200)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

  102   179  3859 src/00.tex
   76   546  5331 src/02.tex
  144  1524 13355 src/03.tex
  111  1009  9372 src/04.tex
  119   947  9138 src/05.tex
  123  1266 11051 src/06.tex
  675  5471 52106 total
\newlabel{b:pres}{{2.2}{6}{Passage times and crossings}{equation.25}{}}
\newlabel{b:ordinary}{{2.1}{6}{}{proposition.26}{}}
\newlabel{b:strips}{{2.3}{7}{Strips}{subsection.33}{}}
\newlabel{g:shape}{{19.1}{57}{Uniform comparison with the norm}{equation.349}{}}
\newlabel{g:strip}{{19.1}{58}{}{proposition.354}{}}
\newlabel{g:compact}{{19.9}{59}{Uniform comparison with the norm}{equation.359}{}}
\newlabel{g:dual}{{19.11}{59}{Uniformity in the remaining length}{equation.362}{}}
359:\begin{theorem}\label{c:stat}
2580:The derivative follows by testing at neighboring minimizers. Let~$t=t_p$. Consider minimizing paths from zero for~$F_{N,p}(0)$ in the strip, or geodesics to~$(N,\nearest{Nt})$ in the strip or the full plane. In the fixed endpoint strip problem take~$N\ge2$.
2593: \PP\big(|F_{N,p}(0)-N\psi(p)|>B Q_N\big)\le C\exp(-c B^\omega)\,.
2640: \PP\big(|F_{N,p}(x)-F_{N,p}(y)|>v\sqrt{|x-y|}\big)
2646: \frac{|F_{N,p}(x)-F_{N,p}(y)|}{|x-y|^\alpha}
2654: \PP\big(|F_{N,p}(w)-F_{N,p}(0)|>C(w+v)\big)\le C\exp(-c v)
2660: |F_{N,p}(w)-F_{N,p}(0)|\le C v^C Q_s\le C' v^C \sqrt w
3181:For~\eqref{h:join} cut a minimizing ordinary path in the ball of radius~$CN$ given by Proposition~\ref{g:root} and its proof. Subtract~$\psi(q)z_1+q z_2$. Testing the rounded endpoint of slope~$t_q$ gives total cost at most~$C N^{3/4}$ after subtraction by Proposition~\ref{b:ordinary} and Lemma~\ref{g:strip}. Repeat the argument over polynomially many starts. On exceptions use~\eqref{h:layer} and its moment bounds. Finally~$m L^{1/64}\le C n^{1/20+\zeta_*+19/1280}$.
3292: |m_s(q)-s \psi(q)|\le C Q_s(t_q)\,.
3318: &=n\psi(q)+O\big(\sqrt{n/(M L)}\,Q\big)
4625:       = f_J(y_0)+A'(\pi)+N(\psi(q)-\psi(p))\,.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:30:49</summary>

````text
<current_time_reminder>It is 2026-12-13 17:30:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:30:54*

````text
exec
await eval(load('k'))(`p=../../planar.tex; sed -n '303,375p' $p; cat ../book/run.sh | head -65; grep -nE '\\\\(ref|eqref|cite)' src/02.tex |head -15`,2040)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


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

\subsection{Product inequalities}\label{b:product}

We use positive association for monotone events of the same kind and the van den Berg--Kesten inequality~\cite{BK}. In particular the probability of realizing upper cost bounds on edge-disjoint walks is at most the product of the individual probabilities, for deterministic classes of walks and bounds. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.

\subsection{Strips}\label{b:strips}

Delete the vertical edges on both faces of~$0\le x_1\le N$, $N\ge2$ an integer, and write~$d$ for the resulting strip distance. Set
\begin{equation}\label{b:D}
 s_i=(0,i)\,,\qquad z_j=(N,j)\,,\qquad D_N(i,j)=d(s_i,z_j)\,.
\end{equation}
Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.

Near the diagonal the tilt along the face of an ordinary strip may be too large for the estimates of Section~\ref{contacts}. We also use oblique strips~$0\le l\le N$ with~$(l,j)=(x_1+\ep
… [4665 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:30:54</summary>

````text
<current_time_reminder>It is 2026-12-13 17:30:54 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:31:10</summary>

**Checking estimate credibility**

**Refining strip cost bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:31:23</summary>

**Checking tube-path construction**

**Establishing tightness bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:31:40</summary>

**Bounding chord-slope error**

**Handling root-distance cases**

</details>

*Tool call — 2026-12-13 17:31:43*

````text
exec
await eval(load("k"))(`p=../../planar.tex; sed -n '3249,3279p' $p;grep -n 'c:apriori' ../book/freeze/v3/planar.aux; du -h ../book/freeze/v3/planar.tex`,930)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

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
Let~$B=B_q$ or~$B=\sigma\Bw$ for~$0\le\sigma\le C_*$, or more generally let~$B(0)=0$ and assume the tail bound in~\eqref{g:holder} with fixed constants. Write~$V(Y)=\mathcal K(Y)-xY+B(Y)$ and~$V_R=\min_{\mathcal G_W\cap[-R,R]} V$. Uniformly for~$|x|\le2$, large~$n$, $1\le R<\infty$ and~$1\le r<\infty$,
\begin{align}
 \|\mathcal K(0)\|_{L^r}+\|V_R\|_{L^r}&\le C_r\,,\label{j:bound}\\
 \|V_R-V_\infty\|_{L^r}
 +\PP\big(\text{some minimizer lies outside }[-R,R]\big)
 &\le C_r \exp(-c_r R^\omega)\,.\label{j:out}
\end{align}
\end{lemma}

\begin{proof}
102:\newlabel{c:apriori}{{3.9}{10}{Offers and contacts}{equation.54}{}}
444K	../book/freeze/v3/planar.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:31:43</summary>

````text
<current_time_reminder>It is 2026-12-13 17:31:43 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:31:59</summary>

**Deriving Brownian invariance**

**Checking uniform Brownian limits**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:32:09</summary>

**Checking scaling constants**

</details>

#### Astra — 2026-12-13 17:32:11 UTC

The scale comparison works by coupling two long strips whose endpoints differ by less than one layer. The extra cost is of order \(n^{19/60}\), up to logarithms, which is smaller than \(n^{1/3}\). This gives a candidate limiting Brownian variance for each direction, so the proposed normalization doesn’t depend on a subsequence.

*Tool call — 2026-12-13 17:33:06*

````text
exec
await eval(load('kf'))('src/07.tex',String.raw`\section{The lattice estimates and the choice of units}\label{sec:inputs}

We turn to Theorem~\ref{th:lattice}. All lattice inputs are stated below so that the implication can be read independently of their proposed proofs in~\cite{P}. The letter~$\theta$ denotes a slope, not a time. In the first coordinate direction the transverse coordinate, tilt and supporting functional are
\begin{equation}\label{eq:linear}
 P_\theta(z)=z_2-\theta z_1\,,\qquad p=g'(\theta)\,,\qquad
 \ell_\theta(z)=g(\theta)z_1+p P_\theta(z)\,.
\end{equation}
For~$q$ near such a~$p$ write
\begin{equation}\label{eq:dualshape}
 \psi(q)=\min_u\{g(u)-qu\}\,,\qquad g'(\theta_q)=q\,.
\end{equation}
All slope bounds below are uniform on the indicated chart. For the geometric estimates one can enlarge the chart to any fixed bounded interval as in~\cite[\S18]{P}. A variable has a uniform stretched exponential tail if the probability of exceeding~$v\ge1$ is at most~$C\exp(-c v^\omega)$ with fixed positive constants.

\subsection{Inputs from planar first-passage percolation}\label{sec:precise}

For lattice sites~$u,v$ with~$l=v_1-u_1\ge2$, let~$D(u,v)$ be the minimum cost within the strip between their columns, omitting vertical edges on both faces. Consecutive strips use disjoint edges. Write~$D_N(i,j)=D((0,i),(N,j))$ and
\begin{equation}\label{eq:flat}
 F_{N,q}(i)=\min_{j\in\Z}\{D_N(i,j)-q(j-i)\}\,,
\end{equation}
with linear interpolation in~$i$. For a unit strip only the horizontal edges are available. The process at integer starts is stationary. We use attainment of the minima as in~\cite[\S\S2--3]{P}. All path bounds below hold for all minimizing paths, with no choice among ties needed.

\paragraph{Shape and point estimates \cite[Theorem~A, (23.16)--(23.17)]{P}.}
The function~$g$ is~$C^2$ with~$0<c\le g''\le C$ on bounded intervals. The variable
\begin{equation*}
 |z|^{-1/3}|T(0,z)-\mathfrak g(z)|\qquad (z\in\Z^2\setminus\{0\})
\end{equation*}
has a uniform stretched exponential tail. Here~$\mathfrak g$ is the homogeneous time constant. In particular the scales~$Q_s,W_s$ of~\cite{P} satisfy~$Q_s\asymp s^{1/3}$ and~$W_s\asymp s^{2/3}$.

\paragraph{Costs in a window \cite[Proposition~18.4, Lemmas~19.1--19.2]{P}.}
For~$m\ge1$ take a rectangle of dimensions~$m,m^{2/3}$ in coordinates~$(z_1,P_\theta(z))$. Outside probability~$C\exp(-c v)$, $v\ge1$, every walk~$\pi$ starting there with displacement~$z$ satisfies
\begin{equation}\label{eq:walk}
 \ell_\theta(z)-T(\pi)
 \le C\big(v+(z_1)_+/m\big)m^{1/3}
              -c|P_\theta(z)|/m^{1/3}\,.
\end{equation}
The same holds if the final site is prescribed to lie in the rectangle. This is~\cite[(18.9)]{P} with one favorable term dropped.

For bounded chord slopes, $D(u,v)-T(u,v)$ has a uniform stretched exponential tail. In any time interval of length~$8s$, $s\ge2$, take a reference line of slope~$\theta$ and let~$Y$ be vertical distance from this line. With a single~$Z\ge1$ of uniform stretched exponential tail, all pairs in the interval with~$s\le l\le4s$, $w=P_\theta(v-u)$ and~$|w|\le u_* l$ satisfy
\begin{equation}\label{eq:window}
 |T(u,v)-\ell_\theta(v-u)|+|D(u,v)-\ell_\theta(v-u)|
 \le C\frac{w^2}{s}+C s^{1/3}
      \left(Z+\log\left(2+\frac{Y(u)+Y(v)}{s^{2/3}}\right)\right)^C
\end{equation}
for a fixed~$u_*>0$. This follows from~\cite[(19.7)--(19.8)]{P} by the bound on~$g''$.

\paragraph{Paths and profiles \cite[Proposition~19.3, Theorem~19.4]{P}.}
For a geodesic starting from zero with chord of slope~$\theta$ and horizontal length~$N$, all visits to column~$s$, $1\le s\le N$, have~$|P_\theta|\le Z s^{2/3}$ with~$Z$ of uniform stretched exponential tail for each~$s$. The same holds for a minimizer in~\eqref{eq:flat} from zero with~$\theta=\theta_q$. Moreover the variables
\begin{equation}\label{eq:profile}
 \frac{|F_{N,q}(0)-N\psi(q)|}{N^{1/3}}\,,\qquad
 \frac{|F_{N,q}(i)-F_{N,q}(j)|}{\sqrt{|i-j|}}\quad(i\ne j)
\end{equation}
have uniform stretched exponential tails.

\paragraph{Brownian comparison \cite[Theorem~22.1, Lemma~22.2, Propositions~22.4 and~23.3]{P}.}
For an integer~$n=k^{20}$ set
\begin{equation}\label{eq:lengths}
 L=k^{19}\,,\qquad M=\lceil n^{1+\zeta}/L\rceil\,,\qquad
 N=mL\,,\quad M\le m<2M
\end{equation}
with a fixed~$0<\zeta<1/100$. There exist~$a_0,\beta,c_0>0$ and numbers~$c\le\sigma_n(\theta)\le C$ for~$|\theta|\le1$, common to \emph{all} these lengths and~$|q-p|\le c_0 n^{-1/3}$, with the following property. For every fixed~$j,R$, arbitrary real prices~$u_i$ and integer sites~$y_1<\cdots<y_j$ in~$[-R n^{2/3},R n^{2/3}]$ with gaps at least~$n^{2/3-a_0}$,
\begin{multline}\label{eq:Brownian}
 \left|\E\left[\min_i\{u_i+F_{N,q}(y_i)-F_{N,q}(0)\}\right]
     -\E\left[\min_i\{u_i+\sigma_n(\theta) W(y_i)\}\right]\right|\\
 \le C_{j,R} n^{1/3-\beta}\,,
\end{multline}
where~$W$ is standard two-sided Brownian motion of variance parameter \emph{one}. This is the ordinary strip assertion of~\cite[(22.15)]{P} with~$\sigma_n=\sqrt{2\Gamma_{n,\theta}}$, decreasing~$a_0,c_0$ if necessary.

Finally require the crossing in~\eqref{eq:flat} to be a concatenation of crossings of the successive length~$L$ strips. By~\cite[(22.13)]{P} the increase in the minimum has expectation at most~$C n^{1/12}$ at each deterministic start. The same bound holds on imposing just one of these cuts, by inclusion of the sets of paths.

\subsection{A single variance for each direction}\label{sec:units}

\begin{lemma}\label{lem:sigma}
The functions~$\sigma_n$ converge uniformly along twentieth powers to a positive continuous function~$\sigma$ on~$[-1,1]$.
\end{lemma}

\begin{proof}
For~$w\asymp n^{2/3}$ an integer, take two zero prices at~$0,w$ in~\eqref{eq:Brownian}. Stationarity centers the increment. Using~$\E[\min(0,X)]=-\E[|X|]/2$ for a centered~$X$, we get
\begin{equation}\label{eq:sigma}
 \sqrt{\frac{\pi}{2w}}\,
 \E[|F_{N,p}(w)-F_{N,p}(0)|]
        =\sigma_n(\theta)+O(n^{-\beta})\,.
\end{equation}

Take two twentieth powers~$n\le n'\le 6n/5
… [2781 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:33:06</summary>

````text
<current_time_reminder>It is 2026-12-13 17:33:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:33:17*

````text
exec
await eval(load('kf'))('src/07.tex',String.raw`
\begin{corollary}\label{cor:BM}
Now let~$n$ be an arbitrary integer tending to infinity. In~\eqref{eq:lengths} and~\eqref{eq:Brownian} use the nearest twentieth power~$\widehat n$ to~$n$. Allow~$\theta=\theta_n\in[-1,1]$ to vary. Write~$a=a_\theta$, $b=b_\theta$. For any admissible~$N,q$ and integer origin~$j_0$,
\begin{equation}\label{eq:functional}
 \frac{F_{N,q}(j_0+a n^{2/3}x)-F_{N,q}(j_0)}{b n^{1/3}}
       \ \Longrightarrow\ B(x)
\end{equation}
in the topology of local uniform convergence. The conclusion also holds for an independent random choice of~$N$ in the admissible range.
\end{corollary}

\begin{proof}
Translate to~$j_0=0$. Tightness and uniform integrability on compact sets follow from the increment bound~\eqref{eq:profile} and Kolmogorov's criterion. For finitely many distinct nonzero arguments round the sites to integers and include the origin. Their gaps satisfy~\eqref{eq:Brownian} since~$\widehat n/n\to1$. After division by~$b n^{1/3}$, Brownian scaling, Lemma~\ref{lem:sigma} and~\eqref{eq:normalize} identify for each limiting vector~$V$ the expectations
\begin{equation*}
 \E\big[\min\{u,V_1-c_1,\ldots,V_j-c_j\}\big]
\end{equation*}
with those for the Brownian vector, for arbitrary~$u,c_i$. Their right derivative at~$u=0$ is~$\PP(V_i>c_i\text{ for all }i)$. These probabilities determine the law. All bounds are uniform over admissible lengths.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:33:18</summary>

````text
<current_time_reminder>It is 2026-12-13 17:33:18 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:33:22 UTC

The lattice comparison now gives convergence of the whole tilted boundary profile to Brownian motion. The key is that the earlier estimate allows arbitrary prices at several sites. Differentiating the expected minimum with respect to one price recovers their joint probabilities. I’ll next check tightness and independence for the full four-variable passage field.

*Tool call — 2026-12-13 17:34:12*

````text
exec
await eval(load("kf"))('src/08.tex',String.raw`\section{Compactness and spatial localization}\label{sec:compact}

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
 C_p(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)
\end{equation}
with the power of~$1+R$ independent of~$p$. Start with distinct lattice sites~$u,u'$ and common destination~$v$. Set
\begin{equation*}
 l=\max\{2,|u_1-u'_1|,\lceil |P_\theta(u-u')|^{3/2}\rceil\}\,.
\end{equation*}
If the horizontal distance to~$v$ from the earlier site is at most~$4l$, then~$l\ge\delta n/4$ and the point estimate suffices. Otherwise take a column~$3l$ beyond the earlier site. The distances to it from the two starts are between~$2l$ and~$3l$.

Cut a geodesic from each start to~$v$ at its first hit of this column. The chord slopes differ from~$\theta$ by at most~$C R n^{-1/3}$. Applying the path bound in Section~\ref{sec:precise} at the actual chord slopes, the two hits have transverse displacement from \emph{either} start at most
\begin{equation}\label{eq:hit}
 C(R+z)l^{2/3}
\end{equation}
outside probability~$C\exp(-c z^\omega)$ for~$z\ge1$. Here we used~$l\le C_T n$ and~$|P_\theta(u-u')|\le l^{2/3}$.

Join the other start to each hit and then follow the old suffix. The support terms add exactly. It remains to bound four costs from the starts to the hits after subtraction of their supports. If~\eqref{eq:hit} is at most~$u_* l$, apply~\eqref{eq:window} at scale~$l$ with the reference line through the earlier start. The errors are bounded by~$C(1+R+z)^C l^{1/3}$ with stretched exponential error probability in~$z$. Otherwise~$l\le C(R+z)^3$. There are at most~$C(1+R+z)^3$ possible hit sites, and prescribed coordinate paths have at most this many edges. The exponential moment of the weights and a union bound give the same assertion, using nonnegativity for the lower bound. Thus the change in normalized reward has~$L^p$ norm bounded by~$C_p(1+R)^C(l/n)^{1/3}$, which gives~\eqref{eq:move}.

For interpolation, on a fixed column use the spatial estimate at grid distances and linearity within a mesh interval. At two different grid times the neighboring transverse sites used for a common~$x$ differ in scaled transverse coordinates by~$O(n^{-2/3})$. Its square root is absorbed by the cube root of the time difference. Linear interpolation in the times now gives~\eqref{eq:move} for arbitrary points. Central reflection and reversal give the same estimate at the other end.

Kolmogorov's criterion on four-dimensional boxes away from equal times, with~$p$ sufficiently large, gives tightness. For instance we can use exponent~$1/6$ by taking~$p>24$. On unit transverse intervals the moment bounds for this H\"older norm grow at most polynomially in their distance from zero, by the same criterion applied on boxes of bounded size. Passing to the limit and summing Markov bounds with a sufficiently high polynomial weight proves~\eqref{eq:regular}.
\end{proof}

\subsection{A parabolic upper bound}

Take a subsequential limit~$K$. It is stationary in space and time, since simultaneous translations of the endpoints by lattice vectors preserve the laws, and such translations in scaled coordinates approximate any fixed translation. The strip replacement gives independence on time intervals with disjoint interiors. More explicitly, for any finite list of times round each time to one common column in all the pairs using it. The strip costs belonging to disjoint intervals then use disjoint edges, even at shared faces. Tightness permits these roundings. Independence for whole restrictions follows from countably many evaluations.

\begin{lemma}\label{lem:parabola}
Every such limit satisfies~\eqref{eq:high},~\eqref{eq:low} and~\eqref{eq:composition}.
\end{lemma}

\begin{proof}
Fix a scaled duration~$t>0$. Consider all lattice walks starting with time in a fixed interval of length~$t$ and transverse coordinate in an interval~$I$ of length~$t^{2/3}$, with forward time displacement at most~$t$. For each positive integer~$k\le tn/2$ apply~\eqref{eq:walk} at~$m=\lfloor tn/k\rfloor$ with~$v=k$. Covering the starts takes at most~$C k^{5/3}$ rectangles. With failure probability at most~$C\exp(-c k)$,
\begin{equation}\label{eq:linearwalk}
 \frac{\ell_\theta(z)-T(\pi)}{b n^{1/3}}
 \le t^{1/3}\left(C k^{2/3}-c k^{1/3}\frac{|x-y|}{t^{2/3}}\right)
\end{equation}
for every such walk with transverse endpoints~$x,y$ and displacement~$z$. The same holds for walks ending in the prescribed window. Bounded enlargements of the windows or the upper duration change only constants.

Pass first to the limit for a finite set of values of~$k$ and on compact sets o
… [2147 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:34:12</summary>

````text
<current_time_reminder>It is 2026-12-13 17:34:12 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:34:29*

````text
exec
await eval(load("kf"))('src/08.tex',String.raw`
\subsection{Restriction to independent edge sets}

\begin{lemma}\label{lem:tube}
Every limit satisfies the local dependence hypothesis~\eqref{eq:local}--\eqref{eq:approx}.
\end{lemma}

\begin{proof}
Fix~$t,\rho$, a finite list as in that hypothesis, and~$r=\rho t^{2/3}$. Round the times to columns~$0,\nearest{tn}$ and the endpoints to the nearest transverse sites on them. Use the strip rewards, now allowing only paths inside~$|x(u)-x|\le A r$ from start~$x$, for a large fixed~$A$. These paths exist for large~$n$ by following the rounded straight segment and making vertical steps on interior columns. Their maximum reward is increasing in the finitely many variables~$-\tau_e$ in the union of the tubes. Label each by the scaled transverse midpoint of its edge. Restriction only decreases the reward.

We show that the restriction has no effect except with probability~$C_p\rho^{-p}$ for all the listed pairs starting in any one interval~$I$ of length~$t^{2/3}$, uniformly in the size of the list. We can take~$n$ sufficiently large depending on~$t,\rho$. For these pairs the unrestricted strip reward is at least~$-C_0 \rho^2 t^{1/3}$ by~\eqref{eq:window}, with the indicated exception probability. Indeed~$|w|\le C\rho(tn)^{2/3}$, the logarithm is~$O(\log(2+\rho))$, and the random factor has a stretched exponential tail.

If a strip path leaves its tube, split it at an outside vertex. Each piece has horizontal displacement between zero and the strip length. Apply~\eqref{eq:linearwalk} from the start to the first piece and with prescribed end to the second, both at~$k=\lceil\rho^3\rceil$. The endpoints on the far face occupy at most~$C(1+\rho)$ intervals of length~$t^{2/3}$. Except with probability~$C(1+\rho)\exp(-c\rho^3)$ the sum of rewards is at most
\begin{equation*}
 (C-c A)\rho^2 t^{1/3}\,,
\end{equation*}
using the displacement of the first piece alone. Take~$A$ large compared with~$C_0$. This excludes every escaping maximizer.

Couple the finite vector of unrestricted strip rewards to the corresponding limiting vector to within~$\eps$ except with probability~$\eps$, possible for large~$n$ by weak convergence. Retain the joint law of the edges and the strip vector by sampling conditionally on that vector. The edge variables remain independent of one another in their marginal law. The one-sided bound on the entire list follows from restriction. The preceding estimate on a single interval gives~\eqref{eq:approx}, with at most a constant enlargement to cover rounded sites.
\end{proof}`,true)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:34:29</summary>

````text
<current_time_reminder>It is 2026-12-13 17:34:29 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:34:33 UTC

The lattice argument now accounts for paths that backtrack. A free geodesic still crosses every intermediate column, which gives exact composition. For independence, I replace the free costs by strip costs with disjoint edge sets and use the earlier comparison to show that the replacement disappears after scaling.

*Tool call — 2026-12-13 17:35:28*

````text
exec
await eval(load("kf"))('src/09.tex',String.raw`\section{Brownian increments and the current}\label{sec:current}

There remains a distinction between the Brownian comparison and the Brownian identities in Theorem~\ref{th:identify}. The comparison describes the differences in the cost of a long crossing as one varies its starting height. We need the effect on this profile of adding a new strip, including the mean change in its absolute height. For the latter we average the length of the long crossing, as in~\cite[\S23]{P}.

\begin{proposition}\label{prop:current}
For any subsequential limit~$K$ and~$t>0$, for all sufficiently small~$|d|$,
\begin{equation}\label{eq:both}
 \K_t^*B_d(\cdot)-\K_t^*B_d(0)\law B_d(\cdot)\,,\qquad
 \E[\K_t^*B_d(0)]=-t d^2/4\,.
\end{equation}
The range of~$d$ is independent of~$t$.
\end{proposition}

\begin{proof}
Use~$\widehat n$ as in Corollary~\ref{cor:BM} in the definitions of~$L,M$. Choose~$r=jL$ nearest to~$nt$ and choose~$N=mL$ uniformly with~$M\le m<2M-j$, independently of the weights. This is possible since~$j/M\to0$. Both~$N$ and~$N+r$ are admissible. Set
\begin{equation}\label{eq:tiltq}
 q=p-\frac{db}{a n^{1/3}}\,,\qquad j_0=\nearest{\theta r}\,.
\end{equation}
The allowed tilt window contains this~$q$ for all large~$n$ if~$|d|$ is small enough, uniformly over the chart.

\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.05cm,y=.88cm,font=\small]
 \fill[window!70] (0,-1.23) rectangle (4,1.63);
 \fill[guide!7] (4,-1.23) rectangle (11,1.63);
 \draw[thin,guide] (0,-1.23) rectangle (11,1.63);
 \draw[guide] (4,-1.23)--(4,1.63);
 \draw[trace] (0,0)--(11,0);
 \draw[pathA] (0,.29)--(.5,.4)--(.78,.32)--(1.11,.61)--(1.45,.49)--(1.94,.76)--(2.42,.52)--(2.89,.59)--(3.55,.97)--(4,.87);
 \draw[pathB] (4,.87)--(4.53,.61)--(5.03,.86)--(5.68,.37)--(6.31,.45)--(6.7,.91)--(7.16,.83)--(7.58,.95)--(8.02,.62)--(8.66,.47)--(9.25,.84)--(9.69,.55)--(10.27,1.01)--(11,.95);
 \node[markpoint] at (0,.29){};
 \node[markpoint] at (4,.87){};
 \node[markpoint] at (4,0){};
 \node[markpoint] at (11,.95){};
 \node[left] at (0,.29){$i$};
 \node[above] at (4,.95){$k$};
 \node[below right] at (4,0){$j_0$};
 \node[right] at (11,.95){free};
 \node[lowerline] at (2,-.69){$D_r(i,k)-q(k-i)$};
 \node[upperline] at (7.5,-.69){$F_{N,q}(k)$};
 \draw[decorate,decoration={brace,amplitude=4pt}] (0,1.8)--(4,1.8) node[midway,above=5pt]{$r\sim nt$};
 \draw[decorate,decoration={brace,amplitude=4pt}] (4,1.8)--(11,1.8) node[midway,above=5pt]{$N\asymp n^{1+\zeta}$};
\end{tikzpicture}
\caption{A single imposed cut in coordinates relative to the line of slope~$\theta$. The right strip supplies the Brownian profile. Subtracting its value at~$j_0$ leaves the full increment of the mean available for computing the current.}\label{fig:join}
\end{figure}

\step{One cut}
Use an independent continuation after the length~$r$ strip. In the combined environment put
\begin{equation}\label{eq:join}
 G(i)=\min_{k\in\Z}\{D_r(i,k)-q(k-i)+F_{N,q}(k)\}\,.
\end{equation}
Here~$F_{N,q}$ uses the continuation. By the last input in Section~\ref{sec:precise},
\begin{equation}\label{eq:cut}
 0\le G(i)-F_{N+r,q}(i)\,,\qquad
 \E[G(i)-F_{N+r,q}(i)]\le C n^{1/12}\,.
\end{equation}
The ordinary profile on the right uses the whole strip. The inequalities follow by inserting first one cut and then all the cuts into the same environment.

Put~$x_i=i/(a n^{2/3})$, $y_k=(k-\theta r)/(a n^{2/3})$, and let~$X_n$ be the interpolation of
\begin{equation*}
 X_n(y_k)=\frac{F_{N,q}(k)-F_{N,q}(j_0)}{b n^{1/3}}\,.
\end{equation*}
By Corollary~\ref{cor:BM}, $X_n\Rightarrow B$ independently of the first strip. The anchor~$y_{j_0}$ tends to zero. On substituting~\eqref{eq:linear} and~\eqref{eq:tiltq} into~\eqref{eq:join} we obtain the exact identity
\begin{align}
 V_n(x_i)&=\frac{G(i)-F_{N,q}(j_0)-r(g(\theta)-q\theta)}{b n^{1/3}}\nonumber\\
 &=\min_k\{X_n(y_k)+d(y_k-x_i)
          -\widehat K^{(n)}(x_i,0;y_k,r/n)\}\,.\label{eq:scaledjoin}
\end{align}
The linear term has positive sign because~$p-q=db/(a n^{1/3})$.

\step{Passage to the limit}
For any finite list of starts~$x_i\to x$, the corresponding values in~\eqref{eq:scaledjoin} converge jointly in law, and in first moments, to
\begin{equation}\label{eq:V}
 V(x)=\inf_y\{B(y)+d(y-x)-K_t(x,y)\}
            =\K_t^*B_d(x)-dx\,.
\end{equation}
On compact windows this follows from the joint convergence, including the strip replacement. Here are bounds justifying the unrestricted minimum. For fixed~$t$ take~$m$ in~\eqref{eq:walk} near~$nt/k_0$ for a sufficiently large constant~$k_0=k_0(t,d)$. Applied at each of the finitely many starts, with variable tail parameter, this gives
\begin{equation*}
 \widehat K^{(n)}(x_i,0;y_k,r/n)
     \le Z-(|d|+2)|y_k-x_i|
\end{equation*}
for all~$k$, with~$Z$ bounded in every~$L^p$ uniformly for large~$n$. Indeed the coefficient of~$|y_k-x_i|$ in the loss is at least~$c(k_0/t)^{1/3}$. By~\eqref{eq:profile}, $|X_n(y)|\le Z'(1+|y|)^{3/4}$ with~$Z'$ also bounded in every~$L^p$. To see this, on~$[l,l+1]$ use the increment bound from the anchor for the value at~$l$, and Kolmogorov's criterion on the unit interval. The resulting~$L^p$ bound for the supremum is~$C_p(1+|l|)^{1/2}$, so one can sum the weighted~$p$th moments for~$p>4$. The objective in~\eqref{eq:scaledjoin} is therefore at least~$|y_k|-C(1+Z+(Z')^4)$ for bounded starts. Testing~$k=j_0$ gives an upper bound with all moments by~\eqref{eq:window}. These estimates prove tightness of the minimizing locations and uniform integrability.

Subtract~$V_n(0)$ in~\eqref{eq:scaledjoin}. By~\eqref{eq:cut} the resulting increments have the limit for the ordinary profile of length~$N+r$, which is again~$B$ by Corollary~\ref{cor:BM}. Equation~\eqref{eq:V} gives the first identity in~\eqref{eq:both}, by continuity.

\step{The mean height}
Write~$m_s(q)=\E[F_{s,q}(0)]=s\psi(q)+O(s^{1/3})$ by~\eqref{eq:profile}. By telescoping over~$m$,
\begin{align*}
 \E_N[m_{N+r}(q)-m_N(q)]
  &=\frac{1}{M-j}\sum_{l=0}^{j-1}
       \big(m_{(2M-j+l
… [625 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:35:28</summary>

````text
<current_time_reminder>It is 2026-12-13 17:35:28 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:35:32 UTC

The normalization check gives the required current, \(-\mathbb E[\mathcal K_t^*B_d(0)]=td^2/4\). Averaging the length of the continuation strip makes the unknown endpoint corrections telescope. That completes the first pass through the lattice-to-continuum argument, conditional on the frozen estimates. I’ll now audit the proof for gaps.

*Tool call — 2026-12-13 17:35:40*

````text
exec
await eval(load('k'))(`p=refs/1812.00309.txt;head -18 "$p";p=refs/2412.13032.txt;head -15 "$p";p=refs/1701.00018.txt;head -10 "$p"; grep 'MQR21\\]\\|\\[DOV22\\]' refs/2412.13032.txt |tail -7; cat ../book/freeze/v3/SHA256SUMS; wc -w src/*.tex`,980)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1029)
Total output lines: 62

                                                                              The directed landscape
                                                           Duncan Dauvergne               Janosch Ortmann               Bálint Virág
arXiv:1812.00309v7 [math.PR] 12 Oct 2022




                                                                                       October 13, 2022


                                                                                            Abstract
                                                     The conjectured limit of last passage percolation is a scale-invariant, independent, station-
                                                 ary increment process with respect to metric composition. We prove this for Brownian last
                                                 passage percolation. We construct the Airy sheet and characterize it in terms of the Airy
                                                 line ensemble. We also show that last passage geodesics converge to random functions with
                                                 Hölder-2/3− continuous paths. This work completes the construction of the central object in
                                                 the Kardar-Parisi-Zhang universality class, the directed landscape.

                                          Characterization of the directed landscape from the KPZ fixed point

                                                                         Duncan Dauvergne ∗                 Lingfu Zhang †

                                                                                       September 11, 2025
arXiv:2412.13032v3 [math.PR] 9 Aug 2025




                                                                                              Abstract

                                                      We show that the directed landscape is the unique coupling of the KPZ fixed point from all
     …49 tokens truncated…ft commutativity. Equivalently, we show that the directed landscape is the unique directed
                                                                                    THE KPZ FIXED POINT

                                                             KONSTANTIN MATETSKI, JEREMY QUASTEL, AND DANIEL REMENIK


                                                 A BSTRACT. An explicit Fredholm determinant formula is derived for the multipoint distribution of the
                                                 height function of the totally asymmetric simple exclusion process (TASEP) with arbitrary right-finite
                                                 initial condition. The method is by solving the biorthogonal ensemble/non-intersecting path representation
                                                 found by [Sas05; BFPS07]. The resulting kernel involves transition probabiliti
… [1057 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:35:40</summary>

````text
<current_time_reminder>It is 2026-12-13 17:35:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:35:45*

````text
exec
await eval(load('k'))(`grep -A1 '^\\[DOV22\\]\\|^\\[MQR21\\]' refs/2412.13032.txt; grep -m1 'arXiv:' refs/1701.00018.txt; grep -n 'Theorem 1.3\\|Theorem 1.5\\|Definition 1.4\\|Lemma 10.2' refs/1812.00309.txt |head -7; ls ../book/tests|head -18`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

[DOV22]    Duncan Dauvergne, Janosch Ortmann, and Bálint Virág. The directed landscape. Acta
           Math., 229(2):201–285, 2022.
--
[MQR21] Konstantin Matetski, Jeremy Quastel, and Daniel Remenik. The KPZ fixed point. Acta
        Math., 227(1):115–203, 2021.
arXiv:1701.00018v3 [math.PR] 11 Oct 2020
82:scaling limit of Brownian last passage percolation, see Definition 1.4. To describe it completely, we
123:Theorem 1.3. The Airy sheet exists and is unique in law. Moreover, for every n, there exists a
138:     percolation, see Theorem 8.3. Theorem 1.3 is the combination of these two results.
165:     the limit is much harder, and is one of the main results of this paper. Theorem 1.3 says that
181:   A direct consequence of Theorem 1.3 is the celebrated 1-2-3 (or KPZ) scaling for Airy sheets.
200:Definition 1.4. The directed landscape is a random continuous function L : R4↑ → R satisfying
211:  1. We will prove in Section 10 that Definition 1.4 uniquely determines a probability measure on
__pycache__
check_local_logic.py
guide.py
notation.py
overlaplint.py
pagemap.py
pdfcheck.py
textlint.py

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:35:45</summary>

````text
<current_time_reminder>It is 2026-12-13 17:35:45 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:36:37*

````text
exec
await eval(load('kf'))('src/01.tex',String.raw`\begin{abstract}
We give a criterion for a random metric in one space dimension to be the directed landscape. The main inputs are invariance of Brownian increments, the mean height change at small slopes and a local approximation by increasing functions of independent variables. The proof uses Brownian hitting probabilities. A change at one point of a barrier separates into a left and a right factor, giving martingales for determinants of these probabilities. We apply the criterion to undirected first-passage percolation on the square lattice, conditional on the estimates specified in Section~\ref{sec:precise}. They imply convergence of the full passage field, in characteristic coordinates, to the directed landscape. In particular the limiting one-point fluctuation of the passage time has the reflected GUE Tracy--Widom law.
\end{abstract}

\section{Introduction}\label{sec:intro}

Consider a long trip across a random medium in the plane. How much does its duration change if we move the departure point, or the destination, or both? We study all these changes in the same environment. The proposed limit is a single random continuous function, the directed landscape~$\LL$ of Dauvergne, Ortmann and Vir\'ag~\cite{DOV}.

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights of law~$\nu$. Write~$T(u,v)$ for the minimum total weight from~$u$ to~$v$. Let~$\mathfrak g$ denote the time constant, given at lattice points by~$\mathfrak g(z)=\lim_{k\to\infty}k^{-1}\E[T(0,kz)]$ and extended by homogeneity and continuity. Put~$g(\theta)=\mathfrak g(1,\theta)$.

The companion manuscript~\cite{P} considers a finite exponential moment and mass at the minimum of the support strictly below the ordinary bond percolation threshold if the minimum is zero, or the oriented threshold otherwise. The implication proved here takes as hypotheses the estimates from that manuscript listed in Section~\ref{sec:precise}. They include a comparison with Brownian boundary data in long strips. The proof of the continuum criterion, Theorem~\ref{th:identify}, is independent of those estimates.

For a slope~$|\theta|\le1$ let~$\ell_\theta(z)=g(\theta)z_1+g'(\theta)(z_2-\theta z_1)$ be the tangent to the time constant. Use the scaled coordinates
\begin{equation}\label{eq:coord}
 (x,s)=\left(\frac{u_2-\theta u_1}{a_\theta n^{2/3}},\frac{u_1}{n}\right),\qquad
 (y,t)=\left(\frac{v_2-\theta v_1}{a_\theta n^{2/3}},\frac{v_1}{n}\right)
\end{equation}
and the reward
\begin{equation}\label{eq:Kn}
 K^{(n)}(x,s;y,t)=\frac{\ell_\theta(v-u)-T(u,v)}{b_\theta n^{1/3}}\,.
\end{equation}
Interpolate linearly in the transverse coordinates on each pair of columns and then in the column times at fixed transverse coordinates.

\begin{maintheorem}[Planar passage times]\label{th:lattice}
Assume the lattice estimates of Section~\ref{sec:precise}. With the positive continuous units~$a_\theta,b_\theta$ in~\eqref{eq:units},
\begin{equation}\label{eq:main}
 K^{(n)}\ \Longrightarrow\ \LL
\end{equation}
in law for local uniform convergence on~$\{(x,s;y,t)\in\R^4:s<t\}$. This holds along every deterministic sequence~$\theta=\theta_n\in[-1,1]$.
\end{maintheorem}

By the lattice symmetries these charts cover every direction. A larger reward means a faster trip. Subtracting the tangent leaves the curvature visible. In the units~\eqref{eq:coord} the deterministic contribution~$(\ell_\theta-\mathfrak g)(v-u)/(b_\theta n^{1/3})$ tends to~$-(y-x)^2/(t-s)$.

\subsection{Fluctuation laws}

Let~$\mathcal A_2$ be the stationary Airy$_2$ process and~$\chi_2=\mathcal A_2(0)$, with the GUE Tracy--Widom law. The slice of the limit at~$(0,0;y,1)$ is~$\mathcal A_2(y)-y^2$ in distribution~\cite{DOV,MQR}. Thus subtracting the time constant at each destination gives the reflected \emph{stationary} process. For instance, with~$v_n(y)=(n,\nearest{\theta n+a_\theta n^{2/3}y})$,
\begin{equation}\label{eq:airy}
 \frac{T(0,v_n(y))-\mathfrak g(v_n(y))}{b_\theta n^{1/3}}
       \ \Longrightarrow\ -\mathcal A_2(y)
\end{equation}
locally uniformly in~$y$, with linear interpolation. At~$y=0$ all moments converge, by the point estimate in Section~\ref{sec:precise}. In particular
\begin{align}
 \E[T(0,v_n(0))]-\mathfrak g(v_n(0))
    &=-b_\theta n^{1/3}\E[\chi_2]+o(n^{1/3})\,,\label{eq:mean}\\
 \Var[T(0,v_n(0))]
    &=b_\theta^2 n^{2/3}\Var[\chi_2]+o(n^{2/3})\,.\label{eq:variance}
\end{align}

At fixed weight law the limiting evolution on this scale is the \emph{KPZ fixed point}~\cite{MQR}. Its transition from an initial profile~$h$ is the random variational formula
\begin{equation}\label{eq:KPZ}
 h\longmapsto \left(y\longmapsto\sup_x\{h(x)+\LL(x,s;y,t)\}\right)
       \qquad(s<t)\,.
\end{equation}
The same landscape acts on every initial profile. This is the large-scale KPZ evolution. We make no weak-noise or weak-asymmetry limit to a stochastic partial differential equation. At the end of Section~\ref{sec:current} we give the profile version of~\eqref{eq:main}.

\subsection{How to recognize the limit}

A proof of the fluctuation exponents leaves a distributional problem. Even the knowledge that a two-sided Brownian motion is invariant for the increments of the evolving height does not directly give the law from a single site. The common change of height has been lost. There is a second problem. Tests from different initial conditions share the same randomness.

We use the Brownian scattering transform of Matetski, Quastel and Remenik~\cite{MQR}. Test whether a Brownian path hits the region below the profile. Give the left and right ends of the path exponential weights with respective parameters~$\lambda,\mu$. We show that the mean of this test evolves by the factor
\begin{equation*}
 \exp\big(t(\lambda^3+\mu^3)/3\big)\,.
\end{equation*}
The two terms in the exponent come from the two ends of the path. To find the cubic, we take opposite parameters. The derivative in one parameter then me
… [1112 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:36:37</summary>

````text
<current_time_reminder>It is 2026-12-13 17:36:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:37:05*

````text
exec
await eval(load('kf'))('src/09.tex',String.raw`
\begin{proof}[Proof of Theorem~\ref{th:lattice}]
By Lemma~\ref{lem:tight} it suffices to identify any subsequential limit. Stationarity and independence on disjoint time intervals were checked in Section~\ref{sec:compact}. Lemmas~\ref{lem:parabola} and~\ref{lem:tube} supply the composition law, geometry and local dependence. Proposition~\ref{prop:current} supplies the Brownian hypotheses. Theorem~\ref{th:identify} identifies the limit as the directed landscape. All estimates were uniform in~$\theta$. Taylor's formula with~\eqref{eq:normalize} gives the stated parabolic correction and hence~\eqref{eq:airy}--\eqref{eq:variance}.
\end{proof}

\subsection{Evolution from a profile}

For example, let~$f$ be continuous with~$f(x)\le C(1+|x|)$. Assign to the site~$(0,i)$ reward~$f(i/(a n^{2/3}))$ in rescaled units. At lattice destinations take the maximum reward including the trip,
\begin{equation}\label{eq:latticeprofile}
 H^{(n)}_t(y)=\sup_{i\in\Z}\left\{f\left(\frac{i}{a n^{2/3}}\right)
       +K^{(n)}\left(\frac{i}{a n^{2/3}},0;y,t\right)\right\}\,,
\end{equation}
and interpolate as before.

\begin{corollary}\label{cor:profiles}
Under the assumptions of Theorem~\ref{th:lattice}, jointly with~\eqref{eq:main}, the fields~$H^{(n)}$ for any finite list of such profiles converge locally uniformly in law on~$\R\times(0,\infty)$ to~\eqref{eq:KPZ} with~$s=0$.
\end{corollary}

\begin{proof}
On a compact set of destinations with time bounded by~$T$ take~$t$ in~\eqref{eq:linearwalk} greater than~$T$. Cover the destinations with finitely many end windows. Taking~$k$ large makes the negative linear coefficient of~$|x-y|$ greater in magnitude than~$C+1$ and the exceptional probability arbitrarily small. For fixed~$k$ the bound holds for all large~$n$. A competing value from~$i=0$ is bounded below in probability uniformly on the compact set by~\eqref{eq:main}. Thus the maximizing starts are tight uniformly there. For each sufficiently large~$n$ finiteness follows also by letting the tail parameter in~\eqref{eq:walk} increase at fixed scale. On compact sets of starts convergence follows from~\eqref{eq:main}, continuity and the vanishing mesh. The landscape supremum localizes by its parabolic bound, which completes the proof.
\end{proof}`,true)
await eval(load('kf'))('src/10.tex',String.raw`\begin{thebibliography}{MQR}
\small
\bibitem[DOV]{DOV} D.~Dauvergne, J.~Ortmann and B.~Vir\'ag,
\emph{The directed landscape}, Acta Math. \textbf{229} (2022), 201--285.
\href{https://arxiv.org/abs/1812.00309}{arXiv:1812.00309}.

\bibitem[DV]{DV} D.~Dauvergne and B.~Vir\'ag,
\emph{The scaling limit of the longest increasing subsequence}.
\href{https://arxiv.org/abs/2104.08210}{arXiv:2104.08210}.

\bibitem[DZ]{DZ} D.~Dauvergne and L.~Zhang,
\emph{Characterization of the directed landscape from the KPZ fixed point}.
\href{https://arxiv.org/abs/2412.13032v3}{arXiv:2412.13032v3}.

\bibitem[MQR]{MQR} K.~Matetski, J.~Quastel and D.~Remenik,
\emph{The KPZ fixed point}, Acta Math. \textbf{227} (2021), 115--203.
\href{https://arxiv.org/abs/1701.00018v3}{arXiv:1701.00018v3}.

\bibitem[P]{P} \emph{Fluctuations and curvature in planar first-passage percolation}.
Companion manuscript, version of 13 December 2026, 129 pp.
The PDF has SHA-256 digest
{\ttfamily\footnotesize 6d5fd0f120996524cd9002a6b80b86eb\allowbreak32b7694d6264949584b9e3b9dc49da5d}.
\end{thebibliography}
\end{document}`)
await eval(load('kf'))('build.sh',`#!/bin/bash
set -eu
cd "$(dirname "$0")"
mkdir -p out
cat src/*.tex >out/landscape.tex
cd out
export TZ=UTC
nice -n 12 latexmk -silent -pdf -pdflatex="pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S" landscape.tex >build.txt 2>&1 || { tail -35 landscape.log;exit 1; }
grep -E 'Warning:|Overfull|^!|Output written' landscape.log|head -25 || true
pdfinfo landscape.pdf | grep -E '^Pages|^File size'
pdftotext -layout landscape.pdf full.txt
cat landscape.toc`)
await eval(load("k"))('bash build.sh',1100,5000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:




This is pdfTeX, Version 3.141592653-2.6-1.40.22 (TeX Live 2022/dev/Debian) (preloaded format=pdflatex 2026.5.5)  13 DEC 2026 17:37
entering extended mode
 restricted \write18 enabled.
 file:line:error style messages enabled.
 %&-line parsing enabled.
**landscape.tex
(./landscape.tex
LaTeX2e <2021-11-15> patch level 1
L3 programming layer <2022-01-21>

./landscape.tex:1: LaTeX Error: Missing \begin{document}.

See the LaTeX manual or LaTeX Companion for explanation.
Type  H <return>  for immediate help.
 ...                                              
                                                  
l.1 W
     arning: truncated output (original token count: 112772) 
Here is how much of TeX's memory you used:
 17 strings out of 478287
 539 string characters out of 5849290
 289006 words of memory out of 5000000
 18313 multiletter control sequences out of 15000+600000
 469259 words of font info for 28 fonts, out of 8000000 for 9000
 1141 hyphenation exceptions out of 8191
 13i,0n,12p,102b,14s stack positions out of 5000i,500n,10000p,200000b,80000s

./landscape.tex:1:  ==> Fatal error occurred, no output PDF file produced!

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:37:05</summary>

````text
<current_time_reminder>It is 2026-12-13 17:37:05 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:37:09*

````text
exec
await eval(load('k'))("head -8 src/00.tex;sed -i '1,/^\\\\documentclass/{/^\\\\documentclass/!d;}' src/00.tex;head -2 src/00.tex; bash build.sh",1250,4000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.5 seconds
Output:

Warning: truncated output (original token count: 112772)
Total output lines: 5631

\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
\usepackage{lmodern}
\usepackage{amsmath,amsthm,amssymb,mathtools,bm}
\usepackage[margin=1.05in]{geometry}
\documentclass[11pt,letterpaper]{article}
\usepackage[T1]{fontenc}
Overfull \hbox (12.96909pt too wide) detected at line 281
Output written on landscape.pdf (25 pages, 478609 bytes).
Pages:           25
File size:       478609 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%
\contentsline {subsection}{\numberline {1.2}How to recognize the limit}{2}{subsection.11}%
\contentsline {section}{\numberline {2}A Brownian criterion for the directed landscape}{3}{section.13}%
\contentsline {paragraph}{Geometry.}{3}{section*.16}%
\contentsline {paragraph}{Local dependence.}{3}{section*.20}%
\contentsline {paragraph}{Brownian boundary data.}{4}{section*.23}%
\contentsline {subsection}{\numberline {2.1}Two consequences of the geometry}{4}{subsection.28}%
\contentsline {section}{\numberline {3}One Brownian hitting probability}{5}{section.32}%
\contentsline {subsection}{\numberline {3.1}Localizing the change of height}{5}{subsection.37}%
\contentsline {subsection}{\numberline {3.2}Separating the endpoints}{6}{subsection.40}%
\contentsline {subsection}{\numberline {3.3}The cubic factor}{7}{subsection.46}%
\contentsline {section}{\numberline {4}Changing the height on a short interval}{8}{section.49}%
\contentsline {subsection}{\numberline {4.1}The two sides of a contact}{8}{subsection.52}%
\contentsline {subsection}{\numberline {4.2}Passing to a continuous barrier}{9}{subsection.59}%
\contentsline {section}{\numberline {5}Determinants of Brownian tests}{10}{section.63}%
\contentsline {subsection}{\numberline {5.1}Revealing independent variables}{11}{subsection.65}%
\contentsline {subsection}{\numberline {5.2}A short time interval}{11}{subsection.68}%
\contentsline {subsection}{\numberline {5.3}The cancellation in a determinant}{12}{subsection.74}%
\contentsline {section}{\numberline {6}Recovering the transition law}{13}{section.78}%
\contentsline {subsection}{\numberline {6.1}The contours}{13}{subsection.79}%
\contentsline {subsection}{\numberline {6.2}The fixed point formula}{14}{subsection.84}%
\contentsline {subsection}{\numberline {6.3}Stopping and inversion}{15}{subsection.90}%
\contentsline {section}{\numberline {7}The lattice estimates and the choice of units}{16}{section.93}%
\contentsline {subsection}{\numberline {7.1}Inputs from planar first-passage percolation}{17}{subsection.96}%
\contentsline {paragraph}{Shape and point estimates \cite [Theorem\nobreakspace {}A, (23.16)--(23.17)]{P}.}{17}{section*.98}%
\contentsline {paragraph}{Costs in a window \cite [Proposition\nobreakspace {}18.4, Lemmas\nobreakspace {}19.1--19.2]{P}.}{17}{section*.99}%
\conten
… [983 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:37:11</summary>

````text
<current_time_reminder>It is 2026-12-13 17:37:11 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:37:15 UTC

The separate manuscript compiles to 25 pages, including the continuum criterion, the lattice application and three proof diagrams plus a picture of the strip coupling. I’ll audit the analytic continuation, the covariance cancellation and the exact hypotheses against the frozen source before hashing this version.

*Tool call — 2026-12-13 17:37:20*

````text
exec
await eval(load('k'))(`p=out/landscape.tex; sed -n '272,287p' "$p";grep -n 'contentsline\\|bookmark' out/landscape.log |tail -2;head -75 ../book/tests/pdfcheck.py; wc -l /home/scott/.codex/skills/{manuscript-audit,latex-math-writing,honest-publication,math-paper-campaign}/SKILL.md; cat ../book/BRIEF.md |head -15`,1450)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2703)
Total output lines: 72


The idea is to impose the two Brownian drifts by weights at~$-R$ and~$R$. Pulling the hitting event back through the evolution preserves its Brownian form by~\eqref{eq:invariant}. It changes the endpoint weights. We show that in the logarithm the two changes separate from each other and from the event in the middle. Opposite endpoint parameters then turn the derivative of each change into the current~\eqref{eq:current}.

\subsection{Localizing the change of height}

Fix~$t>0$. Write
\begin{equation}\label{eq:YD}
 X=B\,,\qquad Y=\K_t^*X\,,\qquad \bar Y=Y-Y(0)\,,\qquad
 D(x)=X(x)-Y(x)=\sup_z\{K_t(x,z)-X(z)+X(x)\}\,.
\end{equation}
Both~$X$ and~$\bar Y$ are Brownian. No independence between them is assumed.

\begin{lemma}\label{lem:local}
Uniformly in~$x$, $D(x)$ has all positive exponential moments and~$\E[\exp(-c_t D(x))]<\infty$ for some~$c_t>0$. For fixed~$t$, the following approximation holds. Take a bounded number of points divided into two sets, the first to the left of the second, separated by a gap of length at least~$\eta R$ for fixed~$\eta>0$. For each~$p,A<\infty$ one can approximate their~$D$ values with error~$O(R^{-A})$ in~$L^p$ so that the two groups are independent. In each group we may include, unchanged, all~$X$ increments in its convex hull.
\end{lemma}

732:(/usr/share/texlive/texmf-dist/tex/latex/bookmark/bkm-pdftex.def
733:File: bkm-pdftex.def 2020-11-06 v1.29 bookmark driver for pdfTeX (HO)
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
assert not bad and n==len(pages)
   43 /h
… [2947 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:37:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:37:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:37:41</summary>

**Checking proof dependencies**

**Analyzing Brownian-preservation criterion**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:37:55</summary>

**Checking coupling dependence**

**Checking cumulant expansion**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:38:08</summary>

**Verifying positive-λ continuation**

**Checking K–filtration independence**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:38:26</summary>

**Checking grid positivity**

**Verifying continuum survival**

**Checking covariance cancellations**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:38:34</summary>

**Verifying monotone G approximation**

</details>

*Tool call — 2026-12-13 17:38:36*

````text
exec
text([load("kroot"),load("kwdv").slice(0,132)]);await eval(load('k'))(`p=out/landscape.tex; wc -lwm "$p"; cat ../book/tests/textlint.py |head -58; python3 ../book/tests/pdfcheck.py out/landscape.pdf |head -10; cd /home/scott/FPP-exponents/endpoint; cat checks/stamps.md|head -55`,1450)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit","The scaling limit of the longest increasing subsequence (https://arxiv.org/pdf/2104.08210)\nciteturn185view0 [wordlim: 200] Crawle"]
Warning: truncated output (original token count: 3664)
Total output lines: 73

 1102  9732 89735 out/landscape.tex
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
out/landscape.pdf 25 pages, 169 named destinations, Counter({'good': 237, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (8, '(4.3)'), (12, 'i=1'), (16, 'u'), (22, 'chart.')]
Possible artifacts [(16, 'proposed proof')]
p2 links to sections [22]
short pages [(25, 27)]
bad links []
2026-12-13 02:10 Scott requested every new major version be hashed and timestamped in Bitcoin. All 24 current PDFs and corresponding TeX (20 endpoint plus 4 parent) copied under endpoint/timestamps/20261213T021053Z-current per file .ots + SHA256SUMS.ots for all including all frozen SHA files and sources; pending through all 4 calendars as of 02:12, see pending.json. Verified timestamps via official https://opentimestamps.org/ and https://github.com/opentimestamps/opentimestamps-client; installed isolated checks/ots-env, no wallet, no local node. Checks via local library reading OTS, hashing files, when available verify remote block height and exact headers against both https://blockstream.info/api and https://mempool.space/api, locally check hash, proof-of-work and OTS Merkle branch. Not full-node consensus. API reference https://github.com/Blockstream/esplora/blob/master/API.md. V8 helper await eval(load("otsarchive"))("shortlabel","file.tex file.pdf [more]") manually after every new major draft built and checked & epfreeze. Takes ~2s. await eval(load("otscheck"))(d=load("otsbase"),upgrade=true) e.g. after 15-30 
… [3138 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:38:36</summary>

````text
<current_time_reminder>It is 2026-12-13 17:38:36 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:38:40 UTC

The first audit found a point worth making explicit. Independence is immediate for disjoint lattice strips, but the martingale proof uses the right-continuous filtration. I’ll include the short argument that moves the start of the future strip forward and then takes a continuity limit. The earlier manuscript remains untouched.

<details><summary>Reasoning summary — 2026-12-13 17:38:57</summary>

**Reviewing tightness assumptions**

**Checking stationarity extension**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:39:11</summary>

**Checking equation notation**

**Checking DOV link**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:39:19</summary>

**Checking Brownian left-factor conditions**

</details>

*Tool call — 2026-12-13 17:39:20*

````text
exec
text([load("otsarchive"),load("epfreeze"),load("otscheck"),load("otsplanar3"),load("ffdir")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(label,selection)=>{let r=await eval(load(\"stampEP\"))(label,selection);while(r.session_id){r=await tools.write_stdin({session_id:r.session_id,chars:'',yield_time_ms:15000,max_output_tokens:300});text(r)}if(r.exit_code===0)await eval(load(\"ep\"))(\"d=$(ls -dt timestamps/*-\"+label+\" | head -1); checks/ots-env/bin/python checks/verify_receipts.py \\\"$d\\\"\");}","async (n,v)=>await eval(load(\"ep\"))(\"cp \"+n+\".tex checks/\"+n+\"-v\"+v+\".tex; sha256sum \"+n+\".{tex,pdf} > checks/\"+n+\"-v\"+v+\".sha256; python3 checks/inspect_growth.py checks/\"+n+\"-v\"+v+\".tex > checks/\"+n+\"-v\"+v+\".inventory; head -6 checks/\"+n+\"-v\"+v+\".inventory\")","async(d=load(\"otsbase\"),upgrade=true)=>{let r=await tools.exec_command({cmd:`set -eu; cd /home/scott/FPP-exponents/endpoint; d=${d}\n${upgrade?`if [ ! -f \"$d/verified.json\" ]; then\n (cd \"$d\"; if [ ! -d pending-original ];then mkdir pending-original; cp -p *.ots pending-original/; fi\n if test -f SHA256SUMS.ots.bak; then mkdir -p backup; for f in *.ots.bak; do mv \"$f\" \"backup/$f.$(date -u +%s)\";done;fi\n ../../checks/ots-env/bin/ots --cache ../../checks/ots-cache upgrade SHA256SUMS.ots *.pdf.ots *.tex.ots > upgrade.txt 2>&1 || true; head -10 upgrade.txt)\nfi`:\"\"}\nchecks/ots-env/bin/python checks/verify_receipts.py \"$d\"`,yield_time_ms:1000});text(r)}","timestamps/20261213T145302Z-planar-v3","/home/scott/FPP-fluctuations"]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:39:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:39:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:39:32*

````text
exec
await eval(load('k'))(`p=out/landscape.tex; python3 ../book/tests/textlint.py "$p"|head -28; head -125 out/full.txt|tail -50; cd /home/scott/FPP-exponents/endpoint; head -83 checks/registry.py`,1730)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3145)
Total output lines: 161

punc landscape 113 constant. Use the scaled coordinates -- v_1}{a_\theta n^{2/3}},\frac{v_1}{n}\right) -- and the reward
punc landscape 125 theta,b_\theta$ in~\eqref{eq:units}, -- 
 K^{(n)}\ \Longrightarrow\ \LL -- in law for local uniform convergence on~$\{(x
punc landscape 136 arest{\theta n+a_\theta n^{2/3}y})$, -- 
       \ \Longrightarrow\ -\mathcal A_2(y) -- locally uniformly in~$y$, with linear interpo
punc landscape 202 locations~$z_1,\ldots,z_N$, and form -- _{x,y}\text{ coordinatewise nondecreasing.} -- Except with probability~$\eps$, $S\le K_t+\ep
punc landscape 214 (x)+dx$. We assume, for every~$t>0$, -- [\K_t^* B_d(0)]&=t d^2/4\qquad (|d|\le d_0) -- for some~$d_0>0$. The first identity concerns
punc landscape 244 \le t\le T$ belong to a common class -- k,k+1])}\le A(1+|k|)^m\quad(k\in\Z)\right\} -- for some finite random~$A\ge1$. Each such cla
punc landscape 252 mu>0$, write~$a=\lambda+\mu$ and set --  \{h(x)-X_{\lambda,\mu}(x)\}\right)\right]. -- Only the auxiliary Brownian motion is average
punc landscape 306 rmalized moment generating function, --          +(\lambda+\mu)D(0)+uM\big)\right]. -- Let~$G^0$ denote the same expression with~$X(
punc landscape 314 n the three complex parameters, with --  \lim_{R\to\infty}G_R=G^0+L(\lambda)+H(\mu) -- for analytic functions~$L,H$ vanishing at zer
punc landscape 389 ence and Proposition~\ref{prop:one}, -- ambda^3+\mu^3)/3\big)\,Z_{\lambda,\mu}(h_t) -- is a martingale for~\eqref{eq:evolution}. It 
punc landscape 479 t follows from~\eqref{eq:ratio} that -- ac{H^\pm_\nu(h(x)+b)}{H^\pm_\alpha(h(x)+b)} -- exists in~$(0,\infty)$. In fact the log error
punc landscape 515 ij}=Z_{ij}(G)$, $U_*=Z_*(G)$ we have -- ]\big|
       \le C_A\epsilon_A(r)\Var[U_*] -- for small~$r$, independently of the number of
punc landscape 558  points~$y$ in that interval compute -- x-y|\le r}}\{h(x)+S(x,y)\}-h(y),-d,d\right) -- with~$S$ from~\eqref{eq:local} at~$\rho=r\tau
punc landscape 594 every test, including the reference, -- \limsup\|Z(G)-Z(g)\|_{L^2}\le C_{A,p}\tau^p -- for arbitrary~$p$ by starting with a larger p
punc landscape 604 s of the same length~$k$ the process -- )\right)
       \det[Z_{ij}(h_t)]_{i,j=1}^k -- is a continuous martingale.
punc landscape 769 $ on bounded intervals. The variable -- thfrak g(z)|\qquad (z\in\Z^2\setminus\{0\}) -- has a uniform stretched exponential tail. Her
punc landscape 784 eta(v-u)$ and~$|w|\le u_* l$ satisfy -- 2+\frac{Y(u)+Y(v)}{s^{2/3}}\right)\right)^C -- for a fixed~$u_*>0$. This follows from~\cite[
punc landscape 793 ta=\theta_q$. Moreover the variables -- (i)-F_{N,q}(j)|}{\sqrt{|i-j|}}\quad(i\ne j) -- have uniform stretched exponential tails.
punc landscape 801 For an integer~$n=k^{20}$ set -- a}/L\rceil\,,\qquad
 N=mL\,,\quad M\le m<2M -- with a fixed~$0<\zeta<1/100$. There exist~$a_
punc landscape 855 ible~$N,q$ and integer origin~$j_0$, 
… [4066 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:39:32</summary>

````text
<current_time_reminder>It is 2026-12-13 17:39:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:39:37*

````text
exec
await eval(load('k'))(`p=/home/scott/.codex/skills/latex-math-writing/SKILL.md; grep -nEi 'punct|colon|figure|source|inline|tild|display' "$p" |head -35;head -118 out/full.txt|tail -32; sed -n '109,126p' out/full.txt`,1130)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1426)
Total output lines: 59

3:description: Draft, edit, refactor, and publication-polish research-level mathematical LaTeX with economical statements, complete proofs, stable notation, source fidelity, readable displays, and rendered-page verification. Use for notes, papers, slides, theorem and proof writing, display repair, or turning a mathematically checked manuscript into a clear publication-ready paper without changing its claims.
12:Read [references/writing-rules.md](references/writing-rules.md) first: it fixes the priority order, the mathematical safety rules, and the source conventions. Then load only what the task needs:
14:- [references/artisan-writing.md](references/artisan-writing.md) for statements, proofs, prose, notation, introductions, displays, adaptation from other sources, and rendered verification;
22:2. Identify the exact mathematical source and its status. For a rewrite of a checked manuscript, bind the work to the named revision and the scope of that check.
23:3. Inventory local notation, theorem environments, labels, citations, references, display style, and visible uncertainty markers.
36:- Replace a proof step by a citation only after checking the source's exact result, location, hypotheses, conclusion, normalisation, and transport to the present setting.
43:- Explain the obstruction before its correction, and the mathematical consequence after a decisive display. In a long construction, make the remaining error and the preserved properties explicit.
51:- Give every major result distinct motivation before it and a useful plain interpretation afterwards. Do not paraphrase its display merely to repeat it.
63:- Follow the selected style authority and compatible local conventions. Keep a display on one line when it fits; break at mathematical structure, not inside a coupled product or integrand.
evolves by the factor
                                        exp t(λ3 + µ3 )/3 .
                                                         

The two terms in the exponent come from the two ends of the path. To find the cubic, we take
opposite parameters. The derivative in one parameter then measures the mean height change of
Brownian data with a constant slope. This mean is quadratic in the slope.
   For several tests, changing a si…296 tokens truncated… . . . . . . . . . .            3
3    One Brownian hitting probability . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .           5
4    Changing the height on a short interval . . . . . . . . . . . . . . . . . . . . . . . . . .            8
5    Determinants of Brownian tests . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .          10
6    Recovering the transition law . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .         13
7    The lattice estimates and the choice of units . . . . . . . . . . . . . . . . . . . . . . . .         16
8    Comp
… [1659 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:39:37</summary>

````text
<current_time_reminder>It is 2026-12-13 17:39:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:39:48*

````text
exec
await eval(load('kwt'))(['"first-passage percolation" "directed landscape" 2026 Z2 scaling limit fluctuation conjecture Brownian lattice maximum Armstrong','"curvature" "one-third" "first-passage" 2026 arXiv uniform convexity 1/3 fluctuations','"KPZ fixed point" "Brownian" characterization directed landscape "current" local uniqueness 2026 paper arxiv'], 'similar','long',3300,270)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

# The dynamical Seppäläinen–Johansson model and the Brownian web landscape (https://math.bme.hu/~vetob/publ/SJ_limit.pdf#page=1)
citeturn186search12 [wordlim: 200] Published: last month; Crawled: 3 weeks ago; The dynamical Seppäläinen–Johansson first passage percolat
The Annals of Applied Probability (https://www.imstat.org/publications/aap/aap_36_2/aap_36_2.pdf#page=23)
citeturn186search13 [wordlim: 200] Published: 8 months ago; The directed landscape is a prominent model of random geometry which is believed to be the universal 
OWR-2025-40 (https://content.ems.press/assets/public/full-texts/serials/owr/22/3/14299514/online/10.4171-owr-2025-40.pdf#page=37)
citeturn186search14 [wordlim: 200] Published: 10 months ago; Crawled: 5 days ago; We conjectured the convergence of the rescaled Brownian
The Annals of Probability (https://www.imstat.org/publications/aop/aop_52_1/aop_52_1.pdf#page=4)
citeturn186search15 [wordlim: 200] Published: 2.9 years ago; ²Mathematics Department, University of Wisconsin-Madison, [email redacted], c [email redacted] ... 
Top arXiv papers (https://scirate.com/?%3Bdate=2015-10-05&%3Bpage=2&%3Brange=1&date=2026-04-07&page=32&range=1)
citeturn186search0 [wordlim: 200] Published: 8 months ago; Crawled: 3 days ago; @misc{2604.03358, author = {Pantelis Tassopoulos and Sourav Sarkar}, title 
Proceedings of the International Congress of Mathematicians 2026 - Volume 2: Plenary Lectures | The KPZ Fixed Point (https://epubs.siam.org/doi/10.1137/25M1805643)
citeturn186search1 [wordlim: 200] Published: 5 months ago; Crawled: 6 days ago; One of the most interes
Directed distances in bipolar-oriented triangulations: exact exponents and scaling limits (https://borowiecki.dev/pdf/2510.26123#page=20)
citeturn186search16 [wordlim: 200] Crawled: 3 weeks ago; This is analogous to our Theorem 1.6, but in our setting the scaling lim
The directed landscape in half-space (https://www.researchgate.net/publication/403791244_The_directed_landscape_in_half-space/download)
citeturn186search2 [wordlim: 200] Published: 8 months ago; Crawled: 7 months ago; As part of our analysis, we characterize the half
The scaling limit of the longest increasing subsequence (https://borowiecki.dev/pdf/2104.08210#page=4)
citeturn186search17 [wordlim: 200] Crawled: 3 weeks ago; The goal of this paper is to set up a framework for proving convergence of random directed plane geometry m
Characterization of the directed landscape from the KPZ fixed point (https://pith.science/paper/2412.13032)
citeturn186search3 [wordlim: 200] Published: 2.0 years ago; Crawled: last week; Probability · arXiv:2412.13032 v3 · submitted 17 Dec 2024 · 14 references

# Ch
(https://web.lfzhang.com/)
citeturn186search4 [wordlim: 200] Crawled: 2 days ago; arXiv Abstract ... In this vein, counterpart to Brownian local time, BLT (a self-similar measure supported on the set of zeros of Brownian motion), a local time for ge
… [338 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:39:49</summary>

````text
<current_time_reminder>It is 2026-12-13 17:39:49 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:40:04</summary>

**Refining the uniqueness proof**

</details>

*Tool call — 2026-12-13 17:40:06*

````text
exec
await eval(load('k'))(`python3 - <<'PY'
import importlib.util
for p in ['scipy','numpy','mpmath','fitz','pymupdf','sympy','pypdf']:
 print(p, bool(importlib.util.find_spec(p)))
PY
grep -n 'hbox\\|Underfull\\|Overfull\\|Missing' out/landscape.log |tail -14; p=/home/scott/.codex/skills/latex-math-writing/references; grep -niE 'punct|inline math|tilde|tie ' $p/*.md |head -15`,580)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

scipy False
numpy True
mpmath True
fitz False
pymupdf False
sympy True
pypdf True
421:\pgf@hbox=\box60
823:\scratchbox=\box70
910:Overfull \hbox (12.96909pt too wide) detected at line 281
944:Underfull \hbox (badness 2050) in paragraph at lines 1085--1088
/home/scott/.codex/skills/latex-math-writing/references/writing-rules.md:37:1. Inline mathematics is written `$...$`, never `\(...\)`. Inline mathematics that continues the preceding words is attached with `~`: `scale~$3^j$`, `by~\eqref{...}`. Do not break a prose continuation as "text, newline, `$formula$`".
/home/scott/.codex/skills/latex-math-writing/references/writing-rules.md:40:4. Displays end their punctuation with a thin space: `\,.` and `\,,`.
/home/scott/.codex/skills/latex-math-writing/references/writing-rules.md:41:5. Use `~` before `\eqref`, `\ref`, `\cite`, and attached inline mathematics; never put a space before the `~` or begin a source line with `~`.
/home/scott/.codex/skills/latex-math-writing/references/writing-rules.md:81:3. No macro expanded; no `\[ \]` or `\( \)` introduced; display punctuation `\,.` and `\,,` present.
/home/scott/.codex/skills/latex-math-writing/references/writing-rules.md:83:5. Revisit the display list once the mathematics is final. For each display ask: should this be prose or inline mathematics; does it fit on one line; is the environment necessary; does every alignment point and line break do real work?

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:40:06</summary>

````text
<current_time_reminder>It is 2026-12-13 17:40:06 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:40:22</summary>

**Writing normalization tests**

**Computing asymmetric integrals**

</details>

*Tool call — 2026-12-13 17:40:30*

````text
exec
await eval(load('k'))(`p=out/landscape.tex; python3 ../book/tests/textlint.py "$p"|tail -20;grep -nE '\\$[^\\$]+\\$ ' src/01.tex |tail -2; grep -n -E '\\b(assum|not|instead|must|actually|simply|obvious|immediate)' src/0[1-9].tex |head -12`,1040)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 1575)
Total output lines: 33

punc landscape 769 $ on bounded intervals. The variable -- thfrak g(z)|\qquad (z\in\Z^2\setminus\{0\}) -- has a uniform stretched exponential tail. Her
punc landscape 784 eta(v-u)$ and~$|w|\le u_* l$ satisfy -- 2+\frac{Y(u)+Y(v)}{s^{2/3}}\right)\right)^C -- for a fixed~$u_*>0$. This follows from~\cite[
punc landscape 793 ta=\theta_q$. Moreover the variables -- (i)-F_{N,q}(j)|}{\sqrt{|i-j|}}\quad(i\ne j) -- have uniform stretched exponential tails.
punc landscape 801 For an integer~$n=k^{20}$ set -- a}/L\rceil\,,\qquad
 N=mL\,,\quad M\le m<2M -- with a fixed~$0<\zeta<1/100$. There exist~$a_
punc landscape 855 ible~$N,q$ and integer origin~$j_0$, -- }{b n^{1/3}}
       \ \Longrightarrow\ B(x) -- in the topology of local uniform convergence.
punc landscape 864 limiting vector~$V$ the expectations -- E\big[\min\{u,V_1-c_1,\ldots,V_j-c_j\}\big] -- with those for the Brownian vector, for arbit
punc landscape 887 anges the reward in~$L^p$ by at most -- p(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big) -- with the power of~$1+R$ independent of~$p$. S
punc landscape 897 ent from \emph{either} start at most -- 
 C(R+z)l^{2/3} -- outside probability~$C\exp(-c z^\omega)$ for~
punc landscape 919 e probability at most~$C\exp(-c k)$, -- {2/3}-c k^{1/3}\frac{|x-y|}{t^{2/3}}\right) -- for every such walk with transverse endpoints
punc landscape 926 st allowed~$k$. This gives the bound --  t^{1/3}-c|x-y|^2/t
       \qquad(0<q\le t) -- simultaneously for all the indicated starts a
punc landscape 1031  variable tail parameter, this gives -- (x_i,0;y_k,r/n)
     \le Z-(|d|+2)|y_k-x_i| -- for all~$k$, with~$Z$ bounded in every~$L^p$ 
cite landscape 767 point estimates \cite[Theorem~A, 
cite landscape 774 sts in a window \cite[Proposition
cite landscape 791 hs and profiles \cite[Proposition
cite landscape 799 nian comparison \cite[Theorem~22.
41:locally uniformly in~$y$, with linear interpolation. At~$y=0$ all moments converge, by the point estimate in Section~\ref{sec:precise}. In particular
49:At fixed weight law the limiting evolution on this scale is the \emph{KPZ fixe…535 tokens truncated…s only the number of spatial cells, independently of the mesh, and~$\rho=\tau^{-5/12}$. With the true kernel the grid maxima converge uniformly to the restricted maxima by continuity on a compact set. On~\eqref{eq:confine} clipping does not alter their limit. Thus, for every~$\eta>0$,
src/07.tex:3:We turn to Theorem~\ref{th:lattice}. All lattice inputs are stated below so that the implication can be read independently of their proposed proofs in~\cite{P}. The letter~$\theta$ denotes a slope, not a time. In the first coordinate direction the transverse coordinate, tilt and supporting functional are
src/08.tex:64:For lattice endpoints on opposite sides of a column, minimizing over a point on the column gives exactly the free passage time by the triangle inequalit
… [1309 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:40:30</summary>

````text
<current_time_reminder>It is 2026-12-13 17:40:30 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:40:34 UTC

The sign check gives a concrete prediction. In the paper’s units, \(T-\mathfrak g\) should converge at a point to **minus** a GUE Tracy–Widom variable, with the opposite sign for \(\mathfrak g-T\). I’m checking the contour formula against the ordinary Airy kernel to catch any remaining sign or factor-of-two error.

*Tool call — 2026-12-13 17:41:04*

````text
exec
await eval(load('kf'))('tests/normalizations.py',String.raw`"""Independent finite checks for the formulas in landscape.tex.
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
        tests = list(product(rows,cols))+[(mp.mpf('.25'),)*2]
        U = [[two(a,b,h+delta*i,k+delta*j) for i,j in product([-1,1],repeat=2)] for a,b in tests]
        def cov(i,j):
            return sum(x*y for x,y in zip(U[i],U[j]))/4 - sum(U[i])*sum(U[j])/16
        return abs(cov(0,3)-cov(1,2))/cov(4,4)
    q = [float(ratio(10**(-j))) for j in range(1,6)]
    print("Two-site swapped covariance error divided by reference variance",q)
    assert q[-1]<1e-5 and all(x>20*y for x,y in zip(q, q[1:]))

def check_current():
    # Optimize -y^2/t-dy and compare against a quadratic physical norm.
    for c, sig in [(1.0,1.0),(1.2,0.6),(0.85,3.8)]:
        a = (2*sig**2/c**2)**(1/3)
        b = c*a*a/2
        close(a*sig**2/(b*b),2)
        close(a*a*c/(2*b),1)
        for t, d in [(1,-2.),(.13,-.7),(1.9,.45)]:
            y = -d*t/2
            close(-y*y/t-d*y, t*d*d/4)
            close(-t*d*d*b/(2*c*a*a), -t*d*d/4)
    print("Brownian variance, signs and current passed")

if __name__ == '__main__':
    check_current()
    check_contact()
    check_airy()`)
await eval(load('k'))("OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 nice -n 12 python3 tests/normalizations.py",430,3500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 3.4 seconds
Output:


Brownian variance, signs and current passed
Two-site anchor, derivative determinant passed
Two-site swapped covariance error divided by reference variance [0.0024619017843342207, 2.4583901393879377e-05, 2.458355048410284e-07, 2.458354697503054e-09, 2.4583546939939705e-11]
Ordinary Airy diagonal at six thresholds passed
Shifted wedge 6.938893903907228e-18
Shifted wedge 1.3241664330590611e-19
Shifted wedge 3.469446951953614e-18

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:41:07</summary>

````text
<current_time_reminder>It is 2026-12-13 17:41:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:41:29*

````text
exec
store("kpatch",`async (n,pairs)=>{let f=typeof n=="number"?"src/"+String(n).padStart(2,"0")+".tex":n;await eval(load("ke"))(f,s=>{for(let [x,y] of pairs){if(!s.includes(x))throw Error("Missing "+x); s=s.replace(x,y)}return s})}`)
let f=eval(load('kpatch')),r=String.raw
await f(3,[
 [r`Fix~$t>0$. Write
\begin{equation}\label{eq:YD}
 X=B\,,\qquad Y=\K_t^*X\,,\qquad \bar Y=Y-Y(0)\,,\qquad
 D(x)=`,r`Fix~$t>0$. Write~$X=B$, $Y=\K_t^*X$ and~$\bar Y=Y-Y(0)$. The change of height is
\begin{equation}\label{eq:YD}
 D(x)=`],
 [r` \le \epsilon_A(r)`,r` \le \epsilon_A(r)`]
].slice(0,1))
await f(3,[
 [r`Let~$\FF_t$ be generated by the kernel on~$[0,t]$, with the usual augmentation. By~\eqref{eq:composition}, independence and Proposition~\ref{prop:one},`,r`Let~$\FF_t$ be the usual augmentation of the filtration generated by the restrictions of the kernel to~$[0,t]$. For~$s<t$ the increment~$K_{s,t}$ is independent of~$\FF_s$. Indeed~$K_{s+\eps,t}$ is independent of the raw filtration through~$s+\eps$ and hence of~$\FF_s$ for~$0<\eps<t-s$. Let~$\eps\downarrow0$ and use continuity. By~\eqref{eq:composition} and Proposition~\ref{prop:one},`],
 [r`One may first use the raw filtration and then take right limits in the conditional expectation identities.`,r`For instance, take the right-continuous martingale modification and use agreement at rational times and continuity at positive times.`],
 [r`\}\right)\right].\label{eq:transform}`,r`\}\right)\right]\,.\label{eq:transform}`],
 [r`D(0)+uM\big)\right].`,r`D(0)+uM\big)\right]\,.`]
])
await f(7,[
 ['All lattice inputs are stated below so that the implication can be read independently of their proposed proofs in~\\cite{P}. The letter~$\\theta$ denotes a slope, not a time.','We state all the lattice estimates we take from~\\cite{P}. We continue to write~$\\theta$ for the physical slope.'],
 ['point estimates \\cite','point estimates~\\cite'],['a window \\cite','a window~\\cite'],['and profiles \\cite','and profiles~\\cite'],['Brownian comparison \\cite','Brownian comparison~\\cite'],
 ['All path bounds below hold for all minimizing paths, with no choice among ties needed.','The path bounds apply to every simple minimizing path, so the choice among ties is immaterial.'],
 [r`^{1/3},
 \qquad b_\theta`,r`^{1/3}\,,
 \qquad b_\theta`]
])
await f(4,[[r`Conditional on survival, let~$V$ be the terminal height.`,r`Let~$V$ be the terminal height.`],
['where the expectation uses this conditional law.', 'where survival means satisfying the listed constraints on that side.'],
[r`\{\exists x\in J:\ X(x)\le g(x)\}`,r`\{\exists x\in J\,:\, X(x)\le g(x)\}`],
])
await f(1, [
['We make no weak-noise or weak-asymmetry limit to a stochastic partial differential equation.', 'Convergence to the finite-time stochastic KPZ equation would be a different scaling question.'],
['The proposed limit is','The limiting object in our conditional theorem is'],
[r`{DOV,MQR}`,r`[(4.14)]{MQR}`],
['A proof of the fluctuation exponents leaves a distributional problem.','Fluctuation exponents leave a distributional problem.'],
])
await eval(load("k"))("bash build.sh|head -6")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:






Output written on landscape.pdf (25 pages, 479057 bytes).
Pages:           25
File size:       479057 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%
\contentsline {subsection}{\numberline {1.2}How to recognize the limit}{2}{subsection.11}%

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:41:31</summary>

````text
<current_time_reminder>It is 2026-12-13 17:41:31 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:41:35 UTC

The numerical checks passed. For a single starting point, the contour integral agrees with the Airy kernel at six thresholds and with a separate calculation for three shifted starts. A two-site barrier also gave the predicted zero determinant for the height derivative. These check the formulas and normalizations, not the general convergence proof.

<details><summary>Reasoning summary — 2026-12-13 17:41:54</summary>

**Checking continuum theorem rigor**

**Checking DOV LPP setup**

**Bounding uniform shape deviations**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:42:03</summary>

**Checking tail exponent**

</details>

*Tool call — 2026-12-13 17:42:04*

````text
exec
await eval(load('k'))(`p=refs/1812.00309.txt; sed -n '276,323p;329,369p' $p;grep -nE 'Theorem 12\\.|Theorem 13\\.|Corollary 13\\.|Theorem 1\\.7|Corollary 10\\.7' $p|tail -17; p=refs/1701.00018.txt; grep -in -A5 'Theorem 4.5\\|invariance.*Brownian\\|Brownian invariance\\|Brownian stationarity' "$p" |head -23`,1960)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2332)
Total output lines: 115

      thus rigorously showing (4).

   6. The directed landscape contains more information than the KPZ fixed point, namely the joint
      distribution of the coupled evolution for all initial conditions. This allows for a full description
      of the law of limiting geodesics as in Theorem 1.1. As will be shown in upcoming work, this
      also allows for a description of the scaling limit of TASEP second class particle trajectories.

   7. Since convergence to the directed landscape is uniform on compact sets and the directed land-
      scape is continuous, this immediately implies that last passage values along any space-like
      curve converge uniformly to an Airy process. Previous approaches to such results include find-
      ing explicit determinantal formulas for space-like curves, see Borodin and Olshanski (2006)
      and Borodin and Ferrari (2008), and geometric analysis of slow decorrelations, see Ferrari
      (2008) and Corwin, Ferrari and Péché (2012).

   8. The negative of the directed landscape can be thought of as a “signed directed metric” on R2 ;
      it satisfies the triangle inequality for points in the right time order. Signed directed metrics
      occur naturally in fields such as geometry, e.g. Perelman’s L-distance, see Perelman (2002).
    Letting (x, s)n = (s + 2x/n1/3 , −⌊sn⌋), the translation between limiting and pre-limiting loca-
tions, we have the following theorem.

Theorem 1.5 (Full scaling limit of Brownian last passage percolation). There exists a coupling of
Brownian last passage percolation and the directed landscape L so that
                                          √
        Bn [(x, s)n → (y, t)n ] = 2(t − s) n + 2(y − x)n1/6 + n−1/6 (L + on )(x, s; y, t).

Here each Bn is a sequence of independent Brownian motions. Each on is a random function
asymptotically small in the sense that on every compact set K ⊂ R4↑ there exists a > 1 with
               3/4
EasupK |on |         → 1.

   Theorem 1.5 is restated and proven in the body as Theorem 11.1. We have strong control over
the modulus of continuity of the directed landscape. In this next proposition and throughout the
paper, by a random constant we simply mean an almost surely finite random variable.
Proposition 1.6. Let R(x, t; y, t + s) = L(x, t; y, t + s) + (x − y)2 /s denote the stationary version
of the directed landscape. Let K ⊂ R4↑ be a compact set. Then
                                                                                          
                        |R(u) − R(v)| ≤ C τ 1/3 log2/3 (τ −1 + 1) + ξ 1/2 log1/2 (ξ −1 + 1) .

for all ξ, τ > 0 and points u, v ∈ K with spatial and temporal coordinates of distance at most ξ, τ
                                                                     3/2
respectively. Here C is a random constant depending on K with EaC < ∞ for some a > 1.

                  
… [4848 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:42:04</summary>

````text
<current_time_reminder>It is 2026-12-13 17:42:04 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:42:23</summary>

**Deriving geodesic convergence**

**Checking geodesic excursion bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:42:40</summary>

**Bounding endpoint excursions**

**Controlling path reversals**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:42:45</summary>

**Refining first-hit convergence**

</details>

*Tool call — 2026-12-13 17:42:47*

````text
exec
await eval(load('k'))(`p=refs/1812.00309.txt; sed -n '333,356p;2539,2558p;3126,3150p' $p; ls -l /home/scott/FPP-exponents/endpoint/landscape* 2>/dev/null || true; sed -n '1,30p' /home/scott/FPP-fluctuations/research/README.md`,1700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2320)
Total output lines: 99

This is the analogue of defining the length of a curve in Euclidean space by piecewise linear approx-
imation. We call h a directed geodesic if equality holds for all subdivisions before taking any
infima. We show that with probability one, directed geodesics exist between every pair of endpoint,
see Lemma 13.2. Moreover, the directed geodesic between any fixed pair of endpoints is almost
surely unique and Hölder-2/3− continuous. Note that uniqueness may fail for some exceptional
pairs. In particular, the directed geodesic is more regular than a Brownian path!
Theorem 1.7 (Continuity of directed geodesics). Fix u = (x, t; y, s) ∈ R4↑ . Then almost surely,
there is a unique directed geodesic Πu from (x, t) to (y, s). Its distribution only depends on u through
scaling: as random continuous functions from [0, 1] → R, we have
                                                  d
                         Π(x,t;y,s) (s + (t − s)r) = Π(0,0;0,1) (r) + x + (y − x)r.
Moreover, for u = (0, 0; 0, 1) we have
                               |Πu (t + s) − Πu (t)| ≤ Cs2/3 log1/3 (2/s)
                                                                            3
for all s > 0 with t, t + s ∈ [0, 1]. The random constant satisfies EaC < ∞ for some a > 1.
    Theorem 1.7 is proven in Section 12. For u = (x, s; y, t) ∈ R4↑ and n ∈ N let πn,u be a path
from (x, s)n to (y, t)n that maximizes (1). We also show that the joint limit of last passage paths is
given by the joint distribution of directed geodesics. Since each last passage path πn,u has domain
[s + 2xn−1/3 , t + 2yn−1/3 ], we need to first compose πn,u with the affine shift hn,u that maps the
interval [s, t] to [s + 2xn−1/3 , t + 2yn−1/3 ] to talk about convergence to Πu . Note that this shift is
not necessary when x = y = 0, as in Theorem 1.1.
Theorem 1.8 (Convergence of last passage paths). In the coupling of Theorem 1.5 there exists
an event A of probability 1 such that the following holds. For u ∈ R4↑ , let Cu be the set where the
directed geodesic Πu is unique in L. Then for any u ∈ R4↑ , we have that
Lemma 10.2. Let L denote the directed landscape. Assuming that L exists and is unique, we have
the following equalities in distribution as functions in C(R4↑ , R). Here r, c ∈ R, and q > 0.

  1. (Time stationarity)
                                                      d
                                    L(x, t; y, t + s) = L(x, t + r; y, t + s + r).

  2. (Spatial stationarity)
                                                       d
                                    L(x, t; y, t + s) = L(x + c, t; y + c, t + s).

  3. (Flip symmetry)
                                                       d
                                    L(x, t; y, t + s) = L(−y, −s − t; −x, −t).

  4. (Skew stationarity)
                              d
             L(x, t; y, t + s) = L(x + ct, t; y + ct + s
… [3854 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:42:47</summary>

````text
<current_time_reminder>It is 2026-12-13 17:42:47 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:43:04</summary>

**Evaluating path-scaling extension**

**Deriving critical shear law**

</details>

#### Astra — 2026-12-13 17:43:09 UTC

The field limit also appears to determine the path fluctuations. I’m adding the argument for convergence of the rescaled geodesics, including a check that excursions outside the two endpoint columns vanish. That matters for undirected FPP, where a minimizing path can move backward.

<details><summary>Reasoning summary — 2026-12-13 17:43:27</summary>

**Simplifying the path proof**

**Formulating the robust theorem**

</details>

*Tool call — 2026-12-13 17:43:35*

````text
exec
await eval(load("k"))(`mv src/10.tex src/11.tex; sed -n '/^\\\\subsection{Evolution from a profile}/,$p' src/09.tex >tail.tex; sed -i '/^\\\\subsection{Evolution from a profile}/,$d' src/09.tex; echo 'Original note split'; tail -5 src/09.tex; head -2 tail.tex`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Original note split

\begin{proof}[Proof of Theorem~\ref{th:lattice}]
By Lemma~\ref{lem:tight} it suffices to identify any subsequential limit. Stationarity and independence on disjoint time intervals were checked in Section~\ref{sec:compact}. Lemmas~\ref{lem:parabola} and~\ref{lem:tube} supply the composition law, geometry and local dependence. Proposition~\ref{prop:current} supplies the Brownian hypotheses. Theorem~\ref{th:identify} identifies the limit as the directed landscape. All estimates were uniform in~$\theta$. Taylor's formula with~\eqref{eq:normalize} gives the stated parabolic correction and hence~\eqref{eq:airy}--\eqref{eq:variance}.
\end{proof}

\subsection{Evolution from a profile}


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:43:35</summary>

````text
<current_time_reminder>It is 2026-12-13 17:43:35 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:44:14*

````text
exec
let s=await eval(load('kr'))('tail.tex')
await eval(load("kf"))('src/10.tex',String.raw`\section{Profiles, paths and directions}\label{sec:consequences}

We finish with three consequences of the joint convergence. Throughout this section we assume the lattice hypotheses of Theorem~\ref{th:lattice} and use the coordinates~\eqref{eq:coord}.

`+s.replace('For example, let','Let').replace('Under the assumptions of Theorem~\\ref{th:lattice}, jointly with','Jointly with')+String.raw`
\subsection{The paths of almost optimal trips}

Let~$u_n,v_n$ be deterministic sites tending in scaled coordinates to~$(x,s),(y,t)$ with~$s<t$. Given~$\eps_n\downarrow0$, include every walk~$\pi$ from~$u_n$ to~$v_n$ with
\begin{equation}\label{eq:neargeo}
 T(\pi)\le T(u_n,v_n)+\eps_n b n^{1/3}\,.
\end{equation}
Let~$G_n$ be the union of their scaled vertex sets. This is almost surely a finite set. Indeed for any fixed start the point estimate and positivity of the time constant give a linear lower bound on the cost to every sufficiently distant site, by summability. Edge weights are nonnegative.

\begin{corollary}\label{cor:path}
Jointly with~\eqref{eq:main}, $G_n$ converges in law in Hausdorff distance to the graph of the directed landscape geodesic from~$(x,s)$ to~$(y,t)$. This holds jointly for finitely many deterministic pairs. For any measurable selection of the walks in~\eqref{eq:neargeo}, the transverse coordinates at first hits of successive columns, linearly interpolated and with time rescaled affinely to~$[s,t]$, converge in law in the uniform topology to the geodesic.
\end{corollary}

\begin{proof}
Write~$u=u_n,v=v_n$. For any visit~$w$ on a walk in~\eqref{eq:neargeo}, add the rewards of the prefix and suffix. Their sum in scaled units is at least~$K^{(n)}(u,v)-\eps_n$, where we use the lattice sites to denote their scaled coordinates. This is bounded below in probability. If~$u_1\le w_1\le v_1$, apply~\eqref{eq:walk} at~$m=n$ from~$u$ and into~$v$. The scaled transverse coordinates of all these visits are bounded in probability, uniformly over the walks. For visits within~$\delta n$ columns of~$u$ inside this range, apply the prefix bound at~$m=\lfloor\delta n\rfloor$ instead. For each fixed small~$\delta>0$ this gives
\begin{equation*}
 \sup_{0\le w_1-u_1\le\delta n}|x(w)-x(u)|
       \le \delta^{1/3} Z_{n,\delta}\,,
\end{equation*}
where the variables on the right after removal of~$\delta^{1/3}$ are tight uniformly for~$n\delta\ge2$. The same holds at the other end.

To treat excursions outside the strip, at every return to the initial column apply~\eqref{eq:walk} to the prefix with~$m=1$. The suffix bound at scale~$n$ shows that the return is within~$O_{\PP}(n^{1/3})$ sites of~$u$ and the raw cost up to that return is~$O_{\PP}(n^{1/3})$. By nonnegativity this bounds the cost to each preceding visit. Summing the point estimate over sites at distance at least~$D n^{1/3}$ from~$u$ bounds all these visits within~$O_{\PP}(n^{1/3})$ in both physical coordinates. Indeed the probability that any such distance costs less than half its time constant tends to zero. Use the reversed argument at~$v$. This accounts for all visits outside the strip.

Couple~\eqref{eq:main} to hold almost surely, retaining the conditional laws of the environments. On compact sets away from the endpoint times every visit satisfies
\begin{equation*}
 0\le K^{(n)}(u,v)-K^{(n)}(u,w)-K^{(n)}(w,v)\le\eps_n\,.
\end{equation*}
The limiting difference vanishes exactly on the geodesic graph. Indeed the landscape admits geodesics simultaneously between all pairs and almost surely has a unique one for the fixed outer pair~\cite[Theorem~1.7 and Lemma~13.2]{DOV}. Equality allows concatenation at the intermediate point. By compactness the limiting difference is strictly positive uniformly off every neighborhood of this graph. The bounds above allow restriction to bounded transverse windows with arbitrarily high probability and then passage to the endpoint times by taking~$\delta\downarrow0$. Thus the maximal distance of a visit to the graph tends to zero in probability. Every walk visits every intervening column. Uniform continuity of the limiting geodesic gives the reverse Hausdorff bound and the assertion for first hits.
\end{proof}

\subsection{The angular scale}

Write~$K^{(n)}_\theta$ when comparing slopes, using the same edge weights for all of them. For two sequences~$\theta,\theta'\in[-1,1]$ set
\begin{equation*}
 c_n=\frac{n^{1/3}(\theta'-\theta)}{a_\theta}\,.
\end{equation*}

\begin{corollary}\label{cor:angles}
If~$c_n\to c\in\R$, the pair~$(K^{(n)}_\theta,K^{(n)}_{\theta'})$ converges jointly to~$(\LL,\LL_c)$, where
\begin{equation}\label{eq:shear}
 \LL_c(x,s;y,t)=\LL(x+cs,s;y+ct,t)+2c(y-x)+c^2(t-s)\,.
\end{equation}
If~$|c_n|\to\infty$, the two fields converge to independent directed landscapes.
\end{corollary}

\begin{proof}
In the first case, a point~$(x,s)$ in the second chart has first-chart coordinates~$((a_{\theta'}/a_\theta)x+c_n s,s)$. The ratio of the two height units tends to one, as does that of the transverse units. The change in supporting functional divided by~$b_{\theta'}n^{1/3}$ converges to the last two terms of~\eqref{eq:shear} by Taylor's formula and~\eqref{eq:normalize}. Local uniform tightness handles interpolation.

In the second case consider finite lists of crossings with both times strictly positive or both strictly negative. For fixed large~$\rho$, approximate each by a strip crossing restricted to a tube as in Lemma~\ref{lem:tube}. Use the original common lattice environment. All the tubes in one chart are disjoint from all those in the other for sufficiently large~$n$. Indeed the separation of their center lines, divided by~$n^{2/3}$, tends to infinity uniformly on common columns away from time zero. Hence the two restricted lists are independent. Send~$n$ to infinity and then~$\rho$ to infinity, using the strip comparison and the error bound in Lemma~\ref{lem:tube}. In any subsequential joint limit th
… [576 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.0 seconds
Output:



LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.
Output written on landscape.pdf (27 pages, 489039 bytes).
Pages:           27
File size:       489039 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:44:16</summary>

````text
<current_time_reminder>It is 2026-12-13 17:44:16 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:44:19 UTC

The path argument covers every walk whose excess cost is \(o(n^{1/3})\), including ties. I also get an angular prediction. Slopes differing by order \(n^{-1/3}\) see a shear of the same landscape. Farther apart on that scale, they see independent landscapes. Both deductions use the same lattice estimates as the main result.

*Tool call — 2026-12-13 17:44:22*

````text
exec
await eval(load("k"))(`tail -10 out/build.txt; grep -n -E 'Warning|Overfull|Underfull' out/landscape.log; pdftotext -layout -f 1 -l 1 out/landscape.pdf - |tail -14;grep 'Label' out/landscape.aux|tail -1; ls /home/scott/FPP-exponents/endpoint/checks/limit/`)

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
928:Underfull \hbox (badness 2050) in paragraph at lines 1138--1141
944:LaTeX Warning: Label(s) may have changed. Rerun to get cross-references right.
                                                               bθ n1/3
Interpolate linearly in the transverse coordinates on each pair of columns and then in the column
times at fixed transverse coordinates.
Theorem A (Planar passage times). Assume the lattice estimates of Section 7.1. With the positive
continuous units aθ , bθ in (7.11),
                                      K (n) =⇒ L                                           (1.3)
in law for local uniform convergence on {(x, s; y, t) ∈ R4 : s < t}. This holds along every
deterministic sequence θ = θn ∈ [−1, 1].
   By the lattice symmetries these charts cover every direction. A larger reward means a faster
trip. Subtracting the tangent leaves the curvature visible. In the units (1.1) the deterministic
contribution (ℓθ − g)(v − u)/(bθ n1/3 ) tends to −(y − x)2 /(t − s).

                                                     1
build.sh
out
program.md
refs
src
tail.tex
tests

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:44:22</summary>

````text
<current_time_reminder>It is 2026-12-13 17:44:22 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:44:27*

````text
exec
await eval(load("k"))(`cd out; cp landscape.aux /home/scott/FPP-exponents/endpoint/checks/limit/out/prev.aux; nice -n 12 pdflatex -interaction=nonstopmode -halt-on-error -file-line-error landscape.tex >pass.txt; diff -u prev.aux landscape.aux|head -24;grep -nE 'Warning|Overfull|Underfull' landscape.log;pdftotext -layout landscape.pdf full.txt;sha256sum landscape.{tex,pdf};python3 ../../book/tests/pdfcheck.py landscape.pdf`,620)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

1018:Underfull \hbox (badness 2050) in paragraph at lines 1138--1141
b5c3f1fa81c94f8890e58614dae6a57fba88decc28399171b7b9305aa1a1c07a  landscape.tex
541588a87bef59fc090407a5aa07139d9f083e3b3ecc032d135d91b4ace32b51  landscape.pdf
landscape.pdf 27 pages, 178 named destinations, Counter({'good': 250, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (19, 'lengths.'), (23, 'y'), (25, 'holds at the other end.'), (26, 'therefore independent.')]
Possible artifacts []
p2 links to sections [24]
short pages [(27, 19)]
bad links []

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:44:28</summary>

````text
<current_time_reminder>It is 2026-12-13 17:44:28 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:44:47</summary>

**Adding §6.4 DL verification**

**Checking local approximants**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:44:58</summary>

**Defining mesh \(\mathcal T_n\)**

**Constructing rounded mesh paths**

</details>

*Tool call — 2026-12-13 17:45:00*

````text
exec
await eval(load('k'))(`p=refs/1812.00309.txt;sed -n '2682,2706p;2776,2809p;3418,3435p' $p;grep -n 'Corollary 10.7' "$p" |head `,1280)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Proposition 10.5. Let

                                                                            (x − y)2
                                K(x, t; y, t + s) = L(x, t; y, t + s) +
                                                                               s
denote the stationary version of the directed landscape. For two points ui = (xi , ti ; yi , ti + si ),
i = 1, 2, let

        ξ = ξ(u1 , u2 ) = ||(x1 , y1 ) − (x2 , y2 )||, τ = τ (u1 , u2 ) = ||(t1 , t1 + s1 ) − (t2 , t2 + s2 )||.

Then for any b ≥ 2, ǫ ≤ 1 and u1 , u2 ∈ Kbǫ with τ ≤ ǫ3 /b3 , we have that
                                                                                    
                  |K(u1 ) − K(u2 )| ≤ C τ 1/3 log2/3 (τ −1 ) + ξ 1/2 log1/2 (4bξ −1 ) ,

                                                                           3/2
with a random constant C satisfying P(C > m) ≤ cb10 ǫ−6 e−dm                     , where c, d are universal constants.

   In the proof, the constants c, d may change from line to line.
                                              ǫ with s = s , t = t , we have
Proof. Lemma 10.4 implies that for u1 , u2 ∈ K2b      1   2 1     2

                                                                                   2
                                    P(|K(u1 ) − K(u2 )| ≥ ℓξ 1/2 ) ≤ ce−dℓ .                                         (104)


where Ck satisfies the following tail bound for m > c1 :
                                                                     k      3/2                      3/2
                     P(Ck > m log2/3 (2k b)) ≤ cb10 26k e−d log(2 b)m             ≤ c2−k e−dm                 (108)

Now for points u1 = (x1 , t1 ; y1 , t1 + s1 ), u2 = (x2 , t2 ; y2 , t2 + s2 ) ∈ B with

                                       b||u1 − u2 ||1/3 ≤ min(s1 , s2 , 1)/2                                  (109)

the bound (107) applies to the pair u1 , u2 either for k = 1 or for some k with 2−k ≤ s1 ∧ s2 ≤ 21−k .
Therefore for all u1 , u2 ∈ B satisfying (109) we have

 |K(u1 ) − K(u2 )| ≤ C ′ ||u1 − u2 ||1/3 log4/3 ||u1 − u2 ||−1 , where C ′ = sup Ck log−2/3 (2k b). (110)
                                                              
                                                                                           k

The constant C ′ satisfies the same tail bound as C by (108) and a union bound. Now, as long
as m0 was chosen large enough, for every point v = (x, t; y, t + s) ∈ B, there is a point u =
(x′ , t′ ; y ′ , t′ + s′ ) ∈ D such that

                               b||v − u||1/3 ≤ min(s, s′ , 1)/2,      and s′ ≥ s/2.

The inequality in (110) then applies with v = u1 , u = u2 . Combining this with the bound on |K(u)|
in (106) bounds |K(v)|, proving the lemma.

   As a corollary of Proposition 10.6, we can get uniform control over the whole directed landscape.
This follows immediately from a union bound.

Corollary 10.7. There exists a random constant C satisfying
              
… [1833 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:45:00</summary>

````text
<current_time_reminder>It is 2026-12-13 17:45:00 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:45:09 UTC

I’m checking the criterion in the reverse direction against the known directed landscape. This gives a way to test the assumptions independently of the lattice manuscript and to establish the determinant identities for the KPZ fixed point itself.

*Tool call — 2026-12-13 17:45:38*

````text
exec
let s=String.raw
await eval(load("kpatch"))(2,[
 [s`For constants~$c,C,\omega>0$, any~$t>0$`,s`For constants~$c,C,\omega>0$ and~$\kappa>1$, any~$t>0$`],
 [s`C\exp(-c v^{3/2})\,,\label{eq:high}`,s`C\exp(-c v^\kappa)\,,\label{eq:high}`],
 [s`The norm includes the supremum. The exponent~$3/2$ in~\eqref{eq:high} can be replaced by any exponent greater than one.`,s`The norm includes the supremum.`],
 [s`Outside probability~$C\exp(-c v^{3/2})$ we have`,s`Outside probability~$C\exp(-c v^\kappa)$ we have`]
])
await eval(load("kpatch"))(8,[[s`this implies~\eqref{eq:high}.`,s`this implies~\eqref{eq:high} with~$\kappa=3/2$.`]])
await eval(load('kf'))('src/06.tex',String.raw`
\subsection{The martingales for the KPZ fixed point}\label{sec:converse}

For completeness we check that the hypotheses used to derive the determinant martingales hold for the landscape itself. This also gives an identity for the KPZ fixed point independent of the application to lattice passage times.

\begin{corollary}\label{cor:intrinsic}
For the KPZ fixed point~$h_t=\mathfrak h_t(f)$ from a finite maximum of narrow wedges, the processes~\eqref{eq:minors} are martingales for every pair of positive parameter lists of equal length.
\end{corollary}

\begin{proof}
Take~$K=\LL$. Stationarity, independent increments and composition hold by~\cite[Definition~1.4 and Lemma~10.2]{DOV}. For independence of whole time intervals one can refine a finite family of increments at all its endpoint times and use composition. The modulus and shape bounds of~\cite[Proposition~10.5 and Corollary~10.7]{DOV} give~\eqref{eq:high}--\eqref{eq:regular}. In detail, by scaling and translation take~$t=1$, $I=[0,1]$ in the first two bounds. After addition of~$(x-y)^2/q$ the absolute value at duration~$0<q\le1$ is at most~$C V\log^2(2+|y|)$, with~$\PP(V>z)\le C\exp(-c z^{3/2})$. Absorb half the parabola to bound the remaining supremum by~$C(1+V)^{5/4}$, giving~$\kappa=6/5$. For~\eqref{eq:regular} take any~$\gamma<1/2$ and sum the modulus estimates on growing boxes. Their probability prefactor grows only polynomially in the box size.

By flip symmetry in~\cite[Lemma~10.2]{DOV}, negating the backward minimum and reflecting space gives a forward evolution from Brownian data. Brownian invariance~\cite[Theorem~4.5(ii)]{MQR} gives~\eqref{eq:invariant}. The mean~$m(t)=-\E[\K_t^*B(0)]$ is additive by composition, invariance of the increments and independence of the next slab. Scaling gives~$m(t)=t^{1/3}m(1)$, hence~$m(t)=0$. For drift~$d$, complete the square in~$-z^2/t-dz$. The process~$\LL(0,0;z,t)+z^2/t$ is stationary, and recentering Brownian motion at~$-dt/2$ changes the mean by zero. This proves~\eqref{eq:current}.

We verify local dependence using the coupling with Brownian last-passage percolation in~\cite[Theorems~1.5, 1.7 and~1.8]{DOV}. First, except with probability~$C_p\rho^{-p}$, every landscape geodesic from~$x\in I$ to~$|y-x|\le\rho t^{2/3}$ over duration~$t$ stays within~$C\rho t^{2/3}$ of~$x$. Again take~$t=1$ and~$I=[0,1]$. At a visit~$z$ the sum of the two parabolic terms is at most~$-|z-x|^2$, whereas the direct term is at least~$-\rho^2$. The three errors together are bounded by~$C V\log^2(2+\rho+|z|)$ by the same shape theorem. On~$V\le\rho$ this excludes~$|z-x|>C_1\rho$ for a large fixed~$C_1$.

For the given finite list take the Brownian approximation with index~$n$. The paths converge uniformly to the corresponding geodesics in the coordinates of~\cite[Theorem~1.8]{DOV}. On Brownian line~$i$ at horizontal position~$u$ the transverse coordinate is~$(i+nu)/(2n^{2/3})$. Restrict paths to twice the tubes above, and their jump positions to a common finite mesh including all endpoint abscissae. The normalized maxima over these paths are increasing functions of the independent Brownian increments on the mesh intervals of each line. Label each increment by its midpoint in transverse coordinates. Such paths exist for large~$n$ and fine mesh by following the rounded linear interpolation of the endpoint lines.

For sufficiently large~$n$ the full rewards approximate the listed landscape values and the maximizing paths approximate their geodesics, with simultaneous error probability as small as desired. For this fixed~$n$, on the event that the maximizing paths lie within the tubes with room to spare, rounding the jumps in order to the mesh costs arbitrarily little in probability by continuity of finitely many Brownian paths. The restricted values never exceed the unrestricted ones. Thus, taking the reward errors below~$\eps/2$ and the total approximation error probability below~$\eps$, we obtain~\eqref{eq:local}--\eqref{eq:approx}. The only additional failure on each interval~$I$ is the landscape excursion already estimated. Proposition~\ref{prop:minors} applies.
\end{proof}`,true)
await eval(load("k"))('bash build.sh|head -6')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:




Output written on landscape.pdf (28 pages, 496311 bytes).
Pages:           28
File size:       496311 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%
\contentsline {subsection}{\numberline {1.2}How to recognize the limit}{2}{subsection.11}%

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:45:40</summary>

````text
<current_time_reminder>It is 2026-12-13 17:45:40 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:45:49*

````text
exec
await eval(load('k'))(`p=out/landscape.tex; wc -lwm $p;grep -nE 'Warning|Overfull|Underfull' out/landscape.log; pdftotext -layout -f 28 -l 28 out/landscape.pdf - |tail -28; ruby -v 2>/dev/null || true;which pdftoppm; ls -d /home/scott/FPP-exponents/endpoint/checks/limit/out*; cd /home/scott/FPP-exponents/endpoint; grep -nE 'planar|growth|version|archive/' checks/registry.py |head -27`,940)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1123)
Total output lines: 40

  1175  11022 100061 out/landscape.tex
928:Underfull \hbox (badness 2050) in paragraph at lines 1158--1161
References                                                                                          28


[DZ]    D. Dauvergne and L. Zhang, Characterization of the directed landscape from the KPZ fixed point.
        arXiv:2412.13032v3.

[MQR] K. Matetski, J. Quastel and D. Remenik, The KPZ fixed point, Acta Math. 227 (2021), 115–203.
      arXiv:1701.00018v3.

[P]     Fluctuations and curvature in planar first-passage percolation. Companion manuscript, version
        of 13 December 2026, 129 pp. The PDF has SHA-256 digest 6d5fd0f120996524cd9002a6b80b86eb
        32b7694d6264949584b9e3b9dc49da5d.
ruby 3.0.2p107 (2021-07-07 revision 0db68f0233) [x86_64-linux-gnu]
/usr/bin/pdftoppm
/home/scott/FPP-exponents/endpoint/checks/limit/out
12: ('growth','Two sources and the fluctuation scale. The 28-page rewrite of the upper bound under Assumption A in dimension two. The version pinned for Lean is v2.'),
17: ('planar',"Fluctuations and curvature in planar first-passage percolation. The corrected 129-page second draft includes the expanded matching and exchange proofs in Sections 24–31."),
82:    folder=archive/b
119:        if i==1 and not m and name0=='shears': version=2
120:        elif m:version=int(m[2])
123:            version=int(mv[1]) if mv else 1
124:        editions.append(dict(paper=name0,version=version,batch=label,pdf='archive/'+b+'/'+name,
125:            tex='archive/'+b+'/'+side,pdf_sha256=e['sha256'],tex_sha256=pd[side]['sha256'],
127:    batches[label]=dict(folder='archive/'+b,submitted_utc=date(b),manifest_sha256=j['manifest_sha256'],
132:for items in groups.values():items.sort(key=lambda e:e['version'],reverse=True)
133:assert len(editions)==len(set((e['paper'],e['version']) for e in editions))
155:        out(f"| [{e['paper']…183 tokens truncated…planar scalar upper bound begin with {ref('growth')} or its {ref('growth','tex')} source. The [source map](GROWTH.md) compares all 21 numbered results with the earlier text. The [formalization input](../paper/growth.tex) is pinned separately in [paper/SHA256SUMS](../paper/SHA256SUMS). Its copy in this archive is [growth v2]({next(e['tex'] for e in groups['growth'] if e['version']==2)}).")
166:out(f"- For the square lattice begin with {ref('planar')} or its {ref('planar','tex')} source. This paper presents the proposed proof of one-third fluctuations and positive curvature under the useful-law and exponential moment hypotheses. The [source map for Sections 24–31](PLANAR.md) lists all 47 revisions requested for proof checking. A [note on proof simplifications](SIMPLIFICATIONS.md) gives shorter arguments for Planar v2 and v3. The [separate lattice pins](../paper/lattice/SHA256SUMS) identify the inputs to the formalization.")
167:out('- **[Corrections to archived v
… [903 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:45:49</summary>

````text
<current_time_reminder>It is 2026-12-13 17:45:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:45:53*

````text
exec
await eval(load('k'))(`p=out/landscape.tex; python3 ../book/tests/textlint.py "$p"|tr '\\n' ' '|sed 's/punc /\\npunc /g'|tail -40; sed -n '30,48p' /home/scott/.codex/skills/latex-math-writing/references/writing-rules.md; head -25 ../book/tests/pagemap.py`,1510)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

Warning: truncated output (original token count: 1659)
Total output lines: 68


punc landscape 113 constant. Use the scaled coordinates -- v_1}{a_\theta n^{2/3}},\frac{v_1}{n}\right) -- and the reward 
punc landscape 125 theta,b_\theta$ in~\eqref{eq:units}, --   K^{(n)}\ \Longrightarrow\ \LL -- in law for local uniform convergence on~$\{(x 
punc landscape 136 arest{\theta n+a_\theta n^{2/3}y})$, --         \ \Longrightarrow\ -\mathcal A_2(y) -- locally uniformly in~$y$, with linear interpo 
punc landscape 202 locations~$z_1,\ldots,z_N$, and form -- _{x,y}\text{ coordinatewise nondecreasing.} -- Except with probability~$\eps$, $S\le K_t+\ep 
punc landscape 214 (x)+dx$. We assume, for every~$t>0$, -- [\K_t^* B_d(0)]&=t d^2/4\qquad (|d|\le d_0) -- for some~$d_0>0$. The first identity concerns 
punc landscape 244 \le t\le T$ belong to a common class -- k,k+1])}\le A(1+|k|)^m\quad(k\in\Z)\right\} -- for some finite random~$A\ge1$. Each such cla 
punc landscape 313 n the three complex parameters, with --  \lim_{R\to\infty}G_R=G^0+L(\lambda)+H(\mu) -- for analytic functions~$L,H$ vanishing at zer 
punc landscape 388 ion} and Proposition~\ref{prop:one}, -- ambda^3+\mu^3)/3\big)\,Z_{\lambda,\mu}(h_t) -- is a martingale for~\eqref{eq:evolution}. It  
punc landscape 478 t follows from~\eqref{eq:ratio} that -- ac{H^\pm_\nu(h(x)+b)}{H^\pm_\alpha(h(x)+b)} -- exists in~$(0,\infty)$. In fact the log error 
punc landscape 514 ij}=Z_{ij}(G)$, $U_*=Z_*(G)$ we have -- ]\big|        \le C_A\epsilon_A(r)\Var[U_*] -- for small~$r$, independently of the number of 
punc landscape 557  points~$y$ in that interval compute -- x-y|\le r}}\{h(x)+S(x,y)\}-h(y),-d,d\right) -- with~$S$ from~\eqref{eq:local} at~$\rho=r\tau 
punc landscape 593 every test, including the reference, -- \limsup\|Z(G)-Z(g)\|_{L^2}\le C_{A,p}\tau^p -- for arbitrary~$p$ by starting with a larger p 
punc landscape 603 s of the same length~$k$ the process -- )\right)        \det[Z_{ij}(h_t)]_{i,j=1}^k -- is a continuous martingale. 
punc landscape 788 $ on bounded intervals. The variable -- thfrak g(z)|\qquad (z\in\Z^2\setminus\{0\}) -- has a uniform stretched exponential tail. Her 
punc landscape 803 eta(v-u)$ and~$|w|\le u_* l$ satisfy -- 2+\frac{Y(u)+Y(v)}{s^{2/3}}\right)\right)^C -- for a fixed~$u_*>0$. This follows from~\cite[ 
punc landscape 812 ta=\theta_q$. Moreover the variables -- (i)-F_{N,q}(j)|}{\sqrt{|i-j|}}\quad(i\ne j) -- have uniform stretched exponential tails. 
punc landscape 820 For an integer~$n=k^{20}$ set -- a}/L\rceil\,,\qquad  N=mL\,,\quad M\le m<2M -- with a fixed~$0<\zeta<1/100$. There exist~$a_ 
punc landscape 874 ible~$N,q$ and integer origin~$j_0$, -- }{b n^{1/3}}        \ \Longrightarrow\ B(x) -- in the topology of local uniform convergence. 
punc landscape 883 limiting vector~$V$ the expectations -- E\big[\min\{u,V_1-c_1,\ldots,V_j-c_j\}\big] -- with those for the Brownian vector, for arbit 
punc landscape 906 anges the reward i
… [3189 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:45:53</summary>

````text
<current_time_reminder>It is 2026-12-13 17:45:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:46:06*

````text
exec
let s=String.raw
await eval(load('kpatch'))(6,[[s`of equal length.
\end{corollary}`,s`of equal length. In particular, for independent~$\mathcal A_2$ and~$B$ and real~$\lambda,\mu>0$,
\begin{equation}\label{eq:airytest}
 \E\left[\exp\left((\lambda+\mu)\sup_y
  \{\mathcal A_2(y)-y^2-X_{\lambda,\mu}(y)\}\right)\right]
   =\exp\big((\lambda^3+\mu^3)/3\big)\,.
\end{equation}
\end{corollary}`],[s`Proposition~\ref{prop:minors} applies.
\end{proof}`,s`Proposition~\ref{prop:minors} applies. For~\eqref{eq:airytest} take a single test, time one, and a wedge of height zero at zero. Its initial test value is~$1/(\lambda+\mu)$, and the time-one profile has law~$\mathcal A_2(y)-y^2$ by~\cite[(4.14)]{MQR}.
\end{proof}`]])
await eval(load('k'))(`p=out/landscape.tex; python3 ../book/tests/textlint.py "$p" |tail -8; python3 -c 'from PIL import Image;print(Image.__version__)'`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


punc landscape 906 anges the reward in~$L^p$ by at most -- p(1+R)^C\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big) -- with the power of~$1+R$ independent of~$p$. S
punc landscape 916 ent from \emph{either} start at most -- 
 C(R+z)l^{2/3} -- outside probability~$C\exp(-c z^\omega)$ for~
punc landscape 938 e probability at most~$C\exp(-c k)$, -- {2/3}-c k^{1/3}\frac{|x-y|}{t^{2/3}}\right) -- for every such walk with transverse endpoints
punc landscape 945 st allowed~$k$. This gives the bound --  t^{1/3}-c|x-y|^2/t
       \qquad(0<q\le t) -- simultaneously for all the indicated starts a
punc landscape 1050  variable tail parameter, this gives -- (x_i,0;y_k,r/n)
     \le Z-(|d|+2)|y_k-x_i| -- for all~$k$, with~$Z$ bounded in every~$L^p$ 
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    from PIL import Image;print(Image.__version__)
    ^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'PIL'

1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:46:06</summary>

````text
<current_time_reminder>It is 2026-12-13 17:46:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:46:17*

````text
exec
await eval(load('k'))(`command -v montage || true; command -v convert || true;find ../book -maxdepth 3 -iname "*pdf*" |head -12; ls -a ../book/tests; command -v gs;head -18 src/01.tex`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

/usr/bin/montage
/usr/bin/convert
../book/long/out/test.pdf
../book/tests/pdfcheck.py
../book/freeze/v3/planar.pdf
../book/freeze/v2/planar.pdf
../book/freeze/v1/planar.pdf
../book/edit/pre47/planar.pdf
../book/edit/out/planar.pdf
../book/out/pagemap/planar.pdf
../book/out/firstpage.pdf
../book/out/planar.pdf
../book/out/test.pdf
../book/out/pdfcheck1
.
..
__pycache__
check_local_logic.py
guide.py
notation.py
overlaplint.py
pagemap.py
pdfcheck.py
textlint.py
/usr/bin/gs
\begin{abstract}
We give a criterion for a random metric in one space dimension to be the directed landscape. The main inputs are invariance of Brownian increments, the mean height change at small slopes and a local approximation by increasing functions of independent variables. The proof uses Brownian hitting probabilities. A change at one point of a barrier separates into a left and a right factor, giving martingales for determinants of these probabilities. We apply the criterion to undirected first-passage percolation on the square lattice, conditional on the estimates specified in Section~\ref{sec:precise}. They imply convergence of the full passage field, in characteristic coordinates, to the directed landscape. In particular the limiting one-point fluctuation of the passage time has the reflected GUE Tracy--Widom law.
\end{abstract}

\section{Introduction}\label{sec:intro}

Consider a long trip across a random medium in the plane. How much does its duration change if we move the departure point, or the destination, or both? We study all these changes in the same environment. The limiting object in our conditional theorem is a single random continuous function, the directed landscape~$\LL$ of Dauvergne, Ortmann and Vir\'ag~\cite{DOV}.

Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights of law~$\nu$. Write~$T(u,v)$ for the minimum total weight from~$u$ to~$v$. Let~$\mathfrak g$ denote the time constant, given at lattice points by~$\mathfrak g(z)=\lim_{k\to\infty}k^{-1}\E[T(0,kz)]$ and extended by homogeneity and continuity. Put~$g(\theta)=\mathfrak g(1,\theta)$.

The companion manuscript~\cite{P} considers a finite exponential moment and mass at the minimum of the support strictly below the ordinary bond percolation threshold if the minimum is zero, or the oriented threshold otherwise. The implication proved here takes as hypotheses the estimates from that manuscript listed in Section~\ref{sec:precise}. They include a comparison with Brownian boundary data in long strips. The proof of the continuum criterion, Theorem~\ref{th:identify}, is independent of those estimates.

For a slope~$|\theta|\le1$ let~$\ell_\theta(z)=g(\theta)z_1+g'(\theta)(z_2-\theta z_1)$ be the tangent to the time constant. Use the scaled coordinates
\begin{equation}\label{eq:coord}
 (x,s)=\left(\frac{u_2-\theta u_1}{a_\theta n^{2/3}},\frac{u_1}{n}\right),\qquad
 (y,t)=\left(\frac{v_2-\theta v_1}{a_\th
… [64 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:46:17</summary>

````text
<current_time_reminder>It is 2026-12-13 17:46:17 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:46:37</summary>

**Checking endpoint assumptions**

**Revising lattice assumptions**

</details>

*Tool call — 2026-12-13 17:47:01*

````text
exec
let s=String.raw,f=eval(load('kpatch'))
await f(1,[
 ['We give a criterion for a random metric in one space dimension to be the directed landscape.', 'We give a criterion for a random directed metric in one space dimension to have the law of the directed landscape.'],
 ['A change at one point of a barrier separates into a left and a right factor, giving martingales for determinants of these probabilities.', 'A change at one point of a barrier separates into a left and a right factor. This gives a family of determinant martingales for the KPZ fixed point.'],
 ['The limiting object in our conditional theorem is a single random continuous function,','The random function that records their joint limit is'],
 [s`Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights of law~$\nu$.`,s`Give the unoriented nearest-neighbor edges of~$\Z^2$ independent, identically distributed nonnegative weights~$\tau_e$ of law~$\nu$.`],
 [s`The companion manuscript~\cite{P} considers a finite exponential moment and mass at the minimum of the support strictly below the ordinary bond percolation threshold if the minimum is zero, or the oriented threshold otherwise. The implication proved here takes as hypotheses the estimates from that manuscript listed in Section~\ref{sec:precise}.`,s`The companion manuscript~\cite{P} studies laws with a finite exponential moment. It assumes the atom at the minimum of the support lies below the ordinary bond percolation threshold if that minimum is zero, and below the oriented threshold otherwise. Here we assume the estimates of that manuscript listed in Section~\ref{sec:precise}.`],
 [s`{u_1}{n}\right),`,s`{u_1}{n}\right)\,,`],
 [s`{v_1}{n}\right)
\end{equation}
and the reward`,s`{v_1}{n}\right)\,,
\end{equation}
and define the reward by`],
 [s`the positive continuous units~$a_\theta,b_\theta$ in~\eqref{eq:units},
\begin{equation}\label{eq:main}
 K^{(n)}\ \Longrightarrow\ \LL
\end{equation}
in law for local uniform convergence on~$\{(x,s;y,t)\in\R^4:s<t\}$. This holds along every deterministic sequence~$\theta=\theta_n\in[-1,1]$.`,s`the positive continuous units~$a_\theta,b_\theta$ in~\eqref{eq:units}, for every deterministic sequence~$\theta=\theta_n\in[-1,1]$,
\begin{equation}\label{eq:main}
 K^{(n)}\ \Longrightarrow\ \LL\qquad\text{in } C_{\mathrm{loc}}(\R^4_\uparrow)\,,
 \qquad \R^4_\uparrow=\{(x,s;y,t)\in\R^4:s<t\}\,.
\end{equation}
Convergence is in law for the topology of local uniform convergence.`],
 [s`\ \Longrightarrow\ -\mathcal A_2(y)
\end{equation}
locally uniformly in~$y$, with linear interpolation.`,s`\ \Longrightarrow\ -\mathcal A_2(y)\qquad\text{in } C_{\mathrm{loc}}(\R)\,.
\end{equation}
Here we interpolate in~$y$ between lattice sites.`],
 ['At fixed weight law','For a fixed weight law'],
])
await f(2,[
 [s`coordinatewise nondecreasing.}`,s`coordinatewise nondecreasing}\,.`],
 [s`We assume, for every~$t>0$,`,s`We assume that for some~$d_0>0$ and every~$t>0$,`],
 [s`(|d|\le d_0)\label{eq:current}
\end{align}
for some~$d_0>0$. The first`,s`(|d|\le d_0)\,.\label{eq:current}
\end{align}
The first`],
 [s`belong to a common class`,s`belong to the following class for some finite random~$A\ge1$,`],
 [s`(k\in\Z)\right\}
\end{equation}
for some finite random~$A\ge1$. Each such class`,s`(k\in\Z)\right\}\,.
\end{equation}
Each such class`],
])
await f(3,[
 [s`Near zero~$G_R$ converges locally uniformly in the three complex parameters, with`,s`There are analytic functions~$L,H$ vanishing at zero such that, locally uniformly near zero in the three complex parameters,`],
 [s`=G^0+L(\lambda)+H(\mu)
\end{equation}
for analytic functions~$L,H$ vanishing at zero.`,s`=G^0+L(\lambda)+H(\mu)\,.
\end{equation}`],
 [s`By~\eqref{eq:composition} and Proposition~\ref{prop:one},
\begin{equation}\label{eq:mart}`,s`By~\eqref{eq:composition} and Proposition~\ref{prop:one}, the following process is a martingale for the evolution~\eqref{eq:evolution},
\begin{equation}\label{eq:mart}`],
 [s`\,Z_{\lambda,\mu}(h_t)
\end{equation}
is a martingale for~\eqref{eq:evolution}. It has`,s`\,Z_{\lambda,\mu}(h_t)\,.
\end{equation}
It has`]
])
await f(4,[
 [s`It follows from~\eqref{eq:ratio} that`,s`By~\eqref{eq:ratio} the ratios have finite positive limits`],
 [s`\alpha(h(x)+b)}
\end{equation}
exists in~$(0,\infty)$. In fact`,s`\alpha(h(x)+b)}\,.
\end{equation}
In fact`],
 [s`forms`,s`forms`]
].slice(0,2))
await f(8,[
 [s`The exponential moment of the weights and a union bound give the same assertion, using nonnegativity for the lower bound.`,s`The weights have a stretched exponential tail since~$\PP(\tau_e>z)^4\le\PP(T(0,e_1)>z)$ by testing all edges incident to zero. A union bound at threshold~$1+R+z$ over the prescribed paths gives the same assertion with a larger polynomial, using nonnegativity for the lower bound.`]
])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:






````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:47:01</summary>

````text
<current_time_reminder>It is 2026-12-13 17:47:01 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:47:05 UTC

The reverse check gives a separate result. Using [Dauvergne, Ortmann and Virág’s Brownian last-passage coupling](https://arxiv.org/abs/1812.00309), I can derive the determinant martingales for the KPZ fixed point without using the earlier FPP estimates. I’ve included the corresponding explicit identity for the Airy₂ process and an independent Brownian motion.

*Tool call — 2026-12-13 17:47:38*

````text
exec
let s=String.raw,f=eval(load('kpatch'))
await f(5,[
 [s`$U_*=Z_*(G)$ we have`,s`$U_*=Z_*(G)$ we claim that for small~$r$, uniformly in the number of variables,`],
 [s`\Var[U_*]
\end{equation}
for small~$r$, independently of the number of variables.`,s`\Var[U_*]\,.
\end{equation}`],
 [s`For grid points~$y$ in that interval compute`,s`Take~$S$ from~\eqref{eq:local} at~$\rho=r\tau^{-2/3}$. For grid points~$y$ in the output interval set`],
 [s`-d,d\right)
\end{equation}
with~$S$ from~\eqref{eq:local} at~$\rho=r\tau^{-2/3}$. Interpolate`,s`-d,d\right)\,.
\end{equation}
Interpolate`],
 [s`so for every test, including the reference,`,s`so for every test, including the reference, and every~$p<\infty$,`],
 [s`L^2}\le C_{A,p}\tau^p
\end{equation}
for arbitrary~$p$ by starting with a larger power. This estimate`,s`L^2}\le C_{A,p}\tau^p\,.
\end{equation}
Here one starts with a larger power in the exceptional probability. This estimate`],
 [s`For any two lists of the same length~$k$ the process`,s`Any two parameter lists of the same length~$k$ give a continuous martingale`],
 [s`\det[Z_{ij}(h_t)]_{i,j=1}^k
\end{equation}
is a continuous martingale.`,s`\det[Z_{ij}(h_t)]_{i,j=1}^k\,.
\end{equation}`]
])
await f(7,[
 [s`The variable
\begin{equation*}
 |z|^{-1/3}`,s`The following variable has a uniform stretched exponential tail,
\begin{equation*}
 |z|^{-1/3}`],
 [s`{0\})
\end{equation*}
has a uniform stretched exponential tail. Here`,s`{0\})\,.
\end{equation*}
Here`],
 [s`With a single~$Z\ge1$ of uniform stretched exponential tail,`,s`For some fixed~$u_*>0$ and a single~$Z\ge1$ of uniform stretched exponential tail,`],
 [s`\right)\right)^C
\end{equation}
for a fixed~$u_*>0$. This follows`,s`\right)\right)^C\,.
\end{equation}
This follows`],
 [s`Moreover the variables`,s`Both of the following quantities have uniform stretched exponential tails,`],
 [s`}\quad(i\ne j)
\end{equation}
have uniform stretched exponential tails.`,s`}\quad(i\ne j)\,.
\end{equation}`],
 [s`For an integer~$n=k^{20}$ set`,s`For a fixed~$0<\zeta<1/100$ and integers~$n=k^{20}$ set`],
 [s`m<2M
\end{equation}
with a fixed~$0<\zeta<1/100$. There exist`,s`m<2M\,.
\end{equation}
There exist`],
 [s`\Longrightarrow\ B(x)
\end{equation}
in the topology of local uniform convergence. The conclusion`,s`\Longrightarrow\ B(x)\qquad\text{in } C_{\mathrm{loc}}(\R)\,.
\end{equation}
The conclusion`],
 [s`identify for each limiting vector~$V$ the expectations`,s`show that every limiting vector~$V$ has the same values as the Brownian vector for all tests of the form`],
 [s`c_j\}\big]
\end{equation*}
with those for the Brownian vector, for arbitrary~$u,c_i$. Their right derivative`,s`c_j\}\big]\,,\qquad u,c_i\in\R\,.
\end{equation*}
Their right derivative`]
])
await f(8,[
 [s`\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)
\end{equation}
with the power of~$1+R$ independent of~$p$. Start`,s`\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)\,.
\end{equation}
The power of~$1+R$ is independent of~$p$. Start`],
 [s`the two hits have transverse displacement from \emph{either} start at most`,s`outside probability~$C\exp(-c z^\omega)$ for~$z\ge1$ the transverse displacements from \emph{either} start to \emph{either} hit are bounded by`],
 [s` C(R+z)l^{2/3}
\end{equation}
outside probability~$C\exp(-c z^\omega)$ for~$z\ge1$. Here we used`,s` C(R+z)l^{2/3}\,.
\end{equation}
Here we used`],
 [s`With failure probability at most~$C\exp(-c k)$,`,s`With failure probability at most~$C\exp(-c k)$, every such walk with transverse endpoints~$x,y$ and displacement~$z$ satisfies`],
 [s`{|x-y|}{t^{2/3}}\right)
\end{equation}
for every such walk with transverse endpoints~$x,y$ and displacement~$z$. The same`,s`{|x-y|}{t^{2/3}}\right)\,.
\end{equation}
The same`],
 [s`This gives the bound`,s`Simultaneously for all the indicated starts and arbitrary~$y$, this gives`],
 [s`\qquad(0<q\le t)
\end{equation}
simultaneously for all the indicated starts and arbitrary~$y$. After changing`,s`\qquad(0<q\le t)\,.
\end{equation}
After changing`]
])
await f(9,[
 [s`with variable tail parameter, this gives`,s`with variable tail parameter, this gives for all~$k$`],
 [s`(|d|+2)|y_k-x_i|
\end{equation*}
for all~$k$, with~$Z$ bounded`,s`(|d|+2)|y_k-x_i|\,,
\end{equation*}
with~$Z$ bounded`]
])
await eval(load('k'))(`bash build.sh|head -6; python3 ../book/tests/textlint.py out/landscape.tex|head -12;grep 'Underfull' out/landscape.log`)

````
<details><summary>Output</summary>

````text
Script failed
Wall time 0.0 seconds
Output:

Script error:
Error: Missing L^2}\le C_{A,p}\tau^p
\end{equation}
for arbitrary~$p$ by starting with a larger power. This estimate
    at eval (eval at <anonymous> (exec_main.mjs:1:20), <anonymous>:1:163)
    at eval (eval at <anonymous> (eval at <anonymous> (exec_main.mjs:1:20)), <anonymous>:1:55)
    at async eval (eval at <anonymous> (exec_main.mjs:1:20), <anonymous>:1:86)
    at async exec_main.mjs:2:1
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:47:38</summary>

````text
<current_time_reminder>It is 2026-12-13 17:47:38 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:47:42*

````text
exec
await eval(load('k'))(`grep -n -E 'for arbitrary|limsup|references|reference|arbitrary|all~\\$k\\$|m<2M|hypotheses|After changing' src/05.tex src/07.tex src/08.tex src/09.tex|cut -c1-126|tail -21`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

src/05.tex:87: \limsup\PP\left(\sup_{|y|\le L}|G(y)-g(y)|>\eta\right)
src/05.tex:90:Both profiles have the upper bounds needed in~\eqref{eq:tailZ}, deterministically for~$G$ and with the uniform e
src/05.tex:92: \limsup\|Z(G)-Z(g)\|_{L^2}\le C_{A,p}\tau^p
src/05.tex:94:for arbitrary~$p$ by starting with a larger power. This estimate passes~\eqref{eq:reveal} to~\eqref{eq:short}. T
src/05.tex:114:Here the reference discount is bounded below on~$[0,T]$. The sum has bounded expectation by martingale orthogon
src/07.tex:38:For bounded chord slopes, $D(u,v)-T(u,v)$ has a uniform stretched exponential tail. In any time interval of leng
src/07.tex:58: N=mL\,,\quad M\le m<2M
src/07.tex:60:with a fixed~$0<\zeta<1/100$. There exist~$a_0,\beta,c_0>0$ and numbers~$c\le\sigma_n(\theta)\le C$ for~$|\theta
src/07.tex:109:Now let~$n$ be an arbitrary integer tending to infinity. In~\eqref{eq:lengths} and~\eqref{eq:Brownian} use the 
src/07.tex:122:with those for the Brownian vector, for arbitrary~$u,c_i$. Their right derivative at~$u=0$ is~$\PP(V_i>c_i\text
src/08.tex:34:Join the other start to each hit and then follow the old suffix. The support terms add exactly. It remains to bo
src/08.tex:36:For interpolation, on a fixed column use the spatial estimate at grid distances and linearity within a mesh inte
src/08.tex:62:simultaneously for all the indicated starts and arbitrary~$y$. After changing constants this implies~\eqref{eq:h
src/09.tex:15:Use~$\widehat n$ as in Corollary~\ref{cor:BM} in the definitions of~$L,M$. Choose~$r=jL$ nearest to~$nt$ and cho
src/09.tex:82:for all~$k$, with~$Z$ bounded in every~$L^p$ uniformly for large~$n$. Indeed the coefficient of~$|y_k-x_i|$ in t
src/09.tex:107:By Lemma~\ref{lem:tight} it suffices to identify any subsequential limit. Stationarity and independence on disj

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:47:42</summary>

````text
<current_time_reminder>It is 2026-12-13 17:47:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:18*

````text
exec
let s=String.raw
store("ksafeedit",`async edits=>{for(let [n,e] of Object.entries(edits)){let f='src/'+n.padStart(2,'0')+'.tex',t=await eval(load('kr'))(f);for(let [k,u] of e){if(!t.includes(k)){text('MISS '+n+' '+k);continue} t=t.replace(k,u)} await eval(load('kf'))(f,t)}}`)
await eval(load("ksafeedit"))({5:[
 [s`$U_*=Z_*(G)$ we have`,s`$U_*=Z_*(G)$ we claim that for small~$r$, uniformly in the number of variables,`],
 [s`\Var[U_*]`,s`\Var[U_*]\,.`],
 ['for small~$r$, independently of the number of variables.\n',''],
 [s`For grid points~$y$ in that interval compute`,s`Take~$S$ from~\eqref{eq:local} at~$\rho=r\tau^{-2/3}$. For grid points~$y$ in the output interval set`],
 [s`-d,d\right)`,s`-d,d\right)\,.`],
 [s`with~$S$ from~\eqref{eq:local} at~$\rho=r\tau^{-2/3}$. Interpolate`,s`Interpolate`],
 [s`so for every test, including the reference,`,s`so for every test, including the reference, and every~$p<\infty$,`],
 [s`L^2}\le C_{A,p}\tau^p`,s`L^2}\le C_{A,p}\tau^p\,.`],
 ['for arbitrary~$p$ by starting with a larger power. This estimate','Here one starts with a larger power in the exceptional probability. This estimate'],
 [s`For any two lists of the same length~$k$ the process`,s`Any two parameter lists of the same length~$k$ give a continuous martingale`],
 [s`\det[Z_{ij}(h_t)]_{i,j=1}^k
\end{equation}
is a continuous martingale.`,s`\det[Z_{ij}(h_t)]_{i,j=1}^k\,.
\end{equation}`]
],7:[
 [s`The variable
\begin{equation*}
 |z|`,s`We have the uniform stretched exponential tail bound
\begin{equation*}
 |z|`],
 [s` |z|^{-1/3}|T(0,z)-\mathfrak g(z)|\qquad (z\in\Z^2\setminus\{0\})`,s` \PP\big(|T(0,z)-\mathfrak g(z)|>v|z|^{1/3}\big)\le C\exp(-c v^\omega)
 \qquad (z\in\Z^2\setminus\{0\},\,v\ge1)\,.`],
 ['has a uniform stretched exponential tail. Here','Here'],
 [s`With a single~$Z\ge1$ of uniform stretched exponential tail,`,s`For some fixed~$u_*>0$ and a single~$Z\ge1$ of uniform stretched exponential tail,`],
 [s`\right)\right)^C
\end{equation}
for a fixed~$u_*>0$. This follows`,s`\right)\right)^C\,.
\end{equation}
This follows`],
 [s`Moreover the variables`,s`Both of the following quantities have uniform stretched exponential tails,`],
 [s`}\quad(i\ne j)
\end{equation}
have uniform stretched exponential tails.`,s`}\quad(i\ne j)\,.
\end{equation}`],
 [s`For an integer~$n=k^{20}$ set`,s`For a fixed~$0<\zeta<1/100$ and integers~$n=k^{20}$ set`],
 [s`m<2M
\end{equation}
with a fixed~$0<\zeta<1/100$. There exist`,s`m<2M\,.
\end{equation}
There exist`],
 [s`\Longrightarrow\ B(x)
\end{equation}
in the topology of local uniform convergence. The conclusion`,s`\Longrightarrow\ B(x)\qquad\text{in } C_{\mathrm{loc}}(\R)\,.
\end{equation}
The conclusion`],
 [s`identify for each limiting vector~$V$ the expectations`,s`show that every limiting vector~$V$ has the same values as the Brownian vector for all tests of the form`],
 [s`c_j\}\big]
\end{equation*}
with those for the Brownian vector, for arbitrary~$u,c_i$. Their right derivative`,s`c_j\}\big]\,,\qquad u,c_i\in\R\,.
\end{equation*}
Their right derivative`]
],8:[
 [s`\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)
\end{equation}
with the power of~$1+R$ independent of~$p$. Start`,s`\big(|x-x'|^{1/2}+|s-s'|^{1/3}\big)\,.
\end{equation}
The power of~$1+R$ is independent of~$p$. Start`],
 [s`the two hits have transverse displacement from \emph{either} start at most`,s`outside probability~$C\exp(-c z^\omega)$ for~$z\ge1$ the transverse displacements from \emph{either} start to \emph{either} hit are bounded by`],
 [s` C(R+z)l^{2/3}
\end{equation}
outside probability~$C\exp(-c z^\omega)$ for~$z\ge1$. Here we used`,s` C(R+z)l^{2/3}\,.
\end{equation}
Here we used`],
 [s`With failure probability at most~$C\exp(-c k)$,`,s`With failure probability at most~$C\exp(-c k)$, every such walk with transverse endpoints~$x,y$ and displacement~$z$ satisfies`],
 [s`{|x-y|}{t^{2/3}}\right)
\end{equation}
for every such walk with transverse endpoints~$x,y$ and displacement~$z$. The same`,s`{|x-y|}{t^{2/3}}\right)\,.
\end{equation}
The same`],
 [s`This gives the bound`,s`Simultaneously for all the indicated starts and arbitrary~$y$, this gives`],
 [s`\qquad(0<q\le t)
\end{equation}
simultaneously for all the indicated starts and arbitrary~$y$. After changing`,s`\qquad(0<q\le t)\,.
\end{equation}
After changing`]
],9:[
 [s`with variable tail parameter, this gives`,s`with variable tail parameter, this gives for all~$k$`],
 [s`(|d|+2)|y_k-x_i|
\end{equation*}
for all~$k$, with~$Z$ bounded`,s`(|d|+2)|y_k-x_i|\,,
\end{equation*}
with~$Z$ bounded`]
]})
await eval(load("k"))('bash build.sh|head -6; python3 ../book/tests/textlint.py out/landscape.tex|head -15;grep "Underfull" out/landscape.log')

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.2 seconds
Output:





Output written on landscape.pdf (28 pages, 498497 bytes).
Pages:           28
File size:       498497 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%
\contentsline {subsection}{\numberline {1.2}How to recognize the limit}{2}{subsection.11}%
Underfull \hbox (badness 2050) in paragraph at lines 1160--1163

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:28*

````text
exec
store("kpages",`async (start,end=start,sz=640,perrow=2)=>{let r=await tools.exec_command({cmd:"set -eu; cd out; mkdir -p samples; nice -n 12 pdftoppm -scale-to-x "+sz+" -scale-to-y -1 -f "+start+" -l "+end+" -png landscape.pdf samples/page; if [ "+start+" -ne "+end+" ]; then export MAGICK_THREAD_LIMIT=1; nice -n 12 montage $(printf 'samples/page-%02d.png ' $(seq "+start+" "+end+")) -geometry +3+3 -tile "+perrow+"x -background '#c9c9c9' samples/image.png; fi",workdir:load("kroot"),yield_time_ms:10000});if(!r.exit_code) image(await tools.view_image({path:load("kroot")+"/out/samples/"+(start===end?"page-"+String(start).padStart(2,"0"):"image")+".png"}));else text(r)}`)
await eval(load('kpages'))(1,4,650)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:29</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:29 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:32*

````text
exec
await eval(load('kpages'))(5,8,665)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:33</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:36*

````text
exec
await eval(load('kpages'))(9,12,665)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:37</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:37 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:42*

````text
exec
await eval(load('kpages'))(13,16,663)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:42</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:42 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:46*

````text
exec
await eval(load('kpages'))(17,20,657)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:46</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:51*

````text
exec
await eval(load('kpages'))(21,24,667)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:52</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:52 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:48:54*

````text
exec
await eval(load('kpages'))(25,28,673)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:48:55</summary>

````text
<current_time_reminder>It is 2026-12-13 17:48:55 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:49:08*

````text
exec
let j=await eval(load('kw'))({open:['2104.08210','2412.13032','1812.00309','1701.00018'].map(x=>({ref_id:'https://arxiv.org/abs/'+x}))},'long','mainrefs',false)
text(j.split("\n").filter(x=>x.match(/(Authors|Journal reference|arXiv:.*\[|doi.org|\[v\d+\]|abs\/|Submission history)/)).join('\n').slice(0,1930))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

[2104.08210] The scaling limit of the longest increasing subsequence (https://arxiv.org/abs/2104.08210)
citeturn187view0 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2104.08210","lineno":null}); Total lines: 160
L11: Authors:【6†Duncan Dauvergne】, 【7†Bálint Virág】
L19: Cite as:  | 【10†arXiv:2104.08210】 [math.PR]
L20:    | (or 【11†arXiv:2104.08210v4】 [math.PR] for this version)
L21:    | 【12†https://doi.org/10.48550/arXiv.2104.08210†doi.org】 arXiv-issued DOI via DataCite
L22: ## Submission history
L25: 【5†[v1]】 Fri, 16 Apr 2021 16:36:29 UTC (615 KB)
L26: 【14†[v2]】 Mon, 15 Nov 2021 22:36:01 UTC (618 KB)
L27: 【15†[v3]】 Wed, 12 Oct 2022 15:12:16 UTC (619 KB)
L28: [v4] Wed, 18 Nov 2026 18:01:44 UTC (655 KB)
[2412.13032] Characterization of the directed landscape from the KPZ fixed point (https://arxiv.org/abs/2412.13032)
citeturn187view1 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/2412.13032","lineno":null}); Total lines: 166
L11: Authors:【6†Duncan Dauvergne】, 【7†Lingfu Zhang】
L21: Cite as:  | 【10†arXiv:2412.13032】 [math.PR]
L22:    | (or 【11†arXiv:2412.13032v3】 [math.PR] for this version)
L23:    | 【12†https://doi.org/10.48550/arXiv.2412.13032†doi.org】 arXiv-issued DOI via DataCite
L24: ## Submission history
L27: 【5†[v1]】 Tue, 17 Dec 2024 15:51:18 UTC (63 KB)
L28: 【14†[v2]】 Mon, 6 Jan 2025 17:46:43 UTC (64 KB)
L29: [v3] Sat, 9 Aug 2025 22:50:30 UTC (63 KB)
[1812.00309] The directed landscape (https://arxiv.org/abs/1812.00309)
citeturn187view2 [wordlim: 200] Crawled: today; Content type: text/html; Source: open({"ref_id":"https://arxiv.org/abs/1812.00309","lineno":null}); Total lines: 167
L11: Authors:【6†Duncan Dauvergne】, 【7†Janosch Ortmann】, 【8†Balint Virag】
L21: Cite as:  | 【11†arXiv:1812.00309】 [math.PR]
L22:    | (or 【12†arXiv:1812.00309v7】 [math.PR] for this version)
L23:    
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:49:09</summary>

````text
<current_time_reminder>It is 2026-12-13 17:49:09 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:49:30*

````text
exec
let s=String.raw
await eval(load('ksafeedit'))({4:[[s`\node[below] at (5.18,1.44){$g(x)$};`,s`\node[below,fill=window!75,inner sep=1pt] at (5.18,1.35){$g(x)$};`]],5:[
 ['the following hold for all~$|y|\\le L+1$:','we have, simultaneously for~$|y|\\le L+1$,'],
 ['(6.62,1.3)--(5,1.3);','(7.5,1.3)--(5,1.3);'],['(6.62,1.3){one variable};','(7.5,1.3){one variable};']
],7:[
 [s`\begin{multline}\label{eq:Brownian}
 \left|\E\left[\min_i\{u_i+F_{N,q}(y_i)-F_{N,q}(0)\}\right]
     -\E\left[\min_i\{u_i+\sigma_n(\theta) W(y_i)\}\right]\right|\\
 \le C_{j,R} n^{1/3-\beta}\,,
\end{multline}`,s`\begin{equation}\label{eq:Brownian}
 \left|\E[\min_i\{u_i+F_{N,q}(y_i)-F_{N,q}(0)\}]
     -\E[\min_i\{u_i+\sigma_n(\theta) W(y_i)\}]\right|
 \le C_{j,R} n^{1/3-\beta}\,,
\end{equation}`],
 ['Chaining with ratios bounded between~$1.05$ and~$1.2$','Chaining with ratios between~$21/20$ and~$6/5$']
],9:[[s`\node[above] at (4,.95){$k$};`,s`\node[above right,inner sep=1.5pt] at (4,.95){$k$};`],
 ['the limit is\n\\begin{equation*}\n -\\frac{t d^2 b}', 'the leading term is\n\\begin{equation*}\n -\\frac{t d^2 b}']
],10:[[s`where the variables on the right after removal of~$\delta^{1/3}$ are tight uniformly for~$n\delta\ge2$.`,s`where~$Z_{n,\delta}$ are tight uniformly for~$n\delta\ge2$.`],
 [s`Let~$G_n$ be the union`,s`Let~$G_n$ be the union`]
],11:[
 [s`\begin{thebibliography}{MQR}
\small`,s`\Needspace{16\baselineskip}
\begin{thebibliography}{MQR}
\small\raggedright`],
 ['1812.00309}{arXiv:1812.00309','1812.00309v7}{arXiv:1812.00309v7'],
 ['2104.08210}{arXiv:2104.08210','2104.08210v4}{arXiv:2104.08210v4'],
 [s`The PDF has SHA-256 digest
{\ttfamily\footnotesize 6d5fd0f120996524cd9002a6b80b86eb\allowbreak32b7694d6264949584b9e3b9dc49da5d}.`,s`PDF SHA-256 digest\par
{\ttfamily\footnotesize 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d}`]
]})
await eval(load('k'))("grep -nE '\\$:\\s|:\\s*$|;\\s' src/0[1-9].tex src/10.tex |head -10;bash build.sh|head -4")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.1 seconds
Output:







Output written on landscape.pdf (28 pages, 498240 bytes).
Pages:           28
File size:       498240 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:49:33</summary>

````text
<current_time_reminder>It is 2026-12-13 17:49:33 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:49:48*

````text
exec
let s=String.raw
await eval(load('kpatch'))(10,[[s`\begin{proof}
In the first case, a point`,s`\begin{figure}[htb]
\centering
\begin{tikzpicture}[x=1.05cm,y=1cm,font=\small]
 \foreach \x/\dy in {0/.65,6.6/1.76}{
  \begin{scope}[xshift=\x cm]
   \fill[lowerline!14] (-2.52,-.4) rectangle (2.52,.4);
   \fill[upperline!15,opacity=.72] (-2.52,{-\dy-.4})--(2.52,{\dy-.4})--(2.52,{\dy+.4})--(-2.52,{.4-\dy})--cycle;
   \draw[thin,lowerline!65] (-2.52,-.4)--(2.52,-.4) (-2.52,.4)--(2.52,.4);
   \draw[thin,upperline!65] (-2.52,{-\dy-.4})--(2.52,{\dy-.4}) (-2.52,{.4-\dy})--(2.52,{\dy+.4});
   \draw[pathA] (-2.52,0)--(2.52,0);
   \draw[pathB] (-2.52,-\dy)--(2.52,\dy);
   \node[markpoint] at (0,0){};
   \node[right,lowerline] at (2.52,0){$\theta$};
   \node[right,upperline] at (2.52,\dy){$\theta'$};
  \end{scope}
 }
 \draw[trace] (5.31,-1.68)--(5.31,1.68) (7.89,-1.68)--(7.89,1.68);
 \draw[decorate,decoration={brace,mirror,amplitude=3pt},guide] (5.31,-1.69)--(7.89,-1.69);
 \node[below,guide] at (6.6,-1.78){near time zero};
 \node at (0,2.52){bounded $c_n$};
 \node at (6.6,2.52){$|c_n|\to\infty$};
\end{tikzpicture}
\caption{Two directions in a common coordinate system. Time runs horizontally. On the left a change of slope gives a finite shear in rescaled coordinates. On the right tubes of fixed scaled width meet only in a time interval shrinking to zero.}\label{fig:angles}
\end{figure}

\begin{proof}
In the first case, a point`],
 [s`on common columns away from time zero. Hence`,s`on common columns away from time zero (Figure~\ref{fig:angles}). Hence`]])
await eval(load('k'))(`bash build.sh|head -4; grep 'Underfull' out/landscape.log || true; python3 ../book/tests/pdfcheck.py out/landscape.pdf`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.3 seconds
Output:


Output written on landscape.pdf (28 pages, 500413 bytes).
Pages:           28
File size:       500413 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
out/landscape.pdf 28 pages, 183 named destinations, Counter({'good': 267, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (13, '(6.2)'), (16, 'y'), (22, 'everywhere.'), (23, 'an1/3'), (24, 'K')]
Possible artifacts []
p2 links to sections [25]
short pages [(28, 26)]
bad links []

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:49:51</summary>

````text
<current_time_reminder>It is 2026-12-13 17:49:51 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:49:56 UTC

The manuscript is now 28 pages. I’ve checked the cited theorem numbers and assumptions against the source texts, and the PDF builds without unresolved references. I’m finishing the page review and preparing a separate proof map that distinguishes the continuum result from the lattice assumptions.

*Tool call — 2026-12-13 17:49:56*

````text
exec
await eval(load('kpages'))(27,28,765)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:49:57</summary>

````text
<current_time_reminder>It is 2026-12-13 17:49:57 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:50:12</summary>

**Adjusting Fig. 5 braces**

</details>

*Tool call — 2026-12-13 17:50:12*

````text
exec
await eval(load('kpages'))(23,26,572)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:50:13</summary>

````text
<current_time_reminder>It is 2026-12-13 17:50:13 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:50:16*

````text
exec
await eval(load('kpages'))(19,22,555)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:50:17</summary>

````text
<current_time_reminder>It is 2026-12-13 17:50:17 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:50:20*

````text
exec
await eval(load('kpages'))(9,12,486)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:50:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:50:20 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:50:42</summary>

**Tuning footer, math order**

**Checking critical tail estimate**

**Clarifying endpoint restrictions**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:50:49</summary>

**Adding wedge transform formula.**

</details>

*Tool call — 2026-12-13 17:50:58*

````text
exec
let s=String.raw
await eval(load("ksafeedit"))({2:[
 [s`F_{x,y}\text{ coordinatewise nondecreasing}`,s`F_{x,y}\text{ Borel and nondecreasing in every variable}`],
 [s`$p<\infty$`,s`$0<p<\infty$`]
],3:[
 [s`gives~\eqref{eq:transform}. For~$h(x)\le M-bx^2$,`,s`gives~\eqref{eq:transform}. For example, a single wedge of height~$v$ at~$u$ has test value~$a^{-1}\exp(av+u(\lambda^2-\mu^2))$ by the Gaussian moment formula. For~$h(x)\le M-bx^2$,`]
],6:[
 [s`one can refine a finite family of increments at all its endpoint times and use composition.`,s`refine any finite family of increments at all its endpoint times and use composition. Shared faces follow by continuity.`],
 ['The only additional failure on each interval','The only additional failure on each initial interval']
],8:[
 [s`Applying the path bound in Section~\ref{sec:precise} at the actual chord slopes, outside probability~$C\exp(-c z^\omega)$ for~$z\ge1$ the transverse displacements from \emph{either} start to \emph{either} hit are bounded by`,s`Use the path bound in Section~\ref{sec:precise} at the actual chord slopes. For~$z\ge1$, outside probability~$C\exp(-c z^\omega)$, the transverse displacements from \emph{either} start to \emph{either} hit are bounded by`],
 [s`The fields~$K^{(n)}$ are tight for local uniform convergence.`,s`The fields~$K^{(n)}$ are tight for local uniform convergence.`]
],10:[
 ['0/.65,6.6/1.76','0/.65,6.93/1.76'],
 [s`The change in supporting functional divided by~$b_{\theta'}n^{1/3}$ converges to the last two terms of~\eqref{eq:shear} by Taylor's formula and~\eqref{eq:normalize}. Local uniform tightness handles interpolation.`,s`For endpoints with coordinates~$(x,s),(y,t)$ in the second chart, the change in the support is
\begin{align*}
 (\ell_{\theta'}-\ell_\theta)(v-u)
 &=n(t-s)\big(g(\theta')-g(\theta)-g'(\theta)(\theta'-\theta)\big)\\
 &\quad +a_{\theta'} n^{2/3}(y-x)\big(g'(\theta')-g'(\theta)\big)\,.
\end{align*}
Divide by~$b_{\theta'} n^{1/3}$ and use Taylor's formula and~\eqref{eq:normalize} to obtain the last two terms of~\eqref{eq:shear}. Local uniform tightness handles interpolation.`]
]})
await eval(load('k'))(`bash build.sh|head -6; python3 ../book/tests/textlint.py out/landscape.tex; grep 'Underfull' out/landscape.log || true; cd out; paste <(head -2 landscape.toc) /dev/null`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:






Output written on landscape.pdf (28 pages, 501130 bytes).
Pages:           28
File size:       501130 bytes
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%
\contentsline {subsection}{\numberline {1.2}How to recognize the limit}{2}{subsection.11}%
\contentsline {section}{\numberline {1}Introduction}{1}{section.1}%	
\contentsline {subsection}{\numberline {1.1}Fluctuation laws}{2}{subsection.6}%	

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:50:59</summary>

````text
<current_time_reminder>It is 2026-12-13 17:50:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:04*

````text
exec
text(load("stampEP"))
await eval(load('k'))(`p=out/landscape.tex; python3 ../book/tests/pdfcheck.py out/landscape.pdf; python3 ../inspect_growth.py "$p"|head -10; grep -nE '\\\\(begin\\{(proposition|lemma|theorem|maintheorem|corollary)|section)' "$p"|head -40; sha256sum ../book/freeze/v3/planar.{tex,pdf};ls -d freeze*||true`,1160)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.3 seconds
Output:

async(label,selection="*.pdf *.tex ../*.pdf ../*.tex",first=false)=> {if (!/^[a-z0-9-]+$/.test(label))throw Error("label");let r=await tools.exec_command({cmd:`set -eu
d=timestamps/$(date -u +%Y%m%dT%H%M%SZ)-${label}
mkdir -p timestamps; mkdir "$d"
cp -p ${selection} "$d"/
${first ? 'mkdir "$d"/prior; cp -p checks/*-v*.sha256 checks/*-v*.tex "$d"/prior/; cp -p checks/frozen-v1 "$d"/prior/' : ''}
echo "$d"
(cd "$d" && { sha256sum *.pdf *.tex ${first ? 'prior/*': ''} > SHA256SUMS; sha256sum --check SHA256SUMS | tail -3; sha256sum SHA256SUMS; })
(cd "$d" && ../../checks/ots-env/bin/ots --no-cache stamp --timeout 15 SHA256SUMS *.pdf *.tex > submission.txt 2>&1 || cat submission.txt; cat submission.txt | tail -12; ls *.ots | wc -l; if test -f SHA256SUMS.ots; then ../../checks/ots-env/bin/ots --no-cache info SHA256SUMS.ots | tail -14; fi)
`, workdir:"/home/scott/FPP-exponents/endpoint",yield_time_ms:1000});text(r);return r;}
out/landscape.pdf 28 pages, 183 named destinations, Counter({'good': 267, 'urls': 4})
23 em or fewer chars on last line of a page [(1, '1'), (13, '(6.2)'), (16, 'y'), (22, 'everywhere.'), (23, 'an1/3'), (24, 'K')]
Possible artifacts []
p2 links to sections [25]
short pages []
bad links []
landscape.tex 6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74
inventory 102821 1209
missing [] multiple []
cites Counter({'P': 14, 'MQR': 10, 'DOV': 7, 'DZ': 5, 'DV': 1})
markers ['gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'open']
104-133 \section{Introduction}\label{sec:intro} sec:precise th:identify eq:units eq:coord
134-155 \subsection{Fluctuation laws} sec:precise sec:consequences eq:main
156-173 \subsection{How to recognize the limit} 
174-186 \section{A Brownian criterion for the directed landscape}\label{sec:criterion} 
187-201 \paragraph{Geometry.} For constants~$c,C,\omega>0$ and~$\kappa>1$, any~$t>0$, interval~$I$ of length~$t^{2/3}$ and~$v\ge 
38:\renewcommand{\sectionmark}[1]{\markboth{\thesection\enspace #1}{}}
104:\section{Introduction}\label{sec:intro}
123:\begin{maintheorem}[Planar passage times]\label{th:lattice}
174:\section{A Brownian criterion for the directed landscape}\label{sec:criterion}
221:\begin{maintheorem}[Identification]\label{th:identify}
250:\section{One Brownian hitting probability}\label{sec:single}
266:\begin{proposition}\label{prop:one}
284:\begin{lemma}\label{lem:local}
312:\begin{lemma}\label{lem:split}
392:\section{Changing the height on a short interval}\label{sec:rank}
400:\begin{proposition}\label{prop:rank}
451:\begin{lemma}\label{lem:ratio}
503:\section{Determinants of Brownian tests}\label{sec:bracket}
539:\begin{lemma}\label{lem:short}
600:\begin{proposition}\label{prop:minors}
620:\section{Recovering the transition law}\label{sec:fredholm}
632:\begin{lemma}\label{lem:analytic}
685:\begin{lemma}\label{lem:formula}
748:\begin{corollary}\label{cor:intrinsic}
768:\section{The lattice estimates and the choice of units}\label{sec:
… [807 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:04</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:04 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:07*

````text
exec
await eval(load('kpages'))(27,28,765)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.4 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:07</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:10*

````text
exec
await eval(load('kpages'))(3,6,476)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.5 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:10</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:10 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:14*

````text
exec
await eval(load('kpages'))(16,18,484,3);await eval(load('kpages'))(21,22,472)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.7 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:14</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:24*

````text
exec
await eval(load('k'))(`set -eu; test ! -f ../../landscape.pdf;test ! -f ../../landscape.tex;test ! -e freeze/v1; cmp <(cat src/*.tex) out/landscape.tex;! grep -E 'Warning|Overfull|Underfull|Error|undefined' out/landscape.log;mkdir -p freeze/v1;cp -p out/landscape.{tex,pdf,aux,log,toc} out/full.txt freeze/v1/;cp -a src freeze/v1/;cp -p out/landscape.{tex,pdf} ../../;cd freeze/v1;sha256sum landscape.{tex,pdf}|tee SHA256SUMS; pdfinfo landscape.pdf|grep -E 'Pages|Title:|CreationDate|Creator:|Producer:|Subject:';export LC_ALL=C; date -u -d "$(pdfinfo landscape.pdf |sed -n 's/^CreationDate: *//p')" +%s |tee epoch`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  landscape.tex
fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  landscape.pdf
Title:           From planar first-passage percolation to the directed landscape
Subject:         A Brownian characterization of the KPZ fixed point and a conditional scaling limit for lattice passage times.
Creator:         LaTeX with hyperref
Producer:        pdfTeX-1.40.22
CreationDate:    Sun Dec 13 17:50:58 2026 UTC
Pages:           28
1797184258

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:24</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:24 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:28*

````text
exec
await eval(load("epfreeze"))("landscape",1);await eval(load("otsarchive"))("landscape-v1","landscape.pdf landscape.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.8 seconds
Output:

landscape-v1.tex 6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74
inventory 102821 1209
missing [] multiple []
cites Counter({'P': 14, 'MQR': 10, 'DOV': 7, 'DZ': 5, 'DV': 1})
markers ['gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'gap', 'open']
104-133 \section{Introduction}\label{sec:intro} sec:precise th:identify eq:units eq:coord

{"chunk_id":"de767a","wall_time_seconds":1.000263815,"session_id":97158,"original_token_count":39,"output":"timestamps/20261213T175129Z-landscape-v1\nlandscape.pdf: OK\nlandscape.tex: OK\nf49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1  SHA256SUMS\n"}
{"chunk_id":"0efe06","wall_time_seconds":0.509534604,"exit_code":0,"original_token_count":197,"output":"Submitting to remote calendar https://a.pool.opentimestamps.org\nSubmitting to remote calendar https://b.pool.opentimestamps.org\nSubmitting to remote calendar https://a.pool.eternitywall.com\nSubmitting to remote calendar https://ots.btc.catallaxy.com\n3\n    append 45d558dd61e0d27b\n    verify PendingAttestation('https://btc.calendar.catallaxy.com')\n -> append c3002628f9cb6b558dca899e90d98ab0\n    sha256\n    append cf4e111807904ddc66076ad680942436181cf1c297fe18fdd84dc1b36a2d5fa2\n    sha256\n    append 9d423b14f37a373d49dce10f9edec41cfb92659accd02c08831060a83ef5f84b\n    sha256\n    append 32eae6daaaadd2b38686ef6d98608bc623a503869a5e9add066f0624b6a57324\n    sha256\n    prepend 6b1edb22\n    append d5e27150d4de85fd\n    verify PendingAttestation('https://finney.calendar.eternitywall.com')\n\n"}
{
 "checked_at_utc": "2026-12-13T17:51:30+00:00",
 "manifest_sha256": "f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1",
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

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:30</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:30 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:39*

````text
exec
store("otslandscape1","timestamps/20261213T175129Z-landscape-v1")
store("landbatch","20261213T175129Z")
await eval(load('k'))(`set -eu
d=freeze/v1; cmp ../../landscape.pdf ../../${load('otslandscape1')}/landscape.pdf;mkdir -p $d/rebuild;cp $d/landscape.tex $d/rebuild/;cd $d/rebuild; SOURCE_DATE_EPOCH=$(cat ../epoch) nice -n 12 latexmk -silent -pdf landscape.tex >build.txt
sha256sum --check ../SHA256SUMS; latexmk -v|head -2; pdflatex --version|head -1
cd ../../../..; echo "$(date -u +%H:%M:%S) UTC Landscape v1 (28 pp) frozen at checks/limit/freeze/v1, SHA-256 fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c and reproducible with SOURCE_DATE_EPOCH=1797184258. Batch B25 ${load("otslandscape1")} submitted 17:51:29 UTC. All three blinded receipts accepted by four calendars, Bitcoin pending." >>stamps.md`,325)
await eval(load('ff'))("git status --short --branch;git log -2 --oneline; git remote get-url origin; ls research|head -25;git log -1 --oneline -- research")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.7 seconds
Output:

Rc files read:
  /etc/LatexMk
Latexmk: Run number 1 of rule 'pdflatex'
Latexmk: Run number 2 of rule 'pdflatex'
Latexmk: Run number 3 of rule 'pdflatex'
landscape.tex: OK
landscape.pdf: OK

Latexmk, John Collins, 20 November 2021. Version 4.76
pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2022/dev/Debian)

## main...origin/main
5ff7133 Record proposed proof simplifications for Planar v2 and v3
c3c40af HQ: status refresh 16:45 UTC
https://github.com/scottnarmstrong/FPP-fluctuations.git
AUDIT.md
GROWTH.md
GUIDE.md
PLANAR.md
README.md
SHA256SUMS
SIMPLIFICATIONS.md
archive
index.json
verify.py
5ff7133 Record proposed proof simplifications for Planar v2 and v3

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:42</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:42 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:51:46 UTC

I’ve frozen the 28-page manuscript and reproduced its PDF byte for byte from the TeX. Four OpenTimestamps calendars accepted the commitments for the PDF, source and hash list at 17:51 UTC. Bitcoin confirmation is pending. I’ll put the files and receipts on `main` and verify the Bitcoin proof when it arrives.

*Tool call — 2026-12-13 17:51:47*

````text
exec
await eval(load('k'))(`p=../registry.py;sed -n '1,19p;83,218p' $p; tail -2 ../stamps.md`,3420)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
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
 ('growth','Two sources and the fluctuation scale. The 28-page rewrite of the upper bound under Assumption A in dimension two. The version pinned for Lean is v2.'),
 ('separating','Matching lower bound under the additional favorable crossing condition (S).'),
 ('overlap','Conditional entrance and exit collisions, averaged over the slabs.'),
 ]),
 ('Square lattice',[
 ('planar',"Fluctuations and curvature in planar first-passage percolation. The corrected 129-page second draft includes the expanded matching and exchange proofs in Sections 24–31."),
 ('useful','Qualitative shape regularity for useful laws. Extension of the arguments of Armstrong and Bou-Rabee.'),
 ('corridors','Contact counts and shifts without a curvature hypothesis.'),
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
            tex='archive/'+b+'
… [9626 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:47</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:47 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:52*

````text
exec
text([load('fffile'),load('ffedit'),load("ffrace")])
await eval(load('ff'))(`head -27 research/GUIDE.md; grep -nE '^##|PLANAR.md|GROWTH.md' research/GUIDE.md|tail -20;git fetch -q origin main;git diff --stat HEAD origin/main -- research;git status --short --branch;ls -l AGENTS.md research/AGENTS.md 2>/dev/null||true`,1070)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.9 seconds
Output:

[null,null,"async()=>await eval(load(\"ff\"))(`set -e\ngit fetch -q origin main\ntest -z \"$(git status --porcelain)\"\ntest \"$(git rev-list --count origin/main..HEAD)\" = 1\ngit diff --quiet HEAD^ HEAD -- . ':(exclude)research/'\ngit merge-base --is-ancestor HEAD^ origin/main\ngit diff --quiet HEAD^ origin/main -- research/\ngit log --oneline -1 origin/main\ngit rebase origin/main\ngit push origin HEAD:main\ngit fetch -q origin main && git merge-base --is-ancestor HEAD origin/main && git rev-parse HEAD && git status -sb`)"]
Warning: truncated output (original token count: 1892)
Total output lines: 49

# Reading guide for the planar FPP drafts

The [catalogue](README.md) links to the full papers and source files. These are working manuscripts with proposed proofs. This guide distinguishes the models and the most important dependencies for proof checking. No assertion here certifies an independent review or a completed Lean proof.

## The current lattice claim

[Planar v3](archive/20261213T145302Z/planar.pdf) is the corrected 129-page second draft. The [source file](archive/20261213T145302Z/planar.tex) retains the numbering of Planar v2. Under the useful-law condition below and a finite exponential moment it proposes uniform variance of order $|z|^{2/3}$, mean excess of order $|z|^{1/3}$ and positive Hölder continuous curvature. Page 1 gives the precise assumptions and conclusions. Section 22 states the response formula, Section 23 uses it to deduce the main theorem, and Sections 24–31 give the proposed proof of the formula. The [source map](PLANAR.md) locates the revisions to those sections for checking. The earlier [self-review](AUDIT.md) covers the predecessor papers through Exchange. Independent mathematical scrutiny is still needed.

The scope of the law assumption is significant. For example, take weights 1 and 2, with mass at 1 strictly between the oriented threshold and one. The diagonal is inside a flat edge. The known upper estimate [recalled by Zhang, (1.11)](https://arxiv.org/pdf/math/0512537#page=5) and an elementary lower bound in Exchange Section 7.1 give order-one variance there. The proposed argument leaves out equality at the oriented threshold.

### Corrections to the archived lattice drafts

The archive preserves the originally stamped files. The following corrections concern the proof text.

* In [Planar v2](archive/20261213T142141Z/planar.tex#L4956-L4959) delete the four lines after the first conclusion of (P2) on page 113. They repeat part of the argument immediately above them. This is the only change in [Planar v3](archive/20261213T145302Z/planar.tex#L4943-L4958).
* In [Planar v1, (23.14)](archive/20261213T124127Z/planar.tex#L3300), [Extended v1](archive/20261213T115242Z/ext…822 tokens truncated…lder continuous curvature. Page 1 gives the precise assumptions and conclusions. Section 22 states the response formula, Section 23 uses it to deduce the main theorem, and Sections 2
… [1954 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:53</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:53 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:51:57*

````text
exec
await eval(load('ff'))(`git diff --stat HEAD origin/main -- AGENTS.md;git show origin/main:AGENTS.md|grep -niE 'research|master|main|commit|paper|guardrail|env.sh|push'|head -33;git ls-tree origin/main -- research/AGENTS.md;git log -2 --oneline origin/main`,880)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

9:The Lake package is `lean/` (library `FPPFluctuations`; the branch is `main`). The source is `paper/growth.tex`, the pinned
10:research draft "Two sources and the fluctuation scale in planar first-passage percolation" (see `paper/PIN.md` for the
12:changes of the paper enter only through `lean/ledger/ERRATA.md` and `lean/ledger/DEVIATIONS.md`.
14:Dependencies (pinned to exact commits in `lean/lakefile.lean`, read-only inputs): Mathlib `065356127b` and the package
25:  uncommitted, and stops at its stop condition or when the frozen interface is insufficient or wrong.
47:- An object the paper only says exists, but whose construction is used later, gets an explicit definition and a
57:- Source `/home/scott/data/fpp-lean/env.sh` in every shell. All worktrees share one Lake artifact cache.
66:- One integrator lands packets (`land.py`, tmux `fpp-land`). Once it runs, nobody else writes `main`. Provers never commit,
67:  push or run git write commands; they edit only their owned paths.
68:- Protected paths (`AGENTS.md`, `CLAUDE.md`, `paper/`, `lean/frozen-anchors.json`, `lean/scripts/`, `lean/lakefile.lean`,
ba62db5 HQ: status refresh 17:51 UTC
a36b95e HQ: status refresh 17:49 UTC

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:51:57</summary>

````text
<current_time_reminder>It is 2026-12-13 17:51:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:52:02*

````text
exec
await eval(load('ff'))(`sed -n '1,17p;52,77p' AGENTS.md;git merge --ff-only --quiet origin/main;git status --short --branch`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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

- A node is `PROVED` only after sealing (for an anchor), the axiom sweep, a kernel replay in the nightly clean rebuild
  and an independent audit. A landing is not credit.

## Build and landing procedure

- Source `/home/scott/data/fpp-lean/env.sh` in every shell. All worktrees share one Lake artifact cache.
- **Check, don't build.** Check edits with `python3 /home/scott/data/fpp-lean/bin/pipeline/lean_check.py check FILE`
  (about a second; `--goals L:C` prints a goal). Run `nice -n 5 lake build <Module>` once per finished file, one build
  at a time, only for the modules you changed or that `lean_check` names. Never build the whole library.
- Waiting for a compile slot (`waiting for a compile slot`) is normal. Do not retry or start a second build.
- **New lemmas go in new files.** Do not add declarations to a landed file that other packets import. Use plain
  `import` for what only proofs need and `public import` only for what statements need.
- **Never change a landed public signature** inside an ordinary packet. Stop and ask for an interface packet, which
  fixes every consumer and lands alone.
- One integrator lands packets (`land.py`, tmux `fpp-land`). Once it runs, nobody else writes `main`. Provers never commit,
  push or run git write commands; they edit only their owned paths.
- Protected paths (`AGENTS.md`, `CLAUDE.md`, `paper/`, `lean/frozen-anchors.json`, `lean/scripts/`, `lean/lakefile.lean`,
  `lean
… [590 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:52:02</summary>

````text
<current_time_reminder>It is 2026-12-13 17:52:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:52:19*

````text
exec
await eval(load("epedit"))("checks/registry.py",s=>s.replace(" ('Square lattice',[",` ('The KPZ scaling limit',[
 ('landscape','From planar first-passage percolation to the directed landscape. A proposed Brownian criterion, a conditional limit of the four-variable passage field, and consequences for profiles, paths and directions.'),
 ]),
 ('Square lattice',[`).replace(`out('- **[Corrections to archived versions]`, `out(f"- For the scaling limit see {ref('landscape')} and its {ref('landscape','tex')} source. Theorem A is conditional on the estimates from Planar v3 listed in Section 7.1. The continuum criterion in Theorem B and the KPZ fixed point identities in Corollary 6.3 have separate proofs. The [proof map and self-review](LANDSCAPE.md) identify the exact inputs and checks.")
out('- **[Corrections to archived versions]`).replace('### Rebuilding Planar v3 and Growth v3','### Rebuilding Planar v3, Growth v3 and Landscape v1').replace('the two TeX files from [B24](archive/20261213T145302Z/) and [B23](archive/20261213T144830Z/)','the three TeX files from [B24](archive/20261213T145302Z/), [B23](archive/20261213T144830Z/) and [B25](archive/20261213T175129Z/)').replace('sha256sum planar.pdf growth.pdf','SOURCE_DATE_EPOCH=1797184258 latexmk -pdf landscape.tex\\nsha256sum planar.pdf growth.pdf landscape.pdf').replace('Both PDFs rebuilt byte for byte','All three PDFs rebuilt byte for byte'))
await eval(load("ff"))(`python3 - <<'PY'
from pathlib import Path
p=Path('research/GUIDE.md')
s=p.read_text()
tag='## Planar isotropic scalar metric'
assert s.count(tag)==1
p.write_text(s.replace(tag,'''## The scaling limit

[From planar first-passage percolation to the directed landscape](archive/20261213T175129Z/landscape.pdf) is a separate 28-page manuscript. [Theorem A](archive/20261213T175129Z/landscape.tex#L123-L129) is conditional on the estimates enumerated in Section 7.1 from Planar v3. In particular it uses the comparison of a long tilted strip with Brownian boundary data at multiple starting sites. The [proof map](LANDSCAPE.md) separates these dependencies from the continuum criterion of Theorem B and the determinant martingales for the KPZ fixed point. The scaling is at fixed weight law.

'''+tag))
PY
mkdir -p research/checks
test ! -e research/checks/landscape_normalizations.py && cp ${load('kroot')}/tests/normalizations.py research/checks/landscape_normalizations.py
git status -sb`)
await eval(load("k"))(`p=out/landscape.tex; grep -nE '\\\\(subsection|paragraph|begin\\{proof\\})' "$p" |sed -E 's/((.){108}).*/\\1/' |tail -48;grep -E '^\\\\newlabel\\{(th:|lem:|cor:|prop:)' out/landscape.aux|cut -c1-52`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


## main...origin/main
 M research/GUIDE.md
?? research/checks/

202:\paragraph{Local dependence.} A passage between nearby points can be approximated from below using only 
214:\paragraph{Brownian boundary data.} Throughout the paper~$B$ denotes two-sided Brownian motion of varian
231:\subsection{Two consequences of the geometry}\label{sec:envelopes}
276:\subsection{Localizing the change of height}
288:\begin{proof}
298:\subsection{Separating the endpoints}
319:\begin{proof}
366:\subsection{The cubic factor}
368:\begin{proof}[Proof of Proposition~\ref{prop:one}]
410:\subsection{The two sides of a contact}
458:\begin{proof}
471:\subsection{Passing to a continuous barrier}
484:\begin{proof}[Proof of Proposition~\ref{prop:rank}]
511:\subsection{Revealing independent variables}
531:\subsection{A short time interval}
547:\begin{proof}
598:\subsection{The cancellation in a determinant}
609:\begin{proof}
624:\subsection{The contours}
639:\begin{proof}
666:\subsection{The fixed point formula}
694:\begin{proof}
710:\subsection{Stopping and inversion}
712:\begin{proof}[Proof of Theorem~\ref{th:identify}]
744:\subsection{The martingales for the KPZ fixed point}\label{sec:converse}
757:\begin{proof}
781:\subsection{Inputs from planar first-passage percolation}\label{sec:precise}
789:\paragraph{Shape and point estimates~\cite[Theorem~A, (23.16)--(23.17)]{P}.}
797:\paragraph{Costs in a window~\cite[Proposition~18.4, Lemmas~19.1--19.2]{P}.}
814:\paragraph{Paths and profiles~\cite[Proposition~19.3, Theorem~19.4]{P}.}
821:\paragraph{Brownian comparison~\cite[Theorem~22.1, Lemma~22.2, Propositions~22.4 and~23.3]{P}.}
837:\subsection{A single variance for each direction}\label{sec:units}
843:\begin{proof}
884:\begin{proof}
899:\subsection{Moving an endpoint}
905:\begin{proof}
931:\subsection{A parabolic upper bound}
939:\begin{proof}
957:\subsection{Restriction to independent edge sets}
963:\begin{proof}
989:\begin{proof}
1081:\begin{proof}[Proof of Theorem~\ref{th:lattice}]
1088:\subsection{Evolution from a profile}
1101:\begin{proof}
1105:\subsection{The paths of almost optimal trips}
1117:\begin{proof}
1134:\subsection{The angular scale}
1174:\begin{proof}
\newlabel{th:lattice}{{A}{1}{Planar passage times}{m
\newlabel{th:identify}{{B}{4}{Identification}{mainth
\newlabel{prop:one}{{3.1}{5}{}{proposition.35}{}}
\newlabel{lem:local}{{3.2}{5}{}{proposition.39}{}}
\newlabel{lem:split}{{3.3}{6}{}{proposition.43}{}}
\newlabel{prop:rank}{{4.1}{8}{}{proposition.50}{}}
\newlabel{lem:ratio}{{4.2}{9}{}{proposition.57}{}}
\newlabel{lem:short}{{5.1}{11}{}{proposition.69}{}}
\newlabel{prop:minors}{{5.2}{13}{}{proposition.75}{}
\newlabel{lem:analytic}{{6.1}{13}{}{proposition.81}{
\newlabel{lem:formula}{{6.2}{15}{}{proposition.88}{}
\newlabel{cor:intrinsic}{{6.3}{16}{}{proposition.94}
\newlabel{lem:sigma}{{7.1}{19}{}{proposition.111}{}}
\newlabel{cor:BM}{{7.2}{20}{}{proposition.116}{}}
\newlabel{lem:tight}{{8.1}{21}{}{proposition.
… [325 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:52:19</summary>

````text
<current_time_reminder>It is 2026-12-13 17:52:19 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:53:05*

````text
exec
let s=String.raw`# From planar first-passage percolation to the directed landscape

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
| [Proposition 18.4](archive/20261213T145302Z/planar.tex#L2395-L2403) for walks starting or ending in a cell | Uniform bounds on rewards. The one-sided estimate is optimized over the cell size before passing to the parabolic limit |
| [Lemmas 19.1–19.2](archive/20261213T145302Z/planar.tex#L2526-L2548) | Independent strips in the limit, simultaneous bounds in a window, and a competitor inside the tube |
| [Proposition 19.3](archive/20261213T145302Z/planar.tex#L2578-L2595) and [Theorem 19.4](archive/20261213T145302Z/planar.tex#L2633-L2649) | Movement of a geodesic endpoint, localization at a cut, and tightness and moment control of free-terminal costs |
| [Lengths and tilts](archive/20261213T145302Z/planar.tex#L3059-L3074), [Theorem 22.1](archive/20261213T145302Z/planar.tex#L3108-L3114), [Proposition 22.4](archive/20261213T145302Z/planar.tex#L3205-L3216) and [Proposition 23.3](archive/20261213T145302Z/planar.tex#L3326-L3337) | A common positive Gaussian coefficient for arbitrary prices, many starting points, nearby tilts and a range of strip lengths. The argument uses the ordinary strip clause of (22.15) |
| [Lemma 22.2, (22.13)](archive/20261213T145302Z/planar.tex#L3162-L3178) | Comparing the ordinary minimum to one with a single cut. In the same weights its cost lies between the ordinary and fully layered costs |

The two-site comparison determines a common variance across scales by coupling nearby long horizons. The derivative of the expected minimum against an extra price at the origin recovers joint tail probabilities, giving the functional Brownian limit in [Lemma 7.1 and Corollary 7.2](archive/20261213T175129Z/landscape.tex#L837-L890). [Section 8](archive/20261213T175129Z/landscape.tex#L891-L975) treats compactness, composition and spatial localization. [Section 9](archive/20261213T175129Z/landscape.tex#L976-L1083) inserts a short strip. A length average telescopes the unknown endpoint corrections in its mean. Brownian variance two and a parabolic coefficient of one then give the current $td^2/4$ at slope $d$.

## Points to check in the identification

1. **The two ends of a Brownian path.** [Lemmas 3.2 and 3.3](archive/20261213T175129Z/landscape.tex#L276-L365) localize the backward change of height, including its negative tail. In each fixed cumulant order an unused macroscopic interval separates the endpoint from the central barrier. Analytic convergence of the logarithm is proved before computing the derivative at opposite tilts in [Section 3.3](archive/20261213T175129Z/landscape.tex#L366-L391).
2. **Vanishing survival at contact.** [Proposition 4.1](archive/20261213T175129Z/landscape.tex#L392-L502) works first with lifted starting heights. The logarithm of the ratio of two survival weights has a bound independent of the mesh. The reference parameter is strictly smaller than every other parameter, giving decay at distant contacts.
3. **Summing the errors.** [Section 5](archive/20261213T175129Z/landscape.tex#L503-L619) clips the entire approximate output before revealing any variables. For two possib
… [2297 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.0 seconds
Output:


56 versions, 25 batches, 55 direct confirmations
56 PDF and TeX pairs checked. 55 PDFs with individual Bitcoin block attestations.
Pass --receipts to replay receipt operations.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
56 PDF and TeX pairs checked. 55 PDFs with individual Bitcoin block attestations.
Receipt operations replayed.
Offline checks do not determine Bitcoin chain membership or verify proofs in the papers.
 M GUIDE.md
 M README.md
 M SHA256SUMS
 M index.json
?? LANDSCAPE.md
?? archive/20261213T175129Z/
?? checks/

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:53:06</summary>

````text
<current_time_reminder>It is 2026-12-13 17:53:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:53:14*

````text
exec
await eval(load('ff'))(`python3 - <<'PY'
import re
from pathlib import Path
p=Path("research")
for page in ('README.md','LANDSCAPE.md','GUIDE.md'):
  s=(p/page).read_text()
  for q in re.findall(r'\\]\\(([^ )]+)\\)',s):
    if q.startswith(('#','https:','http:')):continue
    tgt,_,anchor=q.partition('#')
    if not (p/tgt).exists():print('Missing',q); continue
    if not anchor.startswith('L') or page!='LANDSCAPE.md':continue
    r=re.match(r'L(\\d+)-L(\\d+)',anchor)
    if r:
      a,b=map(int,r.groups())
      lines=(p/tgt).read_text().splitlines(); assert 0<a<=b<=len(lines)
      print(a,b,lines[a-1][:36],' ... ',lines[b-1][:32])
PY
git diff --stat; git status --short; grep -nE 'landscape' research/README.md|cut -c1-143; git diff --check; cat research/archive/20261213T175129Z/SHA256SUMS`,920)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

123 155 \begin{maintheorem}[Planar passage t  ...  
1081 1083 \begin{proof}[Proof of Theorem~\ref{  ...  \end{proof}
174 229 \section{A Brownian criterion for th  ...  for each~$f$ finite on a finite 
710 742 \subsection{Stopping and inversion}  ...  \end{proof}
744 767 \subsection{The martingales for the   ...  \end{proof}
1084 1184 \section{Profiles, paths and directi  ...  \end{proof}
781 836 \subsection{Inputs from planar first  ...  
128 144 \begin{maintheorem}[Fluctuations and  ...  \tableofcontents
3424 3444  0<c_2\le a_0(p)\le C\,.  ...  
2395 2403 \begin{proposition}\label{d:allwalk}  ...  
2526 2548 \begin{lemma}\label{g:strip}  ...  
2578 2595  \psi(p)=\min_{t\in\R}(g(t)-pt)\,,\q  ...  \end{proposition}
2633 2649 \subsection{The profile as the start  ...  \end{theorem}
3059 3074 \subsection{Layers and tilts}  ...  \end{equation}
3108 3114 \begin{theorem}[Response]\label{h:re  ...  \end{theorem}
3205 3216   ...  \end{proposition}
3326 3337 \subsection{A common Brownian compar  ...  Use~\eqref{j:match}. For either 
3162 3178 \subsection{The cost of imposing cut  ...  \begin{proof}
837 890 \subsection{A single variance for ea  ...  \end{proof}
891 975 \section{Compactness and spatial loc  ...  \end{proof}
976 1083 \section{Brownian increments and the  ...  \end{proof}
276 365 \subsection{Localizing the change of  ...  
366 391 \subsection{The cubic factor}  ...  It has a continuous version on~$
392 502 \section{Changing the height on a sh  ...  \end{proof}
503 619 \section{Determinants of Brownian te  ...  \end{proof}
620 743 \section{Recovering the transition l  ...  
 research/GUIDE.md   |  4 ++++
 research/README.md  | 21 ++++++++++++++++-----
 research/SHA256SUMS |  9 ++++++++-
 research/index.json | 20 ++++++++++++++++++++
 4 files changed, 48 insertions(+), 6 deletions(-)
 M research/GUIDE.md
 M research/README.md
 M research/SHA256SUMS
 M research/index.json
?? research/LANDSCAPE.md
?? research/archive/20261213T175129Z/
?? research/checks/
9:- For the scaling limit see [landscape.pdf](archive/20261213T175129Z/landscape.pdf) and its [landscape.tex](archive/20261213T175129Z/landscap
28:- [landscape](archive/20261213T175129Z/landscape.pdf) — From planar first-passage percolation to the directed landscape. A proposed Browni
32:| [landscape v1](archive/20261213T175129Z/landscape.pdf) | [TeX](archive/20261213T175129Z/landscape.tex) | `fa9eeb49ff2c9f8474657f5115cb0d29
96:- [collision](archive/20261213T021053Z/collision.pdf) — A cut in the directed landscape and an earlier reduction for isotropic FPP.
227:SOURCE_DATE_EPOCH=1797184258 latexmk -pdf landscape.tex
228:sha256sum planar.pdf growth.pdf landscape.pdf
fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  landscape.pdf
6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  landscape.tex

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:53:14</summary>

````text
<current_time_reminder>It is 2026-12-13 17:53:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:53:17*

````text
exec
await eval(load('ff'))(`git status --porcelain --untracked-files=all|head -18;git diff --name-only --cached;cd research; sha256sum --quiet --check SHA256SUMS`)
await eval(load("ffpush"))("Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 2.7 seconds
Output:

 M research/GUIDE.md
 M research/README.md
 M research/SHA256SUMS
 M research/index.json
?? research/LANDSCAPE.md
?? research/archive/20261213T175129Z/SHA256SUMS
?? research/archive/20261213T175129Z/SHA256SUMS.ots
?? research/archive/20261213T175129Z/landscape.pdf
?? research/archive/20261213T175129Z/landscape.pdf.ots
?? research/archive/20261213T175129Z/landscape.tex
?? research/archive/20261213T175129Z/landscape.tex.ots
?? research/archive/20261213T175129Z/report.json
?? research/checks/landscape_normalizations.py

 .../archive/20261213T175129Z/landscape.pdf.ots     |  Bin 0 -> 840 bytes
 research/archive/20261213T175129Z/landscape.tex    | 1209 ++++++++++++++++++++
 .../archive/20261213T175129Z/landscape.tex.ots     |  Bin 0 -> 805 bytes
 research/archive/20261213T175129Z/report.json      |   34 +
 research/checks/landscape_normalizations.py        |   95 ++
 research/index.json                                |   20 +
 13 files changed, 1439 insertions(+), 6 deletions(-)
To https://github.com/scottnarmstrong/FPP-fluctuations.git
   ba62db5..e701b9e  HEAD -> main
e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f
## main...origin/main

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:53:20</summary>

````text
<current_time_reminder>It is 2026-12-13 17:53:20 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:53:25*

````text
exec
store('landv1git','e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f')
await eval(load('ff'))(`set -eu; for x in pdf tex;do git show origin/main:research/archive/20261213T175129Z/landscape.$x|sha256sum;done;git diff --name-only HEAD^ HEAD -- . ':(exclude)research/';git show origin/main:research/archive/20261213T145302Z/planar.pdf|sha256sum; git log -1 --oneline origin/main -- research; git diff --check HEAD^ HEAD -- research/LANDSCAPE.md research/checks`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c  -
6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74  -
6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d  -
e701b9e Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:53:25</summary>

````text
<current_time_reminder>It is 2026-12-13 17:53:25 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:53:32*

````text
send_message_to_user_async
{"message":"The [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.pdf) and [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md) are on `main` in [e701b9e](https://github.com/scottnarmstrong/FPP-fluctuations/commit/e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f). I verified the remote PDF and TeX hashes. The proposed limit is the **directed landscape**, giving the **KPZ fixed point** and reflected GUE Tracy–Widom fluctuations. The FPP implication is conditional on §7.1, especially the multisite Brownian comparison from Planar v3. I’ll continue testing the argument while the Bitcoin proof matures."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:53:32</summary>

````text
<current_time_reminder>It is 2026-12-13 17:53:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:54:07*

````text
exec
await eval(load("kf"))('status.md',String.raw`2026-12-13 17:53 UTC. Latest controlling user (17:03:19): “OK then let's not pursue this, let' freeze the manuscript and move on. The next thing i want you to prove: the scaling limit of the fluctuations! Let's get convergence to some sort of KPZ equation in 1+1 dimensions” cancels simplification/page project entirely; frozen 129pp Planar v3 unchanged, no more agents or tmux users (prior sessions closed). Standing instructions stamp every new major paper PDF with SHA256, OTS Bitcoin, update FPP-fluctuations research/ only and publish to main. No outside distribution, Lean, paper/pins or shared campaign. No independent reviewers unless user explicitly requests for this new problem. Goal strong complete proof proposals and honest risk assessment. User likes compact, beautiful paper, no author names or editorial status in title. Historical named reviewer requests for prior work completed. Skills route A completed in same conversation (latex-math-writing, exposition-standards, math-figures, cross-section-consistency, manuscript-audit self-review only; original paper in frozen form and new one as below). Do not alter any frozen pair. Refrain from inventing new unrelated work. Time budget until 2026-12-14 17:00:56 UTC. Reassess after further proof checks and receipt verification. No autowork, long waits only if no remaining meaningful work while waiting for Bitcoin. Check ALL_TOOLS for update_up_next (seems unavailable), then clock.sleep to wait a few minutes between BTC checks if appropriate. OTS calendars can take 1h. Share concise progress when real changes, no need to send repeated unchanged checks.
**Already sent result to user via async**: “The [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.pdf) and [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md) are on main in [e701b9e](https://github.com/scottnarmstrong/FPP-fluctuations/commit/e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f). I verified the remote PDF and TeX hashes. The proposed limit is the directed landscape, giving the KPZ fixed point and reflected GUE Tracy–Widom fluctuations. The FPP implication is conditional on §7.1, especially the multisite Brownian comparison from Planar v3. I’ll continue testing the argument while the Bitcoin proof matures.” All draft figures, pages inspected with pdftoppm, new paper compact with 5 TikZ figures. All 56 pairs registered and pending calendar operations verified. User-facing prior updates gave overview of all proofs (sections 3-10) and signs/stationary Airy/angle law, numerical checks, no loose suggestions of complete proof unconditional. Summary and proof map in /home/scott/FPP-fluctuations/research/LANDSCAPE.md also via text(load("kmap")). Web already consulted arxiv.org/abs/{1812.00309v7,2104.08210v4,1701.00018v3,2412.13032v3} all papers read relevant exact locations, use links in final for references as needed. Program.md records early ideas. New main deliverables fully written, self reviewed. Separate abstract criterion (Theorem B) independent of any previous lattice claims, unconditional proposed determinant martingale for KPZ fixed point in Cor6.3, full conditional convergence Theorem A and Cor10 etc. Circa 17:51 hash freeze output in checks/limit/freeze/v1, byte rebuild epoch 1797184258, sychronized at endpoint/landscape.tex pdf and main archive. NO CHANGES to those frozen files, if error document separate errata, corrected version only if significant. PDF fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c TeX 6fddd2efcf0a2d4c727938a1daa426357fb8b99ec6182eb9c5dface90cfb9e74. Planar v3 PDF 6d5fd0f120996524cd9002a6b80b86eb32b7694d6264949584b9e3b9dc49da5d archive/20261213T145302Z/planar.pdf verified block 979994. Read source in src/01.tex - 11.tex or frozen/v1 path when needed.
**Remaining**: (1) More adversarial own mathematical checks and improvements within scope, e.g. independent second route to central determinant proof, especially Brownian data and max-plus coupling limits. Prefer directly strengthen scaling argument as warranted without compromising frozen artifacts, avoid creating excessive alternate versions. No need to pursue other agendas indefinitely. (2) Monitor new BTC receipts B25 submitted 17:51:29 UTC to all 4 calendars. Use await eval(load("otscheck"))(load("otslandscape1")) where directory timestamps/20261213T175129Z-landscape-v1. If exit session_id, await via await tools.write_stdin({session_id:...,chars:"",yield_time_ms:6000}); can inspect pending calendars via (cd ...; ../../checks/ots-env/bin/ots --no-cache info landscape.pdf.ots). Verify with local script auto uses Blockstream, mempool.space, local hash PoW not full node. Need complete 3/3 confirmation. Then await eval(load("registrysync"))() and await eval(load("ffpush"))("Record Bitcoin proofs for Landscape v1") (if race git recovery helper load("ffrace")). Check remote hashes with ff git show origin/main:...|sha256sum. Log with ep to checks/stamps.md. User already explicitly asked publish research/ on main, bridge script handles nonoverlap. (3) Final self-contained plain answer when all work complete with links and limitations (conditional on §7.1 incl prior estimates, self-review only no Lean/external verification, limit KPZ fixed point not finite SPDE), actual hash receipt block and scope. No stub final if BTC pending and can still wait. No blocking on permission.
Tools V8 persisted helpers inspect text([load("k"),load("kf"),load("ep"),load("ff"),load("otscheck"),load("registrysync"),load("ffpush")]); k shell in /home/scott/FPP-exponents/endpoint/checks/limit, ep terminal in endpoint, ff terminal in /home/scott/FPP-fluctuations with source /home/scott/data/fpp-lean/env.sh. Editing private research despite other Lean agent activity expressly authorized main only in research/ no changes to any other dirs. All frozen sources read-only 
… [363 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:



````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:54:08</summary>

````text
<current_time_reminder>It is 2026-12-13 17:54:08 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:54:16*

````text
exec
await eval(load("ff"))(`ls lean/ledger | head -55; grep -niE '22\\.15|i:equal|response|23\\.3|planar|failure|counterexample' lean/ledger/ERRATA.md|tail -14|cut -c1-210; ls docs|head -22; git status -sb; git show -s --format=%s origin/main`,700)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

DECISIONS.md
DEVIATIONS.md
ERRATA.md
FINDINGS.md
landings.jsonl
INPUT-MAP.md
## main...origin/main
Archive Landscape v1 with the conditional KPZ scaling limit and Brownian criterion

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:54:16</summary>

````text
<current_time_reminder>It is 2026-12-13 17:54:16 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:54:34</summary>

**Developing Busemann proof**

**Exploring Busemann association**

**Testing finite-N increments**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:54:48</summary>

**Examining finite-N covariance**

**Testing sparse-zero covariance**

**Estimating failure probability**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:55:08</summary>

**Comparing influence decay**

**Modeling boundary biases**

**Defining recursive invariance**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:55:30</summary>

**Exploring a capacitary bridge**

**Developing a tilt identity**

**Developing BM invariance**

</details>

---

### Scott — 2026-12-13 17:55:32 UTC

Does this 28 page paper prove convergence of FPP to the directed landscape? we have the scaling limit

<details><summary>Context added by the Codex harness — 2026-12-13 17:55:32</summary>

````text
<current_time_reminder>It is 2026-12-13 17:55:32 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:55:38*

````text
send_message_to_user_async
{"message":"**Yes, conditional on the estimates in Planar v3.** Theorem A of the [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.pdf) gives convergence of the **entire four-variable passage field** in law, locally uniformly for \\(s<t\\), to the directed landscape. So if both proposed proofs hold, we have the scaling limit for the lattice laws covered by Planar v3. The critical input is the multisite Brownian comparison, Planar (22.15). I’ve checked the new proof myself. Neither independent review nor Lean verification has established the full chain yet."}
````
<details><summary>Output</summary>

````text
{"accepted":true}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:55:38</summary>

````text
<current_time_reminder>It is 2026-12-13 17:55:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:55:54</summary>

**Checking the proof gap**

**Extending the drift argument**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:56:09</summary>

**Verifying uniform cost bound**

**Checking pointwise lower bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:56:23</summary>

**Removing cut estimate**

**Matching deterministic horizons**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:56:28</summary>

**Checking covariance convergence**

</details>

*Tool call — 2026-12-13 17:56:29*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))(`p=${load('otslandscape1')}; cd ../../$p; cat report.json 2>/dev/null || ls; head -13 pending.json`,320)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:56:29 UTC"}
SHA256SUMS
SHA256SUMS.ots
landscape.pdf
landscape.pdf.ots
landscape.tex
landscape.tex.ots
pending.json
submission.txt
{
  "checked_at_utc": "2026-12-13T17:51:30+00:00",
  "manifest_sha256": "f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1",
  "file_count": 3,
  "bitcoin_proof_count": 0,
  "pending_attestations": {
    "https://alice.btc.calendar.opentimestamps.org": 3,
    "https://bob.btc.calendar.opentimestamps.org": 3,
    "https://btc.calendar.catallaxy.com": 3,
    "https://finney.calendar.eternitywall.com": 3
  },
  "headers": [],
  "proofs": [

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:56:29</summary>

````text
<current_time_reminder>It is 2026-12-13 17:56:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:56:50</summary>

**Preparing LANDSCAPE.md review**

**Appending proof note**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:57:01</summary>

**Bounding the normalized current**

**Comparing fixed-slope Brownian**

</details>

#### Astra — 2026-12-13 17:57:04 UTC

I found a second route to the mean-current identity. It uses the Brownian comparison only at the central tilt. The endpoint calculation then transfers Brownian invariance to other slopes, and the large-time parabola fixes the current. I’ll check this separately, since it narrows what the scaling proof needs from the earlier work.

<details><summary>Reasoning summary — 2026-12-13 17:57:22</summary>

**Comparing horizon costs**

**Testing variance monotonicity**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:57:36</summary>

**Checking variance comparison**

**Developing Busemann coupling**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:57:50</summary>

**Checking Monge difference bounds**

**Bounding arbitrary-horizon differences**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:58:00</summary>

**Deriving positive sigma**

**Testing zero-amplitude case**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:58:13</summary>

**Verifying the variance contradiction**

**Reducing proof to estimates**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:58:25</summary>

**Refining Busemann proof**

</details>

*Tool call — 2026-12-13 17:58:27*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))(`p=../../planar.tex; grep -nE 'Busemann|infinite.strip limit|horizon|squeeze' "$p" |head -12; cd ../../; grep -nE 'Busemann|squeeze' checks/extended-v1.tex |tail -18`,900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 17:58:27 UTC"}
Warning: truncated output (original token count: 1293)
Total output lines: 13

320:The assertion about a walk follows by testing it in the increased weights. For the norm comparison apply Jacquet's theorem~\cite[Theorem~1.5]{J} to the \emph{increased} law, still useful. The pattern of a horizontal bond of weight at least~$v_*+1$ has positive probability and satisfies the two-face condition of~\cite[Definition~1.2]{J} with normals~$\pm e_1$. With probability at least~$1-C\exp(-c|z|)$ every new geodesic to~$z$ uses at least~$c|z|$ such bonds. Testing it in the old field gives the first comparison on passing to the limit. The second follows since an old geodesic pays at least~$\Tmin |z|_1+(v_*-\Tmin)(T^+(0,z)-T(0,z))$.
333:Consecutive strips are independent. Paths between faces touch them only at the ends since boundary vertices have degree one. A unit strip has only horizontal edges.
341:Crossings in opposite orders on the two faces meet by planarity, extending the ends horizontally if necessary. Exchanging tails gives the Monge inequality
434:Indeed, from any one start, routes within~$3h$ of optimal for that start stay within radius~$C(N+h+Y)$, with~$\PP(Y>u)\le C\exp(-c_1u)$. Compare with a horizontal crossing. At transverse distance~$r\ge N$ the crossing costs at least~$(\mv-\kappa/2)r-CN$ before prices except with probability~$C\exp(-c_1 r)$ by~\eqref{b:tail}. Thus~\eqref{c:lip} bounds the terminal displacement, then~\eqref{b:length} bounds the radius, erasing loops up to each visit. This gives attainment and all cost moments, also for~$V$ from any vertex. Count the area and use~\eqref{c:band}.
719:On a minimizing tail from~$p$, between the last visit to radius~$R$ before first reaching~$2R$ and that first hit, choose a good~$x$. Take the next vertex~$y$ at distance~$\ell$ from~$x$ and put~$z=y-x$. Translate~$[x,y]$ horizontally by at most~$2h+3…393 tokens truncated…he old field. The latter is certain when both original endpoints have strict type~$2$.
1506:Otherwise take~$(n-z_1)/S$ bounded and~$q$ a limit of~$\zeta(1,t)$ with~$g'(t)=p$ in~\eqref{s:terminal}. From each vertex~$x$ in a fixed scaled ball the remainder is within three of optimal with terminal price. Its terminal height~$y$ satisfies~$|y-x_2|=O(S)$ by comparison with a horizontal exit, since the price saves at most~$(\mv-\kappa)|y-x_2|$ and the lower test at radius comparable to~$S+|y-x_2|$ has error~$o(S+|y-x_2|)$. Compare now to the rounded exit of slope~$t$. The local strip tests and~$\Lip f_1=o(1)$ bound the remaining cost before prices minus~$\ell_t$ by~$o(S)$. Split at the switch for earlier vertices, or start at the switch and split at a later vertex. Nonnegativity of the norm minus the support gives~\eqref{s:coneform}. Here~$q_1>0$ and~$e_1\ge\beta$ for unit~$e\in\mathcal K$ by~\eqref{s:forward}.
1542:Extend~$\pi_2$ horizontally beyond both faces to the boundary of a larger rectangle,
… [792 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:58:27</summary>

````text
<current_time_reminder>It is 2026-12-13 17:58:27 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 17:58:32 UTC

The second route works at the level of the continuum criterion. I’ve also found a way to compare long strips directly by ordering their optimal endpoints. Together these should let us replace the family of Brownian comparisons with a single boundary-profile limit in each direction. I’m checking the converse, which would tell us exactly how much of the KPZ conclusion that input contains.

*Tool call — 2026-12-13 17:58:34*

````text
exec
await eval(load('k'))(`p=../extended-v1.tex;grep -nE '\\\\(section|subsection|begin\\{(proposition|lemma|theorem)\\})' $p |awk -F: '$1>=6000 && $1<=7030'|tail -46; sed -n '6958,6988p' $p;grep -nE 'Busemann|horizon|infinite-strip' $p|tail -7`,1550)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 2155)
Total output lines: 84

6159:\section{Direction estimates at an interior vertex}\label{geom:sec}
6169:\subsection{Local tests}\label{geom:local}
6188:\begin{lemma}\label{geom:dir}
6217:\subsection{A short interval in a long strip}
6221:\begin{lemma}\label{geom:transfer}
6241:\section{Counting visits in the presence of ties}\label{split:sec}
6245:\begin{proposition}\label{split:small}
6255:\subsection{Two conditional estimates}\label{split:tests}
6263:\begin{lemma}\label{split:price}
6284:\subsection{A recurrence across strips}
6351:\section{Removing the power loss}\label{occ:sec}
6357:\subsection{Sums along connected sets}\label{occ:animal}
6361:\begin{lemma}\label{occ:greedy}
6384:\subsection{How many cells a path visits}
6393:\begin{lemma}\label{occ:cells}
6415:\subsection{A local test for two routes}\label{occ:two}
6433:\begin{lemma}\label{occ:rare}
6449:\subsection{Counting the additional vertices}\label{occ:count}
6538:\section{Extending a geodesic in both directions}\label{doub:sec}
6542:\subsection{Counting pairs of intervals}
6558:\subsection{A chord between two interior visits}
6562:\begin{lemma}\label{doub:chord}
6637:\subsection{Counting first visits in many directions}
6670:\section{Coalescence in a strip and in the plane}\label{join:sec}
6680:\begin{theorem}\label{join:both}
6695:\subsection{The tilted terminal}
6712:\subsection{An interval property for ordered endpoints}
6714:\begin{lemma}\label{join:order}
6726:\subsection{The lists in the strip}\label{join:lists}
6740:\subsection{The cost of a return near an endpoint}\label{join:last}
6750:\begin{lemma}\label{join:exit}
6760:\subsection{The lists in the full plane}
6805:\subsection{Lower bounds for the lists}
6820:\section{Infinite paths in a fixed direction}\label{ray:sec}
6824:\begin{theorem}\label{ray:main}
6834:\subsection{Comparing two tilts}\label{ray:monge}
6860:\subsection{First visits on the way to a distant point}
6864:\begin{lemma}\label{ray:sector}
6883:\subsection{A common price on a short strip}\label{ray:price}
6922:\subsection{Existence, uniqueness and coalescence}
6936:\subsection{The probability of separate rays}
6940:\begin{theorem}\label{ray:join}
6959:\subsection{Directional passage-time differences}
6988:\section{Returning to a revealed column}\label{site:sec}
6996:\subsection{Conditional probabilities and visits}
7016:\subsection{Local geometry}\label{site:local}

\subsection{Directional passage-time differences}

An immediate consequence is the existence of the Busemann function as an ordinary limit. For fixed~$t$ in the full plane put
\begin{equation}\label{ray:buse}
 B_t(a,b)=\lim_{\substack{|z|\to\infty\\\widehat z\to e(t)}}
                  \big(T(a,z)-T(b,z)\big)\,.
\end{equation}
Use~$\widehat B_t$ for the analogous difference in the half-plane for boundary starts, writing just their heights as arguments. Couple all these variables using the same we
… [3349 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:58:34</summary>

````text
<current_time_reminder>It is 2026-12-13 17:58:34 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 17:58:38*

````text
exec
await eval(load('k'))(`p=../extended-v1.tex;sed -n '6834,6862p;6964,6987p' $p;grep -nE '\\\\label\\{[^}]*(flat|monge)' $p |tail -13`,1500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\subsection{Comparing two tilts}\label{ray:monge}

Write
\begin{equation}\label{ray:G}
 G_{S,q}(i)=F_{S,q}(i)-qi
          =\min_z\{D_S(i,z)-qz\}\,.
\end{equation}
For~$q_-<q_+$ in~$(-\mv,\mv)$ and~$i<j$ we have
\begin{align}
 G_{S,q_+}(j)-G_{S,q_+}(i)&\le G_{S,q_-}(j)-G_{S,q_-}(i)\,,\label{ray:mono}\\
 \E\big[(G_{S,q_-}-G_{S,q_+})(j)-(G_{S,q_-}-G_{S,q_+})(i)\big]
     &=(q_+-q_-)(j-i)\,.\label{ray:gap}
\end{align}
Indeed take optimal terminal heights~$y_+$ for~$i$ at~$q_+$ and~$y_-$ for~$j$ at~$q_-$. If~$y_+\ge y_-$, swap the starts and use~\eqref{b:monge}. Otherwise, writing~$G_\pm=G_{S,q_\pm}$, use
\begin{equation*}
 (G_+-G_-)(j)\le-(q_+-q_-)y_-\le-(q_+-q_-)y_+\le(G_+-G_-)(i)\,.
\end{equation*}
The expectation identity follows from stationarity of~$F_{S,q}$.

On an integer interval~$I$ suppose the optimal terminal heights at~$q_+$ from \emph{all} starts in~$I$ lie above~$y$, and those at~$q_-$ below~$y$. Then
\begin{equation}\label{ray:pin}
 G_+(j)-G_+(i)\le D_S(j,y)-D_S(i,y)\le G_-(j)-G_-(i)
 \qquad(i<j\text{ in }I)\,.
\end{equation}
Use~\eqref{b:monge} to exchange the two starts, first for~$i$ at~$q_+$ and~$j$ going to~$y$, then for~$i$ going to~$y$ and~$j$ at~$q_-$. These inequalities require only one such choice of the optimal terminal heights.

\subsection{First visits on the way to a distant point}

Fix a finite set of starts. In the full plane we may translate the first coordinate so that these sites have nonnegative first coordinates. We will also use this argument for paths in strips starting on the left face. All constants in this subsection can depend on the fixed set.
                  \big(T(a,z)-T(b,z)\big)\,.
\end{equation}
Use~$\widehat B_t$ for the analogous difference in the half-plane for boundary starts, writing just their heights as arguments. Couple all these variables using the same weights.

\begin{corollary}\label{ray:limits}
Almost surely the differences in~\eqref{ray:buse} are eventually constant along every indicated sequence, simultaneously for all pairs. The same holds for the half-plane. Moreover
\begin{align}
 \E B_t(a,b)&=\ell_t(b-a)\,,\label{ray:mean}\\
 \widehat B_t(i,j)&=\lim_{S\to\infty}\big(G_{S,p}(i)-G_{S,p}(j)\big)
 \quad\text{almost surely and in }L^1\,.\label{ray:incr}
\end{align}
Uniformly in~$i,j,t$, the difference~$B_t((0,i),(0,j))-\widehat B_t(i,j)$ has a stretched exponential tail in absolute value.
\end{corollary}

\begin{proof}
Take a common vertex of the limiting rays from the two starts. By Theorem~\ref{ray:main} the paths to the distant endpoints eventually both pass through that vertex. The difference is then just the difference of the distances to it. This proves eventual constancy. The same proof applies to the tilted minimizers for~\eqref{ray:incr}, since they converge locally to the half-plane rays and have a common continuation after meeting. For any fixed common vertex the distances from the starts in the increasing strips eventually equa
… [1852 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 17:58:38</summary>

````text
<current_time_reminder>It is 2026-12-13 17:58:38 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 17:58:59</summary>

**Deriving direct estimates**

**Exploring Busemann stationarity**

**Checking conditional independence**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:59:16</summary>

**Partitioning left/right variables**

**Probing theorem consistency**

**Examining quadratic variation**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:59:28</summary>

**Deriving Gaussian score identity**

**Exploring direct transform method**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:59:46</summary>

**Checking increment monotonicity**

**Deriving comparator proof**

**Setting asymptotic scales**

</details>

<details><summary>Reasoning summary — 2026-12-13 17:59:59</summary>

**Building continuum Monge sandwich**

**Establishing optimizer separation**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:00:10</summary>

**Comparing lattice-Brownian boundaries**

**Formulating Monge scale comparison**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:00:24</summary>

**Checking compactness criterion**

**Checking stationary-law uniqueness**

</details>

*Tool call — 2026-12-13 18:00:27*

````text
exec
text(await tools.clock__curr_time({}));await eval(load("otscheck"))(load("otslandscape1"))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.2 seconds
Output:

{"current_time":"2026-12-13 18:00:27 UTC"}
{"chunk_id":"680701","wall_time_seconds":1.00281824,"session_id":90336,"original_token_count":0,"output":""}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:00:29</summary>

````text
<current_time_reminder>It is 2026-12-13 18:00:29 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:00:29</summary>

````text
<command_sessions>running 90336</command_sessions>
````

</details>

*Tool call — 2026-12-13 18:00:32*

````text
exec
text(await tools.write_stdin({session_id:90336,chars:"",yield_time_ms:5000,max_output_tokens:440}))

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"chunk_id":"66ecab","wall_time_seconds":0.000011462,"exit_code":0,"original_token_count":249,"output":"Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction f15f40a1e0ab3e78c0717df57b4ae0e1ac58afb48efcad18a1eb9034e0ce2593; waiting for 6 confirmations\nCalendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain\nCalendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain\nCalendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain\nFailed! Timestamp not complete\n{\n \"checked_at_utc\": \"2026-12-13T18:00:29+00:00\",\n \"manifest_sha256\": \"f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1\",\n \"file_count\": 3,\n \"bitcoin_proof_count\": 0,\n \"pending_attestations\": {\n  \"https://alice.btc.calendar.opentimestamps.org\": 3,\n  \"https://bob.btc.calendar.opentimestamps.org\": 3,\n  \"https://btc.calendar.catallaxy.com\": 3,\n  \"https://finney.calendar.eternitywall.com\": 3\n },\n \"verification\": \"Local SHA-256 and OTS receipt checks. No confirmed Bitcoin attestation yet.\"\n}\n"}
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:00:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:00:32 UTC.</current_time_reminder>
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:00:32</summary>

````text
<command_sessions>none</command_sessions>
````

</details>

#### Astra — 2026-12-13 18:00:37 UTC

I now get the converse too, assuming the geometric estimates. The full landscape limit is equivalent to a Brownian limit for a single long-strip profile at the exact tangent slope. This clarifies why Planar (22.15) carries so much weight. I’ll record the shorter argument separately so the 28-page version stays fixed.

<details><summary>Reasoning summary — 2026-12-13 18:00:51</summary>

**Verifying slope-family criterion**

**Checking Monge squeeze**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:01:00</summary>

**Defining U_theta via limits**

</details>

*Tool call — 2026-12-13 18:01:01*

````text
exec
await eval(load('k'))(`p=refs/1701.00018.txt; sed -n '1632,1674p' "$p";p=../extended-v1.tex;grep -n 'Comparing two tilts' $p; cd ../../;grep -R -F 'extended.pdf)' /home/scott/FPP-fluctuations/research/README.md|head -1`,970)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

An important consequence is that the fixed point is not just a Markov process in t, it is also a Markov
process sideways, in x. This may partially explain results like the recent two time formulas [Joh17;
Joh19; BL19; JR19]. At any rate, it means that while our description of the KPZ fixed point as a
Markov process in t is the first characterization of the field, it is far from a complete description (see
also Rem. 4.23).
Remark 4.11. (Locality) There are various notions of locality, the domain Markov property above
being one; an even stronger statement of locality would follow if we knew the sharp version G∂A =
σ({h(t, x), (t, x) ∈ ∂A}).
More concretely, one could ask whether
         Ph0 (h(t, xi ) ≤ ai , i = 1, . . . , M ) − Phδ (h(t, xi ) ≤ ai , i = 1, . . . , M ) = o(t)   (4.11)
                                                     0

as t → 0 whenever hδ0 ∈ UC is such that hδ0 (y) = h0 (y) for |y − xi | < δ for one of the i. From
the variational formula (4.18), it is fairly straightforward to bound the left hand side of (4.11) by
exp{−Cδ 3 /t2 } providing a strong statement of locality. Presumably this could differentiate between
the true fixed point and the non-local stochastic PDE suggested in footnote 13. The functions have to
be in UC; if they are allowed to grow quadratically there are counterexamples.
Remark 4.12. (Uniqueness and strong KPZ universality conjectures) The KPZ fixed point is
expected to be the unique non-trivial (i.e. non-zero) space-time field satisfying locality in the sense of
(4.11) and Thm. 4.5(i,iii,iv) (the inviscid limit given by (1.3) satisfies all but (iii)).
The strong KPZ universality conjecture states that the KPZ fixed point is the limit under the 1:2:3
scaling of all models in the KPZ universality class. This last statement can alternately be interpreted as
the definition of the universality class. Note that it appears to exclude models such as vicious walkers
and random matrices, which have KPZ type fluctuations but seem to lack a meaningful analogue of a
large class of initial conditions.

   From Thm. 3.9 we obtain
Theorem 4.13. (Hölder 12 − regularity in space) Fix t > 0, h0 ∈ UC, and let h(t) denote the fixed
point at time t. Then for each β ∈ (0, 1/2) and M < ∞,
                                     lim P(kh(t)kβ,[−M,M ] ≥ A) = 0.                                  (4.12)
                                    A→∞
                                                   THE KPZ FIXED POINT                                                        26

   The bounds on the trace norms used to prove Thm. 4.13 also yield the local Brownian property for
                                                                 hypo(h0 )
the fixed point (the proof is exactly the same as [QR13a], with Kt         replacing B0 there).
Theorem 4.14. (Local Brownian behavior) For any t > 0 and any initial condition h0 ∈ UC,
h(t, x) is locally Brownian in x in the sense25 that for each y ∈
… [729 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:01:01</summary>

````text
<current_time_reminder>It is 2026-12-13 18:01:01 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:01:22</summary>

**Deriving m(t,d) additivity**

**Deriving σ matching**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:01:35</summary>

**Showing S_t deterministic**

**Checking variance additivity**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:01:42</summary>

**Checking two-price rate assumptions**

</details>

*Tool call — 2026-12-13 18:01:45*

````text
exec
text([load("kroot"),load("epedit")]);await eval(load('k'))(`p=../../landscape.tex; grep -nE '\\\\label\\{eq:(dual|tilt|YD|linearwalk|envelope|high|profile|Brownian|walk|functional|normalize|split|gen|Kn|current|invariant|local|regular|low|composition|approx)\\}' $p |cut -c1-90; grep -E '^\\\\newlabel\\{eq:(dual|tilt|YD|linearwalk|envelope|high|profile|Brownian|walk|functional|normalize|split|gen|Kn|current|invariant|local|regular|low|composition|approx)\\}' out/landscape.aux|cut -c1-43; find ../.. -maxdepth 1 -iname 'boundary*' -o -iname 'profile*'; ls /home/scott/FPP-fluctuations/research/archive/20261213T115242Z/ |head`,708)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
118:\begin{equation}\label{eq:Kn}
182:\begin{equation}\label{eq:composition}
191:   &\le C\exp(-c v^\kappa)\,,\label{eq:high}\\
193:   &\le C\exp(-c v^\omega)\,.\label{eq:low}
196:\begin{equation}\label{eq:regular}
203:\begin{equation}\label{eq:local}
208:\begin{equation}\label{eq:approx}
216: \K_t^*B(\cdot)-\K_t^*B(0)&\law B(\cdot)\,,\label{eq:invariant}\\
217: -\E[\K_t^* B_d(0)]&=t d^2/4\qquad (|d|\le d_0)\,.\label{eq:current}
234:\begin{equation}\label{eq:envelope}
279:\begin{equation}\label{eq:YD}
301:\begin{equation}\label{eq:dual}
306:\begin{equation}\label{eq:gen}
314:\begin{equation}\label{eq:split}
370:\begin{equation}\label{eq:tilt}
799:\begin{equation}\label{eq:walk}
816:\begin{equation}\label{eq:profile}
828:\begin{equation}\label{eq:Brownian}
869:\begin{equation}\label{eq:normalize}
877:\begin{equation}\label{eq:functional}
941:\begin{equation}\label{eq:linearwalk}
\newlabel{eq:Kn}{{1.2}{1}{Introduction}{equ
\newlabel{eq:composition}{{2.2}{3}{A Browni
\newlabel{eq:high}{{2.3}{3}{Geometry}{equat
\newlabel{eq:low}{{2.4}{3}{Geometry}{equati
\newlabel{eq:regular}{{2.5}{3}{Geometry}{eq
\newlabel{eq:local}{{2.6}{3}{Local dependen
\newlabel{eq:approx}{{2.7}{4}{Local depende
\newlabel{eq:invariant}{{2.8}{4}{Brownian b
\newlabel{eq:current}{{2.9}{4}{Brownian bou
\newlabel{eq:envelope}{{2.11}{4}{Two conseq
\newlabel{eq:YD}{{3.4}{5}{Localizing the ch
\newlabel{eq:dual}{{3.5}{6}{Separating the 
\newlabel{eq:gen}{{3.6}{6}{Separating the e
\newlabel{eq:split}{{3.7}{6}{}{equation.44}
\newlabel{eq:tilt}{{3.8}{7}{The cubic facto
\newlabel{eq:walk}{{7.4}{18}{Costs in a win
\newlabel{eq:profile}{{7.6}{19}{Paths and p
\newlabel{eq:Brownian}{{7.8}{19}{Brownian c
\newlabel{eq:normalize}{{7.12}{20}{A single
\newlabel{eq:functional}{{7.13}{20}{}{equat
\newlabel{eq:linearwalk}{{8.3}{22}{A parabo
../../profiles.tex
../../profiles.pdf
SHA256SUMS
SHA256SUMS.ots
extended.pdf
extended.pdf.ots
extended.tex
extended.tex.ots
report.json

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:03:43</summary>

````text
<current_time_reminder>It is 2026-12-13 18:03:43 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:03:45*

````text
exec
text([load("k"),load("kf"),load("ke"),load("kr"),load("kpatch"),load("kpages"),load("stampEP"),load("epedit"),load("ff")])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["async(cmd,max=2300,wait=5000)=>{let r=await tools.exec_command({cmd:\"umask 077; \"+cmd,workdir:load('kroot'),max_output_tokens:max,yield_time_ms:wait});text(r.output); if(r.exit_code!==0)text(r.exit_code??r.session_id)}","async(f,t,append=false)=>await eval(load('k'))(\"cat \"+(append?\">>\":\">\")+\" \"+f+\" <<'__KPROOF__'\\n\"+t.trimEnd()+\"\\n__KPROOF__\")","async(f,func)=>{let t=await eval(load('kr'))(f);let s=func(t);if(s==t||!s)throw Error('unused '+f);await eval(load('kf'))(f,s)}","async f=>(await tools.exec_command({cmd:'cat '+f,workdir:load('kroot'),max_output_tokens:100000})).output","async (n,pairs)=>{let f=typeof n==\"number\"?\"src/\"+String(n).padStart(2,\"0\")+\".tex\":n;await eval(load(\"ke\"))(f,s=>{for(let [x,y] of pairs){if(!s.includes(x))throw Error(\"Missing \"+x); s=s.replace(x,y)}return s})}","async (start,end=start,sz=640,perrow=2)=>{let r=await tools.exec_command({cmd:\"set -eu; cd out; mkdir -p samples; nice -n 12 pdftoppm -scale-to-x \"+sz+\" -scale-to-y -1 -f \"+start+\" -l \"+end+\" -png landscape.pdf samples/page; if [ \"+start+\" -ne \"+end+\" ]; then export MAGICK_THREAD_LIMIT=1; nice -n 12 montage $(printf 'samples/page-%02d.png ' $(seq \"+start+\" \"+end+\")) -geometry +3+3 -tile \"+perrow+\"x -background '#c9c9c9' samples/image.png; fi\",workdir:load(\"kroot\"),yield_time_ms:10000});if(!r.exit_code) image(await tools.view_image({path:load(\"kroot\")+\"/out/samples/\"+(start===end?\"page-\"+String(start).padStart(2,\"0\"):\"image\")+\".png\"}));else text(r)}","async(label,selection=\"*.pdf *.tex ../*.pdf ../*.tex\",first=false)=> {if (!/^[a-z0-9-]+$/.test(label))throw Error(\"label\");let r=await tools.exec_command({cmd:`set -eu\nd=timestamps/$(date -u +%Y%m%dT%H%M%SZ)-${label}\nmkdir -p timestamps; mkdir \"$d\"\ncp -p ${selection} \"$d\"/\n${first ? 'mkdir \"$d\"/prior; cp -p checks/*-v*.sha256 checks/*-v*.tex \"$d\"/prior/; cp -p checks/frozen-v1 \"$d\"/prior/' : ''}\necho \"$d\"\n(cd \"$d\" && { sha256sum *.pdf *.tex ${first ? 'prior/*': ''} > SHA256SUMS; sha256sum --check SHA256SUMS | tail -3; sha256sum SHA256SUMS; })\n(cd \"$d\" && ../../checks/ots-env/bin/ots --no-cache stamp --timeout 15 SHA256SUMS *.pdf *.tex > submission.txt 2>&1 || cat submission.txt; cat submission.txt | tail -12; ls *.ots | wc -l; if test -f SHA256SUMS.ots; then ../../checks/ots-env/bin/ots --no-cache info SHA256SUMS.ots | tail -14; fi)\n`, workdir:\"/home/scott/FPP-exponents/endpoint\",yield_time_ms:1000});text(r);return r;}","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}","async(cmd,max_output_tokens=3500)=>{let r=await tools.exec_command({cmd:\"source /home/scott/data/fpp-lean/env.sh && \"+cmd,workdir:load(\"ffdir\"),max_output_tokens}); text(r.output); if (r.exit_code!==0) text(
… [29 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:03:46</summary>

````text
<current_time_reminder>It is 2026-12-13 18:03:46 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:03:49*

````text
exec
await eval(load('k'))("cat status.md; cat src/00.tex build.sh; ls -la ../../boundary* ../../checks/boundary*; ls -d alt*",4000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2026-12-13 17:53 UTC. Latest controlling user (17:03:19): “OK then let's not pursue this, let' freeze the manuscript and move on. The next thing i want you to prove: the scaling limit of the fluctuations! Let's get convergence to some sort of KPZ equation in 1+1 dimensions” cancels simplification/page project entirely; frozen 129pp Planar v3 unchanged, no more agents or tmux users (prior sessions closed). Standing instructions stamp every new major paper PDF with SHA256, OTS Bitcoin, update FPP-fluctuations research/ only and publish to main. No outside distribution, Lean, paper/pins or shared campaign. No independent reviewers unless user explicitly requests for this new problem. Goal strong complete proof proposals and honest risk assessment. User likes compact, beautiful paper, no author names or editorial status in title. Historical named reviewer requests for prior work completed. Skills route A completed in same conversation (latex-math-writing, exposition-standards, math-figures, cross-section-consistency, manuscript-audit self-review only; original paper in frozen form and new one as below). Do not alter any frozen pair. Refrain from inventing new unrelated work. Time budget until 2026-12-14 17:00:56 UTC. Reassess after further proof checks and receipt verification. No autowork, long waits only if no remaining meaningful work while waiting for Bitcoin. Check ALL_TOOLS for update_up_next (seems unavailable), then clock.sleep to wait a few minutes between BTC checks if appropriate. OTS calendars can take 1h. Share concise progress when real changes, no need to send repeated unchanged checks.
**Already sent result to user via async**: “The [28-page paper](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/archive/20261213T175129Z/landscape.pdf) and [proof map](https://github.com/scottnarmstrong/FPP-fluctuations/blob/main/research/LANDSCAPE.md) are on main in [e701b9e](https://github.com/scottnarmstrong/FPP-fluctuations/commit/e701b9e14e01ffcdac1e060c23ffa77e3d7e8c7f). I verified the remote PDF and TeX hashes. The proposed limit is the directed landscape, giving the KPZ fixed point and reflected GUE Tracy–Widom fluctuations. The FPP implication is conditional on §7.1, especially the multisite Brownian comparison from Planar v3. I’ll continue testing the argument while the Bitcoin proof matures.” All draft figures, pages inspected with pdftoppm, new paper compact with 5 TikZ figures. All 56 pairs registered and pending calendar operations verified. User-facing prior updates gave overview of all proofs (sections 3-10) and signs/stationary Airy/angle law, numerical checks, no loose suggestions of complete proof unconditional. Summary and proof map in /home/scott/FPP-fluctuations/research/LANDSCAPE.md also via text(load("kmap")). Web already consulted arxiv.org/abs/{1812.00309v7,2104.08210v4,1701.00018v3,2412.13032v3} all papers read relevant exact locations, use links in final f
… [7504 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:03:49</summary>

````text
<current_time_reminder>It is 2026-12-13 18:03:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:03:51*

````text
exec
await eval(load('k'))("cat src/{01,02,03}.tex",10000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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

<details><summary>Context added by the Codex harness — 2026-12-13 18:03:51</summary>

````text
<current_time_reminder>It is 2026-12-13 18:03:51 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:03:54*

````text
exec
await eval(load('k'))("cat src/{07,08,09,11}.tex",11500)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

\section{The lattice estimates and the choice of units}\label{sec:inputs}

We turn to Theorem~\ref{th:lattice}. We state all the lattice estimates we take from~\cite{P}. We continue to write~$\theta$ for the physical slope. In the first coordinate direction the transverse coordinate, tilt and supporting functional are
\begin{equation}\label{eq:linear}
 P_\theta(z)=z_2-\theta z_1\,,\qquad p=g'(\theta)\,,\qquad
 \ell_\theta(z)=g(\theta)z_1+p P_\theta(z)\,.
\end{equation}
For~$q$ near such a~$p$ write
\begin{equation}\label{eq:dualshape}
 \psi(q)=\min_u\{g(u)-qu\}\,,\qquad g'(\theta_q)=q\,.
\end{equation}
All slope bounds below are uniform on the indicated chart. For the geometric estimates one can enlarge the chart to any fixed bounded interval as in~\cite[\S18]{P}. A variable has a uniform stretched exponential tail if the probability of exceeding~$v\ge1$ is at most~$C\exp(-c v^\omega)$ with fixed positive constants.

\subsection{Inputs from planar first-passage percolation}\label{sec:precise}

For lattice sites~$u,v$ with~$l=v_1-u_1\ge2$, let~$D(u,v)$ be the minimum cost within the strip between their columns, omitting vertical edges on both faces. Consecutive strips use disjoint edges. Write~$D_N(i,j)=D((0,i),(N,j))$ and
\begin{equation}\label{eq:flat}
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

For bounded chord slopes, $D(u,v)-T(u,v)$ has a uniform stretched exponential tail. In any time interval of length~$8s$, $s\ge2$, take a reference line of slope~$\theta$ and let~$Y$ be vertical distance from this line. For some fixed~$u_*>0$ and a single~$Z\ge1$ of u
… [26336 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:03:54</summary>

````text
<current_time_reminder>It is 2026-12-13 18:03:54 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:04:02*

````text
exec
await eval(load("k"))("ls ../ | head -100; ls -l ../../planar*; grep -n -E '^\\\\(section|subsection|subsubsection)' ../../planar.tex |tail -110",2800);text([load('otscheck'),load('otslandscape1'),load('ffpush'),load("epfreeze")])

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
lattice-v2.sha256
lattice-v2.tex
lattice.md
layers-check.md
layers-v1.inventory
layers-v1.sha256
layers-v1.tex
limit
linear-v1.sha256
linear-v1.tex
links-v1.sha256
links-v1.tex
lower-ideas.md
lower-v1.sha256
lower-v1.tex
marks-check.md
marks-v1.inventory
marks-v1.sha256
marks-v1.tex
martingale.md
merging.md
microscopic-check.md
microscopic-v1.inventory
-rw-r-----+ 1 scott scott 1176163 Dec 13 14:52 ../../planar.pdf
-rw-r-----+ 1 scott scott  451086 Dec 13 14:52 ../../planar.tex
983:\subsection{Large deviations}\label{u:large}
1019:\section{Balancing two endpoint penalties}\label{u:pen}
1023:\subsection{Choosing the faces}\label{u:adapt}
1084:\subsection{From free paths to strip crossings}
1138:\subsection{Balance at the two ends}\label{u:bal}
1215:\subsection{The cost at equal centers}\label{u:central}
1248:\section{The upper bound rules out corners}\label{u:smooth}
1314:\section{The direction of a path at a contact}\label{s:orient}
1338:\subsection{Local estimates in a strip}\label{s:tests}
1362:\subsection{Tests at a random contact}
1382:\subsection{The choice of translation distance}\label{s:m}
1429:\section{A gain from separating the starts}\label{s:separate}
1433:\subsection{The transfer expense}\label{s:loss}
1456:\subsection{A change of type}\label{s:switch}
1488:\subsection{The geometry near a switch}\label{s:cone}
1569:\section{Pinning the destination}\label{s:pin}
1636:\subsection{Integration and summation by parts}
1667:\section{How flat can the shape be?}\label{f:flat}
1682:\subsection{Using only the extreme slopes}\label{f:extremes}
1715:\subsecti
… [6899 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:04:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:04:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:04:07*

````text
exec
await eval(load('k'))("sed -n '3055,3252p' ../../planar.tex",6250)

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
… [11198 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:04:07</summary>

````text
<current_time_reminder>It is 2026-12-13 18:04:07 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:04:14*

````text
exec
await eval(load('k'))("cat src/{04,05,06}.tex",10600)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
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

<details><summary>Context added by the Codex harness — 2026-12-13 18:04:14</summary>

````text
<current_time_reminder>It is 2026-12-13 18:04:14 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:04:30</summary>

**Pondering harmonic-cumulant route**

</details>

*Tool call — 2026-12-13 18:04:32*

````text
exec
text([load("kmap"),load("ep"),load("kwt"),load("otsarchive"),load("registrysync")]);await eval(load("k"))("ls refs; cat out/landscape.aux | grep -E 'lem:split|lem:local|eq:profile|eq:high|eq:current|eq:invariant|eq:regular|eq:local|eq:approx|eq:gen|eq:composition|eq:flat|eq:Kn|th:identify'; sed -n '6830,6869p' ../extended-v1.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["# From planar first-passage percolation to the directed landscape\n\n[Landscape v1, 28 pages](archive/20261213T175129Z/landscape.pdf) · [TeX](archive/20261213T175129Z/landscape.tex) · [Hashes and receipts](README.md#the-kpz-scaling-limit) · [Planar v3](archive/20261213T145302Z/planar.pdf)\n\n## Status and scope\n\nThis is a proposed proof, checked by its drafter. It has no independent referee report or Lean certification. The earlier lattice manuscript is frozen. Its estimates are **hypotheses** in this paper. The dependence on the long-strip Brownian comparison is particularly important. The one-third exponent by itself does not give the transition law.\n\n| Result | Scope | Location |\n|---|---|---|\n| Theorem A | Conditional convergence of the four-variable reward to the directed landscape, locally uniformly in law away from equal times, along every deterministic sequence of slopes in the chart | [Statement and consequences](archive/20261213T175129Z/landscape.tex#L123-L155) · [Proof](archive/20261213T175129Z/landscape.tex#L1081-L1083) |\n| Theorem B | A characterization of the continuum metric under composition, independence of time intervals, stationarity, bounds, local approximation and two Brownian identities | [Assumptions](archive/20261213T175129Z/landscape.tex#L174-L229) · [Conclusion](archive/20261213T175129Z/landscape.tex#L710-L742) |\n| Corollary 6.3 | Determinant martingales and a tilted Airy–Brownian maximum identity for the KPZ fixed point itself, using published landscape results and no lattice input | [Statement and proof](archive/20261213T175129Z/landscape.tex#L744-L767) |\n| Corollaries 10.1–10.3 | Conditional limits of evolutions from profiles, all walks within a vanishing fraction of the fluctuation scale of the optimum, and two angular regimes | [Section 10](archive/20261213T175129Z/landscape.tex#L1084-L1184) |\n\nThe lattice time coordinate is a spatial coordinate along the direction of travel. Paths can return to columns they have already visited. The height is the supporting linear functional **minus** the first-passage cost. At a fixed endpoint the opposite convention, passage time minus time constant, gives the reflected GUE Tracy–Widom law. Centering at the mean also subtracts the mean of that law. The limiting process at fixed weight law is the KPZ fixed point. There is no claim of a finite-time KPZ stochastic PDE limit.\n\n## Inputs from Planar v3\n\nAll references in this table are to the [129-page version](archive/20261213T145302Z/planar.pdf). The target statements are collected in [Section 7.1 of Landscape](archive/20261213T175129Z/landscape.tex#L781-L836).\n\n| Lattice input | Where it enters |\n|---|---|\n| [Theorem A](archive/20261213T145302Z/planar.tex#L128-L144) and [(23.16)–(23.17)](archive/20261213T145302Z/planar.tex#L3424-L3444) | Shape expansion, fixed-point moment bounds, uniform conversion from the intrinsic scales to powers of the distance |\n| [Proposi
… [9780 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:04:32</summary>

````text
<current_time_reminder>It is 2026-12-13 18:04:32 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:04:37 UTC

The comparison survives a complication specific to undirected FPP. A path can cross a column, return, and cross it again. Cutting at the first visit lets us compare two strip lengths while keeping the rest of each walk intact. This removes the need to estimate the cost of imposing intermediate cuts in the new argument.

*Tool call — 2026-12-13 18:04:39*

````text
exec
await eval(load("k"))("ls ../book; cat ../book/tests/textlint.py | head -96; sed -n '1665,1684p' refs/1701.00018.txt; grep -n -E 'Comparing two tilts|section\\{[^}]*(ray|geodesic|Busemann|[Dd]irection)|LARGE' ../extended-v1.tex; cat ../extended-v1.sha256; cat ../registry.py | head -92",3400)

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
   The bounds on the trace norms used to prove Thm. 4.13 also yield the local Brownian property for
                                                                 hypo(h0 )
the fixed point (the proof is exactly the same as [QR13a], with Kt         replacing B0 there).
Theorem 4.14. (Local Brownian behavior) For any t > 0 and any initial condition h0 ∈ UC,
h(t, x) is locally Brownian in x in the sense25 that for each y ∈ R, the finite dimensional distributions
of bε (x) = ε−1/2 (h(t, y + εx) − h(t, y)) converge, as ε & 0, to those of a double-sided Brownian
motion B with diffusion coefficient 2 and B(0) = 0.
                                                                                  dist
   By the 1:2:3 scaling invariance, Thm. 4.5(i), we have h(t, x; h0 ) = t1/3 h(1, t−2/3 x; t−1/3 h0 (t2/3 x)).
Hence the local Brownian behaviour of the fixed point is essentially equivalent to ergodicity. Recall (see
the comment after Thm. 4.5) that for any ρ ∈ R, drifted Brownian motion B(x) + ρx is invariant for
the fixed point. The following gives a fairly general condition on initial data in UC to see B(x) + ρx
locally after a long time:
Theorem 4.15. (Ergodicity) For any (possibly random) initial condition h0 ∈ UC such that, for
some ρ ∈ R, ε1/2 (h0 (ε−1 x) − ρε−1 x) is convergent, in distribution, in UC, the finite dimensional
distributions of the process
                                   h(t, x; h0 ) − h(t, 0; h0 ) − ρx                           (4.13)
converge, as t → ∞, to those of a double-sided Brownian motion B with diffusion coefficient 2.

   A similar result was first proved by P
… [6991 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:04:39</summary>

````text
<current_time_reminder>It is 2026-12-13 18:04:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:04:49*

````text
exec
await eval(load("k"))("sed -n '6950,7003p' ../extended-v1.tex; grep -n -E 'title|huge|Large' ../extended-v1.tex|head; cat ../book/STYLE.md | head -55; sed -n '126,150p' ../../planar.tex; sed -n '2580,2598p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3223)
Total output lines: 109

In the half-plane use the selected tilted paths. They converge locally to the rays by the preceding proof. For fixed~$s$ each first hit occurs after finitely many steps in the limit, so~\eqref{join:tilt} passes to~\eqref{ray:coal}. The first-hit map remains nondecreasing. In both graphs the localization~\eqref{g:hits} for fixed columns passes to the limiting rays by local convergence from the rounded central endpoints. The lower bound thus follows as in~\eqref{join:chain}.

For the full-plane upper bound it suffices to treat the two adjacent starts. Take~$R$ and~$L=C_5 R$ as in Section~\ref{join:last}, with just the center zero and a fixed initial radius~$R_0$. For~$R\le c_1 s$ and~$c_1$ small enough, Lemma~\ref{join:exit} gives last visits to column~$L$ at heights of absolute value at most~$C_6 R$, before the first visits to column~$s$. After these last visits both paths are selected rays in the half-plane starting at~$L$, by uniqueness in Theorem~\ref{ray:main}. The simultaneous use of uniqueness for all integer translates is permitted by countability. If the hits at~$s$ differ, the two extreme heights~$\pm\lceil C_6 R\rceil$ on column~$L$ must themselves give different first hits there, by monotonicity on the half-plane.

For each fixed~$R$ the latter event uses only the half-plane weights, including its secondary weights. Indeed its selected rays are limits of paths constructed there. It is independent of~$B_R(0)$ and has probability at most~$C R/s^{2/3}$. Sum as in~\eqref{join:lastsum}, now allowing up to~$c_1 s$ and using~\eqref{join:fail} above this range. This proves the adjacent bound, and summing gives the upper bound for~$r$ shifts.

Finally~$Y_s(i)\to\pm\infty$ at the corresponding ends of~$\Z$ almost surely by~\eqref{g:hits}, translation and summability for fixed~$s$. Send one unit from~$i$ to~$Y_s(i)$ when~$Y_s(i-1)\ne Y_s(i)$. Each height in the image receives at least one unit, also when the map is not monotone. By stationarity and summing over displacements, expected mass received at zero equals expected mass sent there. This gives the upper bound by~\eqref{ray:coal}. For the lower bound the first hit from zero lies in a fixed interval of length~$C W_s$ with probability at least~$1/2$. All heights have the same probability of being in the image. Summing these probabilities over the interval proves the claim.
\end{proof}

\subsection{Directional passage-time differences}

An immediate consequence is the existence of the Busemann function as an ordinary limit. For fixed~$t$ in the full plane put
\begin{equation}\label{ray:buse}
 B_t(a,b)=\lim_{\substack{|z|\to\infty\\\widehat z\to e(t)}}
                  \big(T(a,z)-T(b,z)\big)\,.
\end{equation}
Use~$\widehat B_t$ for the analogous difference in the half-plane for boundary starts, writing just their heights as arguments. Couple all these variables using t
… [6340 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:04:49</summary>

````text
<current_time_reminder>It is 2026-12-13 18:04:49 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:05:02*

````text
exec
await eval(load('k'))("grep -m 5 -nE 'LARGE|Large|huge|title|[Ff]luctuations and curvature' ../extended-v1.tex; grep -m 5 -nE '(Comparing two tilts|Infinite paths in a fixed direction|ray:monge)' ../extended-v1.inventory; ls ../book/freeze; cat ../../timestamps/20261213T175129Z-landscape-v1/upgrade.txt |head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

25: pdftitle={Fluctuations and curvature in planar first-passage percolation},
93:\markboth{Fluctuations and curvature in planar first-passage percolation}{}
115:\begin{maintheorem}[Fluctuations and curvature]\label{th:main}
3896: \foreach \x/\titletext in {0/{Displacement at cut $i$},7.4/{Displacement at cut $i+1$}}{
3898:   \node at (2.35,1.22) {\titletext};
274:6820-6833 \section{Infinite paths in a fixed direction}\label{ray:sec} U
275:6834-6859 \subsection{Comparing two tilts}\label{ray:monge} b:monge
v1
v2
v3
Calendar https://alice.btc.calendar.opentimestamps.org: Timestamped by transaction f15f40a1e0ab3e78c0717df57b4ae0e1ac58afb48efcad18a1eb9034e0ce2593; waiting for 6 confirmations
Calendar https://bob.btc.calendar.opentimestamps.org: Pending confirmation in Bitcoin blockchain
Calendar https://btc.calendar.catallaxy.com: Pending confirmation in Bitcoin blockchain
Calendar https://finney.calendar.eternitywall.com: Pending confirmation in Bitcoin blockchain
Failed! Timestamp not complete

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:05:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:05:02 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:05:09*

````text
exec
await eval(load('k'))("grep -n 'hitting\\|tilts' ../extended-v1.inventory|tail; grep -m4 -E 'estimated|perspective' ../book/BRIEF.md; cat ../../timestamps/20261213T175129Z-landscape-v1/pending.json | head -23; ls ../../timestamps/*/extended.pdf")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

145:3432-3463 \subsection{Layers and tilts} d:units d:tangent g:dual d:both d:doubling u:timeR b:tail b:length
154:3643-3675 \begin{lemma}\label{j:join} g:root g:strip g:flat h:long j:mean h:tilts j:single j:match
158:3802-3832 \subsection{What a qualitative comparison would give}\label{j:weak} g:profiles j:value j:out j:match j:CM j:error j:log w:growth h:tilts w:eqv h:response j:third
175:4267-4292 \subsection{Walks with a tilted free terminal} h:window i:H l:sub l:up l:lin l:shape l:iterate h:tilts g:upper
177:4297-4329 \begin{lemma}\label{l:center} l:radii l:iterate d:units l:joined l:joint g:upper l:up l:lin l:compact l:shape l:errors l:gamma i:sec l:whole h:tilts
194:4822-4832 \section{Where a layer contributes}\label{m:sec} i:sec i:sumX i:mass i:short h:tilts w:growth
201:4965-5021 \subsection{The mass bounds and the remaining walks} i:det o:total i:mass i:sumX i:sum i:tel m:optional m:strict i:X m:uniform m:lag m:delta m:discard m:mass m:units i:exchange o:sec m:radii o:walks i:short o:many m:long i:choice m:ends h:tilts w:growth m:close l:coords l:center
275:6834-6859 \subsection{Comparing two tilts}\label{ray:monge} b:monge
{
  "checked_at_utc": "2026-12-13T18:00:29+00:00",
  "manifest_sha256": "f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1",
  "file_count": 3,
  "bitcoin_proof_count": 0,
  "pending_attestations": {
    "https://alice.btc.calendar.opentimestamps.org": 3,
    "https://bob.btc.calendar.opentimestamps.org": 3,
    "https://btc.calendar.catallaxy.com": 3,
    "https://finney.calendar.eternitywall.com": 3
  },
  "headers": [],
  "proofs": [
    {
      "file": "SHA256SUMS",
      "sha256": "f49141c8b44f18f9e9b19f68bb0606612bd4305867a114a3d8038b1561de1ba1",
      "proof_sha256": "4ef7b7bcdcf73e30e102f5a467614d023a60897b03db1b31cf44b8a100bbac20",
      "block_heights": []
    },
    {
      "file": "landscape.pdf",
      "sha256": "fa9eeb49ff2c9f8474657f5115cb0d294459c130bd689f3d9f2952956855961c",
      "proof_sha256": "c7695933c8ac76f6aa7488469d7cb03c5b11669a6cffafe7f2093a02a06f81fa",
../../timestamps/20261213T115242Z-extended-v1/extended.pdf

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:05:09</summary>

````text
<current_time_reminder>It is 2026-12-13 18:05:09 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:05:32</summary>

**Checking planar path order**

**Checking Monge first-hit order**

**Clipping interior first hits**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:05:38</summary>

**Bounding total-variation differences**

</details>

*Tool call — 2026-12-13 18:05:40*

````text
exec
await eval(load('k'))("sed -n '6800,6861p' ../extended-v1.tex | head -24; grep -nE 'g:root|allow[^ ]*\\s*larg' ../../planar.tex|head -13; sed -n '2478,2504p' ../../planar.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

 +\sum_{R>c_7W_N} C R^{-3}
 \le C'_\alpha\frac r{W_N}
\end{equation}
for any disagreement with~$|i|,|j|\le r$. The sums are over dyadic radii.

\subsection{Lower bounds for the lists}

In both graphs~\eqref{g:hits} for the first visit to the middle column and translation give
\begin{equation*}
 \PP(L(0,0)\ne L(r,r))\ge1/2\qquad(r\ge C_\alpha W_N)\,.
\end{equation*}
Use~\eqref{join:chain} with simultaneous shifts of both ends to obtain the lower bound for all~$r$, also for negative shifts.

For~$L(0,r)$ rotate by~$\pi$ about the midpoint of~$0$ and~$(N,[Nt]+r)$. This preserves the graph and the joint weight law. After reversing path order, the two diagonal pairs are exchanged and the pair with just the terminal shift is unchanged. Hence
\begin{equation*}
 \PP(L(0,0)\ne L(0,r))=\PP(L(r,r)\ne L(0,r))
 \ge \tfrac12\PP(L(0,0)\ne L(r,r))\,.
\end{equation*}
The same rotation works for the other intermediate pair. This completes the proof of Theorem~\ref{join:both}.

\section{Infinite paths in a fixed direction}\label{ray:sec}

We call a ray \emph{selected} if every finite portion is the selected path between its endpoints. This is a restriction on tie breaking, and a statement about selected rays has different content from a statement about all rays when the law has atoms. In addition to the full plane we consider the half-plane~$\{v_1\ge0\}$, omitting the vertical edges on its boundary. In this graph we take starts on that boundary.

1969:except with probability~$C_h \exp(-v)$. Take~$v$ a small multiple of~$(D+|i-j|)^{1/4}$ for allowance~$D$ large and sum over~$j$. Otherwise for large~$C'_h$, $|\widetilde p|\le\mv-\kappa$ gives an excess of at least~$c(n+w|i-j|)$ over~$\widetilde\ell$. Sum~\eqref{b:tail} over individual pairs. The constants are uniform on compact intervals of positive~$h$. In a strip take the actual largest shortfall, with minimum one.
2582:\begin{proposition}\label{g:root}
2639:\begin{equation}\label{g:rootinc}
2658:For large~$w<W_N$ choose integer~$s\le N$ with~$W_s\asymp w$ by~\eqref{w:growth}. By Proposition~\ref{g:root} the first hits of column~$s$ lie within~$B W_s$ of the reference line for~$B=C_0 v$, outside probability~$C\exp(-c v^\omega)$. From either start join by a strip crossing to the hit of the other path and follow its suffix. Use the free lower bound for the old prefix. Linear terms cancel. If~$B u_s$ is small, Lemma~\ref{g:cost} and~\eqref{g:upper} give
2662:with the same kind of exception. Otherwise~$v\ge c_1 s^{2\xi}$ by~\eqref{f:rough}, so~\eqref{g:detour} gives the claim with a changed power. This last estimate also deals with bounded~$w$. Changing the tail exponent yields~\eqref{g:rootinc}.
2664:Linear interpolation preserves the increment estimate up to constants, since on an interval of length below one lattice mesh the increment is a sum of at most two fractions of unit increments. On the dyadic grid at level~$j$ of~$I$, bound adjacent increments by~$v\sqrt w\,2^
… [3586 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:05:40</summary>

````text
<current_time_reminder>It is 2026-12-13 18:05:40 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:05:51</summary>

**Reducing pinned-strip assumptions**

**Comparing pinned paths**

</details>

#### Astra — 2026-12-13 18:05:57 UTC

The same comparison now covers a simpler test using ordinary FPP times. Fix one distant destination and move the starting point by order \(n^{2/3}\). Under the geometric estimates, a Brownian limit for that one profile would identify the full landscape. I’ve checked the comparison uniformly over the starting interval, including ties.

*Tool call — 2026-12-13 18:06:03*

````text
exec
await eval(load("k"))("sed -n '2328,2470p' ../../planar.tex",4340)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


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
\begin{equation*}
 n=\left\lceil\frac{\delta^2 u}{e_t(u)^2}\right\rceil\,,\qquad H=\sqrt{nu}\,.
\end{equation*}
Both tend uniformly to infinity by strict convexity and uniform differentiability. Since~$e_t\ge0$, we have~$\dd_{t'}(u/2)\le e_t(u)/2$. Hence
\begin{equation*}
 n\dd_{t'}(u/2)\le n e_t(u)/2\le\delta H\,,
 \qquad R(n,t')\ge H/\sqrt2\,,
\end{equation*}
by testing~$H/\sqrt2$ in~\eqref{u:R}. Use~\eqref{w:neg} at~$t'$ and transfer to the strip by~\eqref{s:stripbd}. With probability bounded below,
\begin{equation*}
 X_n\le n e_t(u/2)-c R(n,t')+O(1)\le -c_1H
\end{equation*}
for~$\delta$ small enough. The first estimate in~\eqref{d:mean0} forces the positive part of~$X_n$ to compensate for this. The second gives~$R(n,t)\ge c_2 H$.

Test~$\sqrt a H$ in~\eqref{u:R} at~$t$, with~$a>0$ fixed sufficiently small. We find
\begin{equation*}
 e_t(-a u)\le 2\dd_t(a u)\le 2\sqrt a H/n\le C e_t(u)\,.
\end{equation*}
The left side is at least~$(a u/2)\varsigma([t-au/2,t])$ and the right at most~$C u\varsigma([t,t+u])$. Move the common endpoint left by~$au/2$ and repeat. Each right interval is covered by the preceding two, so~$\lceil2/a\rceil$ steps cover~$[t-u,t]$ at bounded cost. Reflect for the reverse. For lengths bounded below use compactness, since~$\varsigma$ has no atoms and charges every open interval.
\end{proof}

\begin{corollary}\label{d:scale}
There are~$1<\alpha_-\le \alpha_+<\infty$, $0<\beta_-\le\beta_+<1/2$ and~$u_0>0$ such that
\begin{align}
 e_t(\pm u)&\asymp \dd_t(u)\asymp u\,\varsigma([t-u,t+u])\qquad 
… [6487 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:06:03</summary>

````text
<current_time_reminder>It is 2026-12-13 18:06:03 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:06:12*

````text
exec
await eval(load("k"))("sed -n '2497,2668p' ../../planar.tex",4900)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

\section{Costs and paths near one end of a long crossing}\label{g:profiles}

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

A uniform stretched exponential tail means~$\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$ and fixed~$C,c,\omega>0$. We may decrease~$\omega$ at different uses. Write~$D(a,b)$ for the strip cost between~$a,b$ on opposite faces, $l=b_1-a_1\ge2$.

\begin{lemma}\label{g:strip}
Uniformly over pairs with bounded physical slope, the difference~$D(a,b)-T(a,b)$ has a uniform stretched exponential tail.
\end{lemma}

\begin{proof}
For~$l\ge C_1 v$ repeat Lemma~\ref{s:strip} from radius~$v$ at both ends. Sum~\eqref{s:fail} over dyadic~$r\ge c v$ at~$\delta=r^{-1/10}$. A return across distance~$l-2v$ would violate the upper bound~$O(v)$ between visits to the same ball for large~$C_1$. Prescribed end connections cost~$O(v)$ by~\eqref{b:pres} summed over~$O(v^2)$ vertices. For~$l<C_1 v$ use a prescribed path throughout.
\end{proof}

Fix a reference line of slope~$t$ and denote by~$Y(x)$ the vertical offset of a site~$x$ from the line. In particular~$Y(y)-Y(x)=P(y-x)$. For~$s\ge2$ set
\begin{equation}\label{g:H}
 H^{(s)}(x,y)=2+(|Y(x)|+|Y(y)|)/W_s\,.
\end{equation}

\begin{lemma}\label{g:cost}
Fix~$\epsilon>0$ and a time interval of length~$8s$. There is~$Z\ge1$ with a uniform stretched exponential tail such that for every pair~$x,
… [10765 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:06:12</summary>

````text
<current_time_reminder>It is 2026-12-13 18:06:12 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:06:34</summary>

**Streamlining coarse-straightness derivation**

**Refining dyadic strip coupling**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:06:52</summary>

**Developing coarse strip mask**

**Refining first-violation bound**

**Building inductive comparison**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:07:04</summary>

**Building directional-induction proof**

</details>

*Tool call — 2026-12-13 18:07:06*

````text
exec
await eval(load('k'))("grep -n 'product}\\|BK\\|Reimer\\|Kesten\\|{w:caps}' ../../planar.tex | head -23; sed -n '1934,1966p' ../../planar.tex; cat ../book/BRIEF.md | head -12",2000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

Warning: truncated output (original token count: 3313)
Total output lines: 59

274:A path is simple. A walk can repeat edges and pays for each traversal. Write~$\#\pi,T(\pi)$ for length and cost. By Kesten's length bound~\cite[Proposition~5.8]{K86},
323:\subsection{Product inequalities}\label{b:product}
325:We use positive association for monotone events of the same kind and the van den Berg--Kesten inequality~\cite{BK}. In particular the probability of realizing upper cost bounds on edge-disjoint walks is at most the product of the individual probabilities, for deterministic classes of walks and bounds. For finite lists of possible walks and weak inequalities approximate the weights from below by quantiles at dyadic truncations of independent uniforms, taking quantile zero equal to~$\Tmin$. Apply~\cite{BK} to the independent bits with reversed order and pass to the limit by almost sure convergence. Exhaustion and approximation from below give the general assertion, including strict bounds.
1943:\begin{lemma}\label{w:caps}
1965:As in Lemma~\ref{u:local}, for~$w|i-j|\le C'_h n$ cover each band by boundedly many cells and extend by one on each end using Lemma~\ref{w:caps}. By~\eqref{w:f} and~\eqref{w:pair} the lower bound is
2014:Make each piece point-to-point by adding two free connections of small fixed rational duration~$a$ to prescribed points on the lines of slope~$t$ through the intended endpoints. By Lemma~\ref{w:caps} the cost is below the allotted error with probability at least~$1/2$ for small~$a$, choosing the neighborhoods afterwards. The uniform bounds on the endpoint cells and existence of the cheap crossings are decreasing events. Positive association gives a positive lower bound for their joint probability, even for overlapping regions.
2188:Use a middle strip of length~$n$. By epigraph approximation and the phase observation, with lower limiting probability at least~$0.995$ it has a pair within~$\theta\tau/8$ of the desired positions and cost at most~$(C_3+1)r$ after both subtractions. Connect to the actual endpoints by the two short strips of lengths~$\tau n$ up to rounding. By Lemma~\ref{w:caps} these cost at most~$C\tau^\rho$ outside probability~$0.01$, including the~$O(\tau)$ extra linear costs. Choose~$\tau$ with~$C\tau^\rho\le r$. The endpoint incurs no penalty.
2263:At each end cover the outer interval by~$O(1+L^{2\rho})$ cells of small fixed width. Connect each to the point one time unit inside at its center height by Lemma~\ref{w:caps}. Join to the reference line by a chord of duration comparable to~$A L^{2\rho}$ and transverse displacement at most~$C L^{2\rho}$. Take~$A$ large so the scaled slope is at most~$1/2$ in absolute value. By~\eqref{w:f},~\eqref{w:pair} and~\eqref{s:stripbd} its reduced cost is at most~$C L^{2\rho}+C_A L^\rho$ with probability at least~$1/2$.
2414:Indeed cover the second points by~$O(D)$ squares. Extend at both ends by two units using Lemma~\ref{w:c
… [5146 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:07:06</summary>

````text
<current_time_reminder>It is 2026-12-13 18:07:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:07:14*

````text
exec
text(load("kw"));await eval(load('k'))("sed -n '1940,1957p' ../../planar.tex; grep -A2 'bibitem.*{BK}' ../../planar.tex; cat ../book/tests/pdfcheck.py|head -60; cat ../../timestamps/20261213T175129Z-landscape-v1/upgrade.txt |head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

async (q,r="medium",key=null,disp=true)=>{let a=await tools.web__run({...typeof q==='string'?{search_query:[{q}]}:Array.isArray(q)?{search_query:q.map(x=>({q:x}))}:q,response_length:r});if(key)store("kw"+key,a);if(disp)text(a);return a}
\end{equation}
outside probability~$\exp(-v)$, $v\ge1$. Indeed~$\sqrt{w|x|}\le Q\sqrt{|x|}$ and bounded rounding contributes at most~$C v^2/Q$.

\begin{lemma}\label{w:caps}
From an anchor to a square of side~$\theta a$ centered directly ahead of it at time~$a$, $0<a\le1$, the free reduced costs to all lattice vertices of that square are at most
\begin{equation}\label{w:cap}
 C a^\rho v^2
\end{equation}
outside probability~$C\exp(-v)$ for~$v\ge1$ and~$n$ sufficiently large depending on~$a$. Here~$\theta>0$ is fixed and small. This holds also in reverse, and for endpoints on opposite strip faces at distance~$\nearest{an}$ it holds for strip costs up to a further event of probability tending to zero.
\end{lemma}

\begin{proof}
Use Lemma~\ref{u:connect} with~\eqref{w:pair}, absorbing rounding by~$Q\ge c n^\rho$, then~\eqref{s:stripbd}.
\end{proof}

\begin{lemma}\label{w:cells}
Fix~$h>0$. For any~$i,j\in\Z$, for all endpoints with~$x\in[i,i+1]$, $y\in[j,j+1]$ the free reduced costs across this strip satisfy
\begin{equation}\label{w:low}
\bibitem{BK} J.~van den Berg and H.~Kesten, \emph{Inequalities with applications to percolation and reliability}, J.\ Appl.\ Probab.\ \textbf{22} (1985), 556--569.

\bibitem{zhang} Y.~Zhang, \emph{Shape fluctuations are different in different directions}, Ann.\ Probab.\ \textbf{36} (2008), 331--362, \href{https://arxiv.org/abs/math/0512537}{arXiv:math/0512537}.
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
print('short pages',[(i,len(t.splitlin
… [613 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:07:14</summary>

````text
<current_time_reminder>It is 2026-12-13 18:07:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:07:17*

````text
exec
await eval(load("kwt"))(["van den berg kesten 1985 inequalities with applications to percolation theorem DOI disjoint occurrence product measures", "site:arxiv.org BK disjoint increasing events finite product disjoint occurrence inequality van den berg kesten"],"bk", "medium",3300,365)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 1.4 seconds
Output:

Inequalities with Applications to Percolation and Reliability (https://sites.math.northwestern.edu/~auffing/papers/vBK.pdf#page=2)
citeturn188search12 [wordlim: 200] Published: 7.8 years ago; Crawled: 7 months ago; © Applied Probability Trust 1985

INEQUALITIES WITH APPLICATIONS TO ... VAN DEN BERG,* Delft University of Technology ... KESTEN,** Cornell Univers
Journal of Applied Probability: Volume 22 - | Cambridge Core (https://www.cambridge.org/core/journals/journal-of-applied-probability/volume/690705F59370D1C61E3B021EDFD3B9A1?pageNum=2)
citeturn188search0 [wordlim: 200] Published: 41.6 years ago; Crawled: 4 months ago; ## Volume 22 - June 1985 ...   * ### Inequalities with applications to percolation and reliabi
It follows that (https://arxiv.org/pdf/1806.08931#page=9)
citeturn188search13 [wordlim: 200] Published: 8.5 years ago; Crawled: 2 weeks ago; To finish this section, we will state the fundamental inequalities of van den Berg and Kesten [28] and Reimer [25], which we will use in Section 5 to bound the probability that a hierarchy is ‘satisfied’ by \(A\), the \(p
Inequalities with applications to percolation and reliability (https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/inequalities-with-applications-to-percolation-and-reliability/C6084209E58C01DDC8CA9221862C0AD8)
citeturn188search1 [wordlim: 200] Published: 41.3 years ago; Crawled: 2 months ago; # Inequalities with applications to 
A BK inequality for randomly drawn subsets of fixed size (https://arxiv.org/abs/1105.3862)
citeturn188academia14 [wordlim: 200] Published: 15.6 years ago; Authors: J. van den Berg, J. ... The BK inequality (\cite{BK85}) says that,for product measures on $\{0,1\}^n$, the probability that two increasing events $A$ and $B$ `occur disjointly' is at most the produc
J. Appl. Prob. 33, 420–426 (1996) (https://ir.cwi.nl/pub/2208/2208D.pdf#page=1)
citeturn188search15 [wordlim: 200] Published: 21.1 years ago; Crawled: 8 months ago; A NOTE ON DISJOINT-OCCURRENCE INEQUALITIES ... The BK inequality for product measures on {0, 1}^n has become a basic tool in lattice percolation theory (see, e.g., Grimmett (1989), Ch. ... Firstly,
How much do increasing events occur disjointly? (https://arxiv.org/abs/2610.32658)
citeturn188academia16 [wordlim: 200] Published: last month; We establish two general quantitative lower bounds on the gap in the classical BK inequality for increasing events. ... The second is specific to the BK inequality and involves both the influences and the probabilities 
Vol. 22, No. 3, Sep., 1985 of Journal of Applied Probability | JSTOR (https://www.jstor.org/stable/i361317)
citeturn188search2 [wordlim: 200] Crawled: 3 months ago; Inequalities with Applications to Percolation and Reliability ... Van Den Berg and H. Kesten
106

L. Warnke / Journal of Combinatorial Theory, (https://arxiv.org/pdf/1612.08561#page=9)
citeturn188search17 [wordlim: 200]
… [348 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:07:19</summary>

````text
<current_time_reminder>It is 2026-12-13 18:07:19 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:07:22 UTC

I’m checking whether the supplementary proof can start from just the shape and pointwise tail bounds in Planar’s main theorem. That would make the remaining distributional question especially clear. The \(1/3\) bound controls the size of fluctuations. The Brownian profile supplies their joint law.

*Tool call — 2026-12-13 18:07:26*

````text
exec
await eval(load('k'))("pwd; find .. -maxdepth 1 -name 'AGENTS.md' -print; for i in ../.. ../../.. ../../../..; do if test -r $i/AGENTS.md; then head -70 $i/AGENTS.md; fi; done; sed -n '119,216p' ../registry.py",3000)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

/home/scott/FPP-exponents/endpoint/checks/limit
# Environment

You are running on a shared remote machine (lemma.farm).

## Available tools

- codex (installed globally)
- claude (installed globally)
- node, npm
- git (system)
- lean & elan (installed by the user after going with you through ONBOARDING.md)
 
## Notes

- Each user has their own home directory
- Authentication (codex/claude/github) is per-user
- Lean is NOT installed by default
- Users install Lean via `elan` if needed

## Constraints

- This is a shared machine
- Avoid unnecessary heavy resource usage
- Be explicit before running expensive commands

## Checklist

[x] User Onboarding Finished? (First priority, on ONBOARDING.md, mark once done)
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
        bl=' · '.join(blocklink(h) for h in sorted(e['bl
… [7719 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:07:26</summary>

````text
<current_time_reminder>It is 2026-12-13 18:07:26 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:07:44</summary>

**Formulating local shape assumptions**

**Testing single-parabola assumptions**

</details>

*Tool call — 2026-12-13 18:07:46*

````text
exec
text([load("kroot"),load("epedit")]);await eval(load('k'))("grep -n 'Angle\\|angular\\|chord' src/10.tex |head -12; sed -n '210,255p' ../../planar.tex |tail -20; cat programs.md 2>/dev/null |head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

["/home/scott/FPP-exponents/endpoint/checks/limit","async(p,trans)=>{let r=await tools.exec_command({cmd:\"cat \"+p,workdir:\"/home/scott/FPP-exponents/endpoint\",max_output_tokens:100000});let s=trans(r.output);if(s===r.output)throw Error('unchanged');await eval(load(\"epfile\"))(p,s.trimEnd(),\">\")}"]
51:\subsection{The angular scale}

\paragraph{Why the shape becomes smooth.}
Join a length~$n$ strip to a much longer one. The second strip supplies the prices on the joining column. The comparison just described lets us use Brownian prices when computing the expected minimum. Changing the terminal tilt now shifts a Gaussian coordinate. This gives a smooth approximation to the concave function~$\psi(p)=\inf_t(g(t)-pt)$ after rescaling, with the magnitude of the second derivative bounded above and away from zero. Even though the approximations depend on~$n$, one approximation controls two successive scales. The resulting errors in the ratio of second differences are summable. We obtain uniform convexity and H\"older continuity of the curvature in Section~\ref{j:sec}, completing the deduction of Theorem~\ref{th:main}.

\paragraph{Why the coefficient is common.}
Move the displacement through the strip one layer at a time. This writes the left side as a sum of signed contributions near places where the families approach. For the right side, follow the two optimizers until they first agree at a layer boundary and record a unit contribution there.

Now take a second, independent experiment. An exchange that preserves exterior prices up to additive constants interchanges the signed and unit contributions. This gives the cancellation in~\eqref{i:exchange}. To match the prices exactly we bring paths close, force an intersection in unchanged layers and interchange their remaining pieces there. The radius is chosen from the weights. Section~\ref{x:sec} arranges that a second exchange selects the same radius and restores both samples.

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

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:07:46</summary>

````text
<current_time_reminder>It is 2026-12-13 18:07:46 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:08:02</summary>

**Deriving the cone-angle bound**

**Deriving the uniform window**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:08:17</summary>

**Constructing strip comparator**

**Deriving reflected-cone bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:08:29</summary>

**Deriving local angle bounds**

**Bounding cone visits**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:08:43</summary>

**Refining uniform-window estimates**

</details>

*Tool call — 2026-12-13 18:08:44*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("grep -n 'shape.*Peano\\|quadratic' ../../peano.tex|head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 18:08:44 UTC"}
61:\noindent This draft proposes a two-sided estimate of order~$n^{2/3}$ for the variance in a direction where the time constant has a quadratic expansion with positive second-order term. We also obtain an upper bound of order~$n^{1/3}$ on the nonrandom error. We impose no power rate on the remainder in the expansion. We assume a strict gap above the least coordinate path cost for the lower bound. We give both arguments here, including the comparison of two competing growth processes and the proof that a deterministic point cost in a limiting family would force the entire family to be deterministic.
128:For the lower bound we separate the two sources. Where the old geodesics meet, the separation can create a cheaper route. A cumulative gain over~$W$ possible separations forces~$Q^2\ge c_1W$ when some rescaled flat cost has a nonconstant limit. The \emph{same} choice of slope windows is useful at the two ends of the argument. We include a slope when its quadratic displacement cost is at most a specified multiple of the observed error. This gives bounds in nearby directions on all shorter scales without multiplying the unknown Taylor remainder by a diverging loss in the scale.
830:If all the rational tilts give deterministic values, intersect these probability-one events over rational~$v$. This gives~$\cD(x,y)\ge 2a v(y-x)-a v^2$ simultaneously for every rational~$v$. Taking the supremum gives~$\cD(x,y)\ge a(y-x)^2$. For any rational~$v$, the minimum in~\eqref{flimit} is attained and is zero. Its integrand is at least~$a(y-x-v)^2$, so the minimizing~$y$ equals~$x+v$. This forces equality in the quadratic lower bound at~$y=x+v$, and hence everywhere by continuity. Both variables in~\eqref{scale} defining~$q(n,t,\zeta)$ now tend to zero in probability in units~$Q$, by~\eqref{kin} and convergence of the free minimum for~$v=0$. Lemma~\ref{cells} gives bounded exponential moments of every fixed order in these units. Thus their maximum tends to zero also in exponential norm, contradicting~\eqref{witness}.
1025:These bounds give uniform continuity on compact subsets with duration bounded below. In fact for compact outer endpoints all intermediate minimizing positions are in a fixed random compact set, by~\eqref{compose} and the bounds on the two terms, since the total quadratic cost dominates logarithmic growth. To vary a final point and time, take a common dyadic cut at distance comparable to~$\tau$ from both final times and use the minimizing position for each comparison. The error of the kinetic approximation is~$O_Z(\tau^{1/3}\log(2/\tau))$ on the compact set. For fixed~$\tau$ the kinetic differences tend uniformly to zero with the change in endpoints. Compare at the initial end in the same way. This gives the continuous extension, with~\eqref{compose} by compactness, and extends the law assertions by limits. A minimizing path can now be obtained by nested bisec
… [2897 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:08:44</summary>

````text
<current_time_reminder>It is 2026-12-13 18:08:44 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:09:01</summary>

**Checking uniform rescaling analyticity**

</details>

*Tool call — 2026-12-13 18:09:02*

````text
exec
text(await tools.clock__curr_time({}));await eval(load('k'))("grep -n 'h_s\\|determinant' src/06.tex |head -5")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

{"current_time":"2026-12-13 18:09:02 UTC"}
86:To control the series, conjugate the kernel by~$\exp(\alpha_i v)$ with~$0<\alpha_1<\cdots<\alpha_m<1$. This leaves every determinant unchanged. By~\eqref{eq:complex} and cubic decay the conjugated scattering term is bounded by~$C\exp(-c(v_++w_+))$. The same holds for the heat term because it occurs only for~$i<j$ and has Gaussian decay in~$v-w$. Hadamard's inequality gives a summable majorant~$C^k k^{k/2}/k!$ after integration. To compare with the trace class convention of~\cite[Theorem~4.1]{MQR}, first cut all half-lines at a finite height. There the conjugations are bounded and invertible and the continuous kernels give the Fredholm series. Remove the cut by trace norm convergence in that convention and the preceding majorant for the series.
108:Apply~\eqref{eq:stop} to any minor of~$A_{R-\sigma}^{h_\sigma}$. In its determinant use one integration variable~$\lambda_i$ per row and one~$\mu_j$ per column. By multilinearity the only random part of the integrand is exactly the expression inside the expectation in~\eqref{eq:stop}. Hence the expected minor is the corresponding minor of~$A_R^f$. The heat term in~\eqref{eq:Q} is deterministic and independent of the remaining time. Expansion in complementary minors gives the same assertion for~$Q$. Since~$R-\sigma\ge\eta$, the contour bounds and the uniform series estimate justify these integrations and summation. We have proved
127:For completeness we check that the hypotheses used to derive the determinant martingales hold for the landscape itself. This also gives an identity for the KPZ fixed point independent of the application to lattice passage times.

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:09:02</summary>

````text
<current_time_reminder>It is 2026-12-13 18:09:02 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:09:22</summary>

**Checking endpoint semigroup**

**Checking cubic scaling**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:09:28</summary>

**Proving tilted-norm analyticity**

</details>

#### Astra — 2026-12-13 18:09:31 UTC

I found a stronger continuum argument. Brownian invariance at zero slope appears to force the quadratic mean current, up to one choice of time unit. The key is to split time into \(n\) slabs. A uniform bound on the third derivative makes their combined contribution \(O(n^{-1/3})\), so the third derivative vanishes. I’m checking the uniformity and the time normalization now.

*Tool call — 2026-12-13 18:09:36*

````text
exec
await eval(load('k'))("sed -n '947,1032p' ../../peano.tex",2750)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

For all sufficiently large~$n$,
\begin{equation*}
 \SD T(0,(n,[nt_0]))\ge c_1 n^{1/6}.
\end{equation*}
\end{lemma}

\begin{proof}
We give the usual covariance argument with the tube width supplied by the upper bound. Let~$T_n$ denote the indicated cost, and fix a self-avoiding geodesic~$\pi$. Take~$v>\Tmin$ of positive upper tail as in~Section~2, so that increasing every weight~$\ge v$ by one gives a strictly larger time constant near~$t_0$. For any edge~$e$,
\begin{equation}\label{covedge}
 \Cov(T_n,\one_{\{\tau_e\ge v\}})
 \ge c_1\PP(e\in\pi,\ \tau_e\ge v).
\end{equation}
Indeed condition on the other weights and compare two independent samples at~$e$. For the higher sample at least~$v$ and in the geodesic, the reduction when using the smaller sample at most~$(\Tmin+v)/2$ is at least~$(v-\Tmin)/2$, by testing the old path. The other contributions to the two-copy formula for covariance are nonnegative.

Use~\eqref{natural} at~$t=t_0$ in Lemma~\ref{compact} and its confinement estimate. With probability at least~$3/4$, all points of~$\pi$ between longitudinal cuts zero and~$n$ are within transverse distance~$C n^{2/3}$ of the line of slope~$t_0$ through zero. The segment between the last hit of~$[n/4]$ before the first hit of~$[3n/4]$ and this latter hit stays between these cuts. On this event it has direction tending to~$t_0$. With probability tending to one the free shape estimates hold for both weight laws throughout the fixed containing box. Thus this segment contains at least~$c_2 n$ edges with weight at least~$v$, by testing it in the increased weights and using~\eqref{strict}. Sum~\eqref{covedge} over the~$O(n^{5/3})$ edges in the tube. Cauchy--Schwarz and independence of the indicators give~$\SD T_n\ge c_3 n/n^{5/6}$.
\end{proof}


\begin{prop}\label{lowerrec}
For some fixed integer~$K$ there are unbounded records, meaning integers~$n$ at which~$Q_K(n)n^{-1/8}$ attains the largest value so far. At all such sufficiently large records
\begin{equation}\label{big}
 c_1 n^{1/3}\le Q_K(n)\le C n^{1/3}.
\end{equation}
\end{prop}

\begin{proof}
For each~$K$ these records are unbounded by Lemma~\ref{start}, since the exponential norm dominates the standard deviation up to a constant. The upper bound follows from~\eqref{uniformL}. If the lower bound fails for every~$K$, then for each~$K$ there are arbitrarily large records at which~$Q_K(n)/n^{1/3}\le1/K$. These satisfy~\eqref{record} with~$\beta=1/8$ and~$C_0=1$, including the first inequality for large~$n$ by Lemma~\ref{start}. Taking~$K\to\infty$ in Lemma~\ref{diagonal} contradicts the lower bound in Proposition~\ref{forced}.
\end{proof}

\section{The limiting family at the natural scale}\label{limiting}

Set~$Q=n^{1/3}$, $W=n^{2/3}$, and fix~$\zeta$ supporting~$\mu$ at~$(1,t_0)$. For~$u<v$ let
\begin{equation}\label{Duv}
 \begin{split}
 z_n(u,x)&=([nu],[t_0[nu]]+[Wx]),\\
 D^n_{u,v}(x,y)&=Q^{-1}
 \big(T(z_n(u,x),z_n(v,y))-\zeta\cdot(z_n(v,y)-z_n(u,x
… [7228 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:09:36</summary>

````text
<current_time_reminder>It is 2026-12-13 18:09:36 UTC.</current_time_reminder>
````

</details>

<details><summary>Reasoning summary — 2026-12-13 18:09:56</summary>

**Comparing subgradients along rays**

**Checking the large-ratio step**

**Checking terminal slope bounds**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:10:10</summary>

**Deriving uniform visit bounds**

**Constructing the D−T bound**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:10:22</summary>

**Checking first-hit compactness**

**Constructing first-hit scales**

</details>

<details><summary>Reasoning summary — 2026-12-13 18:10:37</summary>

**Checking unit stability**

</details>

*Tool call — 2026-12-13 18:10:38*

````text
exec
text(await tools.clock__curr_time({}));await eval(load("k"))("ls alt || true; curl --silent --show-error --max-time 6 'https://mempool.space/api/tx/f15f40a1e0ab3e78c0717df57b4ae0e1ac58afb48efcad18a1eb9034e0ce2593/status'; echo; curl --silent --show-error --max-time 6 https://blockstream.info/api/blocks/tip/height; echo")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.6 seconds
Output:

{"current_time":"2026-12-13 18:10:38 UTC"}
ls: cannot access 'alt': No such file or directory
{"confirmed":true,"block_height":980006,"block_hash":"00000000000000000000ce6b319a841b0c6c6708173f5115312f760eb935d737","block_time":1797184682}
980008

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:10:39</summary>

````text
<current_time_reminder>It is 2026-12-13 18:10:39 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:10:43 UTC

The time normalization works. I can now use a single second difference of the shape at scale \(n^{-1/3}\). This lets the criterion assume upper and lower quadratic bounds at the chosen direction, without assuming the second derivative exists there. I’ll write out the proof, including what happens if that second difference varies with scale.

<details><summary>Reasoning summary — 2026-12-13 18:10:58</summary>

**Structuring supplementary proof**

</details>

*Tool call — 2026-12-13 18:10:59*

````text
exec
await eval(load("k"))("ls -l out/landscape.pdf; du -h ../book/tests/textlint.py ; mkdir -p alt/src; ls ../../timestamps/20261213T115242Z-extended-v1/; head -55 ../book/STYLE.md",980)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

-rw-r-----+ 1 scott scott 501130 Dec 13 17:50 out/landscape.pdf
4.0K	../book/tests/textlint.py
SHA256SUMS
SHA256SUMS.ots
SHA256SUMS.ots.bak
extended.pdf
extended.pdf.ots
extended.pdf.ots.bak
extended.tex
extended.tex.ots
extended.tex.ots.bak
pending-original
pending.json
submission.txt
upgrade.txt
verified.json
House style article, letter 11pt Latin Modern CM, microtype, 1.05in margins, dark blue links, compact abstract with source status, table of contents by section after title. Part I statement, deduction and proof ideas, Parts II onwards details, consequences, appendices. Place headline theorem at opening. Short opening paragraphs at parts and sections. Standard heading sizes. Global numbers by section. A few useful vector figures and tables. Color only as additional key in diagrams. Running title and page header with thin rule. Keep theorem statements short, test shape and vocabulary. No long lists except tests, inductions, and hypotheses. Short names grounded in probability and geometry, exact proof addresses. Prose as in developer instructions, no semicolons or explanatory colons. No page quota.
Detailed reader. Probabilist who knows subadditivity, elementary percolation and measure theory, standard compactness and weak convergence machinery. Can state classical named results with citations, write out transports incl BK quantization, entropy bound, probability exponents and uniformity. Every choice that could be stochastic explained before use, no conditioning on unknown optimal paths. Dyadic orders of limits at objectionable steps, old field and fresh separated throughout. Show the factor 1/2 in integrated minimum, flip sign in response, inward slope conventions, coefficient common in all tilts and prices. Include mathematical figures where they reduce risk of misunderstanding, schematic labels exact on proofs. No claim of review in paper. Record self-check and status in research/README.md.
Checks. Use src/00.tex preamble with build script. tex single source paragraphs, dollar inline, display environments equation[*] align[*] multline, not backslash bracket, tie reference numbers and inline math; display final punctuation with thin space. Draft alternate letters for the same object only if explicit. Prevent empty headings and stranded proof starts. Check every rendered page before release plus all changed pages during writing. Aim statements ≤100 words, ≤4 references; all hypotheses survive. No Lean claims, agent vocabulary or nicknames in math. Commands b and tx etc stored in V8. 
Exemplar. AB CurvatureVariance lines 17–73 main proof outline and theorem position, IsotropicVariance lines 16–53 definition before theorem, ABG contents lines 16–70 and arguments; retain mechanism clarity and emphasis on exact hypotheses including thresholds. Adopt one paper's own proof organization. 
User calibration. Beautiful long research paper with thorough proofs and an engaging introduction. Author-assigne
… [154 more characters in the raw log]
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:10:59</summary>

````text
<current_time_reminder>It is 2026-12-13 18:10:59 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:11:11*

````text
exec
store("af",`async(i,s,append=false)=>await eval(load('kf'))('alt/src/'+String(i).padStart(2,'0')+'.tex',s,append)`)
store("ap",`async(i,pairs)=>await eval(load('kpatch'))('alt/src/'+String(i).padStart(2,'0')+'.tex',pairs)`)
store("apages",load("kpages").replace('cd out','cd alt/out').replace('landscape.pdf','boundary.pdf').replace('"/out/samples','"/alt/out/samples'))
store("abuild",`async()=>await eval(load("k"))("alt/build.sh && python3 ../book/tests/textlint.py alt/out/boundary.tex && python3 ../book/tests/pdfcheck.py alt/out/boundary.pdf",1550,9000)`)
let pre=await eval(load('kr'))('src/00.tex')
let title="One boundary profile determines the directed landscape"
pre=pre.replaceAll('From planar first-passage percolation to the directed landscape',title).replace('From planar first-passage percolation\\\\[3pt] to the directed landscape',title).replace('A Brownian characterization of the KPZ fixed point and a conditional scaling limit for lattice passage times.',"A Brownian criterion in one direction for planar first-passage percolation.").replace('\\LARGE','\\Large').replace('\\date{}',String.raw`\newcommand{\mg}{\mathfrak g}
\newcommand{\TT}{\mathsf T}
\newcommand{\TV}{\operatorname{TV}}
\newcommand{\ang}{\operatorname{ang}}
\date{}`)
await eval(load("af"))(0,pre)
let build=(await eval(load('kr'))('build.sh')).replaceAll("landscape","boundary").replace("cat boundary.toc","test ! -f boundary.toc || cat boundary.toc")
await eval(load('kf'))("alt/build.sh",build)
await eval(load('k'))("chmod u+x alt/build.sh; tail -9 alt/src/00.tex")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:



\newcommand{\TV}{\operatorname{TV}}
\newcommand{\ang}{\operatorname{ang}}
\date{}
\begin{document}
\markboth{One boundary profile determines the directed landscape}{}
\thispagestyle{plain}
\begin{center}
  {\Large One boundary profile determines the directed landscape\par}
\end{center}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:11:11</summary>

````text
<current_time_reminder>It is 2026-12-13 18:11:11 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:11:39*

````text
exec
await eval(load('af'))(1,String.raw`\begin{abstract}
Fix a destination far along a ray in planar first-passage percolation. Vary the starting point on a transverse line. We show that a Brownian limit for this single profile is equivalent to convergence of the entire passage field to the directed landscape. We assume a pointwise tail bound on the one-third scale and two quadratic bounds on the shape at the chosen direction. We allow the curvature to vary with scale. The proof uses the continuum identification theorem of~\cite{L}. We show that its current identity follows, up to a change of time, from invariance at zero slope.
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
In particular~$p=g'(\theta)$. Only this one tangent is prescribed.

Take integers~$M=M_n$ with~$M/n\to\infty$ and a deterministic destination~$v_M=(M,\nearest{M\theta})$. At~$x=i/n^{2/3}$, $i\in\Z$, define
\begin{equation}\label{eq:pin}
 V_n(x)=\frac{T((0,i),v_M)-T(0,v_M)+pi}{n^{1/3}}\,.
\end{equation}
The correction is positive for~$pi>0$ because the transverse displacement decreases by~$i$. Interpolate linearly. Write~$W$ for standard two-sided Brownian motion of variance parameter one.

Given~$\sigma>0$, set
\begin{equation}\label{eq:units}
 r_n=n^{2/3}H(n^{-1/3})\,,\qquad
 a_n=\left(\frac{\sigma^2}{2r_n^2}\right)^{1/3}\,,\qquad b_n=r_n a_n^2\,.
\end{equation}
Use~$P(z)=z_2-\theta z_1$, $\ell(z)=z_1 g(\theta)+p P(z)$ and send a lattice site~$u$ to~$(x,s)=(P(u)/(a_n n^{2/3}),u_1/n)$. For~$u,v$ with images~$(x,s),(y,t)$ put
\begin{equation}\label{eq:kernel}
 K^{(n)}(x,s;y,t)=\frac{\ell(v-u)-T(u,v)}{b_n n^{1/3}}\,.
\end{equation}
Interpolate first in the two spatial variables, then in the two times at fixed spatial coordinates.

\begin{maintheorem}\label{th:main}
Under~\eqref{eq:tail} and~\eqref{eq:curv} the following are equivalent.
\begin{enumerate}[label=\textup{(\roman*)}]
 \item $V_n\Rightarrow\sigma W$ for one choice of~$M_n/n\to\infty$.
 \item $K^{(n)}\Rightarrow\LL$, the directed landscape of~\cite{DOV}, on~$\{s<t\}$.
\end{enumerate}
Both convergences are in law for local uniform convergence. If either holds then~\textup{(i)} holds for every such choice, and
\begin{equation}\label{eq:tangent}
 \frac{H(hu)}{H(h)}\longrightarrow u^2
       \qquad\text{locally uniformly in }u\in\R\quad(h\downarrow0)\,.
\end{equation}
\end{maintheorem}

The ratio in~\eqref{eq:tangent} allows a slowly varying factor. When~$g''(\theta)$ exists, $r_n\to g''(\theta)/2$ and we recover the fixed units of~\cite{L}. The proof also applies along any subsequence, with~\eqref{eq:tangent} then asserted at~$h=n^{-1/3}$ along that subsequence. One may vary~$\theta$ in a bounded interval if~\eqref{eq:curv} holds uniformly, and~$\sigma$ in a compact subset of~$(0,\infty)$ if one writes~$V_n/\sigma\Rightarrow W$.

Theorem~\ref{th:main} isolates the probabilistic input in the lattice application of~\cite{L}. A one-point bound such as~\eqref{eq:tail} leaves open the law of the increments in~\eqref{eq:pin}. Section~\ref{sec:prices} explains how a special case of the comparison in~\cite[(22.15)]{P} supplies this law. The proof of the equivalence itself uses no such comparison. It has two main steps. An order argument compares all distant horizons with a single finite strip. In the continuum, a small-time calculation determines the mean height change from invariance of the increments alone.`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:11:39</summary>

````text
<current_time_reminder>It is 2026-12-13 18:11:39 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:12:23*

````text
exec
await eval(load("af"))(2,String.raw`\section{The current is determined by the increments}\label{sec:current}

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
\end{maintheorem}

\begin{proof}
\step{Tilting the two ends}
Fix~$t>0$, set~$X=B$, $Y=\K_t^*X$, $D=X-Y$ and write~$m(t,d)=-\E[\K_t^*B_d(0)]$. For a finite set~$J$ and a bounded Lipschitz function~$\phi$ on~$\R^J$, let~$U=\phi(Y^\circ|_J)$. Use the endpoint weight
\begin{equation*}
 L_R(d,X)=\exp\left(\tfrac d2(X(R)-X(-R))-\tfrac12 R d^2\right)\,.
\end{equation*}
We claim that for real~$d$ close to zero, as the integer~$R$ tends to infinity,
\begin{equation}\label{eq:opp}
 \E[L_R(d,X)U]-\E[L_R(d,Y^\circ)U]\longrightarrow0\,.
\end{equation}

Here are details of the use of~\cite[Lemmas~3.2 and~3.3]{L}, both proved before the current is used. With~$U$ in place of the maximum in~\cite[(3.6)]{L}, compare the logarithms of
\begin{equation*}
 \E\exp\big(\lambda X(-R)+\mu X(R)-R(\lambda^2+\mu^2)+(\lambda+\mu)D(0)+uU\big)
\end{equation*}
and the same expression with~$Y$ at the two ends. Their difference converges analytically near zero to a sum of a function of~$\lambda$ and a function of~$\mu$. Indeed, the convergence argument there restricts the maxima defining~$D(x)$ for~$x\in J\cup\{0\}$ to~$[-R,R]$ and clips them at~$\pm R^2$. The new central test stays bounded. In the cumulant argument each term involving an end change~$D(\pm R)$ and the central test has an unused interval of length comparable to~$R$ separating two nonempty groups. The approximation of the central test in every fixed~$L^q$ follows by Lipschitz continuity from~$Y^\circ(x)=X(x)-D(x)+D(0)$. These are the only properties of the test used there. Set~$(\lambda,\mu)=(-d/2,d/2)$. At~$u=0$ both expectations are one. Differentiating the difference of logarithms in~$u$ at zero proves~\eqref{eq:opp}.

\step{Analyticity in the drift}
The second expectation in~\eqref{eq:opp} equals~$\E[\phi(B_d|_J)]$ for real~$d$ and large~$R$, since~$Y^\circ$ is Brownian. It extends to an entire function of~$d$ by taking a fixed such~$R$. The first expectation converges locally uniformly in complex~$d$. The same is true with~$D(0)$ in place of~$U$. To see this, compare radii~$R,R+1$ using the same restriction to~$[-R,R]$ at both radii, now without clipping. With the restriction the expectations coincide by independence of the outer Brownian increments. The replacements fail with probability at most~$C\exp(-cR^2)$ by~\cite[Lemma~3.2]{L} and its proof. The restricted~$D(0)$ lies between~$K_t(0,0)$ and~$D(0)$, so has bounded fourth moment. On compact sets in~$d$ the endpoint weights have fourth norms at most~$C\exp(CR)$. H\"older's inequality gives a summable error.

For real~$d$, weighting~$X$ adds the drift~$d\clip(y,-R,R)$. The parabolic upper bound~\cite[(2.3)]{L} and the competitor~$y=0$ permit passage to the limit, also in mean for the height. Indeed the added drift is bounded by~$|d||y|$, so the optimizing locations stay in a common random compact interval at each fixed start. Thus analytic continuation gives the first identity in~\eqref{eq:current} for all~$d$. We have also shown that~$m(t,\cdot)$ is entire.

\step{The third derivative}
Composition, the first identity and independence give
\begin{equation}\label{eq:add}
 m(s+t,d)=m(s,d)+m(t,d)\,.
\end{equation}
The common height of the continuation passes through the infimum as an additive constant. It need not be independent of its increments. By the geometric bounds and Brownian scaling,
\begin{equation}\label{eq:growth}
 -C t^{1/3}\le m(t,d)\le C t^{1/3}+Ctd^2\,.
\end{equation}
For the upper bound absorb~$|dy|$ into half the quadratic loss and take the supremum of Brownian motion minus the remaining parabola. The lower bound tests zero. Hence~$m(t,d)=t m(1,d)$ and~$0\le m(1,d)\le Cd^2$.

For the kernel~$\widetilde K(x,y)=t^{-1/3}K_t(t^{2/3}x,t^{2/3}y)$ at unit duration, write~$\widetilde m(d)=-\E[\widetilde{\K}^* B_d(0)]$. Its analytic bound on each complex disc is uniform in~$t$. Indeed the estimates~\cite[(2.3), (2.4), (2.6), (2.7)]{L} at this scale have the very same constants, after rescaling the locations and the approximation tolerance. The centered Brownian identity is preserved. The lower tail argument for~$D(0)$ in~\cite[Lemma~3.2]{L} therefore uses one fixed separation and one fixed positive success probability. The fourth moments and summable errors above for~$D(0)$ are uniform. The expectation at radius one is uniformly bounded as well.

Brownian scaling gives~$m(t,d)=t^{1/3}\widetilde m(t^{1/3}d)$. Cauchy's estimate and~\eqref{eq:add} now give, at each fixed real~$d$,
\begin{equation*}
 |\partial_d^3 m(1,d)|
   = n|\partial_d^3 m(1/n,d)|\le C_d n(1/n)^{4/3}\longrightarrow0\,.
\end{equation*}
Thus~$m(1,d)=\tau d^2/4$. The coefficient is positive. Test~$y=-1$ on a positive probability event where~$K_1(0,-1)-B(-1)$ is bounded below, and test zero elsewhere. The resulting lower bound diverges as~$d\to+\infty$.

Finally apply~\cite[Theorem~B]{L} to~$K_{s/\tau,t/\tau}$. Its current is exactly~$td^2/4$. A fixed change of time preserves the geometric and local approximation hypotheses after adjusting constants. For the latter, cover an interval
… [146 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:12:23</summary>

````text
<current_time_reminder>It is 2026-12-13 18:12:23 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:12:28 UTC

The continuum proof now gives a precise statement. Under the geometry, composition, independence and locality hypotheses of the 28-page paper, centered Brownian invariance at zero slope identifies the landscape up to a constant rescaling of time. I’ve also checked why the constant is strictly positive. This part uses no lattice estimates.

*Tool call — 2026-12-13 18:13:06*

````text
exec
await eval(load("af"))(3,String.raw`\section{Geometry from one tangent}\label{sec:geometry}

We derive the geometric estimates used below directly from~\eqref{eq:tail}--\eqref{eq:curv}. Some arguments follow~\cite[Sections~18--19]{P}. There is a reason for giving the details in this setting. Two chords close to the given direction can have the same support. To compare their slopes we will use a sufficiently large, fixed ratio of lengths.

Write~$D(u,v)$ for passage time in the strip between the two columns, omitting vertical edges on its faces, and~$D_N(i,j)=D((0,i),(N,j))$. Use widths at least two. Set
\begin{equation}\label{eq:F}
 F_{N,q}(i)=\min_j\{D_N(i,j)-q(j-i)\}\,,\qquad \psi=g(\theta)-p\theta\,.
\end{equation}
We use~$q$ in a small fixed neighborhood of~$p$. Indeed~$|p|<\mg(0,1)$, since otherwise the tangent is exact on one of the vertical rays and hence on the intervening cone, contrary to~\eqref{eq:curv}. All minima are attained. By~\eqref{eq:tail} and summation, free costs to sites escaping to infinity grow at least linearly, almost surely, and costs on a fixed terminal line still grow linearly after subtracting the tilt. Loop erasure and restriction to a finite ball now give attainment. The same bounds and prescribed coordinate paths give finite moments of all orders at each fixed width.

Below~$Z$ denotes a positive random variable with~$\PP(Z>v)\le C\exp(-c v^\omega)$ for~$v\ge1$. The variable and constants may change, uniformly in the parameters under consideration. We write~$u(z)=P(z)/z_1$ when~$z_1>0$. For a support~$\ell_h$ at slope~$\theta+h$, convexity and~\eqref{eq:curv} give
\begin{equation}\label{eq:subgradient}
 |(\ell_h-\ell)(0,1)|\le C|h|\,,\qquad
 \ell_h(1,\theta)\le\ell(1,\theta)\,,\qquad
 \mg(z)-\ell_h(z)\ge z_1\big(c u(z)^2-C|h|\,|u(z)|\big)
\end{equation}
for small~$|h|,|u(z)|$. Use secants to~$0$ and~$2h$ in~$H$. Away from any cone about~$(1,\theta)$ the gap~$\mg-\ell$ is bounded below by a positive multiple of length. This follows by compactness, since a second ray of equality would contradict~\eqref{eq:curv}.

\subsection{Comparison with a strip}\label{sec:cone}

\begin{lemma}\label{lem:strip}
For~$z_1=l\ge2$ and~$|u(z)|$ sufficiently small,
\begin{equation}\label{eq:strip}
 0\le D(0,z)-T(0,z)\le C l |u(z)|^{12}+Z\,.
\end{equation}
For a minimizing path from zero to~$z$, free or in the strip, every visit~$w$ with
\begin{equation}\label{eq:cone}
 |w|\ge C l |u(z)|^{12}+Z
\end{equation}
lies in a prescribed small forward cone about~$(1,\theta)$. The constants and allowable terminal angle may depend on the cone.
\end{lemma}

\begin{proof}
First work with free paths. Fix a large integer~$D_0$ to be chosen. Except with probability~$C\exp(-c v^\omega)$ we have simultaneously for all dyadic~$r\ge v$ and all pairs in the ball of radius~$4D_0 r$ about zero a free cost error from the norm at most~$C_{D_0}\sqrt r$. This follows by~\eqref{eq:tail} and a polynomial count.

Take successive visits~$w,z'$ in path order, with~$r\le |w|<2r$, $|z'|\le 2D_0|w|$, $z'_1>0$ and~$h=u(z')$ small. The subpath property and subtraction of~$\ell_h$ imply
\begin{equation}\label{eq:angle}
 \mg(w)-\ell_h(w)
 \le\mg(w)+\mg(z'-w)-\mg(z')\le C_{D_0}\sqrt r\,.
\end{equation}
For small~$|h|$ and large~$r$ this first puts~$w$ in a fixed forward cone, by the gap off that cone. Then~\eqref{eq:subgradient} gives
\begin{equation}\label{eq:recursive}
 |u(w)|\le A |h|+C_{D_0} |w|^{-1/4}
\end{equation}
with~$A$ independent of~$D_0$. Choose~$D_0$ so large that~$A<D_0^{1/12}$.

From a visit~$w$ take the next visit to radius at least~$D_0|w|$ if~$|z|\ge D_0|w|$, and otherwise take~$z$ itself. Repeat until the terminal point. All intermediate radii increase by factors at least~$D_0$ and overshoots are at most one. Reading~\eqref{eq:recursive} backwards bounds the slope error at~$w$ by
\begin{equation*}
 C |u(z)|\big(1+(l/|w|)^{1/12}\big)+C_{D_0}|w|^{-1/4}\,.
\end{equation*}
Indeed the geometric sum has ratio~$A D_0^{-1/4}<1$. This bound is valid by backwards induction once~$|u(z)|$ is small and~$|w|\ge C_1(v+l|u(z)|^{12})$. With~$C_1$ large the displayed bound is within the required tolerance at every intermediate radius. This proves~\eqref{eq:cone} for free paths.

Apply the free assertion also from the other end by central reflection. All visits to or beyond either face then lie within radius~$R=C_1(v+l|u(z)|^{12})$ of its endpoint. If~$l>4R+4$, the last visit to the initial face precedes the first visit to the terminal face. Indeed a later return would be a trip between two sites in the first ball via the other ball. The two free lower bounds and the direct upper bound contradict optimality for~$l>C_2 R$ with~$C_2$ large, by the same norm estimates at radii of order~$l$. Use this larger threshold. Retain the intervening interior path and reconnect to the prescribed endpoints through the first and last interior columns. These connections cost at most~$C R$ outside probability~$C\exp(-cR)$, by the exponential moment and a union bound over the possible face heights. For~$l\le C_2 R$ use a prescribed strip path throughout. This proves~\eqref{eq:strip}.

For a strip path the prefix to~$z'$ costs at most~$D(0,z')$ by substitution. For the points of small slope in the ball above,~\eqref{eq:strip} with allowance~$\sqrt r$ holds simultaneously, again by a polynomial count. Thus~\eqref{eq:angle} acquires at most~$C D_0 r |h|^{12}+C\sqrt r$. By reducing the allowed~$|h|$ the first term is at most~$r h^2$. We can choose~$A$ at the outset to cover this extra term. The same induction proves~\eqref{eq:cone}.
\end{proof}`)

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:13:06</summary>

````text
<current_time_reminder>It is 2026-12-13 18:13:06 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:13:14*

````text
exec
await eval(load("ap"))(3,[[String.raw`If~$l>4R+4$, the last visit to the initial face precedes the first visit to the terminal face. Indeed a later return would be a trip between two sites in the first ball via the other ball. The two free lower bounds and the direct upper bound contradict optimality for~$l>C_2 R$ with~$C_2$ large, by the same norm estimates at radii of order~$l$. Use this larger threshold. Retain the intervening interior path and reconnect to the prescribed endpoints through the first and last interior columns.`,String.raw`Take the last visit to the initial face and the first visit to the terminal face \emph{after} it. Retain the intervening path on interior columns and reconnect to the prescribed endpoints through the first and last interior columns.`],[String.raw` For~$l\le C_2 R$ use a prescribed strip path throughout.`,``]])

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:13:14</summary>

````text
<current_time_reminder>It is 2026-12-13 18:13:14 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:13:57*

````text
exec
await eval(load("af"))(4,String.raw`\subsection{Uniform costs}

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
From zero to all sites with~$s\le x_1\le 4s$ and~$|P(x)|\le 4s^{2/3}$ the free reduced costs are at most~$Zs^{1/3}$. To see this, at levels~$j\ge0$ with~$r_j=2^{-j}s\ge 16$, round each site to a grid of spacings~$r_j/16,r_j^{2/3}/16$ in the two coordinates after shifting back by~$r_j/2$ in the first. Round the resulting grid points to lattice sites, first in time then in height at fixed transverse coordinate. Consecutive representatives have time separation comparable to~$r_j$ and transverse separation~$O(r_j^{2/3})$. The initial link from zero has the same bounds at scale~$s$. A last link has bounded length. By~\eqref{eq:curv} and the norm bound, the deterministic reduced cost of each link is at most~$C r_j^{1/3}$, adjusting constants at bounded scales. There are at most~$C\exp(Cj)$ links at level~$j$, including the last connections. Apply~\eqref{eq:tail} with parameter~$(v+j+1)^{C_0}$ for large~$C_0$ and sum the convergent series of link costs. Bounded~$s$ is immediate. Reflection and reversal give connections at the other end.

\step{Two rectangles}
Work in units~$s,s^{2/3}$. Divide the time interval and each unit transverse band into squares of side at most~$\delta/10$ with~$\delta$ small and fixed. For each pair of squares take anchors a distance~$\delta$ in time outside their centers at the same transverse coordinates. Use the preceding connections at scale~$\delta s$ to extend any crossing at both ends. Subtracting these connection costs from the cost between anchors bounds the crossing from below. For an upper bound join through the two inside anchors. In both cases use~\eqref{eq:tail} between anchors.

For large~$s$ the changes in~$l,w$ are~$O(\delta s),O(\delta s^{2/3})$. Since each subgradient of~$H$ at~$u$ has size at most~$C|u|$ near zero, the change in~$lH(w/l)$ is bounded by~$C\delta(w^2/s+s^{1/3})$. The random error per pair of squares is at most~$C_\delta Zs^{1/3}$. Sum over pairs of transverse bands~$i,j\in\Z$ with the tail parameter a large power of~$v+\log(2+|i|+|j|)$. For~$D-T$ use~\eqref{eq:strip} with the same allowance multiplied by~$s^{1/3}$, which absorbs the polynomial count of sites per band. Choose~$\delta$ and~$\eta_\epsilon$ small to absorb the two deterministic errors. This proves~\eqref{eq:window}, using prescribed paths at bounded scales.

\step{From stretched exponential to exponential}
We include the stopping argument of~\cite[Proposition~18.4]{P} to account for the exponent in~\eqref{eq:walk}. Take integral~$s$, use the same spatial units and divide costs by~$s^{1/3}$. Fix a large~$D_1$ and set~$a=D_1$. Write~$(r,b)$ for a scaled displacement. For every start in a fixed unit square and every displacement with~$|r|\le1$, $|b|\le D_1+1$, the reduced free cost is at least~$-a/2$, and at least~$20a$ if~$|b|\ge D_1$ or~$r=-1$. The exception probability is at most~$C\exp(-c D_1^\omega)$ for~$s$ sufficiently large depending on~$D_1$.

Indeed, subdivide into squares of side~$1/10$ and extend by two time units at both ends as above. There are~$O(D_1)$ pairs, with anchor times separated by between two and six units. The anchor norm after tangent subtraction is nonnegative, and at least~$c D_1^2$ for the large transverse exits by~\eqref{eq:curv}. The two connections and anchor error together cost at most~$a/2$ except with the stated probability, by the connection estimate and~\eqref{eq:tail}. For~$r=-1$ use nonnegativity and~$-\ell(z)\ge s g(\theta)-C(D_1+1)s^{2/3}$.

Erase loops. Starting anew after each stop, cut at the first time~$|r|=1$, $|b|\ge D_1$, the scaled reduced cost falls to~$-a$ or below, or the walk ends. Every piece costs at least~$-2a$ since a single decrease is bounded by~$C s^{-1/3}$. Call a piece bad if it costs at most~$-a$, or exits transversely or backwards at cost below~$10a$. If there are~$j$ pieces, $k$ bad pieces and~$l$ good transverse or backward exits, then
\begin{equation*}
 j\le z_1/s+2l+2k+2\,,\quad
 A(\pi)/s^{1/3}\ge 10a l-2a(j-l)\,,\quad |P(z)|\le j(D_1+1)s^{2/3}\,.
\end{equation*}
Substitution gives~\eqref{eq:walk} if~$k\le(j+v)/100$.

For each bad piece ask only for a walk from its starting square satisfying the displacement and upper cost bounds, dropping the first-stop requirement. These decreasing events have edge-disjoint witnesses. Their joint occurrence with such witnesses has probability bounded by the product by the van den Berg--Kesten inequality~\cite{BK}. For general weights, first use finite lists of walks and weak inequalities with dyadic approximations of the quantiles from below. Apply the binary inequality to independent uniform bits in reverse order. Then take limits, approximate strict bounds from within and exhaust the walks. Each next square has at most~$C D_1$ choices. Summing over the bad indices and squares costs at most
\begin{equation*}
 C\sum_{j\ge1}(C D_1)^j\big(C\exp(-c D_1^\omega)\big)^{(j+v)/100}
 \le C'\exp(-c' v)\,.
\end{equation*}
Fix~$
… [173 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:13:57</summary>

````text
<current_time_reminder>It is 2026-12-13 18:13:57 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:14:01*

````text
exec
await eval(load("k"))("cat alt/src/*.tex |wc -w; curl -fsSL --max-time 6 https://mempool.space/api/blocks/tip/height; echo; ls ../book/tests/")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.1 seconds
Output:

2759
980008
__pycache__
check_local_logic.py
guide.py
notation.py
overlaplint.py
pagemap.py
pdfcheck.py
textlint.py

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:14:01</summary>

````text
<current_time_reminder>It is 2026-12-13 18:14:01 UTC.</current_time_reminder>
````

</details>

#### Astra — 2026-12-13 18:14:05 UTC

The main geometric difficulty is that two nearby directions may share a supporting line. I found a way around it by comparing the path at columns whose distances from the start differ by a large fixed factor. That gives enough separation to use the one prescribed tangent, even where curvature between nearby directions is unknown.

*Tool call — 2026-12-13 18:14:44*

````text
exec
await eval(load("af"))(5,String.raw`\subsection{The beginning of a long path}

\begin{lemma}\label{lem:hit}
Consider a free geodesic from zero to~$z$ with~$z_1=N$ and~$|P(z)|\le B N^{2/3}$, $B\ge1$, or a minimizer for~$F_{N,p}(0)$, in which case take~$B=1$. At each fixed column~$1\le s\le N$, all visits~$w$ satisfy
\begin{equation}\label{eq:hit}
 |P(w)|\le C(1+B)^C Z s^{2/3}\,.
\end{equation}
Moreover, uniformly over integer starts~$i,j$,
\begin{equation}\label{eq:profile}
 |F_{N,p}(0)-N\psi|\le Z N^{1/3}\,,\qquad
 |F_{N,p}(i)-F_{N,p}(j)|\le Z\sqrt{|i-j|}\,.
\end{equation}
\end{lemma}

\begin{proof}
A central strip competitor,~\eqref{eq:tail} and~\eqref{eq:strip} give the first upper bound of~\eqref{eq:profile}. Apply~\eqref{eq:walk} at length~$N$ from zero to get the lower bound and to localize all optimal tilted endpoints within~$Z N^{2/3}$ of the reference line. In either problem the total reduced cost is at most~$C(1+B)^C Z N^{1/3}$, by~\eqref{eq:curv} and~\eqref{eq:tail} in the free case. Here~$H(u)\le C u^2$ globally by the norm bound. Cut at any visit between the faces. Apply~\eqref{eq:walk} from zero and from each cell containing the cut, using~$v+C\log(2+|i|)$ for transverse cell~$i$ in the second test. Absorb the logarithm into half the linear penalty on the first piece. This proves~\eqref{eq:hit} for~$s\ge N/D_2$, for any fixed~$D_2$.

We may also impose that every visit of Euclidean length larger than~$C(1+B)^C Z$ is in an arbitrarily small fixed forward cone. For free paths apply Lemma~\ref{lem:strip}, since~$N|u(z)|^{12}\le B^{12}$ when the slope is admissible. For tilted paths the proof of that lemma uses only the prefix comparison and a bound on the terminal slope. Its strip tests are simultaneous from zero, so we may use the endpoint bound just proved, replacing~$B$ by a variable with stretched exponential tail. If the terminal slope is outside the allowed interval, then~$N\le C(1+B)^C Z$. In this case the raw cost is polynomially bounded in~$1+B$ times such a~$Z$. The same follows for all radii visited by summing~\eqref{eq:tail} from zero and using the norm lower bound.

\step{Widely separated columns}
Choose a large integer~$D_2$ and take~$s<N/D_2$. From a visit at~$s$ use successive first hits after that visit, ending with the actual endpoint. Choose their columns~$s=l_0<\cdots<l_k=N$ with ratios in~$[D_2,D_2^2]$, by multiplying by~$D_2$ until the last step. Write~$z_j$ for the sites. For~$b\ge C_0(1+B)^{C_0}$ suppose~$|P(z_0)|>b s^{2/3}$ and take the last~$j$ with
\begin{equation*}
 |P(z_j)|>b\,2^j l_j^{2/3}\,.
\end{equation*}
The terminal case costs probability at most~$C\exp(-c b^\omega)$ by the endpoint bounds. Except with that type of probability,~$z_j$ is in the small cone by its radius. For~$j<k$ put~$w=P(z_j)$, $h=u(z_{j+1})$. Then
\begin{equation*}
 |h|\le 2D_2^{-1/3}|u(z_j)|\,,\qquad
 \mg(z_j)+\mg(z_{j+1}-z_j)-\mg(z_{j+1})\ge c w^2/l_j\,.
\end{equation*}
For the second inequality subtract~$\ell_h$ and use~\eqref{eq:subgradient}, taking~$D_2$ sufficiently large. This is the step that would be unjustified at a prescribed ratio of two.

The two portions ending at~$z_{j+1}$ cost at least the sum of their free costs and at most~$D(0,z_{j+1})$ by substitution. Apply~\eqref{eq:window} at the three deterministic lengths with reference line through zero. The offsets are at most~$C_{D_2}|w|$ and all slopes are in range by choosing the cone sufficiently small. Take~$\epsilon$ small depending on~$D_2$ and~$c$. The three relative errors then cost at most~$c w^2/(3l_j)$. The logarithmic errors together cost less than the same amount if the three~$Z$'s are below~$(b\,2^j)^\delta$ for a small fixed~$\delta>0$. Indeed~$|w|/l_j^{2/3}>b\,2^j$ and its square dominates any fixed power of its logarithm. This contradicts the preceding gap. Summing the exceptions in~$j$ proves~\eqref{eq:hit}.

Finally take~$w=|i-j|\ge1$. For~$w\ge N^{2/3}$ use the first bound of~\eqref{eq:profile}. Otherwise take~$s=\max(2,\lceil w^{3/2}\rceil)$ and cut the two tilted paths at their first visits to column~$s$. Either start can go to either visit by a strip crossing and use the original suffix. All four connecting displacements have transverse size at most~$C Zs^{2/3}$ by~\eqref{eq:hit}. By~\eqref{eq:window} their costs after tangent subtraction are bounded in absolute value by~$Z' s^{1/3}$. If the slope restriction there fails,~$s\le C Z^3$. For that case a prescribed connection between starts via the first interior column costs at most~$Cw+Z''$ including the tilt, by the exponential moment. These comparisons prove the second bound of~\eqref{eq:profile}.
\end{proof}

\begin{corollary}\label{cor:compact}
The fields~\eqref{eq:kernel} are tight. Every subsequential limit satisfies the hypotheses through~\textup{(2.7)} in~\cite[Section~2]{L}.
\end{corollary}

\begin{proof}
We detail how to use~\cite[Section~8]{L} with only the present tangent. On bounded sets of scaled coordinates away from equal times, all physical slopes are within~$C n^{-1/3}$ of~$\theta$. The strip replacement costs~$o(1)$ uniformly in probability by~\eqref{eq:strip} and a polynomial count. In the proof of~\cite[Lemma~8.1]{L}, for a box of transverse radius~$R$ use~\eqref{eq:hit} directly with~$B=C(1+R)$ for the two cuts at distance comparable to the maximum of the time displacement and the transverse displacement to the power~$3/2$ in lattice units. This gives the bound there with~$C(1+R)^C Z$ in place of~$C(R+Z)$. Estimate~\eqref{eq:window} gives the required bound on the four costs. The polynomial dependence on~$R$ is all the proof uses. Thus the same moment estimate and Kolmogorov argument give tightness and~\cite[(2.5)]{L}.

Stationarity and independence on disjoint time intervals now follow by lattice translation and strip replacement. In~\cite[Lemmas~8.2 and~8.3]{L},~\eqref{eq:walk} is exactly the walk bound used to obtain the parabolic upper tail and restrict to tubes. Estimate~\eqref{eq:window} supplies the diagonal b
… [218 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:


````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:14:44</summary>

````text
<current_time_reminder>It is 2026-12-13 18:14:44 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:14:48*

````text
exec
await eval(load('k'))("grep -n 'Lemma 8' out/full.txt|head;grep -n 'Infinite paths in a fixed direction\\|Comparing two tilts' ../extended-v1.tex; grep -n '^\\\\section' ../extended-v1.tex|grep -n 'Infinite paths';grep -n '\\\\setcounter{section}' ../extended-v1.tex | head")

````
<details><summary>Output</summary>

````text
Script completed
Wall time 0.0 seconds
Output:

1104:Lemma 8.1. The fields K (n) are tight for local uniform convergence. Every limit satisfies (2.5).
1159:Lemma 8.2. Every such limit satisfies (2.3), (2.4) and (2.2).
1200:Lemma 8.3. Every limit satisfies the local dependence hypothesis (2.6)–(2.7).
1342:Proof of Theorem A. By Lemma 8.1 it suffices to identify any subsequential limit. Stationarity
1474:Lemma 8.3. Use the original common lattice environment. All the tubes in one chart are disjoint
1478:the strip comparison and the error bound in Lemma 8.3. In any subsequential joint limit the two
6820:\section{Infinite paths in a fixed direction}\label{ray:sec}
6834:\subsection{Comparing two tilts}\label{ray:monge}
39:6820:\section{Infinite paths in a fixed direction}\label{ray:sec}

````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:14:48</summary>

````text
<current_time_reminder>It is 2026-12-13 18:14:48 UTC.</current_time_reminder>
````

</details>

*Tool call — 2026-12-13 18:15:37*

````text
exec
await eval(load("af"))(6,String.raw`\section{How far away is the destination?}\label{sec:horizon}

Couple all strips in the same lattice. At the exact tilt~$p$ define
\begin{equation*}
 U_N(i)=F_{N,p}(i)-F_{N,p}(0)\,,\qquad
 J_N(i)=D_N(i,\nearest{N\theta})-D_N(0,\nearest{N\theta})+pi\,.
\end{equation*}
Write~$\TV_I$ for the sum of absolute nearest-neighbor differences on an integer interval~$I$. The following comparison uses the ordering of two tilts as in~\cite[``Comparing two tilts'']{E}.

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
Set~$G_{N,q}(i)=F_{N,q}(i)-qi$. All costs under comparison, after removing~$pi$ and ignoring additive constants, are of the form
\begin{equation}\label{eq:monge}
 G(i)=\min_y\{D_N(i,y)+f(y)\}\,.
\end{equation}
For~$G_{M,p}$ with~$M>N$, use the optimal continuation from~$(N,y)$ to the final face with terminal price~$-p z$ at height~$z$. The continuation can use the whole strip of width~$M$, including columns to the left of~$N$. Indeed the first visit to column~$N$ gives an admissible prefix. Conversely any concatenation is a walk in the longer strip. This proves~\eqref{eq:monge}, and the first visit of an optimizer gives a minimizing~$y$. A fixed terminal height is imposed by price~$+\infty$ elsewhere.

For~$i<j$ the difference~$d(y)=D_N(j,y)-D_N(i,y)$ is nonincreasing by planarity. Paths with reversed endpoints meet and may exchange tails. For optimal heights~$y_i,y_j$ in~\eqref{eq:monge},
\begin{equation}\label{eq:sandwich}
 d(y_j)\le G(j)-G(i)\le d(y_i)\,.
\end{equation}
Moreover, if~$y_i>y_j$, the two heights can be exchanged and both remain optimal, by the same ordering and equality of the total minimum. Thus if the two extreme starts of~$I$ admit optimal heights in an interval, every intermediate start admits one there too. An optimizer below the interval can be exchanged with the left extreme, and one above it with the right extreme.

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
 \node[lowerline,right] at (6.65,1.37){$q_+$};
 \node[upperline,right] at (6.65,-1.37){$q_-$};
 \node[above,saving] at (8.5,.87){continuation};
 \draw[flow,saving] (8,.94)--(7.21,.66);
 \node[left] at (-.08,-.34){$-w$};
 \node[left] at (-.08,.34){$w$};
 \node[below] at (0,-1.55){$0$};
 \node[below] at (6.6,-1.55){$N$};
 \node[below] at (10,-1.55){$M$};
 \node[below] at (4.15,-1.27){first visit};
 \draw[flow] (4.92,-1.44)--(6.53,.21);
\end{tikzpicture}
\caption{Relative to the central direction, the two tilted exits bracket the first visits to column~$N$. The green part may cross the column again. The comparison uses only the first black portion and leaves the continuation free to return.}\label{fig:order}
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
Thus~\eqref{eq:tv} holds with~$L=2((G_--G_+)(w)-(G_--G_+)(-w))$. Stationarity of~$F_{N,q}$ gives~$\E[L]=4w\delta$. Since~$U_M,U_N$ vanish at zero, this proves~\eqref{eq:L1} on the good event. On the complement use Cauchy--Schwarz and~\eqref{eq:profile}. Indeed linear interpolation and Kolmogorov's criterion give~$\|\max_I |U_N|\|_{L^q}\le C_q\
… [73 more characters in the raw log]
````
<details><summary>Output</summary>

````text
Script failed
Wall time 0.0 seconds
Output:

Script error:
TypeError: String.raw(...) is not a function
    at exec_main.mjs:8:165
````

</details>

<details><summary>Context added by the Codex harness — 2026-12-13 18:15:37</summary>

````text
<current_time_reminder>It is 2026-12-13 18:15:37 UTC.</current_time_reminder>
````

</details>


---

[index](README.md) · [previous](part-012.md) · [next](part-014.md)
