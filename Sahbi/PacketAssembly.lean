module

public import Sahbi.Incidences

@[expose] public section

/- Turn the actual vertical grid pairs into packets. An inactive component
   retains its signed excess, but need not supply any port. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

def Solo (O P : Point → Prop) : Prop :=
  ∀ z, Single O P z → ∀ u v, O u → O v → Step z u → Step z v → u = v

def PT (O P K : Point → Prop) (u : Point) : Prop :=
  (K u ∧ Single O P (north u)) ∨ (Single O P u ∧ K (north u))

noncomputable def candidates (O P K : Point → Prop) (w h d : Int) : Finset Point :=
  (pairs w h).filter (fun u => PT O P K u ∧ EmptyPair O (u.1+d) u.2)

def Quota (O P K : Point → Prop) (w h : Int) : Prop :=
  excess O P K w h ≤ 2 * ((candidates O P K w h (-1)).card : Int) ∧
  excess O P K w h ≤ 2 * ((candidates O P K w h 1).card : Int)

def Active {ι : Type} {P : Point → Prop} (O : Point → Prop) (C : Blocks P ι)
    (w h : Int) (z : Point) : Prop :=
  ∃ i ∈ C.keys, 0 < excess O P (C.mem i) w h ∧ C.mem i z

noncomputable def blanks (O : Point → Prop) (w h : Int) : Finset Point :=
  (pairs w h).filter (BB O)

variable {ι : Type} {O P K A B : Point → Prop} {w h : Int} {u v : Point}

theorem Solo.flip (hs : Solo O P) : Solo (flipSet O) (flipSet P) := by
  intro z hz u v hu hv h₁ h₂
  exact Prod.swap_inj.mp (hs z.swap hz u.swap v.swap hu hv h₁.swap h₂.swap)

theorem covered (O : Point → Prop) (w h : Int) : CountsBlanks O w h (blanks O w h) := by
  intro x y hx hx' hy hy' hb
  exact mem_filter.mpr ⟨mem_pairs.mpr ⟨⟨hx,hx'⟩, hy, hy'⟩, hb⟩

private theorem tt_vacant (hs : Solo O P) (ht : TT O P u) (d : Int)
    (hd : d = -1 ∨ d = 1) : EmptyPair O (u.1+d) u.2 := by
  have hn : Step u (north u) := Or.inr ⟨rfl, Or.inl rfl⟩
  have hh (t : Point) : Step t (t.1+d,t.2) := Or.inl ⟨rfl, by dsimp; omega⟩
  constructor
  · intro ho
    have e := hs u ht.1 _ _ ht.2.1 ho hn (hh u)
    have h := congrArg Prod.snd e
    dsimp [north] at h
    omega
  · intro ho
    have e := hs (north u) ht.2 _ _ ht.1.1 ho hn.symm (hh (north u))
    have h := congrArg Prod.snd e
    dsimp [north] at h
    omega

private theorem tt_packet (hs : Solo O P) (ho : ∀ z, P z → O z)
    (hb : ∀ z, B z → P z) (hu : u ∈ pairs w h) (ht : TT O P u) :
    ∃ p : Packet O A B w h (blanks O w h),
      p.weight = 2 ∧ ∀ z ∈ p.support, u = z := by
  obtain ⟨hx, hy, hy'⟩ := mem_pairs.mp hu
  have hp : Port B h u.1 u.2 := ⟨hy, hy', fun hf => ht.1.2 (hb _ hf.1)⟩
  have hf : Full O u.1 u.2 := ⟨ht.1.1, ht.2.1⟩
  have hb' : ∀ z, B z → O z := fun z hz => ho z (hb z hz)
  have hl := canLeft_of_vacancy hb' (covered O w h) hx hp hf
    (by simpa only [sub_eq_add_neg] using tt_vacant hs ht (-1) (Or.inl rfl))
  have hr := canRight_of_vacancy hb' (covered O w h) hx hp hf
    (tt_vacant hs ht 1 (Or.inr rfl))
  refine ⟨Packet.tt hl hr, rfl, ?_⟩
  intro z hz
  simpa [Packet.support, Packet.tt, eq_comm] using hz

