# Finite-square upper bound: a wider, sparse corner search

**Status: AI-REVIEWED, not formally verified.** The coordinator reviewed the corner-to-square transfer and reproduced the complete verification log byte for byte. This is a uniform
constructive improvement. **Update:** [the independently replayed side-27 certificate](n27.py), with [log](n27.log), gives 82 centers and removes the exception; the subtractive constant is **90 for every $n\ge24$**. The unchanged larger verifier below retains its original finite witness for side 27.

It does **not** settle the optimal linear
term for unrestricted squares or claim any particular square is optimal.

For every $n\ge24$,
$$
\gamma_{=3}(P_n\square P_n)
 \le \left\lfloor\frac{2n^2+20n-89}{23}\right\rfloor.
$$
One may use **90** instead of 89 for every $n\ge24$ other than $27$.
In particular the bound applies with 90 for every $n\ge28$.
At $n=51$ we now use 266 centers, compared with 268 for the earlier
nine-by-nine repair and 267 for the ten-by-ten version. The original
sharp constant 54 on the larger range $n\ge5$ is unaffected.

## Geometric construction

Use the bulk from [Das, Das and Sadhukhan, §4](https://arxiv.org/html/2607.29648v2#S4)
and the two side tables $L,B$ from the project's earlier `square.py`
and `ten.py` certificates. With the new phase $t=\text{PHASE}[n\bmod46]$
put $r=x+7y-t\bmod46$. Include $r\in S=\{0,7,14,21\}$,
$r\in L_x$ and $r\in B_y$, with rows outside $0,1,2,3$ empty.
On the right and top include $21-r\in L_{n-1-x}$ and
$21-r\in B_{n-1-y}$. These rules are used outside four corners.

For $n\ge46$, replace **all** assignments in each $20\times20$
corner window with the corresponding mask in `twenty.py`. For the
corner $(a,b)$ with inward coordinate signs $\sigma,\tau$, write
$(x,y)=(a+\sigma i,b+\tau j)$ and $s=\sigma\tau$. Start with
$p=a+7b-t$ and if $\sigma=-1$ replace $p$ with $21-p$, all modulo
46. Bit $20i+j$ of `MASKS[s][p]` now determines membership for
$0\le i,j<20$. Outside the window, the local vertical-side residue
is $q=p+i+7sj$ and the horizontal-side residue is $q$ when $s=1$
and $21-q$ otherwise. Both describe the same bulk since $21-S=S$.

## Verification

A selected site covers itself and the twelve offsets of Manhattan
norm 3, not the intervening points. The integer checker tests every
bulk residue and every residue at depths 0,1,2 of both half-planes.
Hence away from corner effects the initial assignments suffice.
For each sign and phase it tests the full quadrant block $[0,22]^2$,
using the supplied mask inside $[0,19]^2$ and the side and bulk rules
elsewhere. This covers all targets affected by a change in the window,
since $19+3=22$. An inspected witness has both coordinates at most
$22+3=25$, short of an opposite window beginning at $n-20\ge26$.
This justifies simultaneous use in every square with $n\ge46$.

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
 2n^2+20n-23C(n)\ \text{is 46-periodic for } n\ge46.
$$
The checker reconstructs and tests every square of sides 46 through
91 in full. The minimum periodic margin is 90, at $n=63$ in this
range. For $24\le n\le45$ it instead tests literal finite witnesses
with bit $nx+y$ for site $(x,y)$, without any separation argument.
Their minimum margin is 89 at $n=27$, all others at least 101.

## Discovery and replay

The point of the wider search is to let the two sides adapt near
a corner without solving a full $20^2$-variable set cover. At each
sign and phase we tried full windows of widths 10, 11, 12, 13 and a
window of width 20 in which only
$$
 \max(i,j)<10\quad\text{or}\quad\min(i,j)<5
$$
was adjustable. The latter is a ten-by-ten hub with two thin arms;
all other positions remain fixed at the bulk and side assignments.
In each case minimize the number of adjustable sites selected, with
one covering constraint for each target up to three steps beyond
the window without a fixed witness. Discovery used SciPy 1.17.0
`milp` / HiGHS, one solver thread and two parallel workers, per-case
limits 0.5, 0.7, 0.9, 1.3, 1.3 seconds respectively. Some searches
timed out. Only explicit feasible choices are needed; the verifier
makes no reference to solver status or claimed optimality.

Extend every choice to width 20 with the unchanged assignments,
retain the cheapest found for each sign and phase, and enumerate all
46 phases per square residue. For smaller squares separately clip
available masks to their nearest-corner quadrants, try combinations,
and retain witnesses passing the full-square test. All final masks
are literal in the checker, independent of discovery software.

```sh
python -I -S -B twenty.py > replay.log
cmp replay.log twenty.log
```

Python 3.8+ with assertions enabled suffices; no solver, file inputs,
or non-standard dependencies are needed.

