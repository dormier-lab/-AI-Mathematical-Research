**Status: UNVERIFIED.** Local extension of the invariant-law corollary,
conditional on the same stability and rigidity statements. The constants
below are explicit, not optimized.

# Local phases away from exceptional sites

Use the preceding notation for a single dominating set on $\mathbb Z^2$.
Mark a site as bad if there is an exceptional selected point within
Manhattan distance 13 or a site with merged multiplicity $q\ge2$ within
distance 19. Then **on every ordinary connected component of the good
sites, membership in $D$ agrees with one fixed canonical periodic phase**.
The assertion concerns only membership on that component; it says
nothing about the continuation through bad sites.

To see this, fix a good site $x$. It belongs to one footprint, necessarily
that of a bar $B$. Each point of $B$ is within six steps of $x$. The
local neighbour-forcing proof in the rigid bar tiling proposition uses
only sites at distance four from $B$ as demands. Each such site is
within ten steps of $x$ and has a covering selected point within thirteen
steps of $x$, necessarily in a four-point bar. Every point of each bar
so obtained is within sixteen steps of $x$. For these bars the same
separation by at least seven is valid: if two were closer, a common
footprint site would be within three of one of their points, hence
within nineteen of $x$. This is forbidden. Therefore the six forced
neighbours of $B$ exist, determining its orientation, hand and phase.

For adjacent good sites $x,y$, let $B,C$ be their covering bars.
If distinct, they are at set distance exactly seven: their distance is
at most $3+1+3$ and a smaller value gives overlapping footprints nearby.
Moreover $y$ is at distance **four** from $B$ (at most four by adjacency,
and not at most three by uniqueness). The phase determined at $x$
already covers this entire distance-four layer using the six forced
neighbours. Indeed, after symmetry, the possible displacement $(a,b)$
of a canonical bar covering any such point satisfies
$|a|+\max(0,|b|-3)=7$ and $a+7b\equiv0\pmod{46}$. Here $|a|\le7$,
$|b|\le10$, so $a+7b\in\{0,\pm46\}$, giving precisely
$\pm(7,-1),\pm(-3,7),\pm(4,6)$. Thus $C$ is one of the actually
forced neighbours, since $q(y)=1$. At $y$ the opposite hand would
force a bar within distance two of the already present $B$, as in the
rigidity proof, contradicting local separation. If $B=C$, the same
argument compares the two forced neighbourhoods directly. All compared
bars are within sixteen steps of their respective reference sites, so
a conflicting overlap is within nineteen steps of at least one of them.
The phases therefore agree along every good edge. Finally $x$ is
selected exactly when $x\in B$, since a different selected object there
would contradict $q(x)=1$. This proves the assertion.

For a translation-invariant law, $\Pr(q(0)>1)\le5\varepsilon$ and
$\ell\le3\varepsilon$ by the invariant-law corollary. A Manhattan ball
of radius $r$ has $1+2r(r+1)$ sites, so the probability of being bad
is at most
$$
 365\cdot3\varepsilon+761\cdot5\varepsilon=4900\varepsilon.
$$
This bound applies in particular to the uniform random translate of any
periodic set. Given a dominating set of a finite $m\times n$ rectangle
with $M$ selected points, repeat the rectangle without adding any sites.
It dominates because each original witness still works in its copy.
The bad sites in the original rectangle then number at most
$4900(23M-2mn)$. Deleting them gives the asserted phase agreement on
each remaining ordinary connected component. This is a geometric
restriction on the original selections, not a claim that the remaining
sites alone form a new dominating set.
