import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit20 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit20, stage3Orbit20, stage3Cell2Orbit20, stage3Cell3Orbit20, stage3Cell4Orbit20, stage3Cell5Orbit20, stage3Cell6Orbit20, stage3Cell7Orbit20, stage3Cell8Orbit20, stage3Cell9Orbit20, stage3Cell10Orbit20, stage3Cell11Orbit20, stage3Cell12Orbit20, stage3Cell13Orbit20, stage3Cell14Orbit20, stage3Cell15Orbit20, stage3Cell16Orbit20, stage3Cell17Orbit20, stage3Cell18Orbit20, stage3Cell19Orbit20, stage3Cell20Orbit20, stage3Cell21Orbit20, stage3Cell22Orbit20, stage4Cell2Orbit20, stage4Cell3Orbit20, stage4Cell4Orbit20, stage4Cell5Orbit20, stage4Cell6Orbit20, stage4Cell7Orbit20, stage4Cell8Orbit20, stage4Cell10Orbit20, stage4Cell11Orbit20, stage4Cell12Orbit20, stage4Cell13Orbit20, stage4Cell14Orbit20, stage4Cell15Orbit20, stage4Cell16Orbit20, stage4Cell17Orbit20, stage4Cell18Orbit20, stage4Cell19Orbit20, stage4Cell20Orbit20, stage4Cell21Orbit20, stage4Cell22Orbit20, stage4Cell23Orbit20, stage4Cell24Orbit20, stage4Cell25Orbit20, stage4Cell26Orbit20]
  ring
