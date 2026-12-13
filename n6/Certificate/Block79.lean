import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram79 (z0 : ℝ) : ℝ :=
  ((1833895925063 / 10000000000 : ℝ) * z0 * z0)

def squares79 (z0 : ℝ) : ℝ :=
  ((1833895925063 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram79_eq (z0 : ℝ) :
    gram79 z0 = squares79 z0 := by
  unfold gram79 squares79
  ring

theorem gram79_nonneg (z0 : ℝ) :
    0 ≤ gram79 z0 := by
  rw [gram79_eq]
  unfold squares79
  positivity
