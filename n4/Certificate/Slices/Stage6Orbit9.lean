import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit9_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit9 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit9 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit9 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit9 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit9 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit9, stage5Orbit9, stage5Cell0Orbit9, stage5Cell1Orbit9, stage5Cell2Orbit9, stage5Cell3Orbit9, stage5Cell4Orbit9, stage5Cell5Orbit9, stage5Cell6Orbit9, stage5Cell7Orbit9, stage5Cell8Orbit9, stage5Cell9Orbit9, stage5Cell10Orbit9, stage5Cell11Orbit9, stage5Cell12Orbit9, stage5Cell13Orbit9, stage5Cell14Orbit9, stage5Cell15Orbit9, stage5Cell16Orbit9, stage5Cell17Orbit9, stage5Cell18Orbit9, stage5Cell19Orbit9, stage5Cell20Orbit9, stage5Cell21Orbit9, stage5Cell22Orbit9, stage5Cell23Orbit9, stage5Cell24Orbit9, stage5Cell25Orbit9, stage5Cell26Orbit9, stage5Cell27Orbit9, stage5Cell28Orbit9, stage6Cell0Orbit9, stage6Cell1Orbit9, stage6Cell2Orbit9, stage6Cell3Orbit9, stage6Cell4Orbit9, stage6Cell5Orbit9, stage6Cell6Orbit9, stage6Cell7Orbit9, stage6Cell8Orbit9, stage6Cell9Orbit9, stage6Cell10Orbit9, stage6Cell11Orbit9, stage6Cell12Orbit9, stage6Cell13Orbit9, stage6Cell14Orbit9, stage6Cell15Orbit9, stage6Cell16Orbit9, stage6Cell17Orbit9, stage6Cell18Orbit9, stage6Cell19Orbit9, stage6Cell20Orbit9, stage6Cell21Orbit9, stage6Cell22Orbit9, stage6Cell23Orbit9, stage6Cell24Orbit9, stage6Cell26Orbit9, stage6Cell27Orbit9, stage6Cell28Orbit9, stage6Cell29Orbit9]
  ring
