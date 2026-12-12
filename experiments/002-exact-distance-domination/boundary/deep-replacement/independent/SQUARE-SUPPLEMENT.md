# Exact costs for the shallow fixed-core restrictions

For positive width w, fix the centers of the original 46-periodic pattern on the square core of side n-2w and allow arbitrary changes outside it. Let $K_w(n)$ be the optimum over all phases and such changes. In addition let (K_{
m add}(n)) denote the optimum when all original centers throughout the square must be kept, but extra centers may be added anywhere. This notation is distinct from a literal depth-zero replacement.

The independent frontier certificate gives ordered surplus pairs, per 46 columns, of (11,13) for width one, (11,11) for width two, and (10,10) at each width three through six and for the add-only case. The finite-square formulas are

| Restriction | Linear coefficient of $K(n)-2n^2/23$ |
| --- | ---: |
| Width one | 24/23 |
| Width two | 22/23 |
| Width three through six | 20/23 |
| Add-only | 20/23 |

Each statement has a bounded error as n grows. None is claimed for arbitrary exact-distance-three dominating sets.

For the lower bound on each side, discard a bounded end portion (at least w+6 columns from the adjacent edges) and take a consecutive run of full aligned 46-column blocks. For add-only use a six-layer band of potential extra witnesses. Every target whose last possible modified witness is in the active interval is within three columns of the interval, and any of its lattice witnesses is within another three. Thus the finite square places the same constraints on those targets as the half-plane, allowing the optimistic start at no cost. The four charged strips are pairwise disjoint. Subtract the bulk term 4w centers per 46 at each positive-width side, and use that the square core has bulk count $2(n-2w)^2/23+O(1)$. The O(1) discrepancy follows by removing all complete 46-wide rows and columns, leaving only a bounded corner remainder. For add-only charge just additional centers on the four bands and count the inherited bulk separately. There are two sides of each orientation, so the coefficient is the sum of the two surpluses divided by 23.

For the upper bound translate the witnesses from the independent checker separately on each side to match the *same* chosen interior phase. The reversal of direction is valid because the set of bulk residues is invariant under r ↦ 21-r. Changes in overlapping side strips are confined to corner blocks. For positive width w, fill all mutable cells of each corner block with inward coordinates at most w+5. Any remaining corner target of depth d ≤ w+2 from its closer side can reach a filled mutable site at depth max(0,d-3), using any remaining distance by moving tangentially inward. Its new tangential depth is at most w+5, so it remains within that corner block. A target whose distance from all boundaries is at least w+3 is covered by retained bulk. Away from the corner target regions, the radius-three neighborhood sees at most one affected side and the half-plane witness applies. For add-only one can fill the constant-sized corner blocks without changing any required center. These modifications cost O(1). The accompanying square regression checks the actual phase and corner assembly at twelve width/size pairs and all 46 phases, not the general cutoff argument.

Reproduce the regression in this directory:
```sh
python -I -S -B -c 'import runpy,sys; sys.path.insert(0,"."); runpy.run_path("square_regression.py",run_name="__main__")'
```

The independent GPT-6.3 Astra (persistent) worker uses descending rather than ascending inward depth and records pending uncovered targets, giving a differently organized exact transfer. The coordinator replayed it with `python -I -S -B frontier.py` and compared `root-frontier.log` byte for byte with the worker's `frontier.log`. Both agree with the first implementation through depth six. The independent program includes explicit attainability masks for depths one and two, as well as a witness for the add-only case. This is AI-reviewed, not formally verified.
