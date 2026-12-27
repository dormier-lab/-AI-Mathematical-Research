module

public import Sahbi.SideCount
public import Sahbi.SignedCorner

@[expose] public section

namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h : Int}

theorem Board.quota_of_requests (B : Board O P M w h)
    (kp : ∀ z, K z → P z)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u)
    (hc : ∀ s : Int, s = 1 ∨ s = -1 →
      (∑ z ∈ mass K w h, bit (∃ v, CornerRequest O P M s z v)) ≤
       ∑ z ∈ mass K w h, budget O P w h z) :
    Quota O P K w h := by
  have hp : (∑ z ∈ mass K w h, cornerValue O P M z) ≤
      ∑ z ∈ mass K w h, budget O P w h z :=
    le_trans (sum_le_sum (fun z hz => (B.corner_bounds (kp z (mem_mass.mp hz).2)).1))
      (hc 1 (.inl rfl))
  have hn : (∑ z ∈ mass K w h, -cornerValue O P M z) ≤
      ∑ z ∈ mass K w h, budget O P w h z :=
    le_trans (sum_le_sum (fun z hz => (B.corner_bounds (kp z (mem_mass.mp hz).2)).2))
      (hc (-1) (.inr rfl))
  rw [sum_neg_distrib] at hn
  have hd := B.load_identity kp kn
  have he := B.excess_budget kp
  unfold Quota
  omega

end Sahbi.Crossing
