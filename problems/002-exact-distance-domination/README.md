# 002: Exact-distance domination density on the square grid

**Status: PRIOR RESULT LOCATED AND AI-REVIEWED.** The exact density was proved in [Talia, November 2026](https://projectdiderot.com/papers/a8559922-da64-455a-a817-3430172cea89), item 8. This project makes no priority claim. Finite upper bounds and equality structure remain separate research tracks. Source: [Das, Das and Sadhukhan, *Exact-Distance Domination in Grid Graphs*, arXiv:2607.29648v2](https://arxiv.org/html/2607.29648v2) (revised 2026-08-03). Section 5 explicitly conjectures the value $2/23$ for $k=3$; this is not a theorem in the paper.

Let $G_n=P_n\square P_n$. A subset $D$ is feasible if every vertex outside $D$ has a selected vertex at Manhattan distance **exactly** $k$. Each selected vertex is exempt from this requirement. Write $K_k=\{(0,0)\}\cup\{(x,y):|x|+|y|=k\}$; feasibility is exactly covering by translates of $K_k$, intersected with the finite grid when necessary. Let $\gamma_{=k}(G_n)$ be the minimum size. The target is
$$
\delta_3=\lim_{n\to\infty}\gamma_{=3}(G_n)/n^2=2/23.
$$
Proposition 2.2 proves the limit equals the infimum of finite square ratios, by stacking square blocks and selecting leftover boundary vertices. Theorem 3.7 proves $\gamma_{=3}(G_n)\ge (n-8)^2/12$ for $n\ge9$, hence $\delta_3\ge1/12$. Theorem 4.7 proves $\delta_3\le2/23$ and the finite bound $n^2-r^2+\lfloor 2r^2/23\rfloor$ with $r=\max(n-6,0)$.

For the current sharp boundary question and strongest verified scope, start with [STATE](STATE.md) and [HANDOFF](HANDOFF.md). The historical stages below are not current status.

## Known proof ingredients

- **Lower bound:** each center covers at most 13 sites. Count excess coverage $E$. Each overcovered site of multiplicity $c$ contributes $c-1\ge c/2$; the authors redistribute center credits to force $E\ge |D|-O(n)$. To reach the conjectured lower bound by this framework would require the stronger $E\ge 3|D|/2-O(n)$ (or an equivalent incidence deficit).
- **Upper bound:** select $(x,y)$ with $x+7y\bmod46\in\{0,7,14,21\}$. This is the $k=3$ member of the authors' vertical-bar construction. The four shifted footprints meet all 46 residues. Exact lattice offsets are checked separately below. To bring it to a finite square, select the width-three boundary strip and retain one periodically shifted pattern in the interior.
- **Scope:** periodic patterns live on the infinite lattice. Finite quotient coverage must be checked using the images of the twelve actual distance-three offsets plus the zero offset, not by an unexamined torus graph metric. See [boundary transfers](../../research/002-exact-distance-domination/boundary-transfers.md).

## Initial directions

Seek a sharp charging inequality or a certified local obstruction; search for periodic improvements; archive exact methods, both successful and failed. Numerical optimization is evidence only until linked to a checked certificate and a mathematical theorem on its scope. The dated literature review will be maintained separately.

**Literature watch (2026-12-12):** A [public research-log entry](https://github.com/spacexun2/bb6-research/commit/678fd71b0bad7dd96fa9f51f7de91c11f0df5598) and a [subsequent report](https://open-author-production.up.railway.app/files/272eef57-4375-4d39-a63e-f802f10263bc.pdf) cite an earlier radius-three theorem. This initial lead was confirmed: the [proof review](../../verification/002-exact-distance-domination/prior-proof-review.md) records the exact source, replays and scope. See the [independent rederivation](../../proofs/002-exact-distance-domination/exact-density-independent-rederivation.md), [research summary](../../proofs/002-exact-distance-domination/research-overview.md), and [M2 reading guide](../../proofs/002-exact-distance-domination/m2-reading-guide.md).

## Further results (AI-reviewed)

For the [current unrestricted lower bound](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/DONOR-DEEP.md) use coefficient 11, and for the [current finite-square upper bound](../../experiments/002-exact-distance-domination/boundary/twentyfour-corners/TWENTYFOUR.md) use subtractive constant 101. Earlier entries record superseded stages and restricted statements.

- [Finite upper bound with sparse boundary repair](../../experiments/002-exact-distance-domination/boundary/boundary.md), with an integer certificate.
- [Classification of periodic minimizers](../../proofs/002-exact-distance-domination/periodic-equality.md).
- [Quantitative stability](../../proofs/002-exact-distance-domination/bar-stability.md): of $M$ centers per period of $N$ lattice sites, at most $3(23M-2N)$ lie outside straight four-site components.

- [Positive linear boundary cost](../../experiments/002-exact-distance-domination/boundary/boundary_lower.md). For squares the error above $2n^2/23$ is of order $n$, not merely bounded above by a linear term.
- [Planar path-neighborhood rigidity](../../proofs/002-exact-distance-domination/planar-path-rigidity.md), for ordinary Manhattan neighborhoods of all radii and bar lengths at least three, extending the geometric part of the periodic equality proof.

- [Strengthened four-bar boundary certificate](../../experiments/002-exact-distance-domination/boundary/four_bar_weights.md), giving a square lower bound of $\lceil(2n^2+3n+8)/23\rceil$ for $n\ge20$.
- [Classification of the translation-invariant minimal-density laws](../../proofs/002-exact-distance-domination/invariant-minimizers.md).
- [Exact boundary replacement obstruction to depth six](../../experiments/002-exact-distance-domination/boundary/deep-replacement/README.md): the fixed-bulk restricted square has first-order boundary coefficient $20/23$, even with arbitrary nonperiodic replacements.
- [Extension of the fixed-core obstruction to depth eight](../../experiments/002-exact-distance-domination/boundary/deep-replacement/DEEPER.md): exact integer transfer and a full replay in both orientations.
- [Improved finite-square bound from ten-by-ten corner repair](../../experiments/002-exact-distance-domination/boundary/ten-corners/TEN.md): $\gamma_{=3}(G_n)\le\lfloor(2n^2+20n-67)/23\rfloor$ for $n\ge24$.
- [Earlier finite-square upper bound](../../experiments/002-exact-distance-domination/boundary/twenty-corners/TWENTY.md): subtractive constant 90 for every $n\ge24$, including the separate 82-center certificate for $n=27$.
- [Depth-nine fixed-core theorem](../../experiments/002-exact-distance-domination/boundary/deep-replacement/independent/WIDTH-9.md): exact certificate with unrestricted nonperiodic replacements outside the prescribed interior.
- [Six-layer collar transplantation](../../proofs/002-exact-distance-domination/six-layer-collar.md): with the collar fixed, optimizing or fixing the interior gives the same finite optimum. The assertion remains conditional on that collar being present.
- [24-by-24 corner certificate](../../experiments/002-exact-distance-domination/boundary/twentyfour-corners/TWENTYFOUR.md): uniform $E_n\le20n-101$ for $n\ge24$.
- [Robust collar inequality](../../experiments/002-exact-distance-domination/boundary/robust-collar/ROBUST.md): controlled repair for deviations from one phase.
- [Analytic equivalence for the coefficient 20](../../proofs/002-exact-distance-domination/segmented-side-equivalence.md): strict square improvement is equivalent to an improved finite-width periodic half-plane side; no common phase is assumed for square covers.
- [Unconditional boundary lower coefficient](../../experiments/002-exact-distance-domination/boundary/free_side20.md): $\liminf E_n/n\ge3398/1125>3$.
- [Effective bounds for each fixed gap below 20](../../proofs/002-exact-distance-domination/effective-side-extraction.md).
- [Residue flux and mixed-side necessary conditions](../../experiments/002-exact-distance-domination/boundary/residue-flux/FLUX.md): pure parallel and perpendicular four-bar boundary minima of 12 and 18 extra centers per 46 sites.
- [Stronger unconditional lower bound](../../experiments/002-exact-distance-domination/boundary/split_stability.md): $E_n\ge\lceil(1731n+397)/393\rceil$ for $n\ge24$, so $\liminf E_n/n\ge577/131$.
- [Earlier reviewed unconditional lower bound](../../experiments/002-exact-distance-domination/boundary/boundary_reserve.md): $E_n\ge\lceil(1088n-391)/192\rceil$ for $n\ge24$, and $\liminf E_n/n\ge17/3$.
- [Reviewed five-column boundary charge](../../experiments/002-exact-distance-domination/boundary/edge_charge.md): $\liminf E_n/n\ge199/33$.
- [Independently replayed depth-ten fixed-bulk obstruction](../../experiments/002-exact-distance-domination/boundary/deep-replacement/depth-ten/WIDTH-10.md).
- [A reproducible one-hole near-witness and a conditional 13-pin obstruction](../../experiments/002-exact-distance-domination/boundary/attached-interface-search/PIN.md).
- [A linear-in-period depth ceiling for counterexamples](../../proofs/002-exact-distance-domination/linear-width-for-side-counterexamples.md), allowing a change of tail orientation.
- [Earlier reviewed unconditional coefficient, $10$](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/EC-LIFT.md), from a finite-edge five-row lifted transfer. The [six-step contextual potential](../../experiments/002-exact-distance-domination/boundary/six_step.md) gives $77/9$. The [first/last window certificate](../../experiments/002-exact-distance-domination/boundary/first_last.md) gives $2497/312$. The [earlier overlapping-window certificate](../../experiments/002-exact-distance-domination/boundary/overlap_words.md) gives $197/27$. A [24-column compatibility test with a depth-five reserve](../../experiments/002-exact-distance-domination/boundary/depth5_adjacent.md) independently gives $383/54$. The preceding [12-column](../../experiments/002-exact-distance-domination/boundary/joint_window.md) and [24-column](../../experiments/002-exact-distance-domination/boundary/adjacent_windows.md) certificates establish $121/18$ and $85/12$ separately. The associated [period-13 front test](../../experiments/002-exact-distance-domination/boundary/attached-interface-search/FRONT13.md) excludes shallow joins for that specific family, not general side improvements.

- [Any-depth period-46 four-bar repairs](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/MIXED.md): parallel tail has exact surplus 12; perpendicular tail requires at least 10. Either orientation may occur in the repair. This result is restricted to repairs admitting a period-46 partition into straight four-bars.

- [Any-depth period-46 repairs with exactly one exceptional center](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/ONE.md): parallel standard tail has exact surplus 13; normal standard tail requires at least 11. Combined with the zero-exception result this excludes every saving admitting such a partition with at most one exception.
- [Arbitrary-depth conditional test of the first five rows](../../experiments/002-exact-distance-domination/boundary/attached-interface-search/COMPACT13.md), excluding A-rich versions of the period-13 front without a depth cutoff. No conclusion is made for all B-rich variants.

- [Any-depth period-46 repairs with exactly two exceptional centers](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/TWO.md): parallel tail surplus at least 10 and normal tail at least 12. Combined with the zero- and one-exception results, an improving repair must leave at least three unbarred centers in every same-period partition.

- [Sharp normal-tail value for period-46 four-bar repairs](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/H14.md): surplus 14, attained by an explicit five-layer replacement. The parallel sharp value is 12. Neither is asserted for general center sets.

- [Six exact prices at period 46](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/TABLE.md) for partitions into four-bars and zero/one/two singleton groups: parallel (12,13,10), normal (14,11,12). All six bounds are attained and no such repair beats the benchmark 10.

- [With exactly three exceptions at period 46](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/HTHREE.md), the sharp arbitrary-depth surplus is 11 for the parallel tail and 13 for the normal tail. No period-46 improvement can admit a same-period four-bar partition leaving fewer than four singleton groups.
- [Return by depth 17 with an outer period-11 subcover](../../experiments/002-exact-distance-domination/boundary/front11.md) cannot save centers in either orientation, regardless of extra centers. Deeper returns remain open.

- [With four exceptions at period 46 and a normal tail](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/HFOUR.md) the sharp arbitrary-depth surplus is 10. The consolidated table below also supplies the corresponding parallel-tail value, 12.

- [With four exceptions at period 46 and a parallel tail](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/VFOUR.md), the sharp arbitrary-depth surplus is 12. No repair admitting a same-period four-bar partition with at most four singleton groups can strictly improve the benchmark.

- [With five exceptions at period 46](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/VFIVE.md), the sharp arbitrary-depth surplus is 13 for a parallel tail and 11 for a normal tail. No arrangement admitting a same-period four-bar partition with at most five singleton groups can strictly improve 10.

- [With six or seven exceptions at period 46 and a parallel tail](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/VSEVEN.md), the sharp arbitrary-depth surpluses are 10 and 11, respectively. A parallel-tail improvement needs at least eight exceptions in every same-period four-bar partition; for either orientation the verified minimum number needed is at least six.

- [Further same-period four-bar results at period 46](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/EXTRA.md): V8=12; H6=12, H8=10, H9=11. At this stage V9 and H7 were unresolved; the later consolidated table below closes both at 13. No unrestricted counterexample is claimed.

- [Every exact period-46 price with zero through nine singleton groups](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/TABLE.md) is now known for both tail orientations. The remaining H7 and V9 cases both cost exactly 13. Arbitrary restrictions have not been removed: an improving period-46 repair must leave at least ten singleton groups in every same-period four-bar partition.

- [Sharp lifted local front inequalities](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/LIFT.md) hold for all periods $46m$ and give a side surplus lower bound of $98m/13$ in the full four-bar class without singleton groups. The local attaining patterns do not extend to verified half-plane covers.
