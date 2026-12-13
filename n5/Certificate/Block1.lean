import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram2 (z0 z1 : ℝ) : ℝ :=
  ((2206311964829802683 / 21600000000000000 : ℝ) * z0 * z0 + (-780891262539 / 40000000000 : ℝ) * z0 * z1 + (-780891262539 / 40000000000 : ℝ) * z1 * z0 + (33265232129 / 8000000000 : ℝ) * z1 * z1)

def squares2 (z0 z1 : ℝ) : ℝ :=
  ((2206311964829802683 / 21600000000000000 : ℝ) * ((1 : ℝ) * z0 + (-421681281771060000 / 2206311964829802683 : ℝ) * z1)^2 + (7536033956800100356797734107 / 17650495718638421464000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram2_eq (z0 z1 : ℝ) :
    gram2 z0 z1 = squares2 z0 z1 := by
  unfold gram2 squares2
  ring

theorem gram2_nonneg (z0 z1 : ℝ) :
    0 ≤ gram2 z0 z1 := by
  rw [gram2_eq]
  unfold squares2
  positivity
