import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Matrix5 := Fin 5 → Fin 5 → ℝ

def K5 : Set Matrix5 :=
  { A | (∀ i j, 0 ≤ A i j) ∧
    A 0 0 + A 0 1 + A 0 2 + A 0 3 + A 0 4 +
    A 1 0 + A 1 1 + A 1 2 + A 1 3 + A 1 4 +
    A 2 0 + A 2 1 + A 2 2 + A 2 3 + A 2 4 +
    A 3 0 + A 3 1 + A 3 2 + A 3 3 + A 3 4 +
    A 4 0 + A 4 1 + A 4 2 + A 4 3 + A 4 4 = 5 }

def U5 : Matrix5 := fun _ _ => (1 / 5 : ℝ)

def scalarPermanent (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ) : ℝ :=
  ((((x0 * x6 * x12 * x18 * x24 + x0 * x6 * x12 * x19 * x23 + x0 * x6 * x13 * x17 * x24 + x0 * x6 * x13 * x19 * x22 + x0 * x6 * x14 * x17 * x23 + x0 * x6 * x14 * x18 * x22 + x0 * x7 * x11 * x18 * x24 + x0 * x7 * x11 * x19 * x23 + x0 * x7 * x13 * x16 * x24 + x0 * x7 * x13 * x19 * x21 + x0 * x7 * x14 * x16 * x23 + x0 * x7 * x14 * x18 * x21 + x0 * x8 * x11 * x17 * x24 + x0 * x8 * x11 * x19 * x22 + x0 * x8 * x12 * x16 * x24) + (x0 * x8 * x12 * x19 * x21 + x0 * x8 * x14 * x16 * x22 + x0 * x8 * x14 * x17 * x21 + x0 * x9 * x11 * x17 * x23 + x0 * x9 * x11 * x18 * x22 + x0 * x9 * x12 * x16 * x23 + x0 * x9 * x12 * x18 * x21 + x0 * x9 * x13 * x16 * x22 + x0 * x9 * x13 * x17 * x21 + x1 * x5 * x12 * x18 * x24 + x1 * x5 * x12 * x19 * x23 + x1 * x5 * x13 * x17 * x24 + x1 * x5 * x13 * x19 * x22 + x1 * x5 * x14 * x17 * x23 + x1 * x5 * x14 * x18 * x22)) + ((x1 * x7 * x10 * x18 * x24 + x1 * x7 * x10 * x19 * x23 + x1 * x7 * x13 * x15 * x24 + x1 * x7 * x13 * x19 * x20 + x1 * x7 * x14 * x15 * x23 + x1 * x7 * x14 * x18 * x20 + x1 * x8 * x10 * x17 * x24 + x1 * x8 * x10 * x19 * x22 + x1 * x8 * x12 * x15 * x24 + x1 * x8 * x12 * x19 * x20 + x1 * x8 * x14 * x15 * x22 + x1 * x8 * x14 * x17 * x20 + x1 * x9 * x10 * x17 * x23 + x1 * x9 * x10 * x18 * x22 + x1 * x9 * x12 * x15 * x23) + (x1 * x9 * x12 * x18 * x20 + x1 * x9 * x13 * x15 * x22 + x1 * x9 * x13 * x17 * x20 + x2 * x5 * x11 * x18 * x24 + x2 * x5 * x11 * x19 * x23 + x2 * x5 * x13 * x16 * x24 + x2 * x5 * x13 * x19 * x21 + x2 * x5 * x14 * x16 * x23 + x2 * x5 * x14 * x18 * x21 + x2 * x6 * x10 * x18 * x24 + x2 * x6 * x10 * x19 * x23 + x2 * x6 * x13 * x15 * x24 + x2 * x6 * x13 * x19 * x20 + x2 * x6 * x14 * x15 * x23 + x2 * x6 * x14 * x18 * x20))) + (((x2 * x8 * x10 * x16 * x24 + x2 * x8 * x10 * x19 * x21 + x2 * x8 * x11 * x15 * x24 + x2 * x8 * x11 * x19 * x20 + x2 * x8 * x14 * x15 * x21 + x2 * x8 * x14 * x16 * x20 + x2 * x9 * x10 * x16 * x23 + x2 * x9 * x10 * x18 * x21 + x2 * x9 * x11 * x15 * x23 + x2 * x9 * x11 * x18 * x20 + x2 * x9 * x13 * x15 * x21 + x2 * x9 * x13 * x16 * x20 + x3 * x5 * x11 * x17 * x24 + x3 * x5 * x11 * x19 * x22 + x3 * x5 * x12 * x16 * x24) + (x3 * x5 * x12 * x19 * x21 + x3 * x5 * x14 * x16 * x22 + x3 * x5 * x14 * x17 * x21 + x3 * x6 * x10 * x17 * x24 + x3 * x6 * x10 * x19 * x22 + x3 * x6 * x12 * x15 * x24 + x3 * x6 * x12 * x19 * x20 + x3 * x6 * x14 * x15 * x22 + x3 * x6 * x14 * x17 * x20 + x3 * x7 * x10 * x16 * x24 + x3 * x7 * x10 * x19 * x21 + x3 * x7 * x11 * x15 * x24 + x3 * x7 * x11 * x19 * x20 + x3 * x7 * x14 * x15 * x21 + x3 * x7 * x14 * x16 * x20)) + ((x3 * x9 * x10 * x16 * x22 + x3 * x9 * x10 * x17 * x21 + x3 * x9 * x11 * x15 * x22 + x3 * x9 * x11 * x17 * x20 + x3 * x9 * x12 * x15 * x21 + x3 * x9 * x12 * x16 * x20 + x4 * x5 * x11 * x17 * x23 + x4 * x5 * x11 * x18 * x22 + x4 * x5 * x12 * x16 * x23 + x4 * x5 * x12 * x18 * x21 + x4 * x5 * x13 * x16 * x22 + x4 * x5 * x13 * x17 * x21 + x4 * x6 * x10 * x17 * x23 + x4 * x6 * x10 * x18 * x22 + x4 * x6 * x12 * x15 * x23) + (x4 * x6 * x12 * x18 * x20 + x4 * x6 * x13 * x15 * x22 + x4 * x6 * x13 * x17 * x20 + x4 * x7 * x10 * x16 * x23 + x4 * x7 * x10 * x18 * x21 + x4 * x7 * x11 * x15 * x23 + x4 * x7 * x11 * x18 * x20 + x4 * x7 * x13 * x15 * x21 + x4 * x7 * x13 * x16 * x20 + x4 * x8 * x10 * x16 * x22 + x4 * x8 * x10 * x17 * x21 + x4 * x8 * x11 * x15 * x22 + x4 * x8 * x11 * x17 * x20 + x4 * x8 * x12 * x15 * x21 + x4 * x8 * x12 * x16 * x20))))

