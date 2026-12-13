import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit2 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit2 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit2, stage1Orbit2, stage1Cell0Orbit2, stage1Cell1Orbit2, stage1Cell2Orbit2, stage1Cell3Orbit2, stage1Cell4Orbit2, stage1Cell5Orbit2, stage1Cell6Orbit2, stage1Cell7Orbit2, stage1Cell8Orbit2, stage1Cell10Orbit2, stage1Cell13Orbit2, stage1Cell15Orbit2, stage1Cell16Orbit2, stage1Cell17Orbit2, stage1Cell19Orbit2, stage1Cell21Orbit2, stage1Cell22Orbit2, stage2Cell0Orbit2, stage2Cell1Orbit2, stage2Cell2Orbit2, stage2Cell3Orbit2, stage2Cell4Orbit2, stage2Cell5Orbit2, stage2Cell6Orbit2, stage2Cell7Orbit2, stage2Cell8Orbit2, stage2Cell9Orbit2, stage2Cell11Orbit2, stage2Cell13Orbit2, stage2Cell16Orbit2, stage2Cell17Orbit2, stage2Cell18Orbit2, stage2Cell20Orbit2, stage2Cell22Orbit2, stage2Cell23Orbit2]
  ring
