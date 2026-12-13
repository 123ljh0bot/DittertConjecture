import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit17_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit17 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit17 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit17, stage6Orbit17, stage6Cell2Orbit17, stage6Cell3Orbit17, stage6Cell4Orbit17, stage6Cell5Orbit17, stage6Cell6Orbit17, stage6Cell7Orbit17, stage6Cell8Orbit17, stage6Cell9Orbit17, stage6Cell10Orbit17, stage6Cell11Orbit17, stage6Cell12Orbit17, stage6Cell13Orbit17, stage6Cell14Orbit17, stage6Cell15Orbit17, stage6Cell16Orbit17, stage6Cell17Orbit17, stage6Cell18Orbit17, stage6Cell19Orbit17, stage6Cell20Orbit17, stage6Cell21Orbit17, stage6Cell22Orbit17, stage6Cell24Orbit17, stage6Cell25Orbit17, stage6Cell26Orbit17, stage6Cell27Orbit17, stage6Cell28Orbit17, stage7Cell2Orbit17, stage7Cell3Orbit17, stage7Cell4Orbit17, stage7Cell5Orbit17, stage7Cell6Orbit17, stage7Cell7Orbit17, stage7Cell8Orbit17, stage7Cell9Orbit17, stage7Cell10Orbit17, stage7Cell11Orbit17, stage7Cell12Orbit17, stage7Cell13Orbit17, stage7Cell14Orbit17, stage7Cell15Orbit17, stage7Cell16Orbit17, stage7Cell17Orbit17, stage7Cell18Orbit17, stage7Cell19Orbit17, stage7Cell20Orbit17, stage7Cell21Orbit17, stage7Cell22Orbit17, stage7Cell24Orbit17, stage7Cell25Orbit17, stage7Cell26Orbit17, stage7Cell27Orbit17, stage7Cell28Orbit17]
  ring
