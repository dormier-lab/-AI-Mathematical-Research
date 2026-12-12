import Target
import Sahbi.AllGrids

theorem Sahbi.filter_unique {V : Type} (P : V → Prop) (d e : DecidablePred P) :
    @Finset.filter V P d = @Finset.filter V P e := by
  rw [Subsingleton.elim d e]

theorem target_bridge : wishpool_target_prop ↔
    (∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Sahbi.Goal m n) := by
  unfold wishpool_target_prop
  refine forall_congr' (fun m => forall_congr' (fun n => ?_))
  refine imp_congr_right (fun _ => imp_congr_right (fun _ => ?_))
  dsimp only [Sahbi.Goal, Sahbi.Colors, Sahbi.Diss, Sahbi.bound, Sahbi.oriented,
    Sahbi.Adj, Sahbi.Grid]
  apply Iff.of_eq
  congr! 24
  all_goals
    exact Sahbi.filter_unique _ _ _

theorem wishpool_solution : wishpool_target_prop :=
  target_bridge.mpr Sahbi.Assembly.all_grids
