import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Data.Matrix.ConjTranspose
import Mathlib.Tactic.NoncommRing
import Mathlib.Topology.Algebra.Star
import Mathlib.Topology.Algebra.Ring.Basic

/- PC-5626. One-step lifting with a scaled inverse, independent of determinant.
   The involution on square matrices is conjugate transpose. -/
namespace Planon
section Lift
variable {R A : Type*} [CommRing R] [StarRing R] [Ring A] [StarRing A]
  [Algebra R A] [StarModule R A]

theorem scaledStep (u : R) (hu : star u = u)
    (a k : ℕ) (hk : a + 1 ≤ k) (G H D Y E : A)
    (hG : G = H + (u ^ k) • E) (hD : star D = D)
    (hL : D * G = (u ^ a) • (1 : A)) (hR : G * D = (u ^ a) • (1 : A))
    (hY : star Y + Y = u • E) :
    let P := 1 - (u ^ (k - a - 1)) • (D * Y)
    star P * G * P = H + (u ^ (2 * k - a - 2)) • (star Y * D * Y) := by
  let m := k - a - 1
  let X := (u ^ m) • (D * Y)
  have l : star X * G = (u ^ (m+a)) • star Y := by
    dsimp only [X]
    rw [star_smul, star_pow, hu, star_mul, hD, smul_mul_assoc, mul_assoc,
        hL, mul_smul_comm, mul_one, smul_smul, pow_add]
  have r : G * X = (u ^ (m+a)) • Y := by
    dsimp only [X]
    rw [mul_smul_comm, ← mul_assoc, hR, smul_mul_assoc, one_mul, smul_smul, pow_add]
  have lin : star X * G + G * X = (u ^ k) • E := by
    rw [l, r, ← smul_add, hY, smul_smul, ← pow_succ, show m+a+1=k by unfold m; omega]
  have quad : star X * G * X = (u ^ (2*k-a-2)) • (star Y * D * Y) := by
    rw [l]
    dsimp only [X]
    rw [smul_mul_assoc, mul_smul_comm, ← mul_assoc, smul_smul, ← pow_add,
        show m+a+m=2*k-a-2 by unfold m; omega]
  change star (1 - X) * G * (1 - X) = _
  rw [star_sub, star_one]
  calc
    _ = G - (star X * G + G * X) + star X * G * X := by noncomm_ring
    _ = _ := by rw [lin, quad, hG, add_sub_cancel_right]

theorem matrixStep {n : Type*} [Fintype n] [DecidableEq n]
    (u : R) (hu : star u = u) (a k : ℕ) (hk : a + 1 ≤ k)
    (G H D Y E : Matrix n n R)
    (hG : G = H + (u ^ k) • E) (hD : star D = D)
    (hL : D * G = (u ^ a) • (1 : Matrix n n R))
    (hR : G * D = (u ^ a) • (1 : Matrix n n R))
    (hY : star Y + Y = u • E) :
    let P := 1 - (u ^ (k - a - 1)) • (D * Y)
    star P * G * P = H + (u ^ (2 * k - a - 2)) • (star Y * D * Y) :=
  scaledStep u hu a k hk G H D Y E hG hD hL hR hY
end Lift

theorem growth (a k : ℕ) (h : a + 3 ≤ k) :
    k + 1 ≤ 2*k-a-2 ∧ 2 ≤ k-a-1 ∧
    (2*k-a-2) - (a+2) = 2 * (k - (a+2)) := by omega

def depth (a k : ℕ) : ℕ → ℕ
  | 0 => k
  | n+1 => 2 * depth a k n - a - 2

theorem invariant (a k : ℕ) (h : a + 3 ≤ k) (n : ℕ) :
    k + n ≤ depth a k n ∧ n + 2 ≤ depth a k n - a - 1 := by
  induction n with
  | zero => simp [depth]; omega
  | succ i ih => rw [depth]; omega

