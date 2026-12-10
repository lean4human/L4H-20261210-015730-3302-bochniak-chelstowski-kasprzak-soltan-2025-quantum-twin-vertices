import Mathlib

open SimpleGraph

open Classical in
/-- The adjacency matrix acting on complex functions on the vertices. -/
noncomputable def BochniakQuantumTwins.adjacencyOperator {V : Type} [Fintype V]
    (G : SimpleGraph V) : (V → ℂ) →ₗ[ℂ] (V → ℂ) :=
  Matrix.toLin' (G.adjMatrix ℂ)

/-- Two distinct algebra homomorphisms agreeing on every adjacency output. -/
def BochniakQuantumTwins.HasTwinsIn {V : Type} [Fintype V]
    (G : SimpleGraph V) (B : Type) [Ring B] [Algebra ℂ B] : Prop :=
  ∃ ρ₁ ρ₂ : (V → ℂ) →ₐ[ℂ] B, ρ₁ ≠ ρ₂ ∧
    ∀ f, ρ₁ (BochniakQuantumTwins.adjacencyOperator G f) =
      ρ₂ (BochniakQuantumTwins.adjacencyOperator G f)

abbrev BochniakQuantumTwins.prism : SimpleGraph (Fin 2 × Fin 5) :=
  completeGraph (Fin 2) □ completeGraph (Fin 5)

abbrev BochniakQuantumTwins.cycleProduct : SimpleGraph (Fin 4 × Fin 3) :=
  cycleGraph 4 □ cycleGraph 3

abbrev BochniakQuantumTwins.tesseract : SimpleGraph (Fin 4 → Bool) :=
  { Adj u v := hammingDist u v = 1
    symm := ⟨fun _ _ h => by rwa [hammingDist_comm]⟩
    loopless := ⟨fun _ h => by simp at h⟩ }

/-- Existence for at least one graph, expressed as the negation of universal absence. -/
def wishpool_target_prop : Prop :=
  ¬ (∀ (B : Type) [Ring B] [Algebra ℂ B],
    ¬ BochniakQuantumTwins.HasTwinsIn BochniakQuantumTwins.prism B ∧
    ¬ BochniakQuantumTwins.HasTwinsIn BochniakQuantumTwins.cycleProduct B ∧
    ¬ BochniakQuantumTwins.HasTwinsIn BochniakQuantumTwins.tesseract B)
