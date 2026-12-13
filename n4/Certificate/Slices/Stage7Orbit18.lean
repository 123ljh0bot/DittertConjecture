import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit18_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit18 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit18 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit18, stage6Orbit18, stage6Cell2Orbit18, stage6Cell3Orbit18, stage6Cell4Orbit18, stage6Cell5Orbit18, stage6Cell6Orbit18, stage6Cell7Orbit18, stage6Cell8Orbit18, stage6Cell9Orbit18, stage6Cell10Orbit18, stage6Cell11Orbit18, stage6Cell12Orbit18, stage6Cell13Orbit18, stage6Cell14Orbit18, stage6Cell15Orbit18, stage6Cell16Orbit18, stage6Cell17Orbit18, stage6Cell18Orbit18, stage6Cell19Orbit18, stage6Cell20Orbit18, stage6Cell21Orbit18, stage6Cell22Orbit18, stage6Cell24Orbit18, stage6Cell25Orbit18, stage6Cell26Orbit18, stage6Cell27Orbit18, stage6Cell28Orbit18, stage7Cell2Orbit18, stage7Cell3Orbit18, stage7Cell4Orbit18, stage7Cell5Orbit18, stage7Cell6Orbit18, stage7Cell7Orbit18, stage7Cell8Orbit18, stage7Cell9Orbit18, stage7Cell10Orbit18, stage7Cell11Orbit18, stage7Cell12Orbit18, stage7Cell13Orbit18, stage7Cell14Orbit18, stage7Cell15Orbit18, stage7Cell16Orbit18, stage7Cell17Orbit18, stage7Cell18Orbit18, stage7Cell19Orbit18, stage7Cell20Orbit18, stage7Cell21Orbit18, stage7Cell22Orbit18, stage7Cell24Orbit18, stage7Cell25Orbit18, stage7Cell26Orbit18, stage7Cell27Orbit18, stage7Cell28Orbit18]
  ring
