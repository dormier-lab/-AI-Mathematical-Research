module

public import Sahbi.Count

@[expose] public section

namespace Sahbi

open Finset
open scoped Classical

variable {V I : Type} {R : V → V → Prop} {A : Finset V}
  {W : V → Prop} {M : V → V}

theorem unique_patch (h : uniquePerfect R A M) {f : I → V}
    (hi : Function.Injective f) (hp : ∀ i, endpoint R A (f i))
    (hc : ∀ i, M (f i) ∈ Set.range f)
    {g : I → I} (hinv : Function.Involutive g) (he : ∀ i, R (f i) (f (g i))) :
    ∀ i, M (f i) = f (g i) := by
  let N := Function.extend f (fun i => f (g i)) M
  have hon (i : I) : N (f i) = f (g i) := hi.extend_apply _ _ _
  have hoff (x : V) (hx : x ∉ Set.range f) : N x = M x :=
    Function.extend_apply' _ _ _ hx
  have hn : perfect R A N := by
    intro x hx
    by_cases hmem : x ∈ Set.range f
    · obtain ⟨i, rfl⟩ := hmem
      rw [hon, hon, hinv i]
      exact ⟨hp (g i), he i, rfl⟩
    · obtain ⟨hy, hxy, hm⟩ := h.1 x hx
      have hyout : M x ∉ Set.range f := by
        rintro ⟨j, hj⟩
        have hinside := hc j
        rw [hj, hm] at hinside
        exact hmem hinside
      rw [hoff x hmem, hoff (M x) hyout]
      exact ⟨hy, hxy, hm⟩
  intro i
  exact (h.2 N hn (f i) (hp i)).symm.trans (hon i)

structure Rungs (R : V → V → Prop) (A : Finset V) (I : Type) where
  pt : Bool × I → V
  inj : Function.Injective pt
  ends : ∀ q, endpoint R A (pt q)
  rung : ∀ q, R (pt q) (pt (!q.1, q.2))

namespace Rungs

variable (L : Rungs R A I)

def rail (i j : I) : Prop := ∀ b : Bool, R (L.pt (b, i)) (L.pt (b, j))

def outside (M : V → V) (q : Bool × I) : Prop :=
  M (L.pt q) ∉ Set.range L.pt

def flipRung (q : Bool × I) : Bool × I := (!q.1, q.2)

theorem flip_involutive : Function.Involutive (flipRung (I := I)) := by
  rintro ⟨b, i⟩
  simp [flipRung]

theorem external_exists (hm : uniquePerfect R A M) {i j : I} (hne : i ≠ j)
    (hij : L.rail i j) (hs : ∀ {x y}, R x y → R y x) :
    ∃ q, L.outside M q := by
  by_contra hn
  have hc (q) : M (L.pt q) ∈ Set.range L.pt := by
    by_contra hx
    exact hn ⟨q, hx⟩
  have hr := unique_patch hm L.inj L.ends hc flip_involutive L.rung
  let g : Bool × I → Bool × I := fun q =>
    if q.2 = i then (q.1, j) else if q.2 = j then (q.1, i) else flipRung q
  have hgi : Function.Involutive g := by
    rintro ⟨b, k⟩
    by_cases hi : k = i
    · subst k
      simp [g, Ne.symm hne]
    by_cases hj : k = j
    · subst k
      simp [g, Ne.symm hne]
    · simp [g, flipRung, hi, hj]
  have hge (q) : R (L.pt q) (L.pt (g q)) := by
    obtain ⟨b, k⟩ := q
    by_cases hi : k = i
    · subst k
      simpa [g] using hij b
    by_cases hj : k = j
    · subst k
      simpa [g, Ne.symm hne] using hs (hij b)
    · simpa [g, flipRung, hi, hj] using L.rung (b, k)
  have hg := unique_patch hm L.inj L.ends hc hgi hge
  have he := L.inj ((hr (false, i)).symm.trans (hg (false, i)))
  simp [g, flipRung] at he

