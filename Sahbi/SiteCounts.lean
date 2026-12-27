module

public import Sahbi.PacketAssembly

@[expose] public section

/- Reindex vertical incidences by their component endpoint. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def south (z : Point) : Point := (z.1,z.2-1)

noncomputable def bit (p : Prop) : Int := if p then 1 else 0
noncomputable def mass (K : Point → Prop) (w h : Int) := (rect w h).filter K
noncomputable def score (O P : Point → Prop) (w h : Int) (z : Point) : Int :=
  if z ∈ rect w h then tally O P z else 0

variable {z : Point} {w h : Int} {K : Point → Prop} {p : Prop}

theorem bit_of (hp : p) : bit p = 1 := ite_eq_left hp
theorem bit_not (hp : ¬p) : bit p = 0 := ite_eq_right hp
theorem bit_range (p : Prop) : 0 ≤ bit p ∧ bit p ≤ 1 := by
  unfold bit
  split <;> omega
theorem bit_one : bit p = 1 ↔ p := by simp [bit]
theorem bit_zero : bit p = 0 ↔ ¬p := by simp [bit]

theorem mem_mass : z ∈ mass K w h ↔ z ∈ rect w h ∧ K z := mem_filter
theorem north_south (z : Point) : north (south z) = z := by simp [north, south]
theorem south_north (z : Point) : south (north z) = z := by simp [north, south]
theorem east_west (z : Point) : east (west z) = z := by simp [east, west]
theorem west_east (z : Point) : west (east z) = z := by simp [east, west]

theorem step_north (z : Point) : Step z (north z) := .inr ⟨rfl, .inl rfl⟩
theorem step_east (z : Point) : Step z (east z) := .inl ⟨rfl, .inl rfl⟩
theorem step_south (z : Point) : Step z (south z) := by
  exact .inr ⟨rfl, .inr (by dsimp [south]; omega)⟩
theorem step_west (z : Point) : Step z (west z) := by
  exact .inl ⟨rfl, .inr (by dsimp [west]; omega)⟩

theorem step_dirs {v : Point} (hs : Step z v) :
    v = west z ∨ v = east z ∨ v = south z ∨ v = north z := by
  simp only [Step, Hor, Ver] at hs
  simp only [Prod.ext_iff, west, east, south, north]
  omega

theorem excess_as_sum (O P K : Point → Prop) (w h : Int) :
    excess O P K w h = ∑ z ∈ mass K w h,
      (score O P w h (north z) + score O P w h (south z)) := by
  simp only [excess, incidence, sum_add_distrib, mass, sum_filter]
  congr 1
  · have eq : pairs w h = (rect w h).filter (fun z => north z ∈ rect w h) := by
      ext z
      simp only [mem_pairs, mem_filter, mem_rect, north]
      omega
    rw [eq, sum_filter]
    refine sum_congr rfl ?_
    intro z _
    unfold score
    split_ifs <;> rfl
  · let U := (rect w h).filter (fun z => south z ∈ rect w h)
    have eq : (∑ z ∈ pairs w h, if K (north z) then tally O P z else 0) =
        ∑ z ∈ U, if K z then tally O P (south z) else 0 := by
      refine sum_bij' (fun z _ => north z) (fun z _ => south z) ?_ ?_ ?_ ?_ ?_
      · intro z hz
        rw [mem_pairs] at hz
        simp only [U, mem_filter, mem_rect, north, south]
        omega
      · intro z hz
        simp only [U, mem_filter, mem_rect, south] at hz
        simp only [mem_pairs, south]
        omega
      · exact fun z _ => south_north z
      · exact fun z _ => north_south z
      · intro z _
        rw [south_north]
    rw [eq]
    unfold U
    rw [sum_filter]
    refine sum_congr rfl ?_
    intro z _
    unfold score
    split_ifs <;> rfl

end Sahbi.Crossing
