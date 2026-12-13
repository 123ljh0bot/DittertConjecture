import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram21 (z0 : ℝ) : ℝ :=
  ((35833286549 / 10000000000 : ℝ) * z0 * z0)

def squares21 (z0 : ℝ) : ℝ :=
  ((35833286549 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram21_eq (z0 : ℝ) :
    gram21 z0 = squares21 z0 := by
  unfold gram21 squares21
  ring

theorem gram21_nonneg (z0 : ℝ) :
    0 ≤ gram21 z0 := by
  rw [gram21_eq]
  unfold squares21
  positivity
