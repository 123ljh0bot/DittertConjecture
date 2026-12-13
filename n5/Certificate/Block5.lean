import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram5 (z0 z1 : ℝ) : ℝ :=
  ((6701405933163583 / 3375000000000 : ℝ) * z0 * z0 + (15616574483223 / 40000000000 : ℝ) * z0 * z1 + (15616574483223 / 40000000000 : ℝ) * z1 * z0 + (3144014213551 / 40000000000 : ℝ) * z1 * z1)

def squares5 (z0 z1 : ℝ) : ℝ :=
  ((6701405933163583 / 3375000000000 : ℝ) * ((1 : ℝ) * z0 + (10541187776175525 / 53611247465308664 : ℝ) * z1)^2 + (3937279988845557483210788789 / 2144449898612346560000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram5_eq (z0 z1 : ℝ) :
    gram5 z0 z1 = squares5 z0 z1 := by
  unfold gram5 squares5
  ring

theorem gram5_nonneg (z0 z1 : ℝ) :
    0 ≤ gram5 z0 z1 := by
  rw [gram5_eq]
  unfold squares5
  positivity
