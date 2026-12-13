import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit13_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit13 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit13 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit13 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit13 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit13, stage4Orbit13, stage4Cell0Orbit13, stage4Cell1Orbit13, stage4Cell2Orbit13, stage4Cell3Orbit13, stage4Cell4Orbit13, stage4Cell5Orbit13, stage4Cell6Orbit13, stage4Cell7Orbit13, stage4Cell8Orbit13, stage4Cell9Orbit13, stage4Cell10Orbit13, stage4Cell11Orbit13, stage4Cell12Orbit13, stage4Cell13Orbit13, stage4Cell14Orbit13, stage4Cell15Orbit13, stage4Cell16Orbit13, stage4Cell17Orbit13, stage4Cell18Orbit13, stage4Cell19Orbit13, stage4Cell20Orbit13, stage4Cell21Orbit13, stage4Cell22Orbit13, stage4Cell23Orbit13, stage4Cell24Orbit13, stage4Cell25Orbit13, stage4Cell26Orbit13, stage4Cell27Orbit13, stage5Cell0Orbit13, stage5Cell1Orbit13, stage5Cell2Orbit13, stage5Cell3Orbit13, stage5Cell4Orbit13, stage5Cell5Orbit13, stage5Cell6Orbit13, stage5Cell7Orbit13, stage5Cell8Orbit13, stage5Cell9Orbit13, stage5Cell10Orbit13, stage5Cell11Orbit13, stage5Cell12Orbit13, stage5Cell13Orbit13, stage5Cell14Orbit13, stage5Cell15Orbit13, stage5Cell16Orbit13, stage5Cell17Orbit13, stage5Cell18Orbit13, stage5Cell19Orbit13, stage5Cell20Orbit13, stage5Cell21Orbit13, stage5Cell22Orbit13, stage5Cell23Orbit13, stage5Cell24Orbit13, stage5Cell25Orbit13, stage5Cell26Orbit13, stage5Cell27Orbit13, stage5Cell28Orbit13, stage5Cell29Orbit13]
  ring
