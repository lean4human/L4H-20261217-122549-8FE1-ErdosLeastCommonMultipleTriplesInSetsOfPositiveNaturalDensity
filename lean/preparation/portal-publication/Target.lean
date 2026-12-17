import Mathlib

/-- Erdős's least common multiple question for sets of positive natural density. -/
def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ A : Set ℕ, 0 ∉ A →
      let density : ℕ → ℝ := fun N =>
        (((Finset.Icc 1 N).filter fun n => n ∈ A).card : ℝ) / (N : ℝ)
      (∃ d : ℝ, 0 < d ∧ Filter.Tendsto density Filter.atTop (nhds d)) →
        ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A,
          a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ Nat.lcm a b = c
