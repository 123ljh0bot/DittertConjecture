import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram61 (z0 : ℝ) : ℝ :=
  ((70091042300369 / 5000000000 : ℝ) * z0 * z0)

def squares61 (z0 : ℝ) : ℝ :=
  ((70091042300369 / 5000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram61_eq (z0 : ℝ) :
    gram61 z0 = squares61 z0 := by
  unfold gram61 squares61
  ring

theorem gram61_nonneg (z0 : ℝ) :
    0 ≤ gram61 z0 := by
  rw [gram61_eq]
  unfold squares61
  positivity
