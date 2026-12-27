module

public import Sahbi.BoundaryRun
public import Sahbi.RequestUnit

@[expose] public section

/- A fixed sign requests units from the adjacent inside site on the same row.
   The only double request is resolved using the middle of the other row of
   a 2 by 3 patch. -/
namespace Sahbi.Crossing
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Int}
  {f : Int → Int → Point} {v a : Point} {s d t : Int}

private theorem Patch.twist (R : Patch O P f) (B : Board O P M w h)
    (ha : P (f (-1) 0)) (hv : P (f 0 0)) (_hb : P (f 1 0))
    (hA : P (f (-1) 1)) (hV : P (f 0 1)) (hB : P (f 1 1))
    (hn : ¬O (f 0 (-1))) (hx : ¬O (f (-2) 0))
    (hm : M (f (-1) 0) = f 0 0 ∨ M (f (-1) 0) = f (-1) 1)
    (he : M (f 1 0) = f 1 (-1)) :
    M (f (-1) 0) = f 0 0 ∧ M (f 0 1) = f 1 1 ∧
    (O (f (-2) 2) ∨ O (f (-1) 2)) ∧ ¬O (f 0 2) := by
  have hno : ¬O (f 0 2) := R.no_four hV (B.sub _ hA) (B.sub _ hB) (B.sub _ hv)
  have va : M (f 0 0) = f (-1) 0 := by
    rcases R.mate_cases B hv with e | e | e | e
    · exact e
    · exact (R.ne (by decide) ((B.mate_rev hv e).symm.trans he)).elim
    · exact (B.mate_off hv hn e).elim
    · rcases hm with g | g
      · exact (R.ne (by decide) ((B.mate_rev ha g).symm.trans e)).elim
      · exact (B.flip_excl ha hv (R.hor (-1) 0) g (R.hor (-1) 1) (R.ne (by decide)) e).elim
  have av := B.mate_rev hv va
  have VB : M (f 0 1) = f 1 1 := by
    rcases R.mate_cases B hV with e | e | e | e
    · exact (B.flip_excl hv hV (R.ver 0 0) va (R.ver (-1) 0) (R.ne (by decide)) e).elim
    · exact e
    · exact (B.mate_excl ha hV av (R.ne (by decide)) e).elim
    · exact (B.mate_off hV hno e).elim
  refine ⟨av, VB, ?_, hno⟩
  rcases R.mate_cases B hA with e | e | e | e
  · exact Or.inl (R.under (B.mate_P hA e) hx).2.2
  · exact (B.mate_excl hB hA (B.mate_rev hV VB) (R.ne (by decide)) e).elim
  · exact (B.mate_excl hv hA va (R.ne (by decide)) e).elim
  · exact Or.inr (B.sub _ (B.mate_P hA e))

private theorem request_in (_hd : d=1 ∨ d= -1)
    (hr : CornerRequest O P M d (v.1-d,v.2) v) :
    ∃ t : Int, (t=1 ∨ t= -1) ∧ P (v.1-d,v.2+t) ∧ P (v.1,v.2+t) ∧
      ¬O (v.1,v.2-t) ∧ ¬O (v.1-d-d,v.2) ∧
      (M (v.1-d,v.2) = v ∨ M (v.1-d,v.2) = (v.1-d,v.2+t)) := by
  obtain ⟨_,_,u,_,e,hvac,t,ht,ha,hv,hn,hs⟩ := hr
  have hx := congrArg Prod.fst e
  dsimp only at hx
  have hue : u=d := by omega
  subst u
  rcases hs with ⟨_,hm⟩ | ⟨he,_⟩
  · exact ⟨t, ht, ha, hv, hn, hvac, hm⟩
  · omega

private theorem request_out (_hd : d=1 ∨ d= -1)
    (hr : CornerRequest O P M d (v.1+d,v.2) v) :
    ∃ t : Int, (t=1 ∨ t= -1) ∧ P (v.1+d,v.2+t) ∧ P (v.1,v.2+t) ∧
      M (v.1+d,v.2) = (v.1+d,v.2-t) := by
  obtain ⟨_,_,u,_,e,_,t,ht,ha,hv,_,hs⟩ := hr
  have hx := congrArg Prod.fst e
  dsimp only at hx
  rcases hs with ⟨he,_⟩ | ⟨_,hm⟩
  · omega
  · exact ⟨t,ht,ha,hv,hm⟩

private theorem Board.align (B : Board O P M w h)
    {u : Int} (ht : t=1 ∨ t= -1) (hu : u=1 ∨ u= -1)
    (hn : ¬O (v.1,v.2-t)) (hp : P (v.1,v.2+u)) : u = t := by
  by_contra hne
  have he : v.2+u = v.2-t := by omega
  rw [he] at hp
  exact hn (B.sub _ hp)

