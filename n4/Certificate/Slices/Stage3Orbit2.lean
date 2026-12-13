import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit2 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit2 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit2, stage2Orbit2, stage2Cell0Orbit2, stage2Cell1Orbit2, stage2Cell2Orbit2, stage2Cell3Orbit2, stage2Cell4Orbit2, stage2Cell5Orbit2, stage2Cell6Orbit2, stage2Cell7Orbit2, stage2Cell8Orbit2, stage2Cell9Orbit2, stage2Cell11Orbit2, stage2Cell13Orbit2, stage2Cell16Orbit2, stage2Cell17Orbit2, stage2Cell18Orbit2, stage2Cell20Orbit2, stage2Cell22Orbit2, stage2Cell23Orbit2, stage3Cell0Orbit2, stage3Cell1Orbit2, stage3Cell2Orbit2, stage3Cell3Orbit2, stage3Cell5Orbit2, stage3Cell6Orbit2, stage3Cell7Orbit2, stage3Cell8Orbit2, stage3Cell9Orbit2, stage3Cell11Orbit2, stage3Cell14Orbit2, stage3Cell17Orbit2, stage3Cell18Orbit2, stage3Cell19Orbit2, stage3Cell20Orbit2, stage3Cell23Orbit2, stage3Cell24Orbit2]
  ring