private theorem pt_info (ho : ∀ z, P z → O z) (hb : ∀ z, B z → P z)
    (hk : ∀ z, K z → P z) (hu : u ∈ pairs w h) (ht : PT O P K u) :
    Port B h u.1 u.2 ∧ Full O u.1 u.2 ∧ ∃ a, Touches u a ∧ K a := by
  obtain ⟨_, hy, hy'⟩ := mem_pairs.mp hu
  rcases ht with ⟨hu, ht⟩ | ⟨ht, hu⟩
  · exact ⟨⟨hy, hy', fun hf => ht.2 (hb _ hf.2)⟩,
      ⟨ho _ (hk _ hu), ht.1⟩, u, Or.inl rfl, hu⟩
  · exact ⟨⟨hy, hy', fun hf => ht.2 (hb _ hf.1)⟩,
      ⟨ht.1, ho _ (hk _ hu)⟩, north u, Or.inr rfl, hu⟩

private theorem block_packet (C : Blocks P ι) (i : ι) (hi : i ∈ C.keys)
    (ho : ∀ z, P z → O z) (hb : ∀ z, B z → P z)
    (hq : Quota O P (C.mem i) w h) :
    ∃ p : Packet O (Active O C w h) B w h (blanks O w h),
      p.weight = excess O P (C.mem i) w h ∧ ∀ z ∈ p.support, PT O P (C.mem i) z := by
  by_cases he : 0 < excess O P (C.mem i) w h
  · have hb' : ∀ z, B z → O z := fun z hz => ho z (hb z hz)
    have ha : ∀ z, C.mem i z → Active O C w h z :=
      fun z hz => ⟨i, hi, he, hz⟩
    have hl : ∀ z ∈ candidates O P (C.mem i) w h (-1),
        CanLeft O B h (blanks O w h) z := by
      intro z hz
      obtain ⟨hu, ht, hv⟩ := mem_filter.mp hz
      obtain ⟨hp, hf, _⟩ := pt_info ho hb (C.sub i hi) hu ht
      exact canLeft_of_vacancy hb' (covered O w h) (mem_pairs.mp hu).1 hp hf
        (by simpa only [sub_eq_add_neg] using hv)
    have hr : ∀ z ∈ candidates O P (C.mem i) w h 1,
        CanRight O B w h (blanks O w h) z := by
      intro z hz
      obtain ⟨hu, ht, hv⟩ := mem_filter.mp hz
      obtain ⟨hp, hf, _⟩ := pt_info ho hb (C.sub i hi) hu ht
      exact canRight_of_vacancy hb' (covered O w h) (mem_pairs.mp hu).1 hp hf hv
    have hc : ∀ u ∈ candidates O P (C.mem i) w h (-1),
        ∀ v ∈ candidates O P (C.mem i) w h 1,
        ∃ a b, Touches u a ∧ Touches v b ∧ Walk (Active O C w h) a b := by
      intro u hu v hv
      obtain ⟨hu, ht, _⟩ := mem_filter.mp hu
      obtain ⟨hv, hs, _⟩ := mem_filter.mp hv
      obtain ⟨_, _, a, hta, ha'⟩ := pt_info ho hb (C.sub i hi) hu ht
      obtain ⟨_, _, b, htb, hb''⟩ := pt_info ho hb (C.sub i hi) hv hs
      exact ⟨a, b, hta, htb, (C.path i hi a b ha' hb'').mono ha⟩
    refine ⟨Packet.component _ _ _ hl hr hc hq.1 hq.2, rfl, ?_⟩
    intro z hz
    rcases mem_union.mp hz with hz | hz <;> exact (mem_filter.mp hz).2.1
  · refine ⟨Packet.inactive _ (Int.not_lt.mp he), rfl, ?_⟩
    simp [Packet.inactive, Packet.support]

noncomputable def repeats (O P : Point → Prop) (w h : Int) : Finset Point :=
  (pairs w h).filter (TT O P)

private abbrev Label (O : Point → Prop) {P : Point → Prop} (C : Blocks P ι) (w h : Int) :=
  (↥(repeats O P w h)) ⊕ (↥C.keys)

private noncomputable def charge (C : Blocks P ι) (O : Point → Prop) (w h : Int) :
    Label O C w h → Int :=
  Sum.elim (fun _ => 2) (fun i => excess O P (C.mem i.val) w h)

private def owns (C : Blocks P ι) (O : Point → Prop) (w h : Int) :
    Label O C w h → Point → Prop :=
  Sum.elim (fun u z => u.val = z) (fun i => PT O P (C.mem i.val))

private theorem tt_not_pt (hk : ∀ z, K z → P z) (ht : TT O P u) (hp : PT O P K u) :
    False := by
  rcases hp with hp | hp
  · exact ht.1.2 (hk _ hp.1)
  · exact ht.2.2 (hk _ hp.2)

private theorem owns_unique (C : Blocks P ι) (x y : Label O C w h) (z : Point)
    (hx : owns C O w h x z) (hy : owns C O w h y z) : x = y := by
  rcases x with u | i <;> rcases y with v | j
  · exact congrArg Sum.inl (Subtype.ext (hx.trans hy.symm))
  · change u.val = z at hx
    subst z
    exact False.elim (tt_not_pt (C.sub _ j.property) (mem_filter.mp u.property).2 hy)
  · change v.val = z at hy
    subst z
    exact False.elim (tt_not_pt (C.sub _ i.property) (mem_filter.mp v.property).2 hx)
  · apply congrArg Sum.inr
    apply Subtype.ext
    rcases hx with ⟨hl, hr⟩ | ⟨hl, hr⟩ <;> rcases hy with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · exact C.unique _ i.property _ j.property _ hl h₁
    · exact False.elim (hr.2 (C.sub _ j.property _ h₂))
    · exact False.elim (hl.2 (C.sub _ j.property _ h₁))
    · exact C.unique _ i.property _ j.property _ hr h₂

private theorem packet_exists (C : Blocks P ι) (hs : Solo O P) (ho : ∀ z, P z → O z)
    (hb : ∀ z, B z → P z) (hq : ∀ i ∈ C.keys, Quota O P (C.mem i) w h)
    (l : Label O C w h) :
    ∃ p : Packet O (Active O C w h) B w h (blanks O w h),
      p.weight = charge C O w h l ∧ ∀ z ∈ p.support, owns C O w h l z := by
  rcases l with u | i
  · obtain ⟨hu, ht⟩ := mem_filter.mp u.property
    exact tt_packet hs ho hb hu ht
  · exact block_packet C i.val i.property ho hb (hq _ i.property)

private theorem packets_sum (C : Blocks P ι) (O : Point → Prop) (w h : Int) :
    (∑ l ∈ (repeats O P w h).attach.disjSum C.keys.attach, charge C O w h l) =
      2 * ((repeats O P w h).card : Int) +
      ∑ i ∈ C.keys, excess O P (C.mem i) w h := by
  rw [sum_disjSum]
  change (∑ _ ∈ (repeats O P w h).attach, (2:Int)) +
    (∑ i ∈ C.keys.attach, excess O P (C.mem i.val) w h) = _
  rw [sum_const, nsmul_eq_mul, card_attach, Int.mul_comm,
    sum_attach C.keys (fun i => excess O P (C.mem i) w h)]

theorem assemble (C : Blocks P ι) (hh : 1 ≤ h) (hs : Solo O P)
    (ho : ∀ z, P z → O z) (hb : ∀ z, B z → P z)
    (hq : ∀ i ∈ C.keys, Quota O P (C.mem i) w h) :
    Supplies O (Active O C w h) B w h
      (2 * total O P w h - line O P w 0 - line O P w (h-1)) := by
  let I := (repeats O P w h).attach.disjSum C.keys.attach
  let f := fun l => Classical.choose (packet_exists C hs ho hb hq l)
  have spec : ∀ l, (f l).weight = charge C O w h l ∧
      ∀ z ∈ (f l).support, owns C O w h l z :=
    fun l => Classical.choose_spec (packet_exists C hs ho hb hq l)
  refine ⟨blanks O w h, Label O C w h, I, f, ?_, ?_⟩
  · intro l _ r _ hne
    refine disjoint_left.mpr ?_
    intro z hzl hzr
    exact hne (owns_unique C l r z ((spec l).2 z hzl) ((spec r).2 z hzr))
  · have eq : (∑ i ∈ I, (f i).weight) = ∑ i ∈ I, charge C O w h i :=
      sum_congr rfl (fun i _ => (spec i).1)
    rw [eq, packets_sum C O w h, incidence_identity C ho w hh]
    unfold repeats blanks
    omega

/-- The remaining component obligations: one nonpositive direction and the
    two signed port quotas. No routings or global inequalities are assumed. -/
def LocalBudgets (O P K : Point → Prop) (w h : Int) : Prop :=
  (excess O P K w h ≤ 0 ∨ excess (flipSet O) (flipSet P) (flipSet K) h w ≤ 0) ∧
  Quota O P K w h ∧ Quota (flipSet O) (flipSet P) (flipSet K) h w

theorem active_sub (C : Blocks P ι) (O : Point → Prop) (w h : Int) :
    ∀ z, Active O C w h z → P z := by
  rintro z ⟨i, hi, _, hz⟩
  exact C.sub i hi z hz

theorem active_disjoint (C : Blocks P ι)
    (hb : ∀ i ∈ C.keys, LocalBudgets O P (C.mem i) w h) :
    ∀ z, Active O C w h z → ¬ flipSet (Active (flipSet O) C.flip h w) z := by
  rintro z ⟨i, hi, h₁, hi'⟩ ⟨j, hj, h₂, hj'⟩
  have he : i = j := C.unique i hi j hj z hi' hj'
  subst j
  rcases (hb i hi).1 with h | h
  · exact Int.not_lt.mpr h h₁
  · exact Int.not_lt.mpr h h₂

/-- On any nonempty finite rectangle the pointwise component obligations
    imply the global alternative, with row and column boundaries counted
    in the original rectangle. -/
theorem board_alternative (C : Blocks P ι) (hw : 1 ≤ w) (hh : 1 ≤ h)
    (hs : Solo O P) (ho : ∀ z, P z → O z) (hp : ∀ z, P z → z ∈ rect w h)
    (hb : ∀ i ∈ C.keys, LocalBudgets O P (C.mem i) w h) :
    2 * total O P w h ≤ line O P w 0 + line O P w (h-1) ∨
    2 * total O P w h ≤ line (flipSet O) (flipSet P) h 0 +
      line (flipSet O) (flipSet P) h (w-1) := by
  let A := Active O C w h
  let B := flipSet (Active (flipSet O) C.flip h w)
  have ha : ∀ z, A z → P z := active_sub C O w h
  have hb' : ∀ z, B z → P z := fun z hz => active_sub C.flip (flipSet O) h w z.swap hz
  have ht : InHeight A h := fun z hz => (mem_rect.mp (hp z (ha z hz))).2
  have hu : InHeight (flipSet B) w :=
    fun z hz => (mem_rect.mp (hp z.swap (hb' z.swap hz))).1
  have sh := assemble C hh hs ho hb' (fun i hi => (hb i hi).2.1)
  have sv := assemble C.flip hw hs.flip (fun z hz => ho z.swap hz)
    (B := flipSet A) (fun z hz => ha z.swap hz) (fun i hi => (hb i hi).2.2)
  rw [flip_total] at sv
  exact boundary_alternative (active_disjoint C hb) ht hu sh sv

end Sahbi.Crossing


