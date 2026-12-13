import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit14_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit14 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit14 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit14 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit14 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit14, stage1Orbit14, stage1Cell0Orbit14, stage1Cell1Orbit14, stage1Cell3Orbit14, stage1Cell4Orbit14, stage1Cell5Orbit14, stage1Cell6Orbit14, stage1Cell12Orbit14, stage1Cell15Orbit14, stage1Cell16Orbit14, stage1Cell19Orbit14, stage1Cell20Orbit14, stage1Cell21Orbit14, stage2Cell0Orbit14, stage2Cell1Orbit14, stage2Cell3Orbit14, stage2Cell4Orbit14, stage2Cell5Orbit14, stage2Cell6Orbit14, stage2Cell7Orbit14, stage2Cell13Orbit14, stage2Cell16Orbit14, stage2Cell17Orbit14, stage2Cell20Orbit14, stage2Cell21Orbit14, stage2Cell22Orbit14]
  ring
