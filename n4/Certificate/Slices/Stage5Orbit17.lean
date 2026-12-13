import Certificate.Slices.Stage4View
import Certificate.Slices.Stage5View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_orbit17_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage5Orbit17 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage4Orbit17 (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) + stage4Orbit17 (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) + stage4Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage5Orbit17, stage4Orbit17, stage4Cell2Orbit17, stage4Cell3Orbit17, stage4Cell4Orbit17, stage4Cell5Orbit17, stage4Cell6Orbit17, stage4Cell7Orbit17, stage4Cell8Orbit17, stage4Cell9Orbit17, stage4Cell10Orbit17, stage4Cell11Orbit17, stage4Cell12Orbit17, stage4Cell13Orbit17, stage4Cell14Orbit17, stage4Cell15Orbit17, stage4Cell16Orbit17, stage4Cell17Orbit17, stage4Cell18Orbit17, stage4Cell19Orbit17, stage4Cell20Orbit17, stage4Cell22Orbit17, stage4Cell23Orbit17, stage4Cell24Orbit17, stage4Cell25Orbit17, stage4Cell26Orbit17, stage5Cell2Orbit17, stage5Cell3Orbit17, stage5Cell4Orbit17, stage5Cell5Orbit17, stage5Cell6Orbit17, stage5Cell8Orbit17, stage5Cell9Orbit17, stage5Cell10Orbit17, stage5Cell11Orbit17, stage5Cell12Orbit17, stage5Cell13Orbit17, stage5Cell14Orbit17, stage5Cell15Orbit17, stage5Cell16Orbit17, stage5Cell17Orbit17, stage5Cell18Orbit17, stage5Cell19Orbit17, stage5Cell20Orbit17, stage5Cell21Orbit17, stage5Cell22Orbit17, stage5Cell23Orbit17, stage5Cell24Orbit17, stage5Cell25Orbit17, stage5Cell26Orbit17, stage5Cell27Orbit17, stage5Cell28Orbit17]
  ring
