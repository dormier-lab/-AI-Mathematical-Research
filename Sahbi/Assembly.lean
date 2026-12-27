module

public import Sahbi.OddReduction

@[expose] public section

/- Exact domains of the remaining obligations, without any condition on
   the order of the side lengths. Paths do not need either obligation. -/
namespace Sahbi.Assembly

open Crossing

def OddComponents : Prop :=
  ∀ m n : ℕ, 3 ≤ m → 3 ≤ n → m % 2 = 1 → n % 2 = 1 →
    ∀ (S : Finset (Grid m n)) (M : Grid m n → Grid m n),
      controlled Adj S → uniquePerfect Adj S M → ComponentLaw S

def EvenUpper : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 2 ≤ n → (m % 2 = 0 ∨ n % 2 = 0) → Upper m n

def EvenEvenUpper : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 2 ≤ n → m % 2 = 0 → n % 2 = 0 → Upper m n

def MixedUpper : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 2 ≤ n → m % 2 ≠ n % 2 → Upper m n

theorem even_of_split (hee : EvenEvenUpper) (hmix : MixedUpper) : EvenUpper := by
  intro m n hm hn he
  by_cases hp : m % 2 = n % 2
  · exact hee m n hm hn (by omega) (by omega)
  · exact hmix m n hm hn hp

theorem assemble (hodd : OddComponents) (heven : EvenUpper) :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n := by
  intro m n hm hn
  by_cases hrow : m = 1
  · subst m
    exact one_row hn
  by_cases hcol : n = 1
  · subst n
    exact one_column hm
  by_cases he : m % 2 = 0 ∨ n % 2 = 0
  · exact goal_of_upper hm hn (heven m n (by omega) (by omega) he)
  have ho : m % 2 = 1 := by omega
  have hp : n % 2 = 1 := by omega
  exact odd_goal_of_budgets ho hp (hodd m n (by omega) (by omega) ho hp)

theorem assemble_split (hodd : OddComponents) (hee : EvenEvenUpper) (hmix : MixedUpper) :
    ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Goal m n :=
  assemble hodd (even_of_split hee hmix)

end Sahbi.Assembly
