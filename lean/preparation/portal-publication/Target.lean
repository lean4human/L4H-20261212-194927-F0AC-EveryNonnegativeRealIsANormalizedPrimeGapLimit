import Mathlib

def wishpool_target_prop : Prop := (
let p : ℕ → ℕ := fun k => Nat.nth Nat.Prime (k - 1)
∀ C : ℝ, 0 ≤ C →
  ∃ n : ℕ → ℕ, StrictMono n ∧ 2 ≤ n 0 ∧
    Filter.Tendsto
      (fun i => ((p (n i + 1) : ℝ) - (p (n i) : ℝ)) / Real.log (n i : ℝ))
      Filter.atTop (nhds C)
)
