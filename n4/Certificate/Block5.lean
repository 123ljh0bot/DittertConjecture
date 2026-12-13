import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram5 (z0 z1 : ℝ) : ℝ :=
  ((242419509321 / 100000000 : ℝ) * z0 * z0 + (140694338723 / 50000000 : ℝ) * z0 * z1 + (140694338723 / 50000000 : ℝ) * z1 * z0 + (163325328651 / 50000000 : ℝ) * z1 * z1)

def squares5 (z0 z1 : ℝ) : ℝ :=
  ((242419509321 / 100000000 : ℝ) * ((1 : ℝ) * z0 + (281388677446 / 242419509321 : ℝ) * z1)^2 + (3452133861968314513 / 12120975466050000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram5_eq (z0 z1 : ℝ) :
    gram5 z0 z1 = squares5 z0 z1 := by
  unfold gram5 squares5
  ring

theorem gram5_nonneg (z0 z1 : ℝ) :
    0 ≤ gram5 z0 z1 := by
  rw [gram5_eq]
  unfold squares5
  positivity
