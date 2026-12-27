module


@[expose] public section

/- Unit lattice walks, with repetitions allowed. The first coordinate is horizontal.
   The argument uses a signed crossing count, not a simplicity assumption. -/
namespace Sahbi.Crossing

abbrev Point := Int × Int

def Hor (u v : Point) : Prop :=
  u.2 = v.2 ∧ (u.1 + 1 = v.1 ∨ v.1 + 1 = u.1)

def Ver (u v : Point) : Prop :=
  u.1 = v.1 ∧ (u.2 + 1 = v.2 ∨ v.2 + 1 = u.2)

def Step (u v : Point) : Prop := Hor u v ∨ Ver u v

inductive Walk (A : Point → Prop) (a : Point) : Point → Prop where
  | start (ha : A a) : Walk A a a
  | next {b c : Point} (hab : Walk A a b) (hbc : Step b c) (hc : A c) : Walk A a c

variable {A B : Point → Prop} {a b c u v p q : Point}

theorem Step.symm (h : Step u v) : Step v u := by
  rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
  · exact Or.inl ⟨h.symm, h'.symm⟩
  · exact Or.inr ⟨h.symm, h'.symm⟩

theorem Walk.last (h : Walk A a b) : A b := by
  cases h with
  | start ha => exact ha
  | next _ _ hc => exact hc

theorem Walk.first (h : Walk A a b) : A a := by
  induction h with
  | start ha => exact ha
  | next _ _ _ ih => exact ih

theorem Walk.trans (h : Walk A a b) (k : Walk A b c) : Walk A a c := by
  induction k with
  | start _ => exact h
  | next _ hbc hc ih => exact ih.next hbc hc

theorem Walk.symm (h : Walk A a b) : Walk A b a := by
  induction h with
  | start ha => exact .start ha
  | next h hbc hc ih => exact ((Walk.start hc).next hbc.symm h.last).trans ih

theorem Walk.mono (h : Walk A a b) (hAB : ∀ z, A z → B z) : Walk B a b := by
  induction h with
  | start ha => exact .start (hAB _ ha)
  | next _ hbc hc ih => exact ih.next hbc (hAB _ hc)

private def box (a p : Point) : Int :=
  if a.1 < p.1 ∧ a.2 < p.2 then 1 else 0

private def jump (u v p : Point) : Int :=
  if u.2 = v.2 then box v p - box u p else 0

private def drift (p q u : Point) : Int :=
  if p.2 = q.2 then box u q - box u p else 0

private theorem mixed (hu : Hor u v) (hp : Ver p q)
    (hup : u ≠ p) (huq : u ≠ q) (hvp : v ≠ p) (hvq : v ≠ q) :
    box v q - box u q = box v p - box u p := by
  have h : (u.1 < p.1 ↔ v.1 < p.1) ∨ (u.2 < p.2 ↔ u.2 < q.2) := by
    have d1 : ¬(u.1 = p.1 ∧ u.2 = p.2) := fun h => hup (Prod.ext h.1 h.2)
    have d2 : ¬(u.1 = q.1 ∧ u.2 = q.2) := fun h => huq (Prod.ext h.1 h.2)
    have d3 : ¬(v.1 = p.1 ∧ v.2 = p.2) := fun h => hvp (Prod.ext h.1 h.2)
    have d4 : ¬(v.1 = q.1 ∧ v.2 = q.2) := fun h => hvq (Prod.ext h.1 h.2)
    unfold Hor at hu
    unfold Ver at hp
    omega
  rcases h with h | h
  · simp only [box, ← hp.1, hu.1, h, Int.sub_self]
  · simp only [box, ← hp.1, ← hu.1, h]

