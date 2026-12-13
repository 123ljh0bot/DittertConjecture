import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram17 (z0 z1 : ℝ) : ℝ :=
  ((523890027401 / 5000000000 : ℝ) * z0 * z0 + (9234235489 / 200000000 : ℝ) * z0 * z1 + (9234235489 / 200000000 : ℝ) * z1 * z0 + (214846854619 / 10000000000 : ℝ) * z1 * z1)

def squares17 (z0 z1 : ℝ) : ℝ :=
  ((523890027401 / 5000000000 : ℝ) * ((1 : ℝ) * z0 + (230855887225 / 523890027401 : ℝ) * z1)^2 + (5967243220482737013969 / 5238900274010000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram17_eq (z0 z1 : ℝ) :
    gram17 z0 z1 = squares17 z0 z1 := by
  unfold gram17 squares17
  ring

theorem gram17_nonneg (z0 z1 : ℝ) :
    0 ≤ gram17 z0 z1 := by
  rw [gram17_eq]
  unfold squares17
  positivity
