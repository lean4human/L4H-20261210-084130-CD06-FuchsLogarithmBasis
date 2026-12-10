import Mathlib

open Matrix
open scoped Kronecker MatrixOrder ComplexOrder

noncomputable def fuchsKroneckerSum {d : ℕ} (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  (1 : Matrix (Fin d) (Fin d) ℂ) ⊗ₖ X + X.map star ⊗ₖ (1 : Matrix (Fin d) (Fin d) ℂ)

noncomputable def fuchsLogArgument {d : ℕ} (ρ₀ ρ₁ : Matrix (Fin d) (Fin d) ℂ) (t : ℝ) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  1 + (t : ℂ) • ((CFC.sqrt (fuchsKroneckerSum ρ₀))⁻¹ * fuchsKroneckerSum (ρ₁ - ρ₀) * (CFC.sqrt (fuchsKroneckerSum ρ₀))⁻¹)

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (ρ₀ ρ₁ : Matrix (Fin d) (Fin d) ℂ), ρ₀.PosDef → ρ₁.PosDef →
    ρ₀.trace = 1 → ρ₁.trace = 1 → (ρ₁ - ρ₀).det ≠ 0 →
    ∀ t : ℝ, 0 < t → t ≤ 1 →
      ∃ U ∈ unitaryGroup (Fin d) ℂ,
        (fuchsLogArgument (star U * ρ₀ * U) (star U * ρ₁ * U) t).IsDiag
