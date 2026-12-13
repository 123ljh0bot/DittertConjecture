import InterfaceDefinitions
import Certificate.TargetData
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem scalarPhi_normalized (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    scalarPhi (x0 / 4) (x1 / 4) (x2 / 4) (x3 / 4) (x4 / 4) (x5 / 4) (x6 / 4) (x7 / 4) (x8 / 4) (x9 / 4) (x10 / 4) (x11 / 4) (x12 / 4) (x13 / 4) (x14 / 4) (x15 / 4) = scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 / (4 : ℝ)^4 := by
  unfold scalarPhi scalarPermanent
  norm_num (config := { maxSteps := 10000000 }) only [div_mul_div_comm, ← add_div, ← sub_div]

theorem normalization (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) (hs : x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 = 4) :
    ((x0 / 4) + (x1 / 4) + (x2 / 4) + (x3 / 4) + (x4 / 4) + (x5 / 4) + (x6 / 4) + (x7 / 4) + (x8 / 4) + (x9 / 4) + (x10 / 4) + (x11 / 4) + (x12 / 4) + (x13 / 4) + (x14 / 4) + (x15 / 4)) = 1 := by
  linarith

theorem homogenization (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) (hs : x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 = 4) :
    homogeneous (x0 / 4) (x1 / 4) (x2 / 4) (x3 / 4) (x4 / 4) (x5 / 4) (x6 / 4) (x7 / 4) (x8 / 4) (x9 / 4) (x10 / 4) (x11 / 4) (x12 / 4) (x13 / 4) (x14 / 4) (x15 / 4) =
    416 * ((61 / 32 : ℝ) - scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15) - 8 * ((x0 - 1 / 4)^2 + (x1 - 1 / 4)^2 + (x2 - 1 / 4)^2 + (x3 - 1 / 4)^2 + (x4 - 1 / 4)^2 + (x5 - 1 / 4)^2 + (x6 - 1 / 4)^2 + (x7 - 1 / 4)^2 + (x8 - 1 / 4)^2 + (x9 - 1 / 4)^2 + (x10 - 1 / 4)^2 + (x11 - 1 / 4)^2 + (x12 - 1 / 4)^2 + (x13 - 1 / 4)^2 + (x14 - 1 / 4)^2 + (x15 - 1 / 4)^2) := by
  have hn := normalization x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 hs
  unfold homogeneous
  rw [hn, scalarPhi_normalized]
  linear_combination (-4 : ℝ) * hs

theorem distance_nonneg (A : Matrix4) : 0 ≤ ‖A - U4‖_F^2 := by
  unfold frobeniusSq
  positivity

theorem distance_eq_zero (A : Matrix4) (h : ‖A - U4‖_F^2 = 0) : A = U4 := by
  simp only [frobeniusSq, Pi.sub_apply, U4] at h
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2 + (A 2 1 - (1 / 4 : ℝ))^2 + (A 2 2 - (1 / 4 : ℝ))^2 + (A 2 3 - (1 / 4 : ℝ))^2 + (A 3 0 - (1 / 4 : ℝ))^2 + (A 3 1 - (1 / 4 : ℝ))^2 + (A 3 2 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 3 - (1 / 4 : ℝ))^2) by positivity)).mp h with ⟨hz1_15, hz16_16⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2 + (A 2 1 - (1 / 4 : ℝ))^2 + (A 2 2 - (1 / 4 : ℝ))^2 + (A 2 3 - (1 / 4 : ℝ))^2 + (A 3 0 - (1 / 4 : ℝ))^2 + (A 3 1 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 2 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_15 with ⟨hz1_14, hz15_15⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2 + (A 2 1 - (1 / 4 : ℝ))^2 + (A 2 2 - (1 / 4 : ℝ))^2 + (A 2 3 - (1 / 4 : ℝ))^2 + (A 3 0 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 1 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_14 with ⟨hz1_13, hz14_14⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2 + (A 2 1 - (1 / 4 : ℝ))^2 + (A 2 2 - (1 / 4 : ℝ))^2 + (A 2 3 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 0 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_13 with ⟨hz1_12, hz13_13⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2 + (A 2 1 - (1 / 4 : ℝ))^2 + (A 2 2 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 3 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_12 with ⟨hz1_11, hz12_12⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2 + (A 2 1 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 2 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_11 with ⟨hz1_10, hz11_11⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2 + (A 2 0 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 1 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_10 with ⟨hz1_9, hz10_10⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2 + (A 1 3 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 0 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_9 with ⟨hz1_8, hz9_9⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2 + (A 1 2 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 3 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_8 with ⟨hz1_7, hz8_8⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2 + (A 1 1 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 2 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_7 with ⟨hz1_6, hz7_7⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2 + (A 1 0 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 1 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_6 with ⟨hz1_5, hz6_6⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2 + (A 0 3 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 0 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_5 with ⟨hz1_4, hz5_5⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2 + (A 0 2 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 3 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_4 with ⟨hz1_3, hz4_4⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2 + (A 0 1 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 2 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_3 with ⟨hz1_2, hz3_3⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 4 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 1 - (1 / 4 : ℝ))^2) by positivity)).mp hz1_2 with ⟨hz1_1, hz2_2⟩
  have ha1 : A 0 0 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz1_1)
  have ha2 : A 0 1 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz2_2)
  have ha3 : A 0 2 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz3_3)
  have ha4 : A 0 3 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz4_4)
  have ha5 : A 1 0 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz5_5)
  have ha6 : A 1 1 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz6_6)
  have ha7 : A 1 2 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz7_7)
  have ha8 : A 1 3 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz8_8)
  have ha9 : A 2 0 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz9_9)
  have ha10 : A 2 1 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz10_10)
  have ha11 : A 2 2 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz11_11)
  have ha12 : A 2 3 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz12_12)
  have ha13 : A 3 0 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz13_13)
  have ha14 : A 3 1 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz14_14)
  have ha15 : A 3 2 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz15_15)
  have ha16 : A 3 3 = (1 / 4 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz16_16)
  funext i j
  fin_cases i <;> fin_cases j <;> simpa only [U4] using (by assumption)

