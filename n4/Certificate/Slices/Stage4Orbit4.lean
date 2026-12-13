import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit4_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit4 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit4, stage3Orbit4, stage3Cell0Orbit4, stage3Cell1Orbit4, stage3Cell2Orbit4, stage3Cell5Orbit4, stage3Cell6Orbit4, stage3Cell7Orbit4, stage3Cell8Orbit4, stage3Cell9Orbit4, stage3Cell10Orbit4, stage3Cell11Orbit4, stage3Cell17Orbit4, stage3Cell18Orbit4, stage3Cell19Orbit4, stage3Cell20Orbit4, stage3Cell22Orbit4, stage3Cell23Orbit4, stage3Cell24Orbit4, stage4Cell0Orbit4, stage4Cell1Orbit4, stage4Cell2Orbit4, stage4Cell3Orbit4, stage4Cell5Orbit4, stage4Cell6Orbit4, stage4Cell7Orbit4, stage4Cell8Orbit4, stage4Cell9Orbit4, stage4Cell10Orbit4, stage4Cell12Orbit4, stage4Cell17Orbit4, stage4Cell18Orbit4, stage4Cell20Orbit4, stage4Cell21Orbit4, stage4Cell22Orbit4, stage4Cell23Orbit4, stage4Cell24Orbit4, stage4Cell25Orbit4, stage4Cell26Orbit4, stage4Cell27Orbit4]
  ring
