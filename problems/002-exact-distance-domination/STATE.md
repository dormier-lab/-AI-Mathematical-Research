# 002 — Current state

**Checkpoint: 2026-12-12 UTC. Original density: PRIOR RESULT, AI-REVIEWED. Sharp finite boundary coefficient: OPEN.** Talia's [prior proof](../../verification/002-exact-distance-domination/prior-proof-review.md) establishes the original density $2/23$ (Diderot OA:a8559922, item 8, November 2026). Our [independent derivation](../../proofs/002-exact-distance-domination/exact-density-independent-rederivation.md) is not a priority claim.

**Phase: consolidation and internal manuscript preparation.** Regular numerical-bound escalation and larger enumerations are paused. All certificates remain archived. The next steps are literature/priority review, independent theorem and reproduction audit, and a private English manuscript. No draft release or external submission without separate owner approval.

## Statement and vocabulary

For $G_n=P_n\square P_n$ put $\gamma_{=3}(G_n)=\min |D|$ over subsets for which every unselected vertex lies at Manhattan distance exactly three from some point of $D$. A selected vertex may cover itself. The stencil is $\{0\}\cup\{(x,y):|x|+|y|=3\}$, not a closed radius-three ball or an unverified quotient-graph metric. Put $E_n=23\gamma_{=3}(G_n)-2n^2$. The new conjecture concerns $\liminf E_n/n=20$, not the original density $\delta_3$.

## Best bounds and exact scope

- **AI-REVIEWED, not formally/human verified**: [staged donor bound](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/DONOR-DEEP.md) gives $E_n\ge11n-50375/192$ for $n\ge28$ with no structural hypothesis on the selected set. [Independent program and mathematical audit](../../verification/002-exact-distance-domination/REVIEW-DONOR-DEEP.md): 956,868 compressed keys, peak 899, net 436, independently reproduced. [Corner construction](../../experiments/002-exact-distance-domination/boundary/twentyfour-corners/TWENTYFOUR.md) gives $E_n\le20n-101$ for $n\ge24$.
- [Segmented-side equivalence](../../proofs/002-exact-distance-domination/segmented-side-equivalence.md): for period $p=46m$ and agreement with either standard tail from depth $w$, let $K$ count selected points in the outer $w$ rows per period, $s=K-4wm$. The sharp question reduces to $s\ge10m$ for all such constructions. A legal $s\le10m-1$ would disprove it. The verified universal all-depth bound is only $s\ge\lceil11m/2\rceil$.
- [Exact restricted period-46 tables](../../experiments/002-exact-distance-domination/boundary/mixed-bars-p46/TABLE.md): with a partition into straight four-point bars and $r\le9$ singleton groups, no $s<10$ in either orientation, regardless of finite return depth. This gives no universal bound $s\ge10$ at period 46. No genuine witness with $s<10m$ has been found.
- [Prior proof, equality and stability dossier](README.md) records related results; consult the linked proof's actual scope and do not assume periodic classification gives a finite boundary estimate.

## Open problems and next action

At period 46, any strict improvement must have $s\in\{6,7,8,9\}$ and cannot admit a partition with at most nine singleton exceptions. Even proving period 46 does not cover larger periods. Treat this as an open structural question, not a routine search target. Low-frequency work may address existence of the linear-order limit, long rectangles and boundary energies, or a genuine structural counterexample. Prior fixed-core and special-front searches do not cover deep mixed-phase seams. Prior rates above 64 hit resource caps, not mathematical obstructions. For a finite certificate on any new restricted class, record cutoffs, actual stencil and stitch proof. See [handoff](HANDOFF.md), [failures](../../failed-attempts/002-exact-distance-domination/README.md), and [provenance](../../verification/002-exact-distance-domination/CONTRIBUTIONS.md).
