import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit6 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit6, stage0Orbit6, stage0Cell0Orbit6, stage0Cell1Orbit6, stage0Cell2Orbit6, stage0Cell3Orbit6, stage0Cell4Orbit6, stage0Cell5Orbit6, stage0Cell6Orbit6, stage0Cell7Orbit6, stage0Cell8Orbit6, stage0Cell12Orbit6, stage0Cell14Orbit6, stage0Cell15Orbit6, stage0Cell16Orbit6, stage0Cell17Orbit6, stage0Cell18Orbit6, stage0Cell20Orbit6, stage0Cell21Orbit6, stage1Cell0Orbit6, stage1Cell1Orbit6, stage1Cell2Orbit6, stage1Cell3Orbit6, stage1Cell4Orbit6, stage1Cell5Orbit6, stage1Cell6Orbit6, stage1Cell7Orbit6, stage1Cell8Orbit6, stage1Cell9Orbit6, stage1Cell12Orbit6, stage1Cell13Orbit6, stage1Cell15Orbit6, stage1Cell16Orbit6, stage1Cell17Orbit6, stage1Cell19Orbit6, stage1Cell21Orbit6, stage1Cell22Orbit6]
  ring
