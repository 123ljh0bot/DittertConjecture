import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit16_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit16 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit16 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit16 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit16, stage0Orbit16, stage0Cell0Orbit16, stage0Cell1Orbit16, stage0Cell3Orbit16, stage0Cell4Orbit16, stage0Cell5Orbit16, stage0Cell6Orbit16, stage0Cell7Orbit16, stage0Cell8Orbit16, stage0Cell9Orbit16, stage0Cell10Orbit16, stage0Cell11Orbit16, stage0Cell12Orbit16, stage0Cell13Orbit16, stage0Cell14Orbit16, stage0Cell15Orbit16, stage0Cell16Orbit16, stage0Cell17Orbit16, stage0Cell18Orbit16, stage0Cell19Orbit16, stage1Cell0Orbit16, stage1Cell1Orbit16, stage1Cell3Orbit16, stage1Cell4Orbit16, stage1Cell5Orbit16, stage1Cell6Orbit16, stage1Cell8Orbit16, stage1Cell9Orbit16, stage1Cell11Orbit16, stage1Cell12Orbit16, stage1Cell14Orbit16, stage1Cell15Orbit16, stage1Cell16Orbit16, stage1Cell17Orbit16, stage1Cell18Orbit16, stage1Cell19Orbit16, stage1Cell20Orbit16]
  ring
