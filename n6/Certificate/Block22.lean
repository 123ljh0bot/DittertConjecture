import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram22 (z0 z1 : ℝ) : ℝ :=
  ((902538277217 / 10000000000 : ℝ) * z0 * z0 + (676341001 / 25000000 : ℝ) * z0 * z1 + (676341001 / 25000000 : ℝ) * z1 * z0 + (48083184139 / 5000000000 : ℝ) * z1 * z1)

def squares22 (z0 z1 : ℝ) : ℝ :=
  ((902538277217 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (270536400400 / 902538277217 : ℝ) * z1)^2 + (6801942205226279381163 / 4512691386085000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram22_eq (z0 z1 : ℝ) :
    gram22 z0 z1 = squares22 z0 z1 := by
  unfold gram22 squares22
  ring

theorem gram22_nonneg (z0 z1 : ℝ) :
    0 ≤ gram22 z0 z1 := by
  rw [gram22_eq]
  unfold squares22
  positivity
