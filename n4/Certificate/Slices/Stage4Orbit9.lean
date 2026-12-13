import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit9 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit9, stage3Orbit9, stage3Cell0Orbit9, stage3Cell1Orbit9, stage3Cell2Orbit9, stage3Cell3Orbit9, stage3Cell4Orbit9, stage3Cell5Orbit9, stage3Cell6Orbit9, stage3Cell7Orbit9, stage3Cell8Orbit9, stage3Cell9Orbit9, stage3Cell10Orbit9, stage3Cell11Orbit9, stage3Cell12Orbit9, stage3Cell13Orbit9, stage3Cell14Orbit9, stage3Cell15Orbit9, stage3Cell16Orbit9, stage3Cell17Orbit9, stage3Cell18Orbit9, stage3Cell19Orbit9, stage3Cell20Orbit9, stage3Cell21Orbit9, stage3Cell22Orbit9, stage3Cell23Orbit9, stage4Cell0Orbit9, stage4Cell1Orbit9, stage4Cell2Orbit9, stage4Cell3Orbit9, stage4Cell4Orbit9, stage4Cell5Orbit9, stage4Cell6Orbit9, stage4Cell7Orbit9, stage4Cell8Orbit9, stage4Cell9Orbit9, stage4Cell10Orbit9, stage4Cell11Orbit9, stage4Cell12Orbit9, stage4Cell13Orbit9, stage4Cell14Orbit9, stage4Cell15Orbit9, stage4Cell16Orbit9, stage4Cell17Orbit9, stage4Cell18Orbit9, stage4Cell19Orbit9, stage4Cell20Orbit9, stage4Cell21Orbit9, stage4Cell22Orbit9, stage4Cell23Orbit9, stage4Cell24Orbit9, stage4Cell25Orbit9, stage4Cell26Orbit9]
  ring
