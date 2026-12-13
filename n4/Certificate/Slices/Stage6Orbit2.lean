import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit2 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit2 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit2 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit2, stage5Orbit2, stage5Cell0Orbit2, stage5Cell1Orbit2, stage5Cell2Orbit2, stage5Cell3Orbit2, stage5Cell4Orbit2, stage5Cell5Orbit2, stage5Cell6Orbit2, stage5Cell7Orbit2, stage5Cell8Orbit2, stage5Cell9Orbit2, stage5Cell10Orbit2, stage5Cell11Orbit2, stage5Cell13Orbit2, stage5Cell14Orbit2, stage5Cell15Orbit2, stage5Cell17Orbit2, stage5Cell18Orbit2, stage5Cell20Orbit2, stage5Cell21Orbit2, stage5Cell22Orbit2, stage5Cell23Orbit2, stage5Cell24Orbit2, stage5Cell26Orbit2, stage5Cell27Orbit2, stage5Cell28Orbit2, stage5Cell29Orbit2, stage6Cell0Orbit2, stage6Cell1Orbit2, stage6Cell2Orbit2, stage6Cell3Orbit2, stage6Cell4Orbit2, stage6Cell5Orbit2, stage6Cell6Orbit2, stage6Cell7Orbit2, stage6Cell8Orbit2, stage6Cell9Orbit2, stage6Cell10Orbit2, stage6Cell11Orbit2, stage6Cell14Orbit2, stage6Cell15Orbit2, stage6Cell17Orbit2, stage6Cell18Orbit2, stage6Cell19Orbit2, stage6Cell20Orbit2, stage6Cell22Orbit2, stage6Cell23Orbit2, stage6Cell24Orbit2, stage6Cell26Orbit2, stage6Cell27Orbit2, stage6Cell28Orbit2, stage6Cell29Orbit2, stage6Cell30Orbit2]
  ring
