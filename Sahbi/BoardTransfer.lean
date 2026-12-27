module

public import Sahbi.Board

@[expose] public section

/- A change of coordinates transports induced degrees, endpoints and
   unique matchings. The extension off the image plays no role. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {V W : Type} {R : V → V → Prop} {T : W → W → Prop}
  {A : Finset V} {D : Finset W} {f : V → W} {g : V → V} {k : W → W}

private theorem map_endpoint
    (hi : Function.Injective f) (hr : ∀ u v, T (f u) (f v) ↔ R u v)
    (hd : ∀ z, z ∈ D ↔ ∃ u ∈ A, f u = z) (u : V) :
    endpoint T D (f u) ↔ endpoint R A u := by
  have he (v : V) : f v ∈ D ↔ v ∈ A := by
    constructor
    · intro h
      obtain ⟨x, hx, e⟩ := (hd _).mp h
      exact hi e ▸ hx
    · exact fun h => (hd _).mpr ⟨v, h, rfl⟩
  have hc : (A.filter (R u)).card = (D.filter (T (f u))).card := by
    refine card_bij (fun v _ => f v) ?_ (fun _ _ _ _ e => hi e) ?_
    · intro v hv
      obtain ⟨ha, he'⟩ := mem_filter.mp hv
      exact mem_filter.mpr ⟨(he v).mpr ha, (hr u v).mpr he'⟩
    · intro z hz
      obtain ⟨hz, ht⟩ := mem_filter.mp hz
      obtain ⟨v, hv, rfl⟩ := (hd z).mp hz
      exact ⟨v, mem_filter.mpr ⟨hv, (hr u v).mp ht⟩, rfl⟩
  unfold endpoint
  rw [he, hc]

private theorem map_matching
    (hi : Function.Injective f) (hr : ∀ u v, T (f u) (f v) ↔ R u v)
    (hd : ∀ z, z ∈ D ↔ ∃ u ∈ A, f u = z)
    (hk : ∀ u, k (f u) = f (g u)) (hg : uniquePerfect R A g) :
    uniquePerfect T D k := by
  have he := map_endpoint hi hr hd
  constructor
  · intro z hz
    obtain ⟨u, _, rfl⟩ := (hd z).mp hz.1
    obtain ⟨hv, hu, e⟩ := hg.1 u ((he u).mp hz)
    rw [hk, hk, e]
    exact ⟨(he _).mpr hv, (hr _ _).mpr hu, rfl⟩
  · intro N hN z hz
    obtain ⟨u, _, rfl⟩ := (hd z).mp hz.1
    have hex (x : V) : ∃ y : V, endpoint R A x → f y = N (f x) := by
      by_cases hx : endpoint R A x
      · obtain ⟨y, _, ey⟩ := (hd _).mp (hN _ ((he x).mpr hx)).1.1
        exact ⟨y, fun _ => ey⟩
      · exact ⟨x, fun h => (hx h).elim⟩
    obtain ⟨L, hL⟩ := Classical.axiomOfChoice hex
    have hl : perfect R A L := by
      intro x hx
      obtain ⟨hy, hxy, e⟩ := hN _ ((he x).mpr hx)
      have hy' : endpoint R A (L x) := (he _).mp (by rw [hL x hx]; exact hy)
      refine ⟨hy', (hr _ _).mp ?_, hi ?_⟩
      · rw [hL x hx]
        exact hxy
      · rw [hL _ hy', hL _ hx, e]
    have hu := (he u).mp hz
    rw [hk, ← hL u hu, hg.2 L hl u hu]

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}

private theorem flip_mem (O : Point → Prop) (w h : Int) (z : Point) :
    z ∈ mass (flipSet O) h w ↔ ∃ u ∈ mass O w h, u.swap = z := by
  constructor
  · intro hz
    obtain ⟨hr, ho⟩ := mem_mass.mp hz
    exact ⟨z.swap, mem_mass.mpr ⟨mem_rect.mpr (mem_rect.mp hr).symm, ho⟩, rfl⟩
  · rintro ⟨u, hu, rfl⟩
    obtain ⟨hr, ho⟩ := mem_mass.mp hu
    exact mem_mass.mpr ⟨mem_rect.mpr (mem_rect.mp hr).symm, ho⟩

