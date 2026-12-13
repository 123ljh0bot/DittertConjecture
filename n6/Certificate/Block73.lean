import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram73 (z0 z1 : ℝ) : ℝ :=
  ((139154882437797 / 10000000000 : ℝ) * z0 * z0 + (131750626479367 / 5000000000 : ℝ) * z0 * z1 + (131750626479367 / 5000000000 : ℝ) * z1 * z0 + (102040866536833 / 2000000000 : ℝ) * z1 * z1)

def squares73 (z0 z1 : ℝ) : ℝ :=
  ((139154882437797 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (263501252958734 / 139154882437797 : ℝ) * z1)^2 + (1564513623096926490552501749 / 1391548824377970000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram73_eq (z0 z1 : ℝ) :
    gram73 z0 z1 = squares73 z0 z1 := by
  unfold gram73 squares73
  ring

theorem gram73_nonneg (z0 z1 : ℝ) :
    0 ≤ gram73 z0 z1 := by
  rw [gram73_eq]
  unfold squares73
  positivity
