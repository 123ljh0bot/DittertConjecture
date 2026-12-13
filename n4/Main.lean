import MatrixBridge
import PermanentBridge
import Certificate.Identity
set_option maxHeartbeats 0

theorem theorem_1_2_quantitative_stability_for_DH4
    (A : Matrix4) (hA : A ∈ K4) :
    (61 / 32 : ℝ) - φ A ≥ (1 / 52 : ℝ) * ‖A - U4‖_F^2 := by
  rcases hA with ⟨hp, hs⟩
  have hc := homogeneous_nonneg ((A 0 0 / 4)) ((A 0 1 / 4)) ((A 0 2 / 4)) ((A 0 3 / 4)) ((A 1 0 / 4)) ((A 1 1 / 4)) ((A 1 2 / 4)) ((A 1 3 / 4)) ((A 2 0 / 4)) ((A 2 1 / 4)) ((A 2 2 / 4)) ((A 2 3 / 4)) ((A 3 0 / 4)) ((A 3 1 / 4)) ((A 3 2 / 4)) ((A 3 3 / 4)) ((div_nonneg (hp 0 0) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 0 1) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 0 2) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 0 3) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 1 0) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 1 1) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 1 2) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 1 3) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 2 0) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 2 1) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 2 2) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 2 3) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 3 0) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 3 1) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 3 2) (by norm_num : (0 : ℝ) ≤ 4))) ((div_nonneg (hp 3 3) (by norm_num : (0 : ℝ) ≤ 4)))
  have hb := homogenization (A 0 0) (A 0 1) (A 0 2) (A 0 3) (A 1 0) (A 1 1) (A 1 2) (A 1 3) (A 2 0) (A 2 1) (A 2 2) (A 2 3) (A 3 0) (A 3 1) (A 3 2) (A 3 3) (hs)
  rw [hb] at hc
  simp only [φ, frobeniusSq, Pi.sub_apply, U4]
  linarith

theorem theorem_1_1_dittert_conjecture_dimension_four
    (A : Matrix4) (hA : A ∈ K4) :
    φ A ≤ 61 / 32 ∧ (φ A = 61 / 32 ↔ A = U4) := by
  have hs := theorem_1_2_quantitative_stability_for_DH4 A hA
  have hd := distance_nonneg A
  constructor
  · linarith
  · constructor
    · intro heq
      apply distance_eq_zero A
      linarith
    · intro heq
      subst A
      norm_num [φ, scalarPhi, scalarPermanent, U4]
