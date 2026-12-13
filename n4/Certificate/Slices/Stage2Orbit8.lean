import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit8 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit8 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit8, stage1Orbit8, stage1Cell0Orbit8, stage1Cell1Orbit8, stage1Cell2Orbit8, stage1Cell3Orbit8, stage1Cell4Orbit8, stage1Cell5Orbit8, stage1Cell7Orbit8, stage1Cell10Orbit8, stage1Cell11Orbit8, stage1Cell12Orbit8, stage1Cell13Orbit8, stage1Cell14Orbit8, stage1Cell15Orbit8, stage1Cell16Orbit8, stage1Cell17Orbit8, stage1Cell18Orbit8, stage1Cell22Orbit8, stage2Cell0Orbit8, stage2Cell1Orbit8, stage2Cell2Orbit8, stage2Cell3Orbit8, stage2Cell4Orbit8, stage2Cell5Orbit8, stage2Cell7Orbit8, stage2Cell8Orbit8, stage2Cell10Orbit8, stage2Cell11Orbit8, stage2Cell12Orbit8, stage2Cell13Orbit8, stage2Cell14Orbit8, stage2Cell15Orbit8, stage2Cell16Orbit8, stage2Cell17Orbit8, stage2Cell18Orbit8, stage2Cell19Orbit8, stage2Cell23Orbit8]
  ring
