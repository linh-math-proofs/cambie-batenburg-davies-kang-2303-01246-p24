# Linear Separation Between the List Packing Number and the List Chromatic Number

- **Author:** Linh V. H. Le (`Unaffiliated, USA`, ORCID `0009-0009-4743-5806`)
- **Repository:** <https://github.com/linh-math-proofs/cambie-batenburg-davies-kang-2303-01246-p24>
- **Source problem:** arXiv:2303.01246
- **Zenodo DOI:** <https://doi.org/10.5281/zenodo.24918304>
- **Canonical files:** [`RESEARCH_NOTE.pdf`](RESEARCH_NOTE.pdf) · [`RESEARCH_NOTE.tex`](RESEARCH_NOTE.tex) · [`CITATION.cff`](CITATION.cff)

---
## Abstract

We resolve Problem~24 of Cambie, Cames van Batenburg, Davies, and Kang (*Combin.\ Probab.\ Comput.*\ **33** (2024), 807--828) in the affirmative, establishing an unbounded linear gap already between the fractional list packing number $\chi_\ell^\bullet(G)$ and the list chromatic number $\chi_\ell(G)$. For integers $m \ge 0$ and $d \ge 1$, let $G_{m,d}$ be the complete $(m+d)$-partite graph with $m$ parts of size $2$ and $d$ parts of size $3$. Using cyclic complement lists, we prove $\chi_\ell(G_{m,d}) \ge \max\bigl(m+d,\, \lceil (2m+4d-1)/3 \rceil\bigr)$ and, for $m \ge 1$, $\chi_\ell^\star(G_{m,d}) \ge \chi_\ell^\bullet(G_{m,d}) \ge m + \lceil 4d/3 \rceil$. Conversely, an inductive color-budget lemma tracking the $h$-index of pairwise overlaps across $3$-parts yields $\chi_\ell(G_{m,d}) = m + d$ for $m \ge \max(0, 3d - 4)$. Thus the $28$-vertex graph $G_{8,4}$ has $\chi_\ell(G_{8,4}) = 12$ and $\chi_\ell^\star(G_{8,4}) \ge \chi_\ell^\bullet(G_{8,4}) \ge 14$, and along $m = 3d - 4$ we obtain $\liminf_{d\to\infty} \chi_\ell^\bullet(G_{3d-4,d})/\chi_\ell(G_{3d-4,d}) \ge 13/12$, refuting the $(1+\varepsilon)\chi_\ell(G)$ strengthening of the List Packing Conjecture.

## Introduction

All graphs are finite, simple, and undirected, and we follow~\cite{CCDK24a,CCDK24b} for list packing terminology. Given a graph $G = (V, E)$ and a $k$-list-assignment $L \colon V \to \binom{\mathbb{N}}{k}$, a *fractional $L$-packing* is a probability distribution $\mu$ on proper $L$-colorings with $\Pr_{c\sim\mu}[c(v) = x] = 1/k$ for all $v \in V$ and $x \in L(v)$ (equivalently, the $k$-fold list-cover has fractional chromatic number $k$~\cite[Section~1.1]{CCDK24b}), while an *$L$-packing* is a family of $k$ pairwise-disjoint proper $L$-colorings. The invariants $\chi_\ell(G) \le \chi_\ell^\bullet(G) \le \chi_\ell^\star(G) \le |V|$ denote the least $k \ge 1$ guaranteeing a proper $L$-coloring, a fractional $L$-packing, and an $L$-packing for every $k$-list-assignment $L$~\cite[Theorem~2]{CCDK24a}.

Cambie, Cames van Batenburg, Davies, and Kang~\cite{CCDK24a} introduced list packing, posed the List Packing Conjecture ($\chi_\ell^\star(G) \le C \chi_\ell(G)$) and its stronger $(1 + \varepsilon)\chi_\ell(G)$ asymptotic variant~\cite[Section~1]{CCDK24a}, and proved $\chi_c^\star(G) \sim 2\chi_c(G)$ for correspondence packing~\cite[Proposition~24]{CCDK24a}. Yet all prior list-packing separations stopped at gap~$1$: the canonical examples---even cycles $C_{2k}$~\cite[Theorem~2]{CCDK24b}, $K_{3,t}$ ($9 \le t \le 26$)~\cite{CH25}, and Rook's graphs $K_n \mathbin{\square} K_n$~\cite[Proposition~25]{CCDK24b}---rely on a single non-extendable pair $(v, x)$ at list size $\chi_\ell(G)$, a mechanism that vanishes at $\chi_\ell(G) + 1$ (deleting $x$ leaves at least $\chi_\ell(G) \ge \chi_\ell(G - v)$ colors on $G - v$), while the constructions without a forbidden pair in~\cite[Propositions~10 and~21]{CCDK24b} also reach only gap~$1$. This led Cambie, Cames van Batenburg, Davies, and Kang~\cite[Section~6, Problem~24]{CCDK24b} (and Cambie~\cite[Problem~2.1]{Cambie24}) to ask for graphs with $\chi_\ell^\star(G) > \chi_\ell(G) + 1$.

