import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit6_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit6 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit6 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit6 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit6 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit6, stage5Orbit6, stage5Cell0Orbit6, stage5Cell1Orbit6, stage5Cell2Orbit6, stage5Cell3Orbit6, stage5Cell4Orbit6, stage5Cell5Orbit6, stage5Cell6Orbit6, stage5Cell7Orbit6, stage5Cell8Orbit6, stage5Cell9Orbit6, stage5Cell10Orbit6, stage5Cell11Orbit6, stage5Cell12Orbit6, stage5Cell13Orbit6, stage5Cell14Orbit6, stage5Cell15Orbit6, stage5Cell16Orbit6, stage5Cell17Orbit6, stage5Cell18Orbit6, stage5Cell19Orbit6, stage5Cell20Orbit6, stage5Cell21Orbit6, stage5Cell22Orbit6, stage5Cell23Orbit6, stage5Cell24Orbit6, stage5Cell26Orbit6, stage5Cell27Orbit6, stage5Cell28Orbit6, stage5Cell29Orbit6, stage6Cell0Orbit6, stage6Cell1Orbit6, stage6Cell2Orbit6, stage6Cell3Orbit6, stage6Cell4Orbit6, stage6Cell5Orbit6, stage6Cell6Orbit6, stage6Cell7Orbit6, stage6Cell8Orbit6, stage6Cell9Orbit6, stage6Cell10Orbit6, stage6Cell11Orbit6, stage6Cell12Orbit6, stage6Cell13Orbit6, stage6Cell14Orbit6, stage6Cell15Orbit6, stage6Cell16Orbit6, stage6Cell17Orbit6, stage6Cell18Orbit6, stage6Cell19Orbit6, stage6Cell20Orbit6, stage6Cell21Orbit6, stage6Cell22Orbit6, stage6Cell23Orbit6, stage6Cell24Orbit6, stage6Cell26Orbit6, stage6Cell27Orbit6, stage6Cell28Orbit6, stage6Cell29Orbit6, stage6Cell30Orbit6]
  ring
