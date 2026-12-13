import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit19_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit19 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit19 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit19 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit19, stage4Orbit19, stage4Cell2Orbit19, stage4Cell3Orbit19, stage4Cell4Orbit19, stage4Cell5Orbit19, stage4Cell6Orbit19, stage4Cell7Orbit19, stage4Cell9Orbit19, stage4Cell10Orbit19, stage4Cell11Orbit19, stage4Cell12Orbit19, stage4Cell13Orbit19, stage4Cell14Orbit19, stage4Cell15Orbit19, stage4Cell16Orbit19, stage4Cell17Orbit19, stage4Cell18Orbit19, stage4Cell19Orbit19, stage4Cell20Orbit19, stage4Cell21Orbit19, stage4Cell22Orbit19, stage4Cell23Orbit19, stage4Cell26Orbit19, stage4Cell27Orbit19, stage5Cell2Orbit19, stage5Cell3Orbit19, stage5Cell4Orbit19, stage5Cell5Orbit19, stage5Cell6Orbit19, stage5Cell7Orbit19, stage5Cell8Orbit19, stage5Cell9Orbit19, stage5Cell10Orbit19, stage5Cell11Orbit19, stage5Cell12Orbit19, stage5Cell13Orbit19, stage5Cell14Orbit19, stage5Cell15Orbit19, stage5Cell16Orbit19, stage5Cell17Orbit19, stage5Cell18Orbit19, stage5Cell19Orbit19, stage5Cell20Orbit19, stage5Cell21Orbit19, stage5Cell22Orbit19, stage5Cell23Orbit19, stage5Cell24Orbit19, stage5Cell25Orbit19, stage5Cell28Orbit19, stage5Cell29Orbit19]
  ring
