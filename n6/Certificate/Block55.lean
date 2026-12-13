import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram55 (z0 z1 : ℝ) : ℝ :=
  ((3789145182827 / 2000000000 : ℝ) * z0 * z0 + (19246713615051 / 10000000000 : ℝ) * z0 * z1 + (19246713615051 / 10000000000 : ℝ) * z1 * z0 + (5034731907333 / 2500000000 : ℝ) * z1 * z1)

def squares55 (z0 z1 : ℝ) : ℝ :=
  ((3789145182827 / 2000000000 : ℝ) * ((1 : ℝ) * z0 + (19246713615051 / 18945725914135 : ℝ) * z1)^2 + (11110618090135081125675219 / 189457259141350000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram55_eq (z0 z1 : ℝ) :
    gram55 z0 z1 = squares55 z0 z1 := by
  unfold gram55 squares55
  ring

theorem gram55_nonneg (z0 z1 : ℝ) :
    0 ≤ gram55 z0 z1 := by
  rw [gram55_eq]
  unfold squares55
  positivity
