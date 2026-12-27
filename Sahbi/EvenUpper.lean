module

public import Sahbi.EvenCore
public import Sahbi.EvenReduction

@[expose] public section

/- No restriction on the relative dimensions or on the odd side.
   The mixed cases use only one terminal line of the actual board. -/
namespace Sahbi.Crossing

theorem upper_of_even {m n : Nat} (he : m%2 = 0 ∨ n%2 = 0) : Upper m n := by
  apply upper_of_even_core _ he
  intro O P M w h hw hh hc ho
  exact core_le_zero hw hh hc ho

theorem goal_of_even {m n : Nat} (hm : 1 ≤ m) (hn : 1 ≤ n) (he : m%2 = 0 ∨ n%2 = 0) :
    Goal m n :=
  goal_of_upper hm hn (upper_of_even he)

end Sahbi.Crossing
