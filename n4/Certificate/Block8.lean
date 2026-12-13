import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram8 (z0 z1 : ℝ) : ℝ :=
  ((195090096993 / 100000000 : ℝ) * z0 * z0 + (19022980753 / 20000000 : ℝ) * z0 * z1 + (19022980753 / 20000000 : ℝ) * z1 * z0 + (5403265611 / 10000000 : ℝ) * z1 * z1)

def squares8 (z0 z1 : ℝ) : ℝ :=
  ((195090096993 / 100000000 : ℝ) * ((1 : ℝ) * z0 + (95114903765 / 195090096993 : ℝ) * z1)^2 + (298878240612820580401 / 3901801939860000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram8_eq (z0 z1 : ℝ) :
    gram8 z0 z1 = squares8 z0 z1 := by
  unfold gram8 squares8
  ring

theorem gram8_nonneg (z0 z1 : ℝ) :
    0 ≤ gram8 z0 z1 := by
  rw [gram8_eq]
  unfold squares8
  positivity
