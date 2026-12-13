import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram37 (z0 : ℝ) : ℝ :=
  ((160185917441 / 10000000000 : ℝ) * z0 * z0)

def squares37 (z0 : ℝ) : ℝ :=
  ((160185917441 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram37_eq (z0 : ℝ) :
    gram37 z0 = squares37 z0 := by
  unfold gram37 squares37
  ring

theorem gram37_nonneg (z0 : ℝ) :
    0 ≤ gram37 z0 := by
  rw [gram37_eq]
  unfold squares37
  positivity
