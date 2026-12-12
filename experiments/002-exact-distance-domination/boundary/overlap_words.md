# The shortfall of overlapping outer words

**Status: AI-REVIEWED, not formally verified.** This is an unconditional
finite-rectangle bound, not a sharpness or priority claim. It uses
the group accounting of [JW](joint_window.md), the exhaustive list
generator of [AW](adjacent_windows.md), and the simultaneous center
reserve of [D5](depth5_adjacent.md). There is no periodicity, fixed-core
or extension hypothesis.

For any exact-distance-three dominating set of $M$ centers in an
$m\times n$ rectangle with $m,n\ge24$, put $G=23M-2mn$ and
$b(t)=\lfloor(t-59)_+/13\rfloor$. We obtain
\[
 48G\ge136(m+n)-391/4+\frac{2288}{9}\,[2b(m)+2b(n)].          \tag{1}
\]
In particular
\[
 \boxed{\displaystyle \liminf_{n\to\infty} E_n/n\ge197/27.}
\]
The term after $-391/4$ **replaces** the corresponding term in the
previous estimates. Take their maximum, not their sum.

A single window can look cheap because a decisive witness may be
near its endpoint. Instead of asking how much two disjoint windows
must jointly pay, bound how often the low-price windows can recur.
Skipped expensive windows are allowed, but do not break agreement
of the overlapping *physical targets*.

## 1. A fixed price on every central column

Take a physical side of length $\ell$ and coordinates $(j,d)$
tangentially and inward. As in JW, central columns satisfy
$24\le j\le\ell-25$. A top group has minimum depth at most three;
a non-top group has minimum depth at least four. Write $c_d(j)$
for the indicator of a center $(j,d)$ belonging to a non-top group.
Use JW's notation for the full outer hit set $S_P$, group slack
$r_P$, unspent credit $u_P$, and group multiplicity $m_g$. Define
\[
 p''_j=\sum_{P:j\in S_P}\frac{r_P+40u_P}{|S_P|}
       +152(m_g(j,0)-1)+111c_4(j)+72c_5(j).                 \tag{2}
\]
The 111 is now paid for **every** non-top depth-four center, not just
a forced one; it **replaces** the depth-one hole term of JW. A hole
there forces precisely such a center, so $p''_j\ge p'_j\ge p_j$
in the notation of D5 and JW. The denominator of a top share is
the full unbounded-line hit count, regardless of the window.

The verified D5 reserve is $r_P\ge111a_4(P)+72a_5(P)$ for every
non-top group of minimum depth four or five, where $a_i(P)$ counts
its centers at depth $i$. Thus (2) spends at most the available
slack, even when both layers use the same group. The new groups
are anchored by a central center of depth at most five; their
footprints have depth at most $5+3+3=11$ and tangential distance
at least $24-3-3=18$ from the ends. JW's top groups have depth
at most nine and tangential distance at least 15 from the ends.
This excludes corner effects and reuse across opposite or adjacent
sides for $m,n\ge24$. By JW (2),
\[
 \sum_{\text{all central columns on all sides}}p''_j
       \le48G-136(m+n)+391/4.                                \tag{3}
\]

## 2. A necessary list for each low window

Translate a twelve-column central window to $I=[0,11]$ and let
$P_I=\sum_{j\in I}p''_j$. Call the window low if $P_I<256$.
Use AW §2 to generate **all** lists of groups hitting the outer
targets of $I$ whose computed lower price $\lambda$ is below 256.
This includes groups extending outside the window. Any actual low
window has such a list, since $\lambda\le\sum_{j\in I}p_j\le P_I$.
With one excess incidence, AW first selects **both** groups at
the repeated target; two excess incidences alone cost 304.
The exact search retains 2,817 lists without repeated hits and none
with a repeat. Thus actual low windows have unique group labels.

Let $D_0$ and $C_0$ be the unions of the listed centers and of their
full footprints, respectively. Let $V$ consist of all half-plane
centers whose own footprint hits an outer target of $I$. Only
$V\setminus D_0$ is declared unselected on the basis of absence
from this list. We make two additional tests.

* If three consecutive depth-zero centers are labeled as separate
  singleton groups, and all five other ordinary neighbors of this
  run belong to $V\setminus D_0$, the list is impossible. Otherwise
  this entire ordinary component would have been one three-bar.
  This removes 289 lists.
* Put $D_4=\{(j,4):1\le j\le10,\ (j,1)\notin C_0\}$. By JW §2
  these are forced non-top centers, already paid at 111 each in
  $\lambda$. If some $(j,2)$ with $2\le j\le9$ is not covered by
  $D_0\cup D_4$, add 72 **once** for this window. Otherwise add
  zero. Denote the resulting lower price by $\lambda'$.

For the second test, the table lists every possible witness
$(x,d)$ of $(j,2)$ with $d\le3$, including self-coverage. The last
column gives the distance along the outer line from $j$ to a nearest
outer hit of the **individual** witness.

