import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit11_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit11 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit11 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit11 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit11 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit11 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit11, stage5Orbit11, stage5Cell0Orbit11, stage5Cell1Orbit11, stage5Cell2Orbit11, stage5Cell3Orbit11, stage5Cell4Orbit11, stage5Cell5Orbit11, stage5Cell6Orbit11, stage5Cell7Orbit11, stage5Cell8Orbit11, stage5Cell9Orbit11, stage5Cell10Orbit11, stage5Cell11Orbit11, stage5Cell12Orbit11, stage5Cell13Orbit11, stage5Cell14Orbit11, stage5Cell15Orbit11, stage5Cell16Orbit11, stage5Cell18Orbit11, stage5Cell19Orbit11, stage5Cell20Orbit11, stage5Cell22Orbit11, stage5Cell23Orbit11, stage5Cell24Orbit11, stage5Cell25Orbit11, stage5Cell27Orbit11, stage5Cell28Orbit11, stage6Cell0Orbit11, stage6Cell1Orbit11, stage6Cell2Orbit11, stage6Cell3Orbit11, stage6Cell4Orbit11, stage6Cell5Orbit11, stage6Cell6Orbit11, stage6Cell7Orbit11, stage6Cell8Orbit11, stage6Cell9Orbit11, stage6Cell10Orbit11, stage6Cell11Orbit11, stage6Cell12Orbit11, stage6Cell13Orbit11, stage6Cell14Orbit11, stage6Cell15Orbit11, stage6Cell16Orbit11, stage6Cell18Orbit11, stage6Cell19Orbit11, stage6Cell20Orbit11, stage6Cell21Orbit11, stage6Cell22Orbit11, stage6Cell23Orbit11, stage6Cell24Orbit11, stage6Cell25Orbit11, stage6Cell26Orbit11, stage6Cell28Orbit11, stage6Cell29Orbit11]
  ring
