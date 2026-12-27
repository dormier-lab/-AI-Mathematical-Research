module

public import Sahbi.Assembly
public import Sahbi.ComponentDirection
public import Sahbi.EvenUpper

@[expose] public section

/- The same one-orientation quota applies on the transposed board.
   Neither an extra separation hypothesis nor a size ordering is needed. -/
namespace Sahbi.Assembly
open Crossing

def QuotaOnWalk : Prop :=
  ∀ {O P : Point → Prop} {M : Point → Point} {w h : Int},
    Board O P M w h → 3 ≤ w → 3 ≤ h → ∀ u, P u →
      Quota O P (Walk P u) w h

theorem budgets_of_quota (hq : QuotaOnWalk)
    {O P : Point → Prop} {M : Point → Point} {w h : Int}
    (B : Board O P M w h) (hw : 3 ≤ w) (hh : 3 ≤ h) (u : Point) (hu : P u) :
    LocalBudgets O P (Walk P u) w h := by
  refine ⟨B.dichotomy hw hh u hu, hq B hw hh u hu, ?_⟩
  rw [← walk_flip]
  exact hq B.flip hh hw u.swap hu

theorem odd_of_quota (hq : QuotaOnWalk) : OddComponents := by
  intro m n hm hn _ _ S M hc hM u hu
  exact budgets_of_quota hq (board_lift hc hM) (by omega) (by omega)
    (Crossing.coord u) (liftEnds_iff.mpr hu)

theorem all_of_quota (hq : QuotaOnWalk) :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n :=
  Sahbi.Assembly.assemble (odd_of_quota hq)
    (fun _ _ _ _ hp => upper_of_even hp)

end Sahbi.Assembly
