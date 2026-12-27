module

public import Sahbi.EvenLift
public import Sahbi.OddReduction

@[expose] public section

/- Reduce every rectangle with an even side to a single rectangular
   core estimate. Bounds on the missing line are for the original
   configuration, not for a restriction of the matching. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {m n : Nat} {S : Finset (Grid m n)} {M : Grid m n → Grid m n}

def EvenCoreLaw : Prop :=
  ∀ {O P : Point → Prop} {M : Point → Point} {w h : Nat},
    w % 2 = 0 → h % 2 = 0 → EvenRules O P M →
    (∀ a, O a → a ∈ rect ((w : Int)+1) ((h : Int)+1)) →
    total O P w h ≤ 0

theorem grid_core_cap (hcore : EvenCoreLaw) (hc : controlled Adj S) (hm : perfect Adj S M) :
    total (liftSet S) (liftEnds S) ((n : Int) - (n%2 : Nat)) ((m : Int) - (m%2 : Nat)) ≤ 0 := by
  have hn : (n : Int) - (n%2 : Nat) = ((n-n%2 : Nat) : Int) := by omega
  have hh : (m : Int) - (m%2 : Nat) = ((m-m%2 : Nat) : Int) := by omega
  rw [hn, hh]
  apply hcore (by omega) (by omega) (grid_even_rules hc hm)
  intro z hz
  have h := liftSet_in S z hz
  rw [mem_rect] at h ⊢
  omega

theorem total_drop_row (O P : Point → Prop) (w : Int) {h : Int} (hh : 1 ≤ h) :
    total O P w h = total O P w (h-1) + line O P w (h-1) := by
  have he : Ico 0 h = insert (h-1) (Ico 0 (h-1)) := by
    ext x; simp only [mem_insert, mem_Ico]; omega
  unfold total line rect
  rw [sum_product, sum_product, ← sum_add_distrib]
  apply sum_congr rfl
  intro x _
  rw [he, sum_insert (by simp), add_comm]

theorem total_drop_col (O P : Point → Prop) {w : Int} (h : Int) (hw : 1 ≤ w) :
    total O P w h = total O P (w-1) h + line (flipSet O) (flipSet P) h (w-1) := by
  rw [← flip_total O P w h, total_drop_row _ _ _ hw, flip_total]

theorem cap_missing_row (hcore : EvenCoreLaw) (hc : controlled Adj S) (hM : perfect Adj S M)
    (hm : m%2 = 1) (hn : n%2 = 0) : normalizedScore S ≤ lineBound n := by
  have h := grid_core_cap hcore hc hM
  rw [hm, hn, Nat.cast_zero, Nat.cast_one, sub_zero] at h
  let i : Fin m := ⟨m-1, by omega⟩
  have hi : (i.val : Int) = (m : Int)-1 := by dsimp [i]; omega
  have hr := rowScore_le S M hc hM i
  rw [← line_as_rowScore, hi] at hr
  unfold normalizedScore
  rw [← total_score, total_drop_row _ _ _ (by omega)]
  exact (add_le_add h hr).trans_eq (zero_add _)

theorem cap_missing_col (hcore : EvenCoreLaw) (hc : controlled Adj S) (hM : perfect Adj S M)
    (hm : m%2 = 0) (hn : n%2 = 1) : normalizedScore S ≤ lineBound m := by
  have h := grid_core_cap hcore hc hM
  rw [hm, hn, Nat.cast_zero, Nat.cast_one, sub_zero] at h
  let j : Fin n := ⟨n-1, by omega⟩
  have hj : (j.val : Int) = (n : Int)-1 := by dsimp [j]; omega
  have hv := columnScore_le S M hc hM j
  rw [← line_as_columnScore, hj] at hv
  unfold normalizedScore
  rw [← total_score, total_drop_col _ _ _ (by omega)]
  exact (add_le_add h hv).trans_eq (zero_add _)

theorem twice_oriented_even (hm : m%2 = 0) (n : Nat) :
    2 * oriented m n = m * n := by
  have ha : (m+1)/2 = m/2 := by omega
  have hb : (2*n+2)/3 + n/3 = n := by omega
  have hd : 2 * (m/2) = m := by omega
  rw [oriented, ha, ← Nat.mul_add, hb, ← Nat.mul_assoc, hd]

theorem upper_of_even_core (hcore : EvenCoreLaw) {m n : Nat} (he : m%2 = 0 ∨ n%2 = 0) :
    Upper m n := by
  intro S M hc hM
  have h₁ : oriented m n ≤ bound m n := le_max_left _ _
  have h₂ : oriented n m ≤ bound m n := le_max_right _ _
  by_cases hm : m%2 = 1
  · have hs := cap_missing_row hcore hc hM.1 hm (by omega)
    have hv := twice_oriented_odd (n := n) hm
    unfold normalizedScore at hs
    omega
  by_cases hn : n%2 = 1
  · have hs := cap_missing_col hcore hc hM.1 (by omega) hn
    have hv := twice_oriented_odd (n := m) hn
    rw [Int.mul_comm (n : Int) m] at hv
    unfold normalizedScore at hs
    omega
  have hs := grid_core_cap hcore hc hM.1
  have h₃ : m%2 = 0 := by omega
  have h₄ : n%2 = 0 := by omega
  have hv := twice_oriented_even h₃ n
  rw [h₃, h₄, Nat.cast_zero, sub_zero, sub_zero, total_score, ← Nat.cast_mul] at hs
  omega

end Sahbi.Crossing
