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

### Decoder trace

Use the candidate's local frame: the signal is $x \to y$, the straight
continuation would start at $z$, and the matched bend uses $zr,ls$.
For any actual output corner $q$, the decoder uses the following cases.
The two tests at the left of the table are exhaustive.

| Both neighbors of $q$ in its tile occupied? | Additional test | Recovered predecessor |
|---|---|---|
| No | $q$ occupied | Direct stop at $y$: return $M(y)=x$. |
| No | $q$ empty | Side mark at $h$: the diagonally exterior point is $y$, so return $M(y)=x$. |
| Yes | Opposite corner empty | Straight successor at $z$: step inside along the axis of its match to get $y$, then return $M(y)$. |
| Yes | Opposite corner occupied | Lower mark **or** bend successor at $w$: the opposite corner is $l$. Step outside along the axis of $ls$ to get $y$, then return $M(y)$. |

In the last row the occupancy of $w$ is irrelevant. This is why using the
blank $w$ rather than the occupied $r$ for a lower mark is convenient.
The decoder is total, but the proof only uses it at actual witnesses and
does not assert that every putative output is attained. Its definition
does not use a witness and all applications of matching involutivity
are at proven endpoints.

### Enlarged envelope and eligibility

The signal set is indexed by **source corners in the core**. Its predicate
requires the source to have both internal neighbors occupied, its match
to cross a tile edge, the recipient's companion to be unoccupied, and
the specified rear matching edge not to exist. It does not impose that
the receiving corner is in the core. Instead this follows from degree
three and the midpoint argument. In a bend, the same argument applies
after deriving the $ls$ match, not before. The side mark is also real:
its coordinates are copied from $x$ and $l$, both in the core.

A start supplies a signal with those same eligibility conditions. A straight
or turning continuation has a matched internal neighbor, so it cannot
itself be a start. Writing $S,A,C$ for the sets of signals, starts and
charged corners respectively, the precise inclusions used are
$A \subseteq S$ and $S \subseteq \operatorname{decode}((S\setminus A)\cup C)$.
All three sets are finite, so $|A|\le |C|$ follows even if the second
union is not assumed disjoint. In particular there is no hidden step
requiring incoming signals to be reachable from starts.

### Isolated local replay

On 2026-12-12 from 11:23:10 to 11:24:11 UTC, all 26 project modules
needed for the even-side result were compiled from source in a directory
with no pre-existing project object files. Its Lean search path contained
only that directory, the pinned Mathlib build and its dependencies.
Lean 4.35.0 was used. The checker command
`leanchecker --verbose Sahbi` then replayed the declarations of all
26 project modules against their respective dependencies. It exited
successfully. This uses the Lean kernel, not an external proof checker or
an official Lean4Human precheck. No replay of all Mathlib dependencies
from first principles is claimed.

The axiom reports for `core_le_zero`, `upper_of_even`, and `goal_of_even`
all listed exactly `propext`, `Classical.choice`, and `Quot.sound`.
The digest of the 26-file source manifest (the sorted output of
`sha256sum Sahbi/*.lean` inside the isolated directory) was
`6b43867ae49023cb2306de4ac251543d928ff752abb327258ba185d2c6b18d86`.
The record in `ReplayEven.log` includes the individual source hashes and
the order of replay. In particular:

| Source | SHA-256 |
|---|---|
| `Sahbi/EvenCapacity.lean` | `75776169312a1a75690f85528d6c5b04720507d1d4fd9939e900921176cae13a` |
| `Sahbi/EvenCore.lean` | `117977e966e31a26d05a7e30183b5f37e554d929b4f53a7f199d094815ee21d3` |
| `Sahbi/EvenLabels.lean` | `07942d21d92f4c68837e3aa23757f634590afd2e3bd20dbb2a4ae47d858eae2b` |
| `Sahbi/EvenLift.lean` | `ef62a7e77864f9526759b9c9d658814503e94d7e81682b459ccf195cfc2bf216` |
| `Sahbi/EvenReduction.lean` | `5f4f9f7b1ddd34ea7af208a20b563340d315de8ce3dcdef40104947f7c48972a` |
| `Sahbi/EvenRules.lean` | `0fabcad835e8d457a24b4e8a83be4352d7637782e473819fc1ebde62f04020d4` |
| `Sahbi/EvenSignals.lean` | `787f440e6e60c63f2a6aa0bf2b1f4d36b143de0e58c7558bdf7c282c47f485cb` |
| `Sahbi/EvenTiles.lean` | `7f6cda4ad76b5e8df32318bff890da007c2f37092293e607c3baf937928b176f` |
| `Sahbi/EvenTurn.lean` | `99c691684b0b0c349a45e9351a302b1ab9681e37c45a5ca40390346b1d91d654` |
| `Sahbi/EvenUpper.lean` | `990e57a819927baaabfea88e10c4a7f079ddd42e0b253280082c9bd03f4cc9e9` |
