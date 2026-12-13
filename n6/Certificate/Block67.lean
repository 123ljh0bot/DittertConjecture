import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram67 (z0 z1 : ℝ) : ℝ :=
  ((39148229908399 / 10000000000 : ℝ) * z0 * z0 + (71953022727 / 19531250 : ℝ) * z0 * z1 + (71953022727 / 19531250 : ℝ) * z1 * z0 + (1599624625429 / 400000000 : ℝ) * z1 * z1)

def squares67 (z0 z1 : ℝ) : ℝ :=
  ((39148229908399 / 10000000000 : ℝ) * ((1 : ℝ) * z0 + (36839947636224 / 39148229908399 : ℝ) * z1)^2 + (208380073246051848864976099 / 391482299083990000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram67_eq (z0 z1 : ℝ) :
    gram67 z0 z1 = squares67 z0 z1 := by
  unfold gram67 squares67
  ring

theorem gram67_nonneg (z0 z1 : ℝ) :
    0 ≤ gram67 z0 z1 := by
  rw [gram67_eq]
  unfold squares67
  positivity
