# A six-layer collar suffices: finite patch transplantation

**Status: AI-REVIEWED, not formally verified.** The coordinator independently checked the two radius-three neighborhoods, patch periodization, and the use of the periodic equality theorem. This is a deduction from prior results,
not a new proof of the density theorem. It requires no boundary scan or
finite search. The equality-case assertion in Part II uses one additional
classification theorem.

## Statement

Let $Q_n=\{0,\ldots,n-1\}^2$, with Manhattan distance. A selected point
covers itself and the points at distance **exactly** three. Throughout,
a finite-square cover must find witnesses inside $Q_n$. Let $B$ be one
fixed translate of the
[Das–Das–Sadhukhan pattern, §4](https://arxiv.org/html/2607.29648v2#S4)
\[
 \{(x,y):x+7y\bmod 46\in\{0,7,14,21\}\}
\]
or its image under a signed coordinate permutation. It is a cover of the
full lattice, periodic by 46 in each coordinate, of density $2/23$.

For $p=(x,y)\in Q_n$ put
\[
 r(p)=\min(x,y,n-1-x,n-1-y).
\]
Each of these four affine functions is 1-Lipschitz in the Manhattan
metric, so their minimum is 1-Lipschitz as well. Fix an integer $w\ge1$.
Partition the square into
\[
 E=\{r<w\},\qquad A=\{w\le r<w+6\},\qquad I=\{r\ge w+6\}.
\]
Thus $A$ is a closed collar of six layers, including the corner parts,
and $I$ is its inside. Define the following two minima for this same $B$:

* $g_w(n;B)$: require agreement with $B$ on $A\cup I$.
* $h_w(n;B)$: require agreement with $B$ on $A$ only, leaving both $E$
  and $I$ arbitrary.

Use $+\infty$ for an empty feasible family. Then

1. **Equal optima.** $h_w(n;B)=g_w(n;B)$, for every $n$. This uses only
   the periodic density lower bound in addition to the properties of $B$.
2. **Rigidity.** Every minimizer for the collar problem, if feasible,
   already agrees with $B$ on $I$. Hence the two families of minimizers
   coincide. This further uses the classification of periodic minimizers.

Both conclusions persist after minimizing over the choice of a single
phase and symmetry, since they hold for each choice separately. These
are conditional statements: **they do not imply that any unrestricted
square minimizer contains such a collar**.

## Part I: equal optima from the density bound

Take a feasible $D$ agreeing with $B$ on $A$. If $I$ is empty there is
nothing to prove, so suppose it is nonempty.

**Transplant the inside into the plane.** Start with the full-plane
pattern $B$ and replace just its sites in $I$ by $D\cap I$, obtaining
$C=(B\setminus I)\cup(D\cap I)$. A target at distance greater than three
from $I$ sees no change in its possible witnesses. A target within
distance three of $I$ and every possible witness of that target lie
within distance **six** of $I$: one radius three reaches the target,
the second reaches its witness. This entire six-neighborhood is inside
$Q_n$ and has depth at least $w$, by the coordinate margins of $I$ and
the 1-Lipschitz property of $r$. There $C$ agrees with $D$, including
on the collar. Hence $C$ covers the plane.

**Periodize the modification, not the finite square.** Choose an integer
$L$ divisible by 46 with $L>n+46$. Replace the pattern on every copy
$I+Lz$, $z\in\mathbb Z^2$, by the same translated patch
$(D\cap I)+Lz$. Distinct copies are at distance at least
$L-(n-1)>6$. No target can be within distance three of two copies,
and its possible witnesses cannot reach a second patch when it is
near one. Thus the preceding local proof works around each patch
separately. Elsewhere the full-plane pattern itself works. Translations
by $Lz$ preserve $B$, so the result $C_{\rm per}$ is a doubly periodic
cover. In $[0,L-1]^2$ there is exactly one copy of the patch. Its
density is
\[
 \frac{2}{23}+\frac{|D\cap I|-|B\cap I|}{L^2}.
\]
By the known periodic density lower bound this cannot be smaller than
$2/23$. In particular
\[
                   |D\cap I|\ \ge\ |B\cap I|.                 \tag{1}
\]
The lower bound used here is the periodic form of the density result
of [Talia, item 8](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89);
see also the project's [component proof, §§1–5](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/proofs/002-exact-distance-domination/exact-density-independent-rederivation.md).
It also follows from the limiting square lower bound alone: restrict
a periodic cover to large squares and add the outermost three layers,
paying only $O(n)$.

**Restore the inside of the finite square.** Conversely let
$D'=(D\setminus I)\cup(B\cap I)$. Targets farther than three from
$I$ retain their original witnesses in $D$. Every target within
distance three of $I$ can use a full-plane $B$ witness because all
possible witnesses belong to $A\cup I\subset Q_n$ and $D'$ agrees
there with $B$. Thus $D'$ is feasible for $g_w(n;B)$ and by (1)
$|D'|\le |D|$. The reverse comparison of the optima is immediate from
inclusion of feasible families. This finishes Part I.

## Part II: rigidity uses periodic equality classification

Suppose equality holds in (1). Then $C_{\rm per}$ has density $2/23$.
By the project's [periodic equality classification](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/eed788c9df322b4082abc538c33d4be4911768db/proofs/002-exact-distance-domination/periodic-equality.md),
every doubly periodic minimizer is a translate and signed coordinate
permutation of the same bar construction. In particular **it has
coordinate periods 46**, irrespective of which translate and orientation
occur.

The $46\times46$ square $\{n,\ldots,n+45\}^2$ lies inside the period
cell and misses all patches. Hence $C_{\rm per}$ agrees there with $B$.
One such square contains every coordinate-residue pair modulo 46.
The shared coordinate periods imply $C_{\rm per}=B$ everywhere, so
$D\cap I=B\cap I$ as sets. Therefore any genuinely different inside
costs at least one extra center. A collar minimizer cannot have such an
inside, proving Part II.

## Scope of the transfer

Every proved fixed-core bound, including any exact finite bound,
transfers to the corresponding fixed-collar optimum with unchanged
constants. In particular, whenever the fixed-core calculation yields
$g_w(n)=(2n^2+20n)/23+O(1)$, the same expansion holds with the six-layer
collar alone. This deduction does not strengthen the verification status
of any computational input. No periodicity of the finite solution, its
interior, or its freely chosen exterior layers was assumed.

