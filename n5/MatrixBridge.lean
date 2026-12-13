import InterfaceDefinitions
import Certificate.TargetData
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem scalarPhi_normalized (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ) :
    scalarPhi (x0 / 5) (x1 / 5) (x2 / 5) (x3 / 5) (x4 / 5) (x5 / 5) (x6 / 5) (x7 / 5) (x8 / 5) (x9 / 5) (x10 / 5) (x11 / 5) (x12 / 5) (x13 / 5) (x14 / 5) (x15 / 5) (x16 / 5) (x17 / 5) (x18 / 5) (x19 / 5) (x20 / 5) (x21 / 5) (x22 / 5) (x23 / 5) (x24 / 5) = scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 / (5 : ℝ)^5 := by
  unfold scalarPhi scalarPermanent
  norm_num (config := { maxSteps := 10000000 }) only [div_mul_div_comm, ← add_div, ← sub_div]

theorem normalization (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ) (hs : x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 = 5) :
    (((x0 / 5) + (x1 / 5) + (x2 / 5) + (x3 / 5) + (x4 / 5) + (x5 / 5) + (x6 / 5) + (x7 / 5) + (x8 / 5) + (x9 / 5) + (x10 / 5) + (x11 / 5)) + ((x12 / 5) + (x13 / 5) + (x14 / 5) + (x15 / 5) + (x16 / 5) + (x17 / 5) + (x18 / 5) + (x19 / 5) + (x20 / 5) + (x21 / 5) + (x22 / 5) + (x23 / 5) + (x24 / 5))) = 1 := by
  linarith

theorem homogenization (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ) (hs : x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 = 5) :
    homogeneous (x0 / 5) (x1 / 5) (x2 / 5) (x3 / 5) (x4 / 5) (x5 / 5) (x6 / 5) (x7 / 5) (x8 / 5) (x9 / 5) (x10 / 5) (x11 / 5) (x12 / 5) (x13 / 5) (x14 / 5) (x15 / 5) (x16 / 5) (x17 / 5) (x18 / 5) (x19 / 5) (x20 / 5) (x21 / 5) (x22 / 5) (x23 / 5) (x24 / 5) =
    15625 * ((1226 / 625 : ℝ) - scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24) - 12 * (((x0 - 1 / 5)^2 + (x1 - 1 / 5)^2 + (x2 - 1 / 5)^2 + (x3 - 1 / 5)^2 + (x4 - 1 / 5)^2 + (x5 - 1 / 5)^2 + (x6 - 1 / 5)^2 + (x7 - 1 / 5)^2 + (x8 - 1 / 5)^2 + (x9 - 1 / 5)^2 + (x10 - 1 / 5)^2 + (x11 - 1 / 5)^2) + ((x12 - 1 / 5)^2 + (x13 - 1 / 5)^2 + (x14 - 1 / 5)^2 + (x15 - 1 / 5)^2 + (x16 - 1 / 5)^2 + (x17 - 1 / 5)^2 + (x18 - 1 / 5)^2 + (x19 - 1 / 5)^2 + (x20 - 1 / 5)^2 + (x21 - 1 / 5)^2 + (x22 - 1 / 5)^2 + (x23 - 1 / 5)^2 + (x24 - 1 / 5)^2)) := by
  have hn := normalization x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 hs
  unfold homogeneous
  rw [hn, scalarPhi_normalized]
  linear_combination (-24 / 5 : ℝ) * hs

theorem distance_nonneg (A : Matrix5) : 0 ≤ ‖A - U5‖_F^2 := by
  unfold frobeniusSq
  positivity

