import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit16 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit16 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit16, stage2Orbit16, stage2Cell0Orbit16, stage2Cell1Orbit16, stage2Cell3Orbit16, stage2Cell4Orbit16, stage2Cell5Orbit16, stage2Cell6Orbit16, stage2Cell7Orbit16, stage2Cell8Orbit16, stage2Cell9Orbit16, stage2Cell10Orbit16, stage2Cell11Orbit16, stage2Cell12Orbit16, stage2Cell13Orbit16, stage2Cell14Orbit16, stage2Cell15Orbit16, stage2Cell16Orbit16, stage2Cell17Orbit16, stage2Cell18Orbit16, stage2Cell19Orbit16, stage2Cell20Orbit16, stage2Cell21Orbit16, stage2Cell22Orbit16, stage3Cell0Orbit16, stage3Cell1Orbit16, stage3Cell3Orbit16, stage3Cell4Orbit16, stage3Cell5Orbit16, stage3Cell6Orbit16, stage3Cell7Orbit16, stage3Cell9Orbit16, stage3Cell10Orbit16, stage3Cell12Orbit16, stage3Cell13Orbit16, stage3Cell14Orbit16, stage3Cell15Orbit16, stage3Cell16Orbit16, stage3Cell17Orbit16, stage3Cell19Orbit16, stage3Cell20Orbit16, stage3Cell21Orbit16, stage3Cell22Orbit16]
  ring
