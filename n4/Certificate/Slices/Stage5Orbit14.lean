import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit14 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit14 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit14, stage4Orbit14, stage4Cell0Orbit14, stage4Cell1Orbit14, stage4Cell4Orbit14, stage4Cell5Orbit14, stage4Cell6Orbit14, stage4Cell7Orbit14, stage4Cell8Orbit14, stage4Cell15Orbit14, stage4Cell19Orbit14, stage4Cell20Orbit14, stage4Cell24Orbit14, stage4Cell25Orbit14, stage4Cell26Orbit14, stage5Cell0Orbit14, stage5Cell1Orbit14, stage5Cell2Orbit14, stage5Cell4Orbit14, stage5Cell6Orbit14, stage5Cell8Orbit14, stage5Cell9Orbit14, stage5Cell16Orbit14, stage5Cell17Orbit14, stage5Cell21Orbit14, stage5Cell22Orbit14, stage5Cell26Orbit14, stage5Cell27Orbit14, stage5Cell28Orbit14]
  ring
