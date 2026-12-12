import Sahbi.ExactSigns
import Sahbi.JointExcess

/- Optional companion to the quota proof: exact formulas for the two
   ways of expressing the finite load budget in equation (4). -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h : Int} {z : Point}

noncomputable def vDeg (P : Point → Prop) (z : Point) : Int :=
  bit (P (north z)) + bit (P (south z))

private theorem Board.vDeg_bound (B : Board O P M w h) (z : Point) :
    vDeg P z ≤ bit (O (north z)) + bit (O (south z)) := by
  have cmp (y : Point) : bit (P y) ≤ bit (O y) := by
    by_cases hp : P y
    · rw [bit_of hp, bit_of (B.sub _ hp)]
    · rw [bit_not hp]
      exact (bit_range _).1
  unfold vDeg
  exact add_le_add (cmp _) (cmp _)

private theorem Board.vertical_rim (B : Board O P M w h) (hz : P z) :
    bit (north z ∈ rect w h) + bit (south z ∈ rect w h) = 2 - bit (rimH h z) := by
  obtain ⟨hx,hy⟩ := mem_rect.mp (B.pin _ hz)
  have hh : 2 ≤ h := by
    by_contra hn
    have h1 : ¬O (north z) := by
      intro hu
      have hyn := (mem_rect.mp (B.inside _ hu)).2
      dsimp [north] at hyn
      omega
    have h2 : ¬O (south z) := by
      intro hu
      have hys := (mem_rect.mp (B.inside _ hu)).2
      dsimp [south] at hys
      omega
    have ht := B.triple z hz
    rw [bit_not h1, bit_not h2] at ht
    have hw := (bit_range (O (west z))).2
    have he := (bit_range (O (east z))).2
    omega
  simp only [bit, mem_rect, north, south, hx, true_and, rimH]
  split_ifs <;> omega

theorem Board.budget_formulas (B : Board O P M w h) (hz : P z) :
    budget O P w h z =
      (if vacancy O z = 0 then vDeg P z else 0) - bit (rimH h z) ∧
    budget O P w h z = bit (UnitSite O P h z) := by
  have hw : (z.1 + -1,z.2) = west z := by simp [west, sub_eq_add_neg]
  have he : (z.1 + 1,z.2) = east z := rfl
  have ht := B.triple z hz
  have hc := B.vertical_rim hz
  have hv := B.vDeg_bound z
  have hb := B.budget_nonneg hz
  have hr := bit_range (rimH h z)
  by_cases hside : ¬ O (west z) ∨ ¬ O (east z)
  · obtain ⟨hn,hs⟩ := B.vertical_both hz hside
    have h1 := bit_of (B.inside _ hn)
    have h2 := bit_of (B.inside _ hs)
    have h0 : bit (rimH h z) = 0 := by omega
    have hno : ¬UnitSite O P h z := by
      intro hu
      exact hside.elim (fun h => h hu.2.2.1) (fun h => h hu.2.2.2.1)
    rw [bit_of hn, bit_of hs] at ht
    rw [bit_not hno, h0]
    unfold budget sideLoad vacancy
    rw [hw, he, B.score_occupied hn, B.score_occupied hs]
    rcases hside with hx|hx
    · rw [bit_not hx] at ht
      have hy : O (east z) := bit_one.mp (by omega)
      simp [hx, hy, bit]
    · rw [bit_not hx] at ht
      have hy : O (west z) := bit_one.mp (by omega)
      simp [hx, hy, bit]
  · have hl : O (west z) := not_not.mp (fun h => hside (.inl h))
    have hr' : O (east z) := not_not.mp (fun h => hside (.inr h))
    rw [bit_of hl, bit_of hr'] at ht
    have h0 : vacancy O z = 0 := by simp [vacancy, bit_of hl, bit_of hr']
    have hq : budget O P w h z = vDeg P z - bit (rimH h z) := by
      unfold budget sideLoad vDeg
      rw [hw, he, ite_eq_left hl, ite_eq_left hr', B.score_eq, B.score_eq]
      omega
    rw [ite_eq_left h0]
    refine ⟨hq, ?_⟩
    by_cases hu : UnitSite O P h z
    · rw [bit_of hu]
      have h1 := B.budget_unit hz hu.1 hu.2.1 hu.2.2.1 hu.2.2.2.1 hu.2.2.2.2
      omega
    · rw [bit_not hu]
      have hi := (mem_rect.mp (B.pin _ hz)).2
      by_cases hm : rimH h z
      · have hx := bit_of hm
        omega
      · have hy : 0 < z.2 ∧ z.2 + 1 < h := by unfold rimH at hm; omega
        have hn : ¬ P (north z) := fun h => hu ⟨hy.1,hy.2,hl,hr',.inl h⟩
        have hs : ¬ P (south z) := fun h => hu ⟨hy.1,hy.2,hl,hr',.inr h⟩
        rw [hq, vDeg, bit_not hn, bit_not hs, bit_not hm]
        omega

theorem Board.excess_exact (B : Board O P M w h) (kp : ∀ z, K z → P z) :
    excess O P K w h =
      ((candidates O P K w h (-1)).card : Int) + (candidates O P K w h 1).card -
      ((∑ z ∈ (mass K w h).filter (fun z => vacancy O z = 0), vDeg P z) -
        ((mass K w h).filter (rimH h)).card) := by
  rw [B.excess_budget kp, sum_filter]
  have hh : ((mass K w h).filter (rimH h)).card =
      ∑ z ∈ mass K w h, bit (rimH h z) := by
    have he : (∑ _ ∈ (mass K w h).filter (rimH h), (1 : Int)) =
        ((mass K w h).filter (rimH h)).card := by rw [sum_const, nsmul_eq_mul, Int.mul_one]
    rw [← he, sum_filter]
    rfl
  rw [hh, ← sum_sub_distrib]
  exact congrArg (fun x : Int =>
    ((candidates O P K w h (-1)).card : Int) + (candidates O P K w h 1).card - x)
    (sum_congr rfl fun z hz => (B.budget_formulas (kp _ (mem_mass.mp hz).2)).1)

theorem Board.excess_units (B : Board O P M w h) (kp : ∀ z, K z → P z) :
    excess O P K w h =
      ((candidates O P K w h (-1)).card : Int) + (candidates O P K w h 1).card -
      ((mass K w h).filter (UnitSite O P h)).card := by
  have he : (∑ _ ∈ (mass K w h).filter (UnitSite O P h), (1 : Int)) =
      ((mass K w h).filter (UnitSite O P h)).card := by rw [sum_const, nsmul_eq_mul, Int.mul_one]
  rw [B.excess_budget kp, ← he, sum_filter]
  exact congrArg (fun x : Int =>
    ((candidates O P K w h (-1)).card : Int) + (candidates O P K w h 1).card - x)
    (sum_congr rfl fun z hz => (B.budget_formulas (kp _ (mem_mass.mp hz).2)).2)

/-- The absolute signed corner sum is paid for by the actual set of
    interior unit sites. No choice or decomposition of strips is required. -/
theorem Board.signed_unit_bound (B : Board O P M w h) (kp : ∀ z, K z → P z)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) :
    |∑ z ∈ (mass K w h).filter (loneFace P),
      vacancy O z * (if faceEdge P M z then 1 else -1)| ≤
      (((mass K w h).filter (UnitSite O P h)).card : Int) := by
  rw [← B.candidate_signs kp kn, abs_le']
  have h₁ := B.excess_units kp
  obtain ⟨hl,hr⟩ := B.quota kp kn
  omega

end Sahbi.Crossing
