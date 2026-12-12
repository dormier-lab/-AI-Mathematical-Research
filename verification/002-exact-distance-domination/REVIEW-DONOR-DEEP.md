# Independent review: a staged seven-demand lift

**Verdict: AI-REVIEWED, no substantive objection.** This report
checks the unconditional coefficient 11 and its standard-tail
consequence. It is not human review or formal verification, and
does not establish the proposed coefficient 20.

## Geometry and the finite accounting

Use the EC identity and the retention menu of DONOR. No previous
numerical edge improvement is added. For one edge of length
$\ell$, take the $L=(\ell-42)_+$ columns at tangent margin 21.
The static family consists of every whole group hitting such a
column at any depth $0,1,2,3,4,5,6,7$. Depth 6 is
**not** required in the transfer. Repeated-hit charges and raw
credits there are still computed. The eligible family can include
all these witnesses before choosing the suffix, even though its
first nine columns will have fewer demands.

For dimensions at least 28 an eligible group has anchor depth
at most 10, all members at depths at most 13, and all physical
hits at depths at most 16. The opposite edge is at least 14 from
the members and 11 from the hits. Both depths competing at a hit
of depth 10 or more have price 16; the nearby edge controls
depths below 10. Tangent margins are at least 15 for members and
12 for hits, so corner values never intervene. These facts also
justify the straight-edge reserves. No group is shared between
distinct edges, since members on one edge lie strictly farther
than 13 from the other three edges. For sites charged from several
directions, disjoint families give
$\sum_i(m_i-1)_+\le(\sum_i m_i-1)_+\le m_g-1$ with a common
physical price, including when a side omits the site. This is
why no additional disjointness of the charged regions is needed.

## Backward labels and the cut

Use the entire paid interval $0,\ldots,L+8$ and the last maximum
$k$ of $\sum_{0\le y<t} c_y-64t$. A group with anchor depth at
most 7 is priced at the rightmost tangent of its full hits in
depths 0 through 4. All deeper groups are priced at their anchor
tangent. Neither label changes on restricting to a subfamily.
Some groups in the full family can have labels outside the paid
interval. The search must not debit such labels as suffix bills.

If $k\ge L$, nonnegativity gives at least $64k\ge64L$. Otherwise
translate the suffix to start at zero and put $q=L-k$. Each
nonempty prefix of the suffix has strictly negative signed sum,
also with any subfamily in place of the whole family. At position
$j$, use the room
$$
 b_j(A)=64(j+1)-1-\sum_{y=0}^j c_{k+y}(A).
$$
For $j<q$, the tests through $j+9$ are all inside the paid suffix.
The following facts are needed to follow an actual cover.

* An insertion at a hole of depth 0 through 4 has anchor depth at
  most 7 and label at or after the hole's tangent. This is also
  true for a group crossing the left cut.
* At a hole in depth 5 or 7, a group can have an earlier label,
  even a **shallow** group priced by its depth-0-to-4 hits.
  These demands start only at suffix position $j\ge9$.
  If $a$ is the anchor tangent relative to the hole, then
  $-6\le a\le3$, and each possible label is at least $j+a$:
  the relative depth-0-to-4 label of any shallow template is
  nonnegative. Thus even a backward label is at least $j-6\ge3$
  in the suffix. All labels are at most $j+9$.
* A previously inserted group keeps its absolute label. Its bonus
  can increase when the later group is inserted, including if its
  label is now far to the left. The old label is nevertheless in
  the suffix by the previous two points. Charge **only the
  increment** to the old label, pooling charges through the
  current column in slot zero. Rechecking earlier rooms
  individually is unnecessary: dropping those extra tests only
  relaxes the search, and the pooled room is exact.
* A new repeated hit, in contrast, is priced at its own position.
  Its relative tangent is in $[-9,9]$. Omit precisely those with
  negative absolute suffix tangent. The test on the relative
  tangent is therefore $y\ge-\min(j,9)$. Off-suffix contacts
  still count for a group's raw and augmented credit.

All these rules operate on monotone bills. At each requested
hole one actual witness can be selected; it is not already in
the family because the hole is unfilled. No test can reject
the path of true witnesses, since subfamily bills do not exceed
the full bills on the tested prefixes. The first nine positions
above refer to the **suffix**, not to the start of the rectangle.

## Memory and independent computation

