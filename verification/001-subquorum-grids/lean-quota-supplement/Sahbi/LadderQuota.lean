import Sahbi.FaceQuota

/- An edge-saturated union of full squares is closed at all its vertices:
   two full squares cannot meet just at a vertex of occupied degree three. -/
namespace Sahbi.Crossing
open Finset
open scoped Classical

variable {O P K : Point → Prop} {M : Point → Point} {w h : Int} {c d z : Point}

/-- Every member of K lies in a full square of K. -/
def CoveredByFaces (P K : Point → Prop) : Prop :=
  ∀ z, K z → ∃ c, unitFace P z c ∧ K (z.1+c.1,z.2) ∧ K (z.1,z.2+c.2) ∧
    K (z.1+c.1,z.2+c.2)

/-- A face sharing an edge with a face of K is included. Each such common
    edge has a common anchor and the same horizontal or vertical direction. -/
def EdgeSaturated (P K : Point → Prop) : Prop :=
  ∀ z, K z → ∀ c, unitFace P z c →
    K (z.1+c.1,z.2) → K (z.1,z.2+c.2) → K (z.1+c.1,z.2+c.2) →
    ∀ d, unitFace P z d → (c.1=d.1 ∨ c.2=d.2) →
    K (z.1+d.1,z.2) ∧ K (z.1,z.2+d.2) ∧ K (z.1+d.1,z.2+d.2)

theorem Board.faces_share_edge (B : Board O P M w h) (hc : unitFace P z c)
    (hd : unitFace P z d) : c.1=d.1 ∨ c.2=d.2 := by
  obtain ⟨hc₁,hc₂,hp,hx,hy,_⟩ := hc
  obtain ⟨hd₁,hd₂,_,hx',hy',_⟩ := hd
  by_contra hn
  have hw : O (west z) ∧ O (east z) := by
    change O (z.1-1,z.2) ∧ O (z.1+1,z.2)
    rcases (show (z.1+c.1=z.1-1 ∧ z.1+d.1=z.1+1) ∨
        (z.1+d.1=z.1-1 ∧ z.1+c.1=z.1+1) by omega) with ⟨e,f⟩|⟨e,f⟩
    · rw [← e, ← f]
      exact ⟨B.sub _ hx,B.sub _ hx'⟩
    · rw [← e, ← f]
      exact ⟨B.sub _ hx',B.sub _ hx⟩
  have hv : O (south z) ∧ O (north z) := by
    change O (z.1,z.2-1) ∧ O (z.1,z.2+1)
    rcases (show (z.2+c.2=z.2-1 ∧ z.2+d.2=z.2+1) ∨
        (z.2+d.2=z.2-1 ∧ z.2+c.2=z.2+1) by omega) with ⟨e,f⟩|⟨e,f⟩
    · rw [← e, ← f]
      exact ⟨B.sub _ hy,B.sub _ hy'⟩
    · rw [← e, ← f]
      exact ⟨B.sub _ hy',B.sub _ hy⟩
  have ht := B.triple z hp
  rw [bit_of hw.1, bit_of hw.2, bit_of hv.1, bit_of hv.2] at ht
  omega

theorem Board.closed_of_saturated (B : Board O P M w h)
    (cov : CoveredByFaces P K) (sat : EdgeSaturated P K) : FaceClosed P K := by
  intro z hz d hd
  obtain ⟨c,hc,hx,hy,hg⟩ := cov z hz
  exact sat z hz c hc hx hy hg d hd (B.faces_share_edge hc hd)

/-- In particular, K can be the vertex set of a single maximal
    edge-connected family of full squares. -/
theorem Board.ladder_quota (B : Board O P M w h)
    (cov : CoveredByFaces P K) (sat : EdgeSaturated P K) :
    |∑ z ∈ (mass K w h).filter (loneFace P),
      vacancy O z * (if faceEdge P M z then 1 else -1)| ≤
      (∑ z ∈ (mass K w h).filter (fun z => vacancy O z = 0), vDeg P z) -
        ((mass K w h).filter (rimH h)).card := by
  have kp (z : Point) (hz : K z) : P z := by
    obtain ⟨_,hc,_⟩ := cov z hz
    exact hc.2.2.1
  exact B.face_quota kp (B.closed_of_saturated cov sat)

end Sahbi.Crossing
