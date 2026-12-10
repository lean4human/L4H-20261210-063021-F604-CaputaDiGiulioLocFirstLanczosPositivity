import Mathlib

open Matrix
open scoped BigOperators Matrix.Norms.L2Operator

private noncomputable def lanczosInitialDensity {a b : ℕ}
    (v : Fin a × Fin b → ℂ) : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ :=
  Matrix.vecMulVec v (star v)

private noncomputable def lanczosJointDensity {a b : ℕ}
    (ψ : EuclideanSpace ℂ (Fin a × Fin b))
    (H : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) (t : ℝ) :
    Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ :=
  let U := NormedSpace.exp (t • ((-Complex.I) • H))
  U * lanczosInitialDensity ψ * Uᴴ

private noncomputable def lanczosRightPartialTrace {a b : ℕ}
    (X : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) :
    Matrix (Fin a) (Fin a) ℂ :=
  fun i j => ∑ k, X (i, k) (j, k)

private noncomputable def lanczosReducedDensity {a b : ℕ}
    (ψ : EuclideanSpace ℂ (Fin a × Fin b))
    (H : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) (t : ℝ) :
    Matrix (Fin a) (Fin a) ℂ :=
  lanczosRightPartialTrace (lanczosJointDensity ψ H t)

private noncomputable def lanczosReturnAmplitude {a b : ℕ}
    (ψ : EuclideanSpace ℂ (Fin a × Fin b))
    (H : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) (t : ℝ) : ℝ :=
  (Matrix.trace (lanczosReducedDensity ψ H t * lanczosReducedDensity ψ H 0)).re /
    (Matrix.trace (lanczosReducedDensity ψ H 0 * lanczosReducedDensity ψ H 0)).re

private noncomputable def lanczosMoment {a b : ℕ}
    (ψ : EuclideanSpace ℂ (Fin a × Fin b))
    (H : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) (n : ℕ) : ℝ :=
  iteratedDeriv n (lanczosReturnAmplitude ψ H) 0

/-- Finite-dimensional first-coefficient clause of the positivity conjecture (Eq. (3.5)). -/
def wishpool_target_prop : Prop :=
  ∀ (a b : ℕ) (ψ : EuclideanSpace ℂ (Fin a × Fin b))
    (H : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ),
  ‖ψ‖ = 1 → H.IsHermitian → 0 < (lanczosMoment ψ H 1)^2 - lanczosMoment ψ H 2
