import Certificate.Slices.Stage7Orbit1
import Certificate.Slices.Stage7Orbit2
import Certificate.Slices.Stage7Orbit3
import Certificate.Slices.Stage7Orbit4
import Certificate.Slices.Stage7Orbit5
import Certificate.Slices.Stage7Orbit6
import Certificate.Slices.Stage7Orbit7
import Certificate.Slices.Stage7Orbit8
import Certificate.Slices.Stage7Orbit9
import Certificate.Slices.Stage7Orbit10
import Certificate.Slices.Stage7Orbit11
import Certificate.Slices.Stage7Orbit12
import Certificate.Slices.Stage7Orbit13
import Certificate.Slices.Stage7Orbit14
import Certificate.Slices.Stage7Orbit15
import Certificate.Slices.Stage7Orbit16
import Certificate.Slices.Stage7Orbit17
import Certificate.Slices.Stage7Orbit18
import Certificate.Slices.Stage7Orbit19
import Certificate.Slices.Stage7Orbit20
import Certificate.Slices.Stage7Orbit21
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  simp only [stage7_sliced, stage6_sliced, stage7_orbit1_identity, stage7_orbit2_identity, stage7_orbit3_identity, stage7_orbit4_identity, stage7_orbit5_identity, stage7_orbit6_identity, stage7_orbit7_identity, stage7_orbit8_identity, stage7_orbit9_identity, stage7_orbit10_identity, stage7_orbit11_identity, stage7_orbit12_identity, stage7_orbit13_identity, stage7_orbit14_identity, stage7_orbit15_identity, stage7_orbit16_identity, stage7_orbit17_identity, stage7_orbit18_identity, stage7_orbit19_identity, stage7_orbit20_identity, stage7_orbit21_identity]
  ring
