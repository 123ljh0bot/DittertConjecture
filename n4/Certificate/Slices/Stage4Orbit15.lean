import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit15 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit15, stage3Orbit15, stage3Cell0Orbit15, stage3Cell1Orbit15, stage3Cell2Orbit15, stage3Cell3Orbit15, stage3Cell4Orbit15, stage3Cell5Orbit15, stage3Cell6Orbit15, stage3Cell7Orbit15, stage3Cell8Orbit15, stage3Cell9Orbit15, stage3Cell10Orbit15, stage3Cell11Orbit15, stage3Cell12Orbit15, stage3Cell13Orbit15, stage3Cell14Orbit15, stage3Cell15Orbit15, stage3Cell16Orbit15, stage3Cell17Orbit15, stage3Cell18Orbit15, stage3Cell19Orbit15, stage3Cell20Orbit15, stage3Cell21Orbit15, stage3Cell22Orbit15, stage4Cell0Orbit15, stage4Cell1Orbit15, stage4Cell2Orbit15, stage4Cell3Orbit15, stage4Cell4Orbit15, stage4Cell5Orbit15, stage4Cell6Orbit15, stage4Cell7Orbit15, stage4Cell8Orbit15, stage4Cell9Orbit15, stage4Cell10Orbit15, stage4Cell11Orbit15, stage4Cell12Orbit15, stage4Cell13Orbit15, stage4Cell14Orbit15, stage4Cell15Orbit15, stage4Cell16Orbit15, stage4Cell17Orbit15, stage4Cell18Orbit15, stage4Cell19Orbit15, stage4Cell20Orbit15, stage4Cell21Orbit15, stage4Cell22Orbit15, stage4Cell23Orbit15, stage4Cell24Orbit15, stage4Cell25Orbit15, stage4Cell26Orbit15]
  ring
