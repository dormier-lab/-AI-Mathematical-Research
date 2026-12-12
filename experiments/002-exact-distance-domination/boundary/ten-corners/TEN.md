# A uniform finite-square upper bound by ten-by-ten corner replacement

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the local-to-global transfer and reproduced the complete verification log byte for byte. This is a constructive
upper bound, not an optimality claim. It sharpens the previous
nine-by-nine repair constant 58 on the same range $n\ge24$:
$$
\gamma_{=3}(P_n\square P_n)
\ \le\ \left\lfloor\frac{2n^2+20n-67}{23}\right\rfloor
\qquad (n\ge24).
$$
For example, the former worst residue $n=51\bmod 46$ has a witness
of size 267 at $n=51$, compared with 268 before. We keep the original
project certificate for $5\le n<24$; no claim is made to improve its
sharp constant 54 over the full range $n\ge5$.

## Construction

The bulk pattern is due to [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4).
The side tables and corner-coordinate convention are from the
project's earlier `square.py` construction. We use its two side tables,
but replace the corner windows, their masks and the phase choices.
All 92 new masks and the full 46-entry phase table are literal data in
`ten.py`. All arithmetic on residues below is modulo 46.

On the ordinary square $[0,n-1]^2$ set $t=\text{PHASE}[n\bmod46]$ and
$r=x+7y-t$. Include the bulk residues $S=\{0,7,14,21\}$ and also:

| Depth $d$ | Left: $r\in L_d$ | Bottom: $r\in B_d$ |
|---:|---|---|
|0|2,8,9,15|13,15,22,23,32,39|
|1|3,9,10,16|32,37,39|
|2|12,19|none|
|3|none|28|

The right and top use $21-r$ and the same respective tables.
Each side thus contributes ten additional centers per complete
46-position segment, before corner corrections.

At corner $(a,b)$ with inward coordinate signs $\sigma,\tau$ write
$(x,y)=(a+\sigma i,b+\tau j)$ and $s=\sigma\tau$. Start with
$p=a+7b-t$; if $\sigma=-1$, replace $p$ by $21-p$. Within
$0\le i,j<10$ overwrite **all** selections by bit $10i+j$ of
`MASKS[s][p]`. Outside, the two local side residues are $q=p+i+7sj$
for the vertical side and either $q$ or $21-q$ for the horizontal
side according as $s=1$ or $-1$. This coordinate change preserves
the bulk because $21-S=S$.

## Why this covers every size

A center covers itself and the twelve offsets of Manhattan norm 3.
The checker tests all 46 bulk residues and every residue at each
depth $0,1,2$ of both half-planes, so outside the corners the initial
assignment is valid. In each quadrant it then checks every target
in $[0,12]^2$ against the corresponding corner mask and adjacent side
rules. This includes every possible target affected by the overwrite:
$9+3=12$. Each witness inspected has coordinates at most $12+3=15$,
while the opposite window begins at depth $n-10\ge16$ for $n\ge26$.
Thus these checks apply to the simultaneous replacements. The two
smaller sizes 24 and 25 are checked separately in their entirety;
no separation of influence is assumed there.

Let $C(n)$ be the constructed cardinality. When increasing $n$ by
46 at fixed residue, the bulk adds $4n+4(n+46)$ centers: each new
46-strip contains four per transverse position since 1 and 7 are
units modulo 46. The side tables add $4\cdot10$ more, counting
multiplicity. Each table is disjoint from the bulk at that depth.
Any overlap between sides is inside the windows. The removed
multiplicities and inserted window counts are the same for $n$ and
$n+46$ because they depend only on $n\bmod46$. Hence
$$
 C(n+46)-C(n)=8n+224,\qquad
 2n^2+20n-23C(n)\ \text{is 46-periodic}.
$$
The integer checker verifies the **entire** squares from 24 through 71,
including all 46 representatives 26 through 71. It prints $n$, phase,
cardinality and margin for each. The minimum margin is 67 at $n=63$.
This proves the stated inequality without a solver optimality claim.

## Reproduction

```sh
python -I -S -B ten.py > replay.log
cmp replay.log ten.log
```

Python 3.8+ with assertions enabled suffices, with no external data
or dependencies. Discovery used SciPy 1.17.0 `milp` / HiGHS for 92
quadrant covers, one per $(s,p)$: 100 binary site variables, minimize
their sum, with one covering row for each of the $13^2$ targets not
already hit outside the window. The time limit was 0.5 seconds per
instance, one solver thread per instance, two parallel workers.
Incumbents were sufficient and some searches timed out. For each
residue the phase was selected by enumerating the counts for all
46 phases. The verification does not call or trust the optimizer.

