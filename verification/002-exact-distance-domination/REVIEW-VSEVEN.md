# Independent review: V tail with six and seven exceptions

**Verdict: AI-REVIEWED, no substantive objection.** This is an
independent AI audit relying on the VFIVE and TARIFF14 checks. It is
not human review, formal verification or an unrestricted side bound.

For seven singleton occurrences in a period-46 multiset, the V
fluxes vanish. Thus $s=4b+7<10$ implies $b\le0$ and
$W=46b+91\le91$. Choose the canonical multiset before counting $I$.
If its deepest missing depth $d\ge31$, all charged wall rows begin
at physical depth at least 15.

* For $I\le1$, the inherited front bound is 82, leaving at most
  nine. The additional test permits all seven singleton occurrences.
  Relative target rows $[-16,3]$ need only anchors $[-22,6]$, which
  can hit at most depth 12. Designated V anchors 1 through 15
  therefore suffice. The two shifted-bar tests and the four-singleton
  test are necessary for the canonical multiset. The 267-node replay
  excludes a cover without any phase-change pruning.
* For $I\ge2$ the conserved tariff gives 62. At most five singletons
  reach the wall because every front singleton ends by depth 14.
  The remaining budget is at most 29. This is precisely the first
  VFIVE wall test. Whenever an exchange deletes four deep singleton
  occurrences, the other three can serve at most nine of the 46 edge
  sites. Thus a pre-existing, untouched boundary bar can be split
  to restore the number of singleton occurrences. Its anchor has
  depth at most three; installed anchors have depth at least nine.
  The required invariants are the total number of bars and the
  singleton count, not the counts of the two bar orientations
  separately.

Hence all normalized V anchors from depth 31 onwards are present.
The independent VFIVE cap check on the second array gives
$A=34955498$, $B=1048572$, and the unrestricted singleton cap
$\max(343965,316354)=343965$. The designated bars have zero weight.
The inequality $31B+7C-A=-42011<0$ contradicts coverage. The next
possible value of $4b+7$ is 11.

The seven-exception lower bound was proved for **multisets**. Thus a
six-exception selection can be augmented at depth zero even if there
is no unused edge site: a new occurrence suffices. This increases the
occurrence excess by exactly one, proving the bound of ten. Both
attaining witnesses use actual disjoint centers, with $K=22$ or
$23$ at width three.

I inspected the complete checker and reproduced its log byte for byte:

~~~sh
python3 -I -S -B vseven.py | cmp - vseven.log
~~~

