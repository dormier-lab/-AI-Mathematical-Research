# Arbitrary boundary replacements of depth three to six

**Status: AI-REVIEWED.** The coordinator independently replayed the full check and compared the output byte for byte; a second Astra worker obtained the same values through width six using a separate column transfer. The argument is not formally verified. This is a new, restricted
side and square result, not a bound of this size for unrestricted
domination. The effective part is an exact integer dynamic program. No
numerical MILP verdict is used. The base pattern is the one in Das, Das
and Sadhukhan, [arXiv:2607.29648v2, §4](https://arxiv.org/html/2607.29648v2#S4).

## The restricted square theorem

Use the original vertical-bar pattern
$D_t=\{(x,y):x+7y-t\bmod 46\in\{0,7,14,21\}\}$.
For fixed $w$, let $g_w(n)$ be the minimum dominating size on
$[0,n-1]^2$ among sets that agree exactly with some $D_t$ on
$[w,n-w-1]^2$. There are **no** constraints on additions, deletions,
periods, or coordination of the four boundary bands outside this core.
Square symmetries of the bulk give the same answer.

For $w=3,4,5,6$,
$$
g_w(n)=\frac{2n^2+20n}{23}+O(1).
$$
Thus the existing linear coefficient cannot be improved by any
rearrangement of the outer six layers of this fixed bulk. The width-three
upper witness and width-six lower check alone suffice by monotonicity.
The theorem neither asserts nor requires a single global phase for a
general optimum. It does not exclude deeper layers or a different core.

## Half-plane transducer

Use coordinates $d\ge0$ (depth), $j\in\mathbb Z$ (tangent), with
bulk residues $ad+bj\bmod46\in S=\{0,7,14,21\}$, for $(a,b)=(1,7)$
or $(7,1)$. Any phase is absorbed by a tangential translation since $b$
is a unit modulo 46. The opposite sides follow by central inversion,
since $21-S=S$. Write $T$ for the twelve Manhattan-distance-three
offsets and $(0,0)$. Covering by $T$ is exactly the domination problem
with selected sites exempt.

Retain the bulk unchanged at depth $d\ge w$. For every target $(d,j)$
at depth at most $w+2$ with no retained witness, list the possible
witnesses $(d+u,j+v)$ with $(u,v)\in T$ and $0\le d+u<w$.
Deeper targets have a retained bulk witness. The list is nonempty
in all checked instances. A free site $(e,k)$ is processed at time
$i=kw+e$, i.e. columns first, then depths. Mark the first and last
candidate times for each target, using the actual integers before any
period reduction. A target thus has a life of at most $7w$ time
slots, shorter than the common period $P=46w$. Translates of the same
target by 46 tangential sites never share a live interval. One bit per
target orbit is therefore sufficient.

Let $H_i$ mark the targets hit by the current center and $E_i\subseteq H_i$
those for which it is the last candidate. Both masks are periodic.
A state $m$ records precisely the already covered targets that are
still live after the previous step. Zero bits also represent orbits
not currently live. From $m$ the two possibilities are:

- select the center, cost 1, new state $(m\cup H_i)\setminus E_i$;
- skip it, cost 0, allowed only if $E_i\subseteq m$, new state
  $m\setminus E_i$.

Every target is checked just once, when its last candidate passes.
Equal states have identical future constraints, so retaining only the
least cost for each state loses no feasible cheaper continuation.

The start state is **optimistic**: every prior free site has been selected
at zero cost. It is computed by processing a whole previous period with
all sites selected; older hits cannot still be live. This convention
cannot exclude any actual solution. No cyclic closing constraint is
imposed, and no particular final state is prescribed.

## Exact transfer certificate

Let $A$ be one period of these min-plus transitions. Let $V_0$ be zero
at the optimistic state only and infinite elsewhere; $V_k=A^k V_0$.
The checker compares **the entire finite state map** after subtracting
the minimum, including equality of the reachable key sets, not just
the total minimum. Absent keys stand for infinity. At width six:

| $(a,b)$ | $k$ | $\min V_k$ | $\min V_{k+1}$ | finite keys in each | relation |
|---|---:|---:|---:|---:|---|
| $(1,7)$ | 1 | 33 | 67 | 18,332 | $V_2=V_1+34$ |
| $(7,1)$ | 2 | 64 | 98 | 55,327 | $V_3=V_2+34$ |

Because $A(V+c)=A(V)+c$, all later periods have increment 34.
Consequently any feasible half-plane arrangement costs at least
$34k-O(1)$ free sites in $46k$ consecutive columns, even without
periodicity. A nonaligned interval loses at most 45 tangential columns per end
by trimming. Equivalently, the surplus is at least $34-4\cdot6=10$
per 46 sites in the long-run mean. No reachability beyond the
optimistic-start DP and no unproved cyclicity assumption are needed.

## Attainment and finite-square transfer

The lists in the checker specify $j\bmod46$ **not** $ad+bj\bmod 46$
for the new selected sites in layers $d=0,1,2$; all higher layers use
the original bulk. In each orientation there are 22 sites per period.
Checking all targets of depths 0 through 5 in one period and all 46
bulk residues proves validity. This gives surplus $22-3\cdot4=10$.
The lists were discovered by the adjacent layer-replacement MILP
search with width 3, period 46 and budget relaxed to 22; the proof
uses only the explicitly supplied witnesses and integer checks.

For the finite lower bound take $w=6$ and count four disjoint side
rectangles of width $w$ outside the fixed core, omitting the corners.
Discard a bounded number of columns at both ends of each so that
the remaining columns consist of aligned complete periods and lie at
least six columns from their original endpoints. Any target whose
last free candidate is scanned in this interval is within three
tangential steps of it. Every possible witness is within a further
three steps. Hence no adjacent edge interferes, and all its witnesses
of depth $\ge w$ are in the fixed core for $n\ge 2w+6$: the largest
possible witness depth is $w+5$. Free sites before the scan are allowed
for free. Thus all of these targets must satisfy exactly the tested
constraints. The side count is at least $34n/46-O(1)$ each.

The number of bulk sites in an $m\times m$ square is
$4m^2/46+O(1)$, uniformly in phase: every complete row or column
of length 46 contains exactly four centers, so only a remainder
square of sides at most 45 contributes discrepancy. Summing the
core of side $n-12$ and the four disjoint sides yields
$4(n-12)^2/46+4\cdot34n/46-O(1)=(2n^2+20n)/23-O(1)$.

For the upper bound use $w=3$, one common bulk phase and the four
half-plane lists, choosing their tangential translations to match
that phase. Outside the corners each side modifies only depths 0–2.
In each corner also select all points of its $9\times9$ block whose
smaller depth is below 3. This changes only $O(1)$ sites, all outside
the fixed core. If a target is within depth 5 of two sides, it is
either selected itself (depth below 3), or all original bulk witnesses
at distance at most three remain in the square and their sites are
retained or restored inside the $9\times9$ block. For all other targets
the witness neighborhood encounters at most one modified side or
exterior, so the half-plane or bulk check applies. This argument
applies for all sufficiently large $n$, e.g. $n\ge18$. The count is
$4(n-6)^2/46+4\cdot22n/46+O(1)=(2n^2+20n)/23+O(1)$.

## Reproduction

Run
```sh
python -I -S -B side.py 3 4 5 6
```
with Python 3, assertions enabled. The full recorded output is in
`side.log`. The state maps are regenerated from the definition rather
than trusted as precomputed inputs. The finite sentinel in the
implementation is $10^9$; each single normalized transition adds at
most one, and even five whole passes here have fewer than 1,400
decisions. All integer minima are therefore exact.


The checker and mathematical argument were developed by a GPT-6.3 Astra (persistent) worker, with a second separately implemented check by another GPT-6.3 Astra (persistent) worker. The coordinator's exact replay completed in 35.05 seconds and matched `side.log`. The discrete witness plumbing was separately sampled by `check_square.py` on all 46 phases in each of seven square sizes, with exact finite Manhattan checks and fixed-core agreement. Run this regression from this directory using `python -I -S -B -c 'import runpy,sys; sys.path.insert(0,"."); runpy.run_path("check_square.py",run_name="__main__")'`. This regression is not the proof for arbitrary sizes.

See the [independent frontier implementation and shallow-layer extension](independent/SQUARE-SUPPLEMENT.md), including exact coefficients 24/23 and 22/23 for one and two mutable layers, and add-only coefficient 20/23.

[Extension to widths seven and eight](DEEPER.md): the same sharp coefficient holds, using a separately replayed optimized exact integer checker. The shallow certificates above are unchanged.
