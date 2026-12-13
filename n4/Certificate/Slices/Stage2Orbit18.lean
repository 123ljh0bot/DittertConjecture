import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit18_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit18 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit18 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit18 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit18, stage1Orbit18, stage1Cell1Orbit18, stage1Cell2Orbit18, stage1Cell3Orbit18, stage1Cell4Orbit18, stage1Cell5Orbit18, stage1Cell6Orbit18, stage1Cell7Orbit18, stage1Cell8Orbit18, stage1Cell9Orbit18, stage1Cell10Orbit18, stage1Cell11Orbit18, stage1Cell12Orbit18, stage1Cell13Orbit18, stage1Cell14Orbit18, stage1Cell15Orbit18, stage1Cell16Orbit18, stage1Cell17Orbit18, stage1Cell18Orbit18, stage1Cell19Orbit18, stage1Cell20Orbit18, stage1Cell21Orbit18, stage2Cell2Orbit18, stage2Cell3Orbit18, stage2Cell4Orbit18, stage2Cell5Orbit18, stage2Cell6Orbit18, stage2Cell7Orbit18, stage2Cell8Orbit18, stage2Cell9Orbit18, stage2Cell10Orbit18, stage2Cell11Orbit18, stage2Cell12Orbit18, stage2Cell13Orbit18, stage2Cell14Orbit18, stage2Cell15Orbit18, stage2Cell16Orbit18, stage2Cell17Orbit18, stage2Cell18Orbit18, stage2Cell19Orbit18, stage2Cell20Orbit18, stage2Cell21Orbit18, stage2Cell22Orbit18]
  ring
