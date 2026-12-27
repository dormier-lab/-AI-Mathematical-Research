module

public import Sahbi.Cancellation
public import Sahbi.CornerRequest

@[expose] public section

/- An explicit coefficient calculation for the signed corner identity.
   The two vertical directions are tested separately, with either horizontal
   orientation. No path decomposition or ordering of ladders is used. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h d t : Int} {z : Point}

private def acrossStep (z : Point) (d : Int) : Point := (z.1+d,z.2)
private def upStep (z : Point) (t : Int) : Point := (z.1,z.2+t)

private theorem side_step (z : Point) (hd : d = 1 ∨ d = -1) :
    Step z (acrossStep z d) := .inl ⟨rfl, by dsimp [acrossStep]; omega⟩

private theorem up_step (z : Point) (ht : t = 1 ∨ t = -1) :
    Step z (upStep z t) := .inr ⟨rfl, by dsimp [upStep]; omega⟩

private theorem side_ne (z : Point) (hd : d = 1 ∨ d = -1) :
    z ≠ upStep (acrossStep z d) t := by
  intro he
  have hh := congrArg Prod.fst he
  dsimp [upStep, acrossStep] at hh
  omega

private theorem vert_pair (z : Point) (ht : t = 1 ∨ t = -1) :
    (upStep z t = north z ∧ upStep z (-t) = south z) ∨
    (upStep z t = south z ∧ upStep z (-t) = north z) := by
  rcases ht with rfl | rfl <;> simp [upStep, north, south, sub_eq_add_neg]

private theorem Board.side_data (B : Board O P M w h) (hz : P z)
    (hd : d = 1 ∨ d = -1) (hv : ¬ O (z.1-d,z.2)) :
    vacancy O z = d ∧ O (acrossStep z d) ∧ O (north z) ∧ O (south z) := by
  have ht := B.triple z hz
  have h1 := bit_range (O (west z))
  have h2 := bit_range (O (east z))
  have h3 := bit_range (O (north z))
  have h4 := bit_range (O (south z))
  rcases hd with rfl | rfl
  · have hl : ¬ O (west z) := hv
    have hh := bit_not hl
    have hr : bit (O (east z)) = 1 := by omega
    exact ⟨by unfold vacancy; omega, bit_one.mp hr,
      bit_one.mp (by omega), bit_one.mp (by omega)⟩
  · have hr : ¬ O (east z) := by simpa [east] using hv
    have hh := bit_not hr
    have hl : bit (O (west z)) = 1 := by omega
    refine ⟨by unfold vacancy; omega, ?_, bit_one.mp (by omega), bit_one.mp (by omega)⟩
    simpa [acrossStep, west, sub_eq_add_neg] using bit_one.mp hl

private theorem Board.filled_side (B : Board O P M w h) (hz : P z)
    (hd : d = 1 ∨ d = -1) (hv : ¬ O (z.1-d,z.2))
    (ht : t = 1 ∨ t = -1) (hg : O (upStep (acrossStep z d) t)) :
    P (acrossStep z d) ∧ P (upStep z t) ∧ P (upStep (acrossStep z d) t) ∧
    signedPart O P M z (upStep z t) = 0 := by
  obtain ⟨_, ho, hn, hs⟩ := B.side_data hz hd hv
  have hu : O (upStep z t) := by
    rcases vert_pair z ht with h | h <;> rw [h.1] <;> assumption
  have hx := B.sub z hz
  have h1 := B.two ho hx hg (side_step z hd).symm (up_step _ ht) (side_ne z hd)
  have h2 := B.two hu hx hg (up_step z ht).symm (side_step _ hd) (side_ne z hd)
  have hneq : upStep z t ≠ acrossStep z d := by
    intro he
    have hh := congrArg Prod.fst he
    dsimp [upStep, acrossStep] at hh
    omega
  have h3 := B.two hg hu ho (side_step (upStep z t) hd).symm (up_step (acrossStep z d) ht).symm hneq
  have hnot : ¬ Bare O P z (upStep z t) := by
    intro hb
    rcases hd with rfl | rfl
    · exact hb.2.2.2 ⟨ho, hg⟩
    · apply hb.2.2.1
      simpa only [west, upStep, acrossStep, sub_eq_add_neg] using And.intro ho hg
  exact ⟨h1, h2, h3, by simp only [signedPart, h2, ↓reduceIte, gapFlow, hnot, Int.sub_zero]⟩

