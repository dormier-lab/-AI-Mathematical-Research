# Independent audit of the five-row EC lift

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent mathematical and computational AI check of the coefficient
10 and the finite constants in EC-LIFT. It is not human or formal
verification and does not establish sharpness. The separate supplement
on a right-hand margin is **not needed** for this verdict.

## Physical interpretation

I used the previously reviewed EC, BR and ST accounting, not an
extra sum of any earlier window improvements. The charged objects
on a side are entire groups having a hit in the demanded five rows
within the central interval. At transverse width at least 28 their
physical hits have depth at most 13, hence opposite depth at least
14, and their tangential distance to the ends is at least 15.
Both the slack and the overlap weights are therefore the straight
edge ones. Centers are at depth at most 10. The four sides cannot
claim a common group or a common repeated-site allowance. The
shape's exterior and internal raw credits count **individual**
incidences, while the repeated-site charge counts **groups**.
These two kinds of multiplicity are not interchangeable.

### Diagonal donor bound

If a depth-zero singleton has a known selected ordinary neighbor
it cannot be an isolated donor. Either it pays nothing, or a bent
requester is ordinarily adjacent. The latter has a selected
neighbor perpendicular to its step toward the donor, even if it
has three or four selected neighbors. This other neighbor lies at
one of the two inward diagonals of the donor. Thus if any payment
occurs the actual raw credit is at least
$\max(9,H_\Delta)$, where $H_\Delta$ is the **minimum** of the
two raw counts after taking a set union with one diagonal. No
assertion that either particular diagonal must work is needed.
The resulting retention bound is equivalently
\[
  \min\{H,\ \max(9,H_\Delta)-2\},
  \qquad H_\Delta\ge H.
\]
It equals (3) of EC-LIFT. The baseline uses
$\min(H,\max(9,H)-2)$. In the general singleton case the corresponding
form is $\min(H-1,\max(8,H)-2)$. I used these alternate expressions
in the independent program.

Both diagonal unions are monotone in the partial center set, as is
their minimum. Adding an already present diagonal does not create
a second occurrence. In the source the extra count uses only
unshared physical sites of the original singleton, not a second
copy of its exterior sites. For the period-11 obstruction I
replayed the baseline script and separately found that the two
outer singleton raw counts are eight, with exactly two additional
hits under **each** diagonal choice. Their total bonus rises by
80. The obstruction is not an admissible half-plane repair.

## The finite suffix

Take the last maximum of the signed prefix sums, including the
empty prefix. Every later prefix difference is strictly negative,
so $N(j+1)-1$ is the correct inclusive integer budget even if the
target rate is rational. The prefix before this suffix costs at
least the target rate. For suffix length $q\ge10$ the start of
column $q-10$ can certainly be reached: earlier column tests use
at most nine slots of lookahead. Although an actual trajectory
may not have been expanded due to dominance, its room at that
key cannot exceed the recorded maximum. The full family's room
is no larger than the chosen subfamily's. There are nine remaining
columns past the one included in the room. When $q\le9$ the same
bound follows from nonnegativity alone. This is a finite-line
argument; it creates no groups across an artificial periodic seam.

For the strengthened run the per-side loss is
$52\cdot48+9\cdot52+685+1=3650$. On a square the subtracted
constant is $(4\cdot3650+391/4)/48=19597/64$, and the linear
coefficient is $(272+4\cdot52)/48=10$. For the baseline
$569\cdot57+7494+1=39928$ and
$(272+4\cdot569/11)/48=439/44$.

## An independent closure with no stored pending charges

I implemented the following alternate algorithm. At column $j$
retain only the sorted bag of shapes and relative anchors from
$-24$ through 2, the age $\min(j,9)$, and a separate room label
$b$. The key has **no pending bill array**. Reconstruct the
individual and group multiplicities explicitly for this bag.
In particular, for a known-neighbor singleton I test both
diagonals by geometric distances to each of its 13 footprint sites.

Let $P_t$ be the scaled charge of this retained bag through relative
offset $t=0,\ldots,9$, including the group's own label even if
negative, and counting repeated sites only from relative offset
$-\min(j,9)$ on. Using the truncated past in $P_0$ is deliberate.
For each newly inserted group recompute the profile $P'_t$ on the
enlarged bag. The following two facts give the exact transition:

1. $P_t-P_0$ is the actual pending charge in offsets 1 through
   $t$. A group with a positive label or a positive hit must have
   anchor at least $1-6=-5$. Its raw credit and known-neighbor
   tests need only groups with anchors at least $-14$.
   At a column start no positive contribution extends beyond
   offset 8, since every selected anchor is at most 2.
2. $P'_0-P_0$ is the actual increment through the current column.
   New hits begin at offset $-9$, so no omitted repeat can change.
   An old group affected by an insertion must have anchor at least
   $-6-9=-15$. Its before and after counts need only anchors at
   least $-24$. In particular the diagonal test observes only the
   original singleton footprint, not its diagonal's other hits.
   More distant old-group labels may have incomplete reconstructed
   values, but these values are unchanged and cancel. Every old
   group was selected to fill a nonnegative suffix column, so an
   increment at its label belongs to the bill even if that label
   precedes the truncated repeat range.

Consequently $K=b+P_0$ remains fixed during a column. After every
insertion it suffices to check $P'_t\le K+Nt$ for all ten offsets,
and on finishing the column the next room is $K+N-P'_1$.
Quick lower tests in the independent code use only the new group
and repeated hits, never estimated decreases in older labels.
The full profile is recomputed before accepting any insertion.
The least missing depth has all possible witnesses: the five
option lists have sizes 91, 119, 146, 166 and 174. A true cover
can always provide a witness that passes the geometric checks.
Not requiring all redundant groups to be inserted only relaxes
the necessary conditions.

If two states have the same age and sorted bag, all transition
choices and increments are identical before the budget test.
Increasing the room cannot invalidate a choice, and the same
difference in room is preserved at the next key. The algorithm
queues every strict improvement, comparing complete keys. After
the finite queue is exhausted, every final maximum has been
expanded. Thus each one-step successor is bounded by the maxima
stored at its key; induction covers trajectories of **arbitrary**
finite length. A test limit, a guessed period or a cutoff on
trajectory length would not suffice.

## Results and replay

The coordinator's two C++ outputs matched the original logs
byte for byte. My separate program uses a different order of
shapes, direct site counts and the reconstructed profile rather
than incremental old-group fees.

| Rate | Keys | Expanded labels | Within-column calls | Peak room |
|---|---:|---:|---:|---:|
| 52 | 300765 | 313527 | 694490 | 685 |
| 569/11 | 365190 | 384772 | 853245 | 7494 |

The key counts and peak rooms match the source in both runs.
The order-dependent numbers of intermediate expansions need not
agree. The additional net-deficit statistic in the independent log
is used only in the [separate right-margin note](EC-RIGHT-MARGIN.md). Reproduce in this
directory with assertions enabled:

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic \
    -D_GLIBCXX_ASSERTIONS check-ec-lift.cpp -o check-ec-lift
./check-ec-lift | cmp - check-ec-lift.log
~~~

