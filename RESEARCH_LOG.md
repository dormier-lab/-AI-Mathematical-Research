# Research log

## 2026-12-12

- Registered problem 001 against Ma, Sahbi and Zhang, arXiv:2609.25128v4, Definition 2.2 and Conjecture 7.2.
- Verified that the dissociation number is known exactly in all dimensions, and that the cited exact grid-strip certificates extend only through width 11. The related Lean hypercube result is a different theorem.
- Checked the [upstream archive](https://github.com/the-omega-institute/subquorum-colorings/tree/48728b42d39ab3de5de251c61da5a404ec418a69), including its directional bounds and corridor work. No reliable full proof of the unrestricted rectangular-grid conjecture was identified in the checked sources. No certificate replay is claimed here.
- Opened separate routes for a structural upper bound and exact counterexample search. Initial proof obligations and reproduction rules are recorded in the corresponding directories.
- First-round result: [exact representative-pair model in maximum degree four](research/001-subquorum-grids/degree-four-reduction.md), independently AI-reviewed. The endpoint-degree cap makes the edge-and-singleton search exact even on interior grid vertices. No new priority, human review, formalization, or resolution of the conjecture is claimed.
- Derived and independently AI-reviewed [even-grid seam-averaging bounds](research/001-subquorum-grids/strip-seam-bounds.md): coefficient (9/10) with no boundary correction and (19/20) with a correction. Any optimal coloring exceeding (mn/2) by (q>0) must have at least (10q) two-vertex classes. The proof uses the previously published strip results.
- Archived [reproducible computational pilots](experiments/001-subquorum-grids/README.md): seven integer DP controls, plus a width-12/13 solver pilot with no proof log. The unrestricted problem remains OPEN.
- Astra structural route: [minimum-matching normal form](research/001-subquorum-grids/minimum-matching-normal-form.md), independently AI-reviewed. An optimum can be chosen with support-degree-three endpoints and no alternating matching cycle. A global bound is still missing.
- Astra structural route: [straight-segment case on even grids](research/001-subquorum-grids/straight-segment-case.md), AI-reviewed. Full squares remain the obstruction for this argument.
- Astra computation route: [widths 12 and 13, all lengths](proofs/001-subquorum-grids/strip-widths-12-13.md). The compressed integer transfer was audited, rebuilt, and replayed. This extends the published width range in this archive; it is not the unrestricted conjecture.
- Astra computation route: [widths 14–16, all lengths](proofs/001-subquorum-grids/strip-widths-14-16.md). Width 14 agrees with the dense checker; the decision-diagram checker permits widths 15–16. All widths 12–16 were rebuilt and replayed. The seam bound now uses even widths to 16. The unrestricted conjecture remains OPEN.
- Astra structural route: [even-by-even signal-routing proof](proofs/001-subquorum-grids/even-even-signal-routing.md). Two independent AI reviewers checked the transition and accounting cases. This analytic result concerns the coloring number with both dimensions even, not the unrestricted relaxation or arbitrary rectangles.
- Extended the analytic argument to [one odd and one even dimension](proofs/001-subquorum-grids/one-even-dimension.md) by controlling a removed boundary and its triples. Independently AI-reviewed. The unresolved family is both dimensions odd and both at least 17, given the certified strip range.
- Recorded [double-odd boundary checkpoints](research/001-subquorum-grids/odd-odd-boundary-notes.md): line estimates, sliding-square cancellation and an explicit fixture ruling out a bound on the L alone. The fixture is not a counterexample to the conjecture.
- [Width 17, all lengths](proofs/001-subquorum-grids/strip-width-17.md): audited garbage collection for the normalized decision diagram; rebuilt and replayed the full-vector certificate. Remaining target: both dimensions odd and at least 19.
- Recorded the two-residual/topological route for the remaining double-odd family and small exhaustive checks. The local component identity does not yet prove the required global port-routing rule.
- [Width 18](proofs/001-subquorum-grids/strip-width-17.md#width-18-with-the-same-verifier) passed the same exact checker and independent replay, proving even the unrestricted representative relaxation at that width. The remaining sizes of the original problem are unchanged.
- Independently reviewed the [noncrossing port argument when no square is all matched endpoints](proofs/001-subquorum-grids/odd-odd-squarefree.md). General components with full squares still need a separate port-budget argument.
- Astra structural route: archived a [complete AI-reviewed candidate for Conjecture 7.2](proofs/001-subquorum-grids/full-candidate.md). The double-odd proof used unique matching, straight-ladder constraints, balanced component port quotas, and disjoint horizontal and vertical paths. Separate reviewers checked the budget and crosscut steps. Human/Lean verification and maintainer approval for any announcement remain outstanding.
- Saved [formalization checkpoints](verification/001-subquorum-grids/formalization-checkpoints.md), including a short algebraic signed-identity derivation and a finite parity version of the crossing argument. No Lean compilation claimed.
- Saved the [width-19 packed-run candidate](experiments/001-subquorum-grids/width-19-candidate.md) for the stronger unrestricted relaxation; its alternate implementation was stopped after matching the readouts through length 23. The analytic candidate does not depend on either.

## 2026-12-12: problem 002

- Registered [problem 002](problems/002-exact-distance-domination/README.md) against Das, Das and Sadhukhan, arXiv:2607.29648v2, §5. Opened separate literature, lower-bound, construction, and exact-search tracks using GPT-6.3 Astra (persistent). No change to problem 001 or its proof status.

## 2026-12-12: project 001 formalization track

- Started the separate [Lean4Human readiness audit](verification/001-subquorum-grids/lean4human-readiness.md); exact target and version are pinned. Added a [path boundary proof](proofs/001-subquorum-grids/positive-dimensions-completion.md) for positive sides equal to one. Local Lean work is ongoing. No fork, PR, public resolution announcement or official verification receipt.

## 2026-12-12: problem 002 prior theorem audit

- Located Talia's 2026-11-26 proof of the exact density and all-finite-rectangle lower bound. Archived [review and independent local replay evidence](verification/002-exact-distance-domination/prior-proof-review.md), the [independent component rederivation](proofs/002-exact-distance-domination/exact-density-independent-rederivation.md), and two reading levels. No original solution claimed. The independent lower agent reports start around 10:08:10 UTC and first candidate at 10:10:44 UTC; subsequent detailed writing and independent review were separate. All four initial research agents used GPT-6.3 Astra (persistent). Tools and scope are identified in the proof and verification records.

- **001:** Archived a locally kernel-checked unit-lattice crossing lemma (Lean 4.35.0), with replay and axiom report. This is an auxiliary result, not a proof of the frozen target or an official submission.

- **002:** Sparse four-depth side repairs and exact corner masks give `floor((2mn + 10(m+n) - 3)/23)` when both dimensions are at least 18. The integer certificate and finite-to-general argument are archived. This improves the known boundary construction, not the already established asymptotic density.

- **001:** Independently replayed the degree-four color reduction, degree-two color-to-dissociation conversion, and constructive lower bounds on the pinned Lean and Mathlib. Their bridge to the frozen target and the upper bounds remain in progress.
- **002:** Independently reviewed periodic equality classification: equality forces straight four-bar footprints to partition the lattice, and the geometric local rules force the original lattice pattern up to translation and a square-grid symmetry. No classification of all sets with merely asymptotic optimal density is claimed.

- **001:** Replayed the precise equivalence with the frozen Lean4Human target, the full positive one-row/one-column cases, and the doubled-grid incompatibility theorem for port routes. The combinatorial construction of its traversal witnesses remains open in the formalization; there is no complete `wishpool_solution`.
- **002:** Quantitative bar stability is independently AI-reviewed: the number of selected vertices off the ordinary straight four-bars is at most three times `23M-2N` per period.

- **002:** The signed-boundary certificate forces `23M-2mn >= (m+n)/2+18` for both dimensions at least 14. With the verified upper construction this proves a genuine linear finite-size correction. Independent validation covered the finite-boundary credit argument and the complete (8×8) weight table.
- **002:** The planar tiling rigidity argument extends to every radius at least one and every bar length at least three. This concerns ordinary closed neighborhoods, not every exact-distance domination problem. Independent review passed; priority is unclaimed.

- **001:** Round 1 clean Lean replay: normalized unique perfect matching and exact objective; real grid triple bounds and odd-dimensional closing arithmetic; packet quotas to a boundary alternative by a reachability cut. The remaining connection is the normalized grid's ladder and supply estimates. Even-dimensional upper bounds still need Lean work. No official validation or external submission.
- **002:** Archived the reproducible negative search of oblique periods and the optimization discovery inputs for side and corner repair. The negative search is not used as a proof of the known density or the new bounds.

- **001:** Local Lean replay of concrete integer-grid lift, component incidence counts, and abstract rung endpoint matching cases. The construction of directional packet supplies from the concrete structure is not yet a Lean theorem.
- **002:** A stronger, independently replayed weighting certificate and finite stability give a square lower bound of ceil((2n²+3n+8)/23) for n≥20. The invariant-law classification follows from period approximation, mass transport, and the rigid bar tiling result. More quantitative local phase decomposition is saved separately as UNVERIFIED.

- **001:** Additional Lean replay unified the entire odd-dimensional proof as a conditional theorem: `odd_goal_of_budgets` proves the exact auxiliary goal from `ComponentLaw` alone. The code constructs packets on the real finite grid. The remaining component inequalities have not been proved in Lean; abstract ordered-strip endpoint rules now compile. No official validation or external submission.

- **001:** Compiled and independently replayed the two-way equivalence of the frozen target with the ordinary two-dimensional normalized-grid upper bound. This is a reduction, not a solution of that upper bound.
- **002:** Saved an unverified exploratory side-weight certificate for the next boundary review.

- **002:** Independently replayed the residue-dependent square upper construction. Its numerator improves to `2n^2+20n-54` for every `n>=5` and to `2n^2+20n-58` for `n>=24`. Exhaustive enumeration proves the all-size constant 54 is sharp **for those fixed coefficients**, from `gamma(6x6)=6`.

- **001:** Archived an explicitly unverified local route to the outstanding component-budget inequalities. It cancels contributions on non-square edges without tracing whole strings and treats the exceptional length-three strip by joining its endpoint budgets. This is a candidate route for verification, not new Lean coverage.

- **001:** Opened [Lean4Human research claim #2](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/issues/2) and posted the scope statement. This public coordination issue records the outstanding proof obligations; it is not a proof PR, a Mathesis verification receipt, or acceptance of the submission license.

- **001:** Archived the owner's complete two Claude review messages in English, distinguishing logical review, finite checks, all-length strip certificates, and replay claims. Updated the problem dossier to show all parities as AI-reviewed candidates. The proposed boundary inequality without matching uniqueness is explicitly unverified and is not a main-proof premise.

- **001:** Replayed and archived the common even-core reduction (both mixed orientations and the double-even case) and the exact frozen parity assembly. The proof obligations are now concrete odd component inequalities and the common even-core estimate. No official proof check was executed.

- **001:** Lean-checked the edge-cancellation replacement for the sign transport in formula (5), the reduction to signed corner requests, and the full sign dichotomy for square-free components. Added the board lift/transpose and single-law assembly. The general component sign boundary budget, quota collision accounting, and common even-core theorem remain in progress.

- **001:** Independently replayed the full local boundary-run lower bound and the even-tile capacity inequality using diagonal accounting. The common even-core proof still needs the routing and injection from actual starts; the full odd sign and quota proofs are being assembled.

- **001:** Archived Claude's final line-by-line odd-case review and the reported supplemental checks (180 configurations, 1,483 ladders), separately from the Lean records. Made the three requested manuscript clarifications without changing the theorem or proof assumptions. Lean replay also closed the even-side branch and the concrete direction dichotomy (Claim 1). The actual side quota remains the key unfinished obligation.

- **001:** Archived the full exact-target Lean source, fifty-four dependency helpers, reproducibility record, reviewer reports and draft PR. Independently checked `wishpool_solution : wishpool_target_prop` in Lean with the three standard axioms only. This is a local formalization checkpoint; no official receipt, proof PR, or license grant.

- **001:** The full frozen Lean proof passed independent Lean export replay and strict three-axiom NanoDa verification locally; 8,659 declarations checked. Archived exact source/log digests, process measurements and independent proof-body paths. A public verification fork is prepared; enabling its GitHub Actions is awaiting separate authorization. Claim #2 remains open; no PR, trusted receipt or license grant.

- **001:** With the owner's separate authorization, enabled Actions on the new public fork and queued the official [fork precheck](https://github.com/huyueyang095-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/actions/runs/48969386423) for the exact audited proof-only head `aaaa8ea767a3bad6ff116cd846fbadc4cd2dd0e8`. Compared all 55 blob hashes before creating the branch. This is a queued fork run, not a proof PR or receipt; Issue #2 remains open.

- **001:** Archived a [local Lean supplement](verification/001-subquorum-grids/lean-quota-supplement/README.md) for formulas (4) and (5) and the quota of each maximal ladder. A fresh replay checked 38 project modules and audited 16 statements against the three standard axioms only. This is supplementary evidence and does not change the frozen submission source or include a platform verdict.

- **001:** Official [Fork proof precheck](https://github.com/huyueyang095-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/actions/runs/48969386423/job/150616469088) passed for `aaaa8ea767a3bad6ff116cd846fbadc4cd2dd0e8` against the pinned upstream base. Mathesis reported `accepted` in 154.003 seconds with both kernel checks and no OOM kills at the 5 GiB cap. Archived the result and completed the verification section of the PR draft. No trusted upstream receipt, proof PR, or license grant; Issue #2 remains open.

- **001:** Recorded the project lead's operator attestation that Claude Opus 5.5 conducted the independent mathematical review and computation checks. It is not a runtime-verified identity. The frozen proof-only head and its precheck were not changed.

- **002:** [Exact rational boundary certificates](experiments/002-exact-distance-domination/boundary/layer-replacement/README.md) rule out saving below ten extra centers per 46 sites by arbitrary, even nonperiodic, replacements confined to the first two layers of the fixed bulk pattern. The perpendicular costs are at least 61/6 and 10. Screening at periods 46 and 92 with deeper layers found no improvement; several cases timed out, so the numerical results are not unrestricted lower bounds.

- **002:** [Exact min-plus witnesses](experiments/002-exact-distance-domination/boundary/deep-replacement/README.md) pin down the asymptotic cost of arbitrary replacements in the first three to six layers of the fixed bulk: the restricted square optimum is ($(2n^2+20n)/23+O(1)$). Two Astra routes agreed through depth six; exact replay and a finite-square regression are archived. No unrestricted square bound is claimed.

- **002:** [Independent frontier replay and shallow-layer extension](experiments/002-exact-distance-domination/boundary/deep-replacement/independent/SQUARE-SUPPLEMENT.md) give exact fixed-core linear coefficients 24/23 (one layer) and 22/23 (two), alongside 20/23 (three through six or add-only). Explicit witness masks and square regression are archived. These coefficients do not concern the unrestricted extremum.

- **002:** [Extended the exact fixed-bulk boundary theorem to depth eight](experiments/002-exact-distance-domination/boundary/deep-replacement/DEEPER.md). Singleton forcing, implication and safe deferral preserve the finite free-terminal optimum. The exact C++ replay confirms the full min-plus vector shift in both directions. The unrestricted bounds are unchanged.

- **002:** [Ten-by-ten corner replacement](experiments/002-exact-distance-domination/boundary/ten-corners/TEN.md) improves the unconditional square upper bound to $\lfloor(2n^2+20n-67)/23\rfloor$ for $n\ge24$, above the previous subtractive constant 58 on the same range. The 92 masks, 46 phase choices, scope proof and exact replay are archived. The bulk and linear coefficients are unchanged.

- **002:** [Sparse twenty-by-twenty corner witnesses](experiments/002-exact-distance-domination/boundary/twenty-corners/TWENTY.md) raise the uniform subtractive constant to 89 for $n\ge24$, and to 90 on that range except $n=27$. The exact masks, phase table and separate small-size witnesses independently replayed. [The fixed-core replacement theorem extends to depth nine](experiments/002-exact-distance-domination/boundary/deep-replacement/independent/WIDTH-9.md) by residual dominance preserving the free-end minimum. Both exact outputs independently replayed. Width ten exceeded the original 64-bit lifecycle encoding; no mathematical bound is inferred from that failure.

- **002:** [Two directly checked 82-center witnesses for side 27](experiments/002-exact-distance-domination/boundary/twenty-corners/n27.py) remove the only remaining exception: the twenty-by-twenty bound now uses subtractive constant 90 for every $n\ge24$. Independently, [six-layer collar transplantation](proofs/002-exact-distance-domination/six-layer-collar.md) proves that fixing only a six-layer collar of the bulk pattern has exactly the same finite optimum as fixing the whole core. Equality rigidity additionally uses the periodic equality classification; unrestricted minima are not assumed to contain a collar.

- **002:** [Conditional strip extraction](proofs/002-exact-distance-domination/conditional-strip-extraction.md) verifies the group-incidence identity and improves the collar repair bound to $u+12v$. An approximate common-phase collar at depth $o(\sqrt n)$ with $o(n)$ discrepancies would let any linear improvement in the square yield a better finite periodic side via a controlled seam. The existence of such a collar, or a substitute handling multiple phases, remains unproved.

- **002:** [Segmented side equivalence](proofs/002-exact-distance-domination/segmented-side-equivalence.md) is an unverified analytic candidate reducing a strict improvement of 20 to a finite-width periodic side. The proposed argument combines local patch identification, straight-cut zero flux, a harmonic choice of depth, and independent closure of each good run. This does not decide the remaining half-plane question.

- **002:** [The 24-by-24 corner certificate](experiments/002-exact-distance-domination/boundary/twentyfour-corners/TWENTYFOUR.md) gives unconditional $E_n\le20n-101$ for every $n\ge24$; exact replay matched, and the linear coefficient is unchanged. The [robust single-phase collar](experiments/002-exact-distance-domination/boundary/robust-collar/ROBUST.md) sharpens repair to $u+8v$ by verified local templates. A [candidate depth-ten transfer](experiments/002-exact-distance-domination/boundary/deep-replacement/depth-ten/WIDTH-10.md) and its full run logs are preserved separately pending independent replay and review.

- **002:** [Fixed-period side graph](proofs/002-exact-distance-domination/fixed-period-side-graph.md) is an analytic candidate reducing arbitrary normal depth at each fixed tangential period to a finite shortest-path problem. The density theorem forbids negative cycles. The width bound is exponential in the period and does not bound the period itself.

- **002:** [The segmented side equivalence](proofs/002-exact-distance-domination/segmented-side-equivalence.md) passed independent AI review. A [second derivation](proofs/002-exact-distance-domination/segmented-side-finite-transfer.md) gives a uniform finite width and tangential period for each fixed gap below 20, and makes the six-column seam cost explicit. The [unconditional twenty-row boundary weights](experiments/002-exact-distance-domination/boundary/free_side20.md) prove $\liminf E_n/n\ge3398/1125>3$, with free interior and no collar assumption. The exact 72-case certificate independently replayed.

- **002:** [The segmented reduction is effective for every fixed positive saving](proofs/002-exact-distance-domination/effective-side-extraction.md): a local clean radius of 128 and explicit finite width/period bounds suffice. Separately, [residue flux](experiments/002-exact-distance-domination/boundary/residue-flux/FLUX.md) gives sharp excess 12 and 18 per 46 columns for boundary strips partitioned into bars of one orientation, and positive isolated phase-jump costs under the partition hypothesis. Its necessary conditions do not exclude arbitrary mixed repairs.

- **002:** [Split three-bar/four-bar stability and unconditional side weights](experiments/002-exact-distance-domination/boundary/split_stability.md) improve the earlier boundary result: for $n\ge24$, $E_n\ge\lceil(1731n+397)/393\rceil$, and $\liminf E_n/n\ge577/131$. Regrouping yields $G-B\ge S+N_3$ after a local share-and-triple-credit argument, with no restriction on the interior or phase. Exact integer replay includes 2,940 weighted placements. The coefficient 20 remains unresolved.

- **002:** [Positive periodic domain-wall cost candidate](experiments/002-exact-distance-domination/boundary/residue-flux/WALL.md) is archived as UNVERIFIED. The exact local contact checker independently replayed; the global slab accounting still needs independent review. Positive cost for two prescribed tails is not additive with an adjacent free-boundary cost and does not settle coefficient 20.

- **002:** [Independent split-stability audit](experiments/002-exact-distance-domination/boundary/REVIEW-SPLIT.md) rechecked the local configurations and 473,715 actual square/rectangle placements. A [further boundary-reserve candidate](experiments/002-exact-distance-domination/boundary/boundary_reserve.md) targets $\liminf E_n/n\ge17/3$ and its checker independently replayed; separate proof review of the new reserves is pending. [Two-cut splicing](experiments/002-exact-distance-domination/boundary/residue-flux/SPLICE.md) records why phase-wall cost cannot simply be added to a free-edge cost when the two defects touch.

- **002:** [The physical-boundary reserve](experiments/002-exact-distance-domination/boundary/boundary_reserve.md) passed independent AI review and an extra 473,715 real-placement checks. For every $n\ge24$, $E_n\ge\lceil(1088n-391)/192\rceil$, so the verified unconditional lower coefficient rises to $17/3$. The period-half-plane threshold of 20 is unchanged.

- **002:** [Orientation-change accounting](proofs/002-exact-distance-domination/ORIENTATION.md) and [power-saving extraction](proofs/002-exact-distance-domination/POWER.md) are preserved as UNVERIFIED candidates. They concern lower bounds in terms of unknown half-plane infima and conditional inner-phase rigidity; neither establishes coefficient 20 or changes the reviewed numerical lower bound.

- **002:** [The five-column edge charge](experiments/002-exact-distance-domination/boundary/edge_charge.md) is archived as an UNVERIFIED candidate targeting $\liminf E_n/n\ge199/33>6$. The exact checker replayed; a separate review of the charging argument is pending. The reviewed lower bound remains $17/3$.