theorem distance_eq_zero (A : Matrix5) (h : ‖A - U5‖_F^2 = 0) : A = U5 := by
  simp only [frobeniusSq, Pi.sub_apply, U5] at h
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2 + (A 1 1 - (1 / 5 : ℝ))^2 + (A 1 2 - (1 / 5 : ℝ))^2 + (A 1 3 - (1 / 5 : ℝ))^2 + (A 1 4 - (1 / 5 : ℝ))^2 + (A 2 0 - (1 / 5 : ℝ))^2 + (A 2 1 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2 + (A 3 4 - (1 / 5 : ℝ))^2 + (A 4 0 - (1 / 5 : ℝ))^2 + (A 4 1 - (1 / 5 : ℝ))^2 + (A 4 2 - (1 / 5 : ℝ))^2 + (A 4 3 - (1 / 5 : ℝ))^2 + (A 4 4 - (1 / 5 : ℝ))^2) by positivity)).mp h with ⟨hz1_12, hz13_25⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2 + (A 1 1 - (1 / 5 : ℝ))^2 + (A 1 2 - (1 / 5 : ℝ))^2 + (A 1 3 - (1 / 5 : ℝ))^2 + (A 1 4 - (1 / 5 : ℝ))^2 + (A 2 0 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 1 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_12 with ⟨hz1_11, hz12_12⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2 + (A 1 1 - (1 / 5 : ℝ))^2 + (A 1 2 - (1 / 5 : ℝ))^2 + (A 1 3 - (1 / 5 : ℝ))^2 + (A 1 4 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 0 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_11 with ⟨hz1_10, hz11_11⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2 + (A 1 1 - (1 / 5 : ℝ))^2 + (A 1 2 - (1 / 5 : ℝ))^2 + (A 1 3 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 4 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_10 with ⟨hz1_9, hz10_10⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2 + (A 1 1 - (1 / 5 : ℝ))^2 + (A 1 2 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 3 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_9 with ⟨hz1_8, hz9_9⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2 + (A 1 1 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 2 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_8 with ⟨hz1_7, hz8_8⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2 + (A 1 0 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 1 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_7 with ⟨hz1_6, hz7_7⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2 + (A 0 4 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 0 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_6 with ⟨hz1_5, hz6_6⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2 + (A 0 3 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 4 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_5 with ⟨hz1_4, hz5_5⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2 + (A 0 2 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 3 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_4 with ⟨hz1_3, hz4_4⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2 + (A 0 1 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 2 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_3 with ⟨hz1_2, hz3_3⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 1 - (1 / 5 : ℝ))^2) by positivity)).mp hz1_2 with ⟨hz1_1, hz2_2⟩
  have ha1 : A 0 0 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz1_1)
  have ha2 : A 0 1 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz2_2)
  have ha3 : A 0 2 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz3_3)
  have ha4 : A 0 3 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz4_4)
  have ha5 : A 0 4 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz5_5)
  have ha6 : A 1 0 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz6_6)
  have ha7 : A 1 1 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz7_7)
  have ha8 : A 1 2 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz8_8)
  have ha9 : A 1 3 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz9_9)
  have ha10 : A 1 4 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz10_10)
  have ha11 : A 2 0 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz11_11)
  have ha12 : A 2 1 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz12_12)
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2 + (A 3 4 - (1 / 5 : ℝ))^2 + (A 4 0 - (1 / 5 : ℝ))^2 + (A 4 1 - (1 / 5 : ℝ))^2 + (A 4 2 - (1 / 5 : ℝ))^2 + (A 4 3 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 4 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_25 with ⟨hz13_24, hz25_25⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2 + (A 3 4 - (1 / 5 : ℝ))^2 + (A 4 0 - (1 / 5 : ℝ))^2 + (A 4 1 - (1 / 5 : ℝ))^2 + (A 4 2 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 3 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_24 with ⟨hz13_23, hz24_24⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2 + (A 3 4 - (1 / 5 : ℝ))^2 + (A 4 0 - (1 / 5 : ℝ))^2 + (A 4 1 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 2 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_23 with ⟨hz13_22, hz23_23⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2 + (A 3 4 - (1 / 5 : ℝ))^2 + (A 4 0 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 1 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_22 with ⟨hz13_21, hz22_22⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2 + (A 3 4 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 0 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_21 with ⟨hz13_20, hz21_21⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2 + (A 3 3 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 4 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_20 with ⟨hz13_19, hz20_20⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2 + (A 3 2 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 3 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_19 with ⟨hz13_18, hz19_19⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2 + (A 3 1 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 2 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_18 with ⟨hz13_17, hz18_18⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2 + (A 3 0 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 1 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_17 with ⟨hz13_16, hz17_17⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2 + (A 2 4 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 0 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_16 with ⟨hz13_15, hz16_16⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2 + (A 2 3 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 4 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_15 with ⟨hz13_14, hz15_15⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 2 2 - (1 / 5 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 3 - (1 / 5 : ℝ))^2) by positivity)).mp hz13_14 with ⟨hz13_13, hz14_14⟩
  have ha13 : A 2 2 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz13_13)
  have ha14 : A 2 3 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz14_14)
  have ha15 : A 2 4 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz15_15)
  have ha16 : A 3 0 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz16_16)
  have ha17 : A 3 1 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz17_17)
  have ha18 : A 3 2 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz18_18)
  have ha19 : A 3 3 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz19_19)
  have ha20 : A 3 4 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz20_20)
  have ha21 : A 4 0 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz21_21)
  have ha22 : A 4 1 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz22_22)
  have ha23 : A 4 2 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz23_23)
  have ha24 : A 4 3 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz24_24)
  have ha25 : A 4 4 = (1 / 5 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz25_25)
  funext i j
  fin_cases i <;> fin_cases j <;> simpa only [U5] using (by assumption)

