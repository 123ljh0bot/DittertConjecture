import Certificate.Stage5
import Certificate.Stage6Identity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage6_nonneg (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ)
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4) (h5 : 0 ≤ x5) (h6 : 0 ≤ x6) (h7 : 0 ≤ x7) (h8 : 0 ≤ x8) (h9 : 0 ≤ x9) (h10 : 0 ≤ x10) (h11 : 0 ≤ x11) (h12 : 0 ≤ x12) (h13 : 0 ≤ x13) (h14 : 0 ≤ x14) (h15 : 0 ≤ x15) :
    0 ≤ stage6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 := by
  rw [stage6_identity]
  have ht1 := stage5_nonneg (x3) (x1) (x2) (x0) (x7) (x5) (x6) (x4) (x11) (x9) (x10) (x8) (x15) (x13) (x14) (x12) (h3) (h1) (h2) (h0) (h7) (h5) (h6) (h4) (h11) (h9) (h10) (h8) (h15) (h13) (h14) (h12)
  have ht2 := stage5_nonneg (x0) (x3) (x2) (x1) (x4) (x7) (x6) (x5) (x8) (x11) (x10) (x9) (x12) (x15) (x14) (x13) (h0) (h3) (h2) (h1) (h4) (h7) (h6) (h5) (h8) (h11) (h10) (h9) (h12) (h15) (h14) (h13)
  have ht3 := stage5_nonneg (x0) (x1) (x3) (x2) (x4) (x5) (x7) (x6) (x8) (x9) (x11) (x10) (x12) (x13) (x15) (x14) (h0) (h1) (h3) (h2) (h4) (h5) (h7) (h6) (h8) (h9) (h11) (h10) (h12) (h13) (h15) (h14)
  have ht4 := stage5_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15)
  positivity
