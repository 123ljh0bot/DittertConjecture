import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit16 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit16 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit16, stage1Orbit16, stage1Cell0Orbit16, stage1Cell1Orbit16, stage1Cell3Orbit16, stage1Cell4Orbit16, stage1Cell5Orbit16, stage1Cell6Orbit16, stage1Cell8Orbit16, stage1Cell9Orbit16, stage1Cell11Orbit16, stage1Cell12Orbit16, stage1Cell14Orbit16, stage1Cell15Orbit16, stage1Cell16Orbit16, stage1Cell17Orbit16, stage1Cell18Orbit16, stage1Cell19Orbit16, stage1Cell20Orbit16, stage2Cell0Orbit16, stage2Cell1Orbit16, stage2Cell3Orbit16, stage2Cell4Orbit16, stage2Cell5Orbit16, stage2Cell6Orbit16, stage2Cell7Orbit16, stage2Cell8Orbit16, stage2Cell9Orbit16, stage2Cell10Orbit16, stage2Cell11Orbit16, stage2Cell12Orbit16, stage2Cell13Orbit16, stage2Cell14Orbit16, stage2Cell15Orbit16, stage2Cell16Orbit16, stage2Cell17Orbit16, stage2Cell18Orbit16, stage2Cell19Orbit16, stage2Cell20Orbit16, stage2Cell21Orbit16, stage2Cell22Orbit16]
  ring
