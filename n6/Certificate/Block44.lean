import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gram44 (z0 z1 : ℝ) : ℝ :=
  ((9617859185667 / 2000000000 : ℝ) * z0 * z0 + (104308031285847 / 10000000000 : ℝ) * z0 * z1 + (104308031285847 / 10000000000 : ℝ) * z1 * z0 + (237722343569093 / 10000000000 : ℝ) * z1 * z1)

def squares44 (z0 z1 : ℝ) : ℝ :=
  ((9617859185667 / 2000000000 : ℝ) * ((1 : ℝ) * z0 + (34769343761949 / 16029765309445 : ℝ) * z1)^2 + (91955789657033570071073791 / 80148826547225000000000 : ℝ) * ((1 : ℝ) * z1)^2)

theorem gram44_eq (z0 z1 : ℝ) :
    gram44 z0 z1 = squares44 z0 z1 := by
  unfold gram44 squares44
  ring

theorem gram44_nonneg (z0 z1 : ℝ) :
    0 ≤ gram44 z0 z1 := by
  rw [gram44_eq]
  unfold squares44
  positivity
