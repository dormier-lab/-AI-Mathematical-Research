module

public import Sahbi.Budget

@[expose] public section

/- A candidate is counted at its unique endpoint in K. The two orientations
   of a vertical PT pair occupy disjoint parts of the candidate set. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h d : Int} {z : Point}

private noncomputable def ports (O P K : Point → Prop) (w h d : Int)
    (f : Point → Point) : Finset Point :=
  (mass K w h).filter (fun z => ¬ O (z.1+d,z.2) ∧ Single O P (f z))

private theorem side_count (O P K : Point → Prop) (w h d : Int) :
    (∑ z ∈ mass K w h, sideLoad O P d z) =
      ((ports O P K w h d north).card : Int) + (ports O P K w h d south).card := by
  have he (z : Point) : sideLoad O P d z =
      bit (¬ O (z.1+d,z.2) ∧ Single O P (north z)) +
      bit (¬ O (z.1+d,z.2) ∧ Single O P (south z)) := by
    by_cases hz : O (z.1+d,z.2) <;> simp [sideLoad, bit, hz]
  have hs (f : Point → Point) :
      (∑ z ∈ mass K w h, bit (¬ O (z.1+d,z.2) ∧ Single O P (f z))) =
        ((ports O P K w h d f).card : Int) := by
    have hc : (∑ _ ∈ ports O P K w h d f, (1 : Int)) =
        ((ports O P K w h d f).card : Int) := by rw [sum_const, nsmul_eq_mul, Int.mul_one]
    rw [← hc, ports, sum_filter]
    refine sum_congr rfl ?_
    intro z _
    by_cases hz : ¬ O (z.1+d,z.2) ∧ Single O P (f z) <;> simp only [bit, hz, ↓reduceIte]
  simp only [he, sum_add_distrib, hs]

private theorem Board.side_solo (B : Board O P M w h) {u : Point} (hs : Single O P z)
    (hu : P u) (hv : Ver z u) (hd : d = -1 ∨ d = 1) : ¬ O (z.1+d,z.2) := by
  intro hside
  have hstep : Step z (z.1+d,z.2) := .inl ⟨rfl, by dsimp; omega⟩
  have he := B.solo z hs u _ (B.sub u hu) hside (.inr hv) hstep
  have hy := congrArg Prod.snd he
  have hy' := hv.2
  dsimp at hy
  omega

private theorem Board.port_union (B : Board O P M w h)
    (kp : ∀ z, K z → P z) (hd : d = -1 ∨ d = 1) :
    candidates O P K w h d =
      ports O P K w h d north ∪ (ports O P K w h d south).image south := by
  ext u
  constructor
  · intro hu
    obtain ⟨_, hpt, he⟩ := mem_filter.mp hu
    rcases hpt with ⟨hk, hs⟩ | ⟨hs, hk⟩
    · exact mem_union.mpr (Or.inl (mem_filter.mpr
        ⟨mem_mass.mpr ⟨B.pin _ (kp _ hk), hk⟩, he.1, hs⟩))
    · apply mem_union.mpr
      right
      refine mem_image.mpr ⟨north u, ?_, south_north u⟩
      exact mem_filter.mpr ⟨mem_mass.mpr ⟨B.pin _ (kp _ hk), hk⟩, he.2,
        by rw [south_north]; exact hs⟩
  · intro hu
    rcases mem_union.mp hu with hu | hu
    · obtain ⟨hk, hv, hs⟩ := mem_filter.mp hu
      obtain ⟨hi, hk⟩ := mem_mass.mp hk
      have hi' := B.inside _ hs.1
      have hp : u ∈ pairs w h := by
        simp only [mem_rect, mem_pairs, north] at hi hi' ⊢
        omega
      have hstep : Ver (north u) u := ⟨rfl, .inr rfl⟩
      exact mem_filter.mpr ⟨hp, .inl ⟨hk, hs⟩, hv, B.side_solo hs (kp _ hk) hstep hd⟩
    · obtain ⟨v, hv, rfl⟩ := mem_image.mp hu
      obtain ⟨hk, hblank, hs⟩ := mem_filter.mp hv
      obtain ⟨hi, hk⟩ := mem_mass.mp hk
      have hi' := B.inside _ hs.1
      have hp : south v ∈ pairs w h := by
        simp only [mem_rect, mem_pairs, south] at hi hi' ⊢
        omega
      have hstep : Ver (south v) v := ⟨rfl, .inl (by dsimp [south]; omega)⟩
      refine mem_filter.mpr ⟨hp, .inr ⟨hs, by rw [north_south]; exact hk⟩,
        B.side_solo hs (kp _ hk) hstep hd, ?_⟩
      simpa only [south, sub_add_cancel] using hblank

theorem Board.candidate_count (B : Board O P M w h)
    (kp : ∀ z, K z → P z) (hd : d = -1 ∨ d = 1) :
    (∑ z ∈ mass K w h, sideLoad O P d z) = ((candidates O P K w h d).card : Int) := by
  have hdis : Disjoint (ports O P K w h d north) ((ports O P K w h d south).image south) := by
    apply disjoint_left.mpr
    intro z hz h'
    have hpt := kp _ (mem_mass.mp (mem_filter.mp hz).1).2
    obtain ⟨u, hu, rfl⟩ := mem_image.mp h'
    exact (mem_filter.mp hu).2.2.2 hpt
  have hsi : Function.Injective south := by
    intro x y he
    have hh := congrArg north he
    rwa [north_south, north_south] at hh
  rw [B.port_union kp hd, card_union_of_disjoint hdis, card_image_of_injective _ hsi,
    Nat.cast_add, side_count]

theorem Board.excess_budget (B : Board O P M w h) (kp : ∀ z, K z → P z) :
    excess O P K w h =
      ((candidates O P K w h (-1)).card : Int) + (candidates O P K w h 1).card -
      ∑ z ∈ mass K w h, budget O P w h z := by
  rw [excess_as_sum, ← B.candidate_count kp (.inl rfl),
    ← B.candidate_count kp (.inr rfl)]
  simp only [budget, sum_sub_distrib, sum_add_distrib]
  omega

theorem Board.load_identity (B : Board O P M w h) (kp : ∀ z, K z → P z)
    (kn : ∀ z, K z → ∀ u, P u → Step z u → K u) :
    ((candidates O P K w h (-1)).card : Int) - (candidates O P K w h 1).card =
      ∑ z ∈ mass K w h, cornerValue O P M z := by
  rw [← B.candidate_count kp (.inl rfl), ← B.candidate_count kp (.inr rfl),
    ← sum_sub_distrib, ← B.signed_identity kn]
  exact sum_congr rfl (fun z hz => B.load_difference (kp _ (mem_mass.mp hz).2))

end Sahbi.Crossing
