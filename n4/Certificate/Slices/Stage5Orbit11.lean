import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit11 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit11 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit11, stage4Orbit11, stage4Cell0Orbit11, stage4Cell1Orbit11, stage4Cell2Orbit11, stage4Cell3Orbit11, stage4Cell4Orbit11, stage4Cell5Orbit11, stage4Cell6Orbit11, stage4Cell7Orbit11, stage4Cell8Orbit11, stage4Cell9Orbit11, stage4Cell10Orbit11, stage4Cell11Orbit11, stage4Cell12Orbit11, stage4Cell13Orbit11, stage4Cell14Orbit11, stage4Cell15Orbit11, stage4Cell16Orbit11, stage4Cell17Orbit11, stage4Cell18Orbit11, stage4Cell19Orbit11, stage4Cell20Orbit11, stage4Cell21Orbit11, stage4Cell22Orbit11, stage4Cell23Orbit11, stage4Cell24Orbit11, stage4Cell25Orbit11, stage4Cell26Orbit11, stage5Cell0Orbit11, stage5Cell1Orbit11, stage5Cell2Orbit11, stage5Cell3Orbit11, stage5Cell4Orbit11, stage5Cell5Orbit11, stage5Cell6Orbit11, stage5Cell7Orbit11, stage5Cell8Orbit11, stage5Cell9Orbit11, stage5Cell10Orbit11, stage5Cell11Orbit11, stage5Cell12Orbit11, stage5Cell13Orbit11, stage5Cell14Orbit11, stage5Cell15Orbit11, stage5Cell16Orbit11, stage5Cell18Orbit11, stage5Cell19Orbit11, stage5Cell20Orbit11, stage5Cell22Orbit11, stage5Cell23Orbit11, stage5Cell24Orbit11, stage5Cell25Orbit11, stage5Cell27Orbit11, stage5Cell28Orbit11]
  ring
