import Certificate.Stage6DataPiece1
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def stage6Cell30Orbit1 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1|673,0:4"

def stage6Cell30Orbit2 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1976760000000|5057383079747299,0:3,12:1;5057383079747299,0:3,8:1;5057383079747299,0:3,4:1;6597593880252701,0:3,3:1;6597593880252701,0:3,2:1;6597593880252701,0:3,1:1"

def stage6Cell30Orbit3 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "24709500000000|114492003994729139,0:2,2:2;114492003994729139,0:2,1:2"

def stage6Cell30Orbit4 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "9883800000000|100200694338530159,0:2,2:1,3:1;100200694338530159,0:2,1:1,3:1;100200694338530159,0:2,1:1,2:1"

def stage6Cell30Orbit6 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1|9356,0:2,2:1,4:1;9356,0:2,1:1,12:1;9356,0:2,1:1,8:1;9356,0:2,1:1,4:1"

def stage6Cell30Orbit7 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "148257000000000|-472306122687536873,0:2,2:1,6:1;-472306122687536873,0:2,1:1,13:1;-472306122687536873,0:2,1:1,9:1;-472306122687536873,0:2,1:1,5:1"

def stage6Cell30Orbit8 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1|2948,0:3,15:1;2948,0:3,14:1;2948,0:3,13:1;2948,0:3,11:1;2948,0:3,10:1;2948,0:3,9:1;2948,0:3,7:1;2948,0:3,6:1;2948,0:3,5:1"

def stage6Cell30Orbit10 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "975375000000|18992533406068621,0:2,2:1,5:1;18992533406068621,0:2,1:1,15:1;18992533406068621,0:2,1:1,14:1;18992533406068621,0:2,1:1,11:1;18992533406068621,0:2,1:1,10:1;18992533406068621,0:2,1:1,7:1;18992533406068621,0:2,1:1,6:1"

theorem stage6Part30_split (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage6Part30 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage6Cell30Orbit1 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage6Cell30Orbit10 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15) := by
  dsimp only [stage6Part30, stage6Cell30Orbit1, stage6Cell30Orbit2, stage6Cell30Orbit3, stage6Cell30Orbit4, stage6Cell30Orbit6, stage6Cell30Orbit7, stage6Cell30Orbit8, stage6Cell30Orbit10]
  ring
