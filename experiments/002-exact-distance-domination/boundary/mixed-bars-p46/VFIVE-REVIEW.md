# Independent replay: five singleton groups and a parallel tail

**Status: AI-REVIEWED, not formally verified.** I independently
replayed the exact C++ wall and terminal checks, the conserved tariff
checker and the positive witness, and inspected the mathematical
connection among them. The work was developed by the strip-potential
worker (GPT-6.3 Astra, persistent).

* For the tariff the exterior cost of a physical group is distributed
  among all its 20 or 23 possible roles relative to a window start.
  A role with no target hits may still have a positive tariff;
  including it in the period sum and omitting it in local branch
  search is valid because it is nonnegative. Every role occurs once
  around a period, and every physical target appears 14 times.
  The exact sums are \(98 e(o,d)\) for exterior charge per group,
  and 98 times the repeat incidence count after summing windows.
  The local certificate establishes \(98W_{<9}\ge132p\).
* At period 46 and exactly five singleton groups, the zero parallel
  flux gives \(s=4b+5,\ W=46b+65\). An improving candidate has
  \(b\le1,\ W\le111\). For two front occurrences, two separated
  marks, a certified joint mark, one mark plus an ordinary
  nonspecial occurrence, or one synthetic parallel bar exhaust
  the possibilities; the added cost is at most 20. This gives
  the stated budgets \(29,48,49,49,49\).
* In a deep wall search, rows strictly deeper than the deepest
  outstanding target are complete, including the initially full
  rows beyond the target range. The upfront overlap fee for hits
  in those rows is consequently exact, and the remaining overlap
  is recomputed in the unfixed rows. Every branch still uses true
  offsets. A canonical pruning test may be used on a partial
  path, since the listed occurrences alone imply a whole-cover
  surgery independently of any later choices.
* When four high singleton occurrences substitute for one of the
  \(k+1\) removable bars, they each have their entire footprint
  in the region serviced by the new tail. A remaining singleton
  alone cannot cover all 46 edge targets, so there is an untouched
  edge-reaching bar. Its depth is at most three and all affected
  replacement bars start at depth at least nine. Splitting it
  again yields five singleton occurrences and preserves coverage.
  Comparing at a far cut shows both bar and singleton counts are
  unchanged. Tangential translation is legitimate and strictly
  reduces the deepest missing anchor.
* The terminal search uses caps valid for each center group
  meeting the supported rows. The initially reserved standard
  bars hit none of the nine required shallow rows. Starting from
  total cap budget minus required target weight, every step
  deducts its nonnegative cap deficit and any repeated weight.
  Every actual covering completion supplies a possible branch
  even if some of its groups are not needed for those nine rows.
  The six exact cases reject all improving candidates.

The attaining construction adds an unused singleton to the
four-exception parallel witness, for width three, 25 centers
in that width and surplus 13. It has a genuine disjoint
period-46 partition, not just multiset feasibility. This does
not settle six or more exceptional centers or larger periods.
