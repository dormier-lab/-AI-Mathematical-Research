module

public import Sahbi.LiftGrid

@[expose] public section

/- The signed lattice model needed for tiling. Points outside the
   actual rectangle are unoccupied, including missing neighbors. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def neighbors (a : Point) : Finset Point :=
  {(a.1+1,a.2), (a.1-1,a.2), (a.1,a.2+1), (a.1,a.2-1)}

theorem mem_neighbors {a u : Point} : u ∈ neighbors a ↔ Step a u := by
  simp only [neighbors, mem_insert, mem_singleton, Prod.ext_iff, Step, Hor, Ver]
  omega

theorem card_neighbors (a : Point) : (neighbors a).card = 4 := by
  unfold neighbors
  rw [card_insert_of_notMem, card_insert_of_notMem, card_insert_of_notMem, card_singleton]
  all_goals (simp only [mem_insert, mem_singleton, Prod.mk.injEq]; omega)

structure EvenRules (O P : Point → Prop) (M : Point → Point) : Prop where
  sub : ∀ a, P a → O a
  mate : ∀ a, P a → P (M a) ∧ Step a (M a) ∧ M (M a) = a
  single : ∀ a, Single O P a → ∀ u v, O u → O v → Step a u → Step a v → u = v
  three : ∀ a, P a → ((neighbors a).filter O).card = 3

theorem core_midpoint {w h : Int} {x y z : Point} (hx : x ∈ rect w h)
    (hz : z ∈ rect (w+1) (h+1)) (h₁ : x.1 + z.1 = 2 * y.1) (h₂ : x.2 + z.2 = 2 * y.2) :
    y ∈ rect w h := by
  rw [mem_rect] at hx hz ⊢
  omega

theorem EvenRules.occupied {O P : Point → Prop} {M : Point → Point} {a u v : Point}
    (hc : EvenRules O P M) (hp : P a) (hu : Step a u) (hv : Step a v)
    (he : u ≠ v) (hb : ¬ O u) : O v := by
  have hh := card_filter_add_card_filter_not (s := neighbors a) O
  rw [hc.three a hp, card_neighbors] at hh
  have hle : ((neighbors a).filter (fun t => ¬ O t)).card ≤ 1 := by omega
  by_contra hb'
  exact he (card_le_one_iff.mp hle (mem_filter.mpr ⟨mem_neighbors.mpr hu,hb⟩)
    (mem_filter.mpr ⟨mem_neighbors.mpr hv,hb'⟩))

end Sahbi.Crossing
