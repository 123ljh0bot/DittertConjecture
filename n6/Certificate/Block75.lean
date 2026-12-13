import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram75 (z0 : ℝ) : ℝ :=
  ((75446002896949 / 10000000000 : ℝ) * z0 * z0)

def squares75 (z0 : ℝ) : ℝ :=
  ((75446002896949 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram75_eq (z0 : ℝ) :
    gram75 z0 = squares75 z0 := by
  unfold gram75 squares75
  ring

theorem gram75_nonneg (z0 : ℝ) :
    0 ≤ gram75 z0 := by
  rw [gram75_eq]
  unfold squares75
  positivity
