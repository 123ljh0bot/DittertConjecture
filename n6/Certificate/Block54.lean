import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram54 (z0 : ℝ) : ℝ :=
  ((781596394173 / 10000000000 : ℝ) * z0 * z0)

def squares54 (z0 : ℝ) : ℝ :=
  ((781596394173 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram54_eq (z0 : ℝ) :
    gram54 z0 = squares54 z0 := by
  unfold gram54 squares54
  ring

theorem gram54_nonneg (z0 : ℝ) :
    0 ≤ gram54 z0 := by
  rw [gram54_eq]
  unfold squares54
  positivity
