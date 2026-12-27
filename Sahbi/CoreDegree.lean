module

public import Sahbi.ReverseFlux

@[expose] public section

/- Every vertex outside a nonempty core has an edge to a smaller distance
   layer. Count these edges at both ends, separately from the core edges. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

noncomputable def degAt (A : Point → Prop) (z : Point) : Int :=
  around z (fun y => bit (A y))

variable {K Q D : Point → Prop} {x y z : Point} {U : Finset Point}

def regionDepth (K Q : Point → Prop) : Nat → Point → Prop
  | 0, z => Q z
  | n+1, z => ∃ a, K a ∧ Step z a ∧ regionDepth K Q n a

theorem depth_exists (h : Walk K x y) (hx : Q x) :
    ∃ n, regionDepth K Q n y := by
  induction h with
  | start _ => exact ⟨0,hx⟩
  | next h hs _ ih =>
    obtain ⟨n, hn⟩ := ih
    exact ⟨n+1, _, h.last, hs.symm, hn⟩

noncomputable def regionDist (K Q : Point → Prop) (z : Point) : Nat :=
  if h : ∃ n, regionDepth K Q n z then Nat.find h else 0

theorem closer_to_core (hex : ∃ n, regionDepth K Q n z) (hz : ¬Q z) :
    ∃ y, K y ∧ Step z y ∧ regionDist K Q y < regionDist K Q z := by
  have hn := Nat.find_spec hex
  unfold regionDist
  rw [dite_eq_left hex]
  cases e : Nat.find hex with
  | zero =>
    rw [e] at hn
    exact (hz hn).elim
  | succ n =>
    rw [e] at hn
    obtain ⟨y, hy, hs, hd⟩ := hn
    have hex' : ∃ n, regionDepth K Q n y := ⟨n,hd⟩
    refine ⟨y, hy, hs, ?_⟩
    rw [dite_eq_left hex']
    exact Nat.lt_succ_of_le (Nat.find_min' hex' hd)

private noncomputable def toward (K Q : Point → Prop) (z y : Point) : Int :=
  bit (K z ∧ K y ∧ ¬Q z ∧ regionDist K Q y < regionDist K Q z)

private noncomputable def internalEdge (K Q : Point → Prop) (z y : Point) : Int :=
  bit (Q z ∧ K y ∧ Q y)

private theorem edge_budget (K Q : Point → Prop) (z y : Point) :
    internalEdge K Q z y + toward K Q z y + toward K Q y z ≤ bit (K y) := by
  unfold internalEdge toward
  by_cases h : K y
  · rw [bit_of h]
    unfold bit
    split_ifs <;> first | omega | simp_all
  · simp [bit,h]

private theorem out_nonneg (K Q : Point → Prop) (z y : Point) :
    0 ≤ toward K Q z y := (bit_range _).1

private theorem out_one (hk : K z) (h : ∃ n, regionDepth K Q n z) (hn : ¬Q z) :
    1 ≤ around z (toward K Q z) := by
  obtain ⟨u, hu, hs, hd⟩ := closer_to_core h hn
  have he : toward K Q z u = 1 := bit_of ⟨hk,hu,hn,hd⟩
  have hw := out_nonneg K Q z (west z)
  have he' := out_nonneg K Q z (east z)
  have hs' := out_nonneg K Q z (south z)
  have hn' := out_nonneg K Q z (north z)
  unfold around
  rcases step_dirs hs with rfl | rfl | rfl | rfl <;> omega

private theorem point_budget (hk : K z)
    (h : ∃ n, regionDepth K Q n z)
    (hd : D z → Q z) (hq : Q z → 2 + bit (D z) ≤ degAt (fun y => K y ∧ Q y) z) :
    2 + bit (D z) + around z (fun y => toward K Q y z) ≤
      degAt K z + around z (toward K Q z) := by
  have h₀ : around z (internalEdge K Q z) + around z (toward K Q z) +
      around z (fun y => toward K Q y z) ≤ degAt K z := by
    have hw := edge_budget K Q z (west z)
    have he := edge_budget K Q z (east z)
    have hs := edge_budget K Q z (south z)
    have hn := edge_budget K Q z (north z)
    simp only [degAt, around]
    omega
  by_cases hq' : Q z
  · have eq : around z (internalEdge K Q z) = degAt (fun y => K y ∧ Q y) z := by
      simp only [around, degAt, internalEdge, hq', true_and]
    have hn : around z (toward K Q z) = 0 := by
      simp [around, toward, hq',bit]
    have ht := hq hq'
    omega
  · have eq : around z (internalEdge K Q z) = 0 := by
      simp [around, internalEdge, hq',bit]
    have hn := out_one hk h hq'
    rw [bit_not (fun hh => hq' (hd hh))]
    omega

theorem degree_core_budget (hU : ∀ z, z ∈ U ↔ K z)
    (hconn : ∀ z, K z → Walk K x z) (hx : Q x)
    (hd : ∀ z, K z → D z → Q z)
    (hq : ∀ z, K z → Q z → 2 + bit (D z) ≤ degAt (fun y => K y ∧ Q y) z) :
    (∑ z ∈ U, (2 + bit (D z))) ≤ ∑ z ∈ U, degAt K z := by
  have h₁ := Finset.sum_le_sum (s := U) (fun z hz =>
    point_budget ((hU z).mp hz) (depth_exists (hconn z ((hU z).mp hz)) hx)
      (hd z ((hU z).mp hz)) (hq z ((hU z).mp hz)))
  have h₂ := reverse_sum U (toward K Q) (by
    intro a ha b _ hb
    have hn : ¬K b := fun h => hb ((hU b).mpr h)
    simp [toward, bit, hn])
  simp only [sum_add_distrib, h₂] at h₁
  rw [sum_add_distrib]
  exact le_of_add_le_add_right h₁

end Sahbi.Crossing
