# The sharp H price with four exceptional centers

**Status: AI-REVIEWED, not formally verified.** Restricted
computer-assisted result, not a proof of the unrestricted side inequality.

At period 46 and arbitrary finite depth, suppose the selected centers
admit a periodic partition into straight four-bars of either orientation
and **exactly four** singleton groups, and the tail is H (normal to
the side). Then the exact minimum of $s=K-4w$ is **10**.

## Lower bound using the earlier certificates

Apply the multiset relaxation and canonical minimization of
[HTHREE.md, §§1–3](HTHREE.md), now with four singleton occurrences.
The phase-changing replacement preserves each singleton and the
shift-by-one regrouping preserves their number, so both canonical
exclusions remain valid. They are applied after minimizing and before
drawing conclusions about the resulting number $I$ of singleton
occurrences at depths 0 through 11.

With $N+b$ bar anchors before a far cut, the same H fluxes give
$$
 s=4b+4-6=4b-2,\qquad
 W=46b+4\cdot13-69=46b-17 .
$$
Thus $s<10$ implies $s\le6,b\le2,W\le75$. The front estimates of
[THREE.md](THREE.md) (with the multiplicity convention of
[HTHREE.md](HTHREE.md)) eliminate $I=0,1$ outright. For $I=4$,
mark just one occurrence and leave the other three ordinary in
[TWO.md, (2)](TWO.md), giving $W_{<9}\ge83-1-3\cdot23=13$.

Use these parameters for the three remaining cases. The last two
columns are the previously checked upper bounds on local overcoverage
and local singleton count.

|$I$|front at least|remaining at most|$w_*$|$g$|checked budget|checked singletons|
|---|---:|---:|---:|---:|---:|---:|
|2|59|16|53|16|26|3|
|3|40|35|53|38|49|1|
|4|13|62|65|50|68|0|

If a deepest missing standard anchor had depth $d\ge w_*$, the whole
charged window would be at depth at least $d-g\ge15$. It therefore
sees at most $4-I$ singleton groups, no more than the last column.
All hypotheses of the corresponding existing
[wall check](hthree_wall.cpp) hold, and no such canonical witness
exists. In particular one standard H at every depth from $w_*$
onwards is guaranteed, with extra groups still permitted.

Use the width-53 and width-65 [integer price tables](hthree_prices.txt)
from [HTHREE.md, §4](HTHREE.md). In its notation the deficit budget
is now
$$
 R=(w_*+2)B+IC+(4-I)D-A .
$$
For $I=2,3$ use the same width-53 weights (originally found for
two front singleton occurrences); their caps are verified for every
placement regardless of how the weights were found. For $I=4$ use
width 65. In order $I=2,3,4$ the budgets are
$-400027,-439475,-505477$. Each is strictly negative. No terminal
branching is needed.

## Attainment

Retain the H anchors $(d,-7d\bmod46)$ for $d\ge3$ and add
$$
\begin{aligned}
 &V(0,21),V(1,13),V(1,30),H(0,0),H(0,7),H(1,39),\\
 &S(0,39),S(3,32),S(4,32),S(5,32).
\end{aligned}
$$
This has center repair width 6 and $K=34$. The
[checker](hfour_fixed.py) verifies the three integer deficits and
the positive witness, including disjoint centers, exact singleton
count, the actual tail, and all 414 targets at depths 0 through 8
using self or Manhattan distance exactly three. Higher targets
see only the pure tail. Run the linked earlier checks and then

```sh
python -I -S -B hfour_fixed.py > hfour.replay
cmp hfour.replay hfour_fixed.log
```

[Verification log](hfour_fixed.log) ·
[Optional search](hfour_search.py) · [Search log](hfour_search.log).
The width in the search log is the first retained anchor depth, not
the selected-center repair width.

The coordinator independently replayed the exact Python checker, matching the log, and checked the three reuse conditions and budget arithmetic. The strip-potential worker was GPT-6.3 Astra (persistent).
