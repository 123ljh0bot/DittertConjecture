import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit11 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit11 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit11, stage2Orbit11, stage2Cell0Orbit11, stage2Cell1Orbit11, stage2Cell2Orbit11, stage2Cell3Orbit11, stage2Cell4Orbit11, stage2Cell5Orbit11, stage2Cell6Orbit11, stage2Cell7Orbit11, stage2Cell8Orbit11, stage2Cell9Orbit11, stage2Cell10Orbit11, stage2Cell11Orbit11, stage2Cell12Orbit11, stage2Cell13Orbit11, stage2Cell14Orbit11, stage2Cell15Orbit11, stage2Cell17Orbit11, stage2Cell18Orbit11, stage2Cell19Orbit11, stage2Cell20Orbit11, stage2Cell21Orbit11, stage2Cell22Orbit11, stage3Cell0Orbit11, stage3Cell1Orbit11, stage3Cell2Orbit11, stage3Cell3Orbit11, stage3Cell4Orbit11, stage3Cell5Orbit11, stage3Cell6Orbit11, stage3Cell7Orbit11, stage3Cell8Orbit11, stage3Cell9Orbit11, stage3Cell10Orbit11, stage3Cell11Orbit11, stage3Cell12Orbit11, stage3Cell13Orbit11, stage3Cell14Orbit11, stage3Cell15Orbit11, stage3Cell16Orbit11, stage3Cell17Orbit11, stage3Cell18Orbit11, stage3Cell19Orbit11, stage3Cell20Orbit11, stage3Cell22Orbit11, stage3Cell23Orbit11]
  ring
