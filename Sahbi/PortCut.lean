module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Finset.Card
public import Sahbi.PortGeometry

@[expose] public section

/- A reachability cut replaces the explicit pairing of terminal copies.
   One packet is a TT pair or one component with its two port sets. -/
namespace Sahbi.Crossing

open Finset
open scoped Classical

def west (u : Point) : Point := (u.1 - 1, u.2)
def east (u : Point) : Point := (u.1 + 1, u.2)

def Reached (O A B : Point → Prop) (h : Int) (u : Point) : Prop :=
  ∃ y : Int, Port B h 0 y ∧ Request O (-1) y ∧ Route O A B h (0,y) u

def CanLeft (O B : Point → Prop) (h : Int) (blanks : Finset Point) (u : Point) : Prop :=
  Port B h u.1 u.2 ∧ Request O (u.1-1) u.2 ∧
    (u.1 = 0 ∨ (west u ∈ blanks ∧ Port B h (u.1-1) u.2))

def CanRight (O B : Point → Prop) (w h : Int) (blanks : Finset Point) (u : Point) : Prop :=
  Port B h u.1 u.2 ∧ Request O u.1 u.2 ∧
    (u.1 = w-1 ∨ (east u ∈ blanks ∧ Port B h (u.1+1) u.2))

def Usable (O A B : Point → Prop) (w h : Int) (blanks : Finset Point) (u : Point) : Prop :=
  (Reached O A B h u ∧ CanRight O B w h blanks u) ∨
    (¬ Reached O A B h u ∧ CanLeft O B h blanks u)

noncomputable def dest (O A B : Point → Prop) (h : Int) (u : Point) : Point :=
  if Reached O A B h u then east u else west u

variable {O A B : Point → Prop} {w h : Int} {u v : Point} {blanks : Finset Point}

def CountsBlanks (O : Point → Prop) (w h : Int) (blanks : Finset Point) : Prop :=
  ∀ x y : Int, 0 ≤ x → x < w → 0 ≤ y → y+1 < h →
    EmptyPair O x y → (x,y) ∈ blanks

theorem canLeft_of_vacancy {x y : Int} (hb : ∀ t, B t → O t)
    (hc : CountsBlanks O w h blanks) (hx : 0 ≤ x ∧ x < w)
    (hp : Port B h x y) (hf : Full O x y) (hv : EmptyPair O (x-1) y) :
    CanLeft O B h blanks (x,y) := by
  refine ⟨hp, Or.inr ⟨hv, ?_⟩, ?_⟩
  · simpa using hf
  by_cases he : x = 0
  · exact Or.inl he
  exact Or.inr ⟨hc (x-1) y (by omega) (by omega) hp.1 hp.2.1 hv,
    hp.1, hp.2.1, fun h => hv.1 (hb _ h.1)⟩

theorem canRight_of_vacancy {x y : Int} (hb : ∀ t, B t → O t)
    (hc : CountsBlanks O w h blanks) (hx : 0 ≤ x ∧ x < w)
    (hp : Port B h x y) (hf : Full O x y) (hv : EmptyPair O (x+1) y) :
    CanRight O B w h blanks (x,y) := by
  refine ⟨hp, Or.inl ⟨hf, hv⟩, ?_⟩
  by_cases he : x = w-1
  · exact Or.inl he
  exact Or.inr ⟨hc (x+1) y (by omega) (by omega) hp.1 hp.2.1 hv,
    hp.1, hp.2.1, fun h => hv.1 (hb _ h.1)⟩

theorem Reached.extend (hu : Reached O A B h u) (r : Route O A B h u v) :
    Reached O A B h v := by
  obtain ⟨i, hi, hq, hr⟩ := hu
  exact ⟨i, hi, hq, hr.trans r⟩

private theorem left_slot (hu : ¬ Reached O A B h u) (hl : CanLeft O B h blanks u) :
    west u ∈ blanks ∧ ¬ Reached O A B h (west u) := by
  obtain ⟨i,j⟩ := u
  obtain ⟨hp, hs, he | ⟨hx, hq⟩⟩ := hl
  · change i = 0 at he
    subst i
    exact False.elim (hu ⟨j, hp, hs, .stay hp⟩)
  · refine ⟨hx, fun hw => hu (hw.extend ?_)⟩
    have r := Route.send (A := A) hq
      (show Port B h (i-1+1) j from by simpa using hp) hs
    simpa [west] using r

