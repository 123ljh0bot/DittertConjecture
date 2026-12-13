import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit20 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit20 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit20, stage1Orbit20, stage1Cell1Orbit20, stage1Cell2Orbit20, stage1Cell3Orbit20, stage1Cell4Orbit20, stage1Cell5Orbit20, stage1Cell6Orbit20, stage1Cell7Orbit20, stage1Cell8Orbit20, stage1Cell9Orbit20, stage1Cell10Orbit20, stage1Cell11Orbit20, stage1Cell12Orbit20, stage1Cell13Orbit20, stage1Cell14Orbit20, stage1Cell15Orbit20, stage1Cell16Orbit20, stage1Cell17Orbit20, stage1Cell18Orbit20, stage1Cell19Orbit20, stage1Cell20Orbit20, stage2Cell2Orbit20, stage2Cell3Orbit20, stage2Cell4Orbit20, stage2Cell5Orbit20, stage2Cell6Orbit20, stage2Cell7Orbit20, stage2Cell8Orbit20, stage2Cell9Orbit20, stage2Cell10Orbit20, stage2Cell11Orbit20, stage2Cell12Orbit20, stage2Cell13Orbit20, stage2Cell14Orbit20, stage2Cell15Orbit20, stage2Cell16Orbit20, stage2Cell17Orbit20, stage2Cell18Orbit20, stage2Cell19Orbit20, stage2Cell20Orbit20, stage2Cell21Orbit20, stage2Cell22Orbit20]
  ring
