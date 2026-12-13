import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit17_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit17 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit17 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit17 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit17, stage2Orbit17, stage2Cell1Orbit17, stage2Cell2Orbit17, stage2Cell3Orbit17, stage2Cell4Orbit17, stage2Cell5Orbit17, stage2Cell6Orbit17, stage2Cell7Orbit17, stage2Cell8Orbit17, stage2Cell9Orbit17, stage2Cell10Orbit17, stage2Cell11Orbit17, stage2Cell12Orbit17, stage2Cell13Orbit17, stage2Cell14Orbit17, stage2Cell15Orbit17, stage2Cell16Orbit17, stage2Cell17Orbit17, stage2Cell18Orbit17, stage2Cell19Orbit17, stage2Cell20Orbit17, stage2Cell21Orbit17, stage2Cell22Orbit17, stage3Cell2Orbit17, stage3Cell3Orbit17, stage3Cell4Orbit17, stage3Cell5Orbit17, stage3Cell6Orbit17, stage3Cell7Orbit17, stage3Cell8Orbit17, stage3Cell9Orbit17, stage3Cell10Orbit17, stage3Cell11Orbit17, stage3Cell12Orbit17, stage3Cell13Orbit17, stage3Cell14Orbit17, stage3Cell15Orbit17, stage3Cell16Orbit17, stage3Cell17Orbit17, stage3Cell18Orbit17, stage3Cell19Orbit17, stage3Cell20Orbit17, stage3Cell21Orbit17, stage3Cell22Orbit17]
  ring
