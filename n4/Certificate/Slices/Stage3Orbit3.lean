import Certificate.Slices.Stage2View
import Certificate.Slices.Stage3View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_orbit3_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage2Orbit3 (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) + stage2Orbit3 (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) + stage2Orbit3 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) + stage2Orbit3 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage3Orbit3, stage2Orbit3, stage2Cell0Orbit3, stage2Cell1Orbit3, stage2Cell2Orbit3, stage2Cell4Orbit3, stage2Cell5Orbit3, stage2Cell7Orbit3, stage2Cell10Orbit3, stage2Cell14Orbit3, stage2Cell17Orbit3, stage2Cell22Orbit3, stage2Cell23Orbit3, stage3Cell0Orbit3, stage3Cell1Orbit3, stage3Cell2Orbit3, stage3Cell4Orbit3, stage3Cell5Orbit3, stage3Cell7Orbit3, stage3Cell8Orbit3, stage3Cell10Orbit3, stage3Cell11Orbit3, stage3Cell14Orbit3, stage3Cell18Orbit3, stage3Cell23Orbit3, stage3Cell24Orbit3]
  ring
