import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram78 (z0 z1 : ℝ) : ℝ :=
  ((3401261969303 / 500000000 : ℝ) * z0 * z0 + (-139536997784089 / 10000000000 : ℝ) * z0 * z1 + (-139536997784089 / 10000000000 : ℝ) * z1 * z0 + (72948712348161 / 2500000000 : ℝ) * z1 * z1)

def squares78 (z0 z1 : ℝ) : ℝ :=
  ((3401261969303 / 500000000 : ℝ) * ((1 : ℝ) * z0 + (-139536997784089 / 68025239386060 : ℝ) * z1)^2 + (378840730957074002178582719 / 680252393860600000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram78_eq (z0 z1 : ℝ) :
    gram78 z0 z1 = squares78 z0 z1 := by
  unfold gram78 squares78
  ring

theorem gram78_nonneg (z0 z1 : ℝ) :
    0 ≤ gram78 z0 z1 := by
  rw [gram78_eq]
  unfold squares78
  positivity
