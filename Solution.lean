module

public import Sahbi.AllGrids

@[expose] public section

/- Statement adapted from the Lean4Human F467 target (Apache-2.0).
   The project uses explicit modules and narrower Mathlib imports.
   The body of the proposition below is unchanged. See ATTRIBUTION.md. -/

/-- For each nonempty rectangular grid, the maximum number of colors on a
surjectively colored vertex subset with monochromatic closed-neighborhood
majorities (ties allowed) and the largest size of a vertex subset inducing
maximum degree at most one both equal the larger oriented bound.
Adjacency is a single horizontal or vertical step. Neighborhoods of colored
vertices count only colored vertices, including the vertex itself. -/
def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ m n : Nat, 1 ≤ m → 1 ≤ n →
      let Vertex := Fin m × Fin n
      let adjacent (u v : Vertex) : Prop :=
        (u.1 = v.1 ∧ (u.2.val + 1 = v.2.val ∨ v.2.val + 1 = u.2.val)) ∨
        (u.2 = v.2 ∧ (u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val))
      let closedAdjacent (u v : Vertex) : Prop := u = v ∨ adjacent u v
      let colorCounts : Set Nat :=
        {k | 0 < k ∧
          ∃ (S : Finset Vertex) (color : S → Fin k),
            Function.Surjective color ∧
              ∀ v : S,
                2 * (S.attach.filter (fun w : S =>
                  closedAdjacent v.val w.val ∧ color w = color v)).card ≥
                  (S.attach.filter (fun w : S => closedAdjacent v.val w.val)).card}
      let independentSizes : Set Nat :=
        {k | ∃ S : Finset Vertex,
          S.card = k ∧ ∀ v ∈ S, (S.filter (adjacent v)).card ≤ 1}
      let orientedBound (height width : Nat) : Nat :=
        ((height + 1) / 2) * ((2 * width + 2) / 3) + (height / 2) * (width / 3)
      let bound := max (orientedBound m n) (orientedBound n m)
      IsGreatest colorCounts bound ∧ IsGreatest independentSizes bound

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
