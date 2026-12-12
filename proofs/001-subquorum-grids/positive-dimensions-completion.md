# Positive dimensions: path boundary supplement

**Status: mathematical proof; Lean verification pending.** This closes the additional one-dimensional cases in the fixed Lean4Human statement. It does not assert that a Lean declaration has compiled.

For $m=1$ the grid is the path $P_n$. Partition its vertices into consecutive triples and a final remainder of length $r\in\{0,1,2\}$. A dissociation set cannot contain all three vertices of a triple, since the middle would have degree two. Thus its size is at most $2\lfloor n/3\rfloor+r=\lceil 2n/3\rceil$. Selecting the first two positions in each triple and all the remaining positions attains the bound: selected runs have length at most two.

For any sub-quorum coloring of the path, choose one representative per used color. If a color contains a monochromatic edge, choose one endpoint of such an edge; the other endpoint is then omitted, and the chosen vertex has at most one remaining path neighbor among the representatives. For any color without a monochromatic edge, choose any vertex of that color. Its same-color closed-neighborhood count is exactly one, so weak majority implies that its colored open-neighborhood degree was at most one. Taking representatives can only lower this degree. Thus every representative has induced degree at most one, so the number of colors is at most the dissociation number. Conversely, assign a distinct color to every vertex of a dissociation set; every colored closed neighborhood has size at most two. Therefore both quantities equal $\lceil 2n/3\rceil$.

The target's displayed maximum specializes to $\max\{\lceil 2n/3\rceil,\lceil n/2\rceil\}=\lceil 2n/3\rceil$. This includes $n=1$. Swapping coordinates proves the case $n=1$ without changing any graph property.
