import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit17_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit17 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit17 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit17, stage3Orbit17, stage3Cell2Orbit17, stage3Cell3Orbit17, stage3Cell4Orbit17, stage3Cell5Orbit17, stage3Cell6Orbit17, stage3Cell7Orbit17, stage3Cell8Orbit17, stage3Cell9Orbit17, stage3Cell10Orbit17, stage3Cell11Orbit17, stage3Cell12Orbit17, stage3Cell13Orbit17, stage3Cell14Orbit17, stage3Cell15Orbit17, stage3Cell16Orbit17, stage3Cell17Orbit17, stage3Cell18Orbit17, stage3Cell19Orbit17, stage3Cell20Orbit17, stage3Cell21Orbit17, stage3Cell22Orbit17, stage4Cell2Orbit17, stage4Cell3Orbit17, stage4Cell4Orbit17, stage4Cell5Orbit17, stage4Cell6Orbit17, stage4Cell7Orbit17, stage4Cell8Orbit17, stage4Cell9Orbit17, stage4Cell10Orbit17, stage4Cell11Orbit17, stage4Cell12Orbit17, stage4Cell13Orbit17, stage4Cell14Orbit17, stage4Cell15Orbit17, stage4Cell16Orbit17, stage4Cell17Orbit17, stage4Cell18Orbit17, stage4Cell19Orbit17, stage4Cell20Orbit17, stage4Cell22Orbit17, stage4Cell23Orbit17, stage4Cell24Orbit17, stage4Cell25Orbit17, stage4Cell26Orbit17]
  ring