We resolve Problem~24 affirmatively with the complete $(m+d)$-partite graph $G_{m,d} = K_{2*m, 3*d}$ on $2m + 3d$ vertices ($m$ parts $P_1, \dots, P_m$ of size $2$ and $d$ parts $T_1, \dots, T_d$ of size $3$), which interpolates between $\chi_\ell(G_{m,0}) = m$ (Erd\H{o}s, Rubin, and Taylor~\cite{ERT80}) and $\chi_\ell(G_{0,d}) = \lceil (4d - 1)/3 \rceil$ (Kierstead~\cite{Kierstead00}). Since $|V(G_{m,d})| = 2\chi(G_{m,d}) + d$, Theorem~(thm:main)(i) extends chromatic-choosability arbitrarily far past Ohba's $|V(G)| \le 2\chi(G) + 1$ bound (Noel, Reed, and Wu~\cite{NRW15}) and the $|V(G)| \le 2\chi(G) + 2$ classification (Zhu and Zhu~\cite{ZZ26}).

**Theorem.** 
Let $m \ge 0$ and $d \ge 1$ be integers.

- $\chi_\ell(G_{m,d}) \ge \max\bigl(m + d,\, \lceil (2m + 4d - 1)/3 \rceil\bigr)$, and whenever $m \ge \max(0, 3d - 4)$ we have $\chi_\ell(G_{m,d}) = \chi(G_{m,d}) = m + d$.

- Whenever $m \ge 1$, $\chi_\ell^\star(G_{m,d}) \ge \chi_\ell^\bullet(G_{m,d}) \ge m + \lceil 4d/3 \rceil$.

**Corollary.** 
For every $d \ge 4$ and $m \ge 3d - 4$,
\[
  \chi_\ell^\star(G_{m,d}) - \chi_\ell(G_{m,d}) \ge \chi_\ell^\bullet(G_{m,d}) - \chi_\ell(G_{m,d}) \ge \left\lceil \frac{d}{3} \right\rceil \ge 2.
\]
In particular, the $28$-vertex graph $G_{8,4}$ satisfies $\chi_\ell(G_{8,4}) = 12$ and $\chi_\ell^\star(G_{8,4}) \ge \chi_\ell^\bullet(G_{8,4}) \ge 14$, answering Problem~24 of~\cite{CCDK24b}. Moreover, along $m = 3d - 4$ as $d \to \infty$,
\[
  \liminf_{d \to \infty} \frac{\chi_\ell^\star(G_{3d-4,d})}{\chi_\ell(G_{3d-4,d})} \ge \liminf_{d \to \infty} \frac{\chi_\ell^\bullet(G_{3d-4,d})}{\chi_\ell(G_{3d-4,d})} \ge \frac{13}{12},
\]
disproving the $(1+\varepsilon)\chi_\ell(G)$ variant of the List Packing Conjecture from~\cite[Section~1]{CCDK24a}.

The mechanism bypassing the single-pair barrier is a global color-budget mismatch between $2$-parts and $3$-parts on a shared palette of size $N \approx \frac{3}{2}r$. Give each $2$-part two $r$-lists $L_1, L_2$ covering all $N$ colors, and give each $3$-part three $r$-lists $L_1, L_2, L_3$ with empty triple intersection. In a single coloring, $L_1 \cap L_2 \ne \varnothing$ lets each $2$-part use just one color; in a fractional $r$-packing, however, uniform marginals force each $2$-part to consume at least $N/r \approx 3/2$ colors in expectation, while each $3$-part deterministically consumes at least $2$ colors. For $G_{8,4}$ at $r = 13$ with palette size $N = 20$, the $8$ pairs and $4$ triples demand at least $8 \cdot \frac{20}{13} + 4 \cdot 2 = \frac{264}{13} > 20$ expected colors (or $264 > 260$ color--round slots in an integral $13$-packing). On the choosability side, greedily coloring monochromatic $3$-parts leaves every remaining $3$-part with empty triple intersection; an inductive color-budget lemma tracking the $h$-index of pairwise overlaps across $3$-parts then closes the coloring via Hall's Marriage Theorem~\cite{Hall35}.

