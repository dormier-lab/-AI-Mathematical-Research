module

public import Sahbi.CornerConflict
public import Sahbi.QuotaSum

@[expose] public section

/- Horizontal requests are sent once. A double demand transfers one unit
   across a vertical edge. Reversing this second flow cancels it globally. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h s : Int} {z : Point}

private noncomputable def demand (O P : Point → Prop) (M : Point → Point) (s : Int)
    (z : Point) : Int :=
  bit (CornerRequest O P M s (west z) z) + bit (CornerRequest O P M s (east z) z)

private noncomputable def transfer (O P : Point → Prop) (M : Point → Point) (s : Int)
    (z u : Point) : Int :=
  bit (DoubleAt O P M s z ∧ P u)

private theorem request_step {u : Point} (hr : CornerRequest O P M s z u) :
    u = west z ∨ u = east z := by
  obtain ⟨_, _, d, hd, he, _⟩ := hr
  rcases hd with rfl | rfl
  · exact Or.inr he
  · exact Or.inl (by simpa [west, sub_eq_add_neg] using he)

private theorem Board.demand_sum (B : Board O P M w h)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) (s : Int) :
    (∑ z ∈ mass K w h, bit (∃ v, CornerRequest O P M s z v)) ≤
      ∑ z ∈ mass K w h, demand O P M s z := by
  let U := mass K w h
  let f := fun z v => bit (CornerRequest O P M s z v)
  have hlo (a) (ha : a ∈ U) (b) (hst : Step a b) (hb : b ∉ U) :
      f a b = 0 ∧ f b a = 0 := by
    have hnot : ¬ P b := fun hp =>
      hb (mem_mass.mpr ⟨B.pin b hp, kn a (mem_mass.mp ha).2 b hp hst⟩)
    exact ⟨bit_not (fun hh => hnot hh.2.1), bit_not (fun hh => hnot hh.1)⟩
  have hw := shift_sum U f west east east_west west_east
    (fun z hz hn => (hlo z hz _ (step_west z) hn).1)
    (fun z hz hn => (hlo z hz _ (step_east z) hn).2)
  have he := shift_sum U f east west west_east east_west
    (fun z hz hn => (hlo z hz _ (step_east z) hn).1)
    (fun z hz hn => (hlo z hz _ (step_west z) hn).2)
  have hsum : (∑ z ∈ U, (f z (west z) + f z (east z))) = ∑ z ∈ U, demand O P M s z := by
    unfold demand
    rw [sum_add_distrib, hw, he, sum_add_distrib, Int.add_comm]
  rw [← hsum]
  refine sum_le_sum ?_
  intro z _
  have hx : 0 ≤ f z (west z) := (bit_range _).1
  have hy : 0 ≤ f z (east z) := (bit_range _).1
  by_cases hr : ∃ v, CornerRequest O P M s z v
  · rw [bit_of hr]
    obtain ⟨v, hv⟩ := hr
    rcases request_step hv with rfl | rfl
    · have h1 : f z (west z) = 1 := bit_of hv
      omega
    · have h1 : f z (east z) = 1 := bit_of hv
      omega
  · rw [bit_not hr]
    omega

private theorem Board.transfer_sum (B : Board O P M w h)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) (s : Int) :
    (∑ z ∈ mass K w h,
      (transfer O P M s z (south z) + transfer O P M s z (north z))) =
    ∑ z ∈ mass K w h, (transfer O P M s (south z) z + transfer O P M s (north z) z) := by
  apply reverse_vertical
  intro a ha b hst hb
  have hnot : ¬ P b := fun hp =>
    hb (mem_mass.mpr ⟨B.pin b hp, kn a (mem_mass.mp ha).2 b hp (.inr hst)⟩)
  exact ⟨bit_not (fun hh => hnot hh.2), bit_not (fun hh => hnot hh.1.1.2.1)⟩

private theorem Board.unit_cost (B : Board O P M w h) (hz : P z)
    (hu : UnitSite O P h z) : 1 ≤ budget O P w h z :=
  B.budget_unit hz hu.1 hu.2.1 hu.2.2.1 hu.2.2.2.1 hu.2.2.2.2

private theorem Board.unit_unique (B : Board O P M w h) (hz : P z)
    (hu : UnitSite O P h z) (hp : P (north z)) (hs : P (south z)) : False := by
  have htri := B.triple z hz
  rw [bit_of hu.2.2.1, bit_of hu.2.2.2.1, bit_of (B.sub _ hs), bit_of (B.sub _ hp)] at htri
  omega

