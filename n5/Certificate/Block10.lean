import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram10 (z0 z1 : ℝ) : ℝ :=
  ((34462486663619 / 10000000000 : ℝ) * z0 * z0 + (-861536643879 / 1250000000 : ℝ) * z0 * z1 + (-861536643879 / 1250000000 : ℝ) * z1 * z0 + (220576768613 / 1600000000 : ℝ) * z1 * z1)

def squares10 (z0 z1 : ℝ) : ℝ :=
  ((34462486663619 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (-6892293151032 / 34462486663619 : ℝ) * z1)^2 + (25779146691700954101079 / 1378499466544760000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram10_eq (z0 z1 : ℝ) :
    gram10 z0 z1 = squares10 z0 z1 := by
  unfold gram10 squares10
  ring

theorem gram10_nonneg (z0 z1 : ℝ) :
    0 ≤ gram10 z0 z1 := by
  rw [gram10_eq]
  unfold squares10
  positivity
