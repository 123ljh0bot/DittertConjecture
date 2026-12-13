import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit14 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit14, stage6Orbit14, stage6Cell0Orbit14, stage6Cell1Orbit14, stage6Cell2Orbit14, stage6Cell4Orbit14, stage6Cell6Orbit14, stage6Cell7Orbit14, stage6Cell8Orbit14, stage6Cell9Orbit14, stage6Cell17Orbit14, stage6Cell21Orbit14, stage6Cell22Orbit14, stage6Cell26Orbit14, stage6Cell27Orbit14, stage6Cell28Orbit14, stage7Cell0Orbit14, stage7Cell1Orbit14, stage7Cell2Orbit14, stage7Cell4Orbit14, stage7Cell6Orbit14, stage7Cell7Orbit14, stage7Cell8Orbit14, stage7Cell9Orbit14, stage7Cell17Orbit14, stage7Cell21Orbit14, stage7Cell22Orbit14, stage7Cell26Orbit14, stage7Cell27Orbit14, stage7Cell28Orbit14]
  ring
