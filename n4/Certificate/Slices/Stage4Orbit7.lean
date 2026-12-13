import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit7 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit7, stage3Orbit7, stage3Cell0Orbit7, stage3Cell1Orbit7, stage3Cell2Orbit7, stage3Cell3Orbit7, stage3Cell4Orbit7, stage3Cell5Orbit7, stage3Cell6Orbit7, stage3Cell7Orbit7, stage3Cell8Orbit7, stage3Cell9Orbit7, stage3Cell10Orbit7, stage3Cell11Orbit7, stage3Cell12Orbit7, stage3Cell13Orbit7, stage3Cell14Orbit7, stage3Cell15Orbit7, stage3Cell16Orbit7, stage3Cell17Orbit7, stage3Cell18Orbit7, stage3Cell19Orbit7, stage3Cell20Orbit7, stage3Cell21Orbit7, stage3Cell22Orbit7, stage3Cell23Orbit7, stage3Cell24Orbit7, stage4Cell0Orbit7, stage4Cell1Orbit7, stage4Cell2Orbit7, stage4Cell3Orbit7, stage4Cell4Orbit7, stage4Cell5Orbit7, stage4Cell6Orbit7, stage4Cell7Orbit7, stage4Cell8Orbit7, stage4Cell9Orbit7, stage4Cell10Orbit7, stage4Cell11Orbit7, stage4Cell12Orbit7, stage4Cell13Orbit7, stage4Cell14Orbit7, stage4Cell15Orbit7, stage4Cell16Orbit7, stage4Cell17Orbit7, stage4Cell18Orbit7, stage4Cell19Orbit7, stage4Cell20Orbit7, stage4Cell21Orbit7, stage4Cell22Orbit7, stage4Cell24Orbit7, stage4Cell25Orbit7, stage4Cell26Orbit7, stage4Cell27Orbit7]
  ring
