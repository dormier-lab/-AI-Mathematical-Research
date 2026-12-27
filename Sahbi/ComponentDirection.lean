module

public import Sahbi.NoFour
public import Sahbi.RimPay
public import Sahbi.BoundaryRun

@[expose] public section

/- The two excesses cannot both be positive. The proof is uniform
   over rectangles of side lengths at least three. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Int} {u x : Point}

theorem Board.has_long_runs (B : Board O P M w h) : LongRuns P h :=
  fun z hz hb => ⟨B.boundary_long z hz hb,B.boundary_long_rev z hz hb⟩

theorem flip_walk_sum (P : Point → Prop) (u : Point) (w h : Int) (f : Point → Int) :
    (∑ z ∈ mass (Walk (flipSet P) u.swap) h w, f z) =
    ∑ z ∈ mass (Walk P u) w h, f z.swap := by
  rw [walk_flip]
  refine sum_bij' (fun z _ => z.swap) (fun z _ => z.swap) ?_ ?_ ?_ ?_ ?_
  · intro z hz
    obtain ⟨ha,hb⟩ := mem_mass.mp hz
    exact mem_mass.mpr ⟨mem_rect.mpr (mem_rect.mp ha).symm,hb⟩
  · intro z hz
    obtain ⟨ha,hb⟩ := mem_mass.mp hz
    exact mem_mass.mpr ⟨mem_rect.mpr (mem_rect.mp ha).symm,hb⟩
  · exact fun _ _ => rfl
  · exact fun _ _ => rfl
  · exact fun _ _ => rfl

theorem Board.boundary_payment (B : Board O P M w h)
    (hw : 3 ≤ w) (hh : 3 ≤ h) (u : Point) :
    (∑ z ∈ mass (Walk P u) w h, (bit (rimH h z) + bit (rimV w z))) ≤
    ∑ z ∈ mass (Walk P u) w h, bit (coreBonus P z) := by
  have hh' := B.rim_budget hh B.has_long_runs u
  have hv' := B.flip.rim_budget hw B.flip.has_long_runs u.swap
  rw [flip_walk_sum, flip_walk_sum] at hv'
  have eq (z : Point) : bit (coreBonus P z) =
      bit (railPay P z) + bit (railPay (flipSet P) z.swap) := by
    have := B.exclusive_bonus z
    by_cases h₁ : railPay P z <;> by_cases h₂ : railPay (flipSet P) z.swap <;>
      simp_all only [coreBonus, bit, and_self, not_true_eq_false, or_self,
        false_or, or_false, ↓reduceIte] <;> omega
  simp only [eq, sum_add_distrib, rimV]
  exact add_le_add hh' hv'

theorem Board.four_joint_nonpos (B : Board O P M w h) (hw : 3 ≤ w) (hh : 3 ≤ h)
    (hx : Walk P u x) (hq : onFour P x) :
    excess O P (Walk P u) w h +
      excess (flipSet O) (flipSet P) (flipSet (Walk P u)) h w ≤ 0 := by
  have hd := B.degree_four hx hq
  have hr := B.boundary_payment hw hh u
  rw [B.joint_excess (by omega) (by omega)]
  simp only [sum_sub_distrib, sum_add_distrib] at hd hr ⊢
  omega

theorem Board.dichotomy (B : Board O P M w h) (hw : 3 ≤ w) (hh : 3 ≤ h)
    (u : Point) (hu : P u) :
    excess O P (Walk P u) w h ≤ 0 ∨
    excess (flipSet O) (flipSet P) (flipSet (Walk P u)) h w ≤ 0 := by
  by_cases hf : ∃ x, Walk P u x ∧ onFour P x
  · obtain ⟨x,hx,hq⟩ := hf
    have := B.four_joint_nonpos hw hh hx hq
    omega
  · exact B.no_four_alternative hu (fun x hx hq => hf ⟨x,hx,hq⟩)

end Sahbi.Crossing
