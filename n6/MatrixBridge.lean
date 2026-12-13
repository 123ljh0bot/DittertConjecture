import InterfaceDefinitions
import Certificate.TargetData
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem scalarPhi_normalized (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35 : ℝ) :
    scalarPhi (x0 / 6) (x1 / 6) (x2 / 6) (x3 / 6) (x4 / 6) (x5 / 6) (x6 / 6) (x7 / 6) (x8 / 6) (x9 / 6) (x10 / 6) (x11 / 6) (x12 / 6) (x13 / 6) (x14 / 6) (x15 / 6) (x16 / 6) (x17 / 6) (x18 / 6) (x19 / 6) (x20 / 6) (x21 / 6) (x22 / 6) (x23 / 6) (x24 / 6) (x25 / 6) (x26 / 6) (x27 / 6) (x28 / 6) (x29 / 6) (x30 / 6) (x31 / 6) (x32 / 6) (x33 / 6) (x34 / 6) (x35 / 6) = scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35 / (6 : ℝ)^6 := by
  unfold scalarPhi scalarPermanent
  norm_num (config := { maxSteps := 10000000 }) only [div_mul_div_comm, ← add_div, ← sub_div]

theorem normalization (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35 : ℝ) (hs : x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 = 6) :
    ((((x0 / 6) + (x1 / 6) + (x2 / 6) + (x3 / 6) + (x4 / 6) + (x5 / 6) + (x6 / 6) + (x7 / 6) + (x8 / 6)) + ((x9 / 6) + (x10 / 6) + (x11 / 6) + (x12 / 6) + (x13 / 6) + (x14 / 6) + (x15 / 6) + (x16 / 6) + (x17 / 6))) + (((x18 / 6) + (x19 / 6) + (x20 / 6) + (x21 / 6) + (x22 / 6) + (x23 / 6) + (x24 / 6) + (x25 / 6) + (x26 / 6)) + ((x27 / 6) + (x28 / 6) + (x29 / 6) + (x30 / 6) + (x31 / 6) + (x32 / 6) + (x33 / 6) + (x34 / 6) + (x35 / 6)))) = 1 := by
  linarith

theorem homogenization (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35 : ℝ) (hs : x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 = 6) :
    homogeneous (x0 / 6) (x1 / 6) (x2 / 6) (x3 / 6) (x4 / 6) (x5 / 6) (x6 / 6) (x7 / 6) (x8 / 6) (x9 / 6) (x10 / 6) (x11 / 6) (x12 / 6) (x13 / 6) (x14 / 6) (x15 / 6) (x16 / 6) (x17 / 6) (x18 / 6) (x19 / 6) (x20 / 6) (x21 / 6) (x22 / 6) (x23 / 6) (x24 / 6) (x25 / 6) (x26 / 6) (x27 / 6) (x28 / 6) (x29 / 6) (x30 / 6) (x31 / 6) (x32 / 6) (x33 / 6) (x34 / 6) (x35 / 6) =
    32400 * ((643 / 324 : ℝ) - scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35) - 91 * ((((x0 - 1 / 6)^2 + (x1 - 1 / 6)^2 + (x2 - 1 / 6)^2 + (x3 - 1 / 6)^2 + (x4 - 1 / 6)^2 + (x5 - 1 / 6)^2 + (x6 - 1 / 6)^2 + (x7 - 1 / 6)^2 + (x8 - 1 / 6)^2) + ((x9 - 1 / 6)^2 + (x10 - 1 / 6)^2 + (x11 - 1 / 6)^2 + (x12 - 1 / 6)^2 + (x13 - 1 / 6)^2 + (x14 - 1 / 6)^2 + (x15 - 1 / 6)^2 + (x16 - 1 / 6)^2 + (x17 - 1 / 6)^2)) + (((x18 - 1 / 6)^2 + (x19 - 1 / 6)^2 + (x20 - 1 / 6)^2 + (x21 - 1 / 6)^2 + (x22 - 1 / 6)^2 + (x23 - 1 / 6)^2 + (x24 - 1 / 6)^2 + (x25 - 1 / 6)^2 + (x26 - 1 / 6)^2) + ((x27 - 1 / 6)^2 + (x28 - 1 / 6)^2 + (x29 - 1 / 6)^2 + (x30 - 1 / 6)^2 + (x31 - 1 / 6)^2 + (x32 - 1 / 6)^2 + (x33 - 1 / 6)^2 + (x34 - 1 / 6)^2 + (x35 - 1 / 6)^2))) := by
  have hn := normalization x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35 hs
  unfold homogeneous
  rw [hn, scalarPhi_normalized]
  linear_combination (-91 / 3 : ℝ) * hs

theorem distance_nonneg (A : Matrix6) : 0 ≤ ‖A - U6‖_F^2 := by
  unfold frobeniusSq
  positivity

