import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram19 (z0 z1 : ℝ) : ℝ :=
  ((700013065953 / 5000000000 : ℝ) * z0 * z0 + (2769352061751 / 20000000000 : ℝ) * z0 * z1 + (2769352061751 / 20000000000 : ℝ) * z1 * z0 + (112989278231 / 800000000 : ℝ) * z1 * z1)

def squares19 (z0 z1 : ℝ) : ℝ :=
  ((700013065953 / 5000000000 : ℝ) * ((1 : ℝ) * z0 + (923117353917 / 933350754604 : ℝ) * z1)^2 + (80028755168457499909433 / 18667015092080000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram19_eq (z0 z1 : ℝ) :
    gram19 z0 z1 = squares19 z0 z1 := by
  unfold gram19 squares19
  ring

theorem gram19_nonneg (z0 z1 : ℝ) :
    0 ≤ gram19 z0 z1 := by
  rw [gram19_eq]
  unfold squares19
  positivity
