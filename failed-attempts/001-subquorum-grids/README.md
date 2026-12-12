# Failed or incomplete routes for problem 001

## Treating the representative relaxation as an actual coloring

**Status: INVALID as an inference.** Lemma 2.4 of the [reference paper](https://arxiv.org/html/2609.25128v4#S2) gives an upper relaxation. Keeping singleton colors and assigning one color per matched edge does not automatically verify the quorum condition at an endpoint: its matched neighbor accounts for only one same-color neighbor, so it may have at most two differently colored neighbors. A relaxed witness is not on its own a counterexample to Conjecture 7.2.

## Extending a one-direction theorem to arbitrary matchings

**Status: SORRY.** The [upstream grid archive](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_RESULTS.md) proves the optimum with representatives restricted to one direction. **SORRY:** a mixed-direction solution cannot be substituted into that theorem without a weight-preserving reduction or a separate bound. Available corridor transformations do not establish such a general reduction.

Audit control: in a 3×3 grid, take no singletons and match (2,2)–(1,2), (2,1)–(1,1), (2,3)–(1,3), and (3,2)–(3,1), using 1-based row and column coordinates. This is a feasible relaxed pair, but the center sees three differently colored occupied neighbors if its edge gets a private color. This fixture shows failure of the conversion, not a strict inequality between the optimized quantities.

## Paying the omitted L using its sites alone

**Status: INVALID as a proposed local inequality.** The [7×7 fixture](../../research/001-subquorum-grids/odd-odd-boundary-notes.md) is feasible and has boundary L difference 5 against target 3. Its interior supplies substantial negative difference, so it only refutes the L-only inequality.

## Untested strengthening and unreplayed strip

- **UNVERIFIED hypothesis:** removing uniqueness of the perfect matching is a [backup strengthening](../../research/001-subquorum-grids/nonunique-matching-boundary-conjecture.md), not a claim established by small-size computations and not used as a shortcut in the accepted Lean theorem.
- **UNVERIFIED scope:** [width 19](../../experiments/001-subquorum-grids/width-19-candidate.md) is not part of the independently verified width 12–18 ladder of certificates and is irrelevant to the dependency chain of the frozen exact theorem.
