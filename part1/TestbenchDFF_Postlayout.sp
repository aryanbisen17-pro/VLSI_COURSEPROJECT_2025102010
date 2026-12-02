Part-I (Q3 & Q4): 4-Bit Domino CLA - Block Verification & DFF Characterization (Postlayout)

.include TSMC_180nm.txt
.include part1/PostlayoutDomino.sp

.param T_SU_TEST = 500p
.param T_HD_TEST = 100p

VDD      vdd      0 DC {VDD_VAL}
VDD_LOAD vdd_load 0 DC {VDD_VAL}

VCLK_DFF clk_dff 0 PWL(
+  0.00n 0   0.20n 0   0.22n 1.8   0.80n 1.8   0.82n 0
+  2.00n 0   2.02n 1.8 4.00n 1.8   4.02n 0
+  6.00n 0   6.02n 1.8 8.00n 1.8   8.02n 0
+ 10.00n 0  10.02n 1.8 11.00n 1.8  11.02n 0
+ 12.00n 0  12.02n 1.8 13.00n 1.8  13.02n 0
+ 14.00n 0  14.02n 1.8 16.00n 1.8  16.02n 0
+ 18.00n 0  18.02n 1.8 20.00n 1.8 )

VD_DFF d_dff 0 PWL(
+  0.00n 0
+  1.00n 0   1.02n 1.8
+ {6.0n - T_SU_TEST}  1.8  {6.0n - T_SU_TEST + 20p}  0
+  8.50n 0   8.52n 1.8
+ {10.0n + T_HD_TEST} 1.8  {10.0n + T_HD_TEST + 20p} 0
+ {14.0n - T_SU_TEST} 0    {14.0n - T_SU_TEST + 20p} 1.8
+ 16.50n 1.8 16.52n 0
+ {18.0n + T_HD_TEST} 0    {18.0n + T_HD_TEST + 20p} 1.8 )

Xdff_dut d_dff clk_dff q_dff qb_dff vdd 0 dff_cell
Xload_q  q_dff q_dff_load vdd_load 0 inv_load_20_10

VA_BLK  a_blk  0 PULSE(0 1.8 1.0n 20p 20p 3.98n 8.0n)
VB_BLK  b_blk  0 PULSE(0 1.8 1.0n 20p 20p 1.98n 4.0n)
VC_BLK  c_blk  0 PULSE(0 1.8 1.0n 20p 20p 0.98n 2.0n)
VA_LO   a_lo   0 PULSE(0 1.8 0.5n 20p 20p 1.48n 3.0n)
VB_LO   b_lo   0 PULSE(0 1.8 1.5n 20p 20p 2.48n 5.0n)

Xpg_hi   a_blk b_blk p_blk    g_blk    vdd 0 pg_cell
Xpg_lo   a_lo  b_lo  p_lo_blk g_lo_blk vdd 0 pg_cell
Xgrp_blk p_blk g_blk p_lo_blk g_lo_blk p_grp_blk g_grp_blk vdd 0 GRP_PG2
Xsum_blk p_blk c_blk s_blk vdd 0 sum_xor_cell
Xload_sb s_blk s_blk_load vdd_load 0 inv_load_20_10
Xpls_blk clk_dff clk_eval_blk vdd 0 Pulse_Generator

VC0_DOM c0_dom 0 PWL(0n 0 5.0n 0 5.02n 1.8)
VP_DOM  p_high 0 DC 1.8
VG_DOM  g_low  0 DC 0

Xdom_dut c0_dom p_high p_high p_high p_high g_low g_low g_low g_low
+ p_high g_low p_high g_low p_high p_high clk_eval_blk
+ c1_dom c2_dom c3_dom c4_dom
+ dyn1_dom dyn2_dom dyn3_dom dyn4_dom vdd 0 Domino_Carry_C1_C4
Xload_c4dom c4_dom c4_dom_load vdd_load 0 inv_load_20_10

