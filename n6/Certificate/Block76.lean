import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram76 (z0 z1 : ℝ) : ℝ :=
  ((46683913161953 / 10000000000 : ℝ) * z0 * z0 + (2284853967879 / 500000000 : ℝ) * z0 * z1 + (2284853967879 / 500000000 : ℝ) * z1 * z0 + (45530746333077 / 10000000000 : ℝ) * z1 * z1)

def squares76 (z0 z1 : ℝ) : ℝ :=
  ((46683913161953 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (45697079357580 / 46683913161953 : ℝ) * z1)^2 + (37330346199312505678362981 / 466839131619530000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram76_eq (z0 z1 : ℝ) :
    gram76 z0 z1 = squares76 z0 z1 := by
  unfold gram76 squares76
  ring

theorem gram76_nonneg (z0 z1 : ℝ) :
    0 ≤ gram76 z0 z1 := by
  rw [gram76_eq]
  unfold squares76
  positivity
