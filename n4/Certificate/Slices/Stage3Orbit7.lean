import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit7 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit7 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit7, stage2Orbit7, stage2Cell0Orbit7, stage2Cell1Orbit7, stage2Cell2Orbit7, stage2Cell3Orbit7, stage2Cell4Orbit7, stage2Cell5Orbit7, stage2Cell6Orbit7, stage2Cell7Orbit7, stage2Cell8Orbit7, stage2Cell9Orbit7, stage2Cell10Orbit7, stage2Cell11Orbit7, stage2Cell12Orbit7, stage2Cell13Orbit7, stage2Cell14Orbit7, stage2Cell15Orbit7, stage2Cell16Orbit7, stage2Cell17Orbit7, stage2Cell18Orbit7, stage2Cell20Orbit7, stage2Cell21Orbit7, stage2Cell22Orbit7, stage2Cell23Orbit7, stage3Cell0Orbit7, stage3Cell1Orbit7, stage3Cell2Orbit7, stage3Cell3Orbit7, stage3Cell4Orbit7, stage3Cell5Orbit7, stage3Cell6Orbit7, stage3Cell7Orbit7, stage3Cell8Orbit7, stage3Cell9Orbit7, stage3Cell10Orbit7, stage3Cell11Orbit7, stage3Cell12Orbit7, stage3Cell13Orbit7, stage3Cell14Orbit7, stage3Cell15Orbit7, stage3Cell16Orbit7, stage3Cell17Orbit7, stage3Cell18Orbit7, stage3Cell19Orbit7, stage3Cell20Orbit7, stage3Cell21Orbit7, stage3Cell22Orbit7, stage3Cell23Orbit7, stage3Cell24Orbit7]
  ring
