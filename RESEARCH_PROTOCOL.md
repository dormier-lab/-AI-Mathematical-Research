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
