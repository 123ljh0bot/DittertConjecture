import Certificate.Stage2
import Certificate.Stage3Identity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage3_nonneg (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ)
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4) (h5 : 0 ≤ x5) (h6 : 0 ≤ x6) (h7 : 0 ≤ x7) (h8 : 0 ≤ x8) (h9 : 0 ≤ x9) (h10 : 0 ≤ x10) (h11 : 0 ≤ x11) (h12 : 0 ≤ x12) (h13 : 0 ≤ x13) (h14 : 0 ≤ x14) (h15 : 0 ≤ x15) :
    0 ≤ stage3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 := by
  rw [stage3_identity]
  have ht1 := stage2_nonneg (x12) (x13) (x14) (x15) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x0) (x1) (x2) (x3) (h12) (h13) (h14) (h15) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h0) (h1) (h2) (h3)
  have ht2 := stage2_nonneg (x0) (x1) (x2) (x3) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (x4) (x5) (x6) (x7) (h0) (h1) (h2) (h3) (h12) (h13) (h14) (h15) (h8) (h9) (h10) (h11) (h4) (h5) (h6) (h7)
  have ht3 := stage2_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x12) (x13) (x14) (x15) (x8) (x9) (x10) (x11) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h12) (h13) (h14) (h15) (h8) (h9) (h10) (h11)
  have ht4 := stage2_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15)
  positivity
