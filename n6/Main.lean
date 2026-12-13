import MatrixBridge
import PermanentBridge
import Certificate.Identity
set_option maxHeartbeats 0

theorem theorem_1_2_quantitative_stability_for_DH6
    (A : Matrix6) (hA : A ∈ K6) :
    (643 / 324 : ℝ) - φ A ≥ (91 / 32400 : ℝ) * ‖A - U6‖_F^2 := by
  rcases hA with ⟨hp, hs⟩
  have hc := homogeneous_nonneg ((A 0 0 / 6)) ((A 0 1 / 6)) ((A 0 2 / 6)) ((A 0 3 / 6)) ((A 0 4 / 6)) ((A 0 5 / 6)) ((A 1 0 / 6)) ((A 1 1 / 6)) ((A 1 2 / 6)) ((A 1 3 / 6)) ((A 1 4 / 6)) ((A 1 5 / 6)) ((A 2 0 / 6)) ((A 2 1 / 6)) ((A 2 2 / 6)) ((A 2 3 / 6)) ((A 2 4 / 6)) ((A 2 5 / 6)) ((A 3 0 / 6)) ((A 3 1 / 6)) ((A 3 2 / 6)) ((A 3 3 / 6)) ((A 3 4 / 6)) ((A 3 5 / 6)) ((A 4 0 / 6)) ((A 4 1 / 6)) ((A 4 2 / 6)) ((A 4 3 / 6)) ((A 4 4 / 6)) ((A 4 5 / 6)) ((A 5 0 / 6)) ((A 5 1 / 6)) ((A 5 2 / 6)) ((A 5 3 / 6)) ((A 5 4 / 6)) ((A 5 5 / 6)) ((div_nonneg (hp 0 0) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 0 1) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 0 2) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 0 3) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 0 4) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 0 5) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 1 0) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 1 1) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 1 2) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 1 3) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 1 4) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 1 5) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 2 0) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 2 1) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 2 2) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 2 3) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 2 4) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 2 5) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 3 0) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 3 1) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 3 2) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 3 3) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 3 4) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 3 5) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 4 0) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 4 1) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 4 2) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 4 3) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 4 4) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 4 5) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 5 0) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 5 1) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 5 2) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 5 3) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 5 4) (by norm_num : (0 : ℝ) ≤ 6))) ((div_nonneg (hp 5 5) (by norm_num : (0 : ℝ) ≤ 6)))
  have hb := homogenization (A 0 0) (A 0 1) (A 0 2) (A 0 3) (A 0 4) (A 0 5) (A 1 0) (A 1 1) (A 1 2) (A 1 3) (A 1 4) (A 1 5) (A 2 0) (A 2 1) (A 2 2) (A 2 3) (A 2 4) (A 2 5) (A 3 0) (A 3 1) (A 3 2) (A 3 3) (A 3 4) (A 3 5) (A 4 0) (A 4 1) (A 4 2) (A 4 3) (A 4 4) (A 4 5) (A 5 0) (A 5 1) (A 5 2) (A 5 3) (A 5 4) (A 5 5) (hs)
  rw [hb] at hc
  simp only [φ, frobeniusSq, Pi.sub_apply, U6]
  linarith

theorem theorem_1_1_dittert_conjecture_dimension_six
    (A : Matrix6) (hA : A ∈ K6) :
    φ A ≤ 643 / 324 ∧ (φ A = 643 / 324 ↔ A = U6) := by
  have hs := theorem_1_2_quantitative_stability_for_DH6 A hA
  have hd := distance_nonneg A
  constructor
  · linarith
  · constructor
    · intro heq
      apply distance_eq_zero A
      linarith
    · intro heq
      subst A
      norm_num [φ, scalarPhi, scalarPermanent, U6]
