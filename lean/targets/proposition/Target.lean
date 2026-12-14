import Mathlib

open MeasureTheory
open scoped BigOperators ENNReal

def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ), 0 < m → 0 < n → ∀ (entries : Fin m → Fin n → ℝ),
    (∀ i j, 0 < entries i j) →
      let α (i : Fin m) : ℝ := ∑ j : Fin n, entries i j
      let β (j : Fin n) : ℝ := ∑ i : Fin m, entries i j
      let ratio (t : ℝ) : ℝ :=
        ((∏ i : Fin m, Real.Gamma (1 + α i * t)) *
          (∏ j : Fin n, Real.Gamma (1 + β j * t))) /
          (∏ i : Fin m, ∏ j : Fin n, Real.Gamma (1 + entries i j * t)) ^ 2
      let kernel (s c : ℝ) : ℝ := (Real.exp (s / c) - 1)⁻¹
      let density (s : ℝ) : ℝ :=
        (∑ i : Fin m, kernel s (α i)) +
          (∑ j : Fin n, kernel s (β j)) -
          2 * (∑ i : Fin m, ∑ j : Fin n, kernel s (entries i j))
      let σ : Measure ℝ :=
        (volume.restrict (Set.Ioi (0 : ℝ))).withDensity
          (fun s => ENNReal.ofReal (density s))
      let a : ℝ := 0
      let b : ℝ := 0
      let integrand (t s : ℝ) : ℝ := 1 - Real.exp (-(t * s))
      0 ≤ a ∧ 0 ≤ b ∧
        (∀ s : ℝ, 0 < s → 0 ≤ density s) ∧
        (∫⁻ s : ℝ, ENNReal.ofReal (min 1 s) ∂σ) < ⊤ ∧
        ∀ t : ℝ, 0 < t →
          Integrable (integrand t) σ ∧
            HasDerivAt (fun u : ℝ => Real.log (ratio u))
              (a + b * t + (∫ s : ℝ, integrand t s ∂σ)) t
