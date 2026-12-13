import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit14 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit14, stage3Orbit14, stage3Cell0Orbit14, stage3Cell1Orbit14, stage3Cell3Orbit14, stage3Cell4Orbit14, stage3Cell5Orbit14, stage3Cell6Orbit14, stage3Cell7Orbit14, stage3Cell13Orbit14, stage3Cell16Orbit14, stage3Cell17Orbit14, stage3Cell21Orbit14, stage3Cell22Orbit14, stage4Cell0Orbit14, stage4Cell1Orbit14, stage4Cell4Orbit14, stage4Cell5Orbit14, stage4Cell6Orbit14, stage4Cell7Orbit14, stage4Cell8Orbit14, stage4Cell15Orbit14, stage4Cell19Orbit14, stage4Cell20Orbit14, stage4Cell24Orbit14, stage4Cell25Orbit14, stage4Cell26Orbit14]
  ring
