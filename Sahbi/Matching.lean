module

public import Sahbi.Degrees

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {V : Type} {k m n : ℕ} {R : V → V → Prop} {A B : Finset V}
  {c : V → Fin k} {v w : V} {W : V → Prop} {N : V → V}

def endpoint (R : V → V → Prop) (A : Finset V) (x : V) : Prop :=
  x ∈ A ∧ (A.filter (R x)).card = 3

def perfect (R : V → V → Prop) (A : Finset V) (N : V → V) : Prop :=
  ∀ x, endpoint R A x → endpoint R A (N x) ∧ R x (N x) ∧ N (N x) = x

def uniquePerfect (R : V → V → Prop) (A : Finset V) (M : V → V) : Prop :=
  perfect R A M ∧ ∀ N, perfect R A N → ∀ x, endpoint R A x → N x = M x

def leastSupport (R : V → V → Prop) (A : Finset V) (c : V → Fin k) : Prop :=
  feasible R A c ∧ ∀ B ⊆ A, feasible R B c → A.card ≤ B.card

def bipartition (R : V → V → Prop) (W : V → Prop) : Prop :=
  ∀ {x y}, R x y → (W x ↔ ¬ W y)

theorem minimum_support (hir : ∀ v, ¬ R v v) (hd : DegBound R 4)
    (h : k ∈ Colors R) :
    ∃ (T : Finset V) (c : V → Fin k), leastSupport R T c := by
  obtain ⟨A, c, ha⟩ := feasible_of_coloring hir hd h
  let F := A.powerset.filter (fun T => feasible R T c)
  have hF : F.Nonempty := ⟨A, mem_filter.mpr ⟨mem_powerset.mpr (Subset.rfl), ha⟩⟩
  obtain ⟨T, ht, hm⟩ := F.exists_min_image card hF
  obtain ⟨hsub, hT⟩ := mem_filter.mp ht
  refine ⟨T, c, hT, ?_⟩
  intro B hB hb
  exact hm B (mem_filter.mpr ⟨mem_powerset.mpr (hB.trans (mem_powerset.mp hsub)), hb⟩)

theorem endpoint_of_pair (hir : ∀ v, ¬ R v v) (h : reduced R A c)
    (hv : v ∈ A) (hw : w ∈ A) (hr : R v w) (hc : c w = c v) :
    endpoint R A v := by
  rcases h.2 v hv with hh | hh
  · have he := hh.2 w hw hc
    exact (hir v (he ▸ hr)).elim
  · exact ⟨hv, hh.1⟩

theorem mate_unique (hir : ∀ v, ¬ R v v) (hs : ∀ {x y}, R x y → R y x)
    (h : reduced R A c) (hv : endpoint R A v) :
    ∃! w, endpoint R A w ∧ R v w ∧ c w = c v := by
  rcases h.2 v hv.1 with hh | ⟨_, w, hw, hr, hc, hu⟩
  · have h1 := hh.1
    have h3 := hv.2
    omega
  · refine ⟨w, ⟨endpoint_of_pair hir h hw hv.1 (hs hr) hc.symm, hr, hc⟩, ?_⟩
    rintro z ⟨hz, hrz, hcz⟩
    exact (hu z hz.1 hcz).resolve_left (fun he => hir v (he ▸ hrz))

theorem perfect_exists (hir : ∀ v, ¬ R v v) (hs : ∀ {x y}, R x y → R y x)
    (h : reduced R A c) :
    ∃ M, perfect R A M ∧ ∀ x, endpoint R A x → c (M x) = c x := by
  let M : V → V := fun x =>
    if hx : endpoint R A x then Classical.choose (mate_unique hir hs h hx).exists else x
  have spec (x : V) (hx : endpoint R A x) :
      endpoint R A (M x) ∧ R x (M x) ∧ c (M x) = c x := by
    dsimp only [M]
    rw [dite_eq_left hx]
    exact Classical.choose_spec (mate_unique hir hs h hx).exists
  refine ⟨M, ?_, fun x hx => (spec x hx).2.2⟩
  intro x hx
  obtain ⟨hy, hr, hc⟩ := spec x hx
  exact ⟨hy, hr, (mate_unique hir hs h hy).unique (spec (M x) hy) ⟨hx, hs hr, hc.symm⟩⟩

noncomputable def kept (R : V → V → Prop) (A : Finset V)
    (c : V → Fin k) (W : V → Prop) (N : V → V) : Finset V :=
  A.filter (fun x => endpoint R A x → W x → c (N x) = c x)

theorem diff_drops (hsub : B ⊆ A) (hw : w ∈ A) (hnot : w ∉ B)
    (hr : R v w) (hc : c w ≠ c v) :
    different R B c v < different R A c v := by
  apply card_lt_card
  refine ⟨filter_subset_filter _ hsub, ?_⟩
  intro hh
  exact hnot (mem_filter.mp (hh (mem_filter.mpr ⟨hw, hr, hc⟩))).1

