import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    G.IsAcyclic →
      let independentCount : ℕ → ℕ := fun k => (G.indepSetFinset k).card
      ∃ p : ℕ,
        (∀ k : ℕ, k < p → independentCount k ≤ independentCount (k + 1)) ∧
        (∀ k : ℕ, p ≤ k → independentCount (k + 1) ≤ independentCount k)
