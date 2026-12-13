import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit8 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit8, stage6Orbit8, stage6Cell0Orbit8, stage6Cell1Orbit8, stage6Cell2Orbit8, stage6Cell3Orbit8, stage6Cell4Orbit8, stage6Cell5Orbit8, stage6Cell6Orbit8, stage6Cell7Orbit8, stage6Cell8Orbit8, stage6Cell10Orbit8, stage6Cell11Orbit8, stage6Cell12Orbit8, stage6Cell13Orbit8, stage6Cell14Orbit8, stage6Cell15Orbit8, stage6Cell16Orbit8, stage6Cell17Orbit8, stage6Cell18Orbit8, stage6Cell19Orbit8, stage6Cell20Orbit8, stage6Cell21Orbit8, stage6Cell23Orbit8, stage6Cell24Orbit8, stage6Cell25Orbit8, stage6Cell26Orbit8, stage6Cell30Orbit8, stage7Cell0Orbit8, stage7Cell1Orbit8, stage7Cell2Orbit8, stage7Cell3Orbit8, stage7Cell4Orbit8, stage7Cell5Orbit8, stage7Cell6Orbit8, stage7Cell7Orbit8, stage7Cell8Orbit8, stage7Cell10Orbit8, stage7Cell11Orbit8, stage7Cell12Orbit8, stage7Cell13Orbit8, stage7Cell14Orbit8, stage7Cell15Orbit8, stage7Cell16Orbit8, stage7Cell17Orbit8, stage7Cell18Orbit8, stage7Cell19Orbit8, stage7Cell20Orbit8, stage7Cell21Orbit8, stage7Cell23Orbit8, stage7Cell24Orbit8, stage7Cell25Orbit8, stage7Cell26Orbit8, stage7Cell30Orbit8]
  ring
