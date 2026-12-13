import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit19_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit19 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit19 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit19, stage6Orbit19, stage6Cell2Orbit19, stage6Cell3Orbit19, stage6Cell4Orbit19, stage6Cell5Orbit19, stage6Cell6Orbit19, stage6Cell7Orbit19, stage6Cell8Orbit19, stage6Cell10Orbit19, stage6Cell11Orbit19, stage6Cell12Orbit19, stage6Cell13Orbit19, stage6Cell14Orbit19, stage6Cell15Orbit19, stage6Cell16Orbit19, stage6Cell17Orbit19, stage6Cell18Orbit19, stage6Cell19Orbit19, stage6Cell20Orbit19, stage6Cell21Orbit19, stage6Cell23Orbit19, stage6Cell24Orbit19, stage6Cell25Orbit19, stage6Cell26Orbit19, stage6Cell29Orbit19, stage7Cell2Orbit19, stage7Cell3Orbit19, stage7Cell4Orbit19, stage7Cell5Orbit19, stage7Cell6Orbit19, stage7Cell7Orbit19, stage7Cell8Orbit19, stage7Cell10Orbit19, stage7Cell11Orbit19, stage7Cell12Orbit19, stage7Cell13Orbit19, stage7Cell14Orbit19, stage7Cell15Orbit19, stage7Cell16Orbit19, stage7Cell17Orbit19, stage7Cell18Orbit19, stage7Cell19Orbit19, stage7Cell20Orbit19, stage7Cell21Orbit19, stage7Cell23Orbit19, stage7Cell24Orbit19, stage7Cell25Orbit19, stage7Cell26Orbit19, stage7Cell29Orbit19]
  ring