private theorem Board.second_quiet (B : Board O P M w h)
    (hd : d=1 ∨ d= -1) (ht : t=1 ∨ t= -1)
    (ha : P (v.1-d,v.2)) (hA : P (v.1-d,v.2+t)) (hV : P (v.1,v.2+t))
    (hav : M (v.1-d,v.2) = v) (hVB : M (v.1,v.2+t) = (v.1+d,v.2+t))
    (hn : ¬O (v.1,v.2+t+t)) : QuietAt O P M d (v.1,v.2+t) := by
  let V : Point := (v.1,v.2+t)
  have he₁ : ¬CornerRequest O P M d (V.1-d,V.2) V := by
    intro hr
    obtain ⟨r, hr', _, hp, _, _, hm⟩ := request_in hd hr
    have hrs : r = -t := by
      by_contra he
      have hh : r=t := by omega
      subst r
      exact hn (B.sub _ hp)
    have hne : (v.1-d,v.2+t) ≠ (v.1+d,v.2+t) := by
      intro e
      have hh := congrArg Prod.fst e
      dsimp only at hh
      omega
    rcases hm with he | he
    · exact hne ((B.mate_rev hA he).symm.trans hVB)
    · have he' : M (v.1-d,v.2+t) = (v.1-d,v.2) := by
        simpa [V, hrs] using he
      have hy := congrArg Prod.snd ((B.mate_rev hA he').symm.trans hav)
      dsimp only at hy
      omega
  have he₂ : ¬CornerRequest O P M d (V.1+d,V.2) V := by
    intro hr
    obtain ⟨r, _, _, _, hm⟩ := request_out hd hr
    have hx := congrArg Prod.fst ((B.mate_rev hV hVB).symm.trans hm)
    dsimp only [V] at hx
    omega
  rcases hd with rfl | rfl
  · exact ⟨he₁,he₂⟩
  · simpa only [QuietAt, V, west, east, sub_eq_add_neg, neg_neg] using And.intro he₂ he₁

private theorem Board.oriented_collision (B : Board O P M w h)
    (hd : d=1 ∨ d= -1)
    (ra : CornerRequest O P M d (v.1-d,v.2) v)
    (rb : CornerRequest O P M d (v.1+d,v.2) v) :
    ∀ u, Ver v u → P u → UnitSite O P h u ∧ QuietAt O P M d u := by
  obtain ⟨t,ht,hA,hV,hn,hx,hma⟩ := request_in hd ra
  obtain ⟨r,hr,hB,hVr,hmb⟩ := request_out hd rb
  have er : r=t := B.align ht hr hn hVr
  subst r
  have ha := ra.1
  have hb := rb.1
  have hv := ra.2.1
  have R := B.patch v hd ht
  have e₀ : window v d t 0 0 = v := by simp [window]
  have e₁ : window v d t (-1) 0 = (v.1-d,v.2) := by simp [window, sub_eq_add_neg]
  have e₂ : window v d t 1 0 = (v.1+d,v.2) := by simp [window]
  have e₃ : window v d t (-1) 1 = (v.1-d,v.2+t) := by simp [window, sub_eq_add_neg]
  have e₄ : window v d t 0 1 = (v.1,v.2+t) := by simp [window]
  have e₅ : window v d t 1 1 = (v.1+d,v.2+t) := by simp [window]
  have e₆ : window v d t 0 (-1) = (v.1,v.2-t) := by simp [window, sub_eq_add_neg]
  have e₇ : window v d t (-2) 0 = (v.1-d-d,v.2) := by
    apply Prod.ext <;> dsimp only [window] <;> omega
  have e₈ : window v d t 1 (-1) = (v.1+d,v.2-t) := by simp [window, sub_eq_add_neg]
  have e₉ : window v d t 0 2 = (v.1,v.2+t+t) := by
    apply Prod.ext <;> dsimp only [window] <;> omega
  have hh := R.twist B
  rw [e₀, e₁, e₂, e₃, e₄, e₅, e₆, e₇, e₈, e₉] at hh
  obtain ⟨hav,hVB,hopen,hno⟩ := hh ha hv hb hA hV hB hn hx hma hmb
  have hy : 0 ≤ v.2+t+t ∧ v.2+t+t < h := by
    rcases hopen with h₁ | h₂
    · have hz := (mem_rect.mp (B.inside _ h₁)).2
      dsimp only [window] at hz
      omega
    · have hz := (mem_rect.mp (B.inside _ h₂)).2
      dsimp only [window] at hz
      omega
  intro u hu hpu
  have eu : u = (v.1,v.2+t) := by
    have hne : u ≠ (v.1,v.2-t) := fun e => hn (e ▸ B.sub _ hpu)
    simp only [ne_eq, Ver, Prod.ext_iff] at hne hu ⊢
    omega
  subst u
  refine ⟨?_, B.second_quiet hd ht ha hA hV hav hVB hno⟩
  have hv₀ := (mem_rect.mp (B.pin _ hv)).2
  refine ⟨by dsimp only; omega, by dsimp only; omega, ?_⟩
  have hpv : P (north (v.1,v.2+t)) ∨ P (south (v.1,v.2+t)) := by
    rcases ht with rfl | rfl
    · right; simpa [south] using hv
    · left; simpa [north] using hv
  rcases hd with rfl | rfl
  · exact ⟨B.sub _ hA, B.sub _ hB, hpv⟩
  · refine ⟨?_, ?_, hpv⟩
    · simpa [west, sub_eq_add_neg] using B.sub _ hB
    · simpa [east] using B.sub _ hA

theorem Board.conflict (B : Board O P M w h) (hc : DoubleAt O P M s v) :
    (P (north v) ∨ P (south v)) ∧
    ∀ u, Ver v u → P u → UnitSite O P h u ∧ QuietAt O P M s u := by
  refine ⟨(B.request_unit hc.1).2.2.2.2, ?_⟩
  have hs : s=1 ∨ s= -1 := by
    obtain ⟨_,_,d,hd,_,_,_,_,_,_,_,he⟩ := hc.1
    rcases he with h | h <;> omega
  rcases hs with rfl | rfl
  · exact B.oriented_collision (d:=1) (Or.inl rfl) hc.1 hc.2
  · apply B.oriented_collision (d:=-1) (Or.inr rfl)
    · simpa [east] using hc.2
    · simpa [west, sub_eq_add_neg] using hc.1

end Sahbi.Crossing
