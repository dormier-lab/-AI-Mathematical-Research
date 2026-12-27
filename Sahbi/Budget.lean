module

public import Sahbi.Cancellation

@[expose] public section

/- The physical mask matters here: an exterior vacancy has score zero,
   unlike an actual unoccupied site. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h t : Int} {z : Point}

noncomputable def sideLoad (O P : Point → Prop) (d : Int) (z : Point) : Int :=
  if O (z.1+d, z.2) then 0
  else bit (Single O P (north z)) + bit (Single O P (south z))

noncomputable def budget (O P : Point → Prop) (w h : Int) (z : Point) : Int :=
  sideLoad O P (-1) z + sideLoad O P 1 z -
    (score O P w h (north z) + score O P w h (south z))

theorem Board.vertical_both (B : Board O P M w h) (hz : P z)
    (hv : ¬ O (west z) ∨ ¬ O (east z)) :
    O (north z) ∧ O (south z) := by
  have ht := B.triple z hz
  have h1 := bit_range (O (west z))
  have h2 := bit_range (O (east z))
  have h3 := bit_range (O (north z))
  have h4 := bit_range (O (south z))
  refine ⟨bit_one.mp ?_, bit_one.mp ?_⟩
  all_goals rcases hv with hv | hv <;> rw [bit_not hv] at ht <;> omega

