import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit13_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit13 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit13 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit13 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit13, stage1Orbit13, stage1Cell0Orbit13, stage1Cell1Orbit13, stage1Cell2Orbit13, stage1Cell3Orbit13, stage1Cell4Orbit13, stage1Cell5Orbit13, stage1Cell6Orbit13, stage1Cell7Orbit13, stage1Cell8Orbit13, stage1Cell9Orbit13, stage1Cell10Orbit13, stage1Cell11Orbit13, stage1Cell12Orbit13, stage1Cell13Orbit13, stage1Cell14Orbit13, stage1Cell15Orbit13, stage1Cell16Orbit13, stage1Cell17Orbit13, stage1Cell18Orbit13, stage1Cell19Orbit13, stage1Cell20Orbit13, stage1Cell21Orbit13, stage2Cell0Orbit13, stage2Cell1Orbit13, stage2Cell2Orbit13, stage2Cell3Orbit13, stage2Cell4Orbit13, stage2Cell5Orbit13, stage2Cell6Orbit13, stage2Cell7Orbit13, stage2Cell8Orbit13, stage2Cell9Orbit13, stage2Cell10Orbit13, stage2Cell11Orbit13, stage2Cell12Orbit13, stage2Cell13Orbit13, stage2Cell14Orbit13, stage2Cell15Orbit13, stage2Cell16Orbit13, stage2Cell17Orbit13, stage2Cell18Orbit13, stage2Cell19Orbit13, stage2Cell20Orbit13, stage2Cell21Orbit13, stage2Cell22Orbit13, stage2Cell23Orbit13]
  ring
