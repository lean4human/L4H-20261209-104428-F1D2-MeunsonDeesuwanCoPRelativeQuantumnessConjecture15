import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.ExpLog.Basic
import Mathlib.LinearAlgebra.TensorProduct.Matrix

open scoped ComplexOrder MatrixOrder Matrix.Norms.L2Operator

abbrev CoPRelativeQuantumness.Mat (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

abbrev CoPRelativeQuantumness.Channel (d : ℕ) :=
  CoPRelativeQuantumness.Mat d →ₗ[ℂ] CoPRelativeQuantumness.Mat d

def CoPRelativeQuantumness.IsDensity {d : ℕ} (A : CoPRelativeQuantumness.Mat d) : Prop :=
  A.PosSemidef ∧ Matrix.trace A = 1

noncomputable def CoPRelativeQuantumness.reg {d : ℕ} (ε : ℝ)
    (A : CoPRelativeQuantumness.Mat d) : CoPRelativeQuantumness.Mat d :=
  (1 - ε) • A + (ε / d) • 1

/-- The negative of the regularized Cu-Q functional at order zero. -/
noncomputable def CoPRelativeQuantumness.Q {d : ℕ}
    (A B : CoPRelativeQuantumness.Mat d) : ℝ :=
  -(1 / ((0 : ℝ) - 1) * Real.log (Matrix.trace
    (A * NormedSpace.exp (((0 : ℝ) - 1) • (CFC.log A - CFC.log B)))).re)

/-- The channel tensored with the identity on matrices of an ancillary system. -/
noncomputable def CoPRelativeQuantumness.amplify {d : ℕ}
    (N : CoPRelativeQuantumness.Channel d) (k : ℕ) :
    Matrix (Fin d × Fin k) (Fin d × Fin k) ℂ →ₗ[ℂ]
      Matrix (Fin d × Fin k) (Fin d × Fin k) ℂ :=
  let basis := (Matrix.stdBasis ℂ (Fin d) (Fin d)).tensorProduct
    (Matrix.stdBasis ℂ (Fin k) (Fin k))
  let coefficients := LinearMap.toMatrix basis basis
    (TensorProduct.map N (LinearMap.id : CoPRelativeQuantumness.Channel k))
  let pairs := Equiv.prodProdProdComm (Fin d) (Fin d) (Fin k) (Fin k)
  let matrixBasis := Matrix.stdBasis ℂ (Fin d × Fin k) (Fin d × Fin k)
  Matrix.toLin matrixBasis matrixBasis (Matrix.reindex pairs pairs coefficients)

/-- Complete positivity at every finite amplification and trace preservation. -/
def CoPRelativeQuantumness.IsCPTP {d : ℕ} (N : CoPRelativeQuantumness.Channel d) : Prop :=
  (∀ (k : ℕ) (X : Matrix (Fin d × Fin k) (Fin d × Fin k) ℂ),
    X.PosSemidef → (CoPRelativeQuantumness.amplify N k X).PosSemidef) ∧
  ∀ A, Matrix.trace (N A) = Matrix.trace A

/-- The channel preserves commutativity of every commuting pair of density matrices. -/
def CoPRelativeQuantumness.IsCoP {d : ℕ} (N : CoPRelativeQuantumness.Channel d) : Prop :=
  ∀ A B, CoPRelativeQuantumness.IsDensity A → CoPRelativeQuantumness.IsDensity B →
    A * B = B * A → N A * N B = N B * N A

/-- The support of a positive semidefinite matrix is its range. -/
def CoPRelativeQuantumness.supp {d : ℕ} (A : CoPRelativeQuantumness.Mat d) :
    Submodule ℂ (Fin d → ℂ) :=
  LinearMap.range (Matrix.toLin' A)

/-- Conjecture 15 of Meunson and Deesuwan, arXiv:2606.31205v1. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (ρ σ : CoPRelativeQuantumness.Mat d) (ε : ℝ)
    (N : CoPRelativeQuantumness.Channel d),
    CoPRelativeQuantumness.IsDensity ρ → CoPRelativeQuantumness.IsDensity σ →
    ρ * σ ≠ σ * ρ → 0 < ε → ε < 1 →
    CoPRelativeQuantumness.IsCPTP N → CoPRelativeQuantumness.IsCoP N →
    CoPRelativeQuantumness.supp (N (CoPRelativeQuantumness.reg ε ρ)) ≤
      CoPRelativeQuantumness.supp (N (CoPRelativeQuantumness.reg ε σ)) →
    CoPRelativeQuantumness.Q (N (CoPRelativeQuantumness.reg ε ρ))
        (N (CoPRelativeQuantumness.reg ε σ)) ≤
      CoPRelativeQuantumness.Q (CoPRelativeQuantumness.reg ε ρ)
        (CoPRelativeQuantumness.reg ε σ) ∧
    0 ≤ CoPRelativeQuantumness.Q (N (CoPRelativeQuantumness.reg ε ρ))
      (N (CoPRelativeQuantumness.reg ε σ))
