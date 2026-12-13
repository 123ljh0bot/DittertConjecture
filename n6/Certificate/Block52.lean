import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram52 (z0 : ℝ) : ℝ :=
  ((77557646919 / 2000000000 : ℝ) * z0 * z0)

def squares52 (z0 : ℝ) : ℝ :=
  ((77557646919 / 2000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram52_eq (z0 : ℝ) :
    gram52 z0 = squares52 z0 := by
  unfold gram52 squares52
  ring

theorem gram52_nonneg (z0 : ℝ) :
    0 ≤ gram52 z0 := by
  rw [gram52_eq]
  unfold squares52
  positivity
