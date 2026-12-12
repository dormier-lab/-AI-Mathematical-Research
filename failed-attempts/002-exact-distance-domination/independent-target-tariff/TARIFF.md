# Failed route: separate prices for uncovered targets

**Status: AI-REVIEWED, not formally verified.** This is an obstruction
to a specific relaxation, not to the underlying conjecture. It
explains why it helps to keep the 13 targets of an exceptional center
coupled, as in [TWO.md](../../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/TWO.md).

Consider the following attempt to extend the nine-layer mixed-bar
potential. For a tangentially periodic partial set of H and V
four-bars, let $C$ be the sum of their footprint sizes in $x<9$
(including negative depths), and let $h_i$ count targets left
uncovered at depth $i$, $0\le i<9$. Seek fixed nonnegative prices
$z_i$ such that at every period $p=46m$,
$$
 C+\sum_{i=0}^8 z_i h_i\ge497p/46. \tag{1}
$$
This is the nine-layer bound with independently purchasable holes.
To absorb a true singleton at depth $d$, denote its footprint counts
on these rows by $n_i(d)$ and its full bill in $x<9$ by $c(d)$.
A uniform surcharge $b$ by this method requires
$$
 \sum_i n_i(d) z_i\le c(d)+b. \tag{2}
$$
Then covering all holes by $I$ singletons gives
$W_{<9}+bI\ge83m$. But **(1) and (2) force**
$$
 b\ge4543/414>10.
$$
The marked-block discount of one cannot be recovered in this
particular independent-target model.

Use $(d,j)$ for the minimum-coordinate endpoint of a bar. The five
patterns below are partial, not globally feasible covers. An indicated
period $r$ may be repeated to a multiple of 46; divide by the number
of repetitions. Each bar contributes the number of actual footprint
sites in $x<9$ before projection; even for $r<10$ do not merge two
incidences at the same residue. For uncovered targets we do count
distinct residues. Their centers are disjoint, including periodically.

|multiplier|$r$|bars|$497r/46-C$|nonzero holes|
|---:|---:|---|---:|---|
|46|14|V(0,8), V(3,1), V(6,8), V(10,0), H(10,5)|75/23|$h_7=1$|
|54|7|H(0,0), H(7,4)|305/46|$h_4=h_5=h_6=1$|
|16|9|V(7,1), H(0,7)|701/46|$h_0=h_1=h_2=h_3=2$, $h_8=1$|
|6|13|V(0,3), V(7,3), H(2,11)|573/46|$h_3=h_4=2$, $h_8=4$|
|1|8|V(1,1), V(7,5)|102/23|$h_3=h_5=2$|

The weighted sum of the five hole vectors is
$(32,32,32,46,66,56,54,46,40)$. It is
$16n(2)+14n(6)+6n(7)-16e_2$, with $e_2$ the unit vector at
depth two. Apply (1), use $z_2\ge0$, and apply (2) for the three
indicated depths, where $c(2)=13,c(6)=12,c(7)=10$. This gives
$$
 36b\ge
 46\frac{75}{23}+54\frac{305}{46}
 +16\frac{701}{46}+6\frac{573}{46}+\frac{102}{23}
 -16\cdot13-14\cdot12-6\cdot10,
$$
the claimed bound. The [checker](tariff_obstruction.py) reconstructs
all footprints and verifies the rational combination from scratch;
see [log](tariff_obstruction.log). Run with
`python -I -S -B tariff_obstruction.py`. The finite examples and
multipliers were discovered by searching partial covers and a small
dual LP. No claim concerns a method that retains the joint incidence
pattern, imposes extendibility, or treats period 46 alone.

The coordinator independently replayed the five configurations and checked the nonnegative rational combination. This is a verified obstruction to the proposed pricing relaxation, not to the underlying mathematical conjecture.