.control
  set dff_mode = 1
  source CharDFF_Dynamic.sp

  tran 2p 20n

  meas tran tpd_pg_p     TRIG v(b_blk)        VAL=0.9 TD=2.5n FALL=1 TARG v(p_blk)  VAL=0.9 TD=2.5n RISE=1
  meas tran tpd_pg_g     TRIG v(b_blk)        VAL=0.9 TD=0.8n RISE=1 TARG v(g_blk)  VAL=0.9 TD=0.8n RISE=1
  meas tran tpd_sum_s    TRIG v(c_blk)        VAL=0.9 TD=3.8n FALL=1 TARG v(s_blk)  VAL=0.9 TD=3.8n RISE=1
  meas tran v_dyn4_min   MIN  v(dyn4_dom)     FROM=2.1n TO=3.8n
  meas tran v_c4_glitch  MAX  v(c4_dom)       FROM=2.1n TO=3.8n
  meas tran tpd_dom_c4   TRIG v(clk_eval_blk) VAL=0.9 TD=5.8n RISE=1 TARG v(c4_dom) VAL=0.9 TD=5.8n RISE=1

  let v_droop_mv  = (1.8 - v_dyn4_min) * 1e3
  let v_glitch_mv = v_c4_glitch * 1e3
  let tpd_dom_ps  = tpd_dom_c4 * 1e12
  let tpd_pg_p_ps = tpd_pg_p * 1e12
  let tpd_pg_g_ps = tpd_pg_g * 1e12
  let tpd_sum_ps  = tpd_sum_s * 1e12

  set hcopypscolor = 1
  set color0 = white
  set color1 = black
  set curplottitle = "AryanBisen-2025102010-Part1-Q3-StaticBlocks-Postlayout"
  hardcopy Part1_Q3_StaticBlocks_Postlayout.eps v(a_blk) v(b_blk)+2 v(p_blk)+4 v(g_blk)+6 v(g_grp_blk)+8 v(s_blk)+10
  set curplottitle = "AryanBisen-2025102010-Part1-Q3-DominoCarry-Postlayout"
  hardcopy Part1_Q3_DominoCarry_Postlayout.eps v(clk_dff) v(clk_eval_blk)+2 v(dyn4_dom)+4 v(c4_dom)+6
  let c4_glitch_mv = v(c4_dom) * 1e3
  set curplottitle = "AryanBisen-2025102010-Part1-Q3-DominoDroop-Zoom-Postlayout"
  hardcopy Part1_Q3_DominoDroop_Zoom_Postlayout.eps v(dyn4_dom) xlimit 0.8n 4.8n ylimit 1.72 1.82
  set curplottitle = "AryanBisen-2025102010-Part1-Q3-DominoGlitch-Zoom-Postlayout"
  hardcopy Part1_Q3_DominoGlitch_Zoom_Postlayout.eps c4_glitch_mv xlimit 0.8n 4.8n ylimit -0.5 3.0

  set saved_dom_ps = "$&tpd_dom_ps"
  set saved_droop  = "$&v_droop_mv"
  set saved_glitch = "$&v_glitch_mv"
  set saved_pgp    = "$&tpd_pg_p_ps"
  set saved_pgg    = "$&tpd_pg_g_ps"
  set saved_sum    = "$&tpd_sum_ps"

  alterparam T_SU_TEST = $dyn_tsetup_s
  alterparam T_HD_TEST = $dyn_thold_s
  reset
  tran 2p 20n
  set curplottitle = "AryanBisen-2025102010-Part1-Q4-DFF-Corners-Postlayout"
  hardcopy Part1_Q4_DFF_Postlayout.eps v(clk_dff) v(d_dff)+2 v(q_dff)+4 v(qb_dff)+6

  echo "Part-I DFF and Block Summary (Post-Layout):"
  echo "tcq_lh=$dyn_tcq_lh_s ps tcq_hl=$dyn_tcq_hl_s ps tcq_max=$dyn_tcq_ps_s ps"
  echo "tsetup_hl=$dyn_tsetup_hl_s tsetup_lh=$dyn_tsetup_lh_s tsetup=$dyn_tsetup_s"
  echo "thold_lh=$dyn_thold_lh_s thold_hl=$dyn_thold_hl_s thold=$dyn_thold_s"
  echo "pg_p=$saved_pgp ps pg_g=$saved_pgg ps sum_s=$saved_sum ps"
  echo "domino_c4=$saved_dom_ps ps droop=$saved_droop mV glitch=$saved_glitch mV"
  quit
.endc
.end
