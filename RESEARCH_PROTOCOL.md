# Research protocol

1. Pin the source version and state the definitions, quantifiers, and exceptions. Check published and public preprint, code, and proof claims before exploring.
2. Keep proof and falsification routes separate when practical. Attribute prior work at the point of use; do not treat rediscovery or numerical agreement as novelty.
3. Put a status at the top of each mathematical claim. At the exact location of any known gap write `SORRY` and state the missing assertion.
4. Review the intended statement and boundary cases, local-to-global steps, certificate coverage, and hidden assumptions. For computations record the model, exact search domain, commands, revisions, software versions, and the witness or certificate. Preserve meaningful evidence and reusable failures; add corrections rather than erasing history.
5. For Lean, compare the declaration with the original statement, replay at the pinned revision, check for `sorryAx` and unexpected transitive axioms using `#print axioms`, and list all dependencies.
6. Only the maintainer can approve a public claim that this project solved an open problem. A candidate may be archived, explicitly labeled as such. Published instances, external solver claims, and separately formalized theorems must never be conflated.

| Status | Meaning |
| --- | --- |
| `OPEN` | Unresolved. |
| `SORRY` | A known gap remains; annotate its exact location. |
| `UNVERIFIED` | Candidate complete proof, not independently checked. |
| `AI-REVIEWED` | Passed independent AI proof review; not a certification of correctness. |
| `HUMAN-VERIFIED` | Independently checked by a human; record scope and reviewer. |
| `FORMALIZED` | Gap-free formal verification with checked statement fidelity and disclosed axioms; record declaration and exact revision. |
| `INVALID` | Substantive error identified; retain the record and explain it. |

## Continuity and handoff

- **Authority.** Start at the global index, then the project's STATE and HANDOFF and read each cited artifact at its documented revision. The evidence (pinned theorem, logs, witness and submission platform) takes precedence over summaries. Current state takes precedence over old log entries and chat. If evidence conflicts, mark the specific claim disputed, record both revisions, and resolve or recheck before further use. Never upgrade a claim simply because an old note says it was expected.
- **Small current records, durable evidence.** Each project's STATE maintains definitions, scope, strongest results, confidence levels, blockers and next action. HANDOFF tells a fresh worker what to read, what not to repeat, what to deliver and how to replay it. Keep detailed proofs, code, inputs, logs and reviews in their existing directories; keep failed attempts separately and distinguish refutation, limited scope, an unverified hypothesis and a resource cap.
- **Everyday work.** Explore freely. Keep useful derivations, code, experiments and local results in the corresponding working document or directory, and batch the tidy-up. Parameter tweaks, debugging and repeated probes do not require individual entries or updates to all management files.
- **Useful failures and expensive stops.** Keep explicit counterexamples, wrong assumptions, theoretical barriers and scope limitations where a future worker can find them. For every expensive search stopped by a resource limit, retain at least one line with target, key parameters, limit and stop reason. A resource stop is not mathematical infeasibility. Before retrying that class, read the record and identify a changed method, parameter or resource condition that justifies another run.
- **Results worth a checkpoint.** Update STATE and the chronological log when a result materially changes the strongest conclusion or its scope, the evidence grade, or the key blocker. Otherwise it is a local result. Update the root index only when its summary needs a material correction. Update HANDOFF only when the goal, main method, key assumption or next-stage task changes materially. Batch when useful; no synchronized multi-file transaction is required.
- **Full audits only at milestones.** Audit and tidy the archive before external submission, project closure, a long pause, or after serious context loss. Do not interrupt a promising derivation for routine bookkeeping; reuse existing files before creating new management documents.
- **Roles and authority.** The coordinator sets goals, constraints, budgets, review gates, and manages the merge; workers carry out long proof, search, or verification in isolated tasks. Give each a pinned revision, task, deliverable and permitted actions. Have a different worker review substantive proofs. A separate durable user-visible thread is created only on request. Public archive access never confers authority to publish an upstream result or disclose private identifiers.
- **Provenance.** For each actual worker record the model/effort with attestation type, parent role, task and evidence links. Keep only verifiable existing public work-event links; a private run, a log, an operator attestation, and a public work event are different things. Do not invent missing events or assert human verification. Keep formal verification distinct from project acceptance.
- **External compliance is unchanged.** Organize important proofs, certificates, replay methods, model/role evidence and applicable work events. Follow any platform rules for contemporaneous events, contributor/model disclosure and verification exactly. In particular retain all necessary Lean4Human and Chrono Harness records for 001, and never reconstruct missing events, identities or session IDs. Internal batching does not defer a required external record or clear a submission gate.
- **Recovery tests.** Keep [monthly recovery checks](research/RECOVERY-TEST.md) lightweight: an uneventful run needs only a short status, not another report or notification. Record real gaps and repair them. Label any context exposure or unverified isolation; do not claim a strict blind pass.
