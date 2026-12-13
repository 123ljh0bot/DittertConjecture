import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Matrix4 := Fin 4 → Fin 4 → ℝ

def K4 : Set Matrix4 :=
  { A | (∀ i j, 0 ≤ A i j) ∧
    A 0 0 + A 0 1 + A 0 2 + A 0 3 +
    A 1 0 + A 1 1 + A 1 2 + A 1 3 +
    A 2 0 + A 2 1 + A 2 2 + A 2 3 +
    A 3 0 + A 3 1 + A 3 2 + A 3 3 = 4 }

def U4 : Matrix4 := fun _ _ => (1 / 4 : ℝ)

def scalarPermanent (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  ((x0 * x5 * x10 * x15 + x0 * x5 * x11 * x14 + x0 * x6 * x9 * x15 + x0 * x6 * x11 * x13 + x0 * x7 * x9 * x14 + x0 * x7 * x10 * x13 + x1 * x4 * x10 * x15 + x1 * x4 * x11 * x14 + x1 * x6 * x8 * x15 + x1 * x6 * x11 * x12 + x1 * x7 * x8 * x14 + x1 * x7 * x10 * x12) + (x2 * x4 * x9 * x15 + x2 * x4 * x11 * x13 + x2 * x5 * x8 * x15 + x2 * x5 * x11 * x12 + x2 * x7 * x8 * x13 + x2 * x7 * x9 * x12 + x3 * x4 * x9 * x14 + x3 * x4 * x10 * x13 + x3 * x5 * x8 * x14 + x3 * x5 * x10 * x12 + x3 * x6 * x8 * x13 + x3 * x6 * x9 * x12))

def scalarPhi (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  (x0 + x1 + x2 + x3) * (x4 + x5 + x6 + x7) * (x8 + x9 + x10 + x11) * (x12 + x13 + x14 + x15) + (x0 + x4 + x8 + x12) * (x1 + x5 + x9 + x13) * (x2 + x6 + x10 + x14) * (x3 + x7 + x11 + x15) - scalarPermanent x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15

def φ (A : Matrix4) : ℝ := scalarPhi (A 0 0) (A 0 1) (A 0 2) (A 0 3) (A 1 0) (A 1 1) (A 1 2) (A 1 3) (A 2 0) (A 2 1) (A 2 2) (A 2 3) (A 3 0) (A 3 1) (A 3 2) (A 3 3)

def frobeniusSq (A : Matrix4) : ℝ :=
  ((A 0 0)^2 + (A 0 1)^2 + (A 0 2)^2 + (A 0 3)^2 + (A 1 0)^2 + (A 1 1)^2 + (A 1 2)^2 + (A 1 3)^2 + (A 2 0)^2 + (A 2 1)^2 + (A 2 2)^2 + (A 2 3)^2 + (A 3 0)^2 + (A 3 1)^2 + (A 3 2)^2 + (A 3 3)^2)

notation:max "‖" A "‖_F^2" => frobeniusSq A