We establish the cyclic complement construction and both lower bounds of Theorem~(thm:main) in Section~(sec:lower), and prove the chromatic-choosability upper bound and Corollary~(cor:gap) in Section~(sec:upper).

## Cyclic complement lists and lower bounds

Both lower bounds in Theorem~(thm:main) use the same parity-free cyclic complement triple on $\{0, \dots, N - 1\}$.

**Lemma.** 
Let $N > r \ge 1$ be integers and put $q = N - r \ge 1$. For $j \in \{1, 2, 3\}$, set
\[
  M_j = \bigl\{((j - 1)q + t) \bmod N \;\big|\; 0 \le t < q\bigr\} \subseteq \{0, \dots, N - 1\}, \qquad L_j = \{0, \dots, N - 1\} \setminus M_j.
\]
Then $|L_1| = |L_2| = |L_3| = r$. Moreover, \textup{(a)} if $3q \ge N$ (equivalently $2N \ge 3r$), then $L_1 \cap L_2 \cap L_3 = \varnothing$; and \textup{(b)} if $2q \le N$ (equivalently $N \le 2r$), then $L_1 \cup L_2 = \{0, \dots, N - 1\}$.

**Proof.** 
Since $q < N$, the map $t \mapsto ((j - 1)q + t) \bmod N$ is injective on $\{0, \dots, q - 1\}$, so $|M_j| = q$ and $|L_j| = N - q = r$. If $3q \ge N$, then every $x \in \{0, \dots, N - 1\}$ satisfies $0 \le x < 3q$; taking $j = \lfloor x/q \rfloor + 1 \in \{1, 2, 3\}$ and $t = x - (j - 1)q \in \{0, \dots, q - 1\}$ gives $x \in M_j$, so $M_1 \cup M_2 \cup M_3 = \{0, \dots, N - 1\}$ and $L_1 \cap L_2 \cap L_3 = \varnothing$. If $2q \le N$, then $M_1 = \{0, \dots, q - 1\}$ and $M_2 = \{q, \dots, 2q - 1\}$ are disjoint, whence $L_1 \cup L_2 = \{0, \dots, N - 1\} \setminus (M_1 \cap M_2) = \{0, \dots, N - 1\}$.

\begin{figure}[ht]
\centering
\begin{tikzpicture}[x=0.56cm,y=0.6cm,>=stealth]
  
  \draw[thick] (0,0) rectangle (20,0.85);
  \fill[blue!15] (0,0) rectangle (7,0.85);
  \fill[orange!18] (7,0) rectangle (14,0.85);
  \fill[teal!15] (14,0) rectangle (20,0.85);
  \draw[thick] (7,0) -- (7,0.85) (14,0) -- (14,0.85);
  \draw[thick,dashed] (1,0) -- (1,0.85);
  \node[font=\footnotesize] at (3.5,0.425) {$M_1 = \{0,\dots,6\}$};
  \node[font=\footnotesize] at (10.5,0.425) {$M_2 = \{7,\dots,13\}$};
  \node[font=\footnotesize] at (17,0.425) {$\{14,\dots,19\}$};
  \draw[<->,thick,teal!70!black] (14,1.2) -- (20,1.2) node[midway,above,font=\footnotesize] {$M_3 = \{14,\dots,19,0\}$ (wraps by $1$)};
  \draw[thick,teal!70!black] (0,1.2) -- (1,1.2);
  \node[font=\footnotesize,anchor=west] at (0,-0.65) {Complement lists ($r=13$): \; $L_j = \{0,\dots,19\} \setminus M_j$ for $j \in \{1, 2, 3\}$.};
  \node[font=\footnotesize,anchor=west] at (0,-1.35) {Properties: \; $L_1 \cup L_2 = \{0,\dots,19\}$ ($M_1 \cap M_2 = \varnothing$) \quad and \quad $L_1 \cap L_2 \cap L_3 = \varnothing$ ($M_1 \cup M_2 \cup M_3 = \{0,\dots,19\}$).};
  \node[font=\footnotesize,anchor=west] at (0,-2.05) {Expected colors on $G_{8,4}$: \; $8 \cdot \frac{20}{13} + 4 \cdot 2 = \frac{264}{13} > 20$ \quad (slots: $8\cdot 20 + 4\cdot 26 = 264 > 260 = 20\cdot 13$).};