theorem distance_eq_zero (A : Matrix6) (h : ‖A - U6‖_F^2 = 0) : A = U6 := by
  simp only [frobeniusSq, Pi.sub_apply, U6] at h
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ (((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2 + (A 0 4 - (1 / 6 : ℝ))^2 + (A 0 5 - (1 / 6 : ℝ))^2 + (A 1 0 - (1 / 6 : ℝ))^2 + (A 1 1 - (1 / 6 : ℝ))^2 + (A 1 2 - (1 / 6 : ℝ))^2) + ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2 + (A 2 1 - (1 / 6 : ℝ))^2 + (A 2 2 - (1 / 6 : ℝ))^2 + (A 2 3 - (1 / 6 : ℝ))^2 + (A 2 4 - (1 / 6 : ℝ))^2 + (A 2 5 - (1 / 6 : ℝ))^2)) by positivity)
    (show 0 ≤ (((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2 + (A 3 4 - (1 / 6 : ℝ))^2 + (A 3 5 - (1 / 6 : ℝ))^2 + (A 4 0 - (1 / 6 : ℝ))^2 + (A 4 1 - (1 / 6 : ℝ))^2 + (A 4 2 - (1 / 6 : ℝ))^2) + ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2 + (A 5 1 - (1 / 6 : ℝ))^2 + (A 5 2 - (1 / 6 : ℝ))^2 + (A 5 3 - (1 / 6 : ℝ))^2 + (A 5 4 - (1 / 6 : ℝ))^2 + (A 5 5 - (1 / 6 : ℝ))^2)) by positivity)).mp h with ⟨hz1_18, hz19_36⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2 + (A 0 4 - (1 / 6 : ℝ))^2 + (A 0 5 - (1 / 6 : ℝ))^2 + (A 1 0 - (1 / 6 : ℝ))^2 + (A 1 1 - (1 / 6 : ℝ))^2 + (A 1 2 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2 + (A 2 1 - (1 / 6 : ℝ))^2 + (A 2 2 - (1 / 6 : ℝ))^2 + (A 2 3 - (1 / 6 : ℝ))^2 + (A 2 4 - (1 / 6 : ℝ))^2 + (A 2 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_18 with ⟨hz1_9, hz10_18⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2 + (A 0 4 - (1 / 6 : ℝ))^2 + (A 0 5 - (1 / 6 : ℝ))^2 + (A 1 0 - (1 / 6 : ℝ))^2 + (A 1 1 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 2 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_9 with ⟨hz1_8, hz9_9⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2 + (A 0 4 - (1 / 6 : ℝ))^2 + (A 0 5 - (1 / 6 : ℝ))^2 + (A 1 0 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 1 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_8 with ⟨hz1_7, hz8_8⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2 + (A 0 4 - (1 / 6 : ℝ))^2 + (A 0 5 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 0 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_7 with ⟨hz1_6, hz7_7⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2 + (A 0 4 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_6 with ⟨hz1_5, hz6_6⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2 + (A 0 3 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 4 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_5 with ⟨hz1_4, hz5_5⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2 + (A 0 2 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 3 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_4 with ⟨hz1_3, hz4_4⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2 + (A 0 1 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 2 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_3 with ⟨hz1_2, hz3_3⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 0 0 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 0 1 - (1 / 6 : ℝ))^2) by positivity)).mp hz1_2 with ⟨hz1_1, hz2_2⟩
  have ha1 : A 0 0 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz1_1)
  have ha2 : A 0 1 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz2_2)
  have ha3 : A 0 2 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz3_3)
  have ha4 : A 0 3 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz4_4)
  have ha5 : A 0 4 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz5_5)
  have ha6 : A 0 5 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz6_6)
  have ha7 : A 1 0 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz7_7)
  have ha8 : A 1 1 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz8_8)
  have ha9 : A 1 2 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz9_9)
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2 + (A 2 1 - (1 / 6 : ℝ))^2 + (A 2 2 - (1 / 6 : ℝ))^2 + (A 2 3 - (1 / 6 : ℝ))^2 + (A 2 4 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_18 with ⟨hz10_17, hz18_18⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2 + (A 2 1 - (1 / 6 : ℝ))^2 + (A 2 2 - (1 / 6 : ℝ))^2 + (A 2 3 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 4 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_17 with ⟨hz10_16, hz17_17⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2 + (A 2 1 - (1 / 6 : ℝ))^2 + (A 2 2 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 3 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_16 with ⟨hz10_15, hz16_16⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2 + (A 2 1 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 2 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_15 with ⟨hz10_14, hz15_15⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2 + (A 2 0 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 1 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_14 with ⟨hz10_13, hz14_14⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2 + (A 1 5 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 2 0 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_13 with ⟨hz10_12, hz13_13⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2 + (A 1 4 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_12 with ⟨hz10_11, hz12_12⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 1 3 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 1 4 - (1 / 6 : ℝ))^2) by positivity)).mp hz10_11 with ⟨hz10_10, hz11_11⟩
  have ha10 : A 1 3 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz10_10)
  have ha11 : A 1 4 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz11_11)
  have ha12 : A 1 5 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz12_12)
  have ha13 : A 2 0 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz13_13)
  have ha14 : A 2 1 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz14_14)
  have ha15 : A 2 2 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz15_15)
  have ha16 : A 2 3 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz16_16)
  have ha17 : A 2 4 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz17_17)
  have ha18 : A 2 5 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz18_18)
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2 + (A 3 4 - (1 / 6 : ℝ))^2 + (A 3 5 - (1 / 6 : ℝ))^2 + (A 4 0 - (1 / 6 : ℝ))^2 + (A 4 1 - (1 / 6 : ℝ))^2 + (A 4 2 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2 + (A 5 1 - (1 / 6 : ℝ))^2 + (A 5 2 - (1 / 6 : ℝ))^2 + (A 5 3 - (1 / 6 : ℝ))^2 + (A 5 4 - (1 / 6 : ℝ))^2 + (A 5 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_36 with ⟨hz19_27, hz28_36⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2 + (A 3 4 - (1 / 6 : ℝ))^2 + (A 3 5 - (1 / 6 : ℝ))^2 + (A 4 0 - (1 / 6 : ℝ))^2 + (A 4 1 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 2 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_27 with ⟨hz19_26, hz27_27⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2 + (A 3 4 - (1 / 6 : ℝ))^2 + (A 3 5 - (1 / 6 : ℝ))^2 + (A 4 0 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 1 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_26 with ⟨hz19_25, hz26_26⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2 + (A 3 4 - (1 / 6 : ℝ))^2 + (A 3 5 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 0 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_25 with ⟨hz19_24, hz25_25⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2 + (A 3 4 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_24 with ⟨hz19_23, hz24_24⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2 + (A 3 3 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 4 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_23 with ⟨hz19_22, hz23_23⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2 + (A 3 2 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 3 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_22 with ⟨hz19_21, hz22_22⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2 + (A 3 1 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 2 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_21 with ⟨hz19_20, hz21_21⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 3 0 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 3 1 - (1 / 6 : ℝ))^2) by positivity)).mp hz19_20 with ⟨hz19_19, hz20_20⟩
  have ha19 : A 3 0 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz19_19)
  have ha20 : A 3 1 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz20_20)
  have ha21 : A 3 2 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz21_21)
  have ha22 : A 3 3 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz22_22)
  have ha23 : A 3 4 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz23_23)
  have ha24 : A 3 5 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz24_24)
  have ha25 : A 4 0 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz25_25)
  have ha26 : A 4 1 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz26_26)
  have ha27 : A 4 2 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz27_27)
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2 + (A 5 1 - (1 / 6 : ℝ))^2 + (A 5 2 - (1 / 6 : ℝ))^2 + (A 5 3 - (1 / 6 : ℝ))^2 + (A 5 4 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 5 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_36 with ⟨hz28_35, hz36_36⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2 + (A 5 1 - (1 / 6 : ℝ))^2 + (A 5 2 - (1 / 6 : ℝ))^2 + (A 5 3 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 5 4 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_35 with ⟨hz28_34, hz35_35⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2 + (A 5 1 - (1 / 6 : ℝ))^2 + (A 5 2 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 5 3 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_34 with ⟨hz28_33, hz34_34⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2 + (A 5 1 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 5 2 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_33 with ⟨hz28_32, hz33_33⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2 + (A 5 0 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 5 1 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_32 with ⟨hz28_31, hz32_32⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2 + (A 4 5 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 5 0 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_31 with ⟨hz28_30, hz31_31⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2 + (A 4 4 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 5 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_30 with ⟨hz28_29, hz30_30⟩
  rcases (add_eq_zero_iff_of_nonneg
    (show 0 ≤ ((A 4 3 - (1 / 6 : ℝ))^2) by positivity)
    (show 0 ≤ ((A 4 4 - (1 / 6 : ℝ))^2) by positivity)).mp hz28_29 with ⟨hz28_28, hz29_29⟩
  have ha28 : A 4 3 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz28_28)
  have ha29 : A 4 4 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz29_29)
  have ha30 : A 4 5 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz30_30)
  have ha31 : A 5 0 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz31_31)
  have ha32 : A 5 1 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz32_32)
  have ha33 : A 5 2 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz33_33)
  have ha34 : A 5 3 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz34_34)
  have ha35 : A 5 4 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz35_35)
  have ha36 : A 5 5 = (1 / 6 : ℝ) :=
    sub_eq_zero.mp (sq_eq_zero_iff.mp hz36_36)
  funext i j
  fin_cases i <;> fin_cases j <;> simpa only [U6] using (by assumption)

