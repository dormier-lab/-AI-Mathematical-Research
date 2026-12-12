# A paid right margin for the five-row lift

**Status: AI-REVIEWED, not formally verified.** This is a separate
finite-constant refinement of EC-LIFT. It uses exactly the same
linear rate, not an additional edge estimate. The coordinator independently checked the paid-interval argument and geometry, reproduced the same integer output, and cross-checked the terminal statistic using the original closure.

For the notation of EC-LIFT, let both rectangle dimensions be at
least **24** and define $F_\ell=(52\ell-2508)_+$. Then
\[
 48G\ge136(m+n)-391/4+2F_m+2F_n .
\]
In particular on a square,
\[
                 E_n\ge 10n-\frac{40519}{192}.
\]
This does not assert that 10 is the sharp coefficient.

## 1. Distinguish demanded columns from paid columns

Choose a margin $a=21$ (or retain $a=24$ initially). On a side
of length $\ell$ there are $L=(\ell-2a)_+$ demanded columns,
from tangent $a$ through $\ell-1-a$. Skip this side if $L=0$.
Let $U$ consist of all full groups meeting those columns in the
first five physical rows. Use the same assignment of group fees,
the same retention rule and the same repeated-site charges as
in EC-LIFT, but pay for **nine extra columns to the right**.
Renumber the demanded columns as $0,\ldots,L-1$ and the paid
columns as $0,\ldots,L+8$. No coverage is demanded in the extra
columns. The lifted last-hit label is unchanged, and no group is
split. These extra columns absorb the entire lookahead of the last
demanded step.

Here are the range checks, including the narrower rectangles.
For each side every center of a group in $U$ has depth at most
$7+3=10$ and lies at tangential distance at least $21-6=15$
from the ends. Its physical footprint has depth at most 13 and
tangential distance at least $21-9=12$. The opposite side is at
least $23-10=13$ from the centers and at least $23-13=10$ from
all their physical hits. Consequently:

* Only the chosen side can contribute exterior sites, and the
  singleton and three-bar reserve tests see no other active side.
  The four-bar reserve also sees exactly the straight-edge
  exterior multiplicities.
* No footprint meets a corner table, whose two depth indices must
  both be below 12. At depths zero through nine the site's weight
  is the chosen side's weight. At depths 10 through 13 both its
  depth and opposite depth are at least 10; the straight-edge
  weights there are all 16. Thus all slack and repetition prices
  are unchanged. The two possible inward diagonals of an edge
  donor also lie inside the rectangle.
* Opposite families of groups are disjoint because a common center
  would force a transverse dimension at most $10+1+10=21$.
  Adjacent families are disjoint by the tangential center margin 15.
  A site might nevertheless be charged for repeats by multiple
  sides. For such a physical site let $m_i$ count groups covering it
  in side family $i$, using zero on any side where it is not paid.
  Disjoint families give $\sum_i m_i\le m_g$. All contributing
  sides use the same physical weight, and
  \[
    \sum_i(m_i-1)_+\le \left(\sum_i m_i-1\right)_+
                   \le m_g-1.
  \]
  The last inequality uses actual coverage. Hence no repeated-site
  allowance is counted twice. Neither a common orientation of the
  four sides nor disjointness of their physical charge regions is
  required.

The four sums over the longer paid intervals are therefore jointly
bounded by the EC identity, exactly as for the original intervals.

## 2. Last maximum on the longer interval

Use the full bills $c_y=c_y(U)$ and the same scaling $N,D$ as in
EC-LIFT. Write
\[
 S_t=D\sum_{y=0}^{t-1} c_y-Nt,\qquad 0\le t\le L+9.
\]
Let $k$ be the **last** maximum, so $S_k\ge0$. If $k\ge L$,
nonnegative bills imply
\[
 D\sum_{y=0}^{L+8}c_y\ge D\sum_{y=0}^{k-1}c_y\ge Nk\ge NL .
\]
This includes all maxima lying strictly in the extra margin:
there is no need to demand coverage through such a maximum.
Equivalently, the deficit against the demanded length is
$-S_{L+9}-9N$, not $-S_{L+9}$.

Otherwise put $q=L-k\ge1$. From $k$ through the end of the
paid interval all nonempty suffix prefixes have strictly negative
signed sums. Monotonicity carries every such upper bound over
to each selected subfamily. Follow a true witness at every
successive hole in the $q$ remaining demanded columns. At the
last demanded column, relative index $q-1$, the furthest prefix
test reaches relative index $q+8$, still inside the paid interval.
We can therefore arrive at the **start** of column $q$. Do not
expand that state, as there is no coverage requirement there.

Let $A$ be the family selected so far. Its room $b$ and its eight
pending charges $Q_1,\ldots,Q_8$ at this column start satisfy
\[
  b=N(q+1)-1-D\sum_{y=k}^{L} c_y(A),
  \qquad Q_i=Dc_{L+i}(A).
\]
Here the room already includes the **first** margin column, and
each of the eight further columns appears exactly once. Combining
the paid prefix before $k$ with the chosen subfamily gives
\[
\begin{aligned}
 D\sum_{y=0}^{L+8}c_y
 &\ge Nk+N(q+1)-1-b+\sum_{i=1}^{8}Q_i\\
 &=NL-\left(b+1-N-\sum_{i=1}^{8}Q_i\right).
\end{aligned}
\]
The term $-N$ in the parenthesis removes the credit for the
first extra column. The remaining eight extra columns have
already been used by their actual bills rather than by their
nominal target rate.

With the original margin 24 and just the original peak $b\le685$,
this already proves a loss per side of at most
$48\cdot52+685+1-52=3130$. This version does not require the
additional net-deficit statistic below.

## 3. Terminal statistic

At each key use its largest attained room. The eight pending
charges are part of the original key, and in the independent
computation are exactly reconstructed from the active groups.
A dominated trajectory has no larger value of
$b+1-N-\sum Q_i$ than the stored label at its key. Thus
\[
 M=\max_{\text{column-start keys}}
             \left(b+1-N-\sum_{i=1}^8 Q_i\right)
\]
bounds this expression even if the trajectory was not expanded.
The initial empty key shows $M\ge0$. Recomputing the maximum
gives:

| $N$ | $D$ | Peak room | $M$ |
|---:|---:|---:|---:|
| 52 | 1 | 685 | 324 |
| 569 | 11 | 7494 | 3543 |

The separate [checker](check-ec-lift.cpp) and [log](check-ec-lift.log) were independently replayed. The [instrumented original closure](ec-front-terminal-replay.cpp) gives the same values in the [strong](ec-front-terminal-replay.log) and [baseline](ec-baseline-terminal-replay.log) runs. The quantity is the maximum of
$b+1-N-(P_8-P_0)$ in the notation of **REVIEW-EC-LIFT.md**.
For a cross-check on the original checker, this readout may be
inserted just after the queue empties:

~~~cpp
int net = 0;
for (const auto& entry : vis) {
    const auto& p = entry.first.paid;
    net = max(net, entry.second + 1 - N - accumulate(p.begin(), p.end(), 0));
}
cout << "terminal net " << net << endl;
~~~

No decision in the search depends on the readout. The general
per-side contribution is at least $(N(\ell-2a)-M)_+/D$.
With $a=24$ this gives $(52\ell-2820)_+$ in the strengthened
run. With $a=21$ the loss becomes $42\cdot52+324=2508$.
Summing the latter over the four sides proves the stated rectangle
bound. The square constant is $(4\cdot2508+391/4)/48=40519/192$.