\end{tikzpicture}
\caption{Cyclic complement triple of Lemma~(lem:cyclic) instantiated for $G_{8,4}$ at $r = 13$, $N = 20$, $q = 7$.}
\end{figure}

Before proving Theorem~(thm:main)(ii), we note that fractional $k$-list-packability is upward closed in $k \ge 1$: if every $k$-list-assignment of a graph $G$ admits a fractional packing, then given a $(k+1)$-list-assignment $L'$, deleting one independently uniform random color from each $L'(v)$ to form a random $k$-list-assignment $L$ and sampling $c \sim \mu_L$ from a fractional $L$-packing produces a proper $L'$-coloring with $\Pr[c(v) = x] = \frac{k}{k+1} \cdot \frac{1}{k} = \frac{1}{k+1}$ for every $v \in V(G)$ and $x \in L'(v)$. Hence exhibiting a single $r$-list-assignment of $G$ with no fractional $L$-packing immediately yields $\chi_\ell^\star(G) \ge \chi_\ell^\bullet(G) \ge r + 1$.

**Proof (Proof of Theorem~(thm:main)\textup{(i)} (lower bound) and Theorem~(thm:main)\textup{(ii)}).** 
For the choosability lower bound in~(i), picking one vertex per part yields a clique of size $m + d$, so $\chi_\ell(G_{m,d}) \ge m + d$. Assume now that $\lceil (2m + 4d - 1)/3 \rceil > m + d$, which holds if and only if $m \le d - 2$ (forcing $d \ge 2$). Set $r = \lceil (2m + 4d - 1)/3 \rceil - 1 \ge m + d \ge 2$ and $N = m + 2d - 1 \ge 3$. Because $3r \le 2m + 4d - 2$, we have
\[
  3(N - r) \ge 3(m + 2d - 1) - (2m + 4d - 2) = m + 2d - 1 = N \ge 3,
\]
so $q = N - r \ge 1$ satisfies $3q \ge N$. By Lemma~(lem:cyclic)(a), there are $r$-element lists $L_1, L_2, L_3 \subseteq \{0, \dots, N - 1\}$ with $L_1 \cap L_2 \cap L_3 = \varnothing$. Assign $L_1, L_2$ to each $2$-part and $L_1, L_2, L_3$ to each $3$-part of $G_{m,d}$. In any proper $L$-coloring, distinct parts receive disjoint color sets, each $2$-part uses at least $1$ color, and each $3$-part uses at least $2$ colors (since $L_1 \cap L_2 \cap L_3 = \varnothing$), requiring at least $m + 2d = N + 1$ colors from $\{0, \dots, N - 1\}$, a contradiction. Thus $\chi_\ell(G_{m,d}) \ge r + 1 = \lceil (2m + 4d - 1)/3 \rceil$.

For~(ii), let $m \ge 1$ and $d \ge 1$, and set $r = m + \lceil 4d/3 \rceil - 1 \ge 2$ and $N = \lfloor (3r + 1)/2 \rfloor$. Since $r \ge 2$, we have $2N \ge 3r \ge 2r + 2$ (so $q = N - r \ge 1$ and $3q \ge N$) as well as $2N \le 3r + 1 \le 4r$ (so $2q \le N$). Lemma~(lem:cyclic) therefore yields $r$-element lists $L_1, L_2, L_3 \subseteq \{0, \dots, N - 1\}$ with $L_1 \cup L_2 = \{0, \dots, N - 1\}$ and $L_1 \cap L_2 \cap L_3 = \varnothing$ (illustrated for $G_{8,4}$ in Figure~(fig:cyclic)). Define an $r$-list-assignment $L$ on $G_{m,d}$ by assigning $L_1, L_2$ to each $2$-part $P_i$ and $L_1, L_2, L_3$ to each $3$-part $T_j$.

