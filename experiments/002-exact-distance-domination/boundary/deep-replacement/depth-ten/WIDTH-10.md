# Width ten by compressing identical future clauses

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the compression, full period seam identification and transition accounting, and independently rebuilt and reran both orientations; the output matched byte for byte. This is an exact computer-assisted
extension for a prescribed core, not a result of this order for
unrestricted domination. It builds on the width-seven/eight event
reductions and the [width-nine dominance argument](../independent/WIDTH-9.md).

## Claim

In the grid $[0,n-1]^2$, require agreement on $[10,n-11]^2$ with one
translate of the [Das–Das–Sadhukhan pattern, §4](https://arxiv.org/html/2607.29648v2#S4)
$x+7y\bmod46\in\{0,7,14,21\}$. There is no condition on the arrangement
outside this core. The minimum satisfies
\[
             g_{10}(n)=(2n^2+20n)/23+O(1).
\]
The lower bound also holds when agreement is imposed on the larger
cores at smaller widths. The periodic construction changing only the
first three layers, verified separately by **frontier.py**, supplies
the upper bound at every width from three to ten. The collar transfer,
where used, is a separate argument.

## Why the representation had to change

For a width $w$ use the event time $wk+e$ of a free center at depth
$e$ and tangential coordinate $k$, with period $P=46w$. For oriented
bulk coefficients $(a,b)=(1,7),(7,1)$, a clause is the list of all
free witness times for one target not already hit by the retained
pattern. Use the actual displacements of norm three and the zero
displacement, prior to reducing anything modulo $P$. As in the
earlier verifier, charge forced singleton times and remove all their
incident clauses.

The earlier greedy coloring of the remaining closed lifetime intervals
failed at width ten, first orientation. There can in fact be 69
simultaneously live clauses there, so allocating one independent bit
per live clause in one 64-bit word cannot work in that representation.
This is **not a mathematical obstruction** to a dominating pattern.
The standalone **capacity.py** count, without search, gives the following
maxima just before deciding an event, after introducing its new clauses:

| $w$ | simultaneous clauses, $a=1,7$ | distinct remaining lists, $a=1,7$ |
| ---: | ---: | ---: |
| 9 | 63, 58 | 58, 56 |
| 10 | 69, 64 | 64, 62 |
| 11 | 75, 70 | 70, 68 |

The new verifier checks the two width-ten compressed maxima during
construction. The width-eleven counts make no optimality claim.

## Exact compression and the period seam

At the cut immediately before time $i$, the label of an already started
clause $X$ is its full remaining list $X\cap[i,\infty)$. Two clauses
with the same remaining list have identical possible future witnesses
and identical deadlines. One bit recording the logical OR of their
unmet statuses suffices. For a finite scan with a free right end this
remains exact: both clauses are due or neither is due. Covered past
copies do not make a newly started identical clause free.

1. For each orbit translate its integer times together so its first
   candidate is in $[0,P)$. Its span is less than $P$. Only the
   immediately preceding copy can cross time zero. Install the list of
   the current copy's candidates at least $P$, shifted by $-P$, as a
   **label** if nonempty. The optimistic initial state has zero pending
   bits, not one bit per installed label. Thus obligations originating
   to the left of the first scan are waived.
2. Before a decision, give distinct active lists distinct single bits,
   preserving every existing assignment. Allocate the least free bit
   to each new label; assert that the table has at most 64 labels.
   OR the bits of every newly starting clause into the pending mask.
   The current hit mask consists of labels having first entry $i$;
   the deadline mask consists of singleton lists ending at $i$.
3. Skip unless an unmet clause expires, or select and clear the hit
   bits at cost one. Advance the labels by deleting $i$ wherever
   present. Expired labels have no pending bit. When two nonempty
   remainders coincide, keep the first assigned label and OR any other
   pending bits into it. These merges are safe in place: the first
   label for each output group is never itself a merge source. Events
   with empty hit set have no starts or expirations and cannot change
   a label. A forced event is of this kind after pre-charging.
4. Deferral of a purchase uses **pre-merge** bits and a common strictly
   later event for all beneficiaries. Implication among surviving
   demands and the pivot groups use **post-merge** labels. The
   implementation constructs both tables from actual integer times.
   The earlier proof of free-terminal preservation applies: a dropped
   superset is redundant; a deferred center has one common substitute;
   and a cheaper pivot can simulate a discarded state by adding one
   common future event per uncovered group, at no greater total cost.
   If a group witness lies beyond the horizon none of its members
   is due. Strict lexicographic descent in (cost, mask) handles pivots
   themselves deleted in the same round. See **WIDTH-9.md** for the
   full unrestricted-continuation inequality.
5. The final live labels, each translated by $-P$, must be exactly the
   initial label set. This bijection, not numerical equality of the
   temporary bit positions, supplies the seam identification. The code
   checks sizes, matches every full list, checks distinct destination
   bits, and asserts the resulting bit renaming on each basis vector.
   Its byte lookup tables implement union of the images of set bits.
   Renaming is applied to every final state before comparing profiles;
   the sparse index is rebuilt with a check for duplicate keys.

All labeling, merging and pruning choices are deterministic within a
period. Pivots depend on relative costs and a fixed tie-breaking order.
Consequently the one-period operator commutes with a common additive
shift of costs, although whole-map pruning need not be min-plus linear.
The preserved quantity for every horizon is the minimum over **all**
terminal states. The proof does not require the new maps to encode all
the endpoint-specific costs of an unpruned automaton.

## Verified computation and transfer

**suffix10.cpp** compares the complete finite maps after subtracting
their minima, testing exact key and cost equality. The guard checks
the number of stored masks before converting indices to 32 bits.
Arithmetic for sums costs at most $6\cdot46\cdot10$ selected events in
the checked passes; hash mixing is unsigned, and collisions are resolved
by full key equality.

| $a$ | minima by pass | keys on equal normalized maps | peak retained states | identity |
| ---: | --- | ---: | ---: | --- |
| 1 | 47, 97 | 5,220,664 | 10,953,616 | $V_2=V_1+50$ |
| 7 | 46, 96, 146 | 406,753 | 9,238,945 | $V_3=V_2+50$ |

Additive equivariance proves increments of 50 for all subsequent
periods. In particular every feasible arrangement, whether periodic or
not, uses at least $50k-O(1)$ free centers on $46k$ aligned consecutive
columns. The optimistic initialization imposes no condition before the
scan. This is a lower bound, not a periodic solution inferred from a
cycle of costs.

For the finite square take the four disjoint side bands $0\le d<10$
and $10\le j_{\rm physical}\le n-11$, trim six columns from each end,
then align to complete periods. Every required target is within
three steps of a scanned candidate, and every possible witness within
a further three. Hence no adjacent side contributes. The greatest
witness depth is 15, so every retained witness lies in the core for all
sufficiently large $n$. The lower bound is
\[
  \frac{4(n-20)^2+4\cdot50n}{46}-O(1)
      =\frac{2n^2+20n}{23}-O(1).
\]
For the upper bound use the independently checked width-three lists
and bounded corner repairs outside the width-three core as in the
main note. That construction does not touch the required width-ten
core. Its upper bound does not use any relaxed initial state.

## Reproduction and contributions

The earlier side-analysis stream supplied the event reductions,
sparse-map implementation and experimental pivot rule. The independent
review stream developed the remaining-list compression, seam mapping,
capacity count and width-ten implementation, and executed both
orientations. The author of the earlier pivot design checked the new
compression interface by inspection, not by an independent execution.

GCC 14.2.0 on Linux x86-64 with POPCNT (the optimization flag can be
omitted on other architectures supporting these compiler built-ins),
assertions enabled. No solver or external certificate table is needed.
~~~sh
python -I -S -B capacity.py > capacity-replay.log
cmp capacity-replay.log capacity.log
g++ -std=c++17 -Wall -Wextra -Wpedantic -O3 -mpopcnt suffix10.cpp -o suffix10
./suffix10 10 1 > replay-1.log
./suffix10 10 7 > replay-7.log
cmp replay-1.log suffix10-1.log
cmp replay-7.log suffix10-7.log
~~~

The recorded two invocations were launched in parallel; both exited
zero. Combined elapsed time excluding compilation: 331.258 seconds;
children's user time 634.168 seconds, system time 1.691 seconds;
reported maximum child RSS 833,908 KiB (not their simultaneous sum).
These measurements are descriptive, not assumptions of the proof.

SHA-256:
- **suffix10.cpp**: 806481cc7f4d54db011f1cd029095612fae8ed36fa1fca5f2c4a0d027e43ffe5
- **suffix10-1.log**: 02ad878f59755f5e21297080b2b15324e8c696eb586bb10c9cf48b718919f0db
- **suffix10-7.log**: 8cc4419ddae9e4f09d5f7c2549430981b4da54ef46ee1796f4fcb0b3d508ac01

