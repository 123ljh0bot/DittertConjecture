import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit8 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit8, stage3Orbit8, stage3Cell0Orbit8, stage3Cell1Orbit8, stage3Cell2Orbit8, stage3Cell3Orbit8, stage3Cell4Orbit8, stage3Cell5Orbit8, stage3Cell6Orbit8, stage3Cell8Orbit8, stage3Cell9Orbit8, stage3Cell10Orbit8, stage3Cell11Orbit8, stage3Cell12Orbit8, stage3Cell13Orbit8, stage3Cell14Orbit8, stage3Cell15Orbit8, stage3Cell16Orbit8, stage3Cell18Orbit8, stage3Cell19Orbit8, stage3Cell20Orbit8, stage3Cell24Orbit8, stage4Cell0Orbit8, stage4Cell1Orbit8, stage4Cell2Orbit8, stage4Cell3Orbit8, stage4Cell4Orbit8, stage4Cell5Orbit8, stage4Cell6Orbit8, stage4Cell7Orbit8, stage4Cell9Orbit8, stage4Cell10Orbit8, stage4Cell11Orbit8, stage4Cell12Orbit8, stage4Cell13Orbit8, stage4Cell14Orbit8, stage4Cell15Orbit8, stage4Cell16Orbit8, stage4Cell17Orbit8, stage4Cell19Orbit8, stage4Cell21Orbit8, stage4Cell22Orbit8, stage4Cell23Orbit8, stage4Cell27Orbit8]
  ring