private theorem right_slot (hn : ¬ Traversal O A B w h)
    (hu : Reached O A B h u) (hr : CanRight O B w h blanks u) :
    east u ∈ blanks ∧ Reached O A B h (east u) := by
  obtain ⟨i,j⟩ := u
  obtain ⟨hp, hs, he | ⟨hx, hq⟩⟩ := hr
  · change i = w-1 at he
    subst i
    obtain ⟨k, hk, hl, hw⟩ := hu
    exact False.elim (hn ⟨k, j, hk, hp, hl, hs, hw⟩)
  · exact ⟨hx, hu.extend (.send hp hq hs)⟩

theorem dest_spec (hn : ¬ Traversal O A B w h) (hs : Usable O A B w h blanks u) :
    dest O A B h u ∈ blanks ∧
      (Reached O A B h (dest O A B h u) ↔ Reached O A B h u) := by
  rcases hs with ⟨hr, hq⟩ | ⟨hl, hq⟩
  · obtain ⟨hb, hd⟩ := right_slot hn hr hq
    unfold dest
    rw [ite_eq_left hr]
    exact ⟨hb, fun _ => hr, fun _ => hd⟩
  · obtain ⟨hb, hd⟩ := left_slot hl hq
    unfold dest
    rw [ite_eq_right hl]
    exact ⟨hb, fun h => False.elim (hd h), fun h => False.elim (hl h)⟩

theorem usable_le (hn : ¬ Traversal O A B w h) {s : Finset Point}
    (hs : ∀ z ∈ s, Usable O A B w h blanks z) : s.card ≤ blanks.card := by
  refine card_le_card_of_injOn (dest O A B h) ?_ ?_
  · intro z hz
    exact (dest_spec hn (hs z hz)).1
  · intro u hu v hv e
    have h₁ := (dest_spec hn (hs u hu)).2
    have h₂ := (dest_spec hn (hs v hv)).2
    rw [e] at h₁
    have iffuv := h₁.symm.trans h₂
    by_cases hr : Reached O A B h v <;>
      simp only [dest, iffuv, hr, ↓reduceIte, east, west, Prod.mk.injEq] at e <;>
      exact Prod.ext (by omega) e.2

/-- A packet consists of candidate left and right senders, with a weight
    bounded by twice the number available on either side. The two sets may
    overlap inside a packet: a TT packet uses one point on both sides. -/
structure Packet (O A B : Point → Prop) (w h : Int) (blanks : Finset Point) where
  left : Finset Point
  right : Finset Point
  weight : Int
  left_ok : ∀ u ∈ left, CanLeft O B h blanks u
  right_ok : ∀ v ∈ right, CanRight O B w h blanks v
  join : ∀ u ∈ left, ∀ v ∈ right, Route O A B h u v
  quotaL : weight ≤ 2 * (left.card : Int)
  quotaR : weight ≤ 2 * (right.card : Int)

namespace Packet

/-- Two singletons sharing a vertical edge can send in both directions. -/
def tt (hl : CanLeft O B h blanks u) (hr : CanRight O B w h blanks u) :
    Packet O A B w h blanks where
  left := {u}
  right := {u}
  weight := 2
  left_ok := by simpa using hl
  right_ok := by simpa using hr
  join := by
    intro p hp q hq
    rw [mem_singleton.mp hp, mem_singleton.mp hq]
    exact Route.stay hl.1
  quotaL := by simp
  quotaR := by simp

/-- A component contributes the same weight as in the incidence count.
    The two candidate sets need not have the same size. -/
def component (L R : Finset Point) (d : Int)
    (hl : ∀ p ∈ L, CanLeft O B h blanks p)
    (hr : ∀ q ∈ R, CanRight O B w h blanks q)
    (hc : ∀ p ∈ L, ∀ q ∈ R, ∃ a b, Touches p a ∧ Touches q b ∧ Walk A a b)
    (ql : d ≤ 2 * (L.card : Int)) (qr : d ≤ 2 * (R.card : Int)) :
    Packet O A B w h blanks where
  left := L
  right := R
  weight := d
  left_ok := hl
  right_ok := hr
  join := by
    intro p hp q hq
    obtain ⟨a, b, ha, hb, hw⟩ := hc p hp q hq
    exact .bridge (hl p hp).1 (hr q hq).1 ha hb hw
  quotaL := ql
  quotaR := qr

/-- A nonpositive contribution requires no support and no connections. -/
def inactive (d : Int) (hd : d ≤ 0) : Packet O A B w h blanks where
  left := ∅
  right := ∅
  weight := d
  left_ok := by simp
  right_ok := by simp
  join := by simp
  quotaL := by simpa using hd
  quotaR := by simpa using hd

