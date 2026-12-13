import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit6 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit6, stage3Orbit6, stage3Cell0Orbit6, stage3Cell1Orbit6, stage3Cell2Orbit6, stage3Cell3Orbit6, stage3Cell4Orbit6, stage3Cell5Orbit6, stage3Cell6Orbit6, stage3Cell7Orbit6, stage3Cell8Orbit6, stage3Cell9Orbit6, stage3Cell10Orbit6, stage3Cell14Orbit6, stage3Cell15Orbit6, stage3Cell16Orbit6, stage3Cell17Orbit6, stage3Cell18Orbit6, stage3Cell19Orbit6, stage3Cell20Orbit6, stage3Cell21Orbit6, stage3Cell23Orbit6, stage3Cell24Orbit6, stage4Cell0Orbit6, stage4Cell1Orbit6, stage4Cell2Orbit6, stage4Cell3Orbit6, stage4Cell4Orbit6, stage4Cell5Orbit6, stage4Cell6Orbit6, stage4Cell7Orbit6, stage4Cell8Orbit6, stage4Cell9Orbit6, stage4Cell10Orbit6, stage4Cell11Orbit6, stage4Cell12Orbit6, stage4Cell16Orbit6, stage4Cell17Orbit6, stage4Cell18Orbit6, stage4Cell19Orbit6, stage4Cell21Orbit6, stage4Cell22Orbit6, stage4Cell24Orbit6, stage4Cell25Orbit6, stage4Cell26Orbit6, stage4Cell27Orbit6]
  ring
