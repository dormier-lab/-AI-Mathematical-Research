# Proposed proof PR (draft; not submitted)

**Title:** feat(proof): prove the rectangular grid sub-quorum conjecture

**Target ID:** proposition  
**Direction:** proof  
**Exact target digest:** e1c6c2f5d3389c2c6247017d73e8f87d4b70384e41d6688553b6e41f36d997d8

Closes #2 if merged with the required verification. Until then Issue #2 remains open.

## Proof idea and scope

The declaration `wishpool_solution : wishpool_target_prop` uses the unchanged frozen target for all positive side lengths, including the single vertex and the two orientations of a path. The path cases belong to the registered Lean target; the v4 paper's Conjecture 7.2 is stated for both dimensions at least 2. A representative reduction puts the finite occupied support into singletons and matched endpoints. The periodic construction yields the two lower bounds.

For even sides, local signals, single-valued backward decoding, and diagonal tile capacity establish the common core inequality. The midpoint lemma keeps the necessary steps in the core even when a boundary line is excluded from scoring. The remaining line is estimated on the original support. For odd sides, the concrete component direction law and side quotas feed a packet cut argument and the signed lattice-crossing proof. The quotas use edge cancellation rather than following strings, with local compensation for the two simultaneous corner requests. All three input laws are proved, not additional hypotheses in the final declaration.

Proposed diff: only `lean/proofs/proposition/Solution.lean` and its necessary helper modules under `lean/proofs/proposition/Modules/`. No target, source, environment, dependency, workflow, or policy edits.

## Verification to be bound to the exact head

- Local Lean compilation, exact statement audit, independent Lean export replay and NanoDa: see the accompanying manifests and logs for the current candidate.
- [Official fork proof precheck](https://github.com/dormier-lab/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture/actions/runs/48969386423/job/150616469088): passed, attempt 1, exact head `aaaa8ea767a3bad6ff116cd846fbadc4cd2dd0e8`, upstream base `a3a50c998c2228e5d111b0f025d580d6375966de`; Mathesis comparator reported `accepted` in 154.003 s. The run is not an upstream PR receipt.
- Trusted PR replay and original Mathesis receipt: pending an authorized PR and successful platform checks. Local logs and fork precheck do not substitute for the PR receipt.

## Sources and licenses

- Rafik Sahbi, *Sub-quorum colorings of graphs*, [arXiv:2609.25128v1, §5](https://arxiv.org/html/2609.25128v1#S5), conjecture following Theorem 5.5 and Figure 3.
- Haobo Ma, Rafik Sahbi and Wenlin Zhang, *Sub-quorum colorings of graphs*, arXiv:2609.25128v4, [§2](https://arxiv.org/html/2609.25128v4#S2) for definitions and [§7](https://arxiv.org/html/2609.25128v4#S7) for Theorem 7.1, the dissociation lower construction, and Conjecture 7.2.
- Wenlin Zhang and Haobo Ma, The Omega Institute, aligned 2-by-2 tiling and saturated attachment in [Mixed-direction matching absorption, Part A](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_ABSORPTION_PROOF.md), and vertical-pair counts in [Uniform grid bounds from row profiles](https://github.com/the-omega-institute/subquorum-colorings/blob/48728b42d39ab3de5de251c61da5a404ec418a69/docs/GRID_PROFILE_PROOF.md), fixed revision 48728b42d39ab3de5de251c61da5a404ec418a69. The upstream artifact is Apache-2.0. The submission cites this work and uses independently written Lean code, not copied upstream proof files.
- Lean 4.35.0 and fixed Mathlib are imported/used as the registered environment, not vendored in the patch.

## Contributions and declaration

The project owner (`dormier-lab`) authorized submission through this account. Publication remains pending the work-event compliance check. The owner initiated the project, set publication and verification constraints, and coordinated the external Claude review. GPT-6.3 Astra (persistent) workers contributed the analytic routes, Lean modules and checking work, with the per-role evidence and gaps in the [AI contribution dossier](https://github.com/dormier-lab/-AI-Mathematical-Research/blob/5ec40236cc1022d340a5c8996aac5cb22628c2bb/proofs/001-subquorum-grids/lean-submission/verification/ai-contribution-ledger.md). Claude Opus 5.5 (identified by the project owner, who operated the review session; not automatically verified from runtime metadata) independently reviewed the written mathematics and ran the reported finite and transfer-certificate checks. ChatGPT Dot coordinated and archived research, prepared this draft and performed independent checks; its coordination runtime did not expose a model ID in the ordinary issue event. Lean, Lean export, NanoDa and the independent Lean checker are verification tools, not authors. No separate unverified Codex participation is claimed. Final submission should use the confirmed runtime/event information and actual GitHub contributor; do not copy, guess, or reuse another actor's event.

- [ ] I have the rights to license my original contributions in this proof PR under CC BY 4.0. I grant that license and have identified any incorporated third-party material and its license.

**The grant box remains unchecked. This preparation file is not a PR, a license grant, or an announcement of a verified result.**