section Transport
variable {R A : Type*} [CommRing R] [Ring A] [StarRing A] [Algebra R A]

/-- Under integral congruence, transport a scaled inverse
    using an integral inverse Q of P, with no determinant denominator. -/
theorem transport (s : R) (G D P Q : A) (hD : star D = D)
    (hL : D * G = s • (1 : A)) (hR : G * D = s • (1 : A))
    (hp : P * Q = 1) (hq : Q * P = 1) :
    let G' := star P * G * P
    let D' := Q * D * star Q
    star D' = D' ∧ D' * G' = s • (1 : A) ∧ G' * D' = s • (1 : A) := by
  have sp : star Q * star P = 1 := by rw [← star_mul, hp, star_one]
  have sq : star P * star Q = 1 := by rw [← star_mul, hq, star_one]
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · rw [star_mul, star_star, star_mul, hD, mul_assoc]
  · simp only [mul_assoc]
    rw [← mul_assoc (star Q) (star P), sp, one_mul, ← mul_assoc D G, hL,
        smul_mul_assoc, one_mul, mul_smul_comm, hq]
  · simp only [mul_assoc]
    rw [← mul_assoc P Q, hp, one_mul, ← mul_assoc G D, hR, smul_mul_assoc,
        one_mul, mul_smul_comm, sq]
end Transport

open Topology Filter

section Complete
variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
  [UniformSpace A] [IsUniformAddGroup A] [CompleteSpace A]
  [StarRing A] [ContinuousStar A] [ContinuousMul A] [T2Space A]

/-- The topology assumption says powers of u times integral elements
    lie uniformly in arbitrarily small additive subgroups. -/
