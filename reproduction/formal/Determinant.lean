import Mathlib.Tactic.FinCases
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Matrix.ConjTranspose
import Mathlib.Data.Matrix.Notation
open Matrix

namespace Planon
variable {R : Type*} [CommRing R] [StarRing R] {n : Type*} [DecidableEq n] [Fintype n]

omit [Fintype n] in
theorem diagonalStar (d : n → R) :
    star (diagonal d) = diagonal (fun i => star (d i)) := by
  ext i j
  by_cases h : i = j
  · subst j; simp [Matrix.star_eq_conjTranspose]
  · simp [Matrix.star_eq_conjTranspose, h, Ne.symm h]

/-- Scaling one orthogonal line, expressed in an adapted basis. -/
theorem orthogonalLine (G : Matrix n n R) (k : n)
    (h : ∀ i, i ≠ k → G i k = 0 ∧ G k i = 0)
    (z : R) (hz : star z * z = 1) :
    let P := diagonal (fun i => if i = k then z else 1)
    star P * G * P = G ∧ P.det = z := by
  constructor
  · rw [diagonalStar]
    ext i j
    rw [mul_diagonal, diagonal_mul]
    by_cases hi : i = k
    · subst i
      by_cases hj : j = k
      · subst j
        simp only [if_true, mul_right_comm (star z) (G k k) z, hz, one_mul]
      · simp [h j hj]
    · by_cases hj : j = k
      · subst j; simp [h i hi]
      · simp [hi,hj]
  · rw [det_diagonal, Finset.prod_ite_eq']; simp

section FieldCase
variable {K : Type*} [Field K] [StarRing K]

theorem hilbertWitness (z : K) (hz : z * star z = 1) (hne : 1 + z ≠ 0) :
    (1 + z) / star (1 + z) = z := by
  rw [div_eq_iff (star_ne_zero.mpr hne), star_add, star_one, mul_add,
    mul_one, hz, add_comm]

/-- The diagonal realization on a hyperbolic plane over the fraction field. -/
theorem hyperbolic (G : Matrix (Fin 2) (Fin 2) K) (h₀ : G 0 0 = 0)
    (h₁ : G 1 1 = 0) (w : K) (hw : w ≠ 0) :
    let P := diagonal (fun i : Fin 2 => if i = 0 then w else (star w)⁻¹)
    star P * G * P = G ∧ P.det = w / star w := by
  constructor
  · rw [diagonalStar]
    ext i j
    rw [mul_diagonal, diagonal_mul]
    have hs := star_ne_zero.mpr hw
    fin_cases i <;> fin_cases j <;>
      simp [h₀, h₁, star_inv₀, mul_right_comm, hs, hw]
    rw [mul_right_comm, mul_inv_cancel₀ hs, one_mul]
  · simp [det_fin_two, div_eq_mul_inv]
end FieldCase

/-- Realize determinant z in arbitrary coordinates via an adapted field basis.
    Valuation bounds ensuring integrality of the conjugate are separate. -/
theorem transportedLine (H B C : Matrix n n R)
    (hb : B * C = 1) (k : n)
    (h : ∀ i, i ≠ k → (star B * H * B) i k = 0 ∧ (star B * H * B) k i = 0)
    (z : R) (hz : star z * z = 1) :
    let P := B * diagonal (fun i => if i = k then z else 1) * C
    star P * H * P = H ∧ P.det = z := by
  let D := diagonal (fun i => if i = k then z else 1)
  have hs : star C * star B = 1 := by rw [← StarMul.star_mul, hb, star_one]
  obtain ⟨hd,hdet⟩ := orthogonalLine _ k h z hz
  constructor
  · change star (B * D * C) * H * (B * D * C) = H
    calc
      _ = star C * (star D * (star B * H * B) * D) * C := by
        simp only [StarMul.star_mul, mul_assoc]
      _ = H := by
        rw [show star D * (star B * H * B) * D = _ from hd]
        simp only [mul_assoc, hb, mul_one, ← mul_assoc (star C) (star B), hs, one_mul]
  · have hh : B.det * C.det = 1 := by rw [← det_mul, hb, det_one]
    rw [det_mul, det_mul, hdet, mul_right_comm, hh, one_mul]

/-- Integral formulation with w and the inverse v of star w in the ring. -/
theorem integralPlane (G : Matrix (Fin 2) (Fin 2) R)
    (h₀ : G 0 0 = 0) (h₁ : G 1 1 = 0) (w v : R) (hv : star w * v = 1) :
    let P := diagonal (fun i : Fin 2 => if i = 0 then w else v)
    star P * G * P = G ∧ P.det = w * v := by
  have hw : star v * w = 1 := by
    have e := congrArg star hv
    simpa only [StarMul.star_mul, star_star, star_one] using e
  constructor
  · rw [diagonalStar]
    ext i j
    rw [mul_diagonal, diagonal_mul]
    fin_cases i <;> fin_cases j <;> simp [h₀, h₁]
    · rw [mul_right_comm, hv, one_mul]
    · rw [mul_right_comm, hw, one_mul]
  · simp [det_fin_two]
end Planon

#print axioms Planon.diagonalStar
#print axioms Planon.orthogonalLine
#print axioms Planon.hilbertWitness
#print axioms Planon.hyperbolic
#print axioms Planon.transportedLine
#print axioms Planon.integralPlane
