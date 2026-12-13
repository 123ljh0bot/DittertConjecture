import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit6 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit6 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit6, stage2Orbit6, stage2Cell0Orbit6, stage2Cell1Orbit6, stage2Cell2Orbit6, stage2Cell3Orbit6, stage2Cell4Orbit6, stage2Cell5Orbit6, stage2Cell6Orbit6, stage2Cell7Orbit6, stage2Cell8Orbit6, stage2Cell9Orbit6, stage2Cell10Orbit6, stage2Cell13Orbit6, stage2Cell14Orbit6, stage2Cell16Orbit6, stage2Cell17Orbit6, stage2Cell18Orbit6, stage2Cell20Orbit6, stage2Cell21Orbit6, stage2Cell22Orbit6, stage2Cell23Orbit6, stage3Cell0Orbit6, stage3Cell1Orbit6, stage3Cell2Orbit6, stage3Cell3Orbit6, stage3Cell4Orbit6, stage3Cell5Orbit6, stage3Cell6Orbit6, stage3Cell7Orbit6, stage3Cell8Orbit6, stage3Cell9Orbit6, stage3Cell10Orbit6, stage3Cell14Orbit6, stage3Cell15Orbit6, stage3Cell16Orbit6, stage3Cell17Orbit6, stage3Cell18Orbit6, stage3Cell19Orbit6, stage3Cell20Orbit6, stage3Cell21Orbit6, stage3Cell23Orbit6, stage3Cell24Orbit6]
  ring
