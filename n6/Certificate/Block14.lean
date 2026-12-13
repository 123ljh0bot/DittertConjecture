import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram14 (z0 z1 : ℝ) : ℝ :=
  ((102835142211 / 2000000000 : ℝ) * z0 * z0 + (-220834490123 / 10000000000 : ℝ) * z0 * z1 + (-220834490123 / 10000000000 : ℝ) * z1 * z0 + (141620655457 / 2000000000 : ℝ) * z1 * z1)

def squares14 (z0 z1 : ℝ) : ℝ :=
  ((102835142211 / 2000000000 : ℝ) * ((1 : ℝ) * z0 + (-220834490123 / 514175711055 : ℝ) * z1)^2 + (157660817035252660165273 / 2570878555275000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram14_eq (z0 z1 : ℝ) :
    gram14 z0 z1 = squares14 z0 z1 := by
  unfold gram14 squares14
  ring

theorem gram14_nonneg (z0 z1 : ℝ) :
    0 ≤ gram14 z0 z1 := by
  rw [gram14_eq]
  unfold squares14
  positivity
