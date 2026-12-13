import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit20 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit20 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit20, stage2Orbit20, stage2Cell2Orbit20, stage2Cell3Orbit20, stage2Cell4Orbit20, stage2Cell5Orbit20, stage2Cell6Orbit20, stage2Cell7Orbit20, stage2Cell8Orbit20, stage2Cell9Orbit20, stage2Cell10Orbit20, stage2Cell11Orbit20, stage2Cell12Orbit20, stage2Cell13Orbit20, stage2Cell14Orbit20, stage2Cell15Orbit20, stage2Cell16Orbit20, stage2Cell17Orbit20, stage2Cell18Orbit20, stage2Cell19Orbit20, stage2Cell20Orbit20, stage2Cell21Orbit20, stage2Cell22Orbit20, stage3Cell2Orbit20, stage3Cell3Orbit20, stage3Cell4Orbit20, stage3Cell5Orbit20, stage3Cell6Orbit20, stage3Cell7Orbit20, stage3Cell8Orbit20, stage3Cell9Orbit20, stage3Cell10Orbit20, stage3Cell11Orbit20, stage3Cell12Orbit20, stage3Cell13Orbit20, stage3Cell14Orbit20, stage3Cell15Orbit20, stage3Cell16Orbit20, stage3Cell17Orbit20, stage3Cell18Orbit20, stage3Cell19Orbit20, stage3Cell20Orbit20, stage3Cell21Orbit20, stage3Cell22Orbit20]
  ring