The new templates have 11 possible anchor depths and five types,
thus 55 shapes. Their tangent extents are unchanged. The original
code keeps every group with a last physical hit at least $-9$
relative to the current column. Any earlier group's past contacts
with a live group survive in its marks and neighbor flag. A new
insertion cannot touch an earlier group's hits or members. The
interactions at anchor separations $-9,\ldots,9$ include every
possible new contact or ordinary adjacency. Physical masks need
17 depth bits. A group has at most 46 singly hit physical sites,
and the depth extension changes neither that number nor the
13 singleton slots. There are at most $19\cdot11=209$ distinct
anchors in the working range $[-15,3]$; the 216-entry array
does not prune the search.

The independent program uses explicit counts of groups and of
individual centers. Its only structural data are age capped at
nine and the sorted group history with anchor tangents at least
$-24$. There are **no pending bills or contact masks** in its
key. It tests singleton retention by marking all 13 slots,
including all exterior sites, and recomputes contact and exposure
monotonicity for each possible anchor depth.

For clarity, let $P_t$ be its directly rebuilt cost profile through
offset $t=0,\ldots,9$ on the retained history: pool all nonpositive
labels, and include repeated hits only from relative column
$-\min(j,9)$ onwards. The profile's absolute value at zero need
not equal all the accumulated charges. What matters is that
$P_t-P_0$ includes every future charge exactly and that the
change in $P_0$ on insertion is exact. Any old group affected
by a new group at anchor at least $-6$ has anchor at least
$-15$, and all its previous contacts have anchor at least $-24$.
Every new repeated hit has tangent at least $-9$ and a previous
group hitting it has anchor at least $-15$. Older contributions
reconstructed incompletely cannot change under this insertion
and cancel. Thus with capital $K=b_j+P_0$ at the start of a
column, the updated profile $P'_t$ gives all required rooms
$K+64t-P'_t$. Advance with $K+64-P'_1$.

At identical keys, larger room can simulate every transition of
smaller room and produces at least as large a next room. Both
programs revisit all strictly improved keys until the queue is
empty. This certifies an inductive bound, not a length extrapolation.

The independent run produced 1,123,682 full-history keys,
1,135,499 expansions and 2,723,271 recursive calls. Only after
closure did it project the histories to live groups, marks,
ordinary-neighbor flags and pending prices reconstructed by
successive profile differences. The following statistics refer
to maxima within these projected classes:

| Statistic | Independent projection | Original |
|---|---:|---:|
| Keys | 956,868 | 956,868 |
| Maximum room | 899 | 899 |
| Maximum terminal deficit | 436 | 436 |
| Sum of maximal rooms | 169,204,887 | 169,204,887 |
| Sum of their squares | 46,341,545,419 | 46,341,545,419 |

The coordinator supplied the instrumented original sums and repeated
both computations. These comparisons are checks, not a reliance on table hashes:
the independent run already proves its bound before projecting.

## Terminal and asymptotic consequences

At the start of the first undemanded column $q$, room $b$
already includes its charges. The next eight bills sum to
$P_8-P_0$ in the independent computation. Hence the cost of the
full interval, including the prefix through $k-1$, is at least
$$
 64k+64(q+1)-1-b+(P_8-P_0)
 =64L-\left(b+1-64-(P_8-P_0)\right).
$$
The expression in parentheses is maximized at largest room for
each key. Its maximum is 436, not the peak room 899.
Consequently the finite contribution on each side is at least
$(64\ell-3124)_+$, since $42\cdot64+436=3124$. For a square
the coefficient is $(272+4\cdot64)/48=11$, with subtracted
constant $(4\cdot3124+391/4)/48=50375/192$.

The usual half-turn construction of DONOR with even normal width
$T\ge28$ and $T/2\ge w+6$ gives excess $46qs+O(T)$ on a
rectangle of tangential length $46mq$. Here $s=K-4mw$ is the
side excess in center counts for one period $46m$. At fixed $T$
let $q$ grow. The two long sides yield
$48s/m\ge136+2\cdot64=264$, hence
$s\ge\lceil11m/2\rceil$. For $m=1$ this still gives six,
not the desired ten.

## Reproduction

The checker needs no input and does not invoke the original code.
Assertions must be enabled.

~~~sh
g++ -std=c++17 -O3 -march=native -Wall -Wextra -Wpedantic \
    -D_GLIBCXX_ASSERTIONS check-donor-deep.cpp -o check-donor-deep
./check-donor-deep | cmp - check-donor-deep.log
~~~

