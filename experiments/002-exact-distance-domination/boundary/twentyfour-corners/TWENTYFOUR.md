# Uniform bound with a 24-by-24 corner certificate

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the all-size stitching and replayed the exact certificate, matching its complete log byte for byte. This is a finite
constructive bound, not an optimality claim. For every $n\ge24$,
$$
\gamma_{=3}(P_n\square P_n)
 \le \left\lfloor\frac{2n^2+20n-101}{23}\right\rfloor.
$$
Compared with the project's earlier uniform 58 bound this saves one
or two centers at **every** $n\ge24$. The unrestricted optimal
linear coefficient is not determined.

## Certificate

`twentyfour.py` contains every input as a literal. For $24\le n<54$,
bit $nx+y$ of `SMALL[n]` selects $(x,y)$, with $0\le x,y<n$. Each of
these thirty ordinary finite squares is tested in full. In particular
the $n=27$ board uses 82 centers.

For $n\ge54$ use the bulk of
[Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4)
and the two side tables $L,B$ from the project's earlier `square.py`
and `ten.py` certificates. With phase $t=\text{PHASE}[n\bmod46]$
put $r=x+7y-t\bmod46$. Include $r\in S=\{0,7,14,21\}$,
$r\in L_x$ and $r\in B_y$, with rows outside $0,1,2,3$ empty.
On the right and top include $21-r\in L_{n-1-x}$ and
$21-r\in B_{n-1-y}$. These rules are used outside four corners.

Overwrite **all** assignments in the four $24\times24$ windows.
At corner $(a,b)$ with inward coordinate signs $\sigma,\tau$, write
$(x,y)=(a+\sigma i,b+\tau j)$ and $s=\sigma\tau$. Start with
$p=a+7b-t$; if $\sigma=-1$, replace $p$ with $21-p$, all modulo
46. Bit $24i+j$ of `MASKS[s][p]` determines membership for
$0\le i,j<24$. Outside the window, the local vertical-side residue
is $q=p+i+7sj$, and the horizontal-side residue is $q$ when $s=1$
and $21-q$ otherwise. Both describe the same bulk since $21-S=S$.

## Why this proves every size

A center covers itself and the twelve offsets of Manhattan norm 3.
The checker tests every bulk residue and every residue at depths
0,1,2 of both half-planes. Hence away from corner effects the
initial assignments suffice. For every sign and phase, it tests
all targets in the quadrant block $[0,26]^2$ against the supplied
mask and the adjacent side and bulk rules. This includes every
possible target affected by the overwrite, since $23+3=26$.
Every inspected witness has coordinates at most $26+3=29$; an
opposite window starts at depth $n-24\ge30$. This justifies
simultaneous use for every $n\ge54$.

Increasing $n$ by 46 fixes the phase and all corner masks. The bulk
contributes another $4n+4(n+46)$ centers by adding a strip of columns
and then a strip of rows; 1 and 7 are units modulo 46. Each side
adds 10 more centers, counting with multiplicity before the window
overwrites. The tables are disjoint from the bulk and overlaps of
adjacent sides lie in the windows. The removed multiplicities and
inserted counts depend only on $n\bmod46$. Thus for the size $C(n)$
of this construction,
$$
 C(n+46)-C(n)=8n+224,\qquad
 2n^2+20n-23C(n)\ \text{is 46-periodic for } n\ge54.
$$
The checker reconstructs and tests every square of sides 54 through
99 in full, in addition to the smaller boards. The minimum margin is
101, attained at $n=26,33,79$ in the tested range. This proves the
bound without extrapolating from numerical convergence.

## Discovery versus proof

We extended the width-10 through width-13 square and width-20
thin-arm searches described in the project's twenty-by-twenty note.
All earlier feasible masks were extended with the unchanged assignments
outside their windows. We also tried adjustable sites with
$\max(i,j)<9$ or $\min(i,j)<4$ in a width-24 corner using
SciPy 1.17.0 `milp` / HiGHS, 1.3 seconds per instance, one thread
per solver, two workers. Timeouts and solver optimality are irrelevant:
only the feasible masks are used.

For the bottleneck residues, a weighted local search started one
center below the cheapest known mask cardinality. A move covers an
unmet target and removes another selected center; uncovered targets
gain weight over time. Short tabu intervals discourage immediately
undoing moves. On five corner types this found one-center savings:
$(-1,29),(-1,23),(1,38),(-1,26),(1,13)$. Discovery used RNG seed
4742, up to 7 restarts of 24,000 moves each per tested type. After
selecting the cheapest available mask for each sign and phase we
enumerated all 46 possible phases for each square residue. Smaller
boards use clipped quadrant combinations, except for the separately
searched 82-site board at $n=27$.

## Reproduction

```sh
python -I -S -B twentyfour.py > replay.log
cmp replay.log twentyfour.log
```

Python 3.8+ with assertions enabled suffices. **No discovery program,
solver, network, or external data** is required: verification is
entirely by the explicit witnesses and the counting and locality
argument above.

