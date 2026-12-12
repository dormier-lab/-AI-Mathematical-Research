# Local Lean checkpoint

**FORMALIZED (auxiliary walk-crossing lemma only).** The frozen Lean4Human target is not yet locally built or officially verified. No submission has been made.

The half-open-strip and closed-strip results are `Sahbi.Crossing.meet` and `Sahbi.Crossing.meet_closed`. Two unit lattice walks joining opposite sides of the respective strips must meet; simplicity and monotonicity are not assumed. The proof uses a signed crossing count that is constant on a disjoint transverse walk. This removes the need to import a Jordan curve theorem or make a prior cycle reduction.

Replay from this directory with Lean 4.35.0:
```sh
export LEAN_PATH="$PWD/Modules${LEAN_PATH:+:$LEAN_PATH}"
lean -o Modules/Sahbi/Crossing.olean Modules/Sahbi/Crossing.lean
lean CheckCrossing.lean
```

Both were replayed independently with success. The only dependencies reported by the separate check driver are `propext`, `Classical.choice` and `Quot.sound`. The output is preserved in `CheckCrossing.log`. The driver and log are not proposed submission files.

The construction of crossing walks from ports, exclusion of the two kinds of meeting, and connections to the frozen target remain separate obligations.

## Color reduction and constructive lower bounds

The following modules were separately replayed successfully with Lean 4.35.0 and Mathlib at commit `56a005855ea17e0b0958f73ec801ae140b0a1679`:

- `Sahbi.reduction` reduces a surjective partial coloring of a symmetric loopless graph of maximum degree four to a support where each color class is a singleton or an edge whose two endpoints have occupied degree three.
- `Sahbi.degree_two` sends every feasible color count to a dissociation size on symmetric loopless graphs of maximum degree two.
- `Sahbi.bound_diss` and `Sahbi.bound_colors` prove the two-direction periodic lower bounds for the auxiliary grid model.

Compile `Model`, `Reduction` and `Lower`, in that order, using the same `lean -o Modules/Sahbi/<Name>.olean Modules/Sahbi/<Name>.lean` command with the pinned Mathlib package paths also on `LEAN_PATH`, then run `lean Audit.lean`. The axiom report contains only the same three standard dependencies. These modules use an auxiliary formulation; they do not yet prove the locked target or all upper bounds.

## Frozen target, path cases and port geometry

- `Bridge.lean` checks `wishpool_target_prop ↔ ∀ m n, 1 ≤ m → 1 ≤ n → Sahbi.Goal m n` over the frozen upstream `Target.lean` (see [readiness report](../lean4human-readiness.md)). The bridge is an equivalence, not a proof of either side for all dimensions.
- `Sahbi.one_row` and `Sahbi.one_column` prove the auxiliary goal in all positive dimensions with one side equal to one, including 1×1. The proof uses the degree-two reduction, the bound in triples, and the explicit construction.
- `Sahbi.Crossing.incompatible` formalizes the port-route geometry of the odd-by-odd proof: full and half requests plus the bridges can be realized on the doubled integer lattice. Opposing traversals with disjoint bridge supports and the stated height bounds cannot coexist. The counting derivation of those assumptions is not yet formalized.

For the whole replay, place an unchanged copy of upstream `Target.lean` from the pinned commit in this directory (do not edit it). In the configured Lean and Mathlib environment, build `Model Reduction Lower Degrees Paths Crossing PortGeometry` in that order, then run `lean -o Target.olean Target.lean` and `lean` on each of `Audit.lean Bridge.lean CheckCrossing.lean CheckPortGeometry.lean`. See [clean-directory replay](logs/replay-all-2026-12-12.log). These proof modules, bridge, tests and log are checkpoints only. There is no complete submission tree or official validation receipt.

## Round 1 closing checkpoint

