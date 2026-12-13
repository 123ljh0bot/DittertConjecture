import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit15 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit15 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit15, stage1Orbit15, stage1Cell0Orbit15, stage1Cell1Orbit15, stage1Cell2Orbit15, stage1Cell3Orbit15, stage1Cell4Orbit15, stage1Cell5Orbit15, stage1Cell6Orbit15, stage1Cell7Orbit15, stage1Cell8Orbit15, stage1Cell9Orbit15, stage1Cell10Orbit15, stage1Cell11Orbit15, stage1Cell12Orbit15, stage1Cell13Orbit15, stage1Cell14Orbit15, stage1Cell15Orbit15, stage1Cell16Orbit15, stage1Cell17Orbit15, stage1Cell18Orbit15, stage1Cell19Orbit15, stage1Cell20Orbit15, stage1Cell21Orbit15, stage2Cell0Orbit15, stage2Cell1Orbit15, stage2Cell2Orbit15, stage2Cell3Orbit15, stage2Cell4Orbit15, stage2Cell5Orbit15, stage2Cell6Orbit15, stage2Cell7Orbit15, stage2Cell8Orbit15, stage2Cell9Orbit15, stage2Cell10Orbit15, stage2Cell11Orbit15, stage2Cell12Orbit15, stage2Cell13Orbit15, stage2Cell14Orbit15, stage2Cell15Orbit15, stage2Cell16Orbit15, stage2Cell17Orbit15, stage2Cell18Orbit15, stage2Cell19Orbit15, stage2Cell20Orbit15, stage2Cell21Orbit15, stage2Cell22Orbit15]
  ring
