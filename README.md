# Sub-quorum coloring and dissociation numbers of rectangular grids

**Yueyang Hu**, project lead and responsible maintainer. The research and formalization used AI agents extensively. Their roles and the limits of the historical records are given below and in [formalization.yaml](formalization.yaml).

## Claim under verification

For positive integers $m,n$, take the simple rectangular grid $G=P_m \square P_n$ with no wraparound edges. Color a subset $S$ of the vertices, using all $k>0$ colors. For each vertex $v$ in $S$, count only members of $S$ in its closed neighborhood, including $v$ itself. At least half of them must have the color of $v$. Equality is allowed. Write $\psi_{sq}$ for the largest feasible $k$, and $\beta_2$ for the largest size of a vertex set inducing maximum degree at most one.

The single compared theorem `wishpool_solution` asserts

$$
\psi_{sq}(G) = \beta_2(G) = \max\{A(m,n),A(n,m)\},
\qquad
A(h,w) = \left\lceil\frac h2\right\rceil\left\lceil\frac{2w}3\right\rceil
+ \left\lfloor\frac h2\right\rfloor\left\lfloor\frac w3\right\rfloor.
$$

Each Lean `IsGreatest` asserts both attainment and the upper bound. The two orientations appear because the construction can be transposed. A side of length one gives a path on $r$ vertices with value $\lceil 2r/3\rceil$, including value one at $r=1$. No empty grid is covered.

Rafik Sahbi posed the grid question in [version 1, p. 8](https://arxiv.org/abs/2609.25128v1). Ma, Sahbi and Zhang give the periodic construction and strip results in [version 4, Section 7](https://arxiv.org/html/2609.25128v4#S7). Their Conjecture 7.2 assumes both dimensions are at least two. The Lean4Human F467 statement also includes paths. The project claims no worldwide priority or endorsement by the source authors.

## How to read the proof

The lower construction uses distinct colors on a dissociation set. For the upper bound, the development reduces feasible colorings to controlled supports with a matching. In the even case a backward decoder accounts for signals in the tiled core, with a separate bound on a remaining boundary line. In the odd case component and corner inequalities lead to a cut bound and a signed lattice-crossing argument. The path proofs are separate. See [AllGrids](Sahbi/AllGrids.lean) for the assembly and [Solution](Solution.lean) for the bridge to the target.

The analytic [candidate](https://github.com/dormier-lab/-AI-Mathematical-Research/blob/1a57815424d5f075b20afe6a77622f7e1f04d658/proofs/001-subquorum-grids/full-candidate.md) is a separate document. Several steps were [refined in Lean](https://github.com/dormier-lab/-AI-Mathematical-Research/blob/1a57815424d5f075b20afe6a77622f7e1f04d658/proofs/001-subquorum-grids/lean-submission/PROOF-CHANGES.md). A successful check concerns the specified Lean proposition. It cannot certify every argument in that manuscript, novelty or human peer review.

## Reproduction and provenance

Use the pinned Lean 4.35.0 and Mathlib revision in the manifest. Run `lake exe cache get` for the Mathlib cache, then `lake build Challenge Solution`. On a system with Lake's sandbox prerequisites run `lake comparator` from the project root. Compare the declarations in separate environments. The placeholder in [Challenge](Challenge.lean) is intentional. Solution does not import it. The permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

This is a port of the [frozen project commit](https://github.com/dormier-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/tree/aaaa8ea767a3bad6ff116cd846fbadc4cd2dd0e8/lean/proofs/proposition). Its 54 helpers use explicit module headers, public imports and exposed public sections here. The top-level Solution includes the target definition directly. The body of that proposition matches the [registered target](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/blob/a3a50c998c2228e5d111b0f025d580d6375966de/lean/targets/proposition/Target.lean) in both modules. The original [fork precheck](https://github.com/dormier-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/actions/runs/48969386423/job/150616469088) applies to that earlier commit only. This package has its own verification process. No upstream Lean4Human acceptance is claimed.

## Contributions and limitations

Yueyang Hu initiated and directed the project, set acceptance criteria and coordinated independent review. Astra agents developed mathematical arguments, computations and formal proofs. The [historical ledger](https://github.com/dormier-lab/-AI-Mathematical-Research/blob/1a57815424d5f075b20afe6a77622f7e1f04d658/proofs/001-subquorum-grids/lean-submission/verification/ai-contribution-ledger.md) records six workers dispatched as gpt-6.3-astra. Exact earlier deployments and individual historical worker events are incompletely documented. Claude Opus 5.5 reviewed the written candidate and performed computational checks according to the operator. ChatGPT Dot delegated tasks, organized evidence and ran the fork precheck. Its underlying model was unavailable. Codex prepared this module port and local checks. No independent human verification of the full manuscript is asserted.

The Omega Institute's [grid absorption and profile notes](https://github.com/the-omega-institute/subquorum-colorings/tree/48728b42d39ab3de5de251c61da5a404ec418a69/docs) informed the tiling and incidence arguments. See [attribution and changes](ATTRIBUTION.md) for source terms. The project's original contributions in this snapshot are available under [CC BY 4.0](LICENSE).
