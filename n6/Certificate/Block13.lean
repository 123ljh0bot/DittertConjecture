import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram13 (z0 z1 z2 : ℝ) : ℝ :=
  ((1015806548627 / 2500000000 : ℝ) * z0 * z0 + (-16095431053 / 5000000000 : ℝ) * z0 * z1 + (-74039165833 / 10000000000 : ℝ) * z0 * z2 + (-16095431053 / 5000000000 : ℝ) * z1 * z0 + (176111572619 / 5000000000 : ℝ) * z1 * z1 + (279821365283 / 10000000000 : ℝ) * z1 * z2 + (-74039165833 / 10000000000 : ℝ) * z2 * z0 + (279821365283 / 10000000000 : ℝ) * z2 * z1 + (150253677033 / 5000000000 : ℝ) * z2 * z2)

def squares13 (z0 z1 z2 : ℝ) : ℝ :=
  ((1015806548627 / 2500000000 : ℝ) * ((1 : ℝ) * z0 + (-1238110081 / 156277930558 : ℝ) * z1 + (-74039165833 / 4063226194508 : ℝ) * z2)^2 + (27502424200767496446109 / 781389652790000000000 : ℝ) * ((1 : ℝ) * z1 + (43638235254734757955441 / 55004848401534992892218 : ℝ) * z2)^2 + (55507914406649199127691448982434481 / 7150630292199549075988340000000000 : ℝ) * ((1 : ℝ) * z2)^2)

theorem gram13_eq (z0 z1 z2 : ℝ) :
    gram13 z0 z1 z2 = squares13 z0 z1 z2 := by
  unfold gram13 squares13
  ring

theorem gram13_nonneg (z0 z1 z2 : ℝ) :
    0 ≤ gram13 z0 z1 z2 := by
  rw [gram13_eq]
  unfold squares13
  positivity
