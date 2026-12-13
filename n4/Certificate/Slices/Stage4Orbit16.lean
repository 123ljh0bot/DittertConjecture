import Certificate.Slices.Stage3View
import Certificate.Slices.Stage4View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage4Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Orbit16 (x1) (x0) (x2) (x3) (x5) (x4) (x6) (x7) (x9) (x8) (x10) (x11) (x13) (x12) (x14) (x15) + stage3Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage4Orbit16, stage3Orbit16, stage3Cell0Orbit16, stage3Cell1Orbit16, stage3Cell3Orbit16, stage3Cell4Orbit16, stage3Cell5Orbit16, stage3Cell6Orbit16, stage3Cell7Orbit16, stage3Cell9Orbit16, stage3Cell10Orbit16, stage3Cell12Orbit16, stage3Cell13Orbit16, stage3Cell14Orbit16, stage3Cell15Orbit16, stage3Cell16Orbit16, stage3Cell17Orbit16, stage3Cell19Orbit16, stage3Cell20Orbit16, stage3Cell21Orbit16, stage3Cell22Orbit16, stage4Cell0Orbit16, stage4Cell1Orbit16, stage4Cell4Orbit16, stage4Cell5Orbit16, stage4Cell6Orbit16, stage4Cell7Orbit16, stage4Cell8Orbit16, stage4Cell10Orbit16, stage4Cell11Orbit16, stage4Cell12Orbit16, stage4Cell14Orbit16, stage4Cell15Orbit16, stage4Cell16Orbit16, stage4Cell17Orbit16, stage4Cell18Orbit16, stage4Cell19Orbit16, stage4Cell20Orbit16, stage4Cell22Orbit16, stage4Cell23Orbit16, stage4Cell24Orbit16, stage4Cell25Orbit16, stage4Cell26Orbit16]
  ring
