import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram19 (z0 : ℝ) : ℝ :=
  ((1534352557327 / 10000000000 : ℝ) * z0 * z0)

def squares19 (z0 : ℝ) : ℝ :=
  ((1534352557327 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram19_eq (z0 : ℝ) :
    gram19 z0 = squares19 z0 := by
  unfold gram19 squares19
  ring

theorem gram19_nonneg (z0 : ℝ) :
    0 ≤ gram19 z0 := by
  rw [gram19_eq]
  unfold squares19
  positivity
