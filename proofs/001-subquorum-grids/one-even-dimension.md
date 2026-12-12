# Rectangles with one even dimension: boundary extension

**Status: AI-REVIEWED.** The boundary argument was independently checked. This covers one odd side and one even side for the original coloring number; it does not prove a bound for unrestricted $\Omega$ or for two odd dimensions. No human or Lean verification is claimed.

Let $m\ge3$ be odd and $n\ge2$ be even. In the exact representative model, normalize each matched endpoint to have occupied degree three by the objective-preserving operation in the [even-by-even proof](even-even-signal-routing.md#1-statement-and-normalization). Use its notation $T,P,B$ and retain these labels, degrees and matching in the original rectangle throughout. Define $B_0(n)=n-2\lfloor n/3\rfloor$ to distinguish this scalar from the set $B$ of blank sites.

**The even core contributes nonpositively.** Tile the first $m-1$ rows by $2\times2$ squares. Run the [same positive-tile routing and accounting](even-even-signal-routing.md#2-tiles-positive-units-and-signals), counting only tiles in this core. This does not require the restriction of the matching to the core to be a feasible representative pair. Only the following two facts are needed to prevent the routing from leaving the core.

1. An outgoing signal requires an unoccupied receiving-side companion. A signal into the last row would have its recipient in $P$ on the actual outer boundary and would have its companion in that same row (the core uses pairs of columns). The companion is a real neighbor, but an occupied-degree-three boundary endpoint has all its real neighbors occupied. This rules out such a signal, whether starting, straight, or after a turn. In the turn-successor rule the forced vacancy of the companion follows locally in the original rectangle before the successor is classified.
2. Before a turn is resolved, its matching edge $zr$ might appear to put $r$ in the omitted row. In the local frame of the even proof, $l$ would then also be in the omitted row. By the same local constraints, $l$ is in $P$ and sees the already matched $y,r$ and the vacant $h$. Its only possible mate is $s$, which would lie beyond the actual outer boundary. This eliminates the case. Otherwise the two lower tiles used by a turn are wholly in the core; if $r$ is in the first of a pair of rows, the second is in the core as well.

At other boundaries the original rectangular argument still applies. Thus the same injectivity and joint capacity checks give $\sum_{\mathrm{core}}(\mathbf1_T-\mathbf1_B)\le0$.

**The true boundary row contributes at most $B_0(n)$.** Every consecutive three sites of that row have difference at most one. A violation would need at least two singletons and no blank. Three singletons or two adjacent singletons in the occupied triple would give the middle singleton two occupied neighbors. The only other arrangement is $TPT$. The middle boundary $P$ cannot match to either singleton and must match inward. Both sites beside its inward mate are blank, since each is adjacent to one of the boundary singletons, which already has its sole occupied neighbor in the boundary row. Therefore the inward mate has occupied degree at most two, a contradiction. Partition the row into disjoint triples and up to two remaining sites; a remaining site contributes at most one. The total is at most $\lfloor n/3\rfloor+(n\bmod 3)=B_0(n)$.

Combine the two bounds:
$$
2(|T|+|M|)-mn=|T|-|B|\le B_0(n).
$$
For $m$ odd and $n$ even, the [published formula](https://arxiv.org/html/2609.25128v4#S7) gives $2 F(m,n)=mn+B_0(n)$. The known dissociation construction attains $F$, so $\psi_{sq}=\beta_2=F$ in this parity case. Transposing handles $m$ even and $n$ odd.

**Open obligation.** With both dimensions odd beyond the checked strip range, removing a row and a column leaves two interacting border arms. Separate triple estimates do not give their required joint bound.
