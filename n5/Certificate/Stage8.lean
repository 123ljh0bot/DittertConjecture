import Certificate.Stage7
import Certificate.Stage8Identity
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stage8_nonneg (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 : ℝ)
    (h0 : 0 ≤ x0) (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4) (h5 : 0 ≤ x5) (h6 : 0 ≤ x6) (h7 : 0 ≤ x7) (h8 : 0 ≤ x8) (h9 : 0 ≤ x9) (h10 : 0 ≤ x10) (h11 : 0 ≤ x11) (h12 : 0 ≤ x12) (h13 : 0 ≤ x13) (h14 : 0 ≤ x14) (h15 : 0 ≤ x15) (h16 : 0 ≤ x16) (h17 : 0 ≤ x17) (h18 : 0 ≤ x18) (h19 : 0 ≤ x19) (h20 : 0 ≤ x20) (h21 : 0 ≤ x21) (h22 : 0 ≤ x22) (h23 : 0 ≤ x23) (h24 : 0 ≤ x24) :
    0 ≤ stage8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 := by
  rw [stage8_identity]
  have ht1 := stage7_nonneg (x4) (x1) (x2) (x3) (x0) (x9) (x6) (x7) (x8) (x5) (x14) (x11) (x12) (x13) (x10) (x19) (x16) (x17) (x18) (x15) (x24) (x21) (x22) (x23) (x20) (h4) (h1) (h2) (h3) (h0) (h9) (h6) (h7) (h8) (h5) (h14) (h11) (h12) (h13) (h10) (h19) (h16) (h17) (h18) (h15) (h24) (h21) (h22) (h23) (h20)
  have ht2 := stage7_nonneg (x0) (x4) (x2) (x3) (x1) (x5) (x9) (x7) (x8) (x6) (x10) (x14) (x12) (x13) (x11) (x15) (x19) (x17) (x18) (x16) (x20) (x24) (x22) (x23) (x21) (h0) (h4) (h2) (h3) (h1) (h5) (h9) (h7) (h8) (h6) (h10) (h14) (h12) (h13) (h11) (h15) (h19) (h17) (h18) (h16) (h20) (h24) (h22) (h23) (h21)
  have ht3 := stage7_nonneg (x0) (x1) (x4) (x3) (x2) (x5) (x6) (x9) (x8) (x7) (x10) (x11) (x14) (x13) (x12) (x15) (x16) (x19) (x18) (x17) (x20) (x21) (x24) (x23) (x22) (h0) (h1) (h4) (h3) (h2) (h5) (h6) (h9) (h8) (h7) (h10) (h11) (h14) (h13) (h12) (h15) (h16) (h19) (h18) (h17) (h20) (h21) (h24) (h23) (h22)
  have ht4 := stage7_nonneg (x0) (x1) (x2) (x4) (x3) (x5) (x6) (x7) (x9) (x8) (x10) (x11) (x12) (x14) (x13) (x15) (x16) (x17) (x19) (x18) (x20) (x21) (x22) (x24) (x23) (h0) (h1) (h2) (h4) (h3) (h5) (h6) (h7) (h9) (h8) (h10) (h11) (h12) (h14) (h13) (h15) (h16) (h17) (h19) (h18) (h20) (h21) (h22) (h24) (h23)
  have ht5 := stage7_nonneg (x0) (x1) (x2) (x3) (x4) (x5) (x6) (x7) (x8) (x9) (x10) (x11) (x12) (x13) (x14) (x15) (x16) (x17) (x18) (x19) (x20) (x21) (x22) (x23) (x24) (h0) (h1) (h2) (h3) (h4) (h5) (h6) (h7) (h8) (h9) (h10) (h11) (h12) (h13) (h14) (h15) (h16) (h17) (h18) (h19) (h20) (h21) (h22) (h23) (h24)
  positivity
