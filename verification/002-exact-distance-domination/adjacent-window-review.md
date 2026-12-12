# Independent replay: compatibility across two edge windows

**Status: AI-REVIEWED, not formally verified.** The 24-column result was developed
by the unconditional lower-bound worker (GPT-6.3 Astra, persistent). The project
coordinator checked its logical reduction, inspected the implementation, and
replayed the exact Python checker separately. No novelty or sharpness claim.

* Completeness is for a relaxation of actual dominating sets. The list consists
  of all selected groups reaching the local outer-line window, including those
  anchored beyond it. Their weighted shares use the full outer footprint.
* The search either assigns each outer target exactly one group, or chooses the
  two groups at the unique doubly hit target before recursing. This also handles
  a group with no other hit in the window. Two excess hits alone cost 304.
* For every possible pair, a group that hits both windows must occur in both
  projected lists as the same set of centers. The checker merges identical
  groups and rejects only necessary incompatibilities. In particular a run of
  three singletons cannot be its own ordinary component.
* The seam columns 11 and 12 are excluded from both individual depth-one hole
  counts. Their interior positions in the combined window let us identify the
  unique remaining candidate at depth four. All depth-four charges come from
  a separate group reserve (111 per depth-four center), not a new use of the
  top-group shares. The common per-column price, not a local recalculation of
  any group's actual budget, is what is summed over disjoint intervals.
* `python3 -B -S adjacent_windows.py` exited successfully, with output identical
  to the archived worker output. No numerical tolerances or external solver
  are involved. The saved stdout is sufficient to check that the original
  searches cover respectively 3,614,875 and 840,605 nodes.

At goal 408 the 990 crossing-compatible list pairs have either a seam hole
or a forced three-singleton component. This does not classify the equality
cases of an actual grid cover. For example, increasing the goal to
(1232/3=256+464/3), using the improved single-window minimum (464/3),
finds an unresolved pair of lower price exactly 408:
```text
{(3,0)}, {(0,2)}, {(2,0)}, {(4,3)}, {(7,3),(8,3),(9,3)},
{(13,0)}, {(14,0)}, {(12,3)}, {(15,3)}, {(18,3),(19,3),(20,3)},
{(24,0)}, {(25,0)}, {(24,2)}.
```
This pair is not an extremal cover and does not disprove a stronger bound.
In this projection, targets `(8,2)` and `(19,2)` force respectively
`(8,5)` and `(19,5)`: after excluding the visible unselected centers
and the ordinary neighbors of listed bars, each candidate list is a singleton.
These depth-five obligations are not counted in the 408 checker.
