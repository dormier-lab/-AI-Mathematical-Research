module

public import Sahbi.Board
public import Sahbi.ReverseFlux

@[expose] public section

/- Cancel vertical edges on no full square. Both directed contributions are
   present, even when the matched endpoint lies on the rectangle boundary. -/
namespace Sahbi.Crossing

open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h : Int} {z u : Point}

noncomputable def vacancy (O : Point → Prop) (z : Point) : Int :=
  bit (O (east z)) - bit (O (west z))

def Bare (O P : Point → Prop) (z u : Point) : Prop :=
  P z ∧ P u ∧ ¬(O (west z) ∧ O (west u)) ∧ ¬(O (east z) ∧ O (east u))

noncomputable def gapFlow (O P : Point → Prop) (M : Point → Point) (z u : Point) : Int :=
  if Bare O P z u then (if M z = u then vacancy O z else -(vacancy O z)) else 0

noncomputable def signedPart (O P : Point → Prop) (M : Point → Point) (z u : Point) : Int :=
  (if P u then 0 else vacancy O z) - gapFlow O P M z u

noncomputable def cornerValue (O P : Point → Prop) (M : Point → Point) (z : Point) : Int :=
  signedPart O P M z (north z) + signedPart O P M z (south z)

noncomputable def signedTotal (O P : Point → Prop) (z : Point) : Int :=
  vacancy O z * (2 - (bit (P (north z)) + bit (P (south z))))

theorem Bare.symm (h : Bare O P z u) : Bare O P u z :=
  ⟨h.2.1, h.1, fun p => h.2.2.1 p.symm, fun p => h.2.2.2 p.symm⟩

theorem Board.bare_signs (B : Board O P M w h) (he : Bare O P z u) :
    vacancy O z + vacancy O u = 0 := by
  have ht := B.triple z he.1
  have ht' := B.triple u he.2.1
  have hw : bit (O (west z)) + bit (O (west u)) ≤ 1 := by
    by_cases hwz : O (west z)
    · rw [bit_of hwz, bit_not (fun h => he.2.2.1 ⟨hwz, h⟩)]
      omega
    · rw [bit_not hwz]
      exact (zero_add _).le.trans (bit_range _).2
  have he' : bit (O (east z)) + bit (O (east u)) ≤ 1 := by
    by_cases hez : O (east z)
    · rw [bit_of hez, bit_not (fun h => he.2.2.2 ⟨hez, h⟩)]
      omega
    · rw [bit_not hez]
      exact (zero_add _).le.trans (bit_range _).2
  have h1 := bit_range (O (north z))
  have h2 := bit_range (O (north u))
  have h3 := bit_range (O (south z))
  have h4 := bit_range (O (south u))
  unfold vacancy
  omega

theorem Board.flow_cancel (B : Board O P M w h) (z u : Point) :
    gapFlow O P M z u + gapFlow O P M u z = 0 := by
  by_cases hb : Bare O P z u
  · have hh := B.bare_signs hb
    have hm : M z = u ↔ M u = z := by
      constructor
      · intro e
        have h := (B.mate z hb.1).2.2
        rwa [e] at h
      · intro e
        have h := (B.mate u hb.2.1).2.2
        rwa [e] at h
    simp only [gapFlow, ite_eq_left hb, ite_eq_left hb.symm, hm]
    split <;> omega
  · have hb' : ¬ Bare O P u z := fun e => hb e.symm
    simp only [gapFlow, ite_eq_right hb, ite_eq_right hb', Int.add_zero]

theorem Board.flow_zero (B : Board O P M w h)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) :
    ∑ z ∈ mass K w h, (gapFlow O P M z (south z) + gapFlow O P M z (north z)) = 0 := by
  let f := gapFlow O P M
  have hf (a) (ha : a ∈ mass K w h) (b) (hstep : Ver a b) (hb : b ∉ mass K w h) :
      f a b = 0 ∧ f b a = 0 := by
    have hnot : ¬ P b := fun hp =>
      hb (mem_mass.mpr ⟨B.pin b hp, kn a (mem_mass.mp ha).2 b hp (.inr hstep)⟩)
    have h1 : ¬ Bare O P a b := fun h => hnot h.2.1
    have h2 : ¬ Bare O P b a := fun h => hnot h.1
    simp only [f, gapFlow, ite_eq_right h1, ite_eq_right h2, and_self]
  have hr := reverse_vertical (mass K w h) f hf
  have hz : (∑ z ∈ mass K w h, (f z (south z) + f z (north z))) +
      (∑ z ∈ mass K w h, (f (south z) z + f (north z) z)) = 0 := by
    rw [← sum_add_distrib]
    apply sum_eq_zero
    intro z _
    have h1 : f z (south z) + f (south z) z = 0 := B.flow_cancel z (south z)
    have h2 : f z (north z) + f (north z) z = 0 := B.flow_cancel z (north z)
    omega
  change (∑ z ∈ mass K w h, (f z (south z) + f z (north z))) = 0
  omega

theorem signed_point (O P : Point → Prop) (M : Point → Point) (z : Point) :
    signedTotal O P z = cornerValue O P M z +
      (gapFlow O P M z (south z) + gapFlow O P M z (north z)) := by
  unfold signedTotal cornerValue signedPart
  by_cases hn : P (north z) <;> by_cases hs : P (south z) <;>
    simp [bit, hn, hs] <;> omega

theorem Board.signed_identity (B : Board O P M w h)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) :
    (∑ z ∈ mass K w h, signedTotal O P z) = ∑ z ∈ mass K w h, cornerValue O P M z := by
  have he : (∑ z ∈ mass K w h, signedTotal O P z) =
      ∑ z ∈ mass K w h, (cornerValue O P M z +
        (gapFlow O P M z (south z) + gapFlow O P M z (north z))) :=
    sum_congr rfl (fun z _ => signed_point O P M z)
  rw [he, sum_add_distrib, B.flow_zero kn, Int.add_zero]

end Sahbi.Crossing
