import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram74 (z0 : ℝ) : ℝ :=
  ((494778295417 / 5000000000 : ℝ) * z0 * z0)

def squares74 (z0 : ℝ) : ℝ :=
  ((494778295417 / 5000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram74_eq (z0 : ℝ) :
    gram74 z0 = squares74 z0 := by
  unfold gram74 squares74
  ring

theorem gram74_nonneg (z0 : ℝ) :
    0 ≤ gram74 z0 := by
  rw [gram74_eq]
  unfold squares74
  positivity
