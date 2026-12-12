# Boundary transfers and exact quotient semantics

**Status: AI-REVIEWED elementary reductions; no new numerical bound.**

1. A feasible pattern on an $m\times n$ **finite rectangle** can be translated to tile the plane. A witness inside a block remains at the same Manhattan distance in the plane; no witness across a join is needed. The periodic pattern has density $|D|/(mn)$. In particular any feasible finite rectangle strictly below $2/23$ refutes the proposed value.
2. A feasible infinite pattern of periods $p,q$ gives a finite square solution by selecting every site within three lattice steps of its boundary, plus the restriction of the periodic pattern. Every unselected interior vertex has its exact witness inside the square. For fixed periods, the density changes by $O_{p,q}(1/n)$.
3. Therefore $\delta_3$ is the infimum of densities of doubly periodic feasible patterns: the first direction also applies to every finite square, and the second applies to every period. It is enough to consider square periods, since any rectangular periods lift to a common multiple.
4. For a finite additive quotient $Q$ of $\mathbb Z^2$ with projection $\pi$, a quotient set $S$ lifts to a valid lattice pattern if and only if $S+\pi(K_3)=Q$. This also applies to small periods where quotient images of distinct offsets can coincide. A residue class covered by a nonzero offset has a real lattice witness at distance three: add the chosen displacement before lifting the center. The preimage of $S$ has density $|S|/|Q|$. Do not substitute abstract shortest-path distance in the quotient for these offsets.

Proposition 2.2 and Remark 5.1 of the [reference](https://arxiv.org/html/2607.29648v2) use the rectangle replication idea. The quotient formulation packages the same transfer for computational use.