private theorem Board.empty_side (B : Board O P M w h) (hz : P z)
    (hd : d = 1 ∨ d = -1) (hv : ¬ O (z.1-d,z.2))
    (t : Int) (hg : ¬ O (upStep (acrossStep z d) t)) :
    signedPart O P M z (upStep z t) =
       if M z = upStep z t then -d else d := by
  have he := (B.side_data hz hd hv).1
  by_cases hu : P (upStep z t)
  · have hb : Bare O P z (upStep z t) := by
      refine ⟨hz, hu, ?_, ?_⟩
      · intro hh
        rcases hd with rfl | rfl
        · exact hv hh.1
        · exact hg (by simpa [upStep, acrossStep, west, sub_eq_add_neg] using hh.2)
      · intro hh
        rcases hd with rfl | rfl
        · exact hg hh.2
        · exact hv (by simpa [east] using hh.1)
    simp only [signedPart, gapFlow, hu, hb, he, ↓reduceIte]
    split <;> omega
  · have hnot : ¬ Bare O P z (upStep z t) := fun h => hu h.2.1
    have hne : M z ≠ upStep z t := fun h => hu (h ▸ (B.mate z hz).1)
    simp only [signedPart, gapFlow, hu, hnot, he, hne, ↓reduceIte, Int.sub_zero]

private theorem Board.side_mate (B : Board O P M w h) (hz : P z)
    (hd : d = 1 ∨ d = -1) (hv : ¬ O (z.1-d,z.2)) (ht : t = 1 ∨ t = -1) :
    M z = acrossStep z d ∨ M z = upStep z t ∨ M z = upStep z (-t) := by
  obtain ⟨hp, hs, _⟩ := B.mate z hz
  have hne : M z ≠ (z.1-d,z.2) := fun e => hv (e ▸ B.sub _ hp)
  simp only [ne_eq, acrossStep, upStep, Prod.ext_iff, Step, Hor, Ver] at hne hs ⊢
  omega

