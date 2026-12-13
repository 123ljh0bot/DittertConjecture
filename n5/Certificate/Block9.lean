import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram9 (z0 z1 : ℝ) : ℝ :=
  ((9079934845889 / 10000000000 : ℝ) * z0 * z0 + (7263328900919 / 40000000000 : ℝ) * z0 * z1 + (7263328900919 / 40000000000 : ℝ) * z1 * z0 + (1453049876853 / 40000000000 : ℝ) * z1 * z1)

def squares9 (z0 z1 : ℝ) : ℝ :=
  ((9079934845889 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (7263328900919 / 36319739383556 : ℝ) * z1)^2 + (18446115683891414184707 / 1452789575342240000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram9_eq (z0 z1 : ℝ) :
    gram9 z0 z1 = squares9 z0 z1 := by
  unfold gram9 squares9
  ring

theorem gram9_nonneg (z0 z1 : ℝ) :
    0 ≤ gram9 z0 z1 := by
  rw [gram9_eq]
  unfold squares9
  positivity
