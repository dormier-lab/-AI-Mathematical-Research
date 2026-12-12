# Sharp periodic ten- and thirteen-row front prices by a lifted potential

**Status: AI-REVIEWED, not formally verified.** These are sharp local
inequalities, not a sharp half-plane price or a bound on the
unrestricted square coefficient. The transfer below works for every
period, without running a separate graph for each period.

Let inward depth be $x\ge0$ and tangent $y$ be periodic of period
$p\ge10$, in particular $p=46m$. Use groups V, H, S as in
[CYCLE.md](CYCLE.md): V consists of four consecutive centers along
the tangent, H of four consecutive centers along the inward direction
(starting at the shallowest), S of one center. Repetition and
coincident centers are permitted. A group footprint is the **union**
of its centers' translates of
$T=\{(0,0)\}\cup\{(a,b):|a|+|b|=3\}$. Different group occurrences
are counted separately. Work with families having only finitely many
groups per period in any fixed number of rows.

Suppose the first $h$ physical rows $0,\ldots,h-1$ are covered.
Let $W_{<h+1}$ count every group incidence at a negative depth
and every hit above the first at depths $0,\ldots,h$ per period.
**Row $h$ is charged but not required covered.** Let $I_h$ count
the singleton occurrences at depths $0,\ldots,h+2$ per period. Then

$$
 \begin{array}{ll}
 h=9:  & 7W_{<10}+4I_9\ \ge (168/13)p,\\
 h=12: & 7W_{<13}+4I_{12}\ge (343/26)p.
 \end{array} \tag{1}
$$

Both constants are optimal for these local problems, even if all
groups must be disjoint tangential four-bars, row $h$ must be
covered too, and $p$ must be a multiple of 46.

For a full side construction of period $46m$ partitioned into bars of
either orientation and $r$ singleton groups, with an eventual
standard bar tail, the standard far-cut count
$2W=23s+3r$, $s=K-4wm$ (see [MIXED.md](MIXED.md) for the flux and
[CRITICAL.md](CRITICAL.md) for the singleton convention), now yields
$$
     s\ge \frac{98}{13}m-\frac{21r+8I_{12}}{161}.
$$
Indeed $W\ge W_{<13}$, and the far-cut identities extend to period
$46m$ by multiplying both normal flux corrections by $m$. In
particular $s\ge(98/13)m$ for any mixture of straight four-bars
without exceptions. This does **not** give $s\ge10m$ for all periods.

## 1. A fixed periodic bill and a one-sided lift

Delete groups with anchor depth above $h+2$ (i.e., deeper than
$h+2$). They cannot help with the required rows or affect $I_h$
and their removal cannot increase the bill. Lift the remaining
groups to all integer tangents. Any one footprint has tangent span
at most nine, so for $p\ge10$ the lifted incidence counts equal
the periodic counts at each site.

Let $F_G$ be the lifted footprint of a group truncated to $x<h$,
including negative depths. Set $z_0=27,z_1=3,z_2=0$ and $z_x=7$
for $3\le x\le h$. Charge
$$
 r(G)=7|F_G|+4\mathbf1_{G=S}
             -\sum_{(x,y)\in F_G,\ x\ge0}z_x
$$
at $\ell(G)=\max\{y:(x,y)\in F_G\}$. These residuals are
nonnegative, as checked for every type and depth by
[the code](lift.cpp). They agree with the table in CYCLE, with
extra entries $0,0,4$ for the three types V,H,S respectively at
each additional depth. In fact for depths at least six all
effective target prices in $F_G$ are seven.

For a subfamily $A$ let $\mu_A$ be multiplicity of group hits and
$$
 c_y(A)=\sum_{G\in A:\ell(G)=y}r(G)
       +\sum_{x=0}^h z_x(\mu_A(x,y)-1)_+ .
$$
This bill is componentwise monotone and independent of the order
of selection. The complete retained family $U$ is periodic and
satisfies
$$
 \sum_{y=0}^{p-1} c_y(U)
 = 7W_{<h+1}(U)+4I_h-9p .
$$
Indeed $\sum_{x<h,\ x\ge0}z_x=7h+9$, and cancellation over the
first $h$ rows works as in CYCLE. The extra row $h$ is charged
only for repeated hits; no coverage assertion is used there.

Take $(N,D)=(51,13)$ for $h=9$ and $(109,26)$ for $h=12$.
If (1) fails, the periodic increments $D c_y(U)-N$ have strictly
negative sum. Start at the **last** maximum of their partial sums
at positions $0,\ldots,p-1$. Each positive-length prefix of the
infinite periodic lift then has strictly negative sum: this holds
before the first wrap by the last-maximum choice, across it by
the negative full-period sum, and thereafter by adding whole
negative periods. For every finite subfamily $A$ of the lift,
$$
 B_j(A)=N(j+1)-1-D\sum_{y=0}^j c_y(A)\ge0
                       \qquad (j\ge0). \tag{2}
$$
Moreover $B_j(A)\ge B_j(U)\to+\infty$ as $j\to\infty$,
uniformly in the choice of subfamily. We contradict this by a
finite upper bound on the reachable rooms $B_j$.

