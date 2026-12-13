import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit5_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit5 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit5 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit5 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit5, stage6Orbit5, stage6Cell0Orbit5, stage6Cell2Orbit5, stage6Cell9Orbit5, stage6Cell11Orbit5, stage6Cell15Orbit5, stage6Cell20Orbit5, stage6Cell26Orbit5, stage6Cell29Orbit5, stage7Cell0Orbit5, stage7Cell2Orbit5, stage7Cell9Orbit5, stage7Cell11Orbit5, stage7Cell15Orbit5, stage7Cell20Orbit5, stage7Cell26Orbit5, stage7Cell29Orbit5]
  ring
