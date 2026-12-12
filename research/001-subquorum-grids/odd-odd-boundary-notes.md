# Double-odd rectangles: boundary checkpoints

**Status: SORRY for the full double-odd target.** The line and sliding-window bounds below were checked independently; the required joint boundary/core estimate has not been proved. Keep this note separate from the verified even-side cases.

Use the same degree-three endpoint normalization and write $d(R)=|T\cap R|-|B\cap R|$ for a set of grid sites. Let $b(s)=s-2\lfloor s/3\rfloor$. For $m,n$ both odd the exact target is
$$d(V)\le\max\{b(m),b(n)\}.$$

## A line bound, and where a separate boundary argument fails

Every three consecutive cells in any row or column have difference at most one. A violation needs at least two singleton sites with no blank. Unless the pattern is $TPT$, an interior singleton of the triple has two occupied neighbors. In $TPT$ the middle $P$ would have to match perpendicular to the line. The sites beside that partner in the direction of the line are necessarily blank (or outside), since each outer $T$ in the triple has already used its only occupied neighbor. This gives the partner degree at most two and contradicts normalization. A line segment of length $s$ consequently has difference at most $b(s)$.

One may remove both a real boundary row and a real boundary column and leave an even tiled core, whose difference is nonpositive by the local signal argument: a directed signal cannot enter a removed real boundary, and a turn cannot consume its first row of a missing tile pair. Bounding the outer L separately by line segments gives at best the immediate bound
$$d(V)\le\min\{b(n)+b(m-1),\,b(m)+b(n-1)\}.$$

An L-only replacement of this bound by $\max\{b(m),b(n)\}$ is false. In a $7\times7$ grid, use only singletons at columns 1, 2, 4, 5, 7 in the first row and rows 3, 4, 6, 7 in the first column. Every occupied site has at most one occupied neighbor. The top-and-left L has 9 singleton sites and 4 blanks, difference 5, while $b(7)=3$. The core is blank, so this is not a counterexample to the conjecture. It isolates why an estimate on the border alone cannot finish this route.

**SORRY:** prove that the excess of the two boundary arms beyond the larger one-dimensional allowance is paid by otherwise unused interior deficits, or find a different global inequality.

## Sliding square cancellation

In the normalized exact model, the sum of the differences over **all** unit $2\times2$ windows is nonpositive. This is a different assertion from a fixed tiling.

A positive window has two diagonal singleton sites, a matched endpoint and a blank. Rotate so the endpoint is at the origin and the singleton sites are north and east. Its mate is west or south; take it to be west by symmetry. Then the south neighbor is vacant. The cell north of the west mate is blank because it is adjacent to the north singleton. Degree three at the west mate implies its south neighbor is real and occupied, so the adjacent southern window exists. That southern window, sharing the east-pointing $P$–$T$ edge with the positive one, has one $P$, one $T$, and two blanks: the south-east site is blank because the east singleton already sees $P$. It has difference $-1$. It has exactly one $P$–$T$ edge and hence has only one possible positive preimage, namely the window across that edge. Thus positive windows inject into negative windows.

Equivalently, if $I$, $E$, and $C$ denote the sums of $d$ over interior, noncorner boundary, and corner sites, respectively, then $4I+2E+C\le0$. Equivalently $4d(V)\le2E+3C$. These boundary terms do not on their own reach the exact double-odd target.

## Open two-row strip accounting

For any two consecutive rows, retaining the degrees and matching of the original graph, their difference is at most two. This includes strips that are not closed under the matching.

In the two-row strip classify its columns by their unordered labels. Columns TT and TP contribute +2 and +1 respectively, PB and BB contribute −1 and −2, and all others contribute zero. A TP column whose endpoint is matched horizontally sends its unit to the partner column: the singleton forces the other site in that column to be blank, so it is PB. Such requests are distinct because a PB column has only one endpoint. If the TP endpoint is matched out of the strip, it already sees its singleton and its mate. Of its two horizontal directions exactly one is vacant, counting missing positions as vacant. In that direction the singleton's next site is blank too, so charge one to the adjacent BB column or to the missing boundary column. Charge a TT column one in each horizontal direction; all real recipient columns are BB. Thus each BB can receive at most one unit per side, each PB at most one, and each missing end column at most one. After the real deficits pay the real charges, the strip difference is at most two. In particular a positive difference forces at least one request into a missing end column, which localizes the possible leakage.

Do not infer that equality forces individual row differences 1 and 1. In the following feasible normalized configuration (dots are blank, and each downward arrow is matched to the upward arrow immediately below), rows 3 and 4 have respective differences 2 and 0:

    ........T..
    ........vT.
    T.T.TT.T^.T
    T.vT..T.T.T
    .T^........
    ..T........

All singleton and matched-endpoint degrees in this witness were checked directly. It does not refute the global conjecture. The remaining step is to control the boundary leakage jointly across strips and axes.

## A topological route and its current obligation

Write $R_i=d(\mathrm{row}\ i)$ and $C_j=d(\mathrm{column}\ j)$. The candidate strengthening is
$$
2d(V)\le R_1+R_m\quad\text{or}\quad 2d(V)\le C_1+C_n.
$$
It suffices for the odd-by-odd target by the line bound. The [small exact checks](../../experiments/001-subquorum-grids/README.md#small-checks-of-a-double-odd-auxiliary-hypothesis) found no violation on three finite grids; the larger optimizer searches were inconclusive for this purpose.

There is also a simple component identity that can guide a proof. In a connected component $W$ of $G[P]$, count vacant compass neighbors outside the real rectangle as well. If the vertical and horizontal sums of (adjacent $T$ sites minus adjacent vacant sites), over $p\in W$, are $\Delta_H$ and $\Delta_V$, then
$$
\Delta_H+\Delta_V= 2|W|-2|E(G[W])|.
$$
Each endpoint has exactly one vacant direction; its three occupied directions contain its $P$ neighbors and the remaining $T$ sites. Thus a component with a full square (and hence a cycle) cannot have both sums positive. This alone does not supply usable ports or prove a non-crossing global routing.

**SORRY:** for components with full squares, show how to route the surviving side requests through each component with enough left-to-right or top-to-bottom connections, and account for any endpoints on the actual outer boundary. The combined component identity alone is insufficient.
