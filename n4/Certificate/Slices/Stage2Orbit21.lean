import Certificate.Slices.Stage1View
import Certificate.Slices.Stage2View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage2_orbit21_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage2Orbit21 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage1Orbit21 (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) + stage1Orbit21 (x0) (x1) (x2) (x3) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) + stage1Orbit21 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 3 := by
  dsimp only [stage2Orbit21, stage1Orbit21, stage1Cell8Orbit21, stage1Cell9Orbit21, stage1Cell11Orbit21, stage1Cell12Orbit21, stage1Cell14Orbit21, stage1Cell17Orbit21, stage1Cell18Orbit21, stage2Cell9Orbit21, stage2Cell10Orbit21, stage2Cell11Orbit21, stage2Cell12Orbit21, stage2Cell14Orbit21, stage2Cell15Orbit21, stage2Cell18Orbit21, stage2Cell19Orbit21]
  ring
