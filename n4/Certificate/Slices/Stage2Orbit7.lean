import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit7 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit7 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit7, stage1Orbit7, stage1Cell0Orbit7, stage1Cell1Orbit7, stage1Cell2Orbit7, stage1Cell3Orbit7, stage1Cell4Orbit7, stage1Cell5Orbit7, stage1Cell6Orbit7, stage1Cell7Orbit7, stage1Cell8Orbit7, stage1Cell9Orbit7, stage1Cell10Orbit7, stage1Cell11Orbit7, stage1Cell12Orbit7, stage1Cell13Orbit7, stage1Cell14Orbit7, stage1Cell15Orbit7, stage1Cell16Orbit7, stage1Cell17Orbit7, stage1Cell18Orbit7, stage1Cell19Orbit7, stage1Cell20Orbit7, stage1Cell21Orbit7, stage1Cell22Orbit7, stage2Cell0Orbit7, stage2Cell1Orbit7, stage2Cell2Orbit7, stage2Cell3Orbit7, stage2Cell4Orbit7, stage2Cell5Orbit7, stage2Cell6Orbit7, stage2Cell7Orbit7, stage2Cell8Orbit7, stage2Cell9Orbit7, stage2Cell10Orbit7, stage2Cell11Orbit7, stage2Cell12Orbit7, stage2Cell13Orbit7, stage2Cell14Orbit7, stage2Cell15Orbit7, stage2Cell16Orbit7, stage2Cell17Orbit7, stage2Cell18Orbit7, stage2Cell20Orbit7, stage2Cell21Orbit7, stage2Cell22Orbit7, stage2Cell23Orbit7]
  ring