private theorem mixed' (hu : Ver u v) (hp : Hor p q)
    (hup : u ≠ p) (huq : u ≠ q) (hvp : v ≠ p) (hvq : v ≠ q) :
    box v q - box v p = box u q - box u p := by
  have h := mixed (u := u.swap) (v := v.swap) (p := p.swap) (q := q.swap) hu hp
    (fun h => hup (Prod.swap_inj.mp h)) (fun h => huq (Prod.swap_inj.mp h))
    (fun h => hvp (Prod.swap_inj.mp h)) (fun h => hvq (Prod.swap_inj.mp h))
  have hs : ∀ a b : Point, box a.swap b.swap = box a b := by
    intro a b
    simp [box, and_comm]
  simp only [hs] at h
  omega

private theorem local_flux (hu : Step u v) (hp : Step p q)
    (hup : u ≠ p) (huq : u ≠ q) (hvp : v ≠ p) (hvq : v ≠ q) :
    jump u v q - jump u v p = drift p q v - drift p q u := by
  rcases hu with hu | hu <;> rcases hp with hp | hp
  · simp only [jump, drift, ite_eq_left hu.1, ite_eq_left hp.1]
    omega
  · have hh : p.2 ≠ q.2 := by have := hp.2; omega
    simp only [jump, drift, ite_eq_left hu.1, ite_eq_right hh, mixed hu hp hup huq hvp hvq,
      Int.sub_self]
  · have hh : u.2 ≠ v.2 := by have := hu.2; omega
    simp only [jump, drift, ite_eq_right hh, ite_eq_left hp.1, mixed' hu hp hup huq hvp hvq,
      Int.sub_self]
  · have hh : u.2 ≠ v.2 := by have := hu.2; omega
    have hk : p.2 ≠ q.2 := by have := hp.2; omega
    simp only [jump, drift, ite_eq_right hh, ite_eq_right hk]

private theorem jump_low (hu : ¬u.2 < p.2) (hv : ¬v.2 < p.2) :
    jump u v p = 0 := by
  simp [jump, box, hu, hv]

private theorem jump_high (h : Step u v) (hu : u.2 < q.2) (hv : v.2 < q.2) :
    jump u v q = box v q - box u q := by
  rcases h with h | h
  · exact ite_eq_left h.1
  · simp [jump, box, hu, hv, h.1]

/- A horizontal edge contributes to C r when crossing the vertical ray below r.
   Across a disjoint step of the other walk, the increments telescope. -/
private theorem potential (h : Walk A a b)
    (bounds : ∀ z, A z → p.2 ≤ z.2 ∧ z.2 < q.2)
    (sep : ∀ z, A z → ¬ B z) :
    ∃ C : Point → Int, C p = 0 ∧ C q = box b q - box a q ∧
      ∀ r s, B r → B s → Step r s →
        C s - C r = drift r s b - drift r s a := by
  induction h with
  | start _ => exact ⟨fun _ => 0, rfl, by simp, by intros; simp⟩
  | @next u v hu huv hv ih =>
    obtain ⟨C, hCp, hCq, hdiff⟩ := ih
    obtain ⟨hu₁, hu₂⟩ := bounds u hu.last
    obtain ⟨hv₁, hv₂⟩ := bounds v hv
    refine ⟨fun z => C z + jump u v z, ?_, ?_, ?_⟩
    · change C p + jump u v p = 0
      rw [hCp, jump_low (Int.not_lt.mpr hu₁) (Int.not_lt.mpr hv₁)]
      rfl
    · change C q + jump u v q = _
      rw [hCq, jump_high huv hu₂ hv₂]
      omega
    · intro r s hr hs hrs
      change C s + jump u v s - (C r + jump u v r) = _
      have hd := hdiff r s hr hs hrs
      have hj := local_flux huv hrs
        (fun e => sep u hu.last (e.symm ▸ hr))
        (fun e => sep u hu.last (e.symm ▸ hs))
        (fun e => sep v hv (e.symm ▸ hr))
        (fun e => sep v hv (e.symm ▸ hs))
      omega

