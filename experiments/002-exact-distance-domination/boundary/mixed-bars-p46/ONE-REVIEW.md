# Independent replay of the period-46 one-exception certificate

**Status: AI-REVIEWED, not formally verified.** I independently compiled
the front checker and ran both exact Python checkers with assertions
enabled, matching all three original outputs byte for byte. This
reviews the result of the strip-potential worker (GPT-6.3 Astra,
persistent) for a partition into straight four-bars and exactly one
singleton **per period 46**. The previously reviewed four-bar theorem
handles the no-singleton case.

* In the front potential, the singleton's actual 13-offset footprint is
  charged, together with a penalty of 23. Its solid radius-three diamond
  is used only on the favorable coverage side. The added action
  preserves the common-midpoint ordering required by the prefix lemma,
  does not add a new action reaching relative tangent offset \(-4\),
  and has a positive take cost. The closure has 4,567 labels at round 54
  and verifies 8,388 successors.
* For exactly one singleton \(2W=23s+3\), independently of the tail
  orientation. For a strict saving below 10, the front tariff and
  congruences leave only \(s=9\) for the parallel tail and \(s=7\) for
  the normal tail. If the singleton is at depth at least 12 it has no
  front action; this is impossible in the normal-tail case, since
  \(W=82<83\). In the shallow cases its actual footprint reaches at
  most depth 14, whereas both excluded deep walls are tested at
  depth at least 15, with respective budgets 45 (parallel) and 22
  (normal). The parallel deep-singleton test instead permits a
  singleton in the wall and uses budget 22.
* Choose a legal parallel partition minimizing the deepest missing
  standard depth (or with no missing bars). A parallel four-bar shifted
  by one at that deepest missing anchor can be repartitioned with the
  adjacent singleton as the standard bar plus a different singleton
  in the same row. This does not change any deeper bars or the selected
  set. Because there is one standard anchor per depth, it strictly
  reduces the deepest missing depth. This justifies forbidding precisely
  the two shifted-bar/singleton pairs, not shifted bars in general.
* The wall checker counts repeat incidence by successive intersections
  with the union of previously covered sites. It includes every genuine
  witness of its selected finite targets, plus relaxed placements.
  Branching on an outstanding site is complete even if an actual cover
  uses more bars than the resulting recursion branch. Omitted bars can
  only reduce paid overlap. The three negative results and their full
  search counts were reproduced.
* The final integer target weights vanish on all retained standard bar
  footprints. All bars and singleton placements able to meet positive
  weights are included, using true offsets modulo 46. The counts
  available beyond the retained standard bars are at most 39 parallel
  and 31 normal bars, respectively, plus the single exceptional point.
  The strict integer margins are 34,602 and 734,535.

Any improving period-46 repair must therefore leave at least two
singletons in every period-46 straight-four-bar partition with
remaining centers counted individually. Nothing here excludes a
partition of larger period, or proves the unrestricted lower bound.
