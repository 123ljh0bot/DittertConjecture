import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram2 (z0 : ℝ) : ℝ :=
  ((255892811731 / 8000000000 : ℝ) * z0 * z0)

def squares2 (z0 : ℝ) : ℝ :=
  ((255892811731 / 8000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram2_eq (z0 : ℝ) :
    gram2 z0 = squares2 z0 := by
  unfold gram2 squares2
  ring

theorem gram2_nonneg (z0 : ℝ) :
    0 ≤ gram2 z0 := by
  rw [gram2_eq]
  unfold squares2
  positivity
