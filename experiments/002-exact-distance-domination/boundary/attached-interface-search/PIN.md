# An exact 13-pin obstruction in a twelve-layer side repair

**Status: AI-REVIEWED, not formally verified.** The coordinator independently checked all eight branches, the complete periodic near-witness, and the block argument. Both exact replay outputs matched. This is an exact
conditional minimum. It does not settle arbitrary repairs. The
discovery search is not used as a lower-bound argument.

## The finite near-witness and the result

On the ordinary half-plane $x\ge0$, let $x$ be normal depth and $y$
tangential position. A selected site covers itself and sites at
Manhattan distance **exactly** three. Retain the
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4)
pattern $7x+y\bmod46\in\{0,7,14,21\}$ for $x\ge12$.
There are 48 bulk centers in twelve layers per 46 columns.
An improved side would need at most 57 centers per such period,
instead of the existing 58.

The twelve lists `ROWS` in `pin.py` give a periodic 57-center
**near**-witness. Their row index is $x$, and the entries are
$y\bmod46$. Its only uncovered site per period is $(0,35)$.
In particular it is **not** a counterexample. Adding any one of
the eight sites
$$
 (0,32),(0,35),(0,38),(1,33),(1,37),(2,34),(2,36),(3,35)
$$
per period repairs it. These are all the possible witnesses in
the half-plane, including the target itself.

**Proposition.** Retain just the following 13 selected positions
of this near-witness in a block:
$$
\begin{aligned}
 &(0,7),(0,15),(1,7),(1,9),(1,11),(1,18),(2,15),\\
 &(3,17),(5,11),(5,18),(6,11),(7,11),(8,11).
\end{aligned}
$$
In this list use the representative of each $y$ in $[12,57]$,
i.e. add 46 to residues below 12. The block is
$0\le x<12,\ 12\le y\le57$.
Any dominating set agreeing with the stated deep bulk and containing
these 13 sites must contain at least **58 centers** in that block.
There are no other restrictions on the 539 remaining positions,
nor on sites at depths below 12 outside the block. The eight explicit
repairs above attain 58. Thus arbitrary removals or additions cannot
reduce the count to 57 without deleting at least one of the 13 pins.

The proposition shifts by any multiple of 46 in $y$. It can be
summed over disjoint blocks. Even a nonperiodic arrangement retaining
these pins in each block cannot beat the side excess of 10 per 46
columns. An arrangement that discards some pins is not ruled out.

## Proof by small integer certificates

Only consider targets with $0\le x\le14$ and $15\le y\le54$.
Any possible center at depth below 12 serving such a target has
$12\le y\le57$. In particular no end effect, tangential wrap
or neighboring block can help at these targets. The target $(0,35)$
is among them. None of its eight possible witnesses is a pin or an
unchanged bulk site.

In turn force one of the eight witnesses $z$. This covers all cases,
including solutions using several. Remove targets already served by
a pin, by $z$, or by the fixed deep bulk. In each branch the file
`duals.json` gives nonnegative integer weights $w_t$ on the remaining
targets, in lexicographic order of their actual integer coordinates.
The verifier checks
$$
 \sum_{t\text{ served by }c} w_t\le10\,000
 \quad\text{for every site }c\text{ of the block},\qquad
 \sum_t w_t>430\,000.
$$
The smallest total among the eight certificates is 431,217. Any
additional centers must serve every remaining target at least once.
Summing the first inequalities over those centers gives a lower
bound of **44** additional centers by integrality. The total is
therefore at least $13+1+44=58$ in every branch.

For the upper witness, the checker verifies all 46 columns at depths
0 through 14 including all periodic translates of candidate centers.
At depths 15 and greater the whole witness neighborhood lies in the
deep bulk; all 46 bulk residues are tested. The lower proof, in
contrast, uses ordinary integer coordinates with no cyclic wrap.

## Reproduction

```sh
python -I -S -B pin.py > replay-pin.log
cmp replay-pin.log pin.log
```

`pin.py` and `duals.json` are sufficient for verification. The checker
uses the Python standard library and integer arithmetic only. The
near-witness was discovered in `loop.log`, row 34, by a weighted
local search. Pin selection used greedy removal with LP tests. The
optional `discover.py` regenerates dual weights with SciPy 1.17.0
(HiGHS) and downward rounding at scale 10,000. Different solver
versions may return different duals; a solver status is never
trusted. Regenerate in a copy if retaining byte-identical data matters.

