import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit11 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit11 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit11, stage1Orbit11, stage1Cell0Orbit11, stage1Cell1Orbit11, stage1Cell2Orbit11, stage1Cell3Orbit11, stage1Cell4Orbit11, stage1Cell5Orbit11, stage1Cell6Orbit11, stage1Cell7Orbit11, stage1Cell8Orbit11, stage1Cell9Orbit11, stage1Cell10Orbit11, stage1Cell11Orbit11, stage1Cell12Orbit11, stage1Cell13Orbit11, stage1Cell14Orbit11, stage1Cell15Orbit11, stage1Cell16Orbit11, stage1Cell17Orbit11, stage1Cell18Orbit11, stage1Cell20Orbit11, stage1Cell21Orbit11, stage2Cell0Orbit11, stage2Cell1Orbit11, stage2Cell2Orbit11, stage2Cell3Orbit11, stage2Cell4Orbit11, stage2Cell5Orbit11, stage2Cell6Orbit11, stage2Cell7Orbit11, stage2Cell8Orbit11, stage2Cell9Orbit11, stage2Cell10Orbit11, stage2Cell11Orbit11, stage2Cell12Orbit11, stage2Cell13Orbit11, stage2Cell14Orbit11, stage2Cell15Orbit11, stage2Cell17Orbit11, stage2Cell18Orbit11, stage2Cell19Orbit11, stage2Cell20Orbit11, stage2Cell21Orbit11, stage2Cell22Orbit11]
  ring
