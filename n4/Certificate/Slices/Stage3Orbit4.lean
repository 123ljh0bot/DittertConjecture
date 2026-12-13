import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit4_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit4 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit4 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit4, stage2Orbit4, stage2Cell0Orbit4, stage2Cell1Orbit4, stage2Cell2Orbit4, stage2Cell5Orbit4, stage2Cell6Orbit4, stage2Cell7Orbit4, stage2Cell8Orbit4, stage2Cell9Orbit4, stage2Cell10Orbit4, stage2Cell17Orbit4, stage2Cell18Orbit4, stage2Cell19Orbit4, stage2Cell20Orbit4, stage2Cell21Orbit4, stage2Cell22Orbit4, stage2Cell23Orbit4, stage3Cell0Orbit4, stage3Cell1Orbit4, stage3Cell2Orbit4, stage3Cell5Orbit4, stage3Cell6Orbit4, stage3Cell7Orbit4, stage3Cell8Orbit4, stage3Cell9Orbit4, stage3Cell10Orbit4, stage3Cell11Orbit4, stage3Cell17Orbit4, stage3Cell18Orbit4, stage3Cell19Orbit4, stage3Cell20Orbit4, stage3Cell22Orbit4, stage3Cell23Orbit4, stage3Cell24Orbit4]
  ring
