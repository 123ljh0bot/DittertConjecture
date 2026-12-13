import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit6 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit6, stage6Orbit6, stage6Cell0Orbit6, stage6Cell1Orbit6, stage6Cell2Orbit6, stage6Cell3Orbit6, stage6Cell4Orbit6, stage6Cell5Orbit6, stage6Cell6Orbit6, stage6Cell7Orbit6, stage6Cell8Orbit6, stage6Cell9Orbit6, stage6Cell10Orbit6, stage6Cell11Orbit6, stage6Cell12Orbit6, stage6Cell13Orbit6, stage6Cell14Orbit6, stage6Cell15Orbit6, stage6Cell16Orbit6, stage6Cell17Orbit6, stage6Cell18Orbit6, stage6Cell19Orbit6, stage6Cell20Orbit6, stage6Cell21Orbit6, stage6Cell22Orbit6, stage6Cell23Orbit6, stage6Cell24Orbit6, stage6Cell26Orbit6, stage6Cell27Orbit6, stage6Cell28Orbit6, stage6Cell29Orbit6, stage6Cell30Orbit6, stage7Cell0Orbit6, stage7Cell1Orbit6, stage7Cell2Orbit6, stage7Cell3Orbit6, stage7Cell4Orbit6, stage7Cell5Orbit6, stage7Cell6Orbit6, stage7Cell7Orbit6, stage7Cell8Orbit6, stage7Cell9Orbit6, stage7Cell10Orbit6, stage7Cell11Orbit6, stage7Cell12Orbit6, stage7Cell13Orbit6, stage7Cell14Orbit6, stage7Cell15Orbit6, stage7Cell16Orbit6, stage7Cell17Orbit6, stage7Cell18Orbit6, stage7Cell19Orbit6, stage7Cell20Orbit6, stage7Cell21Orbit6, stage7Cell22Orbit6, stage7Cell23Orbit6, stage7Cell24Orbit6, stage7Cell26Orbit6, stage7Cell27Orbit6, stage7Cell28Orbit6, stage7Cell29Orbit6, stage7Cell30Orbit6]
  ring
