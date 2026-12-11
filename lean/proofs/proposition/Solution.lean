-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Analysis.RefinedBMV54

open RefinedBMV

private theorem hagele54_words_perm :
    (hagele54Words 5 4).Perm (balancedWords 5 4) := by
  first
  | exact List.Perm.refl _
  | simp only [hagele54Words, balancedWords, List.map_cons, List.map_nil,
      List.cons_append, List.nil_append]
    decide +kernel

open scoped ComplexOrder in
theorem wishpool_solution : wishpool_target_prop := by
  intro d A B hA hB
  have eval_eq (w : List Bool) : hagele54Eval A B w = evalWord A B w := by
    induction w with
    | nil => rfl
    | cons letter w ih => cases letter <;> simp [hagele54Eval, evalWord, ih]
  change _ ≤ ((hagele54Words 5 4).map
    fun w ↦ (Matrix.trace (hagele54Eval A B w)).re).sum
  simp only [eval_eq]
  rw [(hagele54_words_perm.map fun w ↦ (Matrix.trace (evalWord A B w)).re).sum_eq]
  exact RefinedBMV.product_bound54 A B hA hB.isHermitian
