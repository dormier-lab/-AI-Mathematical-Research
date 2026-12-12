# 001 — Current state

**Checkpoint: 2026-12-12 UTC. Mathematical evidence: FORMALIZED for the frozen target. Submission: BLOCKED, no upstream proof PR/receipt.** The separately written analytic candidate is AI-REVIEWED. These are distinct artifacts and neither a human verification nor an approved resolution announcement is claimed.

## Statement and vocabulary

Let $G=P_m\square P_n$. A sub-quorum coloring colors a subset; at each colored vertex at least half the colored closed neighborhood has its color. With $a,b$ the same-/different-color counts in the open neighborhood this is $b\le a+1$. Write $\psi_{\rm sq}$ for the maximum number of colors and $\beta_2$ for the dissociation number (maximum size of an induced subgraph of maximum degree at most one). Ma–Sahbi–Zhang [Conjecture 7.2](https://arxiv.org/html/2609.25128v4#S7) asks for $\psi_{\rm sq}=\beta_2=F$ when $m,n\ge2$; the exact Lean target includes $m=1$ or $n=1$. Here $F(m,n)=\max(A(m,n),A(n,m))$, with $A(m,n)=\lceil m/2\rceil\lceil2n/3\rceil+\lfloor m/2\rfloor\lfloor n/3\rfloor$. The known path-cover result gives $\beta_2=F$; distinct colors on a dissociation set give the lower bound. The unrestricted representative relaxation $\Omega$ is not the coloring number.

## Verified evidence

- [Exact Lean package](../../proofs/001-subquorum-grids/lean-submission/README.md): `wishpool_solution : wishpool_target_prop`. Freeze 55 proof-only files at `aaaa8ea767a3bad6ff116cd846fbadc4cd2dd0e8` against upstream `a3a50c998c2228e5d111b0f025d580d6375966de`. Local Lean 4.35.0, independent leanchecker, and strict NanoDa (8,659 declarations); only `propext`, `Classical.choice`, `Quot.sound`.
- [Official fork precheck job](https://github.com/huyueyang095-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/actions/runs/48969386423/job/150616469088): accepted for that exact head. It is not a trusted upstream submission verdict or receipt.
- [Analytic candidate](../../proofs/001-subquorum-grids/full-candidate.md), [Claude review](../../verification/001-subquorum-grids/claude-independent-review.md), and [proof changes for Lean](../../proofs/001-subquorum-grids/lean-submission/PROOF-CHANGES.md). Ancillary quota supplement and finite-strip certificates through width 18 are not dependencies of the frozen target proof.
- [Contribution and work-event ledger](../../proofs/001-subquorum-grids/lean-submission/verification/ai-contribution-ledger.md). Missing individual Chrono records and the coordinator's underlying model remain unverified, not inferred.

## Gate and next action

Read [upstream Issue #2](https://github.com/lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/issues/2) for the two compliance questions: unknown coordinator model and whether a worker ledger is acceptable in lieu of individual contemporaneous Chrono events. Direct read at this checkpoint showed no maintainer answer in the issue comments. Do not equate this dated fact with current status. Until both gates are explicitly addressed, do not open a proof PR or change the frozen Lean sources. Existing owner authorization is conditional on platform compliance and covers only material the owner can license. See [handoff](HANDOFF.md) and [failed routes](../../failed-attempts/001-subquorum-grids/README.md).