theorem completeLift (u : R)
    (small : ∀ W ∈ 𝓝 (0 : A), ∃ B : AddSubgroup A, (B : Set A) ⊆ W ∧
      ∃ N : ℕ, ∀ j ≥ N, ∀ x : A, (u ^ j) • x ∈ B)
    (a k : ℕ) (h : a + 3 ≤ k) (H H' : A) (U : ℕ → A)
    (steps : ∀ n, ∃ x : A, U (n+1) - U n = (u ^ (depth a k n - a - 1)) • x)
    (error : ∀ n, ∃ y : A, star (U n) * H' * U n - H = (u ^ depth a k n) • y) :
    ∃ L, Tendsto U atTop (𝓝 L) ∧ star L * H' * L = H := by
  have c : CauchySeq U := by
    rw [cauchySeq_iff, uniformity_eq_comap_nhds_zero]
    intro V hv
    obtain ⟨W, hw, hwv⟩ := mem_comap.mp hv
    obtain ⟨B, hb, N, hn⟩ := small W hw
    have tail : ∀ i ≥ N, U i - U N ∈ B := by
      intro i hi
      induction i, hi using Nat.le_induction with
      | base => rw [sub_self]; exact B.zero_mem
      | succ n hN ih =>
        obtain ⟨x,hx⟩ := steps n
        have st : U (n+1) - U n ∈ B := by
          rw [hx]; exact hn _ (by have := (invariant a k h n).2; omega) x
        simpa only [sub_add_sub_cancel] using B.add_mem st ih
    refine ⟨N, fun i hi j hj => hwv ?_⟩
    change U j - U i ∈ W
    apply hb
    simpa only [sub_sub_sub_cancel_right] using B.sub_mem (tail j hj) (tail i hi)
  obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete c
  refine ⟨L,hL,?_⟩
  have he : Tendsto (fun n => star (U n) * H' * U n - H) atTop (𝓝 0) := by
    apply tendsto_iff_forall_eventually_mem.mpr
    intro W hw
    obtain ⟨B, hb, N, hn⟩ := small W hw
    apply eventually_atTop.mpr
    refine ⟨N, fun n hN => ?_⟩
    obtain ⟨y,hy⟩ := error n
    rw [hy]
    exact hb (hn _ (by have := (invariant a k h n).1; omega) y)
  exact sub_eq_zero.mp (tendsto_nhds_unique
    (((hL.star.mul (tendsto_const_nhds (x := H'))).mul hL).sub
      (tendsto_const_nhds (x := H))) he)
end Complete

section Critical
variable {R A : Type*} [CommRing R] [StarRing R] [Ring A] [StarRing A]
  [Algebra R A] [StarModule R A]

/-- A correction at critical depth. No division by 2. -/
theorem critical (u p : R) (ht : star p + p = u) (hn : star p * p = u)
    (a : ℕ) (G D Z : A) (hD : star D = D) (hZ : star Z = Z)
    (hL : D * G = (u ^ a) • (1 : A)) (hR : G * D = (u ^ a) • (1 : A)) :
    let P := 1 + p • (D * Z)
    star P * G * P = G + (u ^ (a+1)) • (Z + Z * D * Z) := by
  let X := p • (D * Z)
  have l : star X * G = (star p * u^a) • Z := by
    dsimp only [X]
    rw [star_smul, star_mul, hZ, hD, smul_mul_assoc, mul_assoc, hL, mul_smul_comm,
      mul_one, smul_smul]
  have r : G * X = (p * u^a) • Z := by
    dsimp only [X]
    rw [mul_smul_comm, ← mul_assoc, hR, smul_mul_assoc, one_mul, smul_smul]
  have lin : star X * G + G * X = (u ^ (a+1)) • Z := by
    rw [l, r, ← add_smul, ← add_mul, ht, pow_succ']
  have quad : star X * G * X = (u ^ (a+1)) • (Z * D * Z) := by
    rw [l]
    dsimp only [X]
    rw [smul_mul_assoc, mul_smul_comm, ← mul_assoc, smul_smul, mul_right_comm,
        hn, pow_succ']
  change star (1 + X) * G * (1 + X) = _
  rw [star_add, star_one]
  calc
    _ = G + (star X * G + G * X) + star X * G * X := by noncomm_ring
    _ = _ := by rw [lin, quad, add_assoc, smul_add]
end Critical

section Existence
variable {R A : Type*} [CommRing R] [StarRing R] [Ring A] [StarRing A]
  [Algebra R A] [StarModule R A]
  [UniformSpace A] [IsUniformAddGroup A] [CompleteSpace A]
  [ContinuousStar A] [ContinuousMul A] [T2Space A]

/-- Input forms already aligned to finite precision; output is congruent
    to one modulo the closed subgroup J. -/
theorem existsLift (u : R) (hu : star u = u)
    (small : ∀ W ∈ 𝓝 (0 : A), ∃ B : AddSubgroup A, (B : Set A) ⊆ W ∧
      ∃ N : ℕ, ∀ j ≥ N, ∀ x : A, (u ^ j) • x ∈ B)
    (J : AddSubgroup A) (closed : IsClosed (J : Set A))
    (deep : ∀ i : ℕ, 2 ≤ i → ∀ x : A, (u ^ i) • x ∈ J)
    (units : ∀ X : A, X - 1 ∈ J → ∃ Q, X * Q = 1 ∧ Q * X = 1)
    (trace : ∀ E : A, star E = E → ∃ Y : A, star Y + Y = u • E)
    (a k : ℕ) (h : a + 3 ≤ k) (G H D E : A)
    (hG : G = H + (u ^ k) • E) (hE : star E = E) (hD : star D = D)
    (hL : D * G = (u ^ a) • (1 : A)) (hR : G * D = (u ^ a) • (1 : A)) :
    ∃ L Q : A, L * Q = 1 ∧ Q * L = 1 ∧ L - 1 ∈ J ∧ star L * G * L = H := by
  let S := fun n : ℕ => {U : A // U - 1 ∈ J ∧
    ∃ d e : A, star d = d ∧ star e = e ∧
      d * (star U * G * U) = (u ^ a) • (1 : A) ∧
      (star U * G * U) * d = (u ^ a) • (1 : A) ∧
      star U * G * U = H + (u ^ depth a k n) • e}
  have ini : (1 : A) - 1 ∈ J := by rw [sub_self]; exact J.zero_mem
  let s₀ : S 0 := ⟨1, ini, D, E, hD, hE, by simpa using hL,
    by simpa using hR, by simpa [depth] using hG⟩
  have nxt : ∀ n, ∀ s : S n, ∃ s' : S (n+1), ∃ x : A,
      s'.val - s.val = (u ^ (depth a k n - a - 1)) • x := by
    intro n s
    obtain ⟨hj,d,e,hd,he,hl,hr,hg⟩ := s.property
    obtain ⟨Y,hy⟩ := trace e he
    let m := depth a k n - a - 1
    let P := 1 - (u ^ m) • (d * Y)
    have hm : 2 ≤ m := by unfold m; have := (invariant a k h n).2; omega
    have hp : P - 1 ∈ J := by
      dsimp only [P]
      rw [sub_right_comm, sub_self, zero_sub]
      exact J.neg_mem (deep m hm _)
    obtain ⟨Q,hlq,hrq⟩ := units P hp
    obtain ⟨hd',hl',hr'⟩ := transport _ _ _ _ _ hd hl hr hlq hrq
    have inc : s.val * P - s.val = (u ^ m) • (-(s.val * (d * Y))) := by
      dsimp only [P]
      rw [mul_sub, mul_one, mul_smul_comm, sub_right_comm, sub_self, zero_sub, smul_neg]
    have hj' : s.val * P - 1 ∈ J := by
      have hinc : s.val * P - s.val ∈ J := by rw [inc]; exact deep m hm _
      simpa only [sub_add_sub_cancel] using J.add_mem hinc hj
    have gram : star (s.val * P) * G * (s.val * P) = star P * (star s.val * G * s.val) * P := by
      simp only [star_mul, mul_assoc]
    refine ⟨⟨s.val * P, hj', Q * d * star Q, star Y * d * Y, hd', ?_, ?_, ?_, ?_⟩,
      -(s.val * (d * Y)), inc⟩
    · rw [star_mul, star_mul, star_star, hd, mul_assoc]
    · rw [gram]; exact hl'
    · rw [gram]; exact hr'
    · rw [gram, depth]
      exact scaledStep u hu a (depth a k n) (by have := (invariant a k h n).1; omega)
        _ _ _ _ _ hg hd hl hr hy
  let seq : ∀ n, S n := Nat.rec (motive := S) s₀ (fun n s => Classical.choose (nxt n s))
  let U := fun n => (seq n).val
  have steps : ∀ n, ∃ x : A, U (n+1) - U n = (u ^ (depth a k n - a - 1)) • x := by
    intro n
    exact Classical.choose_spec (nxt n (seq n))
  have err : ∀ n, ∃ y : A, star (U n) * G * U n - H = (u ^ depth a k n) • y := by
    intro n
    obtain ⟨_,d,e,_,_,_,_,hg⟩ := (seq n).property
    exact ⟨e, sub_eq_iff_eq_add.mpr (by rw [add_comm]; exact hg)⟩
  obtain ⟨L,hl,he⟩ := completeLift u small a k h H G U steps err
  have hj : L - 1 ∈ J :=
    closed.mem_of_tendsto (hl.sub_const 1) (Eventually.of_forall (fun n => (seq n).property.1))
  obtain ⟨Q,hq,hq'⟩ := units L hj
  exact ⟨L,Q,hq,hq',hj,he⟩
end Existence
end Planon

#print axioms Planon.scaledStep
#print axioms Planon.matrixStep
#print axioms Planon.growth
#print axioms Planon.invariant
#print axioms Planon.transport
#print axioms Planon.completeLift
#print axioms Planon.critical
#print axioms Planon.existsLift
