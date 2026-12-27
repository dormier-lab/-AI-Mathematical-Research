module

public import Sahbi.CornerRequest
public import Sahbi.Budget

@[expose] public section

/- A fixed sign requests units from the adjacent inside site on the same row.
   The only double request is resolved using the middle of the other row of
   a 2 by 3 patch. -/
namespace Sahbi.Crossing
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}
  {f : Int → Int → Point} {v a : Point} {s d t : Int}

def UnitSite (O P : Point → Prop) (h : Int) (v : Point) : Prop :=
  0 < v.2 ∧ v.2 + 1 < h ∧ O (west v) ∧ O (east v) ∧ (P (north v) ∨ P (south v))

def DoubleAt (O P : Point → Prop) (M : Point → Point) (s : Int) (v : Point) : Prop :=
  CornerRequest O P M s (west v) v ∧ CornerRequest O P M s (east v) v

def QuietAt (O P : Point → Prop) (M : Point → Point) (s : Int) (v : Point) : Prop :=
  ¬ CornerRequest O P M s (west v) v ∧ ¬ CornerRequest O P M s (east v) v

theorem Board.request_unit (B : Board O P M w h) (hr : CornerRequest O P M s a v) :
    UnitSite O P h v := by
  obtain ⟨ha,hv,d,hd,he,hvac,t,ht,_,hp,hn,_⟩ := hr
  have hh : ¬O (west a) ∨ ¬O (east a) := by
    rcases hd with rfl | rfl
    · exact Or.inl hvac
    · exact Or.inr (by simpa [east] using hvac)
  obtain ⟨h₁,h₂⟩ := B.vertical_both ha hh
  have hy₁ := (mem_rect.mp (B.inside _ h₁)).2
  have hy₂ := (mem_rect.mp (B.inside _ h₂)).2
  have hy := congrArg Prod.snd he
  simp only [north, south] at hy₁ hy₂ hy
  have hc := B.triple v hv
  have hl := bit_range (O (west v))
  have hr := bit_range (O (east v))
  refine ⟨by omega, by omega, ?_⟩
  rcases ht with rfl | rfl
  · have hn' : ¬O (south v) := hn
    have hp' : P (north v) := hp
    rw [bit_not hn', bit_of (B.sub _ hp')] at hc
    exact ⟨bit_one.mp (by omega), bit_one.mp (by omega), Or.inl hp'⟩
  · have hn' : ¬O (north v) := by simpa [north] using hn
    have hp' : P (south v) := by simpa [south, sub_eq_add_neg] using hp
    rw [bit_not hn', bit_of (B.sub _ hp')] at hc
    exact ⟨bit_one.mp (by omega), bit_one.mp (by omega), Or.inr hp'⟩

end Sahbi.Crossing