theorem Board.load_difference (B : Board O P M w h) (hz : P z) :
    sideLoad O P (-1) z - sideLoad O P 1 z = signedTotal O P z := by
  have he : (z.1 + -1, z.2) = west z := by simp [west, sub_eq_add_neg]
  have he' : (z.1 + 1, z.2) = east z := rfl
  unfold sideLoad signedTotal vacancy
  rw [he, he']
  by_cases hl : O (west z)
  · by_cases hr : O (east z)
    · simp [bit, hl, hr]
    · obtain ⟨hn, hs⟩ := B.vertical_both hz (.inr hr)
      simp [Single, hl, hr, hn, hs, bit]
      split_ifs <;> omega
  · obtain ⟨hn, hs⟩ := B.vertical_both hz (.inl hl)
    have ht := B.triple z hz
    rw [bit_not hl, bit_of hn, bit_of hs] at ht
    have hr : O (east z) := bit_one.mp (by omega)
    simp [Single, hl, hr, hn, hs, bit]
    split_ifs <;> omega

theorem Board.score_occupied (B : Board O P M w h) (hz : O z) :
    score O P w h z = bit (Single O P z) := by
  simp [score, B.inside z hz, tally, bit, Single, hz]

theorem Board.score_blank (B : Board O P M w h) (hz : ¬ O z) (hi : z ∈ rect w h) :
    score O P w h z = -1 := by
  have hn : ¬ P z := fun hp => hz (B.sub z hp)
  simp [score, hi, tally, hn, hz]

theorem Board.score_zero (B : Board O P M w h) (hz : P z) :
    score O P w h z = 0 := by
  simp [score, B.pin z hz, tally, hz]

theorem Board.missing_opposite (B : Board O P M w h) (hz : P z)
    (ht : t = 1 ∨ t = -1) (hm : ¬ O (z.1,z.2+t)) : O (z.1,z.2-t) := by
  have hv := B.triple z hz
  have h1 := bit_range (O (west z))
  have h2 := bit_range (O (east z))
  rcases ht with rfl | rfl
  · have hh : ¬ O (north z) := hm
    rw [bit_not hh] at hv
    have hx := bit_range (O (south z))
    exact bit_one.mp (show bit (O (south z)) = 1 by omega)
  · have hh : ¬ O (south z) := by simpa [south, sub_eq_add_neg] using hm
    rw [bit_not hh] at hv
    have hx := bit_range (O (north z))
    have he : O (north z) := bit_one.mp (by omega)
    simpa [north] using he

theorem Board.inward_endpoint (B : Board O P M w h) (hz : P z)
    (ht : t = 1 ∨ t = -1) (hout : (z.1,z.2+t) ∉ rect w h) : P (z.1,z.2-t) := by
  have hn : ¬ O (z.1,z.2+t) := fun h => hout (B.inside _ h)
  have hu := B.missing_opposite hz ht hn
  obtain ⟨hp, hs, _⟩ := B.mate z hz
  rcases hs with hh | hv
  · have hnot : ¬ O ((M z).1,(M z).2+t) := by
      intro h'
      have hi := B.inside _ h'
      have hz' := B.pin _ hz
      have hy := hh.1
      simp only [mem_rect] at hi hz' hout
      omega
    have hu' := B.missing_opposite hp ht hnot
    apply B.two hu (B.sub _ hz) hu'
    · exact .inr ⟨rfl, by dsimp; omega⟩
    · exact .inl ⟨by dsimp; rw [hh.1], hh.2⟩
    · intro he
      have hx := congrArg Prod.fst he
      have hxy := hh.2
      dsimp at hx
      omega
  · have ne : M z ≠ (z.1,z.2+t) := fun he => hn (he ▸ B.sub _ hp)
    have he : M z = (z.1,z.2-t) := by
      simp only [ne_eq, Prod.ext_iff, Ver] at ne hv ⊢
      omega
    exact he ▸ hp

theorem Board.vertical_cost (B : Board O P M w h) (hz : P z)
    (ht : t = 1 ∨ t = -1) (hn : ¬ O (z.1,z.2+t)) (ho : O (z.1,z.2-t)) :
    score O P w h (z.1,z.2+t) + score O P w h (z.1,z.2-t) ≤ 0 := by
  by_cases hi : (z.1,z.2+t) ∈ rect w h
  · rw [B.score_blank hn hi, B.score_occupied ho]
    have hb := bit_range (Single O P (z.1,z.2-t))
    omega
  · have he : score O P w h (z.1,z.2+t) = 0 := ite_eq_right hi
    rw [he, B.score_zero (B.inward_endpoint hz ht hi)]
    omega

theorem Board.budget_nonneg (B : Board O P M w h) (hz : P z) :
    0 ≤ budget O P w h z := by
  have hl : (z.1 + -1, z.2) = west z := by simp [west, sub_eq_add_neg]
  have hr : (z.1 + 1, z.2) = east z := rfl
  unfold budget sideLoad
  rw [hl, hr]
  by_cases hv : ¬ O (west z) ∨ ¬ O (east z)
  · obtain ⟨hn, hs⟩ := B.vertical_both hz hv
    rw [B.score_occupied hn, B.score_occupied hs]
    have h1 := bit_range (Single O P (north z))
    have h2 := bit_range (Single O P (south z))
    split_ifs <;> first | omega | tauto
  · have hw : O (west z) := not_not.mp (fun h => hv (.inl h))
    have he : O (east z) := not_not.mp (fun h => hv (.inr h))
    rw [ite_eq_left hw, ite_eq_left he]
    have hsum := B.triple z hz
    rw [bit_of hw, bit_of he] at hsum
    by_cases hn : O (north z)
    · rw [bit_of hn] at hsum
      have hs : ¬ O (south z) := bit_zero.mp (by omega)
      have hh := B.vertical_cost hz (t := -1) (.inr rfl)
        (by simpa [south, sub_eq_add_neg] using hs) (by simpa [north] using hn)
      simp only [north, south, sub_eq_add_neg, neg_neg] at hh ⊢
      omega
    · rw [bit_not hn] at hsum
      have hs : O (south z) := bit_one.mp (by omega)
      have hh := B.vertical_cost hz (t := 1) (.inl rfl) hn hs
      unfold north south
      omega

theorem Board.budget_unit (B : Board O P M w h) (hz : P z)
    (hy : 0 < z.2) (hy' : z.2 + 1 < h) (hl : O (west z)) (hr : O (east z))
    (hvert : P (north z) ∨ P (south z)) : 1 ≤ budget O P w h z := by
  have hw : (z.1 + -1, z.2) = west z := by simp [west, sub_eq_add_neg]
  have he : (z.1 + 1, z.2) = east z := rfl
  unfold budget sideLoad
  rw [hw, he, ite_eq_left hl, ite_eq_left hr]
  have hsum := B.triple z hz
  rw [bit_of hl, bit_of hr] at hsum
  have hin := mem_rect.mp (B.pin _ hz)
  rcases hvert with hn | hs
  · rw [bit_of (B.sub _ hn)] at hsum
    have hs : ¬ O (south z) := bit_zero.mp (by omega)
    have hi : south z ∈ rect w h := by rw [mem_rect]; dsimp [south]; omega
    rw [B.score_blank hs hi, B.score_zero hn]
    omega
  · rw [bit_of (B.sub _ hs)] at hsum
    have hn : ¬ O (north z) := bit_zero.mp (by omega)
    have hi : north z ∈ rect w h := by rw [mem_rect]; dsimp [north]; omega
    rw [B.score_blank hn hi, B.score_zero hs]
    omega

end Sahbi.Crossing
