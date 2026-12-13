import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit4_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit4 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit4 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit4, stage1Orbit4, stage1Cell0Orbit4, stage1Cell1Orbit4, stage1Cell2Orbit4, stage1Cell4Orbit4, stage1Cell5Orbit4, stage1Cell6Orbit4, stage1Cell7Orbit4, stage1Cell8Orbit4, stage1Cell10Orbit4, stage1Cell16Orbit4, stage1Cell17Orbit4, stage1Cell18Orbit4, stage1Cell19Orbit4, stage1Cell20Orbit4, stage1Cell21Orbit4, stage1Cell22Orbit4, stage2Cell0Orbit4, stage2Cell1Orbit4, stage2Cell2Orbit4, stage2Cell5Orbit4, stage2Cell6Orbit4, stage2Cell7Orbit4, stage2Cell8Orbit4, stage2Cell9Orbit4, stage2Cell10Orbit4, stage2Cell17Orbit4, stage2Cell18Orbit4, stage2Cell19Orbit4, stage2Cell20Orbit4, stage2Cell21Orbit4, stage2Cell22Orbit4, stage2Cell23Orbit4]
  ring
