import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit5_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit5 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit5 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit5 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit5 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit5, stage4Orbit5, stage4Cell0Orbit5, stage4Cell1Orbit5, stage4Cell9Orbit5, stage4Cell10Orbit5, stage4Cell18Orbit5, stage4Cell24Orbit5, stage4Cell26Orbit5, stage5Cell0Orbit5, stage5Cell2Orbit5, stage5Cell9Orbit5, stage5Cell11Orbit5, stage5Cell15Orbit5, stage5Cell20Orbit5, stage5Cell25Orbit5, stage5Cell28Orbit5]
  ring