theorem Walk.invariant (k : Walk B p q) (C : Point → Int)
    (hs : ∀ r s, B r → B s → Step r s → C s = C r) : C q = C p := by
  induction k with
  | start _ => rfl
  | next h hrs hs' ih => exact (hs _ _ h.last hs' hrs).trans ih

/-- Left-to-right and bottom-to-top lattice connections in overlapping strips
    have a common point. Neither connection needs to be simple or monotone. -/
theorem meet (h : Walk A a b) (k : Walk B p q)
    (hy : ∀ z, A z → p.2 ≤ z.2 ∧ z.2 < q.2)
    (hx : ∀ z, B z → a.1 < z.1 ∧ z.1 ≤ b.1) :
    ∃ z, A z ∧ B z := by
  apply Classical.byContradiction
  intro hn
  have sep : ∀ z, A z → ¬ B z := fun z hz hk => hn ⟨z, hz, hk⟩
  obtain ⟨C, hCp, hCq, diff⟩ := potential h hy sep
  have hsame : C q = C p := by
    apply k.invariant
    intro r s hr hs hrs
    have hd := diff r s hr hs hrs
    obtain ⟨har, hrb⟩ := hx r hr
    obtain ⟨has, hsb⟩ := hx s hs
    have da : drift r s a = 0 := by
      unfold drift
      split
      · next h => simp [box, har, has, h]
      · rfl
    have db : drift r s b = 0 := by
      simp [drift, box, Int.not_lt.mpr hrb, Int.not_lt.mpr hsb]
    omega
  have ha : box a q = 1 := ite_eq_left ⟨(hx q k.last).1, (hy a h.first).2⟩
  have hb : box b q = 0 := ite_eq_right (fun hs => Int.not_lt.mpr (hx q k.last).2 hs.1)
  omega

/-- A version including the four extreme lines, useful for boundary contacts. -/
theorem meet_closed (h : Walk A a b) (k : Walk B p q)
    (hy : ∀ z, A z → p.2 ≤ z.2 ∧ z.2 ≤ q.2)
    (hx : ∀ z, B z → a.1 ≤ z.1 ∧ z.1 ≤ b.1) :
    ∃ z, A z ∧ B z := by
  let l : Point := (a.1 - 1, a.2)
  let t : Point := (q.1, q.2 + 1)
  let A' : Point → Prop := fun z => A z ∨ z = l
  let B' : Point → Prop := fun z => B z ∨ z = t
  have ha := hy a h.first
  have hq := hx q k.last
  have hl : Step l a := Or.inl ⟨rfl, Or.inl (by simp [l])⟩
  have ht : Step q t := Or.inr ⟨rfl, Or.inl rfl⟩
  have h' : Walk A' l b :=
    ((Walk.start (show A' l from Or.inr rfl)).next hl (Or.inl h.first)).trans
      (h.mono (fun _ hz => Or.inl hz))
  have k' : Walk B' p t :=
    (k.mono (B := B') (fun _ hz => Or.inl hz)).next ht (Or.inr rfl)
  have hy' : ∀ z, A' z → p.2 ≤ z.2 ∧ z.2 < t.2 := by
    intro z hz
    rcases hz with hz | rfl
    · have := hy z hz
      dsimp [t]
      omega
    · dsimp [l, t]
      omega
  have hx' : ∀ z, B' z → l.1 < z.1 ∧ z.1 ≤ b.1 := by
    intro z hz
    rcases hz with hz | rfl
    · have := hx z hz
      dsimp [l]
      omega
    · dsimp [l, t]
      omega
  obtain ⟨z, hz, hB⟩ := meet h' k' hy' hx'
  rcases hz with hz | rfl
  · rcases hB with hB | rfl
    · exact ⟨z, hz, hB⟩
    · have he := hy t hz
      dsimp [t] at he
      omega
  · have he := hx' l hB
    omega

end Sahbi.Crossing
