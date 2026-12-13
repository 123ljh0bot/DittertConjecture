import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit3_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit3 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit3 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit3 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit3, stage1Orbit3, stage1Cell0Orbit3, stage1Cell1Orbit3, stage1Cell2Orbit3, stage1Cell3Orbit3, stage1Cell5Orbit3, stage1Cell7Orbit3, stage1Cell10Orbit3, stage1Cell13Orbit3, stage1Cell16Orbit3, stage1Cell21Orbit3, stage1Cell22Orbit3, stage2Cell0Orbit3, stage2Cell1Orbit3, stage2Cell2Orbit3, stage2Cell4Orbit3, stage2Cell5Orbit3, stage2Cell7Orbit3, stage2Cell10Orbit3, stage2Cell14Orbit3, stage2Cell17Orbit3, stage2Cell22Orbit3, stage2Cell23Orbit3]
  ring
