module

public import Sahbi.Board

@[expose] public section

namespace Sahbi.Crossing
open scoped Classical

variable {O P : Point → Prop} {M : Point → Point} {w h : Int} {a b : Point}

theorem Board.mate_rev (B : Board O P M w h) (ha : P a) (e : M a = b) :
    M b = a := by
  rw [← e]
  exact (B.mate a ha).2.2

theorem Board.mate_adjacent (B : Board O P M w h) (ha : P a) (hb : P b)
    (hab : Step a b) (hm : Step (M a) (M b)) : M a = b := by
  by_contra hn
  obtain ⟨hA, haA, hma⟩ := B.mate a ha
  obtain ⟨hB, hbB, hmb⟩ := B.mate b hb
  have ab : a ≠ b := by
    rintro rfl
    simp only [Step, Hor, Ver] at hab
    omega
  have aa : a ≠ M a := by
    intro e
    rw [← e] at haA
    simp only [Step, Hor, Ver] at haA
    omega
  have bb : b ≠ M b := by
    intro e
    rw [← e] at hbB
    simp only [Step, Hor, Ver] at hbB
    omega
  have ba : M b ≠ a := fun e => hn (B.mate_rev hb e)
  have AB : M a ≠ M b := fun e => ab (hma.symm.trans ((congrArg M e).trans hmb))
  let N := fun z => if z = a then b else if z = b then a else
    if z = M a then M b else if z = M b then M a else M z
  have na : N a = b := by simp [N]
  have nb : N b = a := by simp [N, Ne.symm ab]
  have nA : N (M a) = M b := by simp [N, Ne.symm aa, hn]
  have nB : N (M b) = M a := by simp [N, Ne.symm bb, ba, Ne.symm AB]
  have hp : perfect Step (mass O w h) N := by
    intro z hz
    rw [← B.ends] at hz
    rw [← B.ends]
    by_cases za : z = a
    · subst z; rw [na, nb]; exact ⟨hb, hab, rfl⟩
    by_cases zb : z = b
    · subst z; rw [nb, na]; exact ⟨ha, hab.symm, rfl⟩
    by_cases zA : z = M a
    · subst z; rw [nA, nB]; exact ⟨hB, hm, rfl⟩
    by_cases zB : z = M b
    · subst z; rw [nB, nA]; exact ⟨hA, hm.symm, rfl⟩
    obtain ⟨hz', hstep, hrev⟩ := B.mate z hz
    have za' : M z ≠ a := fun e => zA (B.mate_rev hz e).symm
    have zb' : M z ≠ b := fun e => zB (B.mate_rev hz e).symm
    have zA' : M z ≠ M a := fun e => za (hrev.symm.trans ((congrArg M e).trans hma))
    have zB' : M z ≠ M b := fun e => zb (hrev.symm.trans ((congrArg M e).trans hmb))
    have nz : N z = M z := by simp [N, za, zb, zA, zB]
    have nz' : N (M z) = M (M z) := by simp [N, za', zb', zA', zB']
    rw [nz, nz']
    exact ⟨hz', hstep, hrev⟩
  exact hn ((B.matching.2 N hp a ((B.ends a).mp ha)).symm.trans na)

end Sahbi.Crossing
