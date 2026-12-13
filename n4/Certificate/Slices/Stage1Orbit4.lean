import Certificate.Slices.Stage0View
import Certificate.Slices.Stage1View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage1_orbit4_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage1Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Orbit4 (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage0Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 2 := by
  dsimp only [stage1Orbit4, stage0Orbit4, stage0Cell0Orbit4, stage0Cell1Orbit4, stage0Cell2Orbit4, stage0Cell4Orbit4, stage0Cell5Orbit4, stage0Cell6Orbit4, stage0Cell7Orbit4, stage0Cell8Orbit4, stage0Cell9Orbit4, stage0Cell15Orbit4, stage0Cell16Orbit4, stage0Cell17Orbit4, stage0Cell19Orbit4, stage0Cell20Orbit4, stage0Cell21Orbit4, stage1Cell0Orbit4, stage1Cell1Orbit4, stage1Cell2Orbit4, stage1Cell4Orbit4, stage1Cell5Orbit4, stage1Cell6Orbit4, stage1Cell7Orbit4, stage1Cell8Orbit4, stage1Cell10Orbit4, stage1Cell16Orbit4, stage1Cell17Orbit4, stage1Cell18Orbit4, stage1Cell19Orbit4, stage1Cell20Orbit4, stage1Cell21Orbit4, stage1Cell22Orbit4]
  ring
