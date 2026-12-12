-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.BilateralProductModFour

open D5.S1.Recurrence.Bilateral.BilateralProductModFour

theorem wishpool_solution : wishpool_target_prop := by
  intro A h0 hEq n hn
  have hTwo : ((2 : ℕ) : ℤ) = (2 : ℤ) := by
    norm_num
  have hTerm (j : ℤ) : laurentTerm 2 A j = hannaA381362Term A j := by
    simp only [laurentTerm, hannaA381362Term, embed, hannaA381362Laurent, hTwo] <;> rfl
  have hA : A = generatingSeries 2 := by
    apply generating_unique 2 le_rfl A h0
    intro N K hNK
    simp only [hTerm]
    exact hEq N K hNK
  rw [hA]
  simpa only [generatingSeries, PowerSeries.coeff_mk] using hanna_conjecture_a381362 n hn
