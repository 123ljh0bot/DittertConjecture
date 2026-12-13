import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit2_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit2 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit2 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit2, stage0Orbit2, stage0Cell0Orbit2, stage0Cell1Orbit2, stage0Cell2Orbit2, stage0Cell3Orbit2, stage0Cell4Orbit2, stage0Cell5Orbit2, stage0Cell7Orbit2, stage0Cell8Orbit2, stage0Cell10Orbit2, stage0Cell12Orbit2, stage0Cell14Orbit2, stage0Cell15Orbit2, stage0Cell16Orbit2, stage0Cell17Orbit2, stage0Cell20Orbit2, stage0Cell21Orbit2, stage1Cell0Orbit2, stage1Cell1Orbit2, stage1Cell2Orbit2, stage1Cell3Orbit2, stage1Cell4Orbit2, stage1Cell5Orbit2, stage1Cell6Orbit2, stage1Cell7Orbit2, stage1Cell8Orbit2, stage1Cell10Orbit2, stage1Cell13Orbit2, stage1Cell15Orbit2, stage1Cell16Orbit2, stage1Cell17Orbit2, stage1Cell19Orbit2, stage1Cell21Orbit2, stage1Cell22Orbit2]
  ring
