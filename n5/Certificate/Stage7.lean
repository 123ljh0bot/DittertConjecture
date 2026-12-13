import Certificate.Stage6
import Certificate.Stage7Identity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage7_nonneg (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ)
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4) (h5 : 0 ≤ x5) (h6 : 0 ≤ x6) (h7 : 0 ≤ x7) (h8 : 0 ≤ x8) (h9 : 0 ≤ x9) (h10 : 0 ≤ x10) (h11 : 0 ≤ x11) (h12 : 0 ≤ x12) (h13 : 0 ≤ x13) (h14 : 0 ≤ x14) (h15 : 0 ≤ x15) (h16 : 0 ≤ x16) (h17 : 0 ≤ x17) (h18 : 0 ≤ x18) (h19 : 0 ≤ x19) (h20 : 0 ≤ x20) (h21 : 0 ≤ x21) (h22 : 0 ≤ x22) (h23 : 0 ≤ x23) (h24 : 0 ≤ x24) :
    0 ≤ stage7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 := by
  rw [stage7_identity]
  have ht1 := stage6_nonneg (x3) (x1) (x2) (x0) (x4) (x8) (x6) (x7) (x5) (x9) (x13) (x11) (x12) (x10) (x14) (x18) (x16) (x17) (x15) (x19) (x23) (x21) (x22) (x20) (x24) (h3) (h1) (h2) (h0) (h4) (h8) (h6) (h7) (h5) (h9) (h13) (h11) (h12) (h10) (h14) (h18) (h16) (h17) (h15) (h19) (h23) (h21) (h22) (h20) (h24)
  have ht2 := stage6_nonneg (x0) (x3) (x2) (x1) (x4) (x5) (x8) (x7) (x6) (x9) (x10) (x13) (x12) (x11) (x14) (x15) (x18) (x17) (x16) (x19) (x20) (x23) (x22) (x21) (x24) (h0) (h3) (h2) (h1) (h4) (h5) (h8) (h7) (h6) (h9) (h10) (h13) (h12) (h11) (h14) (h15) (h18) (h17) (h16) (h19) (h20) (h23) (h22) (h21) (h24)
  have ht3 := stage6_nonneg (x0) (x1) (x3) (x2) (x4) (x5) (x6) (x8) (x7) (x9) (x10) (x11) (x13) (x12) (x14) (x15) (x16) (x18) (x17) (x19) (x20) (x21) (x23) (x22) (x24) (h0) (h1) (h3) (h2) (h4) (h5) (h6) (h8) (h7) (h9) (h10) (h11) (h13) (h12) (h14) (h15) (h16) (h18) (h17) (h19) (h20) (h21) (h23) (h22) (h24)
  have ht4 := stage6_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (x16) (x17) (x18) (x19) (x20) (x21) (x22) (x23) (x24) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15) (h16) (h17) (h18) (h19) (h20) (h21) (h22) (h23) (h24)
  positivity
