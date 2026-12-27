module

public import Sahbi.EvenLabels

@[expose] public section

/- Diagonal accounting. An occupied singleton or direct stop needs a
   credit at an adjacent corner. Each unused blank and each source is a
   credit. Opposite debits force credits at both common neighbors. -/
namespace Sahbi.Crossing.Tile
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {x : Point} {d : Bool}

private def Debit (O P : Point → Prop) (M : Point → Point) (x : Point) : Prop :=
  Single O P x ∨ Stop O P M x

private def Credit (O P : Point → Prop) (M : Point → Point) (x : Point) : Prop :=
  (¬ O x ∧ ¬ Charge O P M x) ∨ Start O P x

private theorem debit_occupied (hc : EvenRules O P M) (hx : Debit O P M x) : O x :=
  hx.elim (fun h => h.1) (fun h => hc.sub x h.1)

private theorem axis_eq {a b : Bool} (h : a ≠ !b) : a = b := by
  cases a <;> cases b <;> first | rfl | exact (h rfl).elim

/- At a debit, the absence of a credit in a given direction must
   come from occupancy or a side mark. The latter requires a particular
   external neighbor but rules out the corresponding matching edge. -/
private theorem blocked (hc : EvenRules O P M) (hx : Debit O P M x)
    (hb : ¬ Credit O P M (ins d x)) :
    O (ins d x) ∨
    (¬ O (diag x) ∧ O (out (!d) x) ∧ ¬ Linked P M x (out (!d) x)) := by
  by_cases ho : O (ins d x)
  · exact Or.inl ho
  have hh : Charge O P M (ins d x) := by
    by_contra hn
    exact hb (.inl ⟨ho, hn⟩)
  rcases hh with hs | hd | ha
  · exact (ho (hc.sub _ hs.1)).elim
  · have hp := hd.2.2.1.get d
    have hn := hd.2.2.2.get d
    rw [ins_ins] at hp hn
    exact (hx.elim (fun h => h.2 hp) hn).elim
  · obtain ⟨_,e,he,hu,hl⟩ := ha
    have heq : e = !d := by
      apply axis_eq
      rw [Bool.not_not]
      intro heq
      subst e
      rw [ins_ins] at he
      exact he (debit_occupied hc hx)
    subst e
    rw [ins_cross] at he
    rw [Bool.not_not, ins_ins] at hu hl
    exact .inr ⟨he, hu, hl⟩

