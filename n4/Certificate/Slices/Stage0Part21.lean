import Certificate.Stage0DataPiece1
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def stage0Cell21Orbit1 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "786080000000|1510967871472873,0:4"

def stage0Cell21Orbit2 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "112016400000000|481831770867169554,0:3,12:1;755846705379742552,0:3,8:1;755846705379742552,0:3,4:1;-678215531462419611,0:3,2:1;14816296135430902629,0:3,1:1"

def stage0Cell21Orbit3 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "3930400000000|-986623828200582003,0:2,1:2"

def stage0Cell21Orbit4 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "1965200000000|11898518095831923,0:2,1:1,3:1;100710323862107277,0:2,1:1,2:1"

def stage0Cell21Orbit6 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "4421700000000|1996940697459282371,0:2,1:1,4:1"

def stage0Cell21Orbit8 (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) : ℝ :=
  polynomialData%[x0, x1, x2, x3, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15] "560082000000000|1610679961902902616,0:3,15:1;-2087463621249343267,0:3,14:1;-2087463621249343267,0:3,13:1;805339980951451308,0:3,11:1;-6432078565602626244,0:3,10:1;-6432078565602626244,0:3,9:1;805339980951451308,0:3,7:1;-6432078565602626244,0:3,6:1;200526092815013681212,0:3,5:1"

theorem stage0Part21_split (x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 : ℝ) :
    stage0Part21 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = (stage0Cell21Orbit1 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage0Cell21Orbit2 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage0Cell21Orbit3 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage0Cell21Orbit4 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage0Cell21Orbit6 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 + stage0Cell21Orbit8 x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15) := by
  dsimp only [stage0Part21, stage0Cell21Orbit1, stage0Cell21Orbit2, stage0Cell21Orbit3, stage0Cell21Orbit4, stage0Cell21Orbit6, stage0Cell21Orbit8]
  ring
