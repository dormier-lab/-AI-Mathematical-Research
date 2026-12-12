# When a boundary cost and an interface cost can be combined

**Status: UNVERIFIED by a separate reviewer.** This note depends on the
arbitrary-center wall estimate in `WALL.md`. It explains both the
valid gluing implication and its limitation. No unrestricted boundary
optimality is claimed.

Use the cylinder of tangential period $p=46q$ and the half-plane
$x\ge0$. Let $D$ be any exact-distance-three dominating set there,
eventually equal to pure lattice $B$. For a slab $I$ in the normal
coordinate, $X(I)$ means the number of centers of $D$ in $I$ per
period minus $4q|I|$. Write $K=X([0,\infty))$, understood as a
finite sum of layer excesses. Let $A$ be any other pure lattice
(also allow $A=B$). Write
$$
 M(I)=\#((A\setminus D)\cap I),\qquad
 E(I)=\#((D\setminus A)\cap I),
$$
with the same convention of one tangential period, so $X=E-M$.

Let $w_0$ be a width already certified to require excess at least
$10q$ when the remaining half-plane is a single pure lattice, with
no restrictions on the modified band. Width eight from the adjacent
side certificate suffices. Indeed one can repeat the arbitrary
period-$p$ band for arbitrarily many periods and divide out the
bounded endpoint error of the side lower bound. Let $\omega(A,B)$
be 0 for identical types, $\lceil p/529\rceil$ for different
orientations and $\lceil p/621\rceil$ for other distinct types, as
in `WALL.md`. **Only the arbitrary-center column** of that result
is being used.

## Two cuts, not an assumption of additivity

Choose $6\le b\le w_0$ and $a\ge0$, with no required order between
the cuts. Form:

1. A half-plane retaining $D$ at $0\le x<b$, using $A$ at $x\ge b$.
   Add the missing centers of $A$ in $[b-6,b)$.
2. A full-cylinder wall retaining $D$ at $x\ge a$, using $A$ at
   $x<a$. Add the missing centers of $A$ in $[a,a+6)$.

For (1), targets with $x\le b-4$ keep their original witnesses.
Every other target has its entire possible witness neighborhood
in $x\ge b-6$, where all of $A$ is now present. For (2), targets
with $x\ge a+3$ keep their witnesses and every other target has
its neighborhood in $x<a+6$. These arguments use actual offsets;
they never replace distance exactly three by distance at most three.

The two new excesses are
$$
 K_L=X([0,b))+M([b-6,b)),\qquad
 K_R=X([a,\infty))+M([a,a+6)).
$$
Therefore
$$
 K\ \ge\ 10q+\omega(A,B)
 -\underbrace{\big[X([a,b))+M([b-6,b))+M([a,a+6))\big]}_{\Delta}.
$$
When $b<a$, the first term in brackets means $-X([b,a))$.
The two additions can also be reduced independently to any smaller
subsets sufficient to restore the respective domination conditions;
then replace each $M$ by the actual number added. In particular,
if $K\le10q-s$ for $s>0$ then **every** such choice has
$\Delta\ge s+\omega(A,B)$.

Two special cases isolate the geometric content.

* With $a=b-6$, the correction is exactly the Hamming distance
  $E([a,b))+M([a,b))$ on the six-layer collar. In particular a
  perfect collar of a different phase gives a strict extra cost.
  If that collar is perfect, the half-plane agrees with $A$ already
  from layer $a$ onwards, so $a\le w_0$ suffices even when $b>w_0$.
* With $a=b$, the correction is only $M([b-6,b+6))$: extras need
  not be charged. An improved repair must omit at least
  $s+\omega(A,B)$ centers of **each** alternative pure lattice
  somewhere within this twelve-layer interval.

## What remains open

A true attached transition need not contain any inexpensive switch
to a pure lattice near the edge. The positive wall theorem only
covers a configuration **after** it has been extended through the
missing side. There is no universal upper bound here on the price
of that extension by $\omega(A,B)$. For example, two vertical
lattices with the same handedness and phases differing by 1 have
disjoint center residues $\{0,7,14,21\}$ and $\{1,8,15,22\}$.
On six layers of one, the raw Hamming correction for the other is
$48q$; this illustrates the possible loss in the displayed estimate,
not a lower bound on the best repair cost. The argument rules out
a cheap **separated** interface as the source of improvement, but
does not eliminate a boundary and a transition sharing the same
distorted sites. Proving that some inexpensive cut always exists,
or constructing a beneficial attached transition, is still needed.

