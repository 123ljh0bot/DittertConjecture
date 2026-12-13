import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram46 (z0 z1 : ℝ) : ℝ :=
  ((23339677970981 / 10000000000 : ℝ) * z0 * z0 + (-5569013409811 / 1250000000 : ℝ) * z0 * z1 + (-5569013409811 / 1250000000 : ℝ) * z1 * z0 + (17686262200287 / 2000000000 : ℝ) * z1 * z1)

def squares46 (z0 z1 : ℝ) : ℝ :=
  ((23339677970981 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (-44552107278488 / 23339677970981 : ℝ) * z1)^2 + (79068058371258797991791591 / 233396779709810000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram46_eq (z0 z1 : ℝ) :
    gram46 z0 z1 = squares46 z0 z1 := by
  unfold gram46 squares46
  ring

theorem gram46_nonneg (z0 z1 : ℝ) :
    0 ≤ gram46 z0 z1 := by
  rw [gram46_eq]
  unfold squares46
  positivity
