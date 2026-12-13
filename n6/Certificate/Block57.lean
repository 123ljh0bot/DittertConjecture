import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram57 (z0 : ℝ) : ℝ :=
  ((406026824001 / 5000000000 : ℝ) * z0 * z0)

def squares57 (z0 : ℝ) : ℝ :=
  ((406026824001 / 5000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram57_eq (z0 : ℝ) :
    gram57 z0 = squares57 z0 := by
  unfold gram57 squares57
  ring

theorem gram57_nonneg (z0 : ℝ) :
    0 ≤ gram57 z0 := by
  rw [gram57_eq]
  unfold squares57
  positivity
