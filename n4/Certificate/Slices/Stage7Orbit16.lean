import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit16 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit16, stage6Orbit16, stage6Cell0Orbit16, stage6Cell1Orbit16, stage6Cell2Orbit16, stage6Cell4Orbit16, stage6Cell5Orbit16, stage6Cell6Orbit16, stage6Cell7Orbit16, stage6Cell8Orbit16, stage6Cell9Orbit16, stage6Cell11Orbit16, stage6Cell12Orbit16, stage6Cell13Orbit16, stage6Cell15Orbit16, stage6Cell16Orbit16, stage6Cell17Orbit16, stage6Cell19Orbit16, stage6Cell20Orbit16, stage6Cell21Orbit16, stage6Cell22Orbit16, stage6Cell24Orbit16, stage6Cell25Orbit16, stage6Cell26Orbit16, stage6Cell27Orbit16, stage6Cell28Orbit16, stage7Cell0Orbit16, stage7Cell1Orbit16, stage7Cell2Orbit16, stage7Cell4Orbit16, stage7Cell5Orbit16, stage7Cell6Orbit16, stage7Cell7Orbit16, stage7Cell8Orbit16, stage7Cell9Orbit16, stage7Cell11Orbit16, stage7Cell12Orbit16, stage7Cell13Orbit16, stage7Cell15Orbit16, stage7Cell16Orbit16, stage7Cell17Orbit16, stage7Cell19Orbit16, stage7Cell20Orbit16, stage7Cell21Orbit16, stage7Cell22Orbit16, stage7Cell24Orbit16, stage7Cell25Orbit16, stage7Cell26Orbit16, stage7Cell27Orbit16, stage7Cell28Orbit16]
  ring
