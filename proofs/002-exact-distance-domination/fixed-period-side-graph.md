# Arbitrary side depths reduce to a finite shortest-path problem at fixed period

**Status: UNVERIFIED by independent review.** This does not bound the period, solve the resulting large computational problem, or decide coefficient 20.

Fix a tangential period $p\in46\mathbb N$, and either orientation $(a,b)=(1,7)$ or $(7,1)$ for the bulk selections $ad+bj-t\bmod46\in\{0,7,14,21\}$. In the half-plane $d\ge0$, let $U_{p,a}$ be the infimum of $23K-2wp$ over choices of a width $w$, a periodic selection of $K$ centers in its first $w$ rows per tangential period, and a phase of this bulk retained at depths at least $w$, subject to exact-distance-three coverage.

**Proposition.** The infimum is a minimum, attained at width $w\le 2^{6p}+5$. It is a finite shortest-path value in a directed graph with $2^{6p}$ vertices, at most $2^{7p}$ edges, and no negative directed cycle. In particular a better side of this period exists exactly when the shortest-path value is below $5p$.

## Graph

A vertex is an ordered list of six consecutive binary row masks on $\mathbb Z/p\mathbb Z$. Appending a seventh mask and deleting the oldest is allowed exactly when every site in the fourth of the seven rows has a selected witness. To check a witness use any of the twelve actual integer offsets of Manhattan norm three or the zero offset, taking its tangential coordinate modulo $p$ only afterwards. The edge weight is $23$ times the size of the appended row mask minus $2p$.

Attach a super-source by one arc to each six-row state that, with all negative-depth rows empty, covers targets at depths $0,1,2$. Assign this arc the total weight of the six initial rows. Let the terminal states consist of the six-row windows that occur in the specified bulk orientation, at any phase. Once a terminal state is reached, append that same bulk forever. Every target whose verification has not yet occurred then has its entire possible witness window among the retained last six masks and the bulk continuation, so all are covered. Conversely a side replacement of width at least six gives a source-to-terminal walk by keeping six additional bulk rows. Adding any full bulk row costs zero, because $b$ is a unit modulo 46 and each such row has $4p/46=2p/23$ selected sites. Widths below six are also covered by padding with bulk. Thus the set of total costs of source-to-terminal walks, up to equivalent zero-cost padding, is exactly the set of admissible side-surplus costs.

## No negative cycles

Take any directed cycle in the six-row graph and repeat it indefinitely in the normal direction, with tangential period $p$. Shift consistency of consecutive six-mask windows gives a doubly periodic vertex set (including for cycles shorter than six). Every row is checked when it is the fourth row of the transition's seven-row window; repeating the masks therefore gives valid full-plane exact-distance-three coverage. All checks use true displacement offsets, not quotient-graph distances. If the cycle had negative total cost, its selection density would be less than $2/23$, contradicting the [periodic density lower bound](exact-density-independent-rederivation.md). Therefore cycles can be removed from any source-to-terminal walk without increasing its cost. Depth is six plus the number of six-row transitions, and a simple path uses at most $2^{6p}-1$ such transitions. This proves the claimed finite bound and attainability. The threshold $5p$ is the surplus corresponding to ten extra sites per 46 columns.

The width bound is enormous, and the proof is not a computational recommendation. In particular it does not reduce the conjecture to a fixed finite set of periods.
