import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit2 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit2, stage3Orbit2, stage3Cell0Orbit2, stage3Cell1Orbit2, stage3Cell2Orbit2, stage3Cell3Orbit2, stage3Cell5Orbit2, stage3Cell6Orbit2, stage3Cell7Orbit2, stage3Cell8Orbit2, stage3Cell9Orbit2, stage3Cell11Orbit2, stage3Cell14Orbit2, stage3Cell17Orbit2, stage3Cell18Orbit2, stage3Cell19Orbit2, stage3Cell20Orbit2, stage3Cell23Orbit2, stage3Cell24Orbit2, stage4Cell0Orbit2, stage4Cell1Orbit2, stage4Cell2Orbit2, stage4Cell3Orbit2, stage4Cell4Orbit2, stage4Cell5Orbit2, stage4Cell6Orbit2, stage4Cell7Orbit2, stage4Cell8Orbit2, stage4Cell9Orbit2, stage4Cell10Orbit2, stage4Cell13Orbit2, stage4Cell16Orbit2, stage4Cell17Orbit2, stage4Cell18Orbit2, stage4Cell20Orbit2, stage4Cell21Orbit2, stage4Cell22Orbit2, stage4Cell24Orbit2, stage4Cell25Orbit2, stage4Cell26Orbit2, stage4Cell27Orbit2]
  ring