theorem Board.flip (B : Board O P M w h) :
    Board (flipSet O) (flipSet P) (fun z => (M z.swap).swap) h w := by
  have hr (u v : Point) : Step u.swap v.swap ↔ Step u v :=
    ⟨fun h => h.swap, Step.swap⟩
  have hd := flip_mem O w h
  refine ⟨?_, fun z hz => B.sub z.swap hz, B.solo.flip, ?_, ?_, ?_⟩
  · exact fun z hz => mem_rect.mpr (mem_rect.mp (B.inside z.swap hz)).symm
  · intro z hz
    have he := B.triple z.swap hz
    change bit (O (south z.swap)) + bit (O (north z.swap)) +
      bit (O (west z.swap)) + bit (O (east z.swap)) = 3
    omega
  · intro z
    exact (B.ends z.swap).trans (map_endpoint Prod.swap_injective hr hd z.swap).symm
  · exact map_matching Prod.swap_injective hr hd (fun _ => rfl) B.matching

private theorem dir_count (hin : ∀ z, O z → z ∈ rect w h)
    (z : Point) (hz : endpoint Step (mass O w h) z) :
    bit (O (west z)) + bit (O (east z)) + bit (O (south z)) + bit (O (north z)) = 3 := by
  let U : Finset Point := {west z, east z, south z, north z}
  have eq : (mass O w h).filter (Step z) = U.filter O := by
    ext v
    simp only [U, mem_filter, mem_mass, mem_insert, mem_singleton]
    constructor
    · exact fun hv => ⟨step_dirs hv.2, hv.1.2⟩
    · rintro ⟨h, ho⟩
      refine ⟨⟨hin v ho, ho⟩, ?_⟩
      rcases h with rfl | rfl | rfl | rfl
      · exact step_west _
      · exact step_east _
      · exact step_south _
      · exact step_north _
  have hs : (∑ v ∈ U, bit (O v)) = 3 := by
    unfold bit
    rw [sum_boole, ← eq, hz.2]
    rfl
  have h₁ : west z ∉ ({east z, south z, north z} : Finset Point) := by
    simp only [mem_insert, mem_singleton, Prod.ext_iff, west, east, south, north]
    omega
  have h₂ : east z ∉ ({south z, north z} : Finset Point) := by
    simp only [mem_insert, mem_singleton, Prod.ext_iff, east, south, north]
    omega
  have h₃ : south z ∉ ({north z} : Finset Point) := by
    simp only [mem_singleton, Prod.ext_iff, south, north]
    omega
  unfold U at hs
  rw [sum_insert h₁, sum_insert h₂, sum_insert h₃, sum_singleton] at hs
  omega

variable {m n : Nat} {S : Finset (Grid m n)} {F : Grid m n → Grid m n}

noncomputable def liftMate (F : Grid m n → Grid m n) : Point → Point :=
  Function.extend coord (fun u => coord (F u)) id

theorem liftMate_apply (F : Grid m n → Grid m n) (u : Grid m n) :
    liftMate F (coord u) = coord (F u) := by
  have hi : Function.Injective (@coord m n) := fun _ _ e => coord_inj e
  exact hi.extend_apply _ _ u

theorem board_lift (hc : controlled Adj S) (hu : uniquePerfect Adj S F) :
    Board (liftSet S) (liftEnds S) (liftMate F) n m := by
  have hi : Function.Injective (@coord m n) := fun _ _ e => coord_inj e
  have hr (u v : Grid m n) : Step (coord u) (coord v) ↔ Adj u v := coord_step
  have hd (z : Point) : z ∈ mass (liftSet S) n m ↔ ∃ u ∈ S, coord u = z :=
    ⟨fun h => (mem_mass.mp h).2, fun h => mem_mass.mpr ⟨liftSet_in _ _ h, h⟩⟩
  have he (z) : liftEnds S z ↔ endpoint Step (mass (liftSet S) n m) z := by
    constructor
    · rintro ⟨u, h, rfl⟩
      exact (map_endpoint hi hr hd u).mpr h
    · intro h
      obtain ⟨u, _, rfl⟩ := (hd z).mp h.1
      exact ⟨u, (map_endpoint hi hr hd u).mp h, rfl⟩
  exact ⟨liftSet_in S, liftEnds_sub S, lift_single_restrict hc,
    fun z hz => dir_count (liftSet_in S) z ((he z).mp hz), he,
    map_matching hi hr hd (liftMate_apply F) hu⟩

end Sahbi.Crossing
