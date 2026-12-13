import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit17_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit17 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit17 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit17, stage0Orbit17, stage0Cell1Orbit17, stage0Cell2Orbit17, stage0Cell3Orbit17, stage0Cell4Orbit17, stage0Cell5Orbit17, stage0Cell6Orbit17, stage0Cell7Orbit17, stage0Cell8Orbit17, stage0Cell9Orbit17, stage0Cell10Orbit17, stage0Cell11Orbit17, stage0Cell12Orbit17, stage0Cell13Orbit17, stage0Cell14Orbit17, stage0Cell15Orbit17, stage0Cell16Orbit17, stage0Cell17Orbit17, stage0Cell18Orbit17, stage0Cell19Orbit17, stage1Cell1Orbit17, stage1Cell2Orbit17, stage1Cell3Orbit17, stage1Cell4Orbit17, stage1Cell5Orbit17, stage1Cell6Orbit17, stage1Cell7Orbit17, stage1Cell8Orbit17, stage1Cell9Orbit17, stage1Cell10Orbit17, stage1Cell11Orbit17, stage1Cell12Orbit17, stage1Cell13Orbit17, stage1Cell14Orbit17, stage1Cell15Orbit17, stage1Cell16Orbit17, stage1Cell17Orbit17, stage1Cell18Orbit17, stage1Cell19Orbit17, stage1Cell20Orbit17]
  ring
