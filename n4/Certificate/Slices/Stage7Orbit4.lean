import Certificate.Slices.Stage6View
import Certificate.Slices.Stage7View
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_orbit4_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage7Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Orbit4 (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) + stage6Orbit4 (x0) (x4) (x8) (x12) (x1) (x5) (x9) (x13) (x2) (x6) (x10) (x14) (x3) (x7) (x11) (x15)) / 2 := by
  dsimp only [stage7Orbit4, stage6Orbit4, stage6Cell0Orbit4, stage6Cell1Orbit4, stage6Cell2Orbit4, stage6Cell3Orbit4, stage6Cell4Orbit4, stage6Cell5Orbit4, stage6Cell6Orbit4, stage6Cell7Orbit4, stage6Cell8Orbit4, stage6Cell9Orbit4, stage6Cell10Orbit4, stage6Cell11Orbit4, stage6Cell13Orbit4, stage6Cell14Orbit4, stage6Cell15Orbit4, stage6Cell17Orbit4, stage6Cell18Orbit4, stage6Cell19Orbit4, stage6Cell20Orbit4, stage6Cell22Orbit4, stage6Cell23Orbit4, stage6Cell24Orbit4, stage6Cell26Orbit4, stage6Cell28Orbit4, stage6Cell29Orbit4, stage6Cell30Orbit4, stage7Cell0Orbit4, stage7Cell1Orbit4, stage7Cell2Orbit4, stage7Cell3Orbit4, stage7Cell4Orbit4, stage7Cell5Orbit4, stage7Cell6Orbit4, stage7Cell7Orbit4, stage7Cell8Orbit4, stage7Cell9Orbit4, stage7Cell10Orbit4, stage7Cell11Orbit4, stage7Cell13Orbit4, stage7Cell14Orbit4, stage7Cell15Orbit4, stage7Cell17Orbit4, stage7Cell18Orbit4, stage7Cell19Orbit4, stage7Cell20Orbit4, stage7Cell22Orbit4, stage7Cell23Orbit4, stage7Cell24Orbit4, stage7Cell26Orbit4, stage7Cell28Orbit4, stage7Cell29Orbit4, stage7Cell30Orbit4]
  ring
