import Sahbi.Assembly
import Sahbi.BoardTransfer
import Sahbi.EvenReduction

/- Reduce the fixed grid problem to two local component estimates
   and the even-core estimate, keeping the board data explicit. -/
namespace Sahbi.Assembly
open Crossing

def DirectionLaw : Prop :=
  ∀ {O P : Point → Prop} {M : Point → Point} {w h : Int},
    Board O P M w h → 3 ≤ w → 3 ≤ h → ∀ u, P u →
      excess O P (Walk P u) w h ≤ 0 ∨
      excess (flipSet O) (flipSet P) (flipSet (Walk P u)) h w ≤ 0

def PortLaw : Prop :=
  ∀ {O P : Point → Prop} {M : Point → Point} {w h : Int},
    Board O P M w h → 3 ≤ w → 3 ≤ h → ∀ u, P u →
      Quota O P (Walk P u) w h

theorem flip_walk (P : Point → Prop) (u : Point) :
    flipSet (Walk P u) = Walk (flipSet P) u.swap := by
  funext z
  exact propext ⟨fun h => Walk.swap (show Walk P u z.swap from h), fun h => h.swap⟩

theorem budgets_of_laws (hd : DirectionLaw) (hq : PortLaw)
    {O P : Point → Prop} {M : Point → Point} {w h : Int}
    (B : Board O P M w h) (hw : 3 ≤ w) (hh : 3 ≤ h) (u : Point) (hu : P u) :
    LocalBudgets O P (Walk P u) w h := by
  refine ⟨hd B hw hh u hu, hq B hw hh u hu, ?_⟩
  rw [flip_walk]
  exact hq B.flip hh hw u.swap hu

theorem odd_of_laws (hd : DirectionLaw) (hq : PortLaw) : OddComponents := by
  intro m n hm hn _ _ S M hc hM u hu
  exact budgets_of_laws hd hq (board_lift hc hM) (by omega) (by omega)
    (Crossing.coord u) (liftEnds_iff.mpr hu)

theorem all_of_laws (hd : DirectionLaw) (hq : PortLaw) (he : EvenCoreLaw) :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n :=
  Sahbi.Assembly.assemble (odd_of_laws hd hq)
    (fun _ _ _ _ hp => upper_of_even_core he hp)

end Sahbi.Assembly
