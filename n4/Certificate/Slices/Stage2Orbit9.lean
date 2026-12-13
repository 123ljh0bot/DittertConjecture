import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit9 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit9 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit9, stage1Orbit9, stage1Cell0Orbit9, stage1Cell1Orbit9, stage1Cell2Orbit9, stage1Cell3Orbit9, stage1Cell4Orbit9, stage1Cell5Orbit9, stage1Cell6Orbit9, stage1Cell7Orbit9, stage1Cell8Orbit9, stage1Cell9Orbit9, stage1Cell10Orbit9, stage1Cell11Orbit9, stage1Cell12Orbit9, stage1Cell13Orbit9, stage1Cell15Orbit9, stage1Cell16Orbit9, stage1Cell17Orbit9, stage1Cell18Orbit9, stage1Cell19Orbit9, stage1Cell20Orbit9, stage1Cell21Orbit9, stage2Cell0Orbit9, stage2Cell1Orbit9, stage2Cell2Orbit9, stage2Cell3Orbit9, stage2Cell4Orbit9, stage2Cell5Orbit9, stage2Cell6Orbit9, stage2Cell7Orbit9, stage2Cell8Orbit9, stage2Cell9Orbit9, stage2Cell10Orbit9, stage2Cell11Orbit9, stage2Cell12Orbit9, stage2Cell13Orbit9, stage2Cell14Orbit9, stage2Cell15Orbit9, stage2Cell16Orbit9, stage2Cell17Orbit9, stage2Cell18Orbit9, stage2Cell19Orbit9, stage2Cell20Orbit9, stage2Cell21Orbit9, stage2Cell22Orbit9]
  ring
