import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit21_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit21 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit21 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit21 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit21, stage6Orbit21, stage6Cell12Orbit21, stage6Cell13Orbit21, stage6Cell15Orbit21, stage6Cell16Orbit21, stage6Cell19Orbit21, stage6Cell20Orbit21, stage6Cell24Orbit21, stage6Cell25Orbit21, stage7Cell12Orbit21, stage7Cell13Orbit21, stage7Cell15Orbit21, stage7Cell16Orbit21, stage7Cell19Orbit21, stage7Cell20Orbit21, stage7Cell24Orbit21, stage7Cell25Orbit21]
  ring
