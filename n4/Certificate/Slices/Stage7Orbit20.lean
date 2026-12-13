import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit20 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit20, stage6Orbit20, stage6Cell2Orbit20, stage6Cell3Orbit20, stage6Cell4Orbit20, stage6Cell5Orbit20, stage6Cell6Orbit20, stage6Cell7Orbit20, stage6Cell8Orbit20, stage6Cell9Orbit20, stage6Cell11Orbit20, stage6Cell12Orbit20, stage6Cell13Orbit20, stage6Cell14Orbit20, stage6Cell15Orbit20, stage6Cell16Orbit20, stage6Cell17Orbit20, stage6Cell18Orbit20, stage6Cell19Orbit20, stage6Cell20Orbit20, stage6Cell21Orbit20, stage6Cell22Orbit20, stage6Cell24Orbit20, stage6Cell25Orbit20, stage6Cell26Orbit20, stage6Cell27Orbit20, stage6Cell28Orbit20, stage7Cell2Orbit20, stage7Cell3Orbit20, stage7Cell4Orbit20, stage7Cell5Orbit20, stage7Cell6Orbit20, stage7Cell7Orbit20, stage7Cell8Orbit20, stage7Cell9Orbit20, stage7Cell11Orbit20, stage7Cell12Orbit20, stage7Cell13Orbit20, stage7Cell14Orbit20, stage7Cell15Orbit20, stage7Cell16Orbit20, stage7Cell17Orbit20, stage7Cell18Orbit20, stage7Cell19Orbit20, stage7Cell20Orbit20, stage7Cell21Orbit20, stage7Cell22Orbit20, stage7Cell24Orbit20, stage7Cell25Orbit20, stage7Cell26Orbit20, stage7Cell27Orbit20, stage7Cell28Orbit20]
  ring
