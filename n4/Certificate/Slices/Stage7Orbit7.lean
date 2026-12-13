import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit7 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit7, stage6Orbit7, stage6Cell0Orbit7, stage6Cell1Orbit7, stage6Cell2Orbit7, stage6Cell3Orbit7, stage6Cell4Orbit7, stage6Cell5Orbit7, stage6Cell6Orbit7, stage6Cell7Orbit7, stage6Cell8Orbit7, stage6Cell9Orbit7, stage6Cell10Orbit7, stage6Cell11Orbit7, stage6Cell12Orbit7, stage6Cell13Orbit7, stage6Cell14Orbit7, stage6Cell15Orbit7, stage6Cell16Orbit7, stage6Cell17Orbit7, stage6Cell18Orbit7, stage6Cell19Orbit7, stage6Cell20Orbit7, stage6Cell21Orbit7, stage6Cell22Orbit7, stage6Cell23Orbit7, stage6Cell24Orbit7, stage6Cell26Orbit7, stage6Cell27Orbit7, stage6Cell28Orbit7, stage6Cell29Orbit7, stage6Cell30Orbit7, stage7Cell0Orbit7, stage7Cell1Orbit7, stage7Cell2Orbit7, stage7Cell3Orbit7, stage7Cell4Orbit7, stage7Cell5Orbit7, stage7Cell6Orbit7, stage7Cell7Orbit7, stage7Cell8Orbit7, stage7Cell9Orbit7, stage7Cell10Orbit7, stage7Cell11Orbit7, stage7Cell12Orbit7, stage7Cell13Orbit7, stage7Cell14Orbit7, stage7Cell15Orbit7, stage7Cell16Orbit7, stage7Cell17Orbit7, stage7Cell18Orbit7, stage7Cell19Orbit7, stage7Cell20Orbit7, stage7Cell21Orbit7, stage7Cell22Orbit7, stage7Cell23Orbit7, stage7Cell24Orbit7, stage7Cell26Orbit7, stage7Cell27Orbit7, stage7Cell28Orbit7, stage7Cell29Orbit7, stage7Cell30Orbit7]
  ring
