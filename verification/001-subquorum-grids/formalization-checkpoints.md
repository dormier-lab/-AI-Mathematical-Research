# Candidate proof: smaller verification modules

**Status: NOT FORMALIZED.** These are verification targets, not Lean declarations or a computational dependency of the analytic proof.

## An algebraic check of the signed ladder identity

In the [double-odd candidate](../../proofs/001-subquorum-grids/odd-odd-component-port-proof.md), retain the notation $x_p$ for the horizontal vacancy sign, $d_v(p)$ for vertical $P$ degree, and $E_v$ for vertical edges of $G[P]$ in the component. The signed quantity has the alternative derivation
$$
\sum_p x_p(2-d_v(p))=
2\sum_{pq\in M}(x_p+x_q)-\sum_{pq\in E_v}(x_p+x_q).
$$
A $P$ edge not in a full square contributes zero to either sum: for a vertical edge the vacancy signs are opposite, and for a horizontal edge both are zero. The remaining terms are inside disjoint ladders. There the coefficient of $x_p$ is twice the indicator of being matched inside the ladder minus its internal vertical $P$ degree. A noncorner with $x_p\ne0$ is in the interior of a vertical ladder and has coefficient zero. A corner has internal vertical degree one, so its coefficient is $1-2\epsilon_p=(-1)^{\epsilon_p}$, where $\epsilon_p$ is the indicator of an external mate. This gives the signed corner identity without classifying the paths between ladders.

## A finite crosscut lemma for this embedding

This is a route to avoid a topological library dependency. Scale the polygonal paths by two, refine into unit grid-edge walks, and assume each meets the exterior boundary only at its endpoints. Color each open unit face by the parity of the number of horizontal edges of the left-to-right walk crossed by the upward ray from its center, with multiplicity. For vertically neighboring faces the parity differs exactly by the walk multiplicity on the shared horizontal edge. For horizontally neighboring faces, sum the incidences of the walk modulo two on the separator column, from the top to the upper endpoint of their shared vertical edge. The separator contains no walk endpoint; interior vertical edges cancel. This shows the same rule for their shared vertical edge. Top-row faces are color zero; bottom-row faces are color one, since each of their vertical lines separates the left and right endpoints. A disjoint top-to-bottom walk cannot change the face color around it: all faces incident to a vertex it visits have the same color (no incident shared edge carries the first walk), and adjacent vertices share an incident face. Contradiction.

Suggested order for machine verification: (1) exact representation and endpoint normalization; (2) ladder inventory and corner quota; (3) the finite crosscut; (4) parametric composition and exact comparison of the Lean statement with Conjecture 7.2. Report compilation and axiom checks per declaration. Stop short of the `FORMALIZED` label for the whole conjecture until every dependency and the statement are checked.
