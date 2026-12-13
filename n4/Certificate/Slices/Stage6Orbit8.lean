import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit8 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit8 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit8 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit8, stage5Orbit8, stage5Cell0Orbit8, stage5Cell1Orbit8, stage5Cell2Orbit8, stage5Cell3Orbit8, stage5Cell4Orbit8, stage5Cell5Orbit8, stage5Cell6Orbit8, stage5Cell7Orbit8, stage5Cell8Orbit8, stage5Cell10Orbit8, stage5Cell11Orbit8, stage5Cell12Orbit8, stage5Cell13Orbit8, stage5Cell14Orbit8, stage5Cell15Orbit8, stage5Cell16Orbit8, stage5Cell18Orbit8, stage5Cell19Orbit8, stage5Cell21Orbit8, stage5Cell23Orbit8, stage5Cell24Orbit8, stage5Cell25Orbit8, stage5Cell29Orbit8, stage6Cell0Orbit8, stage6Cell1Orbit8, stage6Cell2Orbit8, stage6Cell3Orbit8, stage6Cell4Orbit8, stage6Cell5Orbit8, stage6Cell6Orbit8, stage6Cell7Orbit8, stage6Cell8Orbit8, stage6Cell10Orbit8, stage6Cell11Orbit8, stage6Cell12Orbit8, stage6Cell13Orbit8, stage6Cell14Orbit8, stage6Cell15Orbit8, stage6Cell16Orbit8, stage6Cell17Orbit8, stage6Cell18Orbit8, stage6Cell19Orbit8, stage6Cell20Orbit8, stage6Cell21Orbit8, stage6Cell23Orbit8, stage6Cell24Orbit8, stage6Cell25Orbit8, stage6Cell26Orbit8, stage6Cell30Orbit8]
  ring
