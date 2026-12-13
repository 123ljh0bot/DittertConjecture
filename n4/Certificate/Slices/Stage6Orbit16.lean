import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit16 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit16 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit16 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit16, stage5Orbit16, stage5Cell0Orbit16, stage5Cell1Orbit16, stage5Cell2Orbit16, stage5Cell4Orbit16, stage5Cell6Orbit16, stage5Cell8Orbit16, stage5Cell9Orbit16, stage5Cell11Orbit16, stage5Cell12Orbit16, stage5Cell15Orbit16, stage5Cell16Orbit16, stage5Cell17Orbit16, stage5Cell19Orbit16, stage5Cell20Orbit16, stage5Cell21Orbit16, stage5Cell22Orbit16, stage5Cell24Orbit16, stage5Cell25Orbit16, stage5Cell26Orbit16, stage5Cell27Orbit16, stage5Cell28Orbit16, stage6Cell0Orbit16, stage6Cell1Orbit16, stage6Cell2Orbit16, stage6Cell4Orbit16, stage6Cell5Orbit16, stage6Cell6Orbit16, stage6Cell7Orbit16, stage6Cell8Orbit16, stage6Cell9Orbit16, stage6Cell11Orbit16, stage6Cell12Orbit16, stage6Cell13Orbit16, stage6Cell15Orbit16, stage6Cell16Orbit16, stage6Cell17Orbit16, stage6Cell19Orbit16, stage6Cell20Orbit16, stage6Cell21Orbit16, stage6Cell22Orbit16, stage6Cell24Orbit16, stage6Cell25Orbit16, stage6Cell26Orbit16, stage6Cell27Orbit16, stage6Cell28Orbit16]
  ring
