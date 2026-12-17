import Mathlib

-- Lean index n represents source index n + 1.
def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ,
    StrictMono a →
    2 ≤ a 0 →
    (∃ r s : ℚ,
      HasSum (fun n : ℕ => (1 : ℝ) / (a n : ℝ)) (r : ℝ) ∧
      HasSum (fun n : ℕ => (1 : ℝ) / ((a n : ℝ) - 1)) (s : ℝ)) →
    Filter.Tendsto (fun n : ℕ => Real.rpow (a n : ℝ) (1 / ((2 : ℝ) ^ (n + 1))))
      Filter.atTop (nhds (1 : ℝ))
