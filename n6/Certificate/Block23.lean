import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram23 (z0 : ℝ) : ℝ :=
  ((217014742657 / 5000000000 : ℝ) * z0 * z0)

def squares23 (z0 : ℝ) : ℝ :=
  ((217014742657 / 5000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram23_eq (z0 : ℝ) :
    gram23 z0 = squares23 z0 := by
  unfold gram23 squares23
  ring

theorem gram23_nonneg (z0 : ℝ) :
    0 ≤ gram23 z0 := by
  rw [gram23_eq]
  unfold squares23
  positivity
