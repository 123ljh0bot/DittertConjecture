import MatrixBridge
import PermanentBridge
import Certificate.Identity
set_option maxHeartbeats 0

theorem theorem_1_2_quantitative_stability_for_DH5
    (A : Matrix5) (hA : A ∈ K5) :
    (1226 / 625 : ℝ) - φ A ≥ (12 / 15625 : ℝ) * ‖A - U5‖_F^2 := by
  rcases hA with ⟨hp, hs⟩
  have hc := homogeneous_nonneg ((A 0 0 / 5)) ((A 0 1 / 5)) ((A 0 2 / 5)) ((A 0 3 / 5)) ((A 0 4 / 5)) ((A 1 0 / 5)) ((A 1 1 / 5)) ((A 1 2 / 5)) ((A 1 3 / 5)) ((A 1 4 / 5)) ((A 2 0 / 5)) ((A 2 1 / 5)) ((A 2 2 / 5)) ((A 2 3 / 5)) ((A 2 4 / 5)) ((A 3 0 / 5)) ((A 3 1 / 5)) ((A 3 2 / 5)) ((A 3 3 / 5)) ((A 3 4 / 5)) ((A 4 0 / 5)) ((A 4 1 / 5)) ((A 4 2 / 5)) ((A 4 3 / 5)) ((A 4 4 / 5)) ((div_nonneg (hp 0 0) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 0 1) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 0 2) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 0 3) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 0 4) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 1 0) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 1 1) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 1 2) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 1 3) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 1 4) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 2 0) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 2 1) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 2 2) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 2 3) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 2 4) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 3 0) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 3 1) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 3 2) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 3 3) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 3 4) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 4 0) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 4 1) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 4 2) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 4 3) (by norm_num : (0 : ℝ) ≤ 5))) ((div_nonneg (hp 4 4) (by norm_num : (0 : ℝ) ≤ 5)))
  have hb := homogenization (A 0 0) (A 0 1) (A 0 2) (A 0 3) (A 0 4) (A 1 0) (A 1 1) (A 1 2) (A 1 3) (A 1 4) (A 2 0) (A 2 1) (A 2 2) (A 2 3) (A 2 4) (A 3 0) (A 3 1) (A 3 2) (A 3 3) (A 3 4) (A 4 0) (A 4 1) (A 4 2) (A 4 3) (A 4 4) (hs)
  rw [hb] at hc
  simp only [φ, frobeniusSq, Pi.sub_apply, U5]
  linarith

theorem theorem_1_1_dittert_conjecture_dimension_five
    (A : Matrix5) (hA : A ∈ K5) :
    φ A ≤ 1226 / 625 ∧ (φ A = 1226 / 625 ↔ A = U5) := by
  have hs := theorem_1_2_quantitative_stability_for_DH5 A hA
  have hd := distance_nonneg A
  constructor
  · linarith
  · constructor
    · intro heq
      apply distance_eq_zero A
      linarith
    · intro heq
      subst A
      norm_num [φ, scalarPhi, scalarPermanent, U5]
