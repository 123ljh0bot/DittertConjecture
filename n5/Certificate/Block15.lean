import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram15 (z0 : ℝ) : ℝ :=
  ((30144612343091 / 40000000000 : ℝ) * z0 * z0)

def squares15 (z0 : ℝ) : ℝ :=
  ((30144612343091 / 40000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram15_eq (z0 : ℝ) :
    gram15 z0 = squares15 z0 := by
  unfold gram15 squares15
  ring

theorem gram15_nonneg (z0 : ℝ) :
    0 ≤ gram15 z0 := by
  rw [gram15_eq]
  unfold squares15
  positivity
