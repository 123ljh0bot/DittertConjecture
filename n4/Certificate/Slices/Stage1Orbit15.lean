import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit15 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit15, stage0Orbit15, stage0Cell0Orbit15, stage0Cell1Orbit15, stage0Cell2Orbit15, stage0Cell3Orbit15, stage0Cell4Orbit15, stage0Cell5Orbit15, stage0Cell6Orbit15, stage0Cell7Orbit15, stage0Cell8Orbit15, stage0Cell9Orbit15, stage0Cell10Orbit15, stage0Cell11Orbit15, stage0Cell12Orbit15, stage0Cell13Orbit15, stage0Cell14Orbit15, stage0Cell15Orbit15, stage0Cell16Orbit15, stage0Cell17Orbit15, stage0Cell18Orbit15, stage0Cell19Orbit15, stage1Cell0Orbit15, stage1Cell1Orbit15, stage1Cell2Orbit15, stage1Cell3Orbit15, stage1Cell4Orbit15, stage1Cell5Orbit15, stage1Cell6Orbit15, stage1Cell7Orbit15, stage1Cell8Orbit15, stage1Cell9Orbit15, stage1Cell10Orbit15, stage1Cell11Orbit15, stage1Cell12Orbit15, stage1Cell13Orbit15, stage1Cell14Orbit15, stage1Cell15Orbit15, stage1Cell16Orbit15, stage1Cell17Orbit15, stage1Cell18Orbit15, stage1Cell19Orbit15, stage1Cell20Orbit15, stage1Cell21Orbit15]
  ring
