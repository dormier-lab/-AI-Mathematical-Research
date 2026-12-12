# Optional audit: the signed corner identity and the per-ladder budget

**Status: UNVERIFIED as an independent exposition.** These are local Lean
checks of auxiliary lemmas only. They are separate from the 54-module
submission candidate and do not modify that candidate. There is no claim of
an official platform receipt or a human-checked proof here.

This supplants the long-string and ladder case analysis in §4 of the
[project's odd-by-odd candidate](https://github.com/huyueyang095-lab/-AI-Mathematical-Research/blob/main/proofs/001-subquorum-grids/odd-odd-component-port-proof.md)
with a local calculation. The equation numbers and the normalization follow
that text. The supplementary modules were written during the AI-assisted
formalization; the collision step is shared with the main proof. The
alternative injection below replaces the main proof's *summation* step;
it does not constitute a second independent check of the collision lemma.

## Statements

All names below are in `Sahbi.Crossing`. The hypotheses in `Board` include
the actual finite rectangle, the occupied set $O=P\sqcup T$, singleton
occupied degree at most one, matched-site occupied degree exactly three,
and a unique perfect matching $M$ on $P$. Exterior neighbours are vacant,
but never scored as actual blanks.

1. `ExactSigns.lean`: `Board.candidate_signs` is the geometric version of (5).
   `loneFace P z` means that exactly one unit square of $P$ contains $z$.
   `faceEdge P M z` says the matching edge at $z$ is an edge of a full square.
   Thus for any $P$-adjacency-closed $K\subseteq P$,
   $N_L-N_R$ is the sum of $x_p$ over its single-face corners, reversing
   signs on externally matched corners. The proof uses the main module's
   cancellation on bare edges; no length or parity of strings is assumed.
2. `ExactBudget.lean`: `Board.excess_exact` is the second line of (4), with
   the top and bottom row count subtracted **once**, outside the degree sum.
   `Board.budget_formulas` proves that the site budget is precisely
   $[x_p=0]d_v(p)-[p\text{ on top or bottom}]$, and also the indicator
   of a `UnitSite`. Thus the budget is an actual cardinality. A unit site
   lies in an interior row, has both horizontal neighbours occupied, and
   has a vertical $P$ neighbour.
3. `FaceQuota.lean`: `Board.face_quota` proves the absolute signed corner
   bound $|J(U)|\le Q(U)$ for **every** $U\subseteq P$ containing the whole
   of any full square that it meets. In particular closure under bare
   $PP$ edges is not required. `Board.block_quota` treats the smallest
   such set containing a specified $P$ site.
4. `LadderQuota.lean`: `Board.faces_share_edge` excludes two full squares
   meeting only at a vertex: that would give four occupied neighbours.
   `Board.ladder_quota` consequently requires merely that $U$ is covered
   by full squares and saturated under adjoining full squares sharing an
   edge. A maximal edge-connected family of full squares satisfies these
   assumptions. Neither its orientation nor its length enters the estimate.

### Why the injection works

Fix one sign at a time. Every signed request points horizontally inside
its unique full square to a unit site $v$. A site can receive at most two
horizontal requests. For two requests at $v$, keep the west one at $v$
and send the east one across the vertical edge to the other middle site
$V$ of the two squares. Both sites stay in the same full-square block.
`Board.conflict` proves $V$ is a unit site and has no horizontal request
of this sign. Two vertical transfers cannot both reach $V$: among its
vertical neighbours exactly one is occupied, because both horizontal
neighbours are occupied and the degree is three.

Accordingly `Board.recipient_exists` produces an allowed recipient of each
request and `Board.recipient_unique` says two sources using a common
recipient coincide. Choosing recipients gives the injection
`Board.face_injection`. Apply it separately to both signs; the budgets
are not added. The argument does **not** identify the signed corner sum
on a single ladder with its own raw incidence imbalance: the latter equality
requires closure under bare edges and is used only at the component level.

## Reproduce the local audit

Use Python 3.10+, Lean 4.35.0 (commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), and a built mathlib checkout
at `56a005855ea17e0b0958f73ec801ae140b0a1679` with its dependencies in
`.lake/packages`. Supply the directory containing the **main candidate's**
`Sahbi/*.lean` sources. Do not copy the four supplement modules there.

```sh
python3 replay.py --lean-bin /path/to/lean-4.35.0-linux/bin \
  --mathlib /path/to/mathlib \
  --modules /path/to/lean/proofs/proposition/Modules
```

The script pins the ordered SHA-256 manifest of exactly 34 candidate
modules, four supplementary modules and three audit files. It compiles
the closure in a new temporary directory with no cached project oleans,
checks the 16 axiom reports, and asks Lean's own `leanchecker` to replay
the 38 project modules against their imports. The mathlib build itself
is a prerequisite, not rebuilt by this script. This is not a check by an
independent kernel. The scope excludes `Target.lean`, `Solution.lean`
and every module not listed in `sources.sha256`. The corresponding
run is recorded in `replay.log`.
