import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit15 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit15 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit15, stage2Orbit15, stage2Cell0Orbit15, stage2Cell1Orbit15, stage2Cell2Orbit15, stage2Cell3Orbit15, stage2Cell4Orbit15, stage2Cell5Orbit15, stage2Cell6Orbit15, stage2Cell7Orbit15, stage2Cell8Orbit15, stage2Cell9Orbit15, stage2Cell10Orbit15, stage2Cell11Orbit15, stage2Cell12Orbit15, stage2Cell13Orbit15, stage2Cell14Orbit15, stage2Cell15Orbit15, stage2Cell16Orbit15, stage2Cell17Orbit15, stage2Cell18Orbit15, stage2Cell19Orbit15, stage2Cell20Orbit15, stage2Cell21Orbit15, stage2Cell22Orbit15, stage3Cell0Orbit15, stage3Cell1Orbit15, stage3Cell2Orbit15, stage3Cell3Orbit15, stage3Cell4Orbit15, stage3Cell5Orbit15, stage3Cell6Orbit15, stage3Cell7Orbit15, stage3Cell8Orbit15, stage3Cell9Orbit15, stage3Cell10Orbit15, stage3Cell11Orbit15, stage3Cell12Orbit15, stage3Cell13Orbit15, stage3Cell14Orbit15, stage3Cell15Orbit15, stage3Cell16Orbit15, stage3Cell17Orbit15, stage3Cell18Orbit15, stage3Cell19Orbit15, stage3Cell20Orbit15, stage3Cell21Orbit15, stage3Cell22Orbit15]
  ring
