import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit12_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit12 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit12 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit12 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit12, stage3Orbit12, stage3Cell0Orbit12, stage3Cell1Orbit12, stage3Cell2Orbit12, stage3Cell3Orbit12, stage3Cell4Orbit12, stage3Cell5Orbit12, stage3Cell7Orbit12, stage3Cell10Orbit12, stage3Cell11Orbit12, stage3Cell14Orbit12, stage3Cell17Orbit12, stage3Cell18Orbit12, stage3Cell23Orbit12, stage4Cell0Orbit12, stage4Cell1Orbit12, stage4Cell2Orbit12, stage4Cell3Orbit12, stage4Cell4Orbit12, stage4Cell6Orbit12, stage4Cell9Orbit12, stage4Cell12Orbit12, stage4Cell13Orbit12, stage4Cell16Orbit12, stage4Cell20Orbit12, stage4Cell21Orbit12, stage4Cell26Orbit12, stage4Cell27Orbit12]
  ring
