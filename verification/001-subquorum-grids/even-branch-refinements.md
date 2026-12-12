# The even-side branch: proof refinements and review notes

**Scope:** the upper bound and the corresponding greatest-element statement
when at least one side is even. This is not a claim about the full target.
The local verification records are separate from the official platform check.

## Refinements over the candidate

The modeling and tiling follow the project's [even-by-even argument](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/main/proofs/001-subquorum-grids/even-even-signal-routing.md)
and [one-even extension](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/main/proofs/001-subquorum-grids/one-even-dimension.md),
including the references there to Ma–Sahbi–Zhang and Zhang–Ma.
The following modifications are used in the Lean treatment.

1. **One extra layer.** Give every point of the integer lattice its original
   status (unoccupied outside the board) and keep the original matching.
   Let the even core have coordinates $0 \le x<w, 0 \le y<h$. All occupied
   sites lie in $[0,w] \times [0,h]$. An integer midpoint of a core point and
   any occupied point lies in the core: in the first coordinate its double
   is at most $(w-1)+w=2w-1$, and similarly in the second coordinate.
   For a signal, the receiving endpoint has an empty perpendicular companion,
   hence its forward neighbor must be occupied by degree three. Apply the
   midpoint fact. For a turn, apply it to $y,l,s$ after forcing the match $ls$.
   This argument works even if the core is empty and never presumes the
   restricted matching is itself valid.
2. **Diagonal accounting instead of enumeration by blank count.** In one tile,
   assign a debit to every singleton and every direct stop. Assign a credit
   to every unused blank and every start. Lower and side marks use blank
   corners (specifically $w$ and $h$ in the candidate's diagram).
   The signed score plus the number of marked stops minus the number of
   starts is exactly the number of debits minus the number of credits.
   The stop count here is a count of **corners** satisfying the disjunction
   of stop predicates, not a sum over possible witnesses.
3. **A decoder instead of path termination.** Count all admissible signal
   sources in the core, not only the reachable ones. For each such source
   exhibit either a non-start signal source or a marked corner at which a
   fixed decoding function returns the original source. Therefore the
   number of signals is at most the number of non-start signals plus the
   number of marked corners. Starts are themselves signals, so the number
   of starts is bounded by the number of marked corners. No acyclicity
   hypothesis or choice of a longest routing path is needed.

## Why the diagonal accounting works

At a debit $i$, an adjacent corner $j$ without credit must either be
occupied or carry a side mark. Indeed, a lower mark requires both its
neighbors to be endpoints without direct stops. A side mark at $j$ must
have its continuing blank at the corner opposite $i$, since $i$ is occupied.
It forces an exterior occupied neighbor of $i$ in the direction perpendicular
to $ij$, and forbids that matching edge.

A singleton debit cannot have two such blocked neighbors: whichever of the
two alternatives holds at each neighbor, it sees two distinct occupied
neighbors. A direct stop has an empty companion and the matching edge
just forbidden by a side mark there. Thus every debit has an adjacent credit.

Now let opposite corners $i,k$ both have debits. At either common neighbor
$j$, a side mark is impossible because it needs one of $i,k$ blank.
If $j$ is occupied and $i$ has a direct stop, then the stop conditions imply
that $k$ is an endpoint, hence also a direct stop. Both are matched outside.
The occupied $j$ has two occupied neighbors and is therefore an endpoint.
It cannot match to $i,k$, and the two direct-stop conditions prohibit its
two different exterior matching directions. This is impossible.
Consequently if $j$ is occupied both debits must be singletons, so $j$
is a start. In all cases both common neighbors are credits.

This proves that on either diagonal the number of debits is at most the
number of credits on the other diagonal. Adding the two inequalities gives
joint capacity. The proof uses local admissibility conditions; it does not
require that each locally possible stop actually occurs in a routing.

## Scope of the independent check

The diagonal argument and the transport from the finite board were developed
alongside, but separately from, the routing and decoder. The review of the
latter checked the direction of the matching edge at every decoding branch,
the need for a real receiving tile in both types of turn stop, and the use of
the original rather than the restricted matching. The common finite-grid
reduction and lower-bound modules are reused, not independently rederived.
