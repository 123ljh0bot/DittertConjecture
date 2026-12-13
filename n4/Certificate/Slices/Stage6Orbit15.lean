import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit15_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit15 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit15 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit15 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit15 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit15 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit15, stage5Orbit15, stage5Cell0Orbit15, stage5Cell1Orbit15, stage5Cell2Orbit15, stage5Cell3Orbit15, stage5Cell4Orbit15, stage5Cell5Orbit15, stage5Cell6Orbit15, stage5Cell7Orbit15, stage5Cell8Orbit15, stage5Cell9Orbit15, stage5Cell10Orbit15, stage5Cell11Orbit15, stage5Cell12Orbit15, stage5Cell13Orbit15, stage5Cell14Orbit15, stage5Cell15Orbit15, stage5Cell16Orbit15, stage5Cell17Orbit15, stage5Cell18Orbit15, stage5Cell19Orbit15, stage5Cell20Orbit15, stage5Cell21Orbit15, stage5Cell22Orbit15, stage5Cell23Orbit15, stage5Cell24Orbit15, stage5Cell25Orbit15, stage5Cell26Orbit15, stage5Cell27Orbit15, stage5Cell28Orbit15, stage6Cell0Orbit15, stage6Cell1Orbit15, stage6Cell2Orbit15, stage6Cell3Orbit15, stage6Cell4Orbit15, stage6Cell5Orbit15, stage6Cell6Orbit15, stage6Cell7Orbit15, stage6Cell8Orbit15, stage6Cell9Orbit15, stage6Cell10Orbit15, stage6Cell11Orbit15, stage6Cell12Orbit15, stage6Cell13Orbit15, stage6Cell14Orbit15, stage6Cell15Orbit15, stage6Cell16Orbit15, stage6Cell17Orbit15, stage6Cell18Orbit15, stage6Cell19Orbit15, stage6Cell20Orbit15, stage6Cell21Orbit15, stage6Cell22Orbit15, stage6Cell24Orbit15, stage6Cell25Orbit15, stage6Cell26Orbit15, stage6Cell27Orbit15, stage6Cell28Orbit15]
  ring
