# Rooted substitution and prescribed rainbow avoidance

[Chinese paper](PAPER.md) · [Formal statements](verification/statements.txt) · [Proof index](CLAIMS.md) · [Verification](VERIFICATION.md) · [Prior work](PRIORITY.md)

For a fixed simple graph $H$ and $k\ge1$, let $g(H,k)$ be the least nonnegative integer $N$ such that for **every** $n\ge N$ and **every** ordered vector of $k$ nonnegative integers summing to $\binom n2$, some edge colouring of $K_n$ realizes the vector exactly and avoids a rainbow $H$. Set the threshold to infinity if there is no such $N$. Extra edges are allowed in a copy and distinct colours are required globally, including across components. See [Wu and Yan, Definition 1.3 and Question 1.5](https://arxiv.org/pdf/2309.05606v1#page=2).

## A bridge operation

An arm of length $r$ is a loose chain of $r$ triangles rooted at its first endpoint. Triangle $i$ has vertices $2i,2i+1,2i+2$ for $0\le i<r$. An attachment identifies just the root.

![A path of three vertices with two arms of length two at each end and two single triangles in the middle](bridges.svg)

Take a path on $q\ge2$ vertices. At each end attach two arms of length $r$ and two of length $t$, with $r\ge2$ and $0\le t\le r$. Every internal vertex gets just two private triangles. Call this graph $B(q,r,t)$. The [exact order](Rainbow/Ports100.lean#L50) for every fixed choice of the parameters is

$$
g(B(q,r,t),k)=
\begin{cases}
\Theta(k^{1+1/(2r+1)}) & q=2,\\
\Theta(k^{1+1/(2r+2)}) & q\ge3 .
\end{cases}
$$

Thus the decorated subdivision of the single bridge sends $\alpha$ to $2-1/\alpha$. In the picture $q=3,r=2,t=0$. This is a 23-vertex example of the **previously known** exponent $7/6$. For every $q\ge3$, the [old last layer induces no edges](Rainbow/Strict100.lean#L109). The new obstruction retains the connecting path. Its highest-numbered internal image would otherwise repeat a row colour.

Each end can equivalently be constructed from two copies of one chain with $r+t$ triangles, rooting it at joint $2r$. Fix the unrooted input, then move the root through its second half. Different positions give strictly separated orders, even when both ends are far away. No fixed alphabet of position tags suffices for this operation. See [the coordinate map](Rainbow/Ports100.lean#L110) and [the separation theorem](Rainbow/Separation100.lean#L56).

## A class closed under disjoint union

Let the base be a forest. All arm lengths are at most $r\ge2$. Choose a union $D$ of components. Outside $D$ every arm is shorter than $r$. At least one vertex in $D$ has two arms of length $r$. Every vertex in $D$ has two positive arms and, unless it has two arms of length $r$, at least two base neighbours in $D$.

The [denominator](Rainbow/Frame100.lean#L105) is $2r+1$ for at most one base edge in $D$, and $2r+2$ otherwise. To combine disjoint pieces retain the larger depth. At equal depths add the counts of active edges, truncating at two. [Gluing](Rainbow/Compose100.lean#L80) has additional incidence hypotheses. The [exclusion of 13/11](Rainbow/Exponent100.lean#L47) only holds under the stated forest certificate.

## Simultaneously sharp root counts

A vertex supplies an arm when it can produce a rainbow arm avoiding any prescribed sets of at most $L$ vertices and $L$ colours, provided the root itself is allowed. Fix $r\ge2$ and $L\ge1$. For each sufficiently large $k$ one can choose $n$ of order $k^{1+1/(2r+1)}$ such that the worst-quota minimum number of roots supplying length $r-j$ is of order $k^{(r+1+j)/(2r+1)}$ for $0\le j<r$. A single hard vector forces all lower bounds together. For every vector one realization meets all upper bounds together, even uniformly in the positive prohibition budget. The [integer inequalities and quantifiers](Rainbow/Sharp100.lean#L35) specify the chosen orders. No assertion is made for arbitrary $n$.

To explore a small decorated forest, run **python classify.py example.json**. Edit [the sample](example.json) to specify a list of arm lengths for each vertex and a list of base edges, indexed from zero. A null certificate is inconclusive. This experimental reader is outside the formal proof.

Use Lean 4.19.0 and the pinned packages. Run **python verify.py --packages /path/to/packages** and **python examples.py**. The former rebuilds the project from scratch, checks the transitive axioms and replays every project declaration. The latter only performs structural regressions.

QingCaiA, 13 December 2026. OpenAI Codex contributed to research, proofs, formalization, verification and writing. [MIT for code, CC BY 4.0 for exposition](NOTICE.md). No independent peer review or claim of worldwide priority. General rational exponents and a complete classification of degeneracy-two graphs remain open here.

## Proof guide for readers

The following argument isolates the new steps. All previously used lemmas, including the combinatorial counting estimates, are included in the compiled library. The closest antecedents are the [chain ranks](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a), [deletion estimates](https://github.com/QingCaiA/rainbow-chain-powers/tree/d378cb33c6f7399b12588b2a2a6b40470295a789), [uniform arm attachments](https://github.com/QingCaiA/rainbow-quota-spectrum/tree/084253e8b56743a79bafb16fb6e4661e3f1553e7) and [triangle spiders](https://github.com/QingCaiA/rainbow-triangle-spiders/tree/678653d24612ed3ae6846d688324ea251b1e14f8).

### Why the bridges count

Call a vertex a hub if its incident triangles have no common edge at that vertex. Vertices in no triangles are excluded. Start with the set $S_0$ of hubs. Given $S_i$, mark a hub if two of its neighbours in $S_i$ are joined to it by edges belonging to triangles. Put $u$ in $S_{i+1}$ if a set of hubs containing $u$ exists in which every unmarked member has at least two neighbours in the set. This last condition may use ordinary edges.

Suppose $r\ge1$ and the induced graph on $S_{r-1}$ has two distinct edges. We show that the threshold is at most $(16r+19)k^{1+1/(2r+2)}$. Write $x=k^{1/(2r+2)}$ and $w_i=\lceil x^i\rceil$. The [payment construction](Rainbow/Square96.lean) for $n\ge(16r+18)kx$ realizes each vector on an ordered inner set of size $w_{2r+1}$ and a sequence of outer vertices. The first $w_{r+2}$ inner vertices form a monochromatic block. Each subsequent inner vertex uses one colour to all its predecessors. Each outer vertex pays one colour on an inner prefix of some width $w_i$ and one colour on its other predecessors. The prefixes shrink weakly. The cost of the monochromatic block is affordable in a single colour because $w_{r+2}^2\le4kx^2$. The ratios $w_{i+1}\le \lceil x\rceil w_i$ allow the payments to end with unit costs.

Every rainbow triangle through an outer vertex uses its prefix colour on an incident edge, by nesting. Hubs therefore map inside. An inner edge of a rainbow triangle must be separated by a prefix. In a hypothetical rainbow embedding, assume the images of $S_i$ are in the first $w_{b+1}$ positions, where $b=2r-i$ and $i+1<r$. In a set witnessing membership in $S_{i+1}$, take the last image. It must be marked, or two earlier neighbours would receive the same colour from it. If its index were at least $w_b$ (indices start at zero), neither of the two marking neighbours could come later. Indeed a later one would lie in the same gap between cuts. But two earlier ones again repeat a colour. Hence the entire witnessing set fits before $w_b$. At index $r-1$ we reach the monochromatic block and obtain a contradiction. See [ripple](Rainbow/Convex100.lean#L84).

At a vertex with two full arms the two first joints certify the successive marking tests, working from the ends inward. Thus the entire set $D$ qualifies at level $r-1$, since the remaining vertices of $D$ have two neighbours in $D$. This proves the even-denominator upper bound. Its lower bound for any forest bearing arms of length at most $r$ is [inherited](Rainbow/Laws96.lean). For at most one edge in $D$, the single vertex bearing two full arms supplies the known odd-denominator upper bound.

### How to supply every depth

Fix $r,L,R$ and use an integer $x$, with $K=x^{4r+2}$ within fixed factors of $k$. Set
$$
n=x^{4r+4},\quad A=x^{4r+6},\quad b_i=x^{2r+2+2i}\quad(0\le i\le r).
$$
In particular $b_r=K$, $n b_i=K b_{i+1}$ and $A=b_0b_1$. Give each of $r+1$ palettes a sufficiently large constant times $K$ labels, each of quota $b_i$ in palette $i$, and balance the remaining edges over unused labels. The [integer allocation](Rainbow/Quota92.lean) caps every colour at $A$ edges. Fix $j<r$. Deleting at most $R b_j$ vertices loses at most $2R b_j n$ oriented edges in any palette. This is affordable in **every** palette $i+1$ with $j\le i<r$, since the loss is at most $2R K b_{i+1}$.

If no remaining vertex supplies length $r-j$, assign to each vertex the number of successive length tests it passes before the first failure, starting at one and allowing $L+6r-6\ell$ prohibitions of each kind at length $\ell$. Each rank is less than $r-j$. The first failed test gives lists forbidding any clean one- or two-triangle step to a weakly higher rank, since the rest of the arm could be completed there.

For each retained palette use the [large-row count](Rainbow/Count92.lean) to obtain many vertices of high degree in that palette. With $h=L+6r$ and $W=1000(h+1)^2$, one can take at least $2Wb_i$ such vertices of the same positive rank. For $i<i'$ the [pair lemma](Rainbow/Bridge92.lean) forces distinct ranks, using $A\le b_i b_{i+1}$ and $b_{i+1}\le b_{i'}$. It produces a connection avoiding the relevant lists at at least one endpoint if the ranks agree. We have $r-j$ distinct positive integers below $r-j$, an impossibility. Deleting all original suppliers now proves that there were more than $R b_j$ of them. The palette allocation never depended on $j$.

To see sharpness, take $H=2r+1$, $K\le k\le BK$ and $D=(4H+5)B$. Put $z=\lfloor x^2/D\rfloor$ and $M=B(2D)^H$. For sufficiently large $x$, $z\ge M$, $k\le Mz^H$ and $(4H+5)kz\le n$. The [empty-block construction](Rainbow/Capacity100.lean) takes $w_0=1$ and $w_i=\min(k,Mz^{i-1})$ for positive indices, with inner size $w_H$. A supplier is inner because it may forbid its own prefix colour if outer. Forbid its own inner row colour instead. The first step to another joint must increase the inner index, thereby consuming the next joint's row colour. The same argument repeats, and each step crosses an allowed cut. A supplier of length $r-j$ must consequently lie in the first $w_{r+j+2}\le M b_j$ positions. This works for all depths in the very same realization.

### Finishing the odd-denominator lower bound

Place $D$ injectively among the length-$r$ suppliers, reserving its possible single edge. There are more than any required constant times $\sqrt A$ suppliers of length $r-1$. On this latter set repeatedly remove vertices with colour-degree at most $2h'$ for a sufficiently large constant $h'$. A round removes at most $5h'\sqrt A$ vertices. Indeed, on the removed vertices a colour meeting $s$ of them has oriented mass at most $\min(s^2,2A)\le3s\sqrt A/2$, and the sum of the incidences is at most $2h'$ times the number removed. Thus sufficiently many layers remain. Place the rest of the forest in reverse leaf-removal order, retreating one layer per vertex. Reserve previously placed vertices and all colours between them. No edge from the remaining components ends at a prescribed vertex of $D$. Finally use the appropriate supply length at each parent and forbid everything already used except the current root. The resulting copy is globally rainbow. This gives a single obstructed order and hence a lower bound on the least universal start.
