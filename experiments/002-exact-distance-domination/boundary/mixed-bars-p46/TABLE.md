# Exact period-46 costs with up to two singleton groups

**Status: AI-REVIEWED, not formally verified.** Fix the tangential period at 46. A repair has an eventually standard tail and admits a partition of the same period into straight four-bars of either orientation and exactly (r) singleton groups, counted per period. At arbitrary finite repair depth the exact minima of the side surplus are:

| Tail | (r=0) | (r=1) | (r=2) |
| --- | ---: | ---: | ---: |
| Parallel (V) | 12 | 13 | 10 |
| Normal (H) | 14 | 11 | 12 |

The lower bounds are proved in [MIXED](MIXED.md), [H14](H14.md), [ONE](ONE.md), and [TWO](TWO.md). The [explicit attainment checker](exact_table.py) verifies coverage and center disjointness for all six examples with the true Manhattan distance-three offsets or the center itself. The largest repair width among these examples is five. The strip-potential worker was GPT-6.3 Astra (persistent); the coordinator independently computed the two new normal witnesses and the two-singleton parallel witness and replayed the whole table, matching [the saved log](exact_table.log).

For the two-singleton parallel case, the near bars begin at (0,0), (1,13), (1,19), (1,33), and (2,26), and the singleton centers are (2,8) and (2,9). Keep the standard bars from depth three. In the one-singleton normal case, keep every standard normal anchor at nonnegative depth and add parallel bars at (0,21), (1,30), normal bars at (0,7), (0,14), and singleton (0,39). The second singleton at (0,1) gives the two-singleton normal witness.

None of these repairs strictly improves the benchmark 10. The restriction on an improvement at period 46 is that every same-period four-bar partition must leave at least three singleton groups. The exact unrestricted cost is unknown.
