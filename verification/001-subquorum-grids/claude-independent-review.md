# Claude's independent review of Project 001

**Status: AI-REVIEWED candidate, not full formal verification.** The text below is a complete English rendering of the reviewer messages supplied by the project owner. `dormier-lab`, the project lead and actual operator of the review session, confirms the model as Claude Opus 5.5. This is operator attestation, not automatic runtime verification. An exact build identifier and independent execution logs were not supplied. “Logical review” here describes reasoning by a separate AI reviewer, not human verification. Computational runs and results are attributed to the reviewer; they are not new independent reruns by the archive maintainer.

## First-stage report: source, reduction, transfers and even-side cases

| Item | Logical review | Program checks and reported results |
| --- | --- | --- |
| Fidelity to the paper | Compared arXiv v4 definitions, Conjecture 7.2, known widths 2–11 and the ladder formula $2\lceil n/2\rceil$; consistent. | — |
| Reduction to the representative model | Re-derived the reduction by hand and found it correct. | Wrote an ILP from the original coloring definition and checked small grids, from $2\times2$ through $3\times4$; the optima agree with $F$. |
| Strip computation, independent implementation | — | Wrote a profile DP from scratch using a different state encoding from the GPT verifier and generated independent periodicity certificates. The exact model agrees with $F$ for widths 2–7, and $\Omega$ agrees for widths 2–9, for all lengths in those certified families. The earliest valid base agreed with the GPT verifier at every tested width, stronger evidence than just the same terminal optimum. |
| Strip computation, replays | — | Compiled repository source matching the documented SHA-256 values. Re-ran widths 12–13 (dense), 13–16 (DAG), and 17 (GC). Outputs were byte-for-byte identical to logged results. GC and DAG returned the same bases at widths 2–12. Each certificate's base is within the range where $F$ is already periodic. |
| Even-by-even | Checked the written proof section by section and found no gap. | Implemented the routing and charging rules as written, with an assertion for each proof claim. Zero failures over all 6,661 $4\times4$ configurations, all 451,415 $4\times6$ configurations, 295 random larger grids, and 174 forced-Turn patterns. Deliberate changes to the rules were detected in mutation tests. |
| Exactly one even side | Checked the written proof and the identity $2F=mn+B_0(n)$. | Reused the program for 250 odd-by-even configurations; zero failures. |

Assertions on tested local configurations are not by themselves a general proof. The strip conclusions use the reported all-length transfer certificates at the stated widths, not extrapolation to other widths.

## Second-stage report: initial odd-by-odd review

The reviewer read [the odd-by-odd component-port proof](../../proofs/001-subquorum-grids/odd-odd-component-port-proof.md) and found no error within the review's scope. In the reviewer's assessment it supports the full conjecture when combined with the other cases.

### Logical structure reviewed

1. Choose a normalized configuration minimizing $|M|$. Every $P$ vertex then has occupied degree three, and $M$ is the unique perfect matching of $G[P]$.
2. Seek the key alternative (1): $2D\le R_1+R_m$ or $2D\le C_1+C_n$.
3. Decompose the endpoint graph using ladders (chains of full squares of site shape $2\times L$) and straight segments. Account for the horizontal and vertical surpluses $\Delta_H,\Delta_V$ of each component. Claim 1 excludes simultaneous positive surpluses in the same component, and quota (3) bounds how many requests a component can supply.
4. Use the surpluses to build left-to-right and top-to-bottom connections. If both exist, they must intersect, while the grid geometry excludes intersection. This gives (1).
5. Apply the line estimate to obtain $D\le \max(g(m),g(n))$.

### Limits of the program checks

At this stage Section 4 was reviewed mainly by program, not by a derivation of each line to the same depth as the other sections. In particular this applies to transport of signs along strings in formula (5) and classification of ladder cases in the side-quota proof. The message did not give the odd-case test dimensions, test counts, scripts or run logs. It reports no detected error; it is not complete mathematical or kernel verification of those two steps.

### Extra observation and archive correction

In tested small sizes, (1) held when uniqueness of the perfect matching was dropped. It might be an artifact of the proof route rather than a necessary hypothesis for (1), but that is explicitly a conjecture. Its test range and implementation were not supplied. It is recorded separately as an [unverified backup conjecture](../../research/001-subquorum-grids/nonunique-matching-boundary-conjecture.md).

The reviewer also flagged a stale sentence in the problem README saying odd-by-odd grids were still open in this archive despite the later complete candidate. The README now distinguishes AI review of all parities from the full Lean proof still pending.


## Final odd-by-odd report: full independent logical review

The reviewer revisited every subsection of the double-odd proof and reported no mathematical error. The previously less deeply reviewed Sections 2.1 and 4 were checked line by line.

- **Equation (4).** Split the vertical PT/PB incidence count according to whether $x_p$ is zero. Horizontal-boundary vertices are precisely the vertically vacant vertices whose vacant position is missing. Thus $b_H$ corrects the missing PB incidences, and quota (3) is equivalent to $|N_L-N_R|\le\sum_{x_p=0}d_v(p)-b_H$.
- **Equation (5).** Each vertical edge on a connecting string from a ladder corner is a non-full-square edge, so horizontal vacancies alternate and the signs change by $(-1)^q$. At an endpoint string terminating in a singleton, the $q$ non-ladder vertices are internally matched except for a possible match to the initial corner. Thus $q\equiv\epsilon_p\pmod2$. In a string between two corners the resulting endpoint terms cancel. Every non-ladder vertex with $x_p\ne0$ lies on one of these strings: if both ends were singletons, the string would itself be a component without a ladder, contrary to the component hypothesis.
- **Section 2.1.** A complete ladder has at least two perfect matchings. The uniqueness of $M$ on the endpoint graph rules out competing internal matchings and restricts the allowed external-match patterns to the cases stated in the proof.
- **Section 4.2.** In a vertical ladder $k\le2$ gives $|J|\le k\le4-k=Q$. In a horizontal ladder of length $L\ge3$, either there is one external match at each end or all four corners are externally matched and $L=3$. In both cases $|J|\le k\le Q$. A long side on the boundary requires $L\ge4$, so the boundary correction still leaves $Q\ge k$.
- **Other sections.** Rechecked Sections 1–3 and 5–7, including the terminal count in (7) and the three possible intersection types in Section 6. The prior assessment did not change.

### Supplemental computational evidence

The reviewer encoded the Section 2.1 structure, equation (5), and $|J(U)|\le Q(U)$ for each ladder as assertions.

| Size range | Configurations | Ladders | Detected failures |
| --- | ---: | ---: | ---: |
| $19\times19$ through $25\times25$ | 60 | 1,248 | 0 |
| $5\times5$ through $9\times11$ | 120 | 235 | 0 |
| Total | 180 | 1,483 | 0 |

The report also records earlier solver checks of (1) on configurations through $7\times7$ and adversarial searches at $19\times19$ and $21\times21$ with no counterexample. These are reported finite checks; source scripts, exact solver certificates and logs were not supplied with this message. They are separate from the logical review and do not establish the general theorem by themselves.

### Presentation and formalization

The three requested clarifications have been made in the manuscript: cite Section 2.2 when using the boundary restrictions in Section 4.2; note that the compass vacancy sign does not depend on the orientation assigned to an isolated square; and explain that the crossing result allows non-simple paths, with the corresponding verified Lean lemma named in the text.

The reviewer identifies the outstanding Lean obligation as ComponentLaw, consisting of Claim 1 and quota (3) from the actual grid. The review does not permit assuming these premises in the final proof. It is an independent AI mathematical review, not human verification and not a Lean or platform verdict.
