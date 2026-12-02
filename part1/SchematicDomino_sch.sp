.param VDD_VAL = 1.8
.param LMIN    = 0.18u
.param LAMBDA  = 0.09u
.param WN_DOM  = 1.62u
.param WP_PRE  = 0.72u
.param WP_KEEP = 0.36u
.param WP_SKEW = 2.16u
.param WN_SKEW = 0.45u
.param WP_SUM  = 1.80u
.param WN_SUM  = 0.90u

.subckt inv_load_20_10_sch in out vdd vss
MP1 out in vdd vdd cmosp W=1.80u L=0.18u AS=0.81p AD=0.81p PS=4.50u PD=4.50u
MN1 out in vss 0   cmosn W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.70u PD=2.70u
.ends inv_load_20_10_sch

.subckt INV_STD_sch in out vdd vss WP=1.08u WN=0.54u
MP1 out in vdd vdd cmosp W={WP} L=0.18u AS={WP*0.45u} AD={WP*0.45u} PS={2*WP+0.9u} PD={2*WP+0.9u}
MN1 out in vss 0   cmosn W={WN} L=0.18u AS={WN*0.45u} AD={WN*0.45u} PS={2*WN+0.9u} PD={2*WN+0.9u}
.ends INV_STD_sch

.subckt dff_cell_sch D CLK Q QB vdd vss
Xinv_clk1 CLK  CLKB  vdd vss INV_STD_sch WP=1.08u WN=0.54u
Xinv_clk2 CLKB CLK_I vdd vss INV_STD_sch WP=1.08u WN=0.54u
Xinv_d1   D    D_b   vdd vss INV_STD_sch WP=1.08u WN=0.72u

MN_tgm1 D_b CLKB  xm1 0   cmosn W=0.72u L=0.18u AS=0.324p AD=0.324p PS=2.34u PD=2.34u
MP_tgm1 D_b CLK_I xm1 vdd cmosp W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
Xinv_m1 xm1 xm2   vdd vss INV_STD_sch WP=1.08u WN=0.72u

MN_tgs1 xm2 CLK_I xs1 0   cmosn W=0.72u L=0.18u AS=0.324p AD=0.324p PS=2.34u PD=2.34u
MP_tgs1 xm2 CLKB  xs1 vdd cmosp W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
Xinv_s1 xs1 QB    vdd vss INV_STD_sch WP=1.08u WN=0.72u

Xinv_q  QB  Q     vdd vss INV_STD_sch WP=1.80u WN=0.90u
.ends dff_cell_sch

.subckt pg_cell_sch A B P G vdd vss
Xinv_a A Ab vdd vss INV_STD_sch WP=1.08u WN=0.54u
Xinv_b B Bb vdd vss INV_STD_sch WP=1.08u WN=0.54u

MP_xor1 xp1 A  vdd vdd cmosp W=1.44u L=0.18u AS=0.648p AD=0.648p PS=3.78u PD=3.78u
MP_xor2 P   Bb xp1 vdd cmosp W=1.44u L=0.18u AS=0.648p AD=0.648p PS=3.78u PD=3.78u
MP_xor3 xp2 Ab vdd vdd cmosp W=1.44u L=0.18u AS=0.648p AD=0.648p PS=3.78u PD=3.78u
MP_xor4 P   B  xp2 vdd cmosp W=1.44u L=0.18u AS=0.648p AD=0.648p PS=3.78u PD=3.78u
MN_xor1 P   A  xn1 0   cmosn W=0.72u L=0.18u AS=0.324p AD=0.324p PS=2.34u PD=2.34u
MN_xor2 xn1 B  vss 0   cmosn W=0.72u L=0.18u AS=0.324p AD=0.324p PS=2.34u PD=2.34u
MN_xor3 P   Ab xn2 0   cmosn W=0.72u L=0.18u AS=0.324p AD=0.324p PS=2.34u PD=2.34u
MN_xor4 xn2 Bb vss 0   cmosn W=0.72u L=0.18u AS=0.324p AD=0.324p PS=2.34u PD=2.34u

MP_nand1 gn   A vdd  vdd cmosp W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MP_nand2 gn   B vdd  vdd cmosp W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MN_nand1 gn   A xn_g 0   cmosn W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MN_nand2 xn_g B vss  0   cmosn W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
Xinv_g   gn   G vdd  vss INV_STD_sch WP=1.80u WN=0.90u
.ends pg_cell_sch

.subckt AND2_FAST_sch A B Y vdd vss
MP1 nand_ab A vdd vdd cmosp W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MP2 nand_ab B vdd vdd cmosp W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MN1 nand_ab A xna 0   cmosn W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MN2 xna     B vss 0   cmosn W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
Xinv nand_ab Y vdd vss INV_STD_sch WP=1.80u WN=0.90u
.ends AND2_FAST_sch

