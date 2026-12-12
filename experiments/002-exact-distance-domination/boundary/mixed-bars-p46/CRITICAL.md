# The two price-nine tests: H7 and V9

**Status: AI-REVIEWED, not formally verified.** This is a restricted
computer-assisted result at tangent period 46 and arbitrary finite
repair depth, not the unrestricted side inequality.

For a normalized standard H tail (bars perpendicular to the side)
with exactly seven singleton groups, and for a V tail (bars parallel
to the side) with exactly nine singleton groups, the exact minimum
of $s=K-4w$ is **13** in both cases. As before the selected centers
must admit a periodic partition into the stated number of singleton
groups and straight four-bars of either orientation. The groups need
not be connected components. For the lower bound we allow
multiplicities of groups and centers, counting the center occurrences.

These are the two gaps left in [EXTRA.md, §4](EXTRA.md). The proof
here excludes all sub-ten prices directly. Its two applications of
the cycle lemma are separate: first to bound front waste independently
of phase, then to test an integer price array with a prescribed tail.
They are **not** required to choose the same cut.

## 1. Canonical choice and waste budgets

Use the normalization and multiset convention of
[HTHREE.md, §1](HTHREE.md) and [VFIVE.md](VFIVE.md). Depth $x$
increases inwards and the tangent $y$ is modulo $P=46$. The
normalized standard anchors are $(x,ax\bmod46)$ with $a=-7$ in H
and $a=13$ in V. There is one anchor per depth near a far cut.
If there are $N+b$ bars anchored below that cut $N$ and $r$
singletons per period, then
$$
     s=4b+r-6\mathbf1_{\rm H},\qquad 2W=23s+3r.
$$
Here $W$ counts all exterior group incidences and all hits above
the first at physical sites. These identities include the normal
center and footprint fluxes (6 and 69 for H, both zero for V).

Suppose $s<10$. Choose an eligible multiset minimizing the deepest
missing standard anchor depth $d$, taking $-1$ if none is missing.
For $I$ singleton occurrences at physical depths 0 through 11 use
[CYCLE.md](CYCLE.md) to bound the first-nine-row waste:
$7W_{<9}\ge583-4I\ge583-4r$. The following integral bounds result.

|class|max $b$|max $W$|min $W_{<9}$|wall budget|$g$|cutoff $w_*$|
|---|---:|---:|---:|---:|---:|---:|
|H7|2|114|80|34|28|38|
|V9|0|117|79|38|24|34|

This use of the first cycle lemma gives a scalar inequality in the
original coordinates. No preferred tangent origin is retained.

## 2. Last-missing-anchor exclusion, with two quartets allowed

Suppose $d\ge w_*$. Put the missing anchor at $(0,0)$ in relative
coordinates, so physical depth is $d+x$. Set apart one standard
copy at each relative depth $x\ge1$. Let $L=6$ in H or $L=3$
in V. As in [EXTRA.md, §2](EXTRA.md), require coverage on
$[-g,L]$ and charge overlaps on $[-g,15]$. These rows begin at
physical depth at least $d-g\ge10$, disjoint from the front waste.
**All** $r$ singleton occurrences are allowed in the wall test.
A singleton can meet both regions but the individual target charges
in the two regions do not overlap.

For $L+2\le k\le g+6$, eligible bars outside the set-apart tail
are those at relative depths $x\ge L+3-k$, and bars of the standard
orientation at $-k\le x<0$ with tangent $ax+h$ modulo 46, for
one common phase $h$. Singletons at $x\ge L+3-k$ are eligible.
Forbid $k+1-q$ eligible bars together with $4q$ eligible singleton
occurrences, for $q=0,1,2$ whenever available. This is equivalent
to comparing the number of depth-eligible bars plus the largest
common-phase count among the remaining eligible bars plus the
eligible singleton count divided by four and rounded down against
$k+1$.

Indeed, remove exactly the listed occurrences and one set-apart
occurrence at each relative depth $x\ge1$, leaving any other
copies untouched. Install one shifted tail anchor in phase $h$ at
every relative depth from $-k$ onwards. These have physical depth
at least $d-k\ge w_*-g-6=4$. The new tail covers every target at
relative depth at least $L-k$, since omitted anchors reach at most
$L-k-1$. This protects all hits of depth-eligible groups and of
the old set-apart tail, which reaches no shallower than $-2\ge
L-k$. Any other removed bar is reinstalled at its original
position, so coverage is global even if some groups were repeated.

