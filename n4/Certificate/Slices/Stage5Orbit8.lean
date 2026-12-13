import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit8 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit8 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit8, stage4Orbit8, stage4Cell0Orbit8, stage4Cell1Orbit8, stage4Cell2Orbit8, stage4Cell3Orbit8, stage4Cell4Orbit8, stage4Cell5Orbit8, stage4Cell6Orbit8, stage4Cell7Orbit8, stage4Cell9Orbit8, stage4Cell10Orbit8, stage4Cell11Orbit8, stage4Cell12Orbit8, stage4Cell13Orbit8, stage4Cell14Orbit8, stage4Cell15Orbit8, stage4Cell16Orbit8, stage4Cell17Orbit8, stage4Cell19Orbit8, stage4Cell21Orbit8, stage4Cell22Orbit8, stage4Cell23Orbit8, stage4Cell27Orbit8, stage5Cell0Orbit8, stage5Cell1Orbit8, stage5Cell2Orbit8, stage5Cell3Orbit8, stage5Cell4Orbit8, stage5Cell5Orbit8, stage5Cell6Orbit8, stage5Cell7Orbit8, stage5Cell8Orbit8, stage5Cell10Orbit8, stage5Cell11Orbit8, stage5Cell12Orbit8, stage5Cell13Orbit8, stage5Cell14Orbit8, stage5Cell15Orbit8, stage5Cell16Orbit8, stage5Cell18Orbit8, stage5Cell19Orbit8, stage5Cell21Orbit8, stage5Cell23Orbit8, stage5Cell24Orbit8, stage5Cell25Orbit8, stage5Cell29Orbit8]
  ring
