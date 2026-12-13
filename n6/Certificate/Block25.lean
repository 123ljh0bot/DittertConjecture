import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram25 (z0 : ℝ) : ℝ :=
  ((20273502597 / 10000000000 : ℝ) * z0 * z0)

def squares25 (z0 : ℝ) : ℝ :=
  ((20273502597 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram25_eq (z0 : ℝ) :
    gram25 z0 = squares25 z0 := by
  unfold gram25 squares25
  ring

theorem gram25_nonneg (z0 : ℝ) :
    0 ≤ gram25 z0 := by
  rw [gram25_eq]
  unfold squares25
  positivity