private theorem Board.incoming_cost (B : Board O P M w h)
    (hz : P z)
    (hpos : 0 < transfer O P M s (south z) z + transfer O P M s (north z) z) :
    demand O P M s z = 0 ∧
    transfer O P M s (south z) z + transfer O P M s (north z) z ≤ budget O P w h z := by
  have hin : DoubleAt O P M s (south z) ∨ DoubleAt O P M s (north z) := by
    by_contra hn
    have h1 : ¬ DoubleAt O P M s (south z) := fun h => hn (.inl h)
    have h2 : ¬ DoubleAt O P M s (north z) := fun h => hn (.inr h)
    simp [transfer, bit, h1, h2] at hpos
  have hu : UnitSite O P h z ∧ QuietAt O P M s z := by
    rcases hin with hs | hn
    · exact (B.conflict hs).2 z ⟨rfl, .inl (by dsimp [south]; omega)⟩ hz
    · exact (B.conflict hn).2 z ⟨rfl, .inr rfl⟩ hz
  have hq := B.unit_cost hz hu.1
  refine ⟨by unfold demand; rw [bit_not hu.2.1, bit_not hu.2.2, Int.add_zero], ?_⟩
  have h1 := (bit_range (DoubleAt O P M s (south z) ∧ P z)).2
  have h2 := (bit_range (DoubleAt O P M s (north z) ∧ P z)).2
  unfold transfer
  by_cases hs : DoubleAt O P M s (south z)
  · have hn : ¬ DoubleAt O P M s (north z) :=
      fun h => B.unit_unique hz hu.1 h.1.2.1 hs.1.2.1
    rw [bit_not (p := DoubleAt O P M s (north z) ∧ P z) (fun h => hn h.1)]
    omega
  · rw [bit_not (fun h => hs h.1)]
    omega

private theorem Board.outgoing_cost (B : Board O P M w h)
    (hz : P z) :
    demand O P M s z ≤ budget O P w h z +
      (transfer O P M s z (south z) + transfer O P M s z (north z)) := by
  have h1 : 0 ≤ transfer O P M s z (south z) := (bit_range _).1
  have h2 : 0 ≤ transfer O P M s z (north z) := (bit_range _).1
  unfold demand
  by_cases hl : CornerRequest O P M s (west z) z
  · have hu := B.unit_cost hz (B.request_unit hl)
    rw [bit_of hl]
    by_cases hr : CornerRequest O P M s (east z) z
    · rw [bit_of hr]
      have hd : DoubleAt O P M s z := ⟨hl, hr⟩
      rcases (B.conflict hd).1 with hn | hs
      · have ht : transfer O P M s z (north z) = 1 := bit_of ⟨hd, hn⟩
        omega
      · have ht : transfer O P M s z (south z) = 1 := bit_of ⟨hd, hs⟩
        omega
    · rw [bit_not hr]
      omega
  · rw [bit_not hl]
    by_cases hr : CornerRequest O P M s (east z) z
    · have hu := B.unit_cost hz (B.request_unit hr)
      rw [bit_of hr]
      omega
    · have hu := B.budget_nonneg hz
      rw [bit_not hr]
      omega

theorem Board.paid_request (B : Board O P M w h) (kp : ∀ z, K z → P z)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) :
    (∑ z ∈ mass K w h, bit (∃ v, CornerRequest O P M s z v)) ≤
    ∑ z ∈ mass K w h, budget O P w h z := by
  apply le_trans (B.demand_sum kn s)
  have he := B.transfer_sum kn s
  have hpay : (∑ z ∈ mass K w h, (demand O P M s z +
      (transfer O P M s (south z) z + transfer O P M s (north z) z))) ≤
      ∑ z ∈ mass K w h, (budget O P w h z +
      (transfer O P M s z (south z) + transfer O P M s z (north z))) := by
    refine sum_le_sum ?_
    intro z hz
    have hp := kp z (mem_mass.mp hz).2
    by_cases hpos : 0 < transfer O P M s (south z) z + transfer O P M s (north z) z
    · have hi := B.incoming_cost hp hpos
      have h1 : 0 ≤ transfer O P M s z (south z) := (bit_range _).1
      have h2 : 0 ≤ transfer O P M s z (north z) := (bit_range _).1
      omega
    · have ho := B.outgoing_cost (s := s) hp
      omega
  simp only [sum_add_distrib] at he hpay
  omega

theorem Board.quota (B : Board O P M w h) (kp : ∀ z, K z → P z)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) : Quota O P K w h :=
  B.quota_of_requests kp kn (fun s _ => B.paid_request (s := s) kp kn)

end Sahbi.Crossing
