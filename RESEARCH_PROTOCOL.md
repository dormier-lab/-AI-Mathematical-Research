# Research protocol

1. Pin the source version and state the definitions, quantifiers, and exceptions. Check published and public preprint, code, and proof claims before exploring.
2. Keep proof and falsification routes separate when practical. Attribute prior work at the point of use; do not treat rediscovery or numerical agreement as novelty.
3. Put a status at the top of each mathematical claim. At the exact location of any known gap write `SORRY` and state the missing assertion.
4. Review the intended statement and boundary cases, local-to-global steps, certificate coverage, and hidden assumptions. For computations record the model, exact search domain, commands, revisions, software versions, and the witness or certificate. Keep old results and failed routes; add corrections rather than erasing history.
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
- **Checkpoint transaction.** At a material result, blocker, or change of direction, commit the artifact and update STATE, HANDOFF, the root index if its row changed, the failure/provenance record if applicable, and the chronological log. Cite the input revision and exact evidence scope. Preserve prior content in history; do not overwrite immutable proof or certificate versions in place. If no claim changed, a recovery test may log only its own result.
- **Roles and authority.** The coordinator sets goals, constraints, budgets, review gates, and manages the merge; workers carry out long proof, search, or verification in isolated tasks. Give each a pinned revision, task, deliverable and permitted actions. Have a different worker review substantive proofs. A separate durable user-visible thread is created only on request. Public archive access never confers authority to publish an upstream result or disclose private identifiers.
- **Provenance.** For each actual worker record the model/effort with attestation type, parent role, task and evidence links. Keep only verifiable existing public work-event links; a private run, a log, an operator attestation, and a public work event are different things. Do not invent missing events or assert human verification. Keep formal verification distinct from project acceptance.
- **Recovery tests.** Run the [repository-only recovery check](research/RECOVERY-TEST.md) after the initial setup and periodically thereafter. Record gaps, fix real ambiguities and preserve the pre-fix revision for comparison.
