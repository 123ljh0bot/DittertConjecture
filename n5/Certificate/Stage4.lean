import Certificate.Stage3
import Certificate.Stage4Identity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage4_nonneg (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ)
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4) (h5 : 0 ≤ x5) (h6 : 0 ≤ x6) (h7 : 0 ≤ x7) (h8 : 0 ≤ x8) (h9 : 0 ≤ x9) (h10 : 0 ≤ x10) (h11 : 0 ≤ x11) (h12 : 0 ≤ x12) (h13 : 0 ≤ x13) (h14 : 0 ≤ x14) (h15 : 0 ≤ x15) (h16 : 0 ≤ x16) (h17 : 0 ≤ x17) (h18 : 0 ≤ x18) (h19 : 0 ≤ x19) (h20 : 0 ≤ x20) (h21 : 0 ≤ x21) (h22 : 0 ≤ x22) (h23 : 0 ≤ x23) (h24 : 0 ≤ x24) :
    0 ≤ stage4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 := by
  rw [stage4_identity]
  have ht1 := stage3_nonneg (x20) (x21) (x22) (x23) (x24) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (x16) (x17) (x18) (x19) (x0) (x1) (x2) (x3) (x4) (h20) (h21) (h22) (h23) (h24) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15) (h16) (h17) (h18) (h19) (h0) (h1) (h2) (h3) (h4)
  have ht2 := stage3_nonneg (x0) (x1) (x2) (x3) (x4) (x20) (x21) (x22) (x23) (x24) (x10) (x11) (x12) (x13) (x14) (x15) (x16) (x17) (x18) (x19) (x5) (x6) (x7) (x8) (x9) (h0) (h1) (h2) (h3) (h4) (h20) (h21) (h22) (h23) (h24) (h10) (h11) (h12) (h13) (h14) (h15) (h16) (h17) (h18) (h19) (h5) (h6) (h7) (h8) (h9)
  have ht3 := stage3_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x20) (x21) (x22) (x23) (x24) (x15) (x16) (x17) (x18) (x19) (x10) (x11) (x12) (x13) (x14) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h20) (h21) (h22) (h23) (h24) (h15) (h16) (h17) (h18) (h19) (h10) (h11) (h12) (h13) (h14)
  have ht4 := stage3_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x20) (x21) (x22) (x23) (x24) (x15) (x16) (x17) (x18) (x19) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h20) (h21) (h22) (h23) (h24) (h15) (h16) (h17) (h18) (h19)
  have ht5 := stage3_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (x16) (x17) (x18) (x19) (x20) (x21) (x22) (x23) (x24) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15) (h16) (h17) (h18) (h19) (h20) (h21) (h22) (h23) (h24)
  positivity
