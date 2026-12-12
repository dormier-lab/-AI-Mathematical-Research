# Exact representative-pair model in degree four

**Status: AI-REVIEWED.** The proof was independently checked by a separate AI reviewer. No human or Lean verification is claimed. This is a refinement of Lemma 2.4 in the [reference paper](https://arxiv.org/html/2609.25128v4#S2). We did not locate the same formulation in the checked sources; no priority is claimed.

**Proposition.** If \(\Delta(G)\le4\), then \(\psi_{sq}(G)\) is the maximum of \(|T|+|M|\) over matchings \(M\), disjoint \(T\cap V(M)=\varnothing\), and occupied set \(S=T\cup V(M)\), subject to \(d_S(t)\le1\) for \(t\in T\), and \(d_S(p)\le3\) for \(p\in V(M)\).

**Proof.** In an optimum coloring, each color induces a connected subgraph: splitting disconnected components would preserve every local inequality and increase the color count. Keep singleton classes and one edge per other color. In the original support write \(a,b\) for same-color and different-color neighbor counts. The inequalities \(b\le a+1\) and \(a+b\le4\) imply \(b\le2\). On the retained support each selected edge endpoint keeps exactly one same-color neighbor and at most two different-color neighbors. Every singleton still has at most one neighbor. This yields a feasible pair preserving the color count. Conversely, use one color for each matched edge and a private color for each \(t\in T\). The endpoint inequalities imply \(b\le2\) at each endpoint and \(b\le1\) at each singleton, giving the local quorum rule. This proves equality.

In fact the forward argument only uses maximum degree at most four on the original colored support; for a nonoptimal coloring split classes, or choose one edge of any nonsingleton class that has one and retain a vertex of a class with no edge, which then still has at most one colored neighbor.

**Interpretation.** On a rectangular grid, counterexample search needs only singleton and edge classes. A feasible witness exceeding \(F\) immediately refutes the original conjecture. This does not establish \(\psi_{sq}\le F\) or \(\Omega=\psi_{sq}\).

## Binary formulation

Set \(t_v\in\{0,1\}\) for each singleton and \(e_{uv}\in\{0,1\}\) for each matching edge. Write \(p_v=\sum_{uv\in E}e_{uv}\), \(o_v=t_v+p_v\), and \(D_v=d_G(v)\). Maximize \(\sum_v t_v+\sum_{uv\in E} e_{uv}\), subject to \(o_v\le1\) and
\[
\sum_{u\sim v}o_u+(D_v-1)t_v\le D_v,\qquad
\sum_{u\sim v}o_u+p_v\le4
\quad(v\in V).
\]
The first inequality is automatic if \(t_v=0\) and gives the singleton bound otherwise. The second is automatic if \(p_v=0\) since \(D_v\le4\), and enforces the endpoint bound if \(p_v=1\). These equivalences are exact for the integer feasible set.
