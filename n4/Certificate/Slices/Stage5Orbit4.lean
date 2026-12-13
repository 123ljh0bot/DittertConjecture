import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit4_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit4 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit4 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit4, stage4Orbit4, stage4Cell0Orbit4, stage4Cell1Orbit4, stage4Cell2Orbit4, stage4Cell3Orbit4, stage4Cell5Orbit4, stage4Cell6Orbit4, stage4Cell7Orbit4, stage4Cell8Orbit4, stage4Cell9Orbit4, stage4Cell10Orbit4, stage4Cell12Orbit4, stage4Cell17Orbit4, stage4Cell18Orbit4, stage4Cell20Orbit4, stage4Cell21Orbit4, stage4Cell22Orbit4, stage4Cell23Orbit4, stage4Cell24Orbit4, stage4Cell25Orbit4, stage4Cell26Orbit4, stage4Cell27Orbit4, stage5Cell0Orbit4, stage5Cell1Orbit4, stage5Cell2Orbit4, stage5Cell3Orbit4, stage5Cell4Orbit4, stage5Cell5Orbit4, stage5Cell6Orbit4, stage5Cell7Orbit4, stage5Cell8Orbit4, stage5Cell9Orbit4, stage5Cell10Orbit4, stage5Cell11Orbit4, stage5Cell13Orbit4, stage5Cell14Orbit4, stage5Cell15Orbit4, stage5Cell17Orbit4, stage5Cell18Orbit4, stage5Cell20Orbit4, stage5Cell22Orbit4, stage5Cell23Orbit4, stage5Cell24Orbit4, stage5Cell25Orbit4, stage5Cell26Orbit4, stage5Cell27Orbit4, stage5Cell28Orbit4, stage5Cell29Orbit4]
  ring
