import Mathlib

open scoped ComplexOrder MatrixOrder Topology Matrix.Norms.L2Operator

/-- Enumerate ordered words with a given number of first and second letters. -/
def hagele54Words : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hagele54Words 0 b).map (false :: ·)
  | a + 1, 0 => (hagele54Words a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (hagele54Words a (b + 1)).map (true :: ·) ++
      (hagele54Words (a + 1) b).map (false :: ·)

/-- Evaluate an ordered word by multiplying its matrix letters. -/
noncomputable def hagele54Eval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hagele54Eval A B w
  | false :: w => B * hagele54Eval A B w

/-- The spectral-power product bound (E₅,₄), scaled by the 126 ordered words. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (A B : Matrix (Fin d) (Fin d) ℂ), A.PosSemidef → B.PosSemidef →
    126 * (Matrix.trace (((A ^ (5 / 4 : ℝ)) * B) ^ 4)).re ≤
      ((hagele54Words 5 4).map fun w ↦ (Matrix.trace (hagele54Eval A B w)).re).sum
