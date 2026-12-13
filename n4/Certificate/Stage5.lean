import Certificate.Stage4
import Certificate.Stage5Identity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage5_nonneg (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ)
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4) (h5 : 0 ≤ x5) (h6 : 0 ≤ x6) (h7 : 0 ≤ x7) (h8 : 0 ≤ x8) (h9 : 0 ≤ x9) (h10 : 0 ≤ x10) (h11 : 0 ≤ x11) (h12 : 0 ≤ x12) (h13 : 0 ≤ x13) (h14 : 0 ≤ x14) (h15 : 0 ≤ x15) :
    0 ≤ stage5 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 := by
  rw [stage5_identity]
  have ht1 := stage4_nonneg (x2) (x1) (x0) (x3) (x6) (x5) (x4) (x7) (x10) (x9) (x8) (x11) (x14) (x13) (x12) (x15) (h2) (h1) (h0) (h3) (h6) (h5) (h4) (h7) (h10) (h9) (h8) (h11) (h14) (h13) (h12) (h15)
  have ht2 := stage4_nonneg (x0) (x2) (x1) (x3) (x4) (x6) (x5) (x7) (x8) (x10) (x9) (x11) (x12) (x14) (x13) (x15) (h0) (h2) (h1) (h3) (h4) (h6) (h5) (h7) (h8) (h10) (h9) (h11) (h12) (h14) (h13) (h15)
  have ht3 := stage4_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15)
  positivity
