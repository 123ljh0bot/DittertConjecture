import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit18_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit18 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit18 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit18 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit18, stage2Orbit18, stage2Cell2Orbit18, stage2Cell3Orbit18, stage2Cell4Orbit18, stage2Cell5Orbit18, stage2Cell6Orbit18, stage2Cell7Orbit18, stage2Cell8Orbit18, stage2Cell9Orbit18, stage2Cell10Orbit18, stage2Cell11Orbit18, stage2Cell12Orbit18, stage2Cell13Orbit18, stage2Cell14Orbit18, stage2Cell15Orbit18, stage2Cell16Orbit18, stage2Cell17Orbit18, stage2Cell18Orbit18, stage2Cell19Orbit18, stage2Cell20Orbit18, stage2Cell21Orbit18, stage2Cell22Orbit18, stage3Cell2Orbit18, stage3Cell3Orbit18, stage3Cell4Orbit18, stage3Cell5Orbit18, stage3Cell6Orbit18, stage3Cell7Orbit18, stage3Cell8Orbit18, stage3Cell9Orbit18, stage3Cell10Orbit18, stage3Cell11Orbit18, stage3Cell12Orbit18, stage3Cell13Orbit18, stage3Cell14Orbit18, stage3Cell15Orbit18, stage3Cell16Orbit18, stage3Cell17Orbit18, stage3Cell18Orbit18, stage3Cell19Orbit18, stage3Cell20Orbit18, stage3Cell21Orbit18, stage3Cell22Orbit18]
  ring
