import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit3_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit3 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit3 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit3 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit3, stage4Orbit3, stage4Cell0Orbit3, stage4Cell1Orbit3, stage4Cell2Orbit3, stage4Cell3Orbit3, stage4Cell4Orbit3, stage4Cell6Orbit3, stage4Cell9Orbit3, stage4Cell12Orbit3, stage4Cell16Orbit3, stage4Cell20Orbit3, stage4Cell21Orbit3, stage4Cell26Orbit3, stage4Cell27Orbit3, stage5Cell0Orbit3, stage5Cell1Orbit3, stage5Cell2Orbit3, stage5Cell3Orbit3, stage5Cell5Orbit3, stage5Cell7Orbit3, stage5Cell9Orbit3, stage5Cell10Orbit3, stage5Cell13Orbit3, stage5Cell17Orbit3, stage5Cell18Orbit3, stage5Cell22Orbit3, stage5Cell23Orbit3, stage5Cell28Orbit3, stage5Cell29Orbit3]
  ring
