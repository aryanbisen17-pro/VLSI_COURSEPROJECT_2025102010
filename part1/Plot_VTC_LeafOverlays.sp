* Part-I Q2/Q5 & Part-II Q2: Inverter VTC + Schematic vs. Flat Post-Layout Leaf Overlays
.include TSMC_180nm.txt
.include part1/SchematicDomino_sch.sp
.include part1/PostlayoutDomino.sp
.include part2/PostlayoutSIMD8.sp

VDD vdd 0 DC 1.8

Vvin vin_dc 0 DC 0
Xinv_bal vin_dc vout_bal vdd 0 inv_load_20_10
MP_sk vout_sk vin_dc vdd vdd cmosp W=2.16u L=0.18u
MN_sk vout_sk vin_dc 0   0   cmosn W=0.45u L=0.18u

Va     a_in   0 PULSE(0 1.8 1.0n 20p 20p 2.0n 4.0n)
Vb     b_in   0 PULSE(0 1.8 2.0n 20p 20p 4.0n 8.0n)
Vclk   clk_in 0 PULSE(0 1.8 0.0n 20p 20p 1.0n 2.0n)
Vc0    c0_in  0 PULSE(0 1.8 4.2n 20p 20p 4.0n 8.0n)
Vmode  mode_i 0 PULSE(0 1.8 4.0n 20p 20p 4.0n 8.0n)
Vhi    v_hi   0 DC 1.8

Xinv_s a_in y_inv_s vdd 0 inv_load_20_10_sch
Xinv_p a_in y_inv_p vdd 0 inv_load_20_10

Xpg_s a_in b_in p_s g_s vdd 0 pg_cell_sch
Xpg_p a_in b_in p_p g_p vdd 0 pg_cell
Xld_ps p_s d1 vdd 0 inv_load_20_10
Xld_gs g_s d2 vdd 0 inv_load_20_10
Xld_pp p_p d3 vdd 0 inv_load_20_10
Xld_gp g_p d4 vdd 0 inv_load_20_10

Xand_s a_in b_in y_and_s vdd 0 AND2_FAST_sch
Xand_p a_in b_in y_and_p vdd 0 AND2_FAST
Xld_as y_and_s d5 vdd 0 inv_load_20_10
Xld_ap y_and_p d6 vdd 0 inv_load_20_10

Xgrp_s a_in b_in b_in a_in pgrp_s ggrp_s vdd 0 GRP_PG2_sch
Xgrp_p a_in b_in b_in a_in pgrp_p ggrp_p vdd 0 GRP_PG2
Xld_g1 ggrp_s d7 vdd 0 inv_load_20_10
Xld_g2 ggrp_p d8 vdd 0 inv_load_20_10

Xpls_s clk_in clke_s vdd 0 Pulse_Generator_sch
Xpls_p clk_in clke_p vdd 0 Pulse_Generator

Xdom_s clke_s v_hi c0_in 0 v_hi 0 dyn_s c4_s vdd 0 domino_carry_c4_sch
Xdom_p clke_p v_hi c0_in 0 v_hi 0 dyn_p c4_p vdd 0 domino_carry_c4
Xld_c4s c4_s d9  vdd 0 inv_load_20_10
Xld_c4p c4_p d10 vdd 0 inv_load_20_10

Xsum_s a_in b_in s_s vdd 0 sum_xor_cell_sch
Xsum_p a_in b_in s_p vdd 0 sum_xor_cell
Xld_ss s_s d11 vdd 0 inv_load_20_10
Xld_sp s_p d12 vdd 0 inv_load_20_10

Xdff_s b_in clk_in q_s qb_s vdd 0 dff_cell_sch
Xdff_p b_in clk_in q_p qb_p vdd 0 dff_cell
Xld_qs q_s d13 vdd 0 inv_load_20_10
Xld_qp q_p d14 vdd 0 inv_load_20_10

Xcg_p a_in mode_i cin1_cg vdd 0 carry_gate_simd
Cld_cg cin1_cg 0 6.2f

.control
  set hcopypscolor = 1
  set color0 = white
  set color1 = black

  dc Vvin 0 1.8 0.002
  let gain_bal = deriv(v(vout_bal))
  let gain_sk  = deriv(v(vout_sk))
  meas dc vm_bal  WHEN v(vout_bal)=v(vin_dc)
  meas dc vm_sk   WHEN v(vout_sk)=v(vin_dc)
  meas dc vil_bal FIND v(vin_dc) WHEN gain_bal=-1 CROSS=1
  meas dc vih_bal FIND v(vin_dc) WHEN gain_bal=-1 CROSS=2
  meas dc vil_sk  FIND v(vin_dc) WHEN gain_sk=-1  CROSS=1
  meas dc vih_sk  FIND v(vin_dc) WHEN gain_sk=-1  CROSS=2
  let nml_bal = vil_bal
  let nmh_bal = 1.8 - vih_bal
  let nml_sk  = vil_sk
  let nmh_sk  = 1.8 - vih_sk
  echo "VTC Balanced (20L/10L): VM=$&vm_bal V, VIL=$&vil_bal V, VIH=$&vih_bal V, NML=$&nml_bal V, NMH=$&nmh_bal V"
  echo "VTC HI-Skew  (24L/5L):  VM=$&vm_sk V,  VIL=$&vil_sk V,  VIH=$&vih_sk V,  NML=$&nml_sk V,  NMH=$&nmh_sk V"

  set curplottitle = "AryanBisen-2025102010-Part1-Q2-Inverter-VTC-Balanced-vs-Skewed"
  hardcopy part1_q2_vtc_balanced_vs_skewed.eps v(vout_bal) v(vout_sk) v(vin_dc)

  tran 2p 8.2n

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-inv-load"
  hardcopy part1_q5_ovl_inv_load.eps v(a_in) v(y_inv_s)+2 v(y_inv_p)+2

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-pg-cell"
  hardcopy part1_q5_ovl_pg_cell.eps v(a_in) v(b_in)+2 v(p_s)+4 v(p_p)+4 v(g_s)+6 v(g_p)+6

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-and2-fast"
  hardcopy part1_q5_ovl_and2_fast.eps v(a_in) v(b_in)+2 v(y_and_s)+4 v(y_and_p)+4

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-grp-pg2"
  hardcopy part1_q5_ovl_grp_pg2.eps v(a_in) v(b_in)+2 v(pgrp_s)+4 v(pgrp_p)+4 v(ggrp_s)+6 v(ggrp_p)+6

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-pulse-gen"
  hardcopy part1_q5_ovl_pulse_gen.eps v(clk_in) v(clke_s)+2 v(clke_p)+2 xlimit 0 4.0n

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-domino-carry-c4"
  hardcopy part1_q5_ovl_domino_c4.eps v(clke_p) v(c0_in)+2 v(dyn_s)+4 v(dyn_p)+4 v(c4_s)+6 v(c4_p)+6

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-sum-xor-cell"
  hardcopy part1_q5_ovl_sum_xor.eps v(a_in) v(b_in)+2 v(s_s)+4 v(s_p)+4

  set curplottitle = "AryanBisen-2025102010-Part1-Q5-Overlay-dff-cell"
  hardcopy part1_q5_ovl_dff_cell.eps v(clk_in) v(b_in)+2 v(q_s)+4 v(q_p)+4

  set curplottitle = "AryanBisen-2025102010-Part2-Q2-carry-gate-simd"
  hardcopy part2_q2_ovl_carry_gate.eps v(mode_i) v(a_in)+2 v(cin1_cg)+4

  quit
.endc
.end
