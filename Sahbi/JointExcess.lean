module

public import Sahbi.CoreDegree
public import Sahbi.Board

@[expose] public section

/- Exact two-direction accounting, including real but not exterior blanks. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def rimH (h : Int) (z : Point) : Prop := z.2 = 0 ∨ z.2 = h-1
def rimV (w : Int) (z : Point) : Prop := rimH w z.swap

variable {O P K : Point → Prop} {M : Point → Point} {w h : Int} {u z : Point}

theorem Board.mass_walk (B : Board O P M w h) (u z : Point) :
    z ∈ mass (Walk P u) w h ↔ Walk P u z := by
  rw [mem_mass]
  exact ⟨fun h => h.2, fun hz => ⟨B.pin z hz.last, hz⟩⟩

theorem swap_score (O P : Point → Prop) (w h : Int) (z : Point) :
    score (flipSet O) (flipSet P) h w z.swap = score O P w h z := by
  have hh : z.swap ∈ rect h w ↔ z ∈ rect w h := by simp [mem_rect, and_comm]
  by_cases hp : P z <;> by_cases ho : O z <;>
    simp [score, hh, tally, flipSet, hp, ho]

theorem flip_excess_as_sum (O P K : Point → Prop) (w h : Int) :
    excess (flipSet O) (flipSet P) (flipSet K) h w =
    ∑ z ∈ mass K w h, (score O P w h (east z) + score O P w h (west z)) := by
  rw [excess_as_sum]
  symm
  refine sum_bij' (fun z _ => z.swap) (fun z _ => z.swap) ?_ ?_ ?_ ?_ ?_
  · intro z hz
    obtain ⟨ha,hb⟩ := mem_mass.mp hz
    exact mem_mass.mpr ⟨mem_rect.mpr (mem_rect.mp ha).symm,hb⟩
  · intro z hz
    obtain ⟨ha,hb⟩ := mem_mass.mp hz
    exact mem_mass.mpr ⟨mem_rect.mpr (mem_rect.mp ha).symm,hb⟩
  · exact fun _ _ => rfl
  · exact fun _ _ => rfl
  · intro z _
    exact congrArg₂ (· + ·) (swap_score O P w h (east z)).symm
      (swap_score O P w h (west z)).symm

theorem Board.score_eq (B : Board O P M w h) (z : Point) :
    score O P w h z = 2 * bit (O z) - bit (P z) - bit (z ∈ rect w h) := by
  by_cases hp : P z
  · simp [score, tally, bit, hp, B.sub z hp, B.pin z hp]
  by_cases ho : O z
  · simp [score, tally, bit, hp, ho, B.inside z ho]
  by_cases hr : z ∈ rect w h <;> simp [score, tally, bit, hp, ho, hr]

private theorem axis_degree {x d : Int} (hd : 2 ≤ d) (hx : 0 ≤ x ∧ x < d) :
    bit (0 ≤ x-1 ∧ x-1 < d) + bit (0 ≤ x+1 ∧ x+1 < d) =
      2 - bit (x=0 ∨ x=d-1) := by
  unfold bit
  split_ifs <;> omega

theorem rect_degree (hw : 2 ≤ w) (hh : 2 ≤ h) (hz : z ∈ rect w h) :
    degAt (fun y => y ∈ rect w h) z = 4 - bit (rimH h z) - bit (rimV w z) := by
  obtain ⟨hx,hy⟩ := mem_rect.mp hz
  have h₁ := axis_degree hw hx
  have h₂ := axis_degree hh hy
  simp only [degAt, around, mem_rect, west, east, south, north, hx, hy,
    and_true, true_and, rimV, rimH, Prod.snd_swap]
  omega

theorem walk_degree (hz : Walk P u z) : degAt (Walk P u) z = degAt P z := by
  have eq {y} (hs : Step z y) : Walk P u y ↔ P y := ⟨Walk.last, hz.next hs⟩
  simp only [degAt, around, eq (step_west z), eq (step_east z),
    eq (step_south z), eq (step_north z)]

theorem Board.joint_site (B : Board O P M w h) (hw : 2 ≤ w) (hh : 2 ≤ h)
    (hz : Walk P u z) :
    (score O P w h (north z) + score O P w h (south z)) +
      (score O P w h (east z) + score O P w h (west z)) =
    2 + bit (rimH h z) + bit (rimV w z) - degAt (Walk P u) z := by
  rw [walk_degree hz]
  have h₀ := rect_degree hw hh (B.pin _ hz.last)
  have h₁ := B.triple z hz.last
  simp only [B.score_eq, degAt, around] at h₀ ⊢
  omega

theorem Board.joint_excess (B : Board O P M w h) (hw : 2 ≤ w) (hh : 2 ≤ h)
    (u : Point) :
    excess O P (Walk P u) w h +
      excess (flipSet O) (flipSet P) (flipSet (Walk P u)) h w =
    ∑ z ∈ mass (Walk P u) w h,
      (2 + bit (rimH h z) + bit (rimV w z) - degAt (Walk P u) z) := by
  rw [excess_as_sum, flip_excess_as_sum, ← sum_add_distrib]
  exact sum_congr rfl fun z hz => B.joint_site hw hh ((B.mass_walk u z).mp hz)

end Sahbi.Crossing
