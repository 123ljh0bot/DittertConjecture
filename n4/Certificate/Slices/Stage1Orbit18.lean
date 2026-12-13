import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit18_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit18 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit18 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit18, stage0Orbit18, stage0Cell1Orbit18, stage0Cell2Orbit18, stage0Cell3Orbit18, stage0Cell4Orbit18, stage0Cell5Orbit18, stage0Cell6Orbit18, stage0Cell7Orbit18, stage0Cell8Orbit18, stage0Cell9Orbit18, stage0Cell10Orbit18, stage0Cell11Orbit18, stage0Cell12Orbit18, stage0Cell13Orbit18, stage0Cell14Orbit18, stage0Cell15Orbit18, stage0Cell16Orbit18, stage0Cell17Orbit18, stage0Cell18Orbit18, stage0Cell19Orbit18, stage1Cell1Orbit18, stage1Cell2Orbit18, stage1Cell3Orbit18, stage1Cell4Orbit18, stage1Cell5Orbit18, stage1Cell6Orbit18, stage1Cell7Orbit18, stage1Cell8Orbit18, stage1Cell9Orbit18, stage1Cell10Orbit18, stage1Cell11Orbit18, stage1Cell12Orbit18, stage1Cell13Orbit18, stage1Cell14Orbit18, stage1Cell15Orbit18, stage1Cell16Orbit18, stage1Cell17Orbit18, stage1Cell18Orbit18, stage1Cell19Orbit18, stage1Cell20Orbit18, stage1Cell21Orbit18]
  ring
