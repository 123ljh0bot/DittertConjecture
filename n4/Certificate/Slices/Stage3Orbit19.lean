import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit19_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit19 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit19 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit19 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit19, stage2Orbit19, stage2Cell2Orbit19, stage2Cell3Orbit19, stage2Cell4Orbit19, stage2Cell5Orbit19, stage2Cell7Orbit19, stage2Cell8Orbit19, stage2Cell9Orbit19, stage2Cell10Orbit19, stage2Cell11Orbit19, stage2Cell12Orbit19, stage2Cell13Orbit19, stage2Cell14Orbit19, stage2Cell15Orbit19, stage2Cell16Orbit19, stage2Cell17Orbit19, stage2Cell18Orbit19, stage2Cell19Orbit19, stage2Cell22Orbit19, stage2Cell23Orbit19, stage3Cell2Orbit19, stage3Cell3Orbit19, stage3Cell4Orbit19, stage3Cell5Orbit19, stage3Cell6Orbit19, stage3Cell7Orbit19, stage3Cell8Orbit19, stage3Cell9Orbit19, stage3Cell10Orbit19, stage3Cell11Orbit19, stage3Cell12Orbit19, stage3Cell13Orbit19, stage3Cell14Orbit19, stage3Cell15Orbit19, stage3Cell16Orbit19, stage3Cell17Orbit19, stage3Cell18Orbit19, stage3Cell19Orbit19, stage3Cell20Orbit19, stage3Cell23Orbit19]
  ring
