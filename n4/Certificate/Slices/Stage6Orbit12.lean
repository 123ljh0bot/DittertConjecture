import Certificate.Slices.Stage5View
import Certificate.Slices.Stage6View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_orbit12_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Orbit12 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage5Orbit12 (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) + stage5Orbit12 (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) + stage5Orbit12 (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) + stage5Orbit12 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15)) / 4 := by
  dsimp only [stage6Orbit12, stage5Orbit12, stage5Cell0Orbit12, stage5Cell1Orbit12, stage5Cell2Orbit12, stage5Cell3Orbit12, stage5Cell5Orbit12, stage5Cell7Orbit12, stage5Cell9Orbit12, stage5Cell10Orbit12, stage5Cell13Orbit12, stage5Cell17Orbit12, stage5Cell18Orbit12, stage5Cell22Orbit12, stage5Cell23Orbit12, stage5Cell28Orbit12, stage5Cell29Orbit12, stage6Cell0Orbit12, stage6Cell1Orbit12, stage6Cell2Orbit12, stage6Cell3Orbit12, stage6Cell5Orbit12, stage6Cell7Orbit12, stage6Cell10Orbit12, stage6Cell13Orbit12, stage6Cell14Orbit12, stage6Cell17Orbit12, stage6Cell18Orbit12, stage6Cell22Orbit12, stage6Cell23Orbit12, stage6Cell29Orbit12]
  ring
