import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram31 (z0 : ℝ) : ℝ :=
  ((2088819767951 / 1250000000 : ℝ) * z0 * z0)

def squares31 (z0 : ℝ) : ℝ :=
  ((2088819767951 / 1250000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram31_eq (z0 : ℝ) :
    gram31 z0 = squares31 z0 := by
  unfold gram31 squares31
  ring

theorem gram31_nonneg (z0 : ℝ) :
    0 ≤ gram31 z0 := by
  rw [gram31_eq]
  unfold squares31
  positivity
