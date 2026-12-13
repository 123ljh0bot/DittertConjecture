import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit1_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit1 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit1 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit1 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit1, stage3Orbit1, stage3Cell0Orbit1, stage3Cell1Orbit1, stage3Cell3Orbit1, stage3Cell8Orbit1, stage3Cell11Orbit1, stage3Cell24Orbit1, stage4Cell0Orbit1, stage4Cell1Orbit1, stage4Cell2Orbit1, stage4Cell3Orbit1, stage4Cell6Orbit1, stage4Cell9Orbit1, stage4Cell13Orbit1, stage4Cell21Orbit1, stage4Cell27Orbit1]
  ring
