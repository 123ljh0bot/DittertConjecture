import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit19_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit19 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit19 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit19, stage3Orbit19, stage3Cell2Orbit19, stage3Cell3Orbit19, stage3Cell4Orbit19, stage3Cell5Orbit19, stage3Cell6Orbit19, stage3Cell7Orbit19, stage3Cell8Orbit19, stage3Cell9Orbit19, stage3Cell10Orbit19, stage3Cell11Orbit19, stage3Cell12Orbit19, stage3Cell13Orbit19, stage3Cell14Orbit19, stage3Cell15Orbit19, stage3Cell16Orbit19, stage3Cell17Orbit19, stage3Cell18Orbit19, stage3Cell19Orbit19, stage3Cell20Orbit19, stage3Cell23Orbit19, stage4Cell2Orbit19, stage4Cell3Orbit19, stage4Cell4Orbit19, stage4Cell5Orbit19, stage4Cell6Orbit19, stage4Cell7Orbit19, stage4Cell9Orbit19, stage4Cell10Orbit19, stage4Cell11Orbit19, stage4Cell12Orbit19, stage4Cell13Orbit19, stage4Cell14Orbit19, stage4Cell15Orbit19, stage4Cell16Orbit19, stage4Cell17Orbit19, stage4Cell18Orbit19, stage4Cell19Orbit19, stage4Cell20Orbit19, stage4Cell21Orbit19, stage4Cell22Orbit19, stage4Cell23Orbit19, stage4Cell26Orbit19, stage4Cell27Orbit19]
  ring
