import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram6 (z0 : ℝ) : ℝ :=
  ((30943223799 / 20000000 : ℝ) * z0 * z0)

def squares6 (z0 : ℝ) : ℝ :=
  ((30943223799 / 20000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram6_eq (z0 : ℝ) :
    gram6 z0 = squares6 z0 := by
  unfold gram6 squares6
  ring

theorem gram6_nonneg (z0 : ℝ) :
    0 ≤ gram6 z0 := by
  rw [gram6_eq]
  unfold squares6
  positivity
