import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Finite V] (G : SimpleGraph V), G.Connected →
    let pairCount : V → V → ℕ := fun v u =>
      Nat.card {H : G.Subgraph // H.Connected ∧ ({v, u} : Set V) ⊆ H.verts}
    let eccentricSubgraphNumber : V → ℕ := fun v =>
      sInf (Set.range (pairCount v))
    let coreVertices : Set V :=
      {v | ∀ w : V, eccentricSubgraphNumber w ≤ eccentricSubgraphNumber v}
    let noCut : G.Subgraph → Prop := fun H =>
      H.Connected ∧ ∀ z : V, (H.induce (H.verts ∩ ({z}ᶜ : Set V))).Preconnected
    ∃ B : G.Subgraph, Maximal noCut B ∧ coreVertices ⊆ B.verts
