import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram77 (z0 : ℝ) : ℝ :=
  ((640514591511 / 5000000000 : ℝ) * z0 * z0)

def squares77 (z0 : ℝ) : ℝ :=
  ((640514591511 / 5000000000 : ℝ) * ((1 : ℝ) * z0)^2)

theorem gram77_eq (z0 : ℝ) :
    gram77 z0 = squares77 z0 := by
  unfold gram77 squares77
  ring

theorem gram77_nonneg (z0 : ℝ) :
    0 ≤ gram77 z0 := by
  rw [gram77_eq]
  unfold squares77
  positivity
