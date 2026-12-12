# Twenty target obligations strengthen the arbitrary-depth test

**Status: AI-REVIEWED, not formally verified.** This is a supplement to
[the compact test](COMPACT13.md), using its allocation lemma, notation
and pure-tail flux calculation. For **exact** first-five-row mixtures
of the A and B blocks there, the following inequality holds at every
finite return depth:
$$
 \boxed{G\ \ge\ 85a_0+35b_0.}                                  \tag{1}
$$
This rules out a strict improvement whenever $2a_0\ge3b_0$, i.e.
at least 60 percent of the blocks are A. For $p=598$ it suffices to
have 28 of the 46 blocks of type A. The earlier linear test remains
useful for more general fronts. No claim is made for B-rich mixtures
or unrestricted access to the first five rows.

## 1. Keep the slack of each center

Use the new nonnegative array Q in **patch13.py** for the target
price $f$ in the first ten rows, with $f=6$ deeper and zero outside.
As before, $F(c)$ is the price of $c+T$, and $L(c)$ is the least
price of a legal three-token packet at $c$. Keep the doubled cost
$$
 b(c)=138-2F(c)+\mathbf1_{\{x_c\ge10\}}L(c).
$$
It is nonnegative at all depths at least five: the checker tests
depths 5 to 13, after which it is zero identically. The same
summation as (3) in COMPACT13.md, doubled, now gives
$$
 6G\ \ge\ -732p/13+\sum_{c\in D} b(c).
$$
Here $-732$ is twice the sum of $f-6$ over 13 columns and
$138=6\cdot23$. The terms from the initial five rows, including
this offset, contribute 360 in each A block and 60 in each B block.

## 2. A disjoint family of twenty-target tests

For each block origin $(0,13j)$ use the following target columns
relative to that origin:
$$
\begin{array}{c|l}
 \text{depth} &\text{columns}\\ \hline
 4&-1,0,2,3\\
 5&-2,0,1,2,4\\
 6&-2,-1,1,3,4\\
 7&-2,-1,0,2,3,4
\end{array}
$$
The first five rows serve none of these. This is checked for all
eight possible triples of neighboring block types, which suffice
because the footprint radius is three. Therefore the centers
serving them have depths 5 to 10 and lie within the **ordinary**
column interval $[-5,7]$ translated by $13j$. These 13-column
intervals partition the tangent; for a periodic strip take them
modulo $p$. No center can be charged by two tests.

There are 65 possible serving centers for the twenty targets.
For a subset $R$ of targets let $d(R)$ be the minimum cost of a
set of these centers covering it. Set $d(\varnothing)=0$.
For the lexicographically first target $t\in R$, symmetry of $T$
and the covering condition give
$$
 d(R)=\min_{c\in(t+T),\ x_c\ge5}
       \big[b(c)+d(R\setminus(c+T))\big].
$$
Every cover must use at least one such center; conversely adjoining
that center to a cover of the remainder works. Subsequent choices
cannot repeat a chosen center, since it meets no remaining target.
Unused centers have nonnegative cost. The exact integer recursion
visits 902 sets including the empty set and gives **150** at the full
set. Hence each block contributes at least 150 beyond its initial
five-row price, proving $6G\ge510a_0+210b_0$.

## Reproduction

Run **python -I -S -B patch13.py** next to **compact13.py** and compare
standard output with **patch13.log**. The latter source provides the
offsets and local lemma checks; this test has its own new target prices.
No solver participates in verification.

The optional **discover_patch13.py** uses a linear program with
per-center price lower bounds, alongside one variable per reachable
target set and one Bellman upper inequality per possible first move.
Maximizing the lower bound for a 3:2 mixture found prices with scale
three. The saved integer array, not the solver and not any numerical
optimality claim, is the input to the proof.

The project coordinator independently replayed the program and checked the disjoint column intervals, the nonnegative slack, and the set-cover recurrence. Output matches the saved log byte for byte.

A [second independent review](../../../../verification/002-exact-distance-domination/REVIEW-PATCH13.md) rebuilt the geometry and obtains the same optimum in 801 states using a different target ordering.
