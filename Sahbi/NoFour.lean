module

public import Sahbi.FourCore
public import Sahbi.BoardTransfer

@[expose] public section

/- If no four-cycle is present in the component, a single matched
   edge determines a common axis. The other excess is nonpositive. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Int} {u z x : Point}

theorem walk_flip (P : Point → Prop) (u : Point) :
    Walk (flipSet P) u.swap = flipSet (Walk P u) := by
  funext z
  exact propext ⟨fun h => h.swap, fun h => Walk.swap (show Walk P u z.swap from h)⟩

private theorem complementary_bit {a b : Prop} (h : ¬(a ∧ b)) :
    bit a + bit b ≤ 1 := by
  by_cases ha : a
  · rw [bit_of ha,bit_not (fun hb => h ⟨ha,hb⟩)]
    omega
  · rw [bit_not ha]
    exact (zero_add _).le.trans (bit_range b).2

theorem Board.no_four_hor (B : Board O P M w h) (hz : P z)
    (hx : P x) (hh : Hor z x) (hf : ¬onFour P z) :
    bit (O (south z)) + bit (O (north z)) ≤ 1 ∧ ¬rimH h z := by
  have hn : ¬(O (north z) ∧ O (north x)) := by
    rintro ⟨h₁,h₂⟩
    refine hf (B.four_of_box hz hx h₁ h₂ (.inl hh) (step_north z)
      (step_north x) (.inl ⟨congrArg (· + 1) hh.1, hh.2⟩) ?_ ?_).1
    · intro he
      have := congrArg Prod.snd he
      dsimp [north] at this
      have := hh.1
      omega
    · intro he
      have := congrArg Prod.snd he
      dsimp [north] at this
      have := hh.1
      omega
  have hs : ¬(O (south z) ∧ O (south x)) := by
    rintro ⟨h₁,h₂⟩
    refine hf (B.four_of_box hz hx h₁ h₂ (.inl hh) (step_south z)
      (step_south x) (.inl ⟨congrArg (· - 1) hh.1, hh.2⟩) ?_ ?_).1
    · intro he
      have := congrArg Prod.snd he
      dsimp [south] at this
      have := hh.1
      omega
    · intro he
      have := congrArg Prod.snd he
      dsimp [south] at this
      have := hh.1
      omega
  have h₁ := complementary_bit hn
  have h₂ := complementary_bit hs
  have h₃ := B.triple z hz
  have h₄ := B.triple x hx
  have h₅ := bit_range (O (west z))
  have h₆ := bit_range (O (east z))
  have h₇ := bit_range (O (west x))
  have h₈ := bit_range (O (east x))
  refine ⟨by omega,?_⟩
  have he := hh.1
  rintro (hb|hb)
  · have hs' (t : Point) (ht : t.2 = 0) : ¬O (south t) := by
      intro hp
      have hm := mem_rect.mp (B.inside _ hp)
      dsimp [south] at hm
      omega
    have := bit_not (hs' z hb)
    have := bit_not (hs' x (by omega))
    omega
  · have hn' (t : Point) (ht : t.2 = h-1) : ¬O (north t) := by
      intro hp
      have hm := mem_rect.mp (B.inside _ hp)
      dsimp [north] at hm
      omega
    have := bit_not (hn' z hb)
    have := bit_not (hn' x (by omega))
    omega

theorem Board.no_four_straight (B : Board O P M w h)
    (hp : ∃ x, P x ∧ Hor u x) (hz : Walk P u z)
    (hf : ∀ t, Walk P u t → ¬onFour P t) : ∃ x, P x ∧ Hor z x := by
  induction hz with
  | start _ => exact hp
  | @next a b r e hb ih =>
    rcases e with eh | ev
    · exact ⟨a,r.last,eh.1.symm,eh.2.symm⟩
    · obtain ⟨x,hx,he⟩ := ih
      have hh := (B.no_four_hor r.last hx he (hf a r)).1
      have hv : bit (O (west a)) + bit (O (east a)) ≤ 1 :=
        (B.flip.no_four_hor (z := a.swap) (x := b.swap) r.last hb ev
          (fun h => hf a r (four_swap_iff.mp h))).1
      have ht := B.triple a r.last
      omega

theorem Board.no_four_horizontal (B : Board O P M w h)
    (hp : ∃ x, P x ∧ Hor u x)
    (hf : ∀ t, Walk P u t → ¬onFour P t) : excess O P (Walk P u) w h ≤ 0 := by
  rw [excess_as_sum]
  apply Finset.sum_nonpos
  intro z hz
  have hr := (B.mass_walk u z).mp hz
  obtain ⟨x,hx,he⟩ := B.no_four_straight hp hr hf
  obtain ⟨hv,hn⟩ := B.no_four_hor hr.last hx he (hf z hr)
  have hpin := mem_rect.mp (B.pin _ hr.last)
  unfold rimH at hn
  have hs : south z ∈ rect w h := by rw [mem_rect]; dsimp [south]; omega
  have ht : north z ∈ rect w h := by rw [mem_rect]; dsimp [north]; omega
  have h₁ := (bit_range (P (north z))).1
  have h₂ := (bit_range (P (south z))).1
  rw [B.score_eq, B.score_eq, bit_of hs, bit_of ht]
  omega

theorem Board.no_four_alternative (B : Board O P M w h) (hu : P u)
    (hf : ∀ t, Walk P u t → ¬onFour P t) :
    excess O P (Walk P u) w h ≤ 0 ∨
    excess (flipSet O) (flipSet P) (flipSet (Walk P u)) h w ≤ 0 := by
  obtain ⟨hp,he,_⟩ := B.mate u hu
  rcases he with hh | hv
  · exact .inl (B.no_four_horizontal ⟨M u,hp,hh⟩ hf)
  · right
    rw [← walk_flip]
    refine B.flip.no_four_horizontal ⟨(M u).swap,hp,hv⟩ ?_
    intro z hz hq
    exact hf z.swap hz.swap (four_swap hq)

end Sahbi.Crossing
