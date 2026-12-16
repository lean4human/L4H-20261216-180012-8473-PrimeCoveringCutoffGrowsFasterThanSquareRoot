import Mathlib

def wishpool_target_prop : Prop :=
  let B : ℕ → ℕ := fun n =>
    sInf {cutoff : ℕ | ∃ residues : ℕ → ℕ,
      ∀ m : ℕ, 1 ≤ m → m ≤ n →
        ∃ p : ℕ, Nat.Prime p ∧ p ≤ cutoff ∧ m % p = residues p % p}
  ∀ C : ℝ, 0 < C →
    ∃ N : ℕ, ∀ n : ℕ, N < n →
      C * Real.sqrt (n : ℝ) < (B n : ℝ)