Suppose for contradiction that $L$ admits a fractional $L$-packing $\mu$, and draw $c \sim \mu$. For each $2$-part $P_i = \{u_i, v_i\}$ and every color $x \in \{0, \dots, N - 1\} = L_1 \cup L_2$, either $x \in L(u_i)$ or $x \in L(v_i)$, so $\Pr[x \in c(P_i)] \ge 1/r$; summing over $x$ gives $\mathbb{E}|c(P_i)| \ge N/r$. For each $3$-part $T_j$, empty triple intersection $L_1 \cap L_2 \cap L_3 = \varnothing$ forces $|c(T_j)| \ge 2$ deterministically. Because $G_{m,d}$ is complete multipartite, the color sets $c(P_1), \dots, c(P_m), c(T_1), \dots, c(T_d)$ are pairwise disjoint subsets of $\{0, \dots, N - 1\}$ in every draw, so taking expectations yields $m(N/r) + 2d \le N$, or equivalently
\[
  2(r - m)N \ge 4dr.
\]
However, $r - m = \lceil 4d/3 \rceil - 1$ satisfies $3(r - m) \le 4d - 1$, and $2N \le 3r + 1$, whence
\[
  2(r - m)N \le (r - m)(3r + 1) = 3(r - m)r + (r - m) \le (4d - 1)r + (r - m) = 4dr - m < 4dr
\]
as $m \ge 1$, a contradiction. By upward closure of fractional list packability, $\chi_\ell^\star(G_{m,d}) \ge \chi_\ell^\bullet(G_{m,d}) \ge r + 1 = m + \lceil 4d/3 \rceil$.

## Chromatic-choosability via the $h$-index color-budget lemma

To prove that $G_{m,d}$ is $(m+d)$-choosable whenever $m \ge \max(0, 3d - 4)$, we first eliminate monochromatic $3$-parts greedily and then handle the remaining subgraph by an induction that tracks how many $3$-parts admit large pairwise list overlaps. The key invariant is the $h$-index of those overlaps: it tells us simultaneously how many $3$-parts can be contracted into super-vertices in a Hall system of distinct representatives and how tightly the total number of used colors can be controlled when we instead delete a vertex from a low-overlap $3$-part.

For a list map $L$ on a finite set $U$ and $S \subseteq U$, we write $L(S) = \bigcup_{v \in S} L(v)$.

**Lemma.** 
Fix an integer $m \ge 0$. Let $m', d' \ge 0$ be integers with $m \ge 3d' - 4$, and let $G' = G_{m',d'}$ carry a finite list assignment $L' \colon V(G') \to 2^{\mathbb{N}}$ satisfying:

- $|L'(v)| \ge m' + d'$ for every $v \in V(G')$;

- $L'(x) \cap L'(y) \cap L'(z) = \varnothing$ for every $3$-part $T = \{x, y, z\}$ of $G'$;

- $|L'(x)| + |L'(y)| + |L'(z)| \ge m + 2m' + 3d'$ for every $3$-part $T = \{x, y, z\}$ of $G'$.

