**Status: UNVERIFIED.** Reproducible negative search, not a proof of
the unrestricted density conjecture. This branch is included to document
the counterexample attempt, not as a premise of any general lower bound.

# Oblique-period search

We searched for a dominating set on the infinite lattice consisting of
$m\le20$ residue classes of a finite-index period lattice, at density
strictly below $2/23$. We used the known $1/12$ lower bound from
[Das, Das and Sadhukhan, §3](https://arxiv.org/html/2607.29648v2#S3)
to restrict the lattice index $n$ to $23m/2<n\le12m$.
A periodic lattice counterexample below $1/12$ would contradict their
bound because restriction to a square and addition of a width-three
boundary changes the density by only $O(1/\text{side length})$.

## Representation and scope

Every lattice under consideration has a basis $(a,0),(b,c)$ with
$a,c>0$, $ac=n$ and $0\le b<a$: choose the least positive horizontal
period and the least positive second coordinate of a period, reducing
the latter period's first coordinate modulo $a$. The program enumerates
all such triples. It projects the 13 offsets of the origin and its
exact distance-three ring into this quotient, **not** the points at
torus distance three. A set of cosets is valid exactly when the union
of its projected offset sets is the entire quotient, by lifting each
offset to the same fixed displacement on the infinite lattice.
Colliding offsets are counted once for coverage. A projected footprint
of size at most 11 cannot work since $n>11m$.

For an exact-search symmetry break, work in the expanded periodic set.
Write $T(u)$ for the 13-point footprint and $h(u)$ for the number of its
positions with coverage multiplicity at least two. The incidence argument
from §3 of the paper gives $\sum h\le2(13m-n)<3m$ per period. Thus
some selected point has $h\le2$. Translate it to the origin and use a
signed coordinate permutation to reduce to the following cases. Trying
all period lattices allows this last reduction even when it changes the
Hermite normal form.

| Case | Forced points in addition to the origin |
|---|---|
| 0 | $(\pm1,0),(0,\pm1)$ |
| 1 | $(2,0),(1,0)$ |
| 2 | $(4,0),(-1,0),(0,\pm1)$ |
| 3 | $(3,1),(-1,0),(0,-1)$ |

Indeed any omitted ordinary neighbour requires a witness at distance
two or four from the origin. Among these distances only displacements
of the forms $(2,0),(4,0),(3,1)$ up to symmetry have intersection of
size at most two with $T(0)$; each intersection has size two and its
vector sum is the displacement. This follows by testing the 12 ring
offsets directly. Hence either there is no selected displacement of
distance two or four (case 0), or there is exactly one, with all
neighbours it fails to cover forced as indicated. In the latter cases
all other selections at distance two, three, four or six are forbidden:
distance three would add the origin to the overlap and distance six
an axial point, while both intersection points already forced are
nonaxial. Exclusions are imposed on the quotient only after this
expanded-lattice reasoning. A forced coset with a forbidden lift
rejects that case.

## Exact recursion

With $q$ targets left, $r$ centres remaining and projected size $k$,
reject if $q>rk$. A candidate gaining fewer than $q-(r-1)k$ targets
cannot be in a completion. Zero-gain candidates can always be dropped
when searching for **at most** $m$ centres. If the sum of the $r$
largest remaining gains is below $q$, reject. Otherwise choose a target
with fewest available candidates and branch on the first candidate
covering it in the chosen order, forbidding earlier candidates in
subsequent branches. This partitions the completions and terminates.
No randomized heuristic, numerical optimization, or timeout is involved.

## Replay

GNU C++17 with libstdc++ bitset extensions, tested with g++ 14.2.0:

```sh
g++ -std=c++17 -Wall -O3 -march=native hnf.cpp -o hnf
./hnf 14 > first.out
./hnf 20 15 > second.out
diff -u hnf.out first.out
diff -u hnf-15-20.out second.out
```

Recorded wall times on the research machine: 1.265 seconds and 612.261
seconds, respectively. Second run at reduced process priority. The two
runs covered 30,157 parameter triples (counting the centre-count range),
26,646 with projected size at least 12. Neither returned a witness.
This limited search cannot rule out solutions of other periods or
nonperiodic configurations. No independent proof-tree certificate is
claimed; the integer enumeration is directly replayable.

