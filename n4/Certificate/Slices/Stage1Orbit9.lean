import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit9 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit9, stage0Orbit9, stage0Cell0Orbit9, stage0Cell1Orbit9, stage0Cell2Orbit9, stage0Cell3Orbit9, stage0Cell4Orbit9, stage0Cell5Orbit9, stage0Cell6Orbit9, stage0Cell7Orbit9, stage0Cell8Orbit9, stage0Cell9Orbit9, stage0Cell10Orbit9, stage0Cell11Orbit9, stage0Cell12Orbit9, stage0Cell13Orbit9, stage0Cell14Orbit9, stage0Cell15Orbit9, stage0Cell16Orbit9, stage0Cell17Orbit9, stage0Cell18Orbit9, stage0Cell19Orbit9, stage1Cell0Orbit9, stage1Cell1Orbit9, stage1Cell2Orbit9, stage1Cell3Orbit9, stage1Cell4Orbit9, stage1Cell5Orbit9, stage1Cell6Orbit9, stage1Cell7Orbit9, stage1Cell8Orbit9, stage1Cell9Orbit9, stage1Cell10Orbit9, stage1Cell11Orbit9, stage1Cell12Orbit9, stage1Cell13Orbit9, stage1Cell15Orbit9, stage1Cell16Orbit9, stage1Cell17Orbit9, stage1Cell18Orbit9, stage1Cell19Orbit9, stage1Cell20Orbit9, stage1Cell21Orbit9]
  ring