For each $3$-part $T = \{x, y, z\}$, set $\mu_2(T) = \max\bigl(|L'(x) \cap L'(y)|,\, |L'(x) \cap L'(z)|,\, |L'(y) \cap L'(z)|\bigr)$, and let $h(G', L') \in \{0, \dots, d'\}$ be the largest integer $u \le d'$ such that at least $u$ of the $3$-parts satisfy $\mu_2(T) \ge u$. Then $G'$ admits a proper $L'$-coloring $\phi$ using at most
\[
  |\phi(V(G'))| \le 2m' + 3d' - h(G', L')
\]
distinct colors.

**Proof.** 
We induct on $|V(G')| = 2m' + 3d'$. If $|V(G')| = 0$, the empty coloring uses $0$ colors. Assume now that $|V(G')| > 0$, and put $u_1 = h(G', L') \in \{0, \dots, d'\}$ and $u_2 = d' - u_1$. Order the $3$-parts $T_1, \dots, T_{d'}$ so that $\mu_2(T_1) \ge \dots \ge \mu_2(T_{d'})$, and partition them into $\mathcal{U}_1 = \{T_1, \dots, T_{u_1}\}$ and $\mathcal{U}_2 = \{T_{u_1 + 1}, \dots, T_{d'}\}$. Then every $T \in \mathcal{U}_1$ has $\mu_2(T) \ge u_1$, while maximality of $u_1$ gives $\mu_2(T) \le u_1$ for every $T \in \mathcal{U}_2$. We consider three exhaustive cases.

First, suppose some $2$-part $P_i = \{u, v\}$ satisfies $L'(u) \cap L'(v) \ne \varnothing$. Pick $\gamma_0 \in L'(u) \cap L'(v)$, form $G'' = G' - P_i \cong G_{m'-1,d'}$, and set $L''(w) = L'(w) \setminus \{\gamma_0\}$ on $V(G'')$. Clearly $m \ge 3d' - 4$ and~(2) persist, and $|L''(w)| \ge (m' - 1) + d'$. Moreover, by~(2), $\gamma_0$ belongs to at most two lists in each $3$-part $T = \{x, y, z\}$, so $|L''(x)| + |L''(y)| + |L''(z)| \ge (m + 2m' + 3d') - 2 = m + 2(m' - 1) + 3d'$. Deleting $\gamma_0$ drops each pairwise intersection by at most $1$, so $h(G'', L'') \ge \max(0, u_1 - 1) \ge u_1 - 1$. By the induction hypothesis, $G''$ admits a proper $L''$-coloring $\psi$ using at most
\[
  |\psi(V(G''))| \le 2(m' - 1) + 3d' - h(G'', L'') \le 2m' + 3d' - u_1 - 1
\]
colors. Extending $\psi$ by $\phi(u) = \phi(v) = \gamma_0$ yields a proper $L'$-coloring of $G'$ using at most $2m' + 3d' - u_1$ colors.

Second, suppose no $2$-part shares a color, and some $T = \{a, b, z\} \in \mathcal{U}_2$ contains a vertex $z$ with $|L'(z)| \ge 2m' + 3d' - 1 - u_1$. Here $u_2 \ge 1$ and $d' \ge 1$. Form $G'' = G' - z \cong G_{m'+1, d'-1}$ by turning $T$ into the $2$-part $\{a, b\}$, with restricted lists $L'' = L'|_{V(G'')}$. Putting $m'' = m' + 1$ and $d'' = d' - 1$, we have $m \ge 3d' - 4 > 3d'' - 4$, $m'' + d'' = m' + d'$, and $m + 2m'' + 3d'' = m + 2m' + 3d' - 1 < m + 2m' + 3d'$, so hypotheses~(1)--(3) hold for $(G'', L'')$. Because $T \in \mathcal{U}_2$, all $u_1 \le d' - 1 = d''$ parts of $\mathcal{U}_1$ remain intact in $G''$, giving $h(G'', L'') \ge u_1$. By the induction hypothesis, $G''$ admits a proper $L''$-coloring $\psi$ with $|\psi(V(G''))| \le 2m'' + 3d'' - u_1 = 2m' + 3d' - 1 - u_1$. Every neighbor of $z$ in $G'$ lies in $V(G'') \setminus \{a, b\}$ and is adjacent to $a$ in $G''$, so $\psi(a) \notin \psi(V(G'') \setminus \{a, b\})$. Hence
\[
  \bigl|\psi(V(G'') \setminus \{a, b\})\bigr| \le |\psi(V(G''))| - 1 \le 2m' + 3d' - 2 - u_1 < |L'(z)|,
\]
so we can choose a color $\gamma_z \in L'(z) \setminus \psi(V(G'') \setminus \{a, b\})$ for $z$, extending $\psi$ to a proper $L'$-coloring $\phi$ of $G'$ with $|\phi(V(G'))| \le |\psi(V(G''))| + 1 \le 2m' + 3d' - u_1$.

Finally, suppose neither of the preceding cases holds. Then $L'(u) \cap L'(v) = \varnothing$ for every $2$-part $\{u, v\}$, and $|L'(v)| \le 2m' + 3d' - 2 - u_1$ for every vertex $v$ of every $T \in \mathcal{U}_2$. Construct an auxiliary ground set $V^*$ with list map $L^*$ as follows: for each $T_j \in \mathcal{U}_1$ ($1 \le j \le u_1$), choose distinct $a_j, b_j \in T_j$ attaining $|L'(a_j) \cap L'(b_j)| = \mu_2(T_j) \ge u_1$, contract $\{a_j, b_j\}$ into a super-vertex $w_j$ with $L^*(w_j) = L'(a_j) \cap L'(b_j)$, and keep the third vertex $z_j \in T_j \setminus \{a_j, b_j\}$ as a singleton with $L^*(z_j) = L'(z_j)$; keep all $3u_2$ vertices in $\mathcal{U}_2$ and all $2m'$ vertices in the $2$-parts as singletons with $L^*(v) = L'(v)$. Then $|V^*| = 2m' + 2u_1 + 3u_2 = 2m' + 3d' - u_1 = 2m' + 2d' + u_2$. Any injective map $f \colon V^* \to \mathbb{N}$ with $f(e) \in L^*(e)$ for all $e \in V^*$ induces a proper $L'$-coloring $\phi$ of $G'$ (assigning $f(w_j)$ to both $a_j$ and $b_j$, and $f(v)$ to each singleton $v$) using $|V^*| = 2m' + 3d' - u_1$ colors. By Hall's Marriage Theorem~\cite{Hall35}, it suffices to check $|L^*(S)| \ge |S|$ for every nonempty $S \subseteq V^*$. We test six cascading subcases, assuming in each that all earlier subcases fail for $S$:

