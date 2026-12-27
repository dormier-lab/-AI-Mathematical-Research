module

public import Sahbi.Closing
public import Sahbi.LiftGrid
public import Sahbi.PacketAssembly

@[expose] public section

/- Link the component inequalities to the exact finite-grid goal. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {m n : Nat} {S : Finset (Grid m n)}

private theorem from_range (f : Fin n → Int) :
    (∑ i : Fin n, f i) =
    ∑ i ∈ range n, if h : i < n then f ⟨i,h⟩ else 0 := by
  refine sum_bij (fun i _ => i.val) ?_ ?_ ?_ ?_
  · exact fun i _ => mem_range.mpr i.isLt
  · exact fun _ _ _ _ h => Fin.ext h
  · exact fun i hi => ⟨⟨i, mem_range.mp hi⟩, mem_univ _, rfl⟩
  · intro i _
    simp [i.isLt]

theorem line_as_rowScore (i : Fin m) :
    line (liftSet S) (liftEnds S) n i.val = rowScore S i := by
  rw [line_row]
  exact from_range (fun j => Sahbi.site S (i,j))

theorem line_as_columnScore (j : Fin n) :
    line (flipSet (liftSet S)) (flipSet (liftEnds S)) m j.val = columnScore S j := by
  rw [line_col]
  exact from_range (fun i => Sahbi.site S (i,j))

/-- The outstanding component inequalities, stated at each actual matched
    site. The component is all sites reachable through matched sites. -/
def ComponentLaw (S : Finset (Grid m n)) : Prop :=
  ∀ u, endpoint Adj S u →
    LocalBudgets (liftSet S) (liftEnds S) (Walk (liftEnds S) (coord u)) n m

theorem grid_alternative (hm : 1 ≤ m) (hn : 1 ≤ n) (hc : controlled Adj S)
    (hb : ComponentLaw S) :
    2 * normalizedScore S ≤ rowScore S ⟨0, by omega⟩ + rowScore S ⟨m-1, by omega⟩ ∨
    2 * normalizedScore S ≤ columnScore S ⟨0, by omega⟩ + columnScore S ⟨n-1, by omega⟩ := by
  have hk : ∀ i ∈ (gridBlocks S).keys,
      LocalBudgets (liftSet S) (liftEnds S) ((gridBlocks S).mem i) n m := by
    intro i hi
    obtain ⟨z, hz, rfl⟩ := mem_image.mp hi
    obtain ⟨u, hu, rfl⟩ := (mem_filter.mp hz).2
    exact hb u hu
  have h := board_alternative (gridBlocks S) (by omega) (by omega)
    (lift_single_restrict hc) (liftEnds_sub S) (liftEnds_in S) hk
  rw [total_score] at h
  rw [← line_as_rowScore, ← line_as_rowScore, ← line_as_columnScore, ← line_as_columnScore]
  have e₁ : ((m-1 : Nat) : Int) = (m : Int)-1 := by omega
  have e₂ : ((n-1 : Nat) : Int) = (n : Int)-1 := by omega
  simpa only [normalizedScore, e₁, e₂, Nat.cast_zero] using h

/-- Conditional reduction, not a proof of the component inequalities. -/
theorem odd_goal_of_budgets (hm : m % 2 = 1) (hn : n % 2 = 1)
    (hb : ∀ (S : Finset (Grid m n)) (M : Grid m n → Grid m n),
      controlled Adj S → uniquePerfect Adj S M → ComponentLaw S) : Goal m n := by
  apply odd_goal_of_normalized_boundary hm hn
  intro S M hc hM
  exact grid_alternative (by omega) (by omega) hc (hb S M hc hM)

end Sahbi.Crossing
