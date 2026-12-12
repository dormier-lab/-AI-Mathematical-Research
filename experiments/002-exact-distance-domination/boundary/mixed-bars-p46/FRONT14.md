# Fourteen-column front waste, with unrestricted singleton groups

**Status: AI-REVIEWED, not formally verified.** This is a local waste
bound, not an unrestricted price bound.

Take inward depth $x\ge0$ and tangent $y$. A group is a straight
four-bar in either direction or a singleton. Its footprint is the
union of its centers translated by the true 13-element set
$T=\{(0,0)\}\cup\{(i,j):|i|+|j|=3\}$. Multiplicity $\mu$ counts
**groups**, with one incidence per group per footprint site; repeated
groups and coincident centers are allowed. Assume all sites of depths
0 through 8 are covered, without any condition farther in.

In every 14 consecutive tangential columns, the sum of $\mu$ at
negative depths plus the sum of $\mu-1$ at depths 0 through 8 is
at least **17**. Thus on a periodic lift of period $p=46m$ the
nine-row front waste satisfies
$$
     14W_{<9}\ge17p,\qquad W_{<9}\ge\lceil391m/7\rceil.
$$
Indeed, sum the local estimate over all $p$ starting columns modulo
the period. Each site modulo the period appears exactly 14 times.
In particular $W_{<9}\ge56$ at period 46. There is **no bound on
the number of singleton groups** here. Since the global identity
is $2W=23s+3r$ with singleton count $r$ at period 46, this by itself
does not give a lower bound independent of $r$ on $s=K-4w$.

## Exact local proof

Translate the columns to $0,\ldots,13$. Normalize each group's anchor
to its minimum-coordinate endpoint. A witness for one of the 126
targets has anchor depth $0,\ldots,11$ and tangent $-6,\ldots,16$,
including all anchors outside the window. Indeed every footprint is
contained in anchor offsets $[-3,6]^2$. The [checker](front14.py)
forms each such footprint directly. It records the mask $M$ of
targets hit and the charge $C$ counting its negative-depth hits
**only in these 14 columns**. There are 720 placements with nonempty
$M$.

Starting with all targets uncovered, pick the first hole in a fixed
order and branch on every placement hitting it. If $U$ is the
current uncovered set, charge $C+|M\setminus U|$, then remove $M$
from $U$. This is precisely the increment in outside incidences and
overcoverage for the chosen subfamily. Every actual covering family
admits a branch at every step: select a witness from that family for
the hole. Omitted groups, including unused repeated copies and groups
with no target hits, cannot reduce the cost of the resulting cover.
There are no disjointness restrictions, no search cache and no
exclusions other than exceeding the budget. At budget 16 the search
fails after 20,464 nodes and 1,805,534 branches.

The local cost 17 is attained by these groups, with $V$ parallel,
$H$ normal and $S$ singleton:
$$
\begin{aligned}
 &V(1,3), H(2,10), V(0,15), V(0,-6), S(4,-1), S(5,-1),\\
 &V(4,-6), V(8,3), V(5,-6), V(8,14).
\end{aligned}
$$
This is only a local witness. No periodic extension is asserted.
Run `python -I -S -B front14.py` and compare the [output](front14.log).

The coordinator independently replayed the exact Python verifier and checked the truncated-waste calculation and the count of window translations. The strip-potential worker was GPT-6.3 Astra (persistent).
