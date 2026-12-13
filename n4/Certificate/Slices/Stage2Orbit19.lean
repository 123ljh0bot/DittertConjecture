import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit19_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit19 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit19 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit19 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit19, stage1Orbit19, stage1Cell2Orbit19, stage1Cell3Orbit19, stage1Cell4Orbit19, stage1Cell5Orbit19, stage1Cell7Orbit19, stage1Cell8Orbit19, stage1Cell9Orbit19, stage1Cell10Orbit19, stage1Cell11Orbit19, stage1Cell12Orbit19, stage1Cell13Orbit19, stage1Cell14Orbit19, stage1Cell15Orbit19, stage1Cell16Orbit19, stage1Cell17Orbit19, stage1Cell18Orbit19, stage1Cell21Orbit19, stage2Cell2Orbit19, stage2Cell3Orbit19, stage2Cell4Orbit19, stage2Cell5Orbit19, stage2Cell7Orbit19, stage2Cell8Orbit19, stage2Cell9Orbit19, stage2Cell10Orbit19, stage2Cell11Orbit19, stage2Cell12Orbit19, stage2Cell13Orbit19, stage2Cell14Orbit19, stage2Cell15Orbit19, stage2Cell16Orbit19, stage2Cell17Orbit19, stage2Cell18Orbit19, stage2Cell19Orbit19, stage2Cell22Orbit19, stage2Cell23Orbit19]
  ring
