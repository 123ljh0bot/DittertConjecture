import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit12_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit12 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit12 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit12 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit12, stage6Orbit12, stage6Cell0Orbit12, stage6Cell1Orbit12, stage6Cell2Orbit12, stage6Cell3Orbit12, stage6Cell5Orbit12, stage6Cell7Orbit12, stage6Cell10Orbit12, stage6Cell13Orbit12, stage6Cell14Orbit12, stage6Cell17Orbit12, stage6Cell18Orbit12, stage6Cell22Orbit12, stage6Cell23Orbit12, stage6Cell29Orbit12, stage7Cell0Orbit12, stage7Cell1Orbit12, stage7Cell2Orbit12, stage7Cell3Orbit12, stage7Cell5Orbit12, stage7Cell7Orbit12, stage7Cell10Orbit12, stage7Cell13Orbit12, stage7Cell14Orbit12, stage7Cell17Orbit12, stage7Cell18Orbit12, stage7Cell22Orbit12, stage7Cell23Orbit12, stage7Cell29Orbit12]
  ring
