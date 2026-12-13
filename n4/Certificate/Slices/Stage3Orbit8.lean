import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit8 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit8 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit8, stage2Orbit8, stage2Cell0Orbit8, stage2Cell1Orbit8, stage2Cell2Orbit8, stage2Cell3Orbit8, stage2Cell4Orbit8, stage2Cell5Orbit8, stage2Cell7Orbit8, stage2Cell8Orbit8, stage2Cell10Orbit8, stage2Cell11Orbit8, stage2Cell12Orbit8, stage2Cell13Orbit8, stage2Cell14Orbit8, stage2Cell15Orbit8, stage2Cell16Orbit8, stage2Cell17Orbit8, stage2Cell18Orbit8, stage2Cell19Orbit8, stage2Cell23Orbit8, stage3Cell0Orbit8, stage3Cell1Orbit8, stage3Cell2Orbit8, stage3Cell3Orbit8, stage3Cell4Orbit8, stage3Cell5Orbit8, stage3Cell6Orbit8, stage3Cell8Orbit8, stage3Cell9Orbit8, stage3Cell10Orbit8, stage3Cell11Orbit8, stage3Cell12Orbit8, stage3Cell13Orbit8, stage3Cell14Orbit8, stage3Cell15Orbit8, stage3Cell16Orbit8, stage3Cell18Orbit8, stage3Cell19Orbit8, stage3Cell20Orbit8, stage3Cell24Orbit8]
  ring
