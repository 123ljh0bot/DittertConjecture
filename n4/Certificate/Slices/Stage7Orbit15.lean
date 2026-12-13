import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit15 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit15, stage6Orbit15, stage6Cell0Orbit15, stage6Cell1Orbit15, stage6Cell2Orbit15, stage6Cell3Orbit15, stage6Cell4Orbit15, stage6Cell5Orbit15, stage6Cell6Orbit15, stage6Cell7Orbit15, stage6Cell8Orbit15, stage6Cell9Orbit15, stage6Cell10Orbit15, stage6Cell11Orbit15, stage6Cell12Orbit15, stage6Cell13Orbit15, stage6Cell14Orbit15, stage6Cell15Orbit15, stage6Cell16Orbit15, stage6Cell17Orbit15, stage6Cell18Orbit15, stage6Cell19Orbit15, stage6Cell20Orbit15, stage6Cell21Orbit15, stage6Cell22Orbit15, stage6Cell24Orbit15, stage6Cell25Orbit15, stage6Cell26Orbit15, stage6Cell27Orbit15, stage6Cell28Orbit15, stage7Cell0Orbit15, stage7Cell1Orbit15, stage7Cell2Orbit15, stage7Cell3Orbit15, stage7Cell4Orbit15, stage7Cell5Orbit15, stage7Cell6Orbit15, stage7Cell7Orbit15, stage7Cell8Orbit15, stage7Cell9Orbit15, stage7Cell10Orbit15, stage7Cell11Orbit15, stage7Cell12Orbit15, stage7Cell13Orbit15, stage7Cell14Orbit15, stage7Cell15Orbit15, stage7Cell16Orbit15, stage7Cell17Orbit15, stage7Cell18Orbit15, stage7Cell19Orbit15, stage7Cell20Orbit15, stage7Cell21Orbit15, stage7Cell22Orbit15, stage7Cell24Orbit15, stage7Cell25Orbit15, stage7Cell26Orbit15, stage7Cell27Orbit15, stage7Cell28Orbit15]
  ring
