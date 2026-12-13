import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit9 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit9 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit9, stage4Orbit9, stage4Cell0Orbit9, stage4Cell1Orbit9, stage4Cell2Orbit9, stage4Cell3Orbit9, stage4Cell4Orbit9, stage4Cell5Orbit9, stage4Cell6Orbit9, stage4Cell7Orbit9, stage4Cell8Orbit9, stage4Cell9Orbit9, stage4Cell10Orbit9, stage4Cell11Orbit9, stage4Cell12Orbit9, stage4Cell13Orbit9, stage4Cell14Orbit9, stage4Cell15Orbit9, stage4Cell16Orbit9, stage4Cell17Orbit9, stage4Cell18Orbit9, stage4Cell19Orbit9, stage4Cell20Orbit9, stage4Cell21Orbit9, stage4Cell22Orbit9, stage4Cell23Orbit9, stage4Cell24Orbit9, stage4Cell25Orbit9, stage4Cell26Orbit9, stage5Cell0Orbit9, stage5Cell1Orbit9, stage5Cell2Orbit9, stage5Cell3Orbit9, stage5Cell4Orbit9, stage5Cell5Orbit9, stage5Cell6Orbit9, stage5Cell7Orbit9, stage5Cell8Orbit9, stage5Cell9Orbit9, stage5Cell10Orbit9, stage5Cell11Orbit9, stage5Cell12Orbit9, stage5Cell13Orbit9, stage5Cell14Orbit9, stage5Cell15Orbit9, stage5Cell16Orbit9, stage5Cell17Orbit9, stage5Cell18Orbit9, stage5Cell19Orbit9, stage5Cell20Orbit9, stage5Cell21Orbit9, stage5Cell22Orbit9, stage5Cell23Orbit9, stage5Cell24Orbit9, stage5Cell25Orbit9, stage5Cell26Orbit9, stage5Cell27Orbit9, stage5Cell28Orbit9]
  ring
