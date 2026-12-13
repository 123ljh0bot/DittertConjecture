import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit17_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit17 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit17 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit17 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit17 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit17 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit17, stage5Orbit17, stage5Cell2Orbit17, stage5Cell3Orbit17, stage5Cell4Orbit17, stage5Cell5Orbit17, stage5Cell6Orbit17, stage5Cell8Orbit17, stage5Cell9Orbit17, stage5Cell10Orbit17, stage5Cell11Orbit17, stage5Cell12Orbit17, stage5Cell13Orbit17, stage5Cell14Orbit17, stage5Cell15Orbit17, stage5Cell16Orbit17, stage5Cell17Orbit17, stage5Cell18Orbit17, stage5Cell19Orbit17, stage5Cell20Orbit17, stage5Cell21Orbit17, stage5Cell22Orbit17, stage5Cell23Orbit17, stage5Cell24Orbit17, stage5Cell25Orbit17, stage5Cell26Orbit17, stage5Cell27Orbit17, stage5Cell28Orbit17, stage6Cell2Orbit17, stage6Cell3Orbit17, stage6Cell4Orbit17, stage6Cell5Orbit17, stage6Cell6Orbit17, stage6Cell7Orbit17, stage6Cell8Orbit17, stage6Cell9Orbit17, stage6Cell10Orbit17, stage6Cell11Orbit17, stage6Cell12Orbit17, stage6Cell13Orbit17, stage6Cell14Orbit17, stage6Cell15Orbit17, stage6Cell16Orbit17, stage6Cell17Orbit17, stage6Cell18Orbit17, stage6Cell19Orbit17, stage6Cell20Orbit17, stage6Cell21Orbit17, stage6Cell22Orbit17, stage6Cell24Orbit17, stage6Cell25Orbit17, stage6Cell26Orbit17, stage6Cell27Orbit17, stage6Cell28Orbit17]
  ring
