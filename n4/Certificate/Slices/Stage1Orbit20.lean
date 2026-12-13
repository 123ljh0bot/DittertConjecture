import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit20 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit20, stage0Orbit20, stage0Cell1Orbit20, stage0Cell2Orbit20, stage0Cell3Orbit20, stage0Cell4Orbit20, stage0Cell5Orbit20, stage0Cell6Orbit20, stage0Cell7Orbit20, stage0Cell8Orbit20, stage0Cell9Orbit20, stage0Cell10Orbit20, stage0Cell11Orbit20, stage0Cell12Orbit20, stage0Cell13Orbit20, stage0Cell14Orbit20, stage0Cell15Orbit20, stage0Cell16Orbit20, stage0Cell17Orbit20, stage0Cell18Orbit20, stage0Cell19Orbit20, stage1Cell1Orbit20, stage1Cell2Orbit20, stage1Cell3Orbit20, stage1Cell4Orbit20, stage1Cell5Orbit20, stage1Cell6Orbit20, stage1Cell7Orbit20, stage1Cell8Orbit20, stage1Cell9Orbit20, stage1Cell10Orbit20, stage1Cell11Orbit20, stage1Cell12Orbit20, stage1Cell13Orbit20, stage1Cell14Orbit20, stage1Cell15Orbit20, stage1Cell16Orbit20, stage1Cell17Orbit20, stage1Cell18Orbit20, stage1Cell19Orbit20, stage1Cell20Orbit20]
  ring
