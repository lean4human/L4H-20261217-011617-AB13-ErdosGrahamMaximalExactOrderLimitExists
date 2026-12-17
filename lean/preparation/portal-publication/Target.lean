import Mathlib

private def erdos336Represents (A : Set ℕ) (k n : ℕ) : Prop :=
  ∃ terms : List ℕ, terms.length = k ∧ (∀ a ∈ terms, a ∈ A) ∧ terms.sum = n

private def erdos336EventuallyAtMost (A : Set ℕ) (r : ℕ) : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∃ k : ℕ, k ≤ r ∧ erdos336Represents A k n

private def erdos336EventuallyExactly (A : Set ℕ) (k : ℕ) : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n → erdos336Represents A k n

private def erdos336Attainable (r k : ℕ) : Prop :=
  ∃ A : Set ℕ,
    (erdos336EventuallyAtMost A r ∧ ∀ s : ℕ, s < r → ¬ erdos336EventuallyAtMost A s) ∧
    (erdos336EventuallyExactly A k ∧
      ∀ j : ℕ, j < k → ¬ erdos336EventuallyExactly A j)

/-- Erdős and Graham's first concluding question: the normalized greatest
finite exact order among bases of ordinary order r converges. -/
def wishpool_target_prop : Prop :=
  ∃ (g : ℕ → ℕ) (c : ℝ),
    (∀ r : ℕ, 2 ≤ r → IsGreatest {k : ℕ | erdos336Attainable r k} (g r)) ∧
    Filter.Tendsto (fun r : ℕ => (g r : ℝ) / (r : ℝ) ^ 2) Filter.atTop (nhds c)
