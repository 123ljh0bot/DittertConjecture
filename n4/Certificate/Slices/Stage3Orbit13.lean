import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit13_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit13 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit13 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit13 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit13, stage2Orbit13, stage2Cell0Orbit13, stage2Cell1Orbit13, stage2Cell2Orbit13, stage2Cell3Orbit13, stage2Cell4Orbit13, stage2Cell5Orbit13, stage2Cell6Orbit13, stage2Cell7Orbit13, stage2Cell8Orbit13, stage2Cell9Orbit13, stage2Cell10Orbit13, stage2Cell11Orbit13, stage2Cell12Orbit13, stage2Cell13Orbit13, stage2Cell14Orbit13, stage2Cell15Orbit13, stage2Cell16Orbit13, stage2Cell17Orbit13, stage2Cell18Orbit13, stage2Cell19Orbit13, stage2Cell20Orbit13, stage2Cell21Orbit13, stage2Cell22Orbit13, stage2Cell23Orbit13, stage3Cell0Orbit13, stage3Cell1Orbit13, stage3Cell2Orbit13, stage3Cell3Orbit13, stage3Cell4Orbit13, stage3Cell5Orbit13, stage3Cell6Orbit13, stage3Cell7Orbit13, stage3Cell8Orbit13, stage3Cell9Orbit13, stage3Cell10Orbit13, stage3Cell11Orbit13, stage3Cell12Orbit13, stage3Cell13Orbit13, stage3Cell14Orbit13, stage3Cell15Orbit13, stage3Cell16Orbit13, stage3Cell17Orbit13, stage3Cell18Orbit13, stage3Cell19Orbit13, stage3Cell20Orbit13, stage3Cell21Orbit13, stage3Cell22Orbit13, stage3Cell23Orbit13]
  ring
