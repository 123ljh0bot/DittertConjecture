import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit13_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit13 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit13 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit13, stage0Orbit13, stage0Cell0Orbit13, stage0Cell1Orbit13, stage0Cell2Orbit13, stage0Cell3Orbit13, stage0Cell4Orbit13, stage0Cell5Orbit13, stage0Cell6Orbit13, stage0Cell7Orbit13, stage0Cell8Orbit13, stage0Cell9Orbit13, stage0Cell10Orbit13, stage0Cell11Orbit13, stage0Cell12Orbit13, stage0Cell13Orbit13, stage0Cell14Orbit13, stage0Cell15Orbit13, stage0Cell16Orbit13, stage0Cell17Orbit13, stage0Cell18Orbit13, stage0Cell19Orbit13, stage0Cell20Orbit13, stage1Cell0Orbit13, stage1Cell1Orbit13, stage1Cell2Orbit13, stage1Cell3Orbit13, stage1Cell4Orbit13, stage1Cell5Orbit13, stage1Cell6Orbit13, stage1Cell7Orbit13, stage1Cell8Orbit13, stage1Cell9Orbit13, stage1Cell10Orbit13, stage1Cell11Orbit13, stage1Cell12Orbit13, stage1Cell13Orbit13, stage1Cell14Orbit13, stage1Cell15Orbit13, stage1Cell16Orbit13, stage1Cell17Orbit13, stage1Cell18Orbit13, stage1Cell19Orbit13, stage1Cell20Orbit13, stage1Cell21Orbit13]
  ring
