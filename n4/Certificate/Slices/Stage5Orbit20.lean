import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit20 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit20 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit20, stage4Orbit20, stage4Cell2Orbit20, stage4Cell3Orbit20, stage4Cell4Orbit20, stage4Cell5Orbit20, stage4Cell6Orbit20, stage4Cell7Orbit20, stage4Cell8Orbit20, stage4Cell10Orbit20, stage4Cell11Orbit20, stage4Cell12Orbit20, stage4Cell13Orbit20, stage4Cell14Orbit20, stage4Cell15Orbit20, stage4Cell16Orbit20, stage4Cell17Orbit20, stage4Cell18Orbit20, stage4Cell19Orbit20, stage4Cell20Orbit20, stage4Cell21Orbit20, stage4Cell22Orbit20, stage4Cell23Orbit20, stage4Cell24Orbit20, stage4Cell25Orbit20, stage4Cell26Orbit20, stage5Cell2Orbit20, stage5Cell3Orbit20, stage5Cell4Orbit20, stage5Cell5Orbit20, stage5Cell6Orbit20, stage5Cell7Orbit20, stage5Cell8Orbit20, stage5Cell9Orbit20, stage5Cell10Orbit20, stage5Cell11Orbit20, stage5Cell12Orbit20, stage5Cell13Orbit20, stage5Cell14Orbit20, stage5Cell15Orbit20, stage5Cell16Orbit20, stage5Cell17Orbit20, stage5Cell18Orbit20, stage5Cell19Orbit20, stage5Cell20Orbit20, stage5Cell21Orbit20, stage5Cell22Orbit20, stage5Cell23Orbit20, stage5Cell24Orbit20, stage5Cell25Orbit20, stage5Cell26Orbit20, stage5Cell27Orbit20, stage5Cell28Orbit20]
  ring
