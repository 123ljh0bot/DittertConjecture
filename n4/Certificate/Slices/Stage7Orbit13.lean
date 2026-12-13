import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit13_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit13 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit13 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit13, stage6Orbit13, stage6Cell0Orbit13, stage6Cell1Orbit13, stage6Cell2Orbit13, stage6Cell3Orbit13, stage6Cell4Orbit13, stage6Cell5Orbit13, stage6Cell6Orbit13, stage6Cell7Orbit13, stage6Cell8Orbit13, stage6Cell9Orbit13, stage6Cell10Orbit13, stage6Cell11Orbit13, stage6Cell12Orbit13, stage6Cell13Orbit13, stage6Cell14Orbit13, stage6Cell15Orbit13, stage6Cell16Orbit13, stage6Cell17Orbit13, stage6Cell18Orbit13, stage6Cell19Orbit13, stage6Cell20Orbit13, stage6Cell21Orbit13, stage6Cell22Orbit13, stage6Cell23Orbit13, stage6Cell24Orbit13, stage6Cell25Orbit13, stage6Cell26Orbit13, stage6Cell27Orbit13, stage6Cell28Orbit13, stage6Cell29Orbit13, stage7Cell0Orbit13, stage7Cell1Orbit13, stage7Cell2Orbit13, stage7Cell3Orbit13, stage7Cell4Orbit13, stage7Cell5Orbit13, stage7Cell6Orbit13, stage7Cell7Orbit13, stage7Cell8Orbit13, stage7Cell9Orbit13, stage7Cell10Orbit13, stage7Cell11Orbit13, stage7Cell12Orbit13, stage7Cell13Orbit13, stage7Cell14Orbit13, stage7Cell15Orbit13, stage7Cell16Orbit13, stage7Cell17Orbit13, stage7Cell18Orbit13, stage7Cell19Orbit13, stage7Cell20Orbit13, stage7Cell21Orbit13, stage7Cell22Orbit13, stage7Cell23Orbit13, stage7Cell24Orbit13, stage7Cell25Orbit13, stage7Cell26Orbit13, stage7Cell27Orbit13, stage7Cell28Orbit13, stage7Cell29Orbit13]
  ring
