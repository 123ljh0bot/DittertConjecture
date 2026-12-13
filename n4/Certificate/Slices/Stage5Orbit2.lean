import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit2 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit2 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit2, stage4Orbit2, stage4Cell0Orbit2, stage4Cell1Orbit2, stage4Cell2Orbit2, stage4Cell3Orbit2, stage4Cell4Orbit2, stage4Cell5Orbit2, stage4Cell6Orbit2, stage4Cell7Orbit2, stage4Cell8Orbit2, stage4Cell9Orbit2, stage4Cell10Orbit2, stage4Cell13Orbit2, stage4Cell16Orbit2, stage4Cell17Orbit2, stage4Cell18Orbit2, stage4Cell20Orbit2, stage4Cell21Orbit2, stage4Cell22Orbit2, stage4Cell24Orbit2, stage4Cell25Orbit2, stage4Cell26Orbit2, stage4Cell27Orbit2, stage5Cell0Orbit2, stage5Cell1Orbit2, stage5Cell2Orbit2, stage5Cell3Orbit2, stage5Cell4Orbit2, stage5Cell5Orbit2, stage5Cell6Orbit2, stage5Cell7Orbit2, stage5Cell8Orbit2, stage5Cell9Orbit2, stage5Cell10Orbit2, stage5Cell11Orbit2, stage5Cell13Orbit2, stage5Cell14Orbit2, stage5Cell15Orbit2, stage5Cell17Orbit2, stage5Cell18Orbit2, stage5Cell20Orbit2, stage5Cell21Orbit2, stage5Cell22Orbit2, stage5Cell23Orbit2, stage5Cell24Orbit2, stage5Cell26Orbit2, stage5Cell27Orbit2, stage5Cell28Orbit2, stage5Cell29Orbit2]
  ring
