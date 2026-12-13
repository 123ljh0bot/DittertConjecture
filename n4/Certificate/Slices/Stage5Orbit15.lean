import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit15 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit15 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit15, stage4Orbit15, stage4Cell0Orbit15, stage4Cell1Orbit15, stage4Cell2Orbit15, stage4Cell3Orbit15, stage4Cell4Orbit15, stage4Cell5Orbit15, stage4Cell6Orbit15, stage4Cell7Orbit15, stage4Cell8Orbit15, stage4Cell9Orbit15, stage4Cell10Orbit15, stage4Cell11Orbit15, stage4Cell12Orbit15, stage4Cell13Orbit15, stage4Cell14Orbit15, stage4Cell15Orbit15, stage4Cell16Orbit15, stage4Cell17Orbit15, stage4Cell18Orbit15, stage4Cell19Orbit15, stage4Cell20Orbit15, stage4Cell21Orbit15, stage4Cell22Orbit15, stage4Cell23Orbit15, stage4Cell24Orbit15, stage4Cell25Orbit15, stage4Cell26Orbit15, stage5Cell0Orbit15, stage5Cell1Orbit15, stage5Cell2Orbit15, stage5Cell3Orbit15, stage5Cell4Orbit15, stage5Cell5Orbit15, stage5Cell6Orbit15, stage5Cell7Orbit15, stage5Cell8Orbit15, stage5Cell9Orbit15, stage5Cell10Orbit15, stage5Cell11Orbit15, stage5Cell12Orbit15, stage5Cell13Orbit15, stage5Cell14Orbit15, stage5Cell15Orbit15, stage5Cell16Orbit15, stage5Cell17Orbit15, stage5Cell18Orbit15, stage5Cell19Orbit15, stage5Cell20Orbit15, stage5Cell21Orbit15, stage5Cell22Orbit15, stage5Cell23Orbit15, stage5Cell24Orbit15, stage5Cell25Orbit15, stage5Cell26Orbit15, stage5Cell27Orbit15, stage5Cell28Orbit15]
  ring