- *$S$ contains all three vertices $\{x, y, z\*$ of some $T \in \mathcal{U}_2$.}
Then $u_2 \ge 1$ and $d' \ge 1$. Since $m \ge \max(0, 3d' - 4)$, we have $m \ge 2d' - 2$ (for $d' = 1$ this is $m \ge 0$, and for $d' \ge 2$ we have $3d' - 4 \ge 2d' - 2$). By~(2), (3), inclusion--exclusion, and $\mu_2(T) \le u_1 = d' - u_2$,
\[
  |L^*(S)| \ge |L'(x) \cup L'(y) \cup L'(z)| \ge (m + 2m' + 3d') - 3(d' - u_2) = m + 2m' + 3u_2.
\]
Using $u_2 \ge 1$ and $m \ge 2d' - 2 \ge 2d' - 2u_2$ gives $m + 3u_2 \ge 2d' + u_2$, whence $|L^*(S)| \ge 2m' + 2d' + u_2 = |V^*| \ge |S|$.

- *$S$ contains both vertices $\{u, v\*$ of some $2$-part.}
Since Subcase~1 fails, $S$ meets each of the $m' + d'$ parts in at most $2$ nodes, so $|S| \le 2(m' + d')$. Since $L'(u) \cap L'(v) = \varnothing$, hypothesis~(1) gives $|L^*(S)| \ge |L'(u)| + |L'(v)| \ge 2(m' + d') \ge |S|$.

- *$S$ contains two distinct vertices $\{a, b\*$ of some $T \in \mathcal{U}_2$.}
Here $u_2 \ge 1$, failure of Subcases~1--2 gives $|S| \le m' + 2d'$, and $|L'(a) \cap L'(b)| \le \mu_2(T) \le u_1 = d' - u_2$. If $m' \ge d' - 1$, then hypothesis~(1) and $u_2 \ge 1$ yield
\[
  |L^*(S)| \ge |L'(a)| + |L'(b)| - |L'(a) \cap L'(b)| \ge 2(m' + d') - (d' - u_2) = 2m' + d' + u_2 \ge m' + 2d' \ge |S|.
\]
If instead $m' \le d' - 2$, then $d' \ge 2$, so $m \ge 3d' - 4$. Letting $z$ be the third vertex of $T$, failure of the second case above gives $|L'(z)| \le 2m' + 3d' - 2 - u_1$; combined with~(3), this yields $|L'(a)| + |L'(b)| \ge m + 2 + u_1$, and therefore
\[
  |L^*(S)| \ge |L'(a)| + |L'(b)| - |L'(a) \cap L'(b)| \ge (m + 2 + u_1) - u_1 = m + 2 \ge 3d' - 2 \ge m' + 2d' \ge |S|.
\]

- *$S$ contains both $\{w_j, z_j\*$ of some $T_j \in \mathcal{U}_1$.}
Failure of Subcases~1--3 implies $|S| \le m' + 2u_1 + u_2 = m' + d' + u_1$. By~(2), $L^*(w_j) \cap L^*(z_j) = L'(a_j) \cap L'(b_j) \cap L'(z_j) = \varnothing$, so hypothesis~(1) gives $|L^*(S)| \ge |L^*(w_j)| + |L'(z_j)| \ge u_1 + (m' + d') \ge |S|$.

- *$S$ contains a singleton element $v \in V^*$.*
Failure of Subcases~1--4 gives $|S| \le m' + d' \le |L'(v)| \le |L^*(S)|$.

- *$S$ consists solely of super-vertices $w_j$ ($T_j \in \mathcal{U*_1$).}
Picking any $w_j \in S$, we have $|S| \le u_1 \le \mu_2(T_j) = |L^*(w_j)| \le |L^*(S)|$.

Thus Hall's condition holds in every case, completing the induction.

**Proof (Proof of Theorem~(thm:main)\textup{(i)} (upper bound) and Corollary~(cor:gap)).** 
Assume $m \ge \max(0, 3d - 4)$ and let $L$ be any $(m + d)$-list-assignment of $G_{m,d}$. Repeatedly select an uncolored $3$-part whose current lists share a color $\gamma_0$, assign $\gamma_0$ to all three vertices of that part, delete the part, and remove $\gamma_0$ from every remaining list. Suppose $d - d'$ steps occur ($0 \le d' \le d$), leaving $G' \cong G_{m,d'}$ with reduced lists $L'$. Each remaining vertex lost at most $d - d'$ colors, so $|L'(v)| \ge (m + d) - (d - d') = m + d'$; by termination, every remaining $3$-part $T = \{x, y, z\}$ satisfies $L'(x) \cap L'(y) \cap L'(z) = \varnothing$ and $|L'(x)| + |L'(y)| + |L'(z)| \ge 3(m + d') = m + 2m + 3d'$; and $m \ge 3d - 4 \ge 3d' - 4$. Applying Lemma~(lem:hindex) with $m' = m$ produces a proper $L'$-coloring of $G'$ that combines with the eliminated $3$-parts to form a proper $L$-coloring of $G_{m,d}$. Together with the clique lower bound, $\chi_\ell(G_{m,d}) = m + d$.

