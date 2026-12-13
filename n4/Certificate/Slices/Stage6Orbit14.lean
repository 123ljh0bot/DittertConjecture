import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit14 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit14 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit14 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit14, stage5Orbit14, stage5Cell0Orbit14, stage5Cell1Orbit14, stage5Cell2Orbit14, stage5Cell4Orbit14, stage5Cell6Orbit14, stage5Cell8Orbit14, stage5Cell9Orbit14, stage5Cell16Orbit14, stage5Cell17Orbit14, stage5Cell21Orbit14, stage5Cell22Orbit14, stage5Cell26Orbit14, stage5Cell27Orbit14, stage5Cell28Orbit14, stage6Cell0Orbit14, stage6Cell1Orbit14, stage6Cell2Orbit14, stage6Cell4Orbit14, stage6Cell6Orbit14, stage6Cell7Orbit14, stage6Cell8Orbit14, stage6Cell9Orbit14, stage6Cell17Orbit14, stage6Cell21Orbit14, stage6Cell22Orbit14, stage6Cell26Orbit14, stage6Cell27Orbit14, stage6Cell28Orbit14]
  ring
