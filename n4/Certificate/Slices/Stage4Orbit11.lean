import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit11 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit11, stage3Orbit11, stage3Cell0Orbit11, stage3Cell1Orbit11, stage3Cell2Orbit11, stage3Cell3Orbit11, stage3Cell4Orbit11, stage3Cell5Orbit11, stage3Cell6Orbit11, stage3Cell7Orbit11, stage3Cell8Orbit11, stage3Cell9Orbit11, stage3Cell10Orbit11, stage3Cell11Orbit11, stage3Cell12Orbit11, stage3Cell13Orbit11, stage3Cell14Orbit11, stage3Cell15Orbit11, stage3Cell16Orbit11, stage3Cell17Orbit11, stage3Cell18Orbit11, stage3Cell19Orbit11, stage3Cell20Orbit11, stage3Cell22Orbit11, stage3Cell23Orbit11, stage4Cell0Orbit11, stage4Cell1Orbit11, stage4Cell2Orbit11, stage4Cell3Orbit11, stage4Cell4Orbit11, stage4Cell5Orbit11, stage4Cell6Orbit11, stage4Cell7Orbit11, stage4Cell8Orbit11, stage4Cell9Orbit11, stage4Cell10Orbit11, stage4Cell11Orbit11, stage4Cell12Orbit11, stage4Cell13Orbit11, stage4Cell14Orbit11, stage4Cell15Orbit11, stage4Cell16Orbit11, stage4Cell17Orbit11, stage4Cell18Orbit11, stage4Cell19Orbit11, stage4Cell20Orbit11, stage4Cell21Orbit11, stage4Cell22Orbit11, stage4Cell23Orbit11, stage4Cell24Orbit11, stage4Cell25Orbit11, stage4Cell26Orbit11]
  ring
