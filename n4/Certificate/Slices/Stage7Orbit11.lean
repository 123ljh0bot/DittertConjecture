import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit11 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit11, stage6Orbit11, stage6Cell0Orbit11, stage6Cell1Orbit11, stage6Cell2Orbit11, stage6Cell3Orbit11, stage6Cell4Orbit11, stage6Cell5Orbit11, stage6Cell6Orbit11, stage6Cell7Orbit11, stage6Cell8Orbit11, stage6Cell9Orbit11, stage6Cell10Orbit11, stage6Cell11Orbit11, stage6Cell12Orbit11, stage6Cell13Orbit11, stage6Cell14Orbit11, stage6Cell15Orbit11, stage6Cell16Orbit11, stage6Cell18Orbit11, stage6Cell19Orbit11, stage6Cell20Orbit11, stage6Cell21Orbit11, stage6Cell22Orbit11, stage6Cell23Orbit11, stage6Cell24Orbit11, stage6Cell25Orbit11, stage6Cell26Orbit11, stage6Cell28Orbit11, stage6Cell29Orbit11, stage7Cell0Orbit11, stage7Cell1Orbit11, stage7Cell2Orbit11, stage7Cell3Orbit11, stage7Cell4Orbit11, stage7Cell5Orbit11, stage7Cell6Orbit11, stage7Cell7Orbit11, stage7Cell8Orbit11, stage7Cell9Orbit11, stage7Cell10Orbit11, stage7Cell11Orbit11, stage7Cell12Orbit11, stage7Cell13Orbit11, stage7Cell14Orbit11, stage7Cell15Orbit11, stage7Cell16Orbit11, stage7Cell18Orbit11, stage7Cell19Orbit11, stage7Cell20Orbit11, stage7Cell21Orbit11, stage7Cell22Orbit11, stage7Cell23Orbit11, stage7Cell24Orbit11, stage7Cell25Orbit11, stage7Cell26Orbit11, stage7Cell28Orbit11, stage7Cell29Orbit11]
  ring
