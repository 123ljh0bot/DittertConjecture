import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram26 (z0 : ℝ) : ℝ :=
  ((28532143471 / 2500000000 : ℝ) * z0 * z0)

def squares26 (z0 : ℝ) : ℝ :=
  ((28532143471 / 2500000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram26_eq (z0 : ℝ) :
    gram26 z0 = squares26 z0 := by
  unfold gram26 squares26
  ring

theorem gram26_nonneg (z0 : ℝ) :
    0 ≤ gram26 z0 := by
  rw [gram26_eq]
  unfold squares26
  positivity
