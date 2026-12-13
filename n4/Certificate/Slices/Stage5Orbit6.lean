import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit6 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit6 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit6, stage4Orbit6, stage4Cell0Orbit6, stage4Cell1Orbit6, stage4Cell2Orbit6, stage4Cell3Orbit6, stage4Cell4Orbit6, stage4Cell5Orbit6, stage4Cell6Orbit6, stage4Cell7Orbit6, stage4Cell8Orbit6, stage4Cell9Orbit6, stage4Cell10Orbit6, stage4Cell11Orbit6, stage4Cell12Orbit6, stage4Cell16Orbit6, stage4Cell17Orbit6, stage4Cell18Orbit6, stage4Cell19Orbit6, stage4Cell21Orbit6, stage4Cell22Orbit6, stage4Cell24Orbit6, stage4Cell25Orbit6, stage4Cell26Orbit6, stage4Cell27Orbit6, stage5Cell0Orbit6, stage5Cell1Orbit6, stage5Cell2Orbit6, stage5Cell3Orbit6, stage5Cell4Orbit6, stage5Cell5Orbit6, stage5Cell6Orbit6, stage5Cell7Orbit6, stage5Cell8Orbit6, stage5Cell9Orbit6, stage5Cell10Orbit6, stage5Cell11Orbit6, stage5Cell12Orbit6, stage5Cell13Orbit6, stage5Cell14Orbit6, stage5Cell15Orbit6, stage5Cell16Orbit6, stage5Cell17Orbit6, stage5Cell18Orbit6, stage5Cell19Orbit6, stage5Cell20Orbit6, stage5Cell21Orbit6, stage5Cell22Orbit6, stage5Cell23Orbit6, stage5Cell24Orbit6, stage5Cell26Orbit6, stage5Cell27Orbit6, stage5Cell28Orbit6, stage5Cell29Orbit6]
  ring
