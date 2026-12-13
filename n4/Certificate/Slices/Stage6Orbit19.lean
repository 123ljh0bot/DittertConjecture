import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit19_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit19 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit19 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit19 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit19 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit19 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit19, stage5Orbit19, stage5Cell2Orbit19, stage5Cell3Orbit19, stage5Cell4Orbit19, stage5Cell5Orbit19, stage5Cell6Orbit19, stage5Cell7Orbit19, stage5Cell8Orbit19, stage5Cell9Orbit19, stage5Cell10Orbit19, stage5Cell11Orbit19, stage5Cell12Orbit19, stage5Cell13Orbit19, stage5Cell14Orbit19, stage5Cell15Orbit19, stage5Cell16Orbit19, stage5Cell17Orbit19, stage5Cell18Orbit19, stage5Cell19Orbit19, stage5Cell20Orbit19, stage5Cell21Orbit19, stage5Cell22Orbit19, stage5Cell23Orbit19, stage5Cell24Orbit19, stage5Cell25Orbit19, stage5Cell28Orbit19, stage5Cell29Orbit19, stage6Cell2Orbit19, stage6Cell3Orbit19, stage6Cell4Orbit19, stage6Cell5Orbit19, stage6Cell6Orbit19, stage6Cell7Orbit19, stage6Cell8Orbit19, stage6Cell10Orbit19, stage6Cell11Orbit19, stage6Cell12Orbit19, stage6Cell13Orbit19, stage6Cell14Orbit19, stage6Cell15Orbit19, stage6Cell16Orbit19, stage6Cell17Orbit19, stage6Cell18Orbit19, stage6Cell19Orbit19, stage6Cell20Orbit19, stage6Cell21Orbit19, stage6Cell23Orbit19, stage6Cell24Orbit19, stage6Cell25Orbit19, stage6Cell26Orbit19, stage6Cell29Orbit19]
  ring
