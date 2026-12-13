import Certificate.Slices.Stage6Orbit1
import Certificate.Slices.Stage6Orbit2
import Certificate.Slices.Stage6Orbit3
import Certificate.Slices.Stage6Orbit4
import Certificate.Slices.Stage6Orbit5
import Certificate.Slices.Stage6Orbit6
import Certificate.Slices.Stage6Orbit7
import Certificate.Slices.Stage6Orbit8
import Certificate.Slices.Stage6Orbit9
import Certificate.Slices.Stage6Orbit10
import Certificate.Slices.Stage6Orbit11
import Certificate.Slices.Stage6Orbit12
import Certificate.Slices.Stage6Orbit13
import Certificate.Slices.Stage6Orbit14
import Certificate.Slices.Stage6Orbit15
import Certificate.Slices.Stage6Orbit16
import Certificate.Slices.Stage6Orbit17
import Certificate.Slices.Stage6Orbit18
import Certificate.Slices.Stage6Orbit19
import Certificate.Slices.Stage6Orbit20
import Certificate.Slices.Stage6Orbit21
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  simp only [stage6_sliced, stage5_sliced, stage6_orbit1_identity, stage6_orbit2_identity, stage6_orbit3_identity, stage6_orbit4_identity, stage6_orbit5_identity, stage6_orbit6_identity, stage6_orbit7_identity, stage6_orbit8_identity, stage6_orbit9_identity, stage6_orbit10_identity, stage6_orbit11_identity, stage6_orbit12_identity, stage6_orbit13_identity, stage6_orbit14_identity, stage6_orbit15_identity, stage6_orbit16_identity, stage6_orbit17_identity, stage6_orbit18_identity, stage6_orbit19_identity, stage6_orbit20_identity, stage6_orbit21_identity]
  ring
