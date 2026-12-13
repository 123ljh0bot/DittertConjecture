import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram20 (z0 : ℝ) : ℝ :=
  ((354878328177187 / 40000000000 : ℝ) * z0 * z0)

def squares20 (z0 : ℝ) : ℝ :=
  ((354878328177187 / 40000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram20_eq (z0 : ℝ) :
    gram20 z0 = squares20 z0 := by
  unfold gram20 squares20
  ring

theorem gram20_nonneg (z0 : ℝ) :
    0 ≤ gram20 z0 := by
  rw [gram20_eq]
  unfold squares20
  positivity
