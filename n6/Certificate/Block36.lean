import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram36 (z0 : ℝ) : ℝ :=
  ((82194821687 / 10000000000 : ℝ) * z0 * z0)

def squares36 (z0 : ℝ) : ℝ :=
  ((82194821687 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram36_eq (z0 : ℝ) :
    gram36 z0 = squares36 z0 := by
  unfold gram36 squares36
  ring

theorem gram36_nonneg (z0 : ℝ) :
    0 ≤ gram36 z0 := by
  rw [gram36_eq]
  unfold squares36
  positivity
