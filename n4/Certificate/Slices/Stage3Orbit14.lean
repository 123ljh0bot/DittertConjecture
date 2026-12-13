import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit14 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit14 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit14, stage2Orbit14, stage2Cell0Orbit14, stage2Cell1Orbit14, stage2Cell3Orbit14, stage2Cell4Orbit14, stage2Cell5Orbit14, stage2Cell6Orbit14, stage2Cell7Orbit14, stage2Cell13Orbit14, stage2Cell16Orbit14, stage2Cell17Orbit14, stage2Cell20Orbit14, stage2Cell21Orbit14, stage2Cell22Orbit14, stage3Cell0Orbit14, stage3Cell1Orbit14, stage3Cell3Orbit14, stage3Cell4Orbit14, stage3Cell5Orbit14, stage3Cell6Orbit14, stage3Cell7Orbit14, stage3Cell13Orbit14, stage3Cell16Orbit14, stage3Cell17Orbit14, stage3Cell21Orbit14, stage3Cell22Orbit14]
  ring
