import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit3_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit3 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit3 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit3, stage3Orbit3, stage3Cell0Orbit3, stage3Cell1Orbit3, stage3Cell2Orbit3, stage3Cell4Orbit3, stage3Cell5Orbit3, stage3Cell7Orbit3, stage3Cell8Orbit3, stage3Cell10Orbit3, stage3Cell11Orbit3, stage3Cell14Orbit3, stage3Cell18Orbit3, stage3Cell23Orbit3, stage3Cell24Orbit3, stage4Cell0Orbit3, stage4Cell1Orbit3, stage4Cell2Orbit3, stage4Cell3Orbit3, stage4Cell4Orbit3, stage4Cell6Orbit3, stage4Cell9Orbit3, stage4Cell12Orbit3, stage4Cell16Orbit3, stage4Cell20Orbit3, stage4Cell21Orbit3, stage4Cell26Orbit3, stage4Cell27Orbit3]
  ring
