import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit7 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit7 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit7 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit7, stage5Orbit7, stage5Cell0Orbit7, stage5Cell1Orbit7, stage5Cell2Orbit7, stage5Cell3Orbit7, stage5Cell4Orbit7, stage5Cell5Orbit7, stage5Cell6Orbit7, stage5Cell7Orbit7, stage5Cell8Orbit7, stage5Cell9Orbit7, stage5Cell10Orbit7, stage5Cell11Orbit7, stage5Cell12Orbit7, stage5Cell13Orbit7, stage5Cell14Orbit7, stage5Cell15Orbit7, stage5Cell16Orbit7, stage5Cell17Orbit7, stage5Cell18Orbit7, stage5Cell19Orbit7, stage5Cell20Orbit7, stage5Cell21Orbit7, stage5Cell22Orbit7, stage5Cell23Orbit7, stage5Cell24Orbit7, stage5Cell26Orbit7, stage5Cell27Orbit7, stage5Cell28Orbit7, stage5Cell29Orbit7, stage6Cell0Orbit7, stage6Cell1Orbit7, stage6Cell2Orbit7, stage6Cell3Orbit7, stage6Cell4Orbit7, stage6Cell5Orbit7, stage6Cell6Orbit7, stage6Cell7Orbit7, stage6Cell8Orbit7, stage6Cell9Orbit7, stage6Cell10Orbit7, stage6Cell11Orbit7, stage6Cell12Orbit7, stage6Cell13Orbit7, stage6Cell14Orbit7, stage6Cell15Orbit7, stage6Cell16Orbit7, stage6Cell17Orbit7, stage6Cell18Orbit7, stage6Cell19Orbit7, stage6Cell20Orbit7, stage6Cell21Orbit7, stage6Cell22Orbit7, stage6Cell23Orbit7, stage6Cell24Orbit7, stage6Cell26Orbit7, stage6Cell27Orbit7, stage6Cell28Orbit7, stage6Cell29Orbit7, stage6Cell30Orbit7]
  ring
