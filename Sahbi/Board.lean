module

public import Sahbi.LiftGrid
public import Sahbi.SiteCounts
public import Sahbi.Strips

@[expose] public section

namespace Sahbi.Crossing
open Finset
open scoped Classical

structure Board (O P : Point → Prop) (M : Point → Point) (w h : Int) : Prop where
  inside : ∀ z, O z → z ∈ rect w h
  sub : ∀ z, P z → O z
  solo : Solo O P
  triple : ∀ z, P z →
    bit (O (west z)) + bit (O (east z)) + bit (O (south z)) + bit (O (north z)) = 3
  ends : ∀ z, P z ↔ endpoint Step (mass O w h) z
  matching : uniquePerfect Step (mass O w h) M

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}

theorem Board.mate (B : Board O P M w h) (z : Point) (hz : P z) :
    P (M z) ∧ Step z (M z) ∧ M (M z) = z := by
  obtain ⟨hy, hstep, he⟩ := B.matching.1 z ((B.ends z).mp hz)
  exact ⟨(B.ends _).mpr hy, hstep, he⟩

theorem Board.pin (B : Board O P M w h) (z : Point) (hz : P z) : z ∈ rect w h :=
  B.inside z (B.sub z hz)

theorem Board.two (B : Board O P M w h) {z u v : Point}
    (hz : O z) (hu : O u) (hv : O v) (hzu : Step z u) (hzv : Step z v) (hne : u ≠ v) :
    P z := by
  by_contra hn
  exact hne (B.solo z ⟨hz, hn⟩ u v hu hv hzu hzv)

end Sahbi.Crossing
