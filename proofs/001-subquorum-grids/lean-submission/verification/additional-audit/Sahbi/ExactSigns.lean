import Sahbi.RequestPayment

/- Optional audit of equation (5) with an explicit full-square filter.
   The main quota proof does not depend on these restatements. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h d t : Int} {z : Point}

/-- c is the signed diagonal displacement to the opposite vertex. -/
def unitFace (P : Point → Prop) (z c : Point) : Prop :=
  (c.1 = 1 ∨ c.1 = -1) ∧ (c.2 = 1 ∨ c.2 = -1) ∧
  P z ∧ P (z.1+c.1,z.2) ∧ P (z.1,z.2+c.2) ∧ P (z.1+c.1,z.2+c.2)

def loneFace (P : Point → Prop) (z : Point) : Prop :=
  ∃! c, unitFace P z c

def faceEdge (P : Point → Prop) (M : Point → Point) (z : Point) : Prop :=
  ∃ c, unitFace P z c ∧ (M z = (z.1+c.1,z.2) ∨ M z = (z.1,z.2+c.2))

private theorem Board.fill_face (B : Board O P M w h) (hz : P z)
    (hd : d=1 ∨ d= -1) (ht : t=1 ∨ t= -1)
    (hx : O (z.1+d,z.2)) (hy : O (z.1,z.2+t)) (hg : O (z.1+d,z.2+t)) :
    unitFace P z (d,t) := by
  have ha : Step z (z.1+d,z.2) := .inl ⟨rfl, by dsimp; omega⟩
  have hb : Step z (z.1,z.2+t) := .inr ⟨rfl, by dsimp; omega⟩
  have hc : Step (z.1+d,z.2) (z.1+d,z.2+t) := .inr ⟨rfl, by dsimp; omega⟩
  have he : Step (z.1,z.2+t) (z.1+d,z.2+t) := .inl ⟨rfl, by dsimp; omega⟩
  have hne : z ≠ (z.1+d,z.2+t) := by simp only [ne_eq, Prod.ext_iff]; omega
  have hne' : (z.1+d,z.2) ≠ (z.1,z.2+t) := by simp only [ne_eq, Prod.ext_iff]; omega
  exact ⟨hd,ht,hz,B.two hx (B.sub _ hz) hg ha.symm hc hne,
    B.two hy (B.sub _ hz) hg hb.symm he hne, B.two hg hx hy hc.symm he.symm hne'⟩

private theorem Board.request_lone (B : Board O P M w h) {s : Int} {v : Point}
    (r : CornerRequest O P M s z v) : loneFace P z := by
  obtain ⟨hp,hv,d,hd,rfl,hx,t,ht,hq,hg,hy,_⟩ := r
  refine ⟨(d,t), ⟨hd,ht,hp,hv,hq,hg⟩, ?_⟩
  rintro ⟨i,j⟩ ⟨hi,hj,_,ha,_,hb⟩
  dsimp only at hi hj ha hb hy ⊢
  have ei : i = d := by
    by_contra hn
    have e : z.1+i = z.1-d := by omega
    rw [e] at ha
    exact hx (B.sub _ ha)
  subst i
  have ej : j = t := by
    by_contra hn
    have e : z.2+j = z.2-t := by omega
    rw [e] at hb
    exact hy (B.sub _ hb)
  rw [ej]

private theorem face_zero (hf : unitFace P z (d,t)) (sub : ∀ a, P a → O a) :
    signedPart O P M z (z.1,z.2+t) = 0 := by
  obtain ⟨hd,_,_,hp,hq,hg⟩ := hf
  dsimp only at hd hp hq hg
  have hb : ¬ Bare O P z (z.1,z.2+t) := by
    intro he
    rcases hd with rfl | rfl
    · exact he.2.2.2 ⟨sub _ hp, sub _ hg⟩
    · apply he.2.2.1
      simpa only [west, sub_eq_add_neg] using And.intro (sub _ hp) (sub _ hg)
  simp [signedPart, gapFlow, hq, hb]

private theorem Board.far_value (B : Board O P M w h) (hz : P z)
    (hd : d=1 ∨ d= -1) (hx : ¬ O (z.1-d,z.2)) (hy : ¬ O (z.1+d,z.2-t)) :
    signedPart O P M z (z.1,z.2-t) =
      if M z = (z.1,z.2-t) then -vacancy O z else vacancy O z := by
  by_cases hu : P (z.1,z.2-t)
  · have hb : Bare O P z (z.1,z.2-t) := by
      refine ⟨hz,hu,?_,?_⟩
      · intro hh
        rcases hd with rfl | rfl
        · exact hx hh.1
        · exact hy (by simpa [west, sub_eq_add_neg] using hh.2)
      · intro hh
        rcases hd with rfl | rfl
        · exact hy hh.2
        · exact hx (by simpa [east] using hh.1)
    simp only [signedPart, gapFlow, hu, hb, ↓reduceIte]
    split <;> omega
  · have hn : ¬ Bare O P z (z.1,z.2-t) := fun h => hu h.2.1
    have hm : M z ≠ (z.1,z.2-t) := fun h => hu (h ▸ (B.mate z hz).1)
    simp [signedPart, gapFlow, hu, hn, hm]

