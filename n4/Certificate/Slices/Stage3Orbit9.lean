import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit9 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit9 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit9, stage2Orbit9, stage2Cell0Orbit9, stage2Cell1Orbit9, stage2Cell2Orbit9, stage2Cell3Orbit9, stage2Cell4Orbit9, stage2Cell5Orbit9, stage2Cell6Orbit9, stage2Cell7Orbit9, stage2Cell8Orbit9, stage2Cell9Orbit9, stage2Cell10Orbit9, stage2Cell11Orbit9, stage2Cell12Orbit9, stage2Cell13Orbit9, stage2Cell14Orbit9, stage2Cell15Orbit9, stage2Cell16Orbit9, stage2Cell17Orbit9, stage2Cell18Orbit9, stage2Cell19Orbit9, stage2Cell20Orbit9, stage2Cell21Orbit9, stage2Cell22Orbit9, stage3Cell0Orbit9, stage3Cell1Orbit9, stage3Cell2Orbit9, stage3Cell3Orbit9, stage3Cell4Orbit9, stage3Cell5Orbit9, stage3Cell6Orbit9, stage3Cell7Orbit9, stage3Cell8Orbit9, stage3Cell9Orbit9, stage3Cell10Orbit9, stage3Cell11Orbit9, stage3Cell12Orbit9, stage3Cell13Orbit9, stage3Cell14Orbit9, stage3Cell15Orbit9, stage3Cell16Orbit9, stage3Cell17Orbit9, stage3Cell18Orbit9, stage3Cell19Orbit9, stage3Cell20Orbit9, stage3Cell21Orbit9, stage3Cell22Orbit9, stage3Cell23Orbit9]
  ring
