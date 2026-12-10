import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.WellKnown

open PowerSeries

noncomputable def hannaA381362Laurent : PowerSeries ℤ →+* LaurentSeries ℚ :=
  (HahnSeries.ofPowerSeries ℤ ℚ).comp (PowerSeries.map (Int.castRingHom ℚ))

noncomputable def hannaA381362Term (A : PowerSeries ℤ) (j : ℤ) : LaurentSeries ℚ :=
  let x := hannaA381362Laurent X
  let B := hannaA381362Laurent A
  x ^ j * B ^ j * (B ^ j + x) ^ (2 * j - 1) * (x ^ j + B) ^ (2 * j - 1)

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ,
    constantCoeff A = 1 →
    (∀ N K : ℕ, N ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K, (hannaA381362Term A j).coeff (N : ℤ)) =
        if N = 0 then (1 / 2 : ℚ) else 0) →
    ∀ n : ℕ, 0 < n → coeff n A % 4 = 2