private theorem one_credit (hc : EvenRules O P M) (hx : Debit O P M x) :
    Credit O P M (ins true x) ∨ Credit O P M (ins false x) := by
  by_contra h
  have hf (d : Bool) := blocked (d := d) hc hx (fun h' => h (by
    cases d
    · exact .inr h'
    · exact .inl h'))
  rcases hx with hs | ⟨hp,d,hm,hb,_⟩
  · rcases hf true with hi | ⟨_,hi,_⟩ <;> rcases hf false with hj | ⟨_,hj,_⟩
    · exact ins_other true x (hc.single x hs _ _ hi hj (ins_step _ _) (ins_step _ _))
    · exact ins_out_ne _ _ x (hc.single x hs _ _ hi hj (ins_step _ _) (out_step _ _))
    · exact ins_out_ne _ _ x (hc.single x hs _ _ hj hi (ins_step _ _) (out_step _ _))
    · exact out_other false x (hc.single x hs _ _ hi hj (out_step _ _) (out_step _ _))
  · have hl := ((hf (!d)).resolve_left hb).2.2
    rw [Bool.not_not] at hl
    exact hl ⟨hp,hm⟩

private theorem stop_axis (hs : Stop O P M x) (hi : O (ins d x)) (ho : O (diag x)) :
    M x = out d x ∧ P (diag x) ∧ M (ins d x) ≠ out (!d) (ins d x) := by
  obtain ⟨_,e,hm,hb,hf⟩ := hs
  have he : d = e := axis_eq (fun h => hb (h ▸ hi))
  subst e
  exact ⟨hm, hf hi ho⟩

/- Opposite direct stops would force both possible exterior mates of
   their occupied common neighbor to be forbidden. -/
private theorem stop_opposite (hc : EvenRules O P M) (hs : Stop O P M x)
    (hk : Debit O P M (diag x)) (hi : O (ins d x)) : False := by
  have hx := hc.sub _ hs.1
  have ho := debit_occupied hc hk
  obtain ⟨he,hp,hn⟩ := stop_axis hs hi ho
  have hs' := hk.resolve_left (fun h => h.2 hp)
  have hi' : O (ins (!d) (diag x)) := by rw [ins_diag, Bool.not_not]; exact hi
  have ho' : O (diag (diag x)) := by rw [diag_diag]; exact hx
  obtain ⟨he',_,hn'⟩ := stop_axis hs' hi' ho'
  rw [ins_diag, Bool.not_not] at hn'
  have hj : P (ins d x) := by
    apply force_full hc hi
    rw [both_iff d, ins_ins, ins_cross]
    exact ⟨hx,ho⟩
  rcases step_cases d (hc.mate _ hj).2.1 with h | h | h | h
  · rw [ins_ins] at h
    have heq := (mate_back hc hj h).2
    exact ins_out_ne d d x (heq.symm.trans he)
  · rw [ins_cross] at h
    have heq := (mate_back hc hj h).2
    have hz := ins_out_ne (!d) (!d) (diag x)
    rw [ins_diag, Bool.not_not] at hz
    exact hz (heq.symm.trans he')
  · exact hn' h
  · exact hn h

private theorem two_credits (hc : EvenRules O P M) (hx : Debit O P M x)
    (hk : Debit O P M (diag x)) (d : Bool) : Credit O P M (ins d x) := by
  by_contra hb
  have hi := (blocked hc hx hb).resolve_right (fun h => h.1 (debit_occupied hc hk))
  have hs := hx.resolve_right (fun h => stop_opposite hc h hk hi)
  have hs' : Single O P (diag x) := by
    apply hk.resolve_right
    intro h
    apply stop_opposite (d := !d) hc h
    · rw [diag_diag]; exact hx
    · rw [ins_diag, Bool.not_not]; exact hi
  have hp := force_full hc hi (by rw [both_iff d, ins_ins, ins_cross]; exact ⟨hs.1,hs'.1⟩)
  apply hb
  right
  exact ⟨hp, by rw [both_iff d, ins_ins, ins_cross]; exact ⟨hs,hs'⟩⟩

private noncomputable def unitOf (p : Prop) : Int := if p then 1 else 0

private theorem slot_count {a b c d : Prop} (h₁ : a → c ∨ d) (h₂ : b → c ∨ d)
    (h₃ : a → b → c ∧ d) : unitOf a + unitOf b ≤ unitOf c + unitOf d := by
  unfold unitOf
  by_cases ha : a
  · by_cases hb : b
    · obtain ⟨hc,hd⟩ := h₃ ha hb
      simp only [ha,hb,hc,hd,ite_true,le_refl]
    · rcases h₁ ha with h | h <;> simp only [ha,hb,h,ite_false,ite_true] <;> split <;> omega
  · by_cases hb : b
    · rcases h₂ hb with h | h <;> simp only [ha,hb,h,ite_false,ite_true] <;> split <;> omega
    · simp only [ha,hb,ite_false]
      split_ifs <;> omega

private theorem diagonal_bound (hc : EvenRules O P M) (x : Point) :
    unitOf (Debit O P M x) + unitOf (Debit O P M (diag x)) ≤
    unitOf (Credit O P M (ins true x)) + unitOf (Credit O P M (ins false x)) := by
  refine slot_count (one_credit hc) ?_ (fun h k => ⟨two_credits hc h k true,two_credits hc h k false⟩)
  intro k
  have hh := one_credit hc k
  rw [ins_diag, ins_diag, Bool.not_true, Bool.not_false] at hh
  exact hh.symm

private theorem net_eq (hc : EvenRules O P M) (x : Point) :
    net O P M x = unitOf (Debit O P M x) - unitOf (Credit O P M x) := by
  by_cases ho : O x
  · have hd : ¬ Down O P M x := fun h => h.1 ho
    have ha : ¬ Side O P M x := fun h => h.1 ho
    by_cases hp : P x
    · simp [net, tally, Debit, Credit, unitOf, Single, Charge, hp, ho, hd, ha]
    · have h₁ : ¬ Start O P x := fun h => hp h.1
      have h₂ : ¬ Stop O P M x := fun h => hp h.1
      simp [net, tally, Debit, Credit, unitOf, Single, Charge, hp, ho, hd, ha, h₁, h₂]
  · have hp : ¬ P x := fun h => ho (hc.sub x h)
    have h₁ : ¬ Start O P x := fun h => hp h.1
    have h₂ : ¬ Stop O P M x := fun h => hp h.1
    by_cases ht : Charge O P M x <;>
      simp [net, tally, Debit, Credit, unitOf, Single, hp, ho, h₁, h₂, ht]

theorem capacity (hc : EvenRules O P M) (x : Point) :
    net O P M x + net O P M (ins true x) + net O P M (ins false x) + net O P M (diag x) ≤ 0 := by
  have h₁ := diagonal_bound hc x
  have h₂ := diagonal_bound hc (ins true x)
  rw [diag_ins, Bool.not_true, ins_ins, ← Bool.not_true, ins_cross, Bool.not_true] at h₂
  simp only [net_eq hc]
  omega

end Sahbi.Crossing.Tile
