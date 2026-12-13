import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram35 (z0 z1 : ℝ) : ℝ :=
  ((420230524487 / 2500000000 : ℝ) * z0 * z0 + (1672076498311 / 10000000000 : ℝ) * z0 * z1 + (1672076498311 / 10000000000 : ℝ) * z1 * z0 + (237208378839 / 1250000000 : ℝ) * z1 * z1)

def squares35 (z0 z1 : ℝ) : ℝ :=
  ((420230524487 / 2500000000 : ℝ) * ((1 : ℝ) * z0 + (1672076498311 / 1680922097948 : ℝ) * z1)^2 + (78798126053438240465251 / 3361844195896000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram35_eq (z0 z1 : ℝ) :
    gram35 z0 z1 = squares35 z0 z1 := by
  unfold gram35 squares35
  ring

theorem gram35_nonneg (z0 z1 : ℝ) :
    0 ≤ gram35 z0 z1 := by
  rw [gram35_eq]
  unfold squares35
  positivity
