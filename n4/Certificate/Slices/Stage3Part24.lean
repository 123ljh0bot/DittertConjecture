import Certificate.Stage3DataPiece1
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def stage3Cell24Orbit1 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1|1346,0:4"

def stage3Cell24Orbit2 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1976760000000|10114766159494598,0:3,12:1;10114766159494598,0:3,8:1;10114766159494598,0:3,4:1;-14386288212683049,0:3,2:1;53971851494199255,0:3,1:1"

def stage3Cell24Orbit3 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "16473000000000|410403915106738739,0:2,2:2;-728898413341299661,0:2,1:2"

def stage3Cell24Orbit4 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "16473000000000|119885735105692075,0:2,2:1,3:1;119885735105692075,0:2,1:1,3:1;820807830213477478,0:2,1:1,2:1"

def stage3Cell24Orbit6 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "2745500000000|-88751690702002141,0:2,2:1,8:1;-88751690702002141,0:2,2:1,4:1;245504908705111459,0:2,1:1,12:1;245504908705111459,0:2,1:1,8:1;245504908705111459,0:2,1:1,4:1"

def stage3Cell24Orbit7 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "49419000000000|1358167877957295029,0:2,2:1,6:1;-4658450911370749771,0:2,1:1,13:1;-4658450911370749771,0:2,1:1,9:1;-4658450911370749771,0:2,1:1,5:1"

def stage3Cell24Orbit8 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "24709500000000|23686470027983862,0:3,15:1;-173750232051889555,0:3,14:1;587125398023905693,0:3,13:1;23686470027983862,0:3,11:1;-173750232051889555,0:3,10:1;587125398023905693,0:3,9:1;23686470027983862,0:3,7:1;-173750232051889555,0:3,6:1;587125398023905693,0:3,5:1"

def stage3Cell24Orbit10 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "49419000000000|2343143801013362453,0:2,2:1,9:1;448771311104168890,0:2,2:1,7:1;2343143801013362453,0:2,2:1,5:1;448771311104168890,0:2,1:1,15:1;1358167877957295029,0:2,1:1,14:1;448771311104168890,0:2,1:1,11:1;1358167877957295029,0:2,1:1,10:1;448771311104168890,0:2,1:1,7:1;1358167877957295029,0:2,1:1,6:1"

theorem stage3Part24_split (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage3Part24 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage3Cell24Orbit1 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit7 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage3Cell24Orbit10 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15) := by
  dsimp only [stage3Part24, stage3Cell24Orbit1, stage3Cell24Orbit2, stage3Cell24Orbit3, stage3Cell24Orbit4, stage3Cell24Orbit6, stage3Cell24Orbit7, stage3Cell24Orbit8, stage3Cell24Orbit10]
  ring
