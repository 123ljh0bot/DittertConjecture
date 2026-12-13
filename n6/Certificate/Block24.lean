import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram24 (z0 : ℝ) : ℝ :=
  ((3487608832089 / 2000000000 : ℝ) * z0 * z0)

def squares24 (z0 : ℝ) : ℝ :=
  ((3487608832089 / 2000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram24_eq (z0 : ℝ) :
    gram24 z0 = squares24 z0 := by
  unfold gram24 squares24
  ring

theorem gram24_nonneg (z0 : ℝ) :
    0 ≤ gram24 z0 := by
  rw [gram24_eq]
  unfold squares24
  positivity
