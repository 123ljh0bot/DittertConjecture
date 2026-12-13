import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram7 (z0 z1 : ℝ) : ℝ :=
  ((62546306251 / 50000000 : ℝ) * z0 * z0 + (94991479083 / 100000000 : ℝ) * z0 * z1 + (94991479083 / 100000000 : ℝ) * z1 * z0 + (36149849051 / 50000000 : ℝ) * z1 * z1)

def squares7 (z0 z1 : ℝ) : ℝ :=
  ((62546306251 / 50000000 : ℝ) * ((1 : ℝ) * z0 + (94991479083 / 125092612502 : ℝ) * z1)^2 + (4155404061808870063 / 2501852250040000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram7_eq (z0 z1 : ℝ) :
    gram7 z0 z1 = squares7 z0 z1 := by
  unfold gram7 squares7
  ring

theorem gram7_nonneg (z0 z1 : ℝ) :
    0 ≤ gram7 z0 z1 := by
  rw [gram7_eq]
  unfold squares7
  positivity
