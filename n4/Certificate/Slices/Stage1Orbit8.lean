import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit8_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit8 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit8 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit8, stage0Orbit8, stage0Cell0Orbit8, stage0Cell1Orbit8, stage0Cell2Orbit8, stage0Cell3Orbit8, stage0Cell4Orbit8, stage0Cell7Orbit8, stage0Cell10Orbit8, stage0Cell11Orbit8, stage0Cell12Orbit8, stage0Cell13Orbit8, stage0Cell14Orbit8, stage0Cell15Orbit8, stage0Cell17Orbit8, stage0Cell21Orbit8, stage1Cell0Orbit8, stage1Cell1Orbit8, stage1Cell2Orbit8, stage1Cell3Orbit8, stage1Cell4Orbit8, stage1Cell5Orbit8, stage1Cell7Orbit8, stage1Cell10Orbit8, stage1Cell11Orbit8, stage1Cell12Orbit8, stage1Cell13Orbit8, stage1Cell14Orbit8, stage1Cell15Orbit8, stage1Cell16Orbit8, stage1Cell17Orbit8, stage1Cell18Orbit8, stage1Cell22Orbit8]
  ring
