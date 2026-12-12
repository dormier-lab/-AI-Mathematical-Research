# Boundary alternative without uniqueness of the matching

**Status: UNVERIFIED backup conjecture.** Claude, as reported by the project owner on 2026-12-12, observed that (1) also held on the small grids tested after uniqueness of the perfect matching was removed. The report did not specify the size range, search method, or certificate. This observation is not used in the main proof or any Lean declaration.

For an odd-by-odd rectangle with both dimensions at least three, let $O=T\sqcup P$ be the occupied sites of a normalized support, with each singleton in $T$ of occupied degree at most one, each vertex in $P$ of occupied degree three, and a perfect matching of the graph induced by $P$ (not necessarily unique). Let $D=|T|-|V\setminus O|$; write $R_i,C_j$ for the sums of this same signed site weight along rows and columns. The proposed strengthening is
$$
2D\le R_1+R_m\quad\text{or}\quad 2D\le C_1+C_n.
$$
This is (1) of the [odd-by-odd manuscript](../../proofs/001-subquorum-grids/odd-odd-component-port-proof.md) with one hypothesis removed. It does **not** assert that the existing proof's intermediate component or ladder quotas remain true without uniqueness.

Keep matching uniqueness in the main formalization. Explore this variant only if it yields a materially simpler rigorous argument without delaying the primary route; if it fails, preserve the smallest validated counterexample and the precise failing statement.
