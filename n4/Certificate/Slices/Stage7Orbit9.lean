import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit9 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit9, stage6Orbit9, stage6Cell0Orbit9, stage6Cell1Orbit9, stage6Cell2Orbit9, stage6Cell3Orbit9, stage6Cell4Orbit9, stage6Cell5Orbit9, stage6Cell6Orbit9, stage6Cell7Orbit9, stage6Cell8Orbit9, stage6Cell9Orbit9, stage6Cell10Orbit9, stage6Cell11Orbit9, stage6Cell12Orbit9, stage6Cell13Orbit9, stage6Cell14Orbit9, stage6Cell15Orbit9, stage6Cell16Orbit9, stage6Cell17Orbit9, stage6Cell18Orbit9, stage6Cell19Orbit9, stage6Cell20Orbit9, stage6Cell21Orbit9, stage6Cell22Orbit9, stage6Cell23Orbit9, stage6Cell24Orbit9, stage6Cell26Orbit9, stage6Cell27Orbit9, stage6Cell28Orbit9, stage6Cell29Orbit9, stage7Cell0Orbit9, stage7Cell1Orbit9, stage7Cell2Orbit9, stage7Cell3Orbit9, stage7Cell4Orbit9, stage7Cell5Orbit9, stage7Cell6Orbit9, stage7Cell7Orbit9, stage7Cell8Orbit9, stage7Cell9Orbit9, stage7Cell10Orbit9, stage7Cell11Orbit9, stage7Cell12Orbit9, stage7Cell13Orbit9, stage7Cell14Orbit9, stage7Cell15Orbit9, stage7Cell16Orbit9, stage7Cell17Orbit9, stage7Cell18Orbit9, stage7Cell19Orbit9, stage7Cell20Orbit9, stage7Cell21Orbit9, stage7Cell22Orbit9, stage7Cell23Orbit9, stage7Cell24Orbit9, stage7Cell26Orbit9, stage7Cell27Orbit9, stage7Cell28Orbit9, stage7Cell29Orbit9]
  ring
