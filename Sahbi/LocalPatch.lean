module

public import Sahbi.NearMate

@[expose] public section

/- Two independent signs allow the local matching arguments to be made
   once, with any horizontal and vertical orientation. -/
namespace Sahbi.Crossing
open scoped Classical

structure Patch (O P : Point → Prop) (f : Int → Int → Point) : Prop where
  inj : ∀ {i j k l}, f i j = f k l → i = k ∧ j = l
  hor : ∀ i j, Step (f i j) (f (i+1) j)
  ver : ∀ i j, Step (f i j) (f i (j+1))
  cases : ∀ {i j z}, Step (f i j) z →
    z = f (i-1) j ∨ z = f (i+1) j ∨ z = f i (j-1) ∨ z = f i (j+1)
  count : ∀ i j, P (f i j) → bit (O (f (i-1) j)) + bit (O (f (i+1) j)) +
    bit (O (f i (j-1))) + bit (O (f i (j+1))) = 3

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}
  {d t : Int} {f : Int → Int → Point}

def window (z : Point) (d t i j : Int) : Point := (z.1+d*i,z.2+t*j)

private theorem window_h (z : Point) (hd : d=1 ∨ d= -1) (t i j : Int) :
    (window z d t (i-1) j = west (window z d t i j) ∧
     window z d t (i+1) j = east (window z d t i j)) ∨
    (window z d t (i-1) j = east (window z d t i j) ∧
     window z d t (i+1) j = west (window z d t i j)) := by
  rcases hd with rfl | rfl
  · left; constructor <;> apply Prod.ext <;> simp only [window, west, east, one_mul] <;> omega
  · right; constructor <;> apply Prod.ext <;> simp only [window, west, east, neg_one_mul] <;> omega

private theorem window_v (z : Point) (ht : t=1 ∨ t= -1) (d i j : Int) :
    (window z d t i (j-1) = south (window z d t i j) ∧
     window z d t i (j+1) = north (window z d t i j)) ∨
    (window z d t i (j-1) = north (window z d t i j) ∧
     window z d t i (j+1) = south (window z d t i j)) := by
  rcases ht with rfl | rfl
  · left; constructor <;> apply Prod.ext <;> simp only [window, south, north, one_mul] <;> omega
  · right; constructor <;> apply Prod.ext <;> simp only [window, south, north, neg_one_mul] <;> omega

theorem Board.patch (B : Board O P M w h) (z : Point)
    (hd : d=1 ∨ d= -1) (ht : t=1 ∨ t= -1) : Patch O P (window z d t) := by
  constructor
  · intro i j k l e
    rcases hd with rfl | rfl <;> rcases ht with rfl | rfl <;>
      simp only [window, Prod.mk.injEq, one_mul, neg_one_mul] at e <;> omega
  · intro i j
    rcases window_h z hd t i j with ⟨_,e⟩ | ⟨_,e⟩
    · rw [e]; exact step_east _
    · rw [e]; exact step_west _
  · intro i j
    rcases window_v z ht d i j with ⟨_,e⟩ | ⟨_,e⟩
    · rw [e]; exact step_north _
    · rw [e]; exact step_south _
  · intro i j a ha
    have hh := step_dirs ha
    rcases window_h z hd t i j with ⟨l,r⟩ | ⟨l,r⟩ <;>
      rcases window_v z ht d i j with ⟨u,v⟩ | ⟨u,v⟩ <;>
      rw [l,r,u,v] <;> tauto
  · intro i j hp
    have hc := B.triple _ hp
    rcases window_h z hd t i j with ⟨l,r⟩ | ⟨l,r⟩ <;>
      rcases window_v z ht d i j with ⟨u,v⟩ | ⟨u,v⟩ <;>
      rw [l,r,u,v] <;> omega

namespace Patch

variable (R : Patch O P f) (B : Board O P M w h)
include R

theorem ne {i j k l : Int} (hn : i ≠ k ∨ j ≠ l) : f i j ≠ f k l := by
  intro e
  obtain ⟨rfl, rfl⟩ := R.inj e
  simp at hn

theorem no_four {i j : Int} (hp : P (f i j))
    (hl : O (f (i-1) j)) (hr : O (f (i+1) j))
    (hd : O (f i (j-1))) (hu : O (f i (j+1))) : False := by
  have hc := R.count i j hp
  rw [bit_of hl, bit_of hr, bit_of hd, bit_of hu] at hc
  omega

theorem under {i j : Int} (hp : P (f i j)) (hn : ¬O (f i (j-1))) :
    O (f (i-1) j) ∧ O (f (i+1) j) ∧ O (f i (j+1)) := by
  have hc := R.count i j hp
  rw [bit_not hn] at hc
  have a := bit_range (O (f (i-1) j))
  have b := bit_range (O (f (i+1) j))
  have c := bit_range (O (f i (j+1)))
  exact ⟨bit_one.mp (by omega), bit_one.mp (by omega), bit_one.mp (by omega)⟩

include B

theorem mate_cases {i j : Int} (hp : P (f i j)) :
    M (f i j) = f (i-1) j ∨ M (f i j) = f (i+1) j ∨
    M (f i j) = f i (j-1) ∨ M (f i j) = f i (j+1) :=
  R.cases (B.mate _ hp).2.1

omit B in
theorem no_pair {i j : Int} (hp : P (f i j))
    (hl : ¬ O (f (i-1) j)) (hr : ¬ O (f (i+1) j)) : False := by
  have hc := R.count i j hp
  rw [bit_not hl, bit_not hr] at hc
  have a := bit_range (O (f i (j-1)))
  have b := bit_range (O (f i (j+1)))
  omega

end Patch
end Sahbi.Crossing