Split $q$ untouched edge-reaching bars into their four singleton
centers each. There are always enough: each singleton hits at
most three of the 46 edge sites; even nine hit at most 27. The
remaining 19 sites require at least two bars since each four-bar
hits at most $4\cdot3=12$ edge sites. Their anchor depths are at
most three, untouched by this surgery. Splitting preserves the
center occurrences of these bars and coverage, and restores exactly
the $4q$ singleton occurrences removed. The number of bar occurrences
removed below a far cut $N$, including the splits, is
$$
        (k+1-q)+(N-d-1)+q=N-d+k,
$$
exactly the number installed. Both cut fluxes and the price are
unchanged. Translating the whole configuration by $-h$ restores
the prescribed phase, strictly improving the deepest missing depth.

The shifted-standard-bar plus endpoint-singleton regroupings and
the four-singleton regrouping from EXTRA also apply. In the first,
shift by one step along the missing bar in either direction and
supply the missing end; exchange these five centers for the missing
bar and the other endpoint as a singleton. This never requires
removing a fixed deeper standard bar: the H shifted inward one
step has tangent zero instead of the standard $-7$. In the second,
regroup the four centers of the missing bar and split an untouched
edge-reaching bar as above.

The [wall checker](critical_wall.cpp) uses exactly the recursion
of EXTRA, including all possible witness anchors $[-g-6,L+3]$
and the true self-or-exact-distance-three offsets. One deeper
standard copy per anchor through depth 18 suffices for the charged
rows. The initial deeper rows $L+1,\ldots,15$ are full. At a
deepest hole every hit strictly deeper is an overlap, justifying
the precomputed fee. Other overlaps are charged against the selected
union. The replacement tests can discard a partial branch because
they require only its exhibited groups. There are no search caches.
The [two negative checks](critical_wall.log) prove $d<w_*$.

## 3. Integer prices and the second cycle lemma

Set apart one standard group at each physical anchor depth from
$w_*$ on. Extra groups at greater depth remain allowed. The
remaining stock is at most $M=w_*+\max b$ bars and $r$ singletons.
Let $f$ denote the [integer array](critical_prices.txt), nonnegative
and zero outside physical depths $0,\ldots,e-1$, with $e=w_*+L$.
Each set-apart footprint has zero weight. Write $A$ for total
weight and $B,C$ for the maximum weight of a bar and singleton.
It suffices to check anchor depths through $e+2$, since later
anchors cannot reach positive weight.

|class|$M$|$A$|$B$|$C$|$R=MB+rC-A$|
|---|---:|---:|---:|---:|---:|
|H7|40|43,766,019|1,048,571|321,177|425,060|
|V9|34|37,991,040|1,048,569|319,708|537,678|

For each non-set-apart group $G$ write $F_G$ for its full true
footprint, $c(G)=B$ for a bar or $C$ for a singleton, and
$\lambda(G)=c(G)-f(F_G)\ge0$. Assign this residual to the last
tangent column of the full lifted footprint, i.e. anchor tangent
plus 6 for V or plus 3 for H or S, reduced modulo 46. For any
subfamily $U$ of the remaining groups put
$$
 q_y(U)=\sum_{G\in U:\ell(G)=y}\lambda(G)
        +\sum_{x\ge0}f(x,y)\max(\mu_U(x,y)-1,0),
$$
where $\mu_U$ counts groups at the target. In particular
$$
 \sum_y q_y(U)=\sum_{G\in U}c(G)-f\left(\bigcup_{G\in U}F_G\right).
$$
For the complete remaining family this is at most $R$, since
every positively weighted target is covered without the set-apart
groups. The $q_y$ are order-independent and coordinatewise
nondecreasing under addition, even when some groups coincide.

Apply the cycle lemma of CYCLE to these **new** charges with $R$
in place of 168. Some cut $h$ satisfies the prefix inequalities
$$
     P\sum_{y=0}^{k-1} q'_{y}(U)\le Rk
             \qquad(1\le k\le P) . \tag{2}
