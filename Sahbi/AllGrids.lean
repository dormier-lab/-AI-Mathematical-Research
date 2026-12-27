module

public import Sahbi.PortClose
public import Sahbi.RequestPayment

@[expose] public section

/- The reachability class consists of matched sites and is closed
   under every step to another matched site. -/
namespace Sahbi.Assembly
open Crossing

theorem quota_on_walk : QuotaOnWalk := by
  intro O P M w h B _ _ u _
  apply B.quota
  · exact fun _ hw => hw.last
  · exact fun _ hw _ hp hs => hw.next hs hp

theorem all_grids : ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n :=
  all_of_quota quota_on_walk

end Sahbi.Assembly
