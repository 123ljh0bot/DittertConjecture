import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram18 (z0 z1 : ℝ) : ℝ :=
  ((38419554581 / 2000000000 : ℝ) * z0 * z0 + (-36564606081 / 2500000000 : ℝ) * z0 * z1 + (-36564606081 / 2500000000 : ℝ) * z1 * z0 + (38687384563 / 2500000000 : ℝ) * z1 * z1)

def squares18 (z0 z1 : ℝ) : ℝ :=
  ((38419554581 / 2000000000 : ℝ) * ((1 : ℝ) * z0 + (-146258424324 / 192097772905 : ℝ) * z1)^2 + (2083878742636767951271 / 480244432262500000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram18_eq (z0 z1 : ℝ) :
    gram18 z0 z1 = squares18 z0 z1 := by
  unfold gram18 squares18
  ring

theorem gram18_nonneg (z0 z1 : ℝ) :
    0 ≤ gram18 z0 z1 := by
  rw [gram18_eq]
  unfold squares18
  positivity
