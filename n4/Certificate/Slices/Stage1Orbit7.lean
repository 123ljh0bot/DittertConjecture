import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit7_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit7 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit7 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit7, stage0Orbit7, stage0Cell0Orbit7, stage0Cell1Orbit7, stage0Cell2Orbit7, stage0Cell3Orbit7, stage0Cell4Orbit7, stage0Cell5Orbit7, stage0Cell6Orbit7, stage0Cell7Orbit7, stage0Cell8Orbit7, stage0Cell9Orbit7, stage0Cell10Orbit7, stage0Cell11Orbit7, stage0Cell12Orbit7, stage0Cell13Orbit7, stage0Cell14Orbit7, stage0Cell15Orbit7, stage0Cell16Orbit7, stage0Cell17Orbit7, stage0Cell18Orbit7, stage0Cell19Orbit7, stage0Cell20Orbit7, stage1Cell0Orbit7, stage1Cell1Orbit7, stage1Cell2Orbit7, stage1Cell3Orbit7, stage1Cell4Orbit7, stage1Cell5Orbit7, stage1Cell6Orbit7, stage1Cell7Orbit7, stage1Cell8Orbit7, stage1Cell9Orbit7, stage1Cell10Orbit7, stage1Cell11Orbit7, stage1Cell12Orbit7, stage1Cell13Orbit7, stage1Cell14Orbit7, stage1Cell15Orbit7, stage1Cell16Orbit7, stage1Cell17Orbit7, stage1Cell18Orbit7, stage1Cell19Orbit7, stage1Cell20Orbit7, stage1Cell21Orbit7, stage1Cell22Orbit7]
  ring
