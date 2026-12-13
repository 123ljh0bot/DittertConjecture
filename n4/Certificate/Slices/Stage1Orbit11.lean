import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit11 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit11, stage0Orbit11, stage0Cell0Orbit11, stage0Cell1Orbit11, stage0Cell2Orbit11, stage0Cell3Orbit11, stage0Cell4Orbit11, stage0Cell5Orbit11, stage0Cell6Orbit11, stage0Cell7Orbit11, stage0Cell8Orbit11, stage0Cell9Orbit11, stage0Cell10Orbit11, stage0Cell11Orbit11, stage0Cell12Orbit11, stage0Cell13Orbit11, stage0Cell14Orbit11, stage0Cell15Orbit11, stage0Cell16Orbit11, stage0Cell17Orbit11, stage0Cell19Orbit11, stage1Cell0Orbit11, stage1Cell1Orbit11, stage1Cell2Orbit11, stage1Cell3Orbit11, stage1Cell4Orbit11, stage1Cell5Orbit11, stage1Cell6Orbit11, stage1Cell7Orbit11, stage1Cell8Orbit11, stage1Cell9Orbit11, stage1Cell10Orbit11, stage1Cell11Orbit11, stage1Cell12Orbit11, stage1Cell13Orbit11, stage1Cell14Orbit11, stage1Cell15Orbit11, stage1Cell16Orbit11, stage1Cell17Orbit11, stage1Cell18Orbit11, stage1Cell20Orbit11, stage1Cell21Orbit11]
  ring
