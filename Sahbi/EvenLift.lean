module

public import Sahbi.EvenRules

@[expose] public section

/- Transport both the matching and the exact degree-three constraint.
   The matching data are never truncated to the even core. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {m n : Nat} {S : Finset (Grid m n)} {M : Grid m n → Grid m n}

noncomputable def liftMap (M : Grid m n → Grid m n) (z : Point) : Point :=
  if hz : z ∈ rect n m then
    coord (M (Classical.choose (exists_coord (m := m) (n := n) hz)))
  else z

theorem liftMap_coord (M : Grid m n → Grid m n) (u : Grid m n) :
    liftMap M (coord u) = coord (M u) := by
  unfold liftMap
  rw [dite_eq_left (coord_mem u)]
  exact congrArg (fun v => coord (M v))
    (coord_inj (Classical.choose_spec (exists_coord (coord_mem u))))

theorem lift_degree (S : Finset (Grid m n)) (u : Grid m n) :
    (S.filter (Adj u)).card = ((neighbors (coord u)).filter (liftSet S)).card := by
  refine card_bij (fun v _ => coord v) ?_ ?_ ?_
  · intro v hv
    obtain ⟨hv, hs⟩ := mem_filter.mp hv
    exact mem_filter.mpr ⟨mem_neighbors.mpr (coord_step.mpr hs), liftSet_iff.mpr hv⟩
  · exact fun _ _ _ _ h => coord_inj h
  · intro z hz
    obtain ⟨hs, v, hv, rfl⟩ := mem_filter.mp hz
    exact ⟨v, mem_filter.mpr ⟨hv, coord_step.mp (mem_neighbors.mp hs)⟩, rfl⟩

theorem grid_even_rules (hc : controlled Adj S) (hm : perfect Adj S M) :
    EvenRules (liftSet S) (liftEnds S) (liftMap M) where
  sub := liftEnds_sub S
  mate := by
    rintro z ⟨u, hp, rfl⟩
    obtain ⟨hf, hs, he⟩ := hm u hp
    rw [liftMap_coord, liftMap_coord, he]
    exact ⟨liftEnds_iff.mpr hf, coord_step.mpr hs, rfl⟩
  single := lift_single_restrict hc
  three := by
    rintro z ⟨u, hp, rfl⟩
    rw [← lift_degree]
    exact hp.2

end Sahbi.Crossing
