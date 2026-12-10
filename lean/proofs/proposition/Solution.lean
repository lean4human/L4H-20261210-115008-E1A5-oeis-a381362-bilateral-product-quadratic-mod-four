-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.BilateralProductModFour

open D5.S1.Recurrence.Bilateral.BilateralProductModFour

theorem wishpool_solution : wishpool_target_prop := by
  intro A h0 hEq n hn
  have hA : A = generatingSeries 2 :=
    generating_unique 2 le_rfl A h0 (by
      simpa only [hannaA381362Term, hannaA381362Laurent, laurentTerm, embed] using hEq)
  rw [hA]
  simpa only [generatingSeries, PowerSeries.coeff_mk] using hanna_conjecture_a381362 n hn