$$
This holds for the full remaining family and hence all its
subfamilies. The primes mean simultaneously rotating groups,
weights and tail: old column $y+h$ becomes column $y$, so
$f'(x,y)=f(x,y+h)$ and standard anchors have tangent $ax-h$.
The [terminal checker](critical_terminal.cpp) enumerates **all 46**
choices of $h$ and checks zero weight of the correspondingly
rotated prescribed tail. It neither assumes the price array is
rotation invariant nor fixes a cut from §1.

Alongside this deficit budget retain the true, unweighted waste
of $U$: exterior hits plus $\max(\mu_U-1,0)$ at physical targets.
This is also monotone and at most 114 or 117 for any subfamily of
a putative solution. The two budgets are simultaneous necessary
tests, **not added**. At the terminal we start afresh from the
whole waste budget; no previous wall or front charge is subtracted.

## 4. Closing the terminal

Only demand coverage of physical depths 0 through 17.
Set-apart bars cannot reach them. Every possible witness has
anchor depth 0 through 20, and all its nonnegative hits lie at
depth at most 26. The checker represents a column by 27 bits.
The empty initial subfamily permits every placement crossing
the cut; selecting it writes both sides of the wrap at once.

1. For the first nine rows take the least column $j$ containing
   a hole and then its least missing depth. Order its witnesses
   by a lower bound on their price increment through column $j$:
   the residual if assigned by then, plus the weight of hits in
   earlier columns in rows 0 through 8 and already guaranteed hits
   in the same column at smaller depths. These are overlaps.
   For surviving candidates compute the actual increments in all
   27 rows, check (2) for every prefix, and charge true waste.
   Out-of-stock placements are disallowed.
2. Once the front is full, continue each surviving branch until
   all 18 rows are full, still taking holes column first. The code
   now drops the separate prefix restrictions but retains the
   running **total** deficit and waste, together with the stocks.
   Each further group costs its residual plus the weight of its
   hits already covered, and contributes its exterior count plus
   its number of already covered physical hits to waste.

Any true completion in the chosen rotation supplies a witness
at each hole; each chosen subfamily passes both budgets and the
first-stage prefix tests. Thus failure of this weaker problem
is sufficient. The [full log](critical_terminal.log) reports
1,213,292 first-stage nodes and no extension nodes for H7, and
49,795,454 first-stage and 706,309 extension nodes for V9.
No admissible branch covers all 18 rows. There is no node limit,
memoization or numerical feasibility decision. This rules out
$s<10$, and $s\equiv1\pmod4$ forces $s\ge13$ in both classes.

The upper examples simply split one bar of the earlier H3 and
V5 constructions into four singleton occurrences. The
[direct checker](critical_witness.py) verifies disjoint centers,
the true offsets, agreement with the tail and respectively
$(w,K)=(4,29),(3,25)$; see [output](critical_witness.log).

## 5. A concrete obstruction to stopping at nine rows

For V9 with the width-34 weights at shift zero,
[this explicit family](critical_obstruction.py) of 14 bars and two
singleton groups covers all 414 front targets with disjoint centers.
It passes every price prefix, with waste 112 and price 520,664,
leaving 17,014. But target $(10,37)$ is missing. Among its 105
possible witness placements the cheapest adds 148,301, already
too much. Requiring the waste budget as well raises this to
210,102. This is a **nonextendible branch**, not a side construction;
see the [check](critical_obstruction.log).

## Reproduction

Run the earlier referenced checks and then:

```sh
for x in wall terminal; do
  g++ -O3 -march=native -std=c++17 -Wall -Wextra -pedantic critical_$x.cpp -o critical_$x
done
./critical_wall > wall.replay
cmp wall.replay critical_wall.log
./critical_terminal < critical_prices.txt > terminal.replay
cmp terminal.replay critical_terminal.log
for x in witness obstruction; do
  python -I -S -B critical_$x.py > $x.replay
  cmp $x.replay critical_$x.log
done
```

[Optional price-discovery script](critical_discovery.py) ·
[Numerical log](critical_discovery.log). The proof uses the
archived integers, not a floating-point solver's status.

See also the [separate proof audit and exact replay](CRITICAL-REVIEW.md).

A [second independent review](../../../../verification/002-exact-distance-domination/REVIEW-CRITICAL.md) separately checks residues, geometric replacements, every shifted price array, and the explicit blocked extension.
