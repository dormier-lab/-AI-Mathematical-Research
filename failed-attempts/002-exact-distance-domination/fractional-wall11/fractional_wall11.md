# A width-eleven obstruction to fractional interior completion

**Status: AI-REVIEWED, not formally verified.** Exact certificates for one fixed front, not a
counterexample to the boundary-coefficient conjecture and not a lower bound
for arbitrary width-eleven fronts. No finite square is assumed periodic.

## Scope and witnesses

Consider the half-plane with depth $x\ge0$ and tangent $y\in\mathbb Z$.
A center covers itself and sites at Manhattan distance **exactly** three;
write $T$ for these thirteen offsets. Fix the tail at all $x\ge11$ by
$7x+y\bmod46\in S=\{0,7,14,21\}$. In the first six layers prescribe the
following 33 centers per 46 columns and **no others** there. Numbers in this
table are tangent residues modulo 46.

| depth | fixed front |
| --- | --- |
| 0 | 0,7,14,21,22,23,32,39 |
| 1 | 0,7,14,25,30,32,39 |
| 2 | 0,7,14,32,39 |
| 3 | 0,7,14,25,32,39 |
| 4 | 18,25,32,39 |
| 5 | 18,25,32 |

Only depths 6 through 10 are free. The fractional problem allows weights
in $[0,1]$ there and requires total weight at least one in each translated
$T$. The integer problem uses weights in $\{0,1\}$. For **every** positive
integer $m$, the optimum total cost in layers $0,\ldots,10$ at tangent period
$46m$ is
$$
K_{\rm LP}=\frac{377}{7}m,\qquad K_{\rm IP}=54m.
$$
Since $4\cdot11+10=54$, making the first six layers integral while using
only the ordinary coverage LP on the other five cannot prove the desired
threshold, even if the LP dual is chosen *after* fixing the front.
Conversely this particular front admits no integer saving.

Use these 17 unit-weight centers in both completions. To obtain the integer
completion add the four in column three; to obtain the fractional completion
add the entries in column four with the indicated **numerators over 7**.

| depth | common | integer patch | fractional patch (residue:numerator) |
| --- | --- | --- | --- |
| 6 | 4,18,25 | | 10:1, 11:3 |
| 7 | 4,18,43 | 10,11 | 10:4, 11:6, 12:1 |
| 8 | 4,36,43 | 10,11 | 10:1, 11:5 |
| 9 | 4,29,36,43 | | 11:3, 12:1, 13:1 |
| 10 | 22,29,36,43 | | |

For $x\ge14$ the tail suffices because $S+\{7u+v:(u,v)\in T\}$
covers all residues modulo 46. For $0\le x\le13$ the fixed sites and 17
common centers leave exactly 35 holes modulo 46. The checker enumerates
these sites and verifies both patches. In particular
$33+17+27/7=377/7$ and $33+17+4=54$ are attained. The common centers are
**not** imposed in either lower bound.

## Fractional lower bound

For a target $t$ not covered by the fixed front or tail let
$N(t)=(t+T)\cap([6,10]\times\mathbb Z)$ be its free candidates.
The following list gives each target as a pair of integers followed by a
weight numerator at denominator 14. From now on tangent coordinates are
**unrolled integers**, not residues.

~~~text
(3,18,14) (4,10,10) (4,11,3) (4,24,14) (4,43,14) (4,49,14) (4,50,14)
(5,10,2) (5,12,3) (5,19,1) (5,36,14) (6,11,2) (7,10,4) (7,11,1)
(7,12,8) (7,14,5) (8,10,2) (8,14,1) (8,20,13) (8,27,14) (8,46,14)
(9,13,1) (9,20,14) (9,39,14) (10,12,2) (11,11,10) (11,42,14)
(11,50,14) (12,50,14) (13,29,14) (13,36,14) (13,43,14)
~~~

Direct inspection of the thirteen offsets, implemented in the checker,
gives three facts: none of these targets is covered by a fixed center,
each $N(t)$ lies entirely in tangent interval $[7,52]$, and no free center
has incident numerator sum greater than 14. The numerators sum to 292.
Multiplying the target constraints by these weights and adding proves
a lower bound of $292/14=146/7$ on the free cost **inside this interval**.

## Integer lower bound: just one new inequality

The triple $U=\{(4,11),(6,9),(7,12)\}$ has no common witness.
The first two targets have common full-plane candidates
$(3,9),(4,8),(6,12),(7,11)$, none covering $(7,12)$. Thus for any integral
cover, even before any front is fixed, at least two centers lie in the union
of the three full neighborhoods. Here the front and tail hit no target
of $U$, so
$$
\sum_{c\in \bigcup_{t\in U}N(t)} z_c\ \ge\ 2.
$$
The fractional solution puts only $13/7$ in this union. In addition take
these 19 single targets:
~~~text
(3,18) (4,3) (4,4) (4,26) (5,9) (5,44) (6,44) (8,39) (9,33)
(10,18) (11,4) (11,5) (11,11) (11,30) (12,21) (12,43)
(13,29) (13,36) (13,43)
~~~
None is covered by a fixed center. Their 19 candidate sets are pairwise
disjoint and disjoint from the union for $U$. All 20 sets of candidates
are contained in the tangent interval $[2,47]$, again by direct offset
enumeration. This proves a free cost of at least $19+2=21$ in that interval.
Equivalently, adding just this triple inequality and its period translates
to the fractional relaxation closes the gap for this front.

## Why nonperiodic completions cannot evade these arguments

The two proofs use different origins and are not added together. For each
proof separately translate all its targets and its interval by $46j$ for
$j\in\mathbb Z$. The fixed layers are invariant, and the 46-column intervals
are disjoint within each proof. The candidate check used **all actual**
free candidates, not a rule forbidding them from crossing a cut; every
candidate is inside its assigned interval. Thus each lower bound holds
block by block even if the five free layers have no period. Summing over
$m$ consecutive blocks proves the displayed periodic optima, since each
periodic completion lifts to a cover of the half-plane. For a nonperiodic
completion the same argument gives the respective lower average costs
on long intervals up to the loss of two end blocks.

## Replay

Run `python3 -B -S fractional_wall11.py` with assertions enabled and compare
`fractional_wall11.log`. All checks use integer arithmetic; no solver is
needed. The certificates were found with Python, SciPy/HiGHS LP and
integer packing searches. The verifier is independent of those solvers.

The coordinator independently replayed the primal, weighted covering dual and integer candidate-set proof; the output matched byte for byte. The obstruction was developed by the unconditional-lower-bound worker (GPT-6.3 Astra, persistent).
