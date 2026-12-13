import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit18_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit18 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit18 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit18 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit18 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit18 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit18, stage5Orbit18, stage5Cell2Orbit18, stage5Cell3Orbit18, stage5Cell4Orbit18, stage5Cell5Orbit18, stage5Cell6Orbit18, stage5Cell7Orbit18, stage5Cell8Orbit18, stage5Cell9Orbit18, stage5Cell10Orbit18, stage5Cell11Orbit18, stage5Cell12Orbit18, stage5Cell13Orbit18, stage5Cell14Orbit18, stage5Cell15Orbit18, stage5Cell16Orbit18, stage5Cell17Orbit18, stage5Cell18Orbit18, stage5Cell19Orbit18, stage5Cell20Orbit18, stage5Cell21Orbit18, stage5Cell22Orbit18, stage5Cell23Orbit18, stage5Cell24Orbit18, stage5Cell25Orbit18, stage5Cell26Orbit18, stage5Cell27Orbit18, stage5Cell28Orbit18, stage6Cell2Orbit18, stage6Cell3Orbit18, stage6Cell4Orbit18, stage6Cell5Orbit18, stage6Cell6Orbit18, stage6Cell7Orbit18, stage6Cell8Orbit18, stage6Cell9Orbit18, stage6Cell10Orbit18, stage6Cell11Orbit18, stage6Cell12Orbit18, stage6Cell13Orbit18, stage6Cell14Orbit18, stage6Cell15Orbit18, stage6Cell16Orbit18, stage6Cell17Orbit18, stage6Cell18Orbit18, stage6Cell19Orbit18, stage6Cell20Orbit18, stage6Cell21Orbit18, stage6Cell22Orbit18, stage6Cell24Orbit18, stage6Cell25Orbit18, stage6Cell26Orbit18, stage6Cell27Orbit18, stage6Cell28Orbit18]
  ring