- `grid_normal_form` produces the normalized occupied set, the **unique** perfect matching of the endpoint graph, and the exact signed objective. The proof of uniqueness avoids cycle decomposition: use a competing matching to decide which white vertices to remove and contradict minimal support.
- `Local` proves that neither a row nor a column can contain a triple whose signed score exceeds one. `Closing` deduces the full signed line bounds and proves `odd_goal_of_normalized_boundary`: the two-direction signed boundary alternative for a normalized grid suffices for the odd-by-odd target.
- `PortCut` derives the signed boundary alternative from supplies of disjoint port packets, their component-level directional quotas, and disjointness of the active bridges in opposing directions. It uses a reachable-set cut, not explicit slot pairings.

The principal gap between these compiled modules is the grid-specific proof that the normalized components furnish those supplies (ladder structure, quota and separateness). The even-dimension upper bounds are not yet formalized. None of these checkpoints claims the full target or platform verification.

For the latest replay, in the same pinned environment build the modules in order: `Model Reduction Lower Degrees Paths Matching Count Local Crossing PortGeometry PortCut Closing`, then build the unchanged `Target.lean`. Run the eight external check drivers `Audit AuditMatching AuditLocal Bridge CheckCrossing CheckPortGeometry CheckPortCut CheckClosing`. See [complete clean-directory log](logs/replay-round1.log) for all checks and source hashes. Audit drivers are intentionally outside the proposed submission file set.

## Additional concrete-grid checkpoint

- `Incidences`: creates the finite partition by endpoint reachability and proves the real vertical-pair incidence identity, including top and bottom subtraction. Horizontal accounting follows by swapping coordinates.
- `LiftGrid`: embeds the frozen grid type into integer coordinates and proves exact agreement of adjacency, membership, line sums and objective scores.
- `Ladder` and `Ends`: with an abstract straight sequence of rungs and the specified corner hypotheses, uniqueness forces external matching and gives the matching cases at the two ends. These lemmas do not themselves prove that all concrete maximal square chains meet those hypotheses.

Build `Incidences` and `LiftGrid` after `PortCut` (the latter also imports `Local`), and `Ladder` and `Ends` after `Local` in that order. The three external drivers are `CheckIncidences`, `CheckLiftGrid` and `AuditLadder`. All replayed successfully; the unresolved work is concrete ladder and vacancy geometry, directional quotas and active-support disjointness, packeting the supplies, and the even-dimension upper bounds.

## Conditional end-to-end odd-dimensional reduction

`Strips` proves that external matches of an abstract ordered two-rail strip occur only at its corners under the stated degree assumptions. For strips of length at least four, one occurs at each end, on the same rail exactly for even length. It does not construct an ordered strip from an arbitrary connected component of the concrete grid.

`PacketAssembly` constructs the port packets from the concrete components, rather than assuming a supplies structure. `OddReduction` then proves `Sahbi.Crossing.odd_goal_of_budgets`: for odd dimensions the frozen auxiliary goal follows from `ComponentLaw` for every normalized grid. `ComponentLaw` asserts that each matched component cannot have positive excess in both directions and satisfies each directional side quota. Those component inequalities are the outstanding hypotheses. The even-dimensional upper bounds also remain, so this is not `wishpool_solution`.

Build `Strips` after `Ends`, `PacketAssembly` after `Incidences`, and `OddReduction` after `Closing`, `LiftGrid`, and `PacketAssembly`. The external drivers `AuditStrips`, `CheckPacketAssembly` and `CheckOddReduction` all replayed with only standard axioms. Their logs are in `logs/`.

## Exact equivalence with the two-dimensional upper bound

`Converse` shows how a normalized occupied set with a perfect matching realizes a surjective partial coloring. The external driver `AuditConverse.lean` proves that the unchanged `wishpool_target_prop` is equivalent to `Sahbi.Upper m n` for every pair of dimensions at least two. This isolates the whole remaining proof as an ordinary combinatorial upper bound, not a sufficient strengthening with an unknown converse. Build after `Count` and compile `AuditConverse.lean` off the submission path, with `Bridge`, `Target` and `Converse` available. The independently replayed axiom list is standard. No full upper bound or official verification is claimed.