For Corollary~(cor:gap), whenever $d \ge 4$ and $m \ge 3d - 4 \ge 8$, Theorem~(thm:main) gives $\chi_\ell(G_{m,d}) = m + d$ and $\chi_\ell^\star(G_{m,d}) \ge \chi_\ell^\bullet(G_{m,d}) \ge m + \lceil 4d/3 \rceil = (m + d) + \lceil d/3 \rceil \ge (m + d) + 2$. Taking $(m, d) = (8, 4)$ yields the $28$-vertex graph $G_{8,4}$ with $\chi_\ell(G_{8,4}) = 12$ and $\chi_\ell^\star(G_{8,4}) \ge \chi_\ell^\bullet(G_{8,4}) \ge 14$. Along $m = 3d - 4$ ($d \ge 2$), $\chi_\ell(G_{3d-4,d}) = 4d - 4$ and $\chi_\ell^\bullet(G_{3d-4,d}) \ge 3d - 4 + \lceil 4d/3 \rceil \ge \frac{13}{3}d - 4$, so $\chi_\ell^\bullet(G_{3d-4,d})/\chi_\ell(G_{3d-4,d}) \ge (\frac{13}{3}d - 4)/(4d - 4) \to 13/12$ as $d \to \infty$.

## Verification and Acknowledgments

The language model Gemini 4 Neon did the heavy lifting on both the proof and the prose; the author claims no mastery of the subject. A computer-checked Lean proof of the main result is archived at <https://doi.org/10.5281/zenodo.24918304>.

## References

- **[Cambie24]** S.~Cambie, *Various open problems related to list packing*, in *Open problems of the 32nd Workshop on Cycles and Colourings* (A.~Onderko, ed.), preprint (2024), [arXiv:2411.10046](https://arxiv.org/abs/2411.10046).

- **[CCDK24a]** S.~Cambie, W.~Cames van Batenburg, E.~Davies, and R.~J.~Kang, *Packing list-colourings*, Random Structures Algorithms **64** (2024), no.~1, 62--93.

- **[CCDK24b]** S.~Cambie, W.~Cames van Batenburg, E.~Davies, and R.~J.~Kang, *List packing number of bounded degree graphs*, Combin.\ Probab.\ Comput.\ **33** (2024), no.~6, 807--828.

- **[CH25]** S.~Cambie and R.~H\"am\"al\"ainen, *Packing colourings in complete bipartite graphs and the inverse problem for correspondence packing*, J.\ Graph Theory **109** (2025), no.~1, 52--61.

- **[ERT80]** P.~Erd\H{o}s, A.~L.~Rubin, and H.~Taylor, *Choosability in graphs*, in *Proc.\ West Coast Conf.\ on Combinatorics, Graph Theory and Computing* (Arcata, CA, 1979), Congr.\ Numer.\ **26** (1980), 125--157.

- **[Hall35]** P.~Hall, *On representatives of subsets*, J.\ London Math.\ Soc.\ **10** (1935), 26--30.

- **[Kierstead00]** H.~A.~Kierstead, *On the choosability of complete multipartite graphs with part size three*, Discrete Math.\ **211** (2000), no.~1--3, 255--259.

- **[NRW15]** J.~A.~Noel, B.~A.~Reed, and H.~Wu, *A proof of a conjecture of Ohba*, J.\ Graph Theory **79** (2015), no.~2, 86--102.

- **[ZZ26]** J.~Zhu and X.~Zhu, *Minimum non-chromatic-choosable graphs with given chromatic number*, Canad.\ J.\ Math.\ **78** (2026), 1473--1504.
