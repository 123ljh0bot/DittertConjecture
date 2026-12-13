import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit6 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit6 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit6, stage1Orbit6, stage1Cell0Orbit6, stage1Cell1Orbit6, stage1Cell2Orbit6, stage1Cell3Orbit6, stage1Cell4Orbit6, stage1Cell5Orbit6, stage1Cell6Orbit6, stage1Cell7Orbit6, stage1Cell8Orbit6, stage1Cell9Orbit6, stage1Cell12Orbit6, stage1Cell13Orbit6, stage1Cell15Orbit6, stage1Cell16Orbit6, stage1Cell17Orbit6, stage1Cell19Orbit6, stage1Cell21Orbit6, stage1Cell22Orbit6, stage2Cell0Orbit6, stage2Cell1Orbit6, stage2Cell2Orbit6, stage2Cell3Orbit6, stage2Cell4Orbit6, stage2Cell5Orbit6, stage2Cell6Orbit6, stage2Cell7Orbit6, stage2Cell8Orbit6, stage2Cell9Orbit6, stage2Cell10Orbit6, stage2Cell13Orbit6, stage2Cell14Orbit6, stage2Cell16Orbit6, stage2Cell17Orbit6, stage2Cell18Orbit6, stage2Cell20Orbit6, stage2Cell21Orbit6, stage2Cell22Orbit6, stage2Cell23Orbit6]
  ring
