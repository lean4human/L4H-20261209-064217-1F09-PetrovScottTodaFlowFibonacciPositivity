import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Support

open MeasureTheory

/-- The determinant \(A_n\) of (2.10), with the source's one-based sequence indices. -/
noncomputable def PetrovScottToda.A (x y : ℕ → ℝ) (n : ℕ) : ℝ :=
  Matrix.det (Matrix.of fun i j : Fin n =>
    if i = j then x (i.val + 1)
    else if j.val = i.val + 1 then y (i.val + 1)
    else if i.val = j.val + 1 then 1 else 0)

/-- The determinant \(B_k\) of (2.10) after shifting both sequences by \(r\). -/
noncomputable def PetrovScottToda.B (x y : ℕ → ℝ) (k r : ℕ) : ℝ :=
  Matrix.det (Matrix.of fun i j : Fin (k + 1) =>
    if i.val = 0 ∧ j.val = 0 then y (r + 1)
    else if i.val = 0 ∧ j.val = 1 then x (r + 1) * y (r + 2)
    else if i = j then x (r + i.val + 2)
    else if j.val = i.val + 1 then y (r + i.val + 2)
    else if i.val = j.val + 1 then 1 else 0)

/-- The equivalent determinant criterion for strict Fibonacci positivity in §4.1. -/
def PetrovScottToda.FibonacciPositive (x y : ℕ → ℝ) : Prop :=
  (∀ n : ℕ, 0 < PetrovScottToda.A x y n) ∧
    (∀ k r : ℕ, 0 < PetrovScottToda.B x y k r)

/-- An infinitely supported nonnegative Borel measure on the nonnegative real axis
with all moments finite, as in §7.1. -/
def PetrovScottToda.StieltjesMeasure (ν : Measure ℝ) : Prop :=
  ν (Set.Iio 0) = 0 ∧ ν.support.Infinite ∧
    ∀ n : ℕ, Integrable (fun t : ℝ => t ^ n) ν

/-- The Hankel matrix of the measure reweighted by `exp (ϱ * t)`.
Shift zero gives `Hₙ` of (7.5) and shift one gives its shifted Hankel matrix. -/
noncomputable def PetrovScottToda.hankel (ν : Measure ℝ) (ϱ : ℝ) (n shift : ℕ) :
    Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of fun i j =>
    ∫ t : ℝ, t ^ (i.val + j.val + shift) * Real.exp (ϱ * t) ∂ν

/-- The determinant of the unshifted Hankel matrix, with `Δ₀ = 1`. -/
noncomputable def PetrovScottToda.delta (ν : Measure ℝ) (ϱ : ℝ) (n : ℕ) : ℝ :=
  (PetrovScottToda.hankel ν ϱ n 0).det

/-- The trace of the product of the inverse unshifted matrix and the shifted matrix. -/
noncomputable def PetrovScottToda.hankelTrace (ν : Measure ℝ) (ϱ : ℝ) (n : ℕ) : ℝ :=
  ((PetrovScottToda.hankel ν ϱ n 0)⁻¹ * PetrovScottToda.hankel ν ϱ n 1).trace

/-- The diagonal sequence of the Toda flow from (7.5), indexed from one. -/
noncomputable def PetrovScottToda.x (ν : Measure ℝ) (ϱ : ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 =>
      PetrovScottToda.hankelTrace ν ϱ (n + 1) - PetrovScottToda.hankelTrace ν ϱ n

/-- The superdiagonal sequence of the Toda flow from (7.5), with the boundary value
`y₀ = 0` for the chain equation. -/
noncomputable def PetrovScottToda.y (ν : Measure ℝ) (ϱ : ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 =>
      PetrovScottToda.delta ν ϱ n * PetrovScottToda.delta ν ϱ (n + 2) /
        (PetrovScottToda.delta ν ϱ (n + 1)) ^ 2

/-- Petrov–Scott Problem 7.5, preservation of the space of Fibonacci-positive
specializations for Toda times in a common left neighborhood of zero. -/
def wishpool_target_prop : Prop :=
  ∃ R : ℝ, 0 < R ∧
    ∀ ν : Measure ℝ, PetrovScottToda.StieltjesMeasure ν →
      PetrovScottToda.FibonacciPositive (PetrovScottToda.x ν 0) (PetrovScottToda.y ν 0) →
      ∀ ϱ : ℝ, -R < ϱ → ϱ ≤ 0 →
        PetrovScottToda.FibonacciPositive (PetrovScottToda.x ν ϱ) (PetrovScottToda.y ν ϱ)
