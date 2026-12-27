module

public import Sahbi.LocalPatch

@[expose] public section

/- A boundary run cannot be short. All coordinates in the patch are
   relative: row 0 is the boundary, row 1 is the adjacent interior row. -/
namespace Sahbi.Crossing
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}
  {f : Int → Int → Point} {a b u v : Point}

theorem Board.mate_P (B : Board O P M w h) (ha : P a) (e : M a = b) : P b := by
  rw [← e]
  exact (B.mate a ha).1

theorem Board.mate_off (B : Board O P M w h) (ha : P a) (hn : ¬O b) : M a ≠ b :=
  fun e => hn (B.sub b (B.mate_P ha e))

theorem Board.mate_excl (B : Board O P M w h)
    (ha : P a) (hb : P b) (e : M a = u) (hne : a ≠ b) : M b ≠ u :=
  fun g => hne ((B.mate_rev ha e).symm.trans (B.mate_rev hb g))

theorem Board.flip_excl (B : Board O P M w h)
    (ha : P a) (hb : P b) (hab : Step a b)
    (e : M a = u) (huv : Step u v) (hne : u ≠ b) : M b ≠ v := by
  intro g
  exact hne (e.symm.trans (B.mate_adjacent ha hb hab (by rw [e,g]; exact huv)))

namespace Patch
variable (R : Patch O P f) (B : Board O P M w h)
  (out : ∀ i, ¬O (f i (-1)))
include R B out

private theorem top_options {i : Int} (hp : P (f i 0)) :
    M (f i 0) = f (i-1) 0 ∨ M (f i 0) = f (i+1) 0 ∨ M (f i 0) = f i 1 := by
  rcases R.mate_cases B hp with e | e | e | e
  · exact .inl e
  · exact .inr (.inl e)
  · exact (B.mate_off hp (out i) e).elim
  · exact .inr (.inr e)

private theorem inner_pair {i : Int} (hp : P (f i 0)) (hr : P (f (i+1) 0)) :
    P (f i 1) ∧ P (f (i+1) 1) := by
  have ha := (R.under hp (out i)).2.2
  have hb := (R.under hr (out (i+1))).2.2
  exact ⟨B.two ha (B.sub _ hp) hb (R.ver i 0).symm (R.hor i 1) (R.ne (by omega)),
    B.two hb (B.sub _ hr) ha (R.ver (i+1) 0).symm (R.hor i 1).symm (R.ne (by omega))⟩

private theorem first_pair (hp : P (f 0 0)) (hn : ¬P (f (-1) 0)) :
    P (f 1 0) ∧ ¬O (f (-1) 1) := by
  obtain ⟨hl, hr, _⟩ := R.under hp (out 0)
  have hlo : ¬O (f (-1) 1) := by
    intro ho
    exact hn (B.two hl (B.sub _ hp) ho (R.hor (-1) 0) (R.ver (-1) 0) (R.ne (by decide)))
  refine ⟨?_, hlo⟩
  by_contra hn'
  have hro : ¬O (f 1 1) := by
    intro ho
    exact hn' (B.two hr (B.sub _ hp) ho (R.hor 0 0).symm (R.ver 1 0) (R.ne (by decide)))
  rcases R.top_options B out hp with e | e | e
  · exact hn (B.mate_P hp e)
  · exact hn' (B.mate_P hp e)
  · exact R.no_pair (B.mate_P hp e) hlo hro