## Parity reduction and common even-core statement

- `EvenRules` and `EvenLift` express the actual full-grid matching and occupied-degree rules on integer coordinates, with space outside the full rectangle unoccupied. `EvenReduction` proves that one common even-core law suffices for every case with at least one even side. In particular it uses the real matching on the full board and a signed line estimate on the true peripheral line; the proof does not treat the restricted core matching as perfect.
- `Assembly` reduces the exact frozen target to the concrete odd component hypotheses and the even upper bounds. The external `CheckAssembly` driver checks both the two-branch version and its parity-split variant against the frozen target, including the one-dimensional and single-point cases.

These are dependency-reusing local replays on Lean 4.35.0. Build `EvenRules`, `EvenLift`, and `EvenReduction` in order after the checked `LiftGrid` and `OddReduction` modules. Build `Assembly` after `OddReduction`. Run the external drivers `CheckEvenReduction` and `CheckAssembly`; see [the recorded log](logs/replay-parity-reduction.log). The remaining common even-core estimate and concrete odd component inequalities are not established by this checkpoint.

## Signed string replacement and ordinary-grid accounting

`Board`, `BoardTransfer` and `BoardClose` identify the real normalized grid, including unique perfect matching and coordinate transposition, with the integer-lattice accounting model. `all_of_laws` now requires only the sign dichotomy `DirectionLaw`, a one-direction quota `PortLaw` (the other follows by transposition), and `EvenCoreLaw`. No closed proof of these three laws is implied.

`Cancellation` independently checks a replacement for the handwritten formula (5): weighted contributions on bare vertical edges cancel in opposite orientations, reducing the actual component sum of signed vertical deficits to corner contributions. `SignedCorner` proves that every such contribution is zero or represented by its signed corner request. Completing the comparison with the quota's available budget, including local collisions, is a distinct step.

`SiteCounts`, `ReverseFlux`, `CoreDegree`, `JointExcess`, `FourCore` and `NoFour` give the exact combined surplus identity and the sign dichotomy for square-free components. For components meeting a full square, the remaining sign argument needs a boundary-to-core budget comparison. The logs for [board accounting](logs/replay-board.log) and [cancellation](logs/replay-cancel.log) preserve independently replayed declarations and axiom lists.

## Local boundary and even-tile capacity

`BoundaryRun` proves that an occupied matching endpoint on the horizontal grid boundary belongs to a run of at least four endpoints (and checks both orientations), using `NearMate` and `LocalPatch`. The axiom report for these results is included.

`EvenTiles`, `EvenLabels` and `EvenSignals` define the aligned tiles and local signal labels, formalize the start and straight/terminal cases, and handle the receiving-side constraints at the enlarged core boundary. With those local charge predicates, `EvenCapacity` proves the tile capacity for joint charges by two diagonal estimates, avoiding the handwritten five-case blank count. The routing and absence of duplicate charges are still needed to use that capacity in the common even-core theorem. Build the new modules by imports and replay `CheckEvenCapacity` and `CheckBoundary`; see [the log](logs/replay-capacity-and-boundary.log).

## The even-side branch and odd Claim 1 are now closed locally

`EvenCore` proves the common even-core law with the concrete turn and route in `EvenTurn`. It counts signals by a single-valued backward decoder, rather than following each start until termination. `EvenUpper` gives the upper bound and the full auxiliary goal, unconditionally, whenever at least one side is even. This includes both mixed orientations.

`RimPay` proves the injective payment of real grid boundary vertices using the full-square core. `ComponentDirection` gives the odd proof's Claim 1 on every normalized board of dimensions at least three, with no parity assumption. The proof uses the checked local no-flip and boundary-run results, and handles square-free components separately. Only the concrete side quotas and their integration are still required for the double-odd branch. The two logs `replay-evencomplete.log` and `replay-evenupper-direction.log` show independent module replays and axiom checks. No platform receipt is claimed.
