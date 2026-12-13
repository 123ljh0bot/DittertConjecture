import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram72 (z0 : ℝ) : ℝ :=
  ((6617570971 / 100000000 : ℝ) * z0 * z0)

def squares72 (z0 : ℝ) : ℝ :=
  ((6617570971 / 100000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram72_eq (z0 : ℝ) :
    gram72 z0 = squares72 z0 := by
  unfold gram72 squares72
  ring

theorem gram72_nonneg (z0 : ℝ) :
    0 ≤ gram72 z0 := by
  rw [gram72_eq]
  unfold squares72
  positivity