private theorem extend_two (ha : P (f 0 0)) (hb : P (f 1 0))
    (hl : ¬P (f (-1) 0)) (hl' : ¬O (f (-1) 1)) : P (f 2 0) := by
  by_contra hr
  obtain ⟨hA,hB⟩ := R.inner_pair B out ha hb
  have hr' : ¬O (f 2 1) := by
    intro ho
    exact hr (B.two (R.under hb (out 1)).2.1 (B.sub _ hb) ho
      (R.hor 1 0).symm (R.ver 2 0) (R.ne (by decide)))
  have ab : M (f 0 0) = f 1 0 := by
    rcases R.top_options B out ha with e | e | e
    · exact (hl (B.mate_P ha e)).elim
    · exact e
    · rcases R.top_options B out hb with g | g | g
      · exact (R.ne (i:=0) (j:=1) (k:=1) (l:=0) (by decide)
          (e.symm.trans (B.mate_rev hb g))).elim
      · exact (hr (B.mate_P hb g)).elim
      · exact (B.flip_excl ha hb (R.hor 0 0) e (R.hor 0 1) (R.ne (by decide)) g).elim
  have ba := B.mate_rev ha ab
  have A : M (f 0 1) = f 0 2 := by
    rcases R.mate_cases B hA with e | e | e | e
    · exact (B.mate_off hA hl' e).elim
    · exact (B.flip_excl ha hA (R.ver 0 0) ab (R.ver 1 0) (R.ne (by decide)) e).elim
    · exact (B.mate_excl hb hA ba (R.ne (by decide)) e).elim
    · exact e
  have C : M (f 1 1) = f 1 2 := by
    rcases R.mate_cases B hB with e | e | e | e
    · exact (B.flip_excl hb hB (R.ver 1 0) ba (R.ver 0 0) (R.ne (by decide)) e).elim
    · exact (B.mate_off hB hr' e).elim
    · exact (B.mate_excl ha hB ab (R.ne (by decide)) e).elim
    · exact e
  exact B.flip_excl hA hB (R.hor 0 1) A (R.hor 0 2) (R.ne (by decide)) C

private theorem extend_three (ha : P (f 0 0)) (hb : P (f 1 0)) (hc : P (f 2 0))
    (hl : ¬P (f (-1) 0)) : P (f 3 0) := by
  by_contra hr
  obtain ⟨hA,hB⟩ := R.inner_pair B out ha hb
  have hC : P (f 2 1) := (R.inner_pair B out hb hc).2
  have hbot : ¬O (f 1 2) := R.no_four hB (B.sub _ hA) (B.sub _ hC) (B.sub _ hb)
  have a_into (hn : M (f 1 0) ≠ f 0 0) : M (f 0 0) = f 0 1 := by
    rcases R.top_options B out ha with e | e | e
    · exact (hl (B.mate_P ha e)).elim
    · exact (hn (B.mate_rev ha e)).elim
    · exact e
  have c_into (hn : M (f 1 0) ≠ f 2 0) : M (f 2 0) = f 2 1 := by
    rcases R.top_options B out hc with e | e | e
    · exact (hn (B.mate_rev hc e)).elim
    · exact (hr (B.mate_P hc e)).elim
    · exact e
  rcases R.top_options B out hb with e | e | e
  · have cC := c_into (fun g => R.ne (by decide) (e.symm.trans g))
    rcases R.mate_cases B hB with g | g | g | g
    · exact B.flip_excl hb hB (R.ver 1 0) e (R.ver 0 0) (R.ne (by decide)) g
    · exact B.mate_excl hc hB cC (R.ne (by decide)) g
    · exact B.mate_excl ha hB (B.mate_rev hb e) (R.ne (by decide)) g
    · exact B.mate_off hB hbot g
  · have aA := a_into (fun g => R.ne (by decide) (e.symm.trans g))
    rcases R.mate_cases B hB with g | g | g | g
    · exact B.mate_excl ha hB aA (R.ne (by decide)) g
    · exact B.flip_excl hb hB (R.ver 1 0) e (R.ver 2 0) (R.ne (by decide)) g
    · exact B.mate_excl hc hB (B.mate_rev hb e) (R.ne (by decide)) g
    · exact B.mate_off hB hbot g
  · have aA := a_into (fun g => R.ne (by decide) (e.symm.trans g))
    exact B.flip_excl ha hb (R.hor 0 0) aA (R.hor 0 1) (R.ne (by decide)) e

theorem boundary_extend (hp : P (f 0 0)) (hn : ¬P (f (-1) 0)) :
    P (f 1 0) ∧ P (f 2 0) ∧ P (f 3 0) := by
  obtain ⟨h₁, hl⟩ := R.first_pair B out hp hn
  have h₂ := R.extend_two B out hp h₁ hn hl
  exact ⟨h₁, h₂, R.extend_three B out hp h₁ h₂ hn⟩

end Patch

private theorem Board.boundary_step (B : Board O P M w h) (z : Point)
    (hz : P z) (hb : z.2=0 ∨ z.2=h-1) (d : Int) (hd : d=1 ∨ d= -1)
    (hn : ¬P (z.1-d,z.2)) :
    P (z.1+d,z.2) ∧ P (z.1+d*2,z.2) ∧ P (z.1+d*3,z.2) := by
  obtain ⟨t, ht, he⟩ : ∃ t : Int, (t=1 ∨ t= -1) ∧ (z.2-t < 0 ∨ h ≤ z.2-t) := by
    rcases hb with hb | hb
    · exact ⟨1, Or.inl rfl, Or.inl (by omega)⟩
    · exact ⟨-1, Or.inr rfl, Or.inr (by omega)⟩
  have R := B.patch z hd ht
  have ho : ∀ i, ¬O (window z d t i (-1)) := by
    intro i hi
    have hc := (mem_rect.mp (B.inside _ hi)).2
    simp only [window, mul_neg_one] at hc
    omega
  have ha : P (window z d t 0 0) := by simpa [window] using hz
  have hg : ¬P (window z d t (-1) 0) := by simpa [window, sub_eq_add_neg] using hn
  simpa [window] using R.boundary_extend B ho ha hg

theorem Board.boundary_long (B : Board O P M w h) (z : Point)
    (hz : P z) (hb : z.2=0 ∨ z.2=h-1) (hn : ¬P (west z)) :
    P (east z) ∧ P (east (east z)) ∧ P (east (east (east z))) := by
  have e₂ : east (east z) = (z.1+1*2,z.2) := by apply Prod.ext <;> dsimp [east]; omega
  have e₃ : east (east (east z)) = (z.1+1*3,z.2) := by apply Prod.ext <;> dsimp [east]; omega
  rw [e₃, e₂]
  exact B.boundary_step z hz hb 1 (Or.inl rfl) hn

theorem Board.boundary_long_rev (B : Board O P M w h) (z : Point)
    (hz : P z) (hb : z.2=0 ∨ z.2=h-1) (hn : ¬P (east z)) :
    P (west z) ∧ P (west (west z)) ∧ P (west (west (west z))) := by
  have e₁ : west z = (z.1+ -1,z.2) := by apply Prod.ext <;> dsimp [west]; omega
  have e₂ : west (west z) = (z.1+ -1*2,z.2) := by apply Prod.ext <;> dsimp [west]; omega
  have e₃ : west (west (west z)) = (z.1+ -1*3,z.2) := by apply Prod.ext <;> dsimp [west]; omega
  have ee : east z = (z.1- -1,z.2) := by apply Prod.ext <;> dsimp [east]; omega
  rw [e₃, e₂, e₁]
  rw [ee] at hn
  exact B.boundary_step z hz hb (-1) (Or.inr rfl) hn

end Sahbi.Crossing
