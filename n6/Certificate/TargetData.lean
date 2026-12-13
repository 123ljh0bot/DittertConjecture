import InterfaceDefinitions
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def homogeneous (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35 : ℝ) : ℝ :=
  64391 * (((x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8) + (x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17)) + ((x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26) + (x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35)))^6 - 3276 * (((x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8) + (x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17)) + ((x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26) + (x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35)))^4 * (((x0^2 + x1^2 + x2^2 + x3^2 + x4^2 + x5^2 + x6^2 + x7^2 + x8^2) + (x9^2 + x10^2 + x11^2 + x12^2 + x13^2 + x14^2 + x15^2 + x16^2 + x17^2)) + ((x18^2 + x19^2 + x20^2 + x21^2 + x22^2 + x23^2 + x24^2 + x25^2 + x26^2) + (x27^2 + x28^2 + x29^2 + x30^2 + x31^2 + x32^2 + x33^2 + x34^2 + x35^2))) - 1511654400 * (((x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8) + (x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17)) + ((x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26) + (x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35)))^0 * (scalarPhi x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 x32 x33 x34 x35)
