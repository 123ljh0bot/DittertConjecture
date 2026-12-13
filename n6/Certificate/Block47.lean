import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram47 (z0 : ℝ) : ℝ :=
  ((131487346467763 / 5000000000 : ℝ) * z0 * z0)

def squares47 (z0 : ℝ) : ℝ :=
  ((131487346467763 / 5000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram47_eq (z0 : ℝ) :
    gram47 z0 = squares47 z0 := by
  unfold gram47 squares47
  ring

theorem gram47_nonneg (z0 : ℝ) :
    0 ≤ gram47 z0 := by
  rw [gram47_eq]
  unfold squares47
  positivity
