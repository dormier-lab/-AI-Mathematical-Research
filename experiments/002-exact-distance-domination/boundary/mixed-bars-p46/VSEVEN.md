# The sharp V prices with six and seven exceptional centers

**Status: AI-REVIEWED, not formally verified.** This restricted extension
of [VFIVE.md](VFIVE.md) does not give the unrestricted side inequality.

At period 46 and arbitrary finite repair depth, let the tail be V
(parallel to the side). Among selections admitting a periodic
partition into straight four-bars of either orientation and exactly
$r$ singleton groups per period, the minimum of $s=K-4w$ is **10**
for $r=6$ and **11** for $r=7$.

In the multiset relaxation of VFIVE, first take $r=7$. If $s<10$,
then with $N+b$ bars anchored before a far cut $N$ we have
$$
      s=4b+7\le7,\qquad b\le0,\qquad W=46b+91\le91.
$$
Choose a witness minimizing its deepest missing standard V anchor
depth $d$ as before. Let $I$ count singleton occurrences of depths
0 through 11. Suppose $d\ge31$. In relative depths $[-16,15]$,
the charged rows begin at physical depth at least 15 and none of
the $I$ front singletons reaches them.

* If $I\le1$, [TWO.md, (1)](TWO.md) gives front waste at least
  82, leaving at most 9. The [small checker](vseven.py) runs the
  last-missing-V test of VFIVE with $g=16$, budget 9 and up to
  seven singletons. Only the two shifted-V regroupings and the
  four-singleton regrouping are forbidden; phase replacement is
  unnecessary. Its 267 nodes exclude a canonical cover. It sets
  apart V anchors 1 through 15: a witness for relative target
  depths $[-16,3]$ has anchor depth at most 6 and cannot hit
  beyond 12, whereas the next fixed V starts hitting only at 13.
* If $I\ge2$, [TARIFF14.md](TARIFF14.md) gives front waste at
  least 62, leaving at most 29. At most five singletons can reach
  the charged window. This is exactly the first test
  $(g,\text{budget},\text{singles})=(16,29,5)$ of
  [vfive_wall.cpp](vfive_wall.cpp), again excluding a cover.

The regroupings and phase replacements of VFIVE remain valid here.
In either operation using four deep singleton occurrences, the
other **three** singletons can hit at most nine of the 46 physical
edge sites. There is still an untouched bar at anchor depth at most
three to split. All tail anchors modified by the replacement have
physical depth at least $31-16-6=9$, and the shifted-V regrouping
is at the missing depth itself. The price, coverage and seven
singleton occurrences are therefore preserved as in VFIVE.

Consequently $d<31$. Set apart the guaranteed standard V occurrences
starting at physical depth 31. At most 31 other bars remain. The
second array of [vfive_prices.txt](vfive_prices.txt), originally
found for width 31 and $I=1$, has zero weight on all set-apart
footprints. Its total weight $A$, maximal bar weight $B$ and
maximal **unrestricted** singleton weight $C$ satisfy
$$
31B+7C-A=31(1{,}048{,}572)+7(343{,}965)-34{,}955{,}498
       =-42{,}011.
$$
This rules out coverage, proving $s\ge11$ by congruence. Any
six-singleton ledger can be extended to a seven-singleton ledger
by adding one singleton occurrence at depth zero, raising $s$ by
one and preserving the tail. Hence $s\ge10$ with six.

For equality, split the V bar at $(0,0)$ of the two-exception
example in [TABLE.md](TABLE.md) into four singles, giving six
with $w=3,K=22$. Add the unused $(0,4)$ to reach seven with
$w=3,K=23$. The [checker](vseven.py) verifies the new wall,
weights, disjoint center sets, tail and all true offsets. Run
the referenced earlier checks and
`python -I -S -B vseven.py` and compare the [output](vseven.log).

The project coordinator independently replayed the exact Python checker and checked the reuse of the earlier wall test and the six-to-seven monotonicity under a single additional occurrence. The strip-potential worker was GPT-6.3 Astra (persistent).

See the [independent repeat and proof audit](../../../../verification/002-exact-distance-domination/REVIEW-VSEVEN.md).
