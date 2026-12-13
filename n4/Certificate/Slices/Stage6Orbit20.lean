import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit20_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit20 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit20 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit20 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit20 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit20 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit20, stage5Orbit20, stage5Cell2Orbit20, stage5Cell3Orbit20, stage5Cell4Orbit20, stage5Cell5Orbit20, stage5Cell6Orbit20, stage5Cell7Orbit20, stage5Cell8Orbit20, stage5Cell9Orbit20, stage5Cell10Orbit20, stage5Cell11Orbit20, stage5Cell12Orbit20, stage5Cell13Orbit20, stage5Cell14Orbit20, stage5Cell15Orbit20, stage5Cell16Orbit20, stage5Cell17Orbit20, stage5Cell18Orbit20, stage5Cell19Orbit20, stage5Cell20Orbit20, stage5Cell21Orbit20, stage5Cell22Orbit20, stage5Cell23Orbit20, stage5Cell24Orbit20, stage5Cell25Orbit20, stage5Cell26Orbit20, stage5Cell27Orbit20, stage5Cell28Orbit20, stage6Cell2Orbit20, stage6Cell3Orbit20, stage6Cell4Orbit20, stage6Cell5Orbit20, stage6Cell6Orbit20, stage6Cell7Orbit20, stage6Cell8Orbit20, stage6Cell9Orbit20, stage6Cell11Orbit20, stage6Cell12Orbit20, stage6Cell13Orbit20, stage6Cell14Orbit20, stage6Cell15Orbit20, stage6Cell16Orbit20, stage6Cell17Orbit20, stage6Cell18Orbit20, stage6Cell19Orbit20, stage6Cell20Orbit20, stage6Cell21Orbit20, stage6Cell22Orbit20, stage6Cell24Orbit20, stage6Cell25Orbit20, stage6Cell26Orbit20, stage6Cell27Orbit20, stage6Cell28Orbit20]
  ring
