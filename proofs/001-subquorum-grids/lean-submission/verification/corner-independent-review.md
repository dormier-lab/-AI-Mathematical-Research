# Independent check of the two-row collision argument

**Status: AI-REVIEWED (the quota lemma only).** The review concerns
`Board.conflict`, `Board.request_unit` and their use in `Board.quota`.
It is not a review of the entire odd-side theorem, a human verification
or an official submission result. The reviewer worked on the even-side
proof and did not author the corner or quota modules.

## Verdict and scope

No gap found. The Lean proof is a local replacement for the global
description by chains of squares in the [odd-grid candidate](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/7773d1453035d5825304bb7219b18386708f3eb5/proofs/001-subquorum-grids/odd-odd-component-port-proof.md).
It does not assume that a two-by-three occupied patch is maximal, that it
is far from the boundary, or that different patches are disjoint.
The sign is fixed throughout one payment calculation. The second sign
needs a separate inequality, not a simultaneous second use of the same
capacity in one sum.

## Reconstruction from the actual predicates

A request of sign $s$ from $a$ to $v$ requires a horizontal step of sign
$d$ from $a$ to $v$, a vacancy on the other side of $a$, two endpoints in
the neighboring row forming a square with $a,v$, and no occupation on
the opposite vertical side of $v$. It has $s=d$ for an internal match
of $a$ and $s=-d$ for an external vertical match. Degree three at $a$
forces occupation on both vertical sides of $a$, so the row of $v$ is
interior. At $v$ the missing vertical neighbor forces both horizontal
neighbors occupied. The vertical neighbor on the square is an endpoint.
Thus $v$ has a unit of budget. This is the content of `Board.request_unit`.

If two requests of a fixed sign reach $v$, orient the horizontal axis by
that sign and the vertical axis toward the unique occupied vertical
neighbor $V$ of $v$. The two requests must agree on this vertical
orientation, since the alternative neighbor is unoccupied. Denote the
two rows by

    a   v   b
    A   V   B

Here $a$ matches $v$ or $A$, and $b$ matches vertically away from $B$.
The force of uniqueness is exactly that two opposite edges in a four-cycle
cannot both be matched: exchanging them would give another perfect
matching of the endpoints. This is derived from the transported matching
in `Board.mate_adjacent`.

* The mate of $v$ cannot be $b$, cannot be the vacant site above it, and
  cannot be $V$ (this would force the parallel match $aA$). Thus $av$
  is matched.
* The site below $V$ is vacant: $V$ already sees $A,B,v$. It cannot
  match $A$ because of $av$, nor can it match $v$. Thus $VB$ is matched.
* The site $A$ matches either below or to its left. In the first case
  there is a real site below the second row. In the second case the
  left mate of $A$ is itself an endpoint with its upper neighbor vacant
  by the request at $a$. Degree three forces its lower neighbor occupied.
  This again certifies a real site below the second row. **Rectangularity**
  now ensures that the missing site below $V$ is a real blank. It would
  not suffice merely to prove its nonoccupation. Hence $V$ has unit
  budget, even in a patch initially allowed to meet an outer edge.
* At $V$, another request from $A$ of the same sign would require a
  match to $V$ or $a$, both already matched. The direction into the
  square is forced by the missing site below $V$. A request from $B$
  would need an exterior vertical match, contradicting $VB$.
  Thus $V$ receives no horizontal request of this sign.

## From the patch to the component inequality

The two-row rule moves one unit of a double demand from $v$ to $V$.
Because $V$ has both horizontal neighbors occupied and itself has degree
three, it has at most one vertical endpoint neighbor. It cannot receive
a second transfer. It is also quiet for the relevant sign, so no local
demand and transferred demand compete for its unit. Both horizontal and
vertical shifts are confined to the same component: a request joins
endpoints, and a transfer is along a vertical endpoint edge. In the Lean
definitions a transfer is evaluated only along such a vertical direction
in the relevant sums. Reversing the finite sums cancels the transfers.
It follows for each sign separately that the count of requests, and
hence the corresponding signed sum, is bounded by the total budget.
The two side-count identities in `SideCount` then give the two port
inequalities. No conclusion that both horizontal and vertical excesses
are nonpositive follows from this step; that part belongs to a different
argument.

## Reproducibility

The following source identifiers are SHA-256 digests of the local replay
inputs. The manifests include all additional project dependencies used by
the replay; the underlying Lean and Mathlib installation was not changed.

| Source | SHA-256 |
|---|---|
| `Sahbi/BoundaryRun.lean` | `f68d88e124bf37ff1c19ea5f0e86496253dd2cfdc4c932e2ce861a6c8b141d1c` |
| `Sahbi/CornerConflict.lean` | `a4e82a6c884a6232518d8910930618e92dafdc7bd4ecfd07dc1e684abf2aec69` |
| `Sahbi/CornerRequest.lean` | `d457607487fd258333bc68806cd06d27945c48e8ea3d9deda5355cf7aa4799af` |
| `Sahbi/LocalPatch.lean` | `59b2e19825e51043335682fea32cdbc284a45ffe284069601a00bcf1cb08a202` |
| `Sahbi/NearMate.lean` | `1c85df69526b4e6efb96bb910e32a1d73e9a07330694cafd8853f4324ee2582a` |
| `Sahbi/RequestUnit.lean` | `b5a26e2aad98446e782f0a3a3ec7702f53bc2823fc74e4e4fdf23b85147af82f` |
| `Sahbi/QuotaSum.lean` | `6b55aa7ff71bb3c5d0abb63be708b70068a0098a60959f15576ff98950ffb54d` |
| `Sahbi/RequestPayment.lean` | `a46f20ba7958cf7b39883bd9107594f86839f78376eca6d2c127de9519b614b7` |
| `Sahbi/SideCount.lean` | `83a76e5085c8aacd46128aff5029a546af5bed0a2241b18a64ab6d954ec4b42e` |
| `Sahbi/SignedCorner.lean` | `581d2defa0832653d78c10c81ed23199557b6e38e0378ea4147ec3be09eb3457` |

The isolated build inherited the 26 project modules of the prior even-side
replay (manifest SHA-256
`6b43867ae49023cb2306de4ac251543d928ff752abb327258ba185d2c6b18d86`).
It then compiled 14 modules through `CornerConflict` and four more through
`RequestPayment`, and used Lean 4.35.0's `leanchecker` to replay the 18
additional modules against their dependencies. Both checks exited 0.
The two additional manifests have SHA-256 digests
`e4a1cf4b2490f292511e4f31a3f6a1bb8394ad011822688e8138d4029611a81f` and
`ac2aeb1e544404526f6b103db557d7ef0f3155f4e44aebad9e9d24cb2d9ad59f`.
The axiom audits for `Board.request_unit`, `Board.conflict`, and `Board.quota`
all listed only `propext`, `Classical.choice`, and `Quot.sound`.
See `ReplayCorner.log` and `ReplayQuota.log`. A preliminary setup attempt
failed before checking the local patch because a relative path to the
previous build was wrong. The corrected run used a new directory and
verified the preceding manifest; it did not alter proof sources.