theorem kept_hits (hir : ∀ v, ¬ R v v) (hs : ∀ {x y}, R x y → R y x)
    (h : reduced R A c) (hb : bipartition R W) (N : V → V) :
    hits (kept R A c W N) c := by
  intro i
  obtain ⟨x, hx, hc⟩ := h.1 i
  by_cases hkeep : x ∈ kept R A c W N
  · exact ⟨x, hkeep, hc⟩
  have hp : endpoint R A x := by
    by_contra hn
    exact hkeep (mem_filter.mpr ⟨hx, fun hp => (hn hp).elim⟩)
  have hW : W x := by
    by_contra hn
    exact hkeep (mem_filter.mpr ⟨hx, fun _ hw => (hn hw).elim⟩)
  obtain ⟨y, hy, hr, hcy⟩ := (mate_unique hir hs h hp).exists
  exact ⟨y, mem_filter.mpr ⟨hy.1, fun _ hw => ((hb hr).mp hW hw).elim⟩, hcy.trans hc⟩

theorem kept_feasible (hir : ∀ v, ¬ R v v) (hs : ∀ {x y}, R x y → R y x)
    (h : reduced R A c) (ha : feasible R A c) (hb : bipartition R W)
    (hn : perfect R A N) : feasible R (kept R A c W N) c := by
  let B := kept R A c W N
  have hsub : B ⊆ A := filter_subset _ _
  refine ⟨kept_hits hir hs h hb N, ?_⟩
  intro x hx
  have hxa := hsub hx
  have hd := different_mono hsub R c x
  rcases ha.2 x hxa with h1 | ⟨h2, w, hw, hr, hc⟩
  · exact Or.inl (hd.trans h1)
  by_cases hwB : w ∈ B
  · exact Or.inr ⟨hd.trans h2, w, hwB, hr, hc⟩
  have hwhite : W w := by
    by_contra hnw
    exact hwB (mem_filter.mpr ⟨hw, fun _ hw' => (hnw hw').elim⟩)
  have hp := endpoint_of_pair hir h hxa hw hr hc
  obtain ⟨hy, hxy, hinv⟩ := hn x hp
  have hyw : W (N x) := (hb (hs hxy)).mpr ((hb (hs hr)).mp hwhite)
  by_cases he : c (N x) = c x
  · have hyB : N x ∈ B := mem_filter.mpr ⟨hy.1, fun _ _ => by rw [hinv, he]⟩
    exact Or.inr ⟨hd.trans h2, N x, hyB, hxy, he⟩
  · have hyn : N x ∉ B := by
      intro hyB
      have hh := (mem_filter.mp hyB).2 hy hyw
      rw [hinv] at hh
      exact he hh.symm
    have hlt := diff_drops hsub hy.1 hyn hxy he
    exact Or.inl (show different R B c x ≤ 1 by omega)

theorem every_match_monochrome (hir : ∀ v, ¬ R v v)
    (hs : ∀ {x y}, R x y → R y x)
    (h : leastSupport R A c) (hb : bipartition R W) (hn : perfect R A N) :
    ∀ x, endpoint R A x → c (N x) = c x := by
  have hr := reduce_minimum hir hs h.1 h.2
  have hf := kept_feasible hir hs hr h.1 hb hn
  have hsub : kept R A c W N ⊆ A := filter_subset _ _
  have heq := eq_of_subset_of_card_le hsub (h.2 _ hsub hf)
  have hw (x : V) (hx : endpoint R A x) (hW : W x) : c (N x) = c x := by
    have hxB : x ∈ kept R A c W N := by rw [heq]; exact hx.1
    exact (mem_filter.mp hxB).2 hx hW
  intro x hx
  by_cases hW : W x
  · exact hw x hx hW
  obtain ⟨hy, hxy, hinv⟩ := hn x hx
  have he := hw (N x) hy ((hb (hs hxy)).mpr hW)
  rw [hinv] at he
  exact he.symm

theorem unique_of_minimum (hir : ∀ v, ¬ R v v)
    (hs : ∀ {x y}, R x y → R y x) (h : leastSupport R A c)
    (hb : bipartition R W) : ∃ M, uniquePerfect R A M := by
  have hr := reduce_minimum hir hs h.1 h.2
  obtain ⟨M, hm, hc⟩ := perfect_exists hir hs hr
  refine ⟨M, hm, ?_⟩
  intro N hn x hx
  have he := every_match_monochrome hir hs h hb hn x hx
  exact (mate_unique hir hs hr hx).unique
    ⟨(hn x hx).1, (hn x hx).2.1, he⟩ ⟨(hm x hx).1, (hm x hx).2.1, hc x hx⟩

def white (v : Grid m n) : Prop := (v.1.val + v.2.val) % 2 = 0

theorem checkerboard : bipartition (@Adj m n) white := by
  intro x y h
  unfold white
  rcases h with ⟨he, h⟩ | ⟨he, h⟩
  · rw [he]
    omega
  · rw [he]
    omega

theorem grid_unique_reduction (h : k ∈ Colors (@Adj m n)) :
    ∃ (A : Finset (Grid m n)) (c : Grid m n → Fin k) (M : Grid m n → Grid m n),
      reduced Adj A c ∧ uniquePerfect Adj A M := by
  obtain ⟨A, c, ha⟩ := minimum_support adj_irrefl grid_degree h
  obtain ⟨M, hm⟩ := unique_of_minimum adj_irrefl adj_symm ha checkerboard
  exact ⟨A, c, M, reduce_minimum adj_irrefl adj_symm ha.1 ha.2, hm⟩

end Sahbi
