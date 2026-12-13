import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit18_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit18 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit18 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit18, stage3Orbit18, stage3Cell2Orbit18, stage3Cell3Orbit18, stage3Cell4Orbit18, stage3Cell5Orbit18, stage3Cell6Orbit18, stage3Cell7Orbit18, stage3Cell8Orbit18, stage3Cell9Orbit18, stage3Cell10Orbit18, stage3Cell11Orbit18, stage3Cell12Orbit18, stage3Cell13Orbit18, stage3Cell14Orbit18, stage3Cell15Orbit18, stage3Cell16Orbit18, stage3Cell17Orbit18, stage3Cell18Orbit18, stage3Cell19Orbit18, stage3Cell20Orbit18, stage3Cell21Orbit18, stage3Cell22Orbit18, stage4Cell2Orbit18, stage4Cell3Orbit18, stage4Cell4Orbit18, stage4Cell5Orbit18, stage4Cell6Orbit18, stage4Cell7Orbit18, stage4Cell8Orbit18, stage4Cell9Orbit18, stage4Cell10Orbit18, stage4Cell11Orbit18, stage4Cell12Orbit18, stage4Cell13Orbit18, stage4Cell14Orbit18, stage4Cell15Orbit18, stage4Cell16Orbit18, stage4Cell17Orbit18, stage4Cell18Orbit18, stage4Cell19Orbit18, stage4Cell20Orbit18, stage4Cell21Orbit18, stage4Cell22Orbit18, stage4Cell23Orbit18, stage4Cell24Orbit18, stage4Cell25Orbit18, stage4Cell26Orbit18]
  ring
