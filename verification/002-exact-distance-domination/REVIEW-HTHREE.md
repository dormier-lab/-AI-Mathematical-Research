# Independent review: H tail, three exceptional centers

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent AI mathematical and computational audit of HTHREE.md,
not human or formal verification. The exact minimum of $K-4w$ is 13
**within the period-46 partition class with three singleton groups
and an eventual standard H tail**. This says nothing by itself about
other numbers of exceptions, longer periods, or all repairs.

## Multisets and normalization

A cheaper witness has finitely many group occurrences before every
finite cut, since it is eventually pure and has finite excess.
The enlargement to multisets is valid only because the proof counts
center **occurrences** for cost and group incidences for waste,
while coverage itself requires merely one hit. For the H bar the sum
of normal offsets to its four centers is 6; the 46 footprint offsets
sum to 69 and have all different residues $7x+y$ modulo 46.
The far-cut accounting therefore gives $s=4b-3$ and $W=46b-30$.
If $s<10$, then $b\le3$ and $W\le108$.

The prior frontier bounds extend to the relaxation. Repeated ordinary
actions can be discarded for that test alone, reducing the bill and
preserving coverage. If one singleton occurrence is marked, another
at exactly the same location may still be an ordinary action.
A same-depth pair at gap zero in either special layer can instead be
covered by a V bar for a bill increase of $46-26=20$. This uses both
actual bills of 13, even at coinciding locations. There is no need to
impose center disjointness on these relaxed scans. The minimization
of the deepest missing anchor is over all cheaper normalized multisets
**before** classifying the front. Hypothetical repairs need not remain
in the same front class.

## Shifted-tail surgery and wall search

Remove one designated standard copy per relative depth $i\ge1$
and exactly $k+1$ additional bar occurrences satisfying the stated
test. The new tail begins at $-k$. The old designated tail and all
free deletions cannot affect targets shallower than $6-k$, since
$-2\ge6-k$ and $(9-k)-3=6-k$. Every shallower deletion of a
matched H is restored at its position. If several copies there
were deleted, a single replacement suffices for coverage, **not**
for an occurrence-by-occurrence bijection. The full new H tiling
covers all targets from $6-k$ on because any omitted anchor reaches
at most $5-k$.

Before a sufficiently far physical cut $N$, the old designated
anchors and the extra deletions total $N-d-1+k+1=N-d+k$, exactly
the number installed. Remaining duplicates are allowed. The boundary
fluxes are unchanged, the singleton count is unchanged and the
shift by $-h$ restores the standard phase at every depth from
$d-k$ onwards. Missing shallower anchors elsewhere cannot prevent
the strict improvement to the canonical depth. This uses the
whole infinite tail, not a local replacement with a second seam.

I inspected the wall DFS: anchors in $[-g-6,9]$ suffice for targets
in $[-g,6]$, and the charged rows through 15 need fixed anchors only
through 18. The first charged physical depth is at least 9, or 15
in the two more restrictive singleton cases. A repeated copy of an
already chosen group cannot hit an outstanding target. Overlap costs
of a subfamily increase one per incidence beyond the first and cannot
exceed those of the full family. The two forbidden pairs regroup the
same five center occurrences, neither removing a guaranteed deeper
standard H. For each $k$ the free count plus the best phase count
is a union count: the phase increment is in an **else** branch, so
no occurrence is selected twice. A successful local replacement
test is already fatal to a canonical multiset regardless of any
unseen groups.

## Deficit DFS and independent checks

After reserving one copy at every depth from $w_*$, the number of
remaining bars is $w_*+b\le w_*+3$, even if some of those remaining
bars are deep. The terminal table gives zero weight to every reserved
bar. The charge of a partial subfamily is the sum of its individual
caps less the price of its **union** on the entire price support.
It increases by the standalone deficit plus the weight already hit
by earlier groups. Each target is subtracted again at most once per
new group, even if it already had several hits. A complete cover's
charge is bounded above by the stock caps less the total table weight,
including when some stock is unused. Thus a partial charge over this
budget cannot extend. The first six rows all require non-reserved
witnesses, including zero-price targets. Insisting on those rows alone
is a necessary condition, not an assumption of coverage elsewhere.

I compared the coordinator's replays of both original checkers with
the supplied logs, with byte-for-byte agreement, and replayed the
attainment script. The H example has $w=4,K=29$. The separate
check-hthree.cpp reads only the integer prices and independently
builds the offsets by direct distances in bounding boxes. It checks
all 4,646 triples $(g,k,h)$ of replacement parameters over 46 layers,
as a supplement to the proof above. It does **not** implement a second
wall DFS. Its terminal search uses per-target multiplicities and a
reverse tangential order instead of the original bit masks. The two
direct deficits and both positive budgets match the original.
The positive-budget searches fail at 10,140,836 and 4,853,839 nodes,
respectively. This excludes $s<10$ and the congruence $s=4b-3$
then forces $s\ge13$.

From the review directory, with assertions enabled, supply the path to
the original prices:

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic -D_GLIBCXX_ASSERTIONS check-hthree.cpp -o check-hthree
./check-hthree < /path/to/hthree_prices.txt | cmp - check-hthree.log
~~~

