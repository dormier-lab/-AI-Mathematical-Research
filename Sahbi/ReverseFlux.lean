module

public import Sahbi.SiteCounts

@[expose] public section

/- Reversing the orientation of a finite cut-supported sum. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def around (z : Point) (f : Point → Int) : Int :=
  f (west z) + f (east z) + f (south z) + f (north z)

theorem shift_sum (U : Finset Point) (f : Point → Point → Int)
    (a b : Point → Point)
    (e : ∀ z, b (a z) = z) (e' : ∀ z, a (b z) = z)
    (hf : ∀ z ∈ U, a z ∉ U → f z (a z) = 0)
    (hg : ∀ z ∈ U, b z ∉ U → f (b z) z = 0) :
    (∑ z ∈ U, f z (a z)) = ∑ z ∈ U, f (b z) z := by
  have ha : (∑ z ∈ U, f z (a z)) = ∑ z ∈ U.filter (fun z => a z ∈ U), f z (a z) := by
    rw [sum_filter]
    refine sum_congr rfl ?_
    intro z hz
    by_cases h : a z ∈ U
    · exact (ite_eq_left h).symm
    · rw [ite_eq_right h, hf _ hz h]
  have hb : (∑ z ∈ U, f (b z) z) = ∑ z ∈ U.filter (fun z => b z ∈ U), f (b z) z := by
    rw [sum_filter]
    refine sum_congr rfl ?_
    intro z hz
    by_cases h : b z ∈ U
    · exact (ite_eq_left h).symm
    · rw [ite_eq_right h, hg _ hz h]
  rw [ha, hb]
  refine sum_bij' (fun z _ => a z) (fun z _ => b z) ?_ ?_ ?_ ?_ ?_
  · intro z hz
    obtain ⟨hl, hr⟩ := mem_filter.mp hz
    exact mem_filter.mpr ⟨hr, (e z).symm ▸ hl⟩
  · intro z hz
    obtain ⟨hl, hr⟩ := mem_filter.mp hz
    exact mem_filter.mpr ⟨hr, (e' z).symm ▸ hl⟩
  · exact fun z _ => e z
  · exact fun z _ => e' z
  · intro z _
    rw [e]

theorem reverse_vertical (U : Finset Point) (f : Point → Point → Int)
    (hf : ∀ a ∈ U, ∀ b, Ver a b → b ∉ U → f a b = 0 ∧ f b a = 0) :
    (∑ z ∈ U, (f z (south z) + f z (north z))) =
      ∑ z ∈ U, (f (south z) z + f (north z) z) := by
  have hn (z : Point) : Ver z (north z) := ⟨rfl, .inl rfl⟩
  have hs (z : Point) : Ver z (south z) := ⟨rfl, .inr (by dsimp [south]; omega)⟩
  have h₁ := shift_sum U f south north north_south south_north
    (fun z hz hc => (hf z hz _ (hs z) hc).1) (fun z hz hc => (hf z hz _ (hn z) hc).2)
  have h₂ := shift_sum U f north south south_north north_south
    (fun z hz hc => (hf z hz _ (hn z) hc).1) (fun z hz hc => (hf z hz _ (hs z) hc).2)
  rw [sum_add_distrib, sum_add_distrib, h₁, h₂, Int.add_comm]

theorem reverse_sum (U : Finset Point) (f : Point → Point → Int)
    (hf : ∀ a ∈ U, ∀ b, Step a b → b ∉ U → f a b = 0 ∧ f b a = 0) :
    (∑ z ∈ U, around z (f z)) = ∑ z ∈ U, around z (fun y => f y z) := by
  have h₁ := shift_sum U f west east east_west west_east
    (fun z hz hc => (hf z hz _ (step_west z) hc).1)
    (fun z hz hc => (hf z hz _ (step_east z) hc).2)
  have h₂ := shift_sum U f east west west_east east_west
    (fun z hz hc => (hf z hz _ (step_east z) hc).1)
    (fun z hz hc => (hf z hz _ (step_west z) hc).2)
  have h₃ := reverse_vertical U f (fun a ha b h => hf a ha b (.inr h))
  simp only [around, sum_add_distrib] at h₃ ⊢
  omega

end Sahbi.Crossing
