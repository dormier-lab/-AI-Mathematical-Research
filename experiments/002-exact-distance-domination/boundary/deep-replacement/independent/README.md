# Exact boundary costs for a prescribed period-46 bulk

**Status: AI-REVIEWED, not formally verified.** The coordinator independently replayed the exact certificate and reviewed the square transfer. A second implementation agrees for widths three through six. This is a restricted, computer-assisted
result. It gives no lower bound of this order for unrestricted squares. The
new computation is separate from the independent replay of the older two
certificates described below.

## Statement

Write $d\ge0$ for inward depth and $j\in\mathbb Z$ for the tangential coordinate.
Set $S=\{0,7,14,21\}$, $P=46$, and $B=\{(d,j):ad+bj\bmod P\in S\}$ for
$(a,b)=(1,7)$ or $(7,1)$. A center covers itself and exactly its twelve
taxicab-distance-three neighbors, restricted to the domain. The zero
offset means only that selected sites need no other witness. It does not
replace exact distance by distance at most three.

In the replacement model the centers at depths $d\ge w$ must be exactly
$B$ there. The first $w$ layers can be changed arbitrarily. In the
add-only model all of $B$ is retained and additions at any depth are
allowed; in the script only, this is encoded by $w=0$.

For every feasible choice of centers, even nonperiodic, every interval of
$N$ consecutive columns contains at least $cN/46-O_w(1)$ charged centers,
uniformly in the interval. We charge every center in the first $w$
layers under replacement and only new centers under add-only. Period-46
witnesses attain these bounds up to $O_w(1)$. Thus the following are
sharp asymptotic costs per 46 columns; subtract $4w$ for the surplus.

| Model | $(1,7)$ | $(7,1)$ |
| --- | ---: | ---: |
| Add-only | 10 | 10 |
| Replace one layer | 15 | 17 |
| Replace two layers | 19 | 19 |
| Replace three, four, five or six layers | $4w+10$ | $4w+10$ |

A phase shift is absorbed by translating $j$, since $b$ is a unit modulo
46. On opposite sides reverse the tangential coordinate along with the
normal one; negating the linear form adds just a phase since $21-S=S$.

## Exact algorithm and proof of the lower bound

Run **python -I -S -B frontier.py** without optimization. The saved
**frontier.log** is a run on Python 3.12.16; the coordinator's output also matched it byte for byte. The certificate the verifier uses integers
and the standard library only. No search solver status is a premise.

1. The 46-residue check establishes full-plane coverage. For $d\ge w+3$,
   all potential witnesses lie at retained depths. For a shallower site
   with no retained witness, list every possible center by translating
   the actual offset set $\{0\}\cup\{x:\|x\|_1=3\}$ and restricting the
   normal depth. This gives one demand. There is one representative of
   every demand orbit at $0\le j<46$. Add-only demands have $d\le2$ and
   no witness in the inherited pattern, so all useful additional centers
   have depths $0,\ldots,5$. No quotient-graph distances are used.
2. Let $h=w$ under replacement and $h=6$ under add-only. Scan candidate
   centers in integer event order $t=hj+h-1-d$. Consecutive copies of
   any one demand shift all its event numbers by $L=46h$. A demand's
   first-to-last event span is less than $L$, because all candidates lie
   within three columns of the demand. Hence the lifetimes of copies of
   a single orbit do not overlap. It is safe to use one bit per orbit
   and to store the first event, last event and witness events modulo
   $L$ **after** calculating unwrapped first and last events.
3. At a cut chosen by **CUT** begin with the empty mask at cost zero.
   A mask records demands whose first events have occurred and which
   have not been hit. Waive demands that began before the cut and impose
   no terminal obligation on demands still open when the scan stops.
   Thus the restriction of any actual solution gives a feasible scan:
   every demand both starting and ending inside the scan must be covered
   by a center in it. Empty initialization is a relaxation, not the
   assertion that a nonperiodic solution happens to have empty frontier.
4. At event $t$ let $A_t,H_t,E_t$ be the sets starting, hittable and
   ending there. From a mask $M$ put $U=M\cup A_t$. If $U\cap E_t$ is
   empty, skipping leaves $U$ at the same cost. Selecting the center
   leaves $U\setminus H_t$ at additional cost one; $E_t\subseteq H_t$.
   For each mask keep the minimum cost over its incoming transitions.
   A skipped event with $H_t=\varnothing$ would be an identity at zero
   charge; paying at it cannot help. This is the complete Bellman
   recurrence for the relaxed scan.
5. The map $F$ for $L$ events is the same at every block and satisfies
   $F(D+c)=F(D)+c$ for cost vectors, with missing entries infinite.
   Let $D_k$ be the cost vector after $k$ whole blocks from the cut.
   The script checks, for each case, **identical finite supports and
   equality of every entry** in $D_{r+1}=D_r+c$, with $c$ the proposed
   block cost. It does not infer a cycle from equality of minima.
   Therefore $D_k=D_r+(k-r)c$ for every $k\ge r$ by induction. In the
   saved run $r=1$ except for $w=6,(a,b)=(7,1)$ where $r=2$.
   The minimum relaxed cost is consequently $kc-O_w(1)$. Every
   interval has an aligned subinterval of complete blocks after
   dropping fewer than 46 columns at each end. Nonnegativity of costs
   gives the stated uniform bound.

