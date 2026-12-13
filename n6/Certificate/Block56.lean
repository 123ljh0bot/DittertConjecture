import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram56 (z0 : ℝ) : ℝ :=
  ((3299590168951 / 10000000000 : ℝ) * z0 * z0)

def squares56 (z0 : ℝ) : ℝ :=
  ((3299590168951 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram56_eq (z0 : ℝ) :
    gram56 z0 = squares56 z0 := by
  unfold gram56 squares56
  ring

theorem gram56_nonneg (z0 : ℝ) :
    0 ≤ gram56 z0 := by
  rw [gram56_eq]
  unfold squares56
  positivity
