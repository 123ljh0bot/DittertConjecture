import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit7 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit7 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit7, stage4Orbit7, stage4Cell0Orbit7, stage4Cell1Orbit7, stage4Cell2Orbit7, stage4Cell3Orbit7, stage4Cell4Orbit7, stage4Cell5Orbit7, stage4Cell6Orbit7, stage4Cell7Orbit7, stage4Cell8Orbit7, stage4Cell9Orbit7, stage4Cell10Orbit7, stage4Cell11Orbit7, stage4Cell12Orbit7, stage4Cell13Orbit7, stage4Cell14Orbit7, stage4Cell15Orbit7, stage4Cell16Orbit7, stage4Cell17Orbit7, stage4Cell18Orbit7, stage4Cell19Orbit7, stage4Cell20Orbit7, stage4Cell21Orbit7, stage4Cell22Orbit7, stage4Cell24Orbit7, stage4Cell25Orbit7, stage4Cell26Orbit7, stage4Cell27Orbit7, stage5Cell0Orbit7, stage5Cell1Orbit7, stage5Cell2Orbit7, stage5Cell3Orbit7, stage5Cell4Orbit7, stage5Cell5Orbit7, stage5Cell6Orbit7, stage5Cell7Orbit7, stage5Cell8Orbit7, stage5Cell9Orbit7, stage5Cell10Orbit7, stage5Cell11Orbit7, stage5Cell12Orbit7, stage5Cell13Orbit7, stage5Cell14Orbit7, stage5Cell15Orbit7, stage5Cell16Orbit7, stage5Cell17Orbit7, stage5Cell18Orbit7, stage5Cell19Orbit7, stage5Cell20Orbit7, stage5Cell21Orbit7, stage5Cell22Orbit7, stage5Cell23Orbit7, stage5Cell24Orbit7, stage5Cell26Orbit7, stage5Cell27Orbit7, stage5Cell28Orbit7, stage5Cell29Orbit7]
  ring
