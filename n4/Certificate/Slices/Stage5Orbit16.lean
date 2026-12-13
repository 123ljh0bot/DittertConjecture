import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit16 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit16 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit16, stage4Orbit16, stage4Cell0Orbit16, stage4Cell1Orbit16, stage4Cell4Orbit16, stage4Cell5Orbit16, stage4Cell6Orbit16, stage4Cell7Orbit16, stage4Cell8Orbit16, stage4Cell10Orbit16, stage4Cell11Orbit16, stage4Cell12Orbit16, stage4Cell14Orbit16, stage4Cell15Orbit16, stage4Cell16Orbit16, stage4Cell17Orbit16, stage4Cell18Orbit16, stage4Cell19Orbit16, stage4Cell20Orbit16, stage4Cell22Orbit16, stage4Cell23Orbit16, stage4Cell24Orbit16, stage4Cell25Orbit16, stage4Cell26Orbit16, stage5Cell0Orbit16, stage5Cell1Orbit16, stage5Cell2Orbit16, stage5Cell4Orbit16, stage5Cell6Orbit16, stage5Cell8Orbit16, stage5Cell9Orbit16, stage5Cell11Orbit16, stage5Cell12Orbit16, stage5Cell15Orbit16, stage5Cell16Orbit16, stage5Cell17Orbit16, stage5Cell19Orbit16, stage5Cell20Orbit16, stage5Cell21Orbit16, stage5Cell22Orbit16, stage5Cell24Orbit16, stage5Cell25Orbit16, stage5Cell26Orbit16, stage5Cell27Orbit16, stage5Cell28Orbit16]
  ring
