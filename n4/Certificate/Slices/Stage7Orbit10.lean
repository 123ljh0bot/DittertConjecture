import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit10_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit10 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit10 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit10 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit10, stage6Orbit10, stage6Cell0Orbit10, stage6Cell1Orbit10, stage6Cell2Orbit10, stage6Cell3Orbit10, stage6Cell4Orbit10, stage6Cell5Orbit10, stage6Cell6Orbit10, stage6Cell7Orbit10, stage6Cell8Orbit10, stage6Cell9Orbit10, stage6Cell10Orbit10, stage6Cell11Orbit10, stage6Cell12Orbit10, stage6Cell13Orbit10, stage6Cell14Orbit10, stage6Cell15Orbit10, stage6Cell16Orbit10, stage6Cell17Orbit10, stage6Cell18Orbit10, stage6Cell19Orbit10, stage6Cell20Orbit10, stage6Cell21Orbit10, stage6Cell22Orbit10, stage6Cell23Orbit10, stage6Cell24Orbit10, stage6Cell25Orbit10, stage6Cell26Orbit10, stage6Cell27Orbit10, stage6Cell28Orbit10, stage6Cell29Orbit10, stage6Cell30Orbit10, stage7Cell0Orbit10, stage7Cell1Orbit10, stage7Cell2Orbit10, stage7Cell3Orbit10, stage7Cell4Orbit10, stage7Cell5Orbit10, stage7Cell6Orbit10, stage7Cell7Orbit10, stage7Cell8Orbit10, stage7Cell9Orbit10, stage7Cell10Orbit10, stage7Cell11Orbit10, stage7Cell12Orbit10, stage7Cell13Orbit10, stage7Cell14Orbit10, stage7Cell15Orbit10, stage7Cell16Orbit10, stage7Cell17Orbit10, stage7Cell18Orbit10, stage7Cell19Orbit10, stage7Cell20Orbit10, stage7Cell21Orbit10, stage7Cell22Orbit10, stage7Cell23Orbit10, stage7Cell24Orbit10, stage7Cell25Orbit10, stage7Cell26Orbit10, stage7Cell27Orbit10, stage7Cell28Orbit10, stage7Cell29Orbit10, stage7Cell30Orbit10]
  ring
