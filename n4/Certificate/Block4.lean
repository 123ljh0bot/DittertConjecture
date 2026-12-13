import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram4 (z0 z1 : ℝ) : ℝ :=
  ((3638221562393249 / 7752000000000 : ℝ) * z0 * z0 + (1868542317459 / 4000000000 : ℝ) * z0 * z1 + (1868542317459 / 4000000000 : ℝ) * z1 * z0 + (2797336875278659 / 1938000000000 : ℝ) * z1 * z1)

def squares4 (z0 z1 : ℝ) : ℝ :=
  ((3638221562393249 / 7752000000000 : ℝ) * ((1 : ℝ) * z0 + (3621235011235542 / 3638221562393249 : ℝ) * z1)^2 + (137979911705341057247349287293 / 141017467758362331240000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram4_eq (z0 z1 : ℝ) :
    gram4 z0 z1 = squares4 z0 z1 := by
  unfold gram4 squares4
  ring

theorem gram4_nonneg (z0 z1 : ℝ) :
    0 ≤ gram4 z0 z1 := by
  rw [gram4_eq]
  unfold squares4
  positivity
