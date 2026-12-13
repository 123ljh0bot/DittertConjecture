import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit13_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit13 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit13 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit13, stage3Orbit13, stage3Cell0Orbit13, stage3Cell1Orbit13, stage3Cell2Orbit13, stage3Cell3Orbit13, stage3Cell4Orbit13, stage3Cell5Orbit13, stage3Cell6Orbit13, stage3Cell7Orbit13, stage3Cell8Orbit13, stage3Cell9Orbit13, stage3Cell10Orbit13, stage3Cell11Orbit13, stage3Cell12Orbit13, stage3Cell13Orbit13, stage3Cell14Orbit13, stage3Cell15Orbit13, stage3Cell16Orbit13, stage3Cell17Orbit13, stage3Cell18Orbit13, stage3Cell19Orbit13, stage3Cell20Orbit13, stage3Cell21Orbit13, stage3Cell22Orbit13, stage3Cell23Orbit13, stage4Cell0Orbit13, stage4Cell1Orbit13, stage4Cell2Orbit13, stage4Cell3Orbit13, stage4Cell4Orbit13, stage4Cell5Orbit13, stage4Cell6Orbit13, stage4Cell7Orbit13, stage4Cell8Orbit13, stage4Cell9Orbit13, stage4Cell10Orbit13, stage4Cell11Orbit13, stage4Cell12Orbit13, stage4Cell13Orbit13, stage4Cell14Orbit13, stage4Cell15Orbit13, stage4Cell16Orbit13, stage4Cell17Orbit13, stage4Cell18Orbit13, stage4Cell19Orbit13, stage4Cell20Orbit13, stage4Cell21Orbit13, stage4Cell22Orbit13, stage4Cell23Orbit13, stage4Cell24Orbit13, stage4Cell25Orbit13, stage4Cell26Orbit13, stage4Cell27Orbit13]
  ring
