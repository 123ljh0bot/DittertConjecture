import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit1_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit1 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit1 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit1 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit1, stage6Orbit1, stage6Cell0Orbit1, stage6Cell1Orbit1, stage6Cell2Orbit1, stage6Cell3Orbit1, stage6Cell5Orbit1, stage6Cell7Orbit1, stage6Cell10Orbit1, stage6Cell14Orbit1, stage6Cell18Orbit1, stage6Cell23Orbit1, stage6Cell30Orbit1, stage7Cell0Orbit1, stage7Cell1Orbit1, stage7Cell2Orbit1, stage7Cell3Orbit1, stage7Cell5Orbit1, stage7Cell7Orbit1, stage7Cell10Orbit1, stage7Cell14Orbit1, stage7Cell18Orbit1, stage7Cell23Orbit1, stage7Cell30Orbit1]
  ring