private theorem Board.single_sign (B : Board O P M w h) (hx : vacancy O z ≠ 0)
    (hf : unitFace P z (d,t)) (hu : ∀ c, unitFace P z c → c = (d,t)) :
    cornerValue O P M z = vacancy O z * (if faceEdge P M z then 1 else -1) := by
  obtain ⟨hd,ht,hz,hv,_,_⟩ := id hf
  dsimp only at hd ht hv
  have ho := B.sub _ hv
  have hno : ¬ O (z.1-d,z.2) := by
    intro he
    apply hx
    rcases hd with rfl | rfl
    · have h1 : O (west z) := he
      have h2 : O (east z) := ho
      simp [vacancy, bit_of h1, bit_of h2]
    · have h1 : O (west z) := by simpa [west, sub_eq_add_neg] using ho
      have h2 : O (east z) := by simpa [east] using he
      simp [vacancy, bit_of h1, bit_of h2]
  have hneg : ¬ O (z.1+d,z.2-t) := by
    intro hg
    have hvac : ¬O (west z) ∨ ¬O (east z) := by
      rcases hd with rfl | rfl
      · exact Or.inl hno
      · exact Or.inr (by simpa [east] using hno)
    obtain ⟨hn,hs⟩ := B.vertical_both hz hvac
    have hv' : O (z.1,z.2+ -t) := by
      rcases ht with rfl | rfl
      · simpa only [south, sub_eq_add_neg] using hs
      · simpa [north] using hn
    have eq := hu (d,-t) (B.fill_face hz hd (by omega) ho hv'
      (by simpa [sub_eq_add_neg] using hg))
    have hh := congrArg Prod.snd eq
    dsimp only at hh
    omega
  have hne : M z ≠ (z.1-d,z.2) := fun e => hno (e ▸ B.sub _ (B.mate z hz).1)
  have he : faceEdge P M z ↔ M z ≠ (z.1,z.2-t) := by
    constructor
    · rintro ⟨c,hc,hm⟩
      rw [hu c hc] at hm
      simp only [ne_eq, Prod.ext_iff] at hm ⊢
      omega
    · intro h
      refine ⟨(d,t), hf, ?_⟩
      have hm := (B.mate z hz).2.1
      simp only [ne_eq, Prod.ext_iff, Step, Hor, Ver] at hne h hm ⊢
      omega
  have h0 := face_zero (M:=M) hf B.sub
  have h1 := B.far_value hz hd hno hneg
  have h2 : cornerValue O P M z =
      signedPart O P M z (z.1,z.2+t) + signedPart O P M z (z.1,z.2-t) := by
    rcases ht with rfl | rfl <;> simp [cornerValue, north, south, sub_eq_add_neg, Int.add_comm]
  rw [h2, h0, h1, he]
  by_cases hm : M z = (z.1,z.2-t) <;> simp [hm]

theorem Board.corner_formula (B : Board O P M w h) (hz : P z) :
    cornerValue O P M z =
      if loneFace P z then vacancy O z * (if faceEdge P M z then 1 else -1) else 0 := by
  by_cases hf : loneFace P z
  · rw [ite_eq_left hf]
    by_cases hx : vacancy O z = 0
    · have hg (u : Point) : signedPart O P M z u = 0 := by
        simp [signedPart, gapFlow, hx]
      simp [cornerValue, hg, hx]
    obtain ⟨⟨d,t⟩,hd,hu⟩ := hf
    exact B.single_sign hx hd hu
  · rw [ite_eq_right hf]
    rcases B.corner_or_zero hz with he|⟨v,hv⟩
    · exact he
    · exact (hf (B.request_lone hv)).elim

/-- Only sites incident to exactly one full square contribute. Their sign is
    reversed precisely when their matching edge lies outside that square. -/
theorem Board.candidate_signs (B : Board O P M w h)
    (kp : ∀ z, K z → P z)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) :
    ((candidates O P K w h (-1)).card : Int) - (candidates O P K w h 1).card =
      ∑ z ∈ (mass K w h).filter (loneFace P),
        vacancy O z * (if faceEdge P M z then 1 else -1) := by
  rw [B.load_identity kp kn, sum_filter]
  exact sum_congr rfl fun z hz => B.corner_formula (kp _ (mem_mass.mp hz).2)

end Sahbi.Crossing