.subckt GRP_PG2_sch P_hi G_hi P_lo G_lo P_grp G_grp vdd vss
Xand_p P_hi P_lo P_grp vdd vss AND2_FAST_sch
MP_g1 xgp P_hi vdd vdd cmosp W=1.62u L=0.18u AS=0.729p AD=0.729p PS=4.14u PD=4.14u
MP_g2 xgp G_lo vdd vdd cmosp W=1.62u L=0.18u AS=0.729p AD=0.729p PS=4.14u PD=4.14u
MP_g3 ggn G_hi xgp vdd cmosp W=1.62u L=0.18u AS=0.729p AD=0.729p PS=4.14u PD=4.14u
MN_g1 ggn G_hi vss 0   cmosn W=0.90u L=0.18u AS=0.405p AD=0.405p PS=2.70u PD=2.70u
MN_g2 ggn P_hi xng 0   cmosn W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
MN_g3 xng G_lo vss 0   cmosn W=1.08u L=0.18u AS=0.486p AD=0.486p PS=3.06u PD=3.06u
Xinv_gg ggn G_grp vdd vss INV_STD_sch WP=1.80u WN=0.90u
.ends GRP_PG2_sch

.subckt P_G_Gen_sch A0 A1 A2 A3 B0 B1 B2 B3 P0 P1 P2 P3 G0 G1 G2 G3 P10 G10 P32 G32 P20 P30 vdd vss
Xpg0 A0 B0 P0 G0 vdd vss pg_cell_sch
Xpg1 A1 B1 P1 G1 vdd vss pg_cell_sch
Xpg2 A2 B2 P2 G2 vdd vss pg_cell_sch
Xpg3 A3 B3 P3 G3 vdd vss pg_cell_sch
Xgrp10 P1 G1 P0 G0 P10 G10 vdd vss GRP_PG2_sch
Xgrp32 P3 G3 P2 G2 P32 G32 vdd vss GRP_PG2_sch
Xand_p20 P2  P10 P20 vdd vss AND2_FAST_sch
Xand_p30 P32 P10 P30 vdd vss AND2_FAST_sch
.ends P_G_Gen_sch

.subckt domino_carry_c4_sch CLK_eval P30 C0 G10 P32 G32 dyn_c4 C4 vdd vss
MP_pre4   dyn_c4   CLK_eval vdd     vdd cmosp W={WP_PRE}  L=0.18u AS={WP_PRE*0.45u}  AD={WP_PRE*0.45u}  PS={2*WP_PRE+0.9u}  PD={2*WP_PRE+0.9u}
MP_keep4a k_c4     C4       vdd     vdd cmosp W={WP_KEEP} L=0.18u AS={WP_KEEP*0.45u} AD={WP_KEEP*0.45u} PS={2*WP_KEEP+0.9u} PD={2*WP_KEEP+0.9u}
MP_keep4b dyn_c4   C4       k_c4    vdd cmosp W={WP_KEEP} L=0.18u AS={WP_KEEP*0.45u} AD={WP_KEEP*0.45u} PS={2*WP_KEEP+0.9u} PD={2*WP_KEEP+0.9u}
MN_c4_g32 dyn_c4   G32      n_foot4 0   cmosn W={WN_DOM}  L=0.18u AS={WN_DOM*0.45u}  AD={WN_DOM*0.45u}  PS={2*WN_DOM+0.9u}  PD={2*WN_DOM+0.9u}
MN_c4_g10 dyn_c4   G10      n_c4_g  0   cmosn W={WN_DOM}  L=0.18u AS={WN_DOM*0.45u}  AD={WN_DOM*0.45u}  PS={2*WN_DOM+0.9u}  PD={2*WN_DOM+0.9u}
MN_c4_p32 n_c4_g   P32      n_foot4 0   cmosn W={WN_DOM}  L=0.18u AS={WN_DOM*0.45u}  AD={WN_DOM*0.45u}  PS={2*WN_DOM+0.9u}  PD={2*WN_DOM+0.9u}
MN_c4_c0  dyn_c4   C0       n_c4_1  0   cmosn W={WN_DOM}  L=0.18u AS={WN_DOM*0.45u}  AD={WN_DOM*0.45u}  PS={2*WN_DOM+0.9u}  PD={2*WN_DOM+0.9u}
MN_c4_p30 n_c4_1   P30      n_foot4 0   cmosn W={WN_DOM}  L=0.18u AS={WN_DOM*0.45u}  AD={WN_DOM*0.45u}  PS={2*WN_DOM+0.9u}  PD={2*WN_DOM+0.9u}
MN_foot4  n_foot4  CLK_eval vss     0   cmosn W={WN_DOM}  L=0.18u AS={WN_DOM*0.45u}  AD={WN_DOM*0.45u}  PS={2*WN_DOM+0.9u}  PD={2*WN_DOM+0.9u}
MP_sk4    C4 dyn_c4 vdd vdd cmosp W={WP_SKEW} L=0.18u AS={WP_SKEW*0.45u} AD={WP_SKEW*0.45u} PS={2*WP_SKEW+0.9u} PD={2*WP_SKEW+0.9u}
MN_sk4    C4 dyn_c4 vss 0   cmosn W={WN_SKEW} L=0.18u AS={WN_SKEW*0.45u} AD={WN_SKEW*0.45u} PS={2*WN_SKEW+0.9u} PD={2*WN_SKEW+0.9u}
.ends domino_carry_c4_sch

