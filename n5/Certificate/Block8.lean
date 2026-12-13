import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram8 (z0 z1 : ℝ) : ℝ :=
  ((91464040419323 / 40000000000 : ℝ) * z0 * z0 + (-911374362153 / 2000000000 : ℝ) * z0 * z1 + (-911374362153 / 2000000000 : ℝ) * z1 * z0 + (3663486006071 / 40000000000 : ℝ) * z1 * z1)

def squares8 (z0 z1 : ℝ) : ℝ :=
  ((91464040419323 / 40000000000 : ℝ) * ((1 : ℝ) * z0 + (-18227487243060 / 91464040419323 : ℝ) * z1)^2 + (2835940938987089845546333 / 3658561616772920000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram8_eq (z0 z1 : ℝ) :
    gram8 z0 z1 = squares8 z0 z1 := by
  unfold gram8 squares8
  ring

theorem gram8_nonneg (z0 z1 : ℝ) :
    0 ≤ gram8 z0 z1 := by
  rw [gram8_eq]
  unfold squares8
  positivity
