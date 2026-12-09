import Mathlib

open MeasureTheory Filter
open scoped BigOperators ENNReal Matrix Topology

theorem CDYCovarianceLogEnergy.gramHermitian (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) :
    (A * Aᴴ).IsHermitian := by
  exact Matrix.isHermitian_mul_conjTranspose_self A

noncomputable def CDYCovarianceLogEnergy.gramEigenvalue (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ)
    (i : Fin n) : ℝ := (CDYCovarianceLogEnergy.gramHermitian n A).eigenvalues i

noncomputable def CDYCovarianceLogEnergy.empiricalSpectralMeasure (n : ℕ) (_hn : 0 < n)
    (A : Matrix (Fin n) (Fin n) ℂ) : Measure ℝ :=
  (n : ℝ≥0∞)⁻¹ • ∑ i : Fin n, Measure.dirac (CDYCovarianceLogEnergy.gramEigenvalue n A i / n)

def CDYCovarianceLogEnergy.EntryLaw (μ : Measure ℂ) : Prop :=
  μ Set.univ = 1 ∧
    Integrable (fun z : ℂ => z) μ ∧
    Integrable (fun z : ℂ => ‖z‖ ^ 2) μ ∧
    (∫ z : ℂ, z ∂μ) = 0 ∧
    (∫ z : ℂ, ‖z‖ ^ 2 ∂μ) = 1

noncomputable def CDYCovarianceLogEnergy.matrixLaw (n : ℕ) (μ : Measure ℂ) :
    Measure (Matrix (Fin n) (Fin n) ℂ) :=
  Measure.map (fun f : Fin n × Fin n → ℂ => fun i j => f (i, j))
    (Measure.pi (fun _ : Fin n × Fin n => μ))

noncomputable def CDYCovarianceLogEnergy.meanSpectralMeasure (n : ℕ) (hn : 0 < n)
    (μ : Measure ℂ) : Measure ℝ :=
  (CDYCovarianceLogEnergy.matrixLaw n μ).bind (fun A => CDYCovarianceLogEnergy.empiricalSpectralMeasure n hn A)

noncomputable def CDYCovarianceLogEnergy.logPositiveKernel (x y : ℝ) : ℝ≥0∞ :=
  if x = y then ∞ else ENNReal.ofReal (max (Real.log (1 / |x - y|)) 0)

noncomputable def CDYCovarianceLogEnergy.logNegativeKernel (x y : ℝ) : ℝ≥0∞ :=
  if x = y then 0 else ENNReal.ofReal (max (-Real.log (1 / |x - y|)) 0)

noncomputable def CDYCovarianceLogEnergy.logarithmicEnergy (μ : Measure ℝ) : EReal :=
  (∫⁻ x, ∫⁻ y, CDYCovarianceLogEnergy.logPositiveKernel x y ∂μ ∂μ : EReal) -
    (∫⁻ x, ∫⁻ y, CDYCovarianceLogEnergy.logNegativeKernel x y ∂μ ∂μ : EReal)

noncomputable def CDYCovarianceLogEnergy.firstMoment (μ : Measure ℝ) : EReal :=
  ENNReal.toEReal (∫⁻ x, ENNReal.ofReal (max x 0) ∂μ)

noncomputable def CDYCovarianceLogEnergy.penalizedEnergy (μ : Measure ℝ) : EReal :=
  CDYCovarianceLogEnergy.logarithmicEnergy μ + CDYCovarianceLogEnergy.firstMoment μ

noncomputable def CDYCovarianceLogEnergy.marchenkoPasturDensity (x : ℝ) : ℝ≥0∞ :=
  if 0 < x then
    ENNReal.ofReal (Real.sqrt (max (4 - x) 0) /
      (2 * Real.pi * Real.sqrt x))
  else 0

noncomputable def CDYCovarianceLogEnergy.marchenkoPastur : Measure ℝ :=
  Measure.withDensity (Measure.restrict MeasureTheory.volume (Set.Ici 0))
    CDYCovarianceLogEnergy.marchenkoPasturDensity

/-- Chafaï–Dadoun–Youssef, Question 1.3 for square sample covariance matrices. -/
def wishpool_target_prop : Prop :=
  ∀ (μ : Measure ℂ), CDYCovarianceLogEnergy.EntryLaw μ →
    (∀ n : ℕ,
      CDYCovarianceLogEnergy.penalizedEnergy (CDYCovarianceLogEnergy.meanSpectralMeasure (n + 2) (by omega) μ) ≤
        CDYCovarianceLogEnergy.penalizedEnergy (CDYCovarianceLogEnergy.meanSpectralMeasure (n + 1) (by omega) μ)) ∧
    Tendsto
      (fun n : ℕ => CDYCovarianceLogEnergy.penalizedEnergy (CDYCovarianceLogEnergy.meanSpectralMeasure (n + 1) (by omega) μ))
      atTop (nhds (CDYCovarianceLogEnergy.penalizedEnergy CDYCovarianceLogEnergy.marchenkoPastur))