## 2. Open-column transfer

Demand coverage at $y=0,1,2,\ldots$, completing one column at a
time. Start with **no** selected groups, but allow anchors of
negative tangent as witnesses. This is not a periodic cut with
empty incoming coverage imposed. A crossing group of the true
lift can be chosen as soon as any of its hits is needed, and all
its hits and charges at nonnegative tangents are then registered.
There is no need to identify the group with its translate by $p$:
the true lift supplies independent occurrences.

At the start of column $j$ keep the following structural key:

1. $\min(j,9)$;
2. occupied bits at depths $0,\ldots,h$ in tangent offsets
   $-9,\ldots,8$ from $j$ (negative absolute columns are ignored);
3. scaled charges $D c_{j+t}(A)$ at offsets $t=1,\ldots,8$.

The separate integer label is the room $b=B_j(A)$. For $j=0$ all
bits and future charges start at zero and the room is $N-1$.
Offset 9 starts empty in each new column. No earlier move could
have reached it. There are no earlier recorded hits or payments
strictly farther ahead.

If the column has a hole in rows $0,\ldots,h-1$, choose its
least missing depth $i$. Enumerate every covering group: anchor
depth $0,\ldots,h+2$, tangent relative to $j$ in $[-6,3]$ for V
or $[-3,3]$ for H,S. A placement must contain $(i,j)$, so its
last column in $F_G$ is at offset $0,\ldots,9$. All its hits
through depth $h$ are in offsets $-9,\ldots,9$. Consequently the
stored bits suffice even when it hits previously completed columns.

On adding $G$, increase the charge in each affected nonnegative
column by $D$ times the residual there and $D z_x$ for each hit
in an already occupied bit at depth $x$. Only a bit is needed,
not the old multiplicity. Subtract all increments in $[0,j]$
from $b$; add the future increments to the future charges $q_t$.
Reject if the new room $b'$ is negative or if
$$
 b'+Nt-\sum_{u=1}^t q_u<0 \qquad(1\le t\le9).
$$
These are necessary by (2). The transfer no longer tests prefixes
ending strictly before $j$; dropping constraints only enlarges the
search. The code sorts choices by a lower bound on the current
increment: the residual if due now, the weights in previous
nonnegative columns in the required rows (all occupied), and the
weights in the current column at depths below $i$ (also occupied).
It breaks only if that lower bound exceeds the room.

Repeat until the first $h$ bits in the current column are full.
Each choice fills a hole, so there are at most $h$ choices within
the column. Advance, shifting the masks and charges one column
left and using room $b'+N-q_1$. This applies to already complete
columns as well. If the true periodically lifted cover exists,
successively choosing one of its witnesses at each hole constructs
an infinite trajectory satisfying every test and having unbounded
room at column starts.

## 3. Finite upper labels

For identical structural keys the larger room dominates: every
choice sequence legal from a smaller room is legal from the larger
one, the updates on bits and pending charges are identical, and
the difference of the two rooms is preserved. Thus retain only the
largest room seen at each key, queueing every strict increase.
A superseded value need not be expanded. Hashes are for lookup;
the checker compares all fields for equality.

When the queue empties, the stored maxima are an inductive upper
label: the initial label is included, and each maximum has had
all transitions expanded so that every successor is bounded by
the final label at that successor's key. By the dominance just
proved, every finite trajectory is bounded. A cycle with no
growth is harmless; no acyclicity assumption is used.

The [integer run](lift.log) closes at the following sizes.

|$h$|keys|label improvements after discovery|maximum room|within-column nodes|
|---:|---:|---:|---:|---:|
|9|36,472|29,128|1,444|211,629|
|12|304,379|166,509|3,218|2,755,587|

The code has no node or period cutoff. Its sanity assertion
$0\le b\le100000$ aborts on violation rather than pruning any
transition; the stated maxima are much smaller. The finite upper
bounds contradict (2) with the diverging rooms of a putative
counterexample. This proves both inequalities in (1).

## 4. Sharpness and the next holes

The [explicit examples](lift_examples.py) use only disjoint
V bars. The period-26 example covers rows $0,\ldots,9$,
has 36 exterior hits and 12 repeats, and first misses $(10,14)$
and $(10,15)$. The period-52 example covers rows $0,\ldots,12$,
has 72 exterior hits and 26 repeats, and first misses $(13,21)$
and $(13,22)$. Both give equality in (1). They repeat at periods
$598=46\cdot13$ and $1196=46\cdot26$, respectively.
They are **not** proposed half-plane constructions: meeting
the next holes and restoring a valid bulk tail are additional
obligations.

## Reproduction

From this directory, with C++17 and Python 3 (standard library):

```sh
for h in 9 12; do
  g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic -DHIGH=$h lift.cpp -o lift$h
  ./lift$h
done > lift.replay
cmp lift.replay lift.log
python3 -I -S -B lift_examples.py > lift_examples.replay
cmp lift_examples.replay lift_examples.log
```

See also the [separate proof audit and exact replay](LIFT-REVIEW.md).