## Separate upper-bound check

**WITNESS** lists tangential coordinates modulo 46, row by row from
depth zero, **not** the residues $ad+bj$. A numerical integer program
was used only to discover the lists. The standalone script checks their
distinctness, valid depths and coordinates, disjointness from inherited
centers in the add-only case, and coverage of all shallow targets by
direct enumeration of the true offsets. At widths $w>3$ use the
width-three pattern unchanged and keep the original bulk on rows
$3,\ldots,w-1$, at four centers per row per period. The script's
verification of the first three rows and their full backing bulk thus
also suffices at these widths. In particular no optimistic initial state
is used to infer attainability.

## Finite square corollary

Use the square $\{0,\ldots,n-1\}^2$. Let $K_w(n)$ be the minimum when
the core at distance at least $w$ from every side is exactly the
prescribed bulk, allowing any phase. Let $K_+(n)$ retain the entire
prescribed pattern and allow additions only. Then
\[
 K_w(n)=\frac{2}{23}n^2+\kappa_w n+O_w(1),\qquad
 \kappa_1=\frac{24}{23},\quad\kappa_2=\frac{22}{23},\quad
 \kappa_3=\kappa_4=\kappa_5=\kappa_6=\frac{20}{23},
\]
and $\kappa_+=20/23$ in the corresponding add-only expansion.

Indeed, the inherited core contributes
$4(n-2w)^2/46+O(1)$ because each full run of 46 sites along either
coordinate has exactly four centers. Tiling by full rows or columns of
length 46 leaves only a corner of size less than $46^2$. For add-only
take the core to be the entire square ($w=0$). Apply the lower-bound
scan on each side inside $w+6\le j\le n-1-w-6$. All demands whose
candidate lifetimes are fully inside these intervals have $j$ at
least $w+3$ away from each endpoint of the side, and every potential
witness stays out of the adjacent modifiable strips. For large $n$ they
are also far from the opposite strip. Thus the finite solution satisfies
all nonwaived obligations of the scan. The four charged strips are
disjoint, including the depth-zero-through-five useful added strips in
the add-only case. Summing the four side costs and the core count yields
the coefficients above.

For attainability orient and translate the four period-46 half-plane
witnesses to the same inherited phase, using their union in the
modifiable strips. Deep points have all witnesses in the core. Points
within $w+2$ of just one side can use that side's half-plane prescription,
since none of their potential witnesses lies in any other strip.
At each corner fill **only the modifiable sites** within $w+5$ of both
incident sides. A target within $w+2$ of both sides in the replacement
model may take depth $d'=\max(0,d-3)<w$ relative to one side and move
tangentially away from the adjacent side by $3-(d-d')$. This reaches
an allowed corner center at distance three. Under add-only one can add
the corner target itself. These repairs cost $O_w(1)$ and do not alter
the prescribed core. All constants are uniform in phase.

This is conditional on a specific bulk away from the boundary. It is
not an assertion about unrestricted second-order optimality, growing
widths, or a proof concerning the unrestricted limiting density.

## Independent replay of earlier certificates

Repository snapshot **eed788c9df322b4082abc538c33d4be4911768db**, under
**experiments/002-exact-distance-domination/boundary/** in
**huyueyang095-lab/-AI-Mathematical-Research**, 2026-12-12. The two
older outputs were reproduced exactly by independent AI review,
not by human or formal verification.

- **layer-replacement**: **python -I -S -B verify_dual.py** in the local
  snapshot (Python 3.12.16) matched **dual.log**. The domain check,
  rational positivity, exclusion of retained witnesses and capacity
  checks are sufficient: shifts $-46,0,46$ exhaust candidate copies
  and no two copies of a target can both meet a single center.
  Summing weights over $46k$ columns requires their full weight from
  centers in the interval enlarged by three columns at each end.
  At most $6w$ centers lie in the extension. This proves the claimed
  nonperiodic lower bounds, but the $109/6$ one-block figure alone
  cannot be rounded up per period for a nonperiodic replacement.
- **period46-repair**: the pinned **period46.js** was passed to
  **node -** (Node.js v24.24.0); equivalent replay: **node period46.js**.
  The output matched **run.json**. There are 32 and 29 target orbits
  with 122 and 136 useful center orbits. Branching over all witnesses
  of an uncovered target is exhaustive, a previously failed larger
  budget excludes a smaller one, and maximum remaining single-center
  coverage times budget is an upper bound on achievable coverage.
  Ten additions are optimal in each orientation. In fact after phase
  normalization the holes in columns 0 through 45 are all in columns
  7 through 38 and 6 through 42 respectively. Hence every witness
  stays in the same aligned block; a nonperiodic solution there
  induces a feasible period-46 cover by copying that block. This
  independently gives the add-only lower bound without the scan.

