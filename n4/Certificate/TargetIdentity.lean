import Certificate.Stage7Data
import Certificate.TargetData
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem certificate_identity (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    homogeneous x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = stage7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 := by
  dsimp only [homogeneous, scalarPhi, scalarPermanent, stage7, stage7Group0, stage7Group1, stage7Part0, stage7Part1, stage7Part2, stage7Part3, stage7Part4, stage7Part5, stage7Part6, stage7Part7, stage7Part8, stage7Part9, stage7Part10, stage7Part11, stage7Part12, stage7Part13, stage7Part14, stage7Part15, stage7Part16, stage7Part17, stage7Part18, stage7Part19, stage7Part20, stage7Part21, stage7Part22, stage7Part23, stage7Part24, stage7Part25, stage7Part26, stage7Part27, stage7Part28, stage7Part29, stage7Part30]
  ring

