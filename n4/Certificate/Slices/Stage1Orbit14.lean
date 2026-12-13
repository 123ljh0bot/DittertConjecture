import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit14 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit14, stage0Orbit14, stage0Cell0Orbit14, stage0Cell1Orbit14, stage0Cell3Orbit14, stage0Cell4Orbit14, stage0Cell5Orbit14, stage0Cell6Orbit14, stage0Cell11Orbit14, stage0Cell12Orbit14, stage0Cell14Orbit14, stage0Cell15Orbit14, stage0Cell17Orbit14, stage0Cell18Orbit14, stage0Cell19Orbit14, stage1Cell0Orbit14, stage1Cell1Orbit14, stage1Cell3Orbit14, stage1Cell4Orbit14, stage1Cell5Orbit14, stage1Cell6Orbit14, stage1Cell12Orbit14, stage1Cell15Orbit14, stage1Cell16Orbit14, stage1Cell19Orbit14, stage1Cell20Orbit14, stage1Cell21Orbit14]
  ring
