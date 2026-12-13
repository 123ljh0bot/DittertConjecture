import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit3_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit3 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit3 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit3, stage0Orbit3, stage0Cell0Orbit3, stage0Cell1Orbit3, stage0Cell2Orbit3, stage0Cell3Orbit3, stage0Cell4Orbit3, stage0Cell6Orbit3, stage0Cell9Orbit3, stage0Cell12Orbit3, stage0Cell15Orbit3, stage0Cell20Orbit3, stage0Cell21Orbit3, stage1Cell0Orbit3, stage1Cell1Orbit3, stage1Cell2Orbit3, stage1Cell3Orbit3, stage1Cell5Orbit3, stage1Cell7Orbit3, stage1Cell10Orbit3, stage1Cell13Orbit3, stage1Cell16Orbit3, stage1Cell21Orbit3, stage1Cell22Orbit3]
  ring
