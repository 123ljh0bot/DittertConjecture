import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit2 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit2, stage6Orbit2, stage6Cell0Orbit2, stage6Cell1Orbit2, stage6Cell2Orbit2, stage6Cell3Orbit2, stage6Cell4Orbit2, stage6Cell5Orbit2, stage6Cell6Orbit2, stage6Cell7Orbit2, stage6Cell8Orbit2, stage6Cell9Orbit2, stage6Cell10Orbit2, stage6Cell11Orbit2, stage6Cell14Orbit2, stage6Cell15Orbit2, stage6Cell17Orbit2, stage6Cell18Orbit2, stage6Cell19Orbit2, stage6Cell20Orbit2, stage6Cell22Orbit2, stage6Cell23Orbit2, stage6Cell24Orbit2, stage6Cell26Orbit2, stage6Cell27Orbit2, stage6Cell28Orbit2, stage6Cell29Orbit2, stage6Cell30Orbit2, stage7Cell0Orbit2, stage7Cell1Orbit2, stage7Cell2Orbit2, stage7Cell3Orbit2, stage7Cell4Orbit2, stage7Cell5Orbit2, stage7Cell6Orbit2, stage7Cell7Orbit2, stage7Cell8Orbit2, stage7Cell9Orbit2, stage7Cell10Orbit2, stage7Cell11Orbit2, stage7Cell14Orbit2, stage7Cell15Orbit2, stage7Cell17Orbit2, stage7Cell18Orbit2, stage7Cell19Orbit2, stage7Cell20Orbit2, stage7Cell22Orbit2, stage7Cell23Orbit2, stage7Cell24Orbit2, stage7Cell26Orbit2, stage7Cell27Orbit2, stage7Cell28Orbit2, stage7Cell29Orbit2, stage7Cell30Orbit2]
  ring