theorem opposite_external [Fintype I] (hm : perfect R A M)
    (hb : bipartition R W) {q : Bool × I} (hq : L.outside M q)
    (hw : W (L.pt q)) :
    ∃ t, L.outside M t ∧ ¬ W (L.pt t) := by
  let S := (univ : Finset (Bool × I)).image L.pt
  have memS (x) : x ∈ S ↔ x ∈ Set.range L.pt := by
    simp [S, Set.mem_range]
  have hp (x) (hx : x ∈ S) : endpoint R A x := by
    obtain ⟨i, rfl⟩ := (memS x).mp hx
    exact L.ends i
  let B := S.filter (fun x => ¬ W x)
  let C := S.filter W
  let g := Function.extend L.pt (fun i => L.pt (flipRung i)) id
  have hg (i) : g (L.pt i) = L.pt (flipRung i) := L.inj.extend_apply _ _ _
  have hg' (x) (hx : x ∈ S) : g x ∈ S ∧ R x (g x) ∧ g (g x) = x := by
    obtain ⟨i, rfl⟩ := (memS x).mp hx
    rw [hg, hg, flip_involutive i]
    exact ⟨(memS _).mpr ⟨_, rfl⟩, L.rung i, rfl⟩
  have hsub : C.image g ⊆ B := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    obtain ⟨hx, hxw⟩ := mem_filter.mp hx
    obtain ⟨hmem, hedge, _⟩ := hg' x hx
    exact mem_filter.mpr ⟨hmem, (hb hedge).mp hxw⟩
  have hgi : Set.InjOn g ↑C := by
    intro x hx y hy he
    have h1 := (hg' x (mem_filter.mp hx).1).2.2
    have h2 := (hg' y (mem_filter.mp hy).1).2.2
    exact h1.symm.trans ((congrArg g he).trans h2)
  have hle := card_le_card hsub
  rw [card_image_of_injOn hgi] at hle
  by_contra hn
  have hmi : Set.InjOn M ↑B := by
    intro x hx y hy he
    have h1 := (hm x (hp x (mem_filter.mp hx).1)).2.2
    have h2 := (hm y (hp y (mem_filter.mp hy).1)).2.2
    exact h1.symm.trans ((congrArg M he).trans h2)
  have hlt : B.image M ⊂ C := by
    constructor
    · intro y hy
      obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
      obtain ⟨hx, hxw⟩ := mem_filter.mp hx
      obtain ⟨i, rfl⟩ := (memS x).mp hx
      have hmem : M (L.pt i) ∈ Set.range L.pt := by
        by_contra hn'
        exact hn ⟨i, hn', hxw⟩
      have hedge := (hm (L.pt i) (L.ends i)).2.1
      exact mem_filter.mpr ⟨(memS _).mpr hmem, not_not.mp (mt (hb hedge).mpr hxw)⟩
    · intro hh
      have hmem : L.pt q ∈ C := mem_filter.mpr ⟨(memS _).mpr ⟨q, rfl⟩, hw⟩
      obtain ⟨x, hx, he⟩ := mem_image.mp (hh hmem)
      have hxS := (mem_filter.mp hx).1
      have h2 := (hm x (hp x hxS)).2.2
      rw [he] at h2
      exact hq (h2.symm ▸ (memS _).mp hxS)
  have hbad := card_lt_card hlt
  rw [card_image_of_injOn hmi] at hbad
  exact (Nat.not_lt_of_ge hle) hbad

theorem second_external [Fintype I] (hm : perfect R A M)
    (hb : bipartition R W) {q : Bool × I} (hq : L.outside M q) :
    ∃ t, L.outside M t ∧ (W (L.pt t) ↔ ¬ W (L.pt q)) := by
  by_cases hw : W (L.pt q)
  · obtain ⟨t, ht, htw⟩ := L.opposite_external hm hb hq hw
    exact ⟨t, ht, iff_of_false htw (not_not.mpr hw)⟩
  · obtain ⟨t, ht, htw⟩ :=
      L.opposite_external (W := fun x => ¬ W x) hm (bipartition_not (R := R) (W := W) hb) hq hw
    exact ⟨t, ht, iff_of_true (not_not.mp htw) hw⟩

end Rungs
end Sahbi