def scalarPhi (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ) : ℝ :=
  (x0 + x1 + x2 + x3 + x4) * (x5 + x6 + x7 + x8 + x9) * (x10 + x11 + x12 + x13 + x14) * (x15 + x16 + x17 + x18 + x19) * (x20 + x21 + x22 + x23 + x24) + (x0 + x5 + x10 + x15 + x20) * (x1 + x6 + x11 + x16 + x21) * (x2 + x7 + x12 + x17 + x22) * (x3 + x8 + x13 + x18 + x23) * (x4 + x9 + x14 + x19 + x24) - scalarPermanent x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24

def φ (A : Matrix5) : ℝ := scalarPhi (A 0 0) (A 0 1) (A 0 2) (A 0 3) (A 0 4) (A 1 0) (A 1 1) (A 1 2) (A 1 3) (A 1 4) (A 2 0) (A 2 1) (A 2 2) (A 2 3) (A 2 4) (A 3 0) (A 3 1) (A 3 2) (A 3 3) (A 3 4) (A 4 0) (A 4 1) (A 4 2) (A 4 3) (A 4 4)

def frobeniusSq (A : Matrix5) : ℝ :=
  (((A 0 0)^2 + (A 0 1)^2 + (A 0 2)^2 + (A 0 3)^2 + (A 0 4)^2 + (A 1 0)^2 + (A 1 1)^2 + (A 1 2)^2 + (A 1 3)^2 + (A 1 4)^2 + (A 2 0)^2 + (A 2 1)^2) + ((A 2 2)^2 + (A 2 3)^2 + (A 2 4)^2 + (A 3 0)^2 + (A 3 1)^2 + (A 3 2)^2 + (A 3 3)^2 + (A 3 4)^2 + (A 4 0)^2 + (A 4 1)^2 + (A 4 2)^2 + (A 4 3)^2 + (A 4 4)^2))

notation:max "‖" A "‖_F^2" => frobeniusSq A
