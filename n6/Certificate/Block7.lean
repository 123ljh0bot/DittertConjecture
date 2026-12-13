import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram7 (z0 : ℝ) : ℝ :=
  ((822322869183 / 10000000000 : ℝ) * z0 * z0)

def squares7 (z0 : ℝ) : ℝ :=
  ((822322869183 / 10000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram7_eq (z0 : ℝ) :
    gram7 z0 = squares7 z0 := by
  unfold gram7 squares7
  ring

theorem gram7_nonneg (z0 : ℝ) :
    0 ≤ gram7 z0 := by
  rw [gram7_eq]
  unfold squares7
  positivity