.subckt Domino_Carry_C1_C4_sch C0 P0 P1 P2 P3 G0 G1 G2 G3 P10 G10 P32 G32 P20 P30 CLK_eval C1 C2 C3 C4 dyn_c1 dyn_c2 dyn_c3 dyn_c4 vdd vss
Xdom1 CLK_eval P0  C0 vss vss G0  dyn_c1 C1 vdd vss domino_carry_c4_sch
Xdom2 CLK_eval P10 C0 vss vss G10 dyn_c2 C2 vdd vss domino_carry_c4_sch
Xdom3 CLK_eval P20 C0 G10 P2  G2  dyn_c3 C3 vdd vss domino_carry_c4_sch
Xdom4 CLK_eval P30 C0 G10 P32 G32 dyn_c4 C4 vdd vss domino_carry_c4_sch
.ends Domino_Carry_C1_C4_sch

.subckt sum_xor_cell_sch P C S vdd vss
Xinv_p P Pb vdd vss INV_STD_sch WP=1.08u WN=0.54u
Xinv_c C Cb vdd vss INV_STD_sch WP=1.08u WN=0.54u

MP_s1 xp1 P  vdd vdd cmosp W={WP_SUM} L=0.18u AS={WP_SUM*0.45u} AD={WP_SUM*0.45u} PS={2*WP_SUM+0.9u} PD={2*WP_SUM+0.9u}
MP_s2 S   Cb xp1 vdd cmosp W={WP_SUM} L=0.18u AS={WP_SUM*0.45u} AD={WP_SUM*0.45u} PS={2*WP_SUM+0.9u} PD={2*WP_SUM+0.9u}
MP_s3 xp2 Pb vdd vdd cmosp W={WP_SUM} L=0.18u AS={WP_SUM*0.45u} AD={WP_SUM*0.45u} PS={2*WP_SUM+0.9u} PD={2*WP_SUM+0.9u}
MP_s4 S   C  xp2 vdd cmosp W={WP_SUM} L=0.18u AS={WP_SUM*0.45u} AD={WP_SUM*0.45u} PS={2*WP_SUM+0.9u} PD={2*WP_SUM+0.9u}

MN_s1 S   C  xn1 0   cmosn W={WN_SUM} L=0.18u AS={WN_SUM*0.45u} AD={WN_SUM*0.45u} PS={2*WN_SUM+0.9u} PD={2*WN_SUM+0.9u}
MN_s2 xn1 P  vss 0   cmosn W={WN_SUM} L=0.18u AS={WN_SUM*0.45u} AD={WN_SUM*0.45u} PS={2*WN_SUM+0.9u} PD={2*WN_SUM+0.9u}
MN_s3 S   Cb xn2 0   cmosn W={WN_SUM} L=0.18u AS={WN_SUM*0.45u} AD={WN_SUM*0.45u} PS={2*WN_SUM+0.9u} PD={2*WN_SUM+0.9u}
MN_s4 xn2 Pb vss 0   cmosn W={WN_SUM} L=0.18u AS={WN_SUM*0.45u} AD={WN_SUM*0.45u} PS={2*WN_SUM+0.9u} PD={2*WN_SUM+0.9u}
.ends sum_xor_cell_sch

.subckt Sum_XOR_sch P0 P1 P2 P3 C0 C1 C2 C3 S0 S1 S2 S3 vdd vss
Xsum0 P0 C0 S0 vdd vss sum_xor_cell_sch
Xsum1 P1 C1 S1 vdd vss sum_xor_cell_sch
Xsum2 P2 C2 S2 vdd vss sum_xor_cell_sch
Xsum3 P3 C3 S3 vdd vss sum_xor_cell_sch
.ends Sum_XOR_sch

.subckt Pulse_Generator_sch CLK CLK_eval vdd vss
Xinv1 CLK d1       vdd vss INV_STD_sch WP=0.72u WN=0.36u
Xinv2 d1  d2       vdd vss INV_STD_sch WP=1.08u WN=0.54u
Xinv3 d2  CLK_eval vdd vss INV_STD_sch WP=2.16u WN=1.08u
.ends Pulse_Generator_sch
