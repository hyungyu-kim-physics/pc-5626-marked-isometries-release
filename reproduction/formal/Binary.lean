import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/- The critical binary correction for arbitrary finite index types.
   Matrices are given by their coefficients. -/
namespace Planon
open Finset
variable {ι : Type*} [DecidableEq ι]

private lemma twice (x : ZMod 2) : x+x=0 :=
  (by decide : ∀ y : ZMod 2, y+y=0) x

private lemma symmetricSum (s : Finset ι) (a : ι → ι → ZMod 2)
    (ha : ∀ i j, a i j = a j i) :
    (∑ i ∈ s, ∑ j ∈ s, a i j) = ∑ i ∈ s, a i i := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert b t hb ih =>
    simp only [sum_insert hb, sum_add_distrib, ih]
    have hh : (∑ i ∈ t, a i b) = ∑ i ∈ t, a b i := by
      exact sum_congr rfl (fun i _ => ha i b)
    rw [hh, add_assoc, ← add_assoc (∑ i ∈ t, a b i), twice, zero_add]

theorem binaryCorrection [Fintype ι] (c f : ι → ZMod 2) :
    (∃ Z : ι → ι → ZMod 2, (∀ i j, Z i j = Z j i) ∧
      ∀ i, Z i i + (∑ j, Z i j * c j) = f i) ↔ (∑ i, f i * c i) = 0 := by
  constructor
  · rintro ⟨Z,hZ,hf⟩
    have hh := symmetricSum univ (fun i j => Z i j * c j * c i)
      (by intro i j; dsimp only; rw [hZ i j, mul_right_comm])
    have idm : ∀ x : ZMod 2, x*x=x := by decide
    simp only [← hf, add_mul, sum_add_distrib, sum_mul]
    rw [hh]
    simp only [mul_assoc, idm, twice]
  · intro h
    by_cases hz : ∀ i, c i = 0
    · refine ⟨fun i j => if i = j then f i else 0, ?_, ?_⟩
      · intro i j
        by_cases he : i = j
        · subst j; simp
        · simp [he, Ne.symm he]
      · intro i; simp [hz]
    · push_neg at hz
      obtain ⟨p,hp⟩ := hz
      have h1 : c p = 1 := (by decide : ∀ x : ZMod 2, x ≠ 0 → x = 1) _ hp
      let e := fun i : ι => if i = p then (1 : ZMod 2) else 0
      have he : (∑ j, e j * c j) = 1 := by simp [e, h1]
      refine ⟨fun i j => f i * e j + e i * f j, ?_, ?_⟩
      · intro i j; dsimp only; rw [mul_comm (f i), mul_comm (e i), add_comm]
      · intro i
        simp only [add_mul, mul_assoc, sum_add_distrib, ← mul_sum, h, he, mul_one,
          mul_zero, add_zero]
        rw [mul_comm (e i), twice, zero_add]
end Planon
#print axioms Planon.binaryCorrection
