module

public import Sahbi.Ladder

@[expose] public section

namespace Sahbi.Rungs

open Finset
open scoped Classical

variable {V I : Type} {R : V → V → Prop} {A : Finset V}
  {W : V → Prop} {M : V → V}

variable (L : Rungs R A I)

def cut (P : I → Prop) : Rungs R A {i // P i} where
  pt q := L.pt (q.1, q.2.val)
  inj := by
    intro x y he
    have hh := L.inj he
    have h1 := congrArg Prod.fst hh
    have h2 := congrArg Prod.snd hh
    exact Prod.ext h1 (Subtype.ext h2)
  ends _ := L.ends _
  rung _ := L.rung _

theorem cut_outside (hm : perfect R A M) (P : I → Prop)
    (hdrop : ∀ q, ¬ P q.2 → L.outside M q) (q : Bool × {i // P i}) :
    (L.cut P).outside M q ↔ L.outside M (q.1, q.2.val) := by
  constructor
  · intro hn he
    obtain ⟨t, ht⟩ := he
    have hP : P t.2 := by
      by_contra hp
      have hh := (hm _ (L.ends (q.1, q.2.val))).2.2
      rw [← ht] at hh
      exact hdrop t hp ⟨_, hh.symm⟩
    exact hn ⟨(t.1, ⟨t.2, hP⟩), ht⟩
  · rintro hn ⟨t, ht⟩
    exact hn ⟨(t.1, t.2.val), ht⟩

def railOff (P : I → Prop) : Prop :=
  ∃ i j, P i ∧ P j ∧ i ≠ j ∧ L.rail i j

theorem off_escape (hm : uniquePerfect R A M) (hs : ∀ {x y}, R x y → R y x)
    {P : I → Prop} (hp : L.railOff P)
    (hdrop : ∀ q, ¬ P q.2 → L.outside M q) :
    ∃ q, L.outside M q ∧ P q.2 := by
  obtain ⟨i, j, hi, hj, hne, hrail⟩ := hp
  have hn : (⟨i, hi⟩ : {i // P i}) ≠ ⟨j, hj⟩ := fun h => hne (congrArg Subtype.val h)
  obtain ⟨q, hq⟩ := (L.cut P).external_exists hm hn hrail hs
  exact ⟨(q.1, q.2.val), (L.cut_outside hm.1 P hdrop q).mp hq, q.2.property⟩

theorem all_if_two {i : I} {x y : Bool} (hd : x ≠ y)
    (hx : L.outside M (x, i)) (hy : L.outside M (y, i)) :
    ∀ b, L.outside M (b, i) := by
  intro b
  have hcases : b = x ∨ b = y := by
    cases b <;> cases x <;> cases y <;> simp_all
  rcases hcases with rfl | rfl
  · exact hx
  · exact hy

theorem all_if_only [Fintype I] (hm : perfect R A M) (hb : bipartition R W)
    (a : I) (hex : ∃ q, L.outside M q) (honly : ∀ q, L.outside M q → q.2 = a) :
    ∀ b, L.outside M (b, a) := by
  obtain ⟨q, hq⟩ := hex
  obtain ⟨t, ht, htw⟩ := L.second_external hm hb hq
  have hq' := honly q hq
  have ht' := honly t ht
  have hdiff : q.1 ≠ t.1 := by
    intro he
    have heq : q = t := Prod.ext he (hq'.trans ht'.symm)
    rw [heq] at htw
    exact iff_not_self htw
  exact L.all_if_two hdiff (by rw [← hq']; exact hq) (by rw [← ht']; exact ht)

theorem must_escape_off [Fintype I] (hm : uniquePerfect R A M) (hb : bipartition R W)
    (hs : ∀ {x y}, R x y → R y x) {a : I} (hp : L.railOff (fun i => i ≠ a)) :
    ∃ q, L.outside M q ∧ q.2 ≠ a := by
  by_contra hn
  have honly (q) (hq : L.outside M q) : q.2 = a := by
    by_contra hne
    exact hn ⟨q, hq, hne⟩
  obtain ⟨i, j, hi, hj, hne, hrail⟩ := hp
  have hex := L.external_exists hm hne hrail hs
  have hall := L.all_if_only hm.1 hb a hex honly
  apply hn
  refine L.off_escape hm hs (P := fun i => i ≠ a) ⟨i, j, hi, hj, hne, hrail⟩ ?_
  rintro ⟨b, t⟩ ht
  have he : t = a := not_not.mp ht
  subst t
  exact hall b

theorem opposite_full [Fintype I] (hm : uniquePerfect R A M) (hb : bipartition R W)
    (hs : ∀ {x y}, R x y → R y x) {a b : I} (hab : a ≠ b)
    (hp : L.railOff (fun i => i ≠ a))
    (hcorner : ∀ q, L.outside M q → q.2 = a ∨ q.2 = b)
    (ha : ∀ x, L.outside M (x, a)) : ∀ x, L.outside M (x, b) := by
  let P := fun i => i ≠ a
  let z : {i // P i} := ⟨b, Ne.symm hab⟩
  have hdrop (q : Bool × I) (h : ¬ P q.2) : L.outside M q := by
    have he : q.2 = a := not_not.mp h
    obtain ⟨x, i⟩ := q
    change i = a at he
    subst i
    exact ha x
  have honly (q) (hq : (L.cut P).outside M q) : q.2 = z := by
    have hpair := hcorner _ ((L.cut_outside hm.1 P hdrop q).mp hq)
    exact Subtype.ext (hpair.resolve_left q.2.property)
  obtain ⟨q, hq, hP⟩ := L.off_escape hm hs hp hdrop
  have hex : ∃ q, (L.cut P).outside M q :=
    ⟨(q.1, ⟨q.2, hP⟩), (L.cut_outside hm.1 P hdrop _).mpr hq⟩
  intro x
  exact (L.cut_outside hm.1 P hdrop (x, z)).mp ((L.cut P).all_if_only hm.1 hb z hex honly x)

theorem interior_excludes_four (hm : uniquePerfect R A M)
    (hs : ∀ {x y}, R x y → R y x) {a b : I}
    (hi : L.railOff (fun i => i ≠ a ∧ i ≠ b))
    (hcorner : ∀ q, L.outside M q → q.2 = a ∨ q.2 = b) :
    ¬ (∀ x, L.outside M (x, a) ∧ L.outside M (x, b)) := by
  intro hall
  have hdrop (q : Bool × I) (hn : ¬ (q.2 ≠ a ∧ q.2 ≠ b)) : L.outside M q := by
    obtain ⟨x, i⟩ := q
    change ¬ (i ≠ a ∧ i ≠ b) at hn
    by_cases h : i = a
    · subst i
      exact (hall x).1
    · have h' : i = b := not_not.mp (fun h' => hn ⟨h, h'⟩)
      subst i
      exact (hall x).2
  obtain ⟨q, hq, hqa, hqb⟩ := L.off_escape hm hs hi hdrop
  exact hqb ((hcorner q hq).resolve_left hqa)

theorem classify_ends [Fintype I] (hm : uniquePerfect R A M) (hb : bipartition R W)
    (hs : ∀ {x y}, R x y → R y x) {a b : I} (hab : a ≠ b)
    (ha : L.railOff (fun i => i ≠ a)) (hb' : L.railOff (fun i => i ≠ b))
    (hcorner : ∀ q, L.outside M q → q.2 = a ∨ q.2 = b) :
    (∀ x, L.outside M (x, a) ∧ L.outside M (x, b)) ∨
      ∃ x y, L.outside M (x, a) ∧ L.outside M (y, b) ∧
        (∀ q, L.outside M q → q = (x, a) ∨ q = (y, b)) ∧
        (W (L.pt (x, a)) ↔ ¬ W (L.pt (y, b))) := by
  by_cases hall : ∀ x, L.outside M (x, a) ∧ L.outside M (x, b)
  · exact Or.inl hall
  right
  obtain ⟨⟨x, i⟩, hx, hi⟩ := L.must_escape_off hm hb hs hb'
  obtain ⟨⟨y, j⟩, hy, hj⟩ := L.must_escape_off hm hb hs ha
  have hia : i = a := (hcorner _ hx).resolve_right hi
  have hjb : j = b := (hcorner _ hy).resolve_left hj
  subst i
  subst j
  have hrest (q) (hq : L.outside M q) : q = (x, a) ∨ q = (y, b) := by
    obtain ⟨t, l⟩ := q
    rcases hcorner _ hq with he | he
    · change l = a at he
      subst l
      by_cases hete : t = x
      · exact Or.inl (Prod.ext hete rfl)
      have hA := L.all_if_two hete hq hx
      have hB := L.opposite_full hm hb hs hab ha hcorner hA
      exact (hall (fun z => ⟨hA z, hB z⟩)).elim
    · change l = b at he
      subst l
      by_cases hete : t = y
      · exact Or.inr (Prod.ext hete rfl)
      have hB := L.all_if_two hete hq hy
      have hA := L.opposite_full hm hb hs hab.symm hb' (fun q h => (hcorner q h).symm) hB
      exact (hall (fun z => ⟨hA z, hB z⟩)).elim
  refine ⟨x, y, hx, hy, hrest, ?_⟩
  obtain ⟨q, hq, hcolor⟩ := L.second_external hm.1 hb hy
  rcases hrest q hq with hq' | hq'
  · rw [hq'] at hcolor
    exact hcolor
  · rw [hq'] at hcolor
    exact (iff_not_self hcolor).elim

end Sahbi.Rungs