| $d$ | $\lvert x-j\rvert$ | distance to nearest outer hit |
|---:|:---:|:---:|
| 0 | 1 | 1 |
| 1 | 2 | 0 |
| 2 | 0 or 3 | 1 or 2 |
| 3 | 2 | 2 |

These follow from the offsets $0$ and Manhattan norm three. Every
such witness is in $V$, so it would be listed. Deeper candidates
are $(j\pm1,4)$ and $(j,5)$, with tangential coordinate $1\le x\le10$.
If such a center belonged to a top group, it would be a normal bar
containing $(x,3)$, hence listed. Thus a still uncovered target
requires at least one **new** non-top center of depth four or five,
in a column of $I$. None of these witnesses is in $D_4$, since its
footprint was subtracted in the test. The additional 72 is therefore
available in (2), even if the new witness belongs to a group that
already paid some 111's. In particular $\lambda'\le P_I$.
Discarding the 1,922 lists with $\lambda'\ge256$ leaves 606 lists.

## 3. Encoding and the neighboring-window certificate

For a target $(j,0)$ covered by just one group $P$, attach the
letter
\[
 (|P|,\ \text{horizontal flag},\ \min_{(x,d)\in P}d,\
             \min_{(x,d)\in P}x-j).
\]
The flag for singletons uses a fixed convention. This letter describes
the whole group relative to the target, independent of the window.
A target covered by several groups may instead carry a special symbol;
it is not in any low window. Each surviving list gives a 12-letter
word $w$ in target order. For each distinct word use the maximum
\[
 \beta(w)=\max_{\text{surviving lists giving }w}(256-\lambda').
\]
All 606 words here are distinct. Every actual low window is represented
and its true shortfall $256-P_I$ is at most $\beta(w)$.

Consider 13 consecutive starting indices numbered $0,\ldots,12$.
An expensive start ($P_I\ge256$) contributes zero to the **positive**
shortfall. It need not be represented by any word. However, if two
successive low starts differ by $h\le12$, their shared $12-h$
physical targets must have exactly the same letters, **even if there
are skipped expensive starts between them**. Ignoring any additional
extension requirements only enlarges the set of allowable chains.

Let $F_i(w)$ be the largest sum of $\beta$ along a chain of low words
whose last word is $w$ at start $i$, imposing the overlap condition
between successive chain members. In particular no start must be
visited just because it falls between two visited starts. Compute
\[
 F_i(w)=\beta(w)+
 \max\big(\{0\}\cup\{F_t(v):0\le t<i,\
        v[i-t:]=w[:12-(i-t)]\}\big),                          \tag{4}
\]
where the slices indicate suffix and prefix, both empty at gap 12.
The all-expensive case has shortfall zero. Every sequence of actual
low starts is an admissible chain, so a maximum of (4) upper bounds
the actual sum of positive shortfalls. Integer arithmetic in units
of $1/2520$ gives the successive row maxima
\[
 832/9,\quad1664/9,\quad
          \underbrace{832/3,\ldots,832/3}_{11\ \mathrm{terms}} .
\]
Thus any 13 neighboring starts satisfy
\[
        \sum_{i=0}^{12}P_{[i,i+11]}
             \ge13\cdot256-832/3=9152/3.                     \tag{5}
\]
The proof uses only a one-sided comparison: a high window with a
cheap-looking label pattern could be omitted without error.

## 4. Global aggregation and the limit of the relaxation

A side has $(\ell-59)_+$ eligible window starts. Take $b(\ell)$
disjoint batches of 13 **starting indices**, discarding the remainder.
Their physical columns need not be disjoint. Each central column belongs
to at most 12 of all the selected windows, since all starts are distinct.
By nonnegativity and (5),
\[
       \sum_j p''_j\ge (9152/3)b(\ell)/12=(2288/9)b(\ell).
\]
Sum this over the four sides in (3) to obtain (1). The asymptotic
per-side coefficient is $(68+176/9)/48=197/108$; the square has
four such sides.

The word bound of $832/3$ cannot be reduced using (4) alone.
Repeat the Type B front of JW §5 with period 13: a horizontal
three-bar in columns $0,1,2$ at depth zero and a horizontal four-bar
in columns $6,7,8,9$ at depth three. Its outer labels have word
deficits $832/9$ at starts $1,2,3$ and zero at the other ten,
attaining equality in the **word relaxation**. This is not a
claim that the actual prices are attained. For example, column
1 modulo 13 requires a depth-four center; the local lower price
does not count the forced hole at a window endpoint. Nor does an
outer word specify a full half-plane cover or a valid bulk-matched
period. Additional joint constraints or a stronger price ledger
are needed for sharpness.

Run **python3 -B -S overlap_words.py** with the preceding checkers
in the same directory. The [program](overlap_words.py) regenerates
the entire list stock, checks the reserve and the word obstruction,
and uses no optimizer or external data. See the [run log](overlap_words.log).


The [independent audit](../../../verification/002-exact-distance-domination/overlap-word-review.md) records replay and scope. Opposite-side doubling as in the [periodic strip transfer](../../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md) also gives $K-4wm\ge\lceil197m/54\rceil$ at every finite width and tangential period $46m$.
