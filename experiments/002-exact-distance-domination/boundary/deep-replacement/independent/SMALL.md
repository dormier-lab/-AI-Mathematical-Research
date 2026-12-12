# Small local certificates without a frontier search

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the block argument and reran the integer checks, reproducing the saved output. These are alternate lower bounds for the
same prescribed-bulk models as **frontier.py**. They need no assumption on
the period of the new centers. Run **python -I -S -B small.py**; the file
contains all integer tables. Upper bounds are witnessed separately by
**WITNESS** in **frontier.py**.

Use normalized coordinates $(d,j)$ and the same two choices $(a,b)$ as
in the main note. Write $C(x)$ for the set of allowable charged centers
covering target $x$, using only offsets of norm 3 or 0. For every listed
target the retained bulk has no witness. Each lower bound below uses
a block $c\le j<c+46$ containing **every possible charged witness** of
the listed targets. Repeat these blocks at shifts $46k$ for every
integer $k$. They are disjoint, so integrality may be applied block by
block even to a completely nonperiodic placement.

## Add-only: an elementary obstruction

Take $c=0$. For $(7,1)$ the following ten holes have disjoint witness
sets: at $j=6,13,21,28,35,42$ take respectively depths
$\{1\},\{0,1\},\{1,2\},\{0,1\},\{0,1\},\{0\}$. Different columns are
at least seven apart, while adjacent sites cannot share a witness:
equal-distance-three witnesses are excluded by bipartiteness, and the
zero offset cannot cover an adjacent site.

For $(1,7)$ take these three groups of holes (inclusive intervals):

| Group | $d=0$ | $d=1$ | $d=2$ |
| --- | --- | --- | --- |
| I | 7–10 | | |
| II | 19–24 | 20–23 | |
| III | 31–38 | 32–37 | 33–36 |

Distinct groups are more than six columns apart. A center at depth $e$
can hit target row $d$ only at the two tangential displacements
$\pm(3-|e-d|)$ when $|e-d|\le3$, counting a repeated displacement just
once and also allowing displacement zero when $e=d$. Consequently:

* A center hits at most two of the four holes of I.
* It hits at most three of the ten holes of II. At $e=1$ hitting two
  in row 0 requires $j=21$ or $22$, whereas hitting two in row 1
  requires $j=20$ or $23$. Other depths give the bound directly.
* In III only $(0,34)$ and $(0,35)$ hit more than five of the eighteen
  holes; each hits seven. At depth 0 all three rows can attain their
  maxima only at those columns, and outside them row 0 contributes at
  most two while rows 1 and 2 contribute at most one each. At depth
  1 the row bounds are $2,2,1$. At depth 2 the row bounds are $2,2,2$
  but two hits in row 1 require $j=34$ or $35$ and two in row 2 require
  $j=33$ or $36$. Deeper centers hit at most five. Thus three centers
  would have to include both exceptional ones, since $7+5+5<18$.
  Both miss the adjacent pair $(1,34),(1,35)$, which cannot share a
  witness.

The three groups therefore require at least $2+4+4=10$ additions.
This proof does not rely on any set-cover enumeration.

## One and two replaceable layers

For one layer the unit-weight target lists from the earlier
**layer-replacement/dual.json** already give 15 and 17 disjoint witness
sets, now placed in blocks starting at $c=5$ and $1$, respectively.
For two layers and $(1,7)$ take the earlier weights multiplied by six,
with representatives in the block $c=28$. Their total is 109 and every
center receives load at most six, whence at least $\lceil109/6\rceil=19$
centers in each block. This rounding uses the special cut, not just
periodicity of the dual weights.

For two layers and $(7,1)$ take $c=32$. In addition to singleton demands
use the two triples
\[
  \{(0,53),(1,52),(2,54)\},\qquad
  \{(0,60),(1,61),(2,59)\}.
\]
Within either triple $T$, no single center covers all three targets.
Hence at least two centers in $\bigcup_{x\in T} C(x)$ are necessary.
Assign weight two to each such inequality. Assign singleton weights
as follows, writing $j:q$ for weight $q$ at target $(d,j)$.

| Depth | Columns and weights |
| --- | --- |
| 0 | 35:4, 42:4, 61:2, 63:1, 72:4, 73:4, 74:4 |
| 1 | 35:4, 52:2, 53:1, 54:2, 59:1, 61:1, 66:1 |
| 2 | 45:4, 52:2, 60:1, 61:1, 66:1, 67:3 |
| 3 | 40:4, 47:4, 67:3 |
| 4 | 53:3, 60:4 |

For a triple, count its weight only once at each member of the union
of witness sets. Direct substitution yields load at most four at every
center. Summing gives $4\#\text{centers}\ge65+2\cdot2+2\cdot2=73$,
again requiring at least 19. The two triple inequalities and their
weights were found by numerical search; the integer checks in
**small.py** verify them directly, independently of any solver.

The above checks concern only add-only and widths 1 and 2. They
are not intended to justify larger widths or arbitrary bulk patterns.