private theorem Board.corner_request (B : Board O P M w h) (hz : P z)
    (hd : d = 1 ∨ d = -1) (hv : ¬ O (z.1-d,z.2))
    (ht : t = 1 ∨ t = -1) (hg : O (upStep (acrossStep z d) t))
    (hbad : ¬ O (upStep (acrossStep z d) (-t))) :
    CornerRequest O P M (cornerValue O P M z) z (acrossStep z d) := by
  obtain ⟨hv', hu, hdiag, h0⟩ := B.filled_side hz hd hv ht hg
  have h1 := B.empty_side hz hd hv (-t) hbad
  have he : cornerValue O P M z = if M z = upStep z (-t) then -d else d := by
    unfold cornerValue
    rw [← h1]
    rcases vert_pair z ht with ⟨e, e'⟩ | ⟨e, e'⟩ <;> rw [e] at h0 <;> rw [e'] <;> omega
  refine ⟨hz, hv', d, hd, rfl, hv, t, ht, hu, hdiag, ?_, ?_⟩
  · simpa only [upStep, sub_eq_add_neg] using hbad
  · rw [he]
    split
    · next h => exact Or.inr ⟨rfl, by simpa only [upStep, sub_eq_add_neg] using h⟩
    · next h =>
        exact Or.inl ⟨rfl, (B.side_mate hz hd hv ht).imp_right (fun g => g.resolve_right h)⟩

private theorem Board.side_value (B : Board O P M w h) (hz : P z)
    (hd : d = 1 ∨ d = -1) (hv : ¬ O (z.1-d,z.2)) :
    cornerValue O P M z = 0 ∨ ∃ v, CornerRequest O P M (cornerValue O P M z) z v := by
  let v := acrossStep z d
  by_cases hn : O (upStep v 1)
  · by_cases hs : O (upStep v (-1))
    · have h1 := (B.filled_side hz hd hv (t := 1) (.inl rfl) hn).2.2.2
      have h2 := (B.filled_side hz hd hv (t := -1) (.inr rfl) hs).2.2.2
      left
      simpa only [cornerValue, north, south, sub_eq_add_neg, upStep] using
        (show signedPart O P M z (upStep z 1) + signedPart O P M z (upStep z (-1)) = 0 by omega)
    · exact Or.inr ⟨v, B.corner_request hz hd hv (t := 1) (.inl rfl) hn hs⟩
  · by_cases hs : O (upStep v (-1))
    · exact Or.inr ⟨v, B.corner_request hz hd hv (t := -1) (.inr rfl) hs (by simpa using hn)⟩
    · left
      have h1 := B.empty_side hz hd hv 1 hn
      have h2 := B.empty_side hz hd hv (-1) hs
      have hv' : M z ≠ v := by
        intro he
        have hp : P v := he ▸ (B.mate z hz).1
        have ht := B.triple v hp
        have h1' : ¬ O (north v) := hn
        have h2' : ¬ O (south v) := by simpa only [upStep, south, sub_eq_add_neg] using hs
        rw [bit_not h1', bit_not h2'] at ht
        have hl := bit_range (O (west v))
        have hr := bit_range (O (east v))
        omega
      have he := (B.side_mate hz hd hv (t := 1) (.inl rfl)).resolve_left hv'
      have hdiff : upStep z 1 ≠ upStep z (-1) := by
        intro e
        have hh := congrArg Prod.snd e
        dsimp [upStep] at hh
        omega
      have hh : signedPart O P M z (upStep z 1) + signedPart O P M z (upStep z (-1)) = 0 := by
        rw [h1, h2]
        rcases he with he | he
        · rw [he, ite_eq_left rfl, ite_eq_right hdiff]
          omega
        · rw [he, ite_eq_right (Ne.symm hdiff), ite_eq_left rfl]
          omega
      simpa only [cornerValue, north, south, sub_eq_add_neg, upStep] using hh

theorem Board.corner_or_zero (B : Board O P M w h) (hz : P z) :
    cornerValue O P M z = 0 ∨ ∃ v, CornerRequest O P M (cornerValue O P M z) z v := by
  by_cases hl : O (west z)
  · by_cases hr : O (east z)
    · have he : vacancy O z = 0 := by simp [vacancy, bit_of hr, bit_of hl]
      have h0 (u) : signedPart O P M z u = 0 := by
        simp [signedPart, gapFlow, he]
      exact Or.inl (by simp [cornerValue, h0])
    · exact B.side_value hz (d := -1) (.inr rfl) (by simpa [east] using hr)
  · exact B.side_value hz (d := 1) (.inl rfl) hl

theorem Board.corner_bounds (B : Board O P M w h) (hz : P z) :
    cornerValue O P M z ≤ bit (∃ v, CornerRequest O P M 1 z v) ∧
    -cornerValue O P M z ≤ bit (∃ v, CornerRequest O P M (-1) z v) := by
  rcases B.corner_or_zero hz with he | ⟨v, hv⟩
  · rw [he, neg_zero]
    exact ⟨(bit_range _).1, (bit_range _).1⟩
  · have hsign : cornerValue O P M z = 1 ∨ cornerValue O P M z = -1 := by
      obtain ⟨_, _, d, hd, _, _, t, _, _, _, _, hs⟩ := hv
      rcases hs with h | h <;> omega
    rcases hsign with he | he
    · have hbit := bit_of (show ∃ v, CornerRequest O P M 1 z v from ⟨v, he ▸ hv⟩)
      have hr := (bit_range (∃ v, CornerRequest O P M (-1) z v)).1
      omega
    · have hbit := bit_of (show ∃ v, CornerRequest O P M (-1) z v from ⟨v, he ▸ hv⟩)
      have hr := (bit_range (∃ v, CornerRequest O P M 1 z v)).1
      omega

end Sahbi.Crossing