variable (P : Packet O A B w h blanks)

def support : Finset Point := P.left ∪ P.right

noncomputable def pick : Finset Point :=
  if ∃ u ∈ P.left, Reached O A B h u then P.right else P.left

theorem pick_subset : P.pick ⊆ P.support := by
  unfold pick support
  split
  · exact subset_union_right
  · exact subset_union_left

theorem pick_quota : P.weight ≤ 2 * (P.pick.card : Int) := by
  unfold pick
  split
  · exact P.quotaR
  · exact P.quotaL

theorem pick_usable : ∀ u ∈ P.pick, Usable O A B w h blanks u := by
  unfold pick
  split
  · next hr =>
    obtain ⟨v, hv, hvr⟩ := hr
    intro u hu
    exact Or.inl ⟨hvr.extend (P.join _ hv _ hu), P.right_ok _ hu⟩
  · next hl =>
    intro u hu
    exact Or.inr ⟨fun h => hl ⟨u, hu, h⟩, P.left_ok _ hu⟩

end Packet

variable {ι : Type} {I : Finset ι} {f : ι → Packet O A B w h blanks}

/-- Without a traversal, one whole side of each packet injects into blank
    pairs. A pair cannot receive two selected requests: it would have to be
    both reachable and unreachable from the left exterior. -/
theorem quota_bound (hn : ¬ Traversal O A B w h)
    (hd : (I : Set ι).PairwiseDisjoint (fun i => (f i).support)) :
    ∑ i ∈ I, (f i).weight ≤ 2 * (blanks.card : Int) := by
  have hp : (I : Set ι).PairwiseDisjoint (fun i => (f i).pick) := by
    intro i hi j hj hij
    exact Disjoint.mono (f i).pick_subset (f j).pick_subset (hd hi hj hij)
  have he : (I.biUnion (fun i => (f i).pick)).card ≤ blanks.card := by
    apply usable_le hn
    intro z hz
    obtain ⟨i, _, hi⟩ := mem_biUnion.mp hz
    exact (f i).pick_usable z hi
  have hw : (∑ i ∈ I, (f i).weight) ≤
      2 * ((I.biUnion (fun i => (f i).pick)).card : Int) := by
    rw [card_biUnion hp, Nat.cast_sum, mul_sum]
    exact sum_le_sum (fun i _ => (f i).pick_quota)
  omega

theorem traversal_of_excess
    (hd : (I : Set ι).PairwiseDisjoint (fun i => (f i).support))
    (he : 2 * (blanks.card : Int) < ∑ i ∈ I, (f i).weight) :
    Traversal O A B w h := by
  apply Classical.byContradiction
  intro hn
  exact Int.not_lt.mpr (quota_bound hn hd) he

/-- A directional excess is certified by weights of disjoint packets,
    after subtracting twice the count of blank pairs. -/
def Supplies (O A B : Point → Prop) (w h excess : Int) : Prop :=
  ∃ (blanks : Finset Point) (ι : Type) (I : Finset ι) (f : ι → Packet O A B w h blanks),
    (I : Set ι).PairwiseDisjoint (fun i => (f i).support) ∧
    excess + 2 * (blanks.card : Int) ≤ ∑ i ∈ I, (f i).weight

theorem Supplies.traverse {e : Int} (hs : Supplies O A B w h e) (he : 0 < e) :
    Traversal O A B w h := by
  obtain ⟨blanks, ι, I, f, hd, hw⟩ := hs
  exact traversal_of_excess hd (by omega)

/-- The boundary alternative reduces to two independent incidence
    certificates, with separation needed only for their active supports. -/
theorem boundary_alternative {D r₀ r₁ c₀ c₁ : Int}
    (sep : ∀ t, A t → ¬ B t) (hA : InHeight A h) (hB : InHeight (flipSet B) w)
    (hh : Supplies O A B w h (2*D-r₀-r₁))
    (hv : Supplies (flipSet O) (flipSet B) (flipSet A) h w (2*D-c₀-c₁)) :
    2*D ≤ r₀+r₁ ∨ 2*D ≤ c₀+c₁ := by
  by_cases hr : 2*D ≤ r₀+r₁
  · exact Or.inl hr
  by_cases hc : 2*D ≤ c₀+c₁
  · exact Or.inr hc
  exact False.elim (incompatible sep hA hB (hh.traverse (by omega)) (hv.traverse (by omega)))

end Sahbi.Crossing


