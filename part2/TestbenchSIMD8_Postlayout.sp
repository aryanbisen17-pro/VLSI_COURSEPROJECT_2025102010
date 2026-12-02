Part-II (Q3 & Q4): 8-Bit SIMD-Reconfigurable vs Baseline Direct Domino CLA (Post-Layout)

.include TSMC_180nm.txt
.include part2/PostlayoutSIMD8.sp

.param T_CLK   = 2.0n
.param VDD_VAL = 1.8
.param A7_VAL  = 0

VDD_BASE  vdd_base  0 DC {VDD_VAL}
VDD_SIMD0 vdd_simd0 0 DC {VDD_VAL}
VDD_SIMD1 vdd_simd1 0 DC {VDD_VAL}
VDD_ACT   vdd_act   0 DC {VDD_VAL}

Vclk clk 0 PULSE(0 1.8 0 50p 50p {T_CLK/2 - 50p} {T_CLK})

V_A0 a0_in 0 DC 1.8
V_A1 a1_in 0 DC 1.8
V_A2 a2_in 0 DC 1.8
V_A3 a3_in 0 DC 1.8
V_A4 a4_in 0 DC 1.8
V_A5 a5_in 0 DC 1.8
V_A6 a6_in 0 DC 1.8
V_A7 a7_in 0 DC {A7_VAL}

V_B0 b0_in 0 DC 0
V_B1 b1_in 0 DC 0
V_B2 b2_in 0 DC 0
V_B3 b3_in 0 DC 0
V_B4 b4_in 0 DC 0
V_B5 b5_in 0 DC 0
V_B6 b6_in 0 DC 0
V_B7 b7_in 0 DC 0

V_C0    c0_in    0 PULSE(0 1.8 0.1n 50p 50p {T_CLK} {2*T_CLK})
V_B4ACT b4_act   0 PULSE(0 1.8 0.1n 50p 50p {T_CLK} {2*T_CLK})
V_MODE0 mode_0   0 DC 0
V_MODE1 mode_1   0 DC 1.8

Xbase
+ a0_in a1_in a2_in a3_in a4_in a5_in a6_in a7_in
+ b0_in b1_in b2_in b3_in b4_in b5_in b6_in b7_in
+ c0_in clk clk_eval_b
+ s0_b s1_b s2_b s3_b s4_b s5_b s6_b s7_b c4_b c8_b
+ s0_rb s1_rb s2_rb s3_rb s4_rb s5_rb s6_rb s7_rb c8_rb
+ vdd_base 0 CLA_8BIT_BASE

Xsimd0
+ a0_in a1_in a2_in a3_in a4_in a5_in a6_in a7_in
+ b0_in b1_in b2_in b3_in b4_in b5_in b6_in b7_in
+ c0_in mode_0 clk clk_eval_m0
+ s0_m0 s1_m0 s2_m0 s3_m0 s4_m0 s5_m0 s6_m0 s7_m0 c4_m0 cin1_m0 c8_m0
+ s0_rm0 s1_rm0 s2_rm0 s3_rm0 s4_rm0 s5_rm0 s6_rm0 s7_rm0 c8_rm0
+ vdd_simd0 0 CLA_8BIT_SIMD

Xsimd1
+ a0_in a1_in a2_in a3_in a4_in a5_in a6_in a7_in
+ b0_in b1_in b2_in b3_in b4_in b5_in b6_in b7_in
+ c0_in mode_1 clk clk_eval_m1
+ s0_m1 s1_m1 s2_m1 s3_m1 s4_m1 s5_m1 s6_m1 s7_m1 c4_m1 cin1_m1 c8_m1
+ s0_rm1 s1_rm1 s2_rm1 s3_rm1 s4_rm1 s5_rm1 s6_rm1 s7_rm1 c8_rm1
+ vdd_simd1 0 CLA_8BIT_SIMD

Xsimd1_act
+ a0_in a1_in a2_in a3_in a4_in a5_in a6_in a7_in
+ b0_in b1_in b2_in b3_in b4_act b5_in b6_in b7_in
+ c0_in mode_1 clk clk_eval_act
+ s0_a s1_a s2_a s3_a s4_a s5_a s6_a s7_a c4_a cin1_a c8_a
+ s0_ra s1_ra s2_ra s3_ra s4_ra s5_ra s6_ra s7_ra c8_ra
+ vdd_act 0 CLA_8BIT_SIMD

.control
  set dff_mode = 2
  source CharDFF_Dynamic.sp

  set hcopypscolor = 1
  set color0 = white
  set color1 = black

  * Case 1: A=0x7F, B=0x00, C0: 0->1 (s7_lh worst rising sum & Mode 0 vs Mode 1 isolation)
  tran 2p 5n
  meas tran t_clk2eval_m0  TRIG v(clk)          VAL=0.9 TD=2.8n FALL=1 TARG v(clk_eval_m0) VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_base_7f_s7 TRIG v(clk_eval_b)   VAL=0.9 TD=2.8n RISE=1 TARG v(s7_b)        VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_base_7f_c4 TRIG v(clk_eval_b)   VAL=0.9 TD=2.8n RISE=1 TARG v(c4_b)        VAL=0.9 TD=2.8n RISE=1
  meas tran v_base_c8_chk  MAX  v(c8_b)         FROM=3.0n TO=4.0n

  meas tran tpd_m0_7f_s7   TRIG v(clk_eval_m0)  VAL=0.9 TD=2.8n RISE=1 TARG v(s7_m0)       VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_m0_7f_c4   TRIG v(clk_eval_m0)  VAL=0.9 TD=2.8n RISE=1 TARG v(c4_m0)       VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_gate_7f    TRIG v(c4_m0)        VAL=0.9 TD=2.8n RISE=1 TARG v(cin1_m0)     VAL=0.9 TD=2.8n RISE=1
  meas tran v_m0_c8_chk    MAX  v(c8_m0)        FROM=3.0n TO=4.0n

  meas tran tpd_m1_s3      TRIG v(clk_eval_m1)  VAL=0.9 TD=2.8n RISE=1 TARG v(s3_m1)       VAL=0.9 TD=2.8n FALL=1
  meas tran tpd_m1_act_s7  TRIG v(clk_eval_act) VAL=0.9 TD=2.8n RISE=1 TARG v(s7_a)        VAL=0.9 TD=2.8n RISE=1
  meas tran v_cin1_m1_pk   MAX  v(cin1_m1)      FROM=3.0n TO=4.0n
  meas tran v_s7_m1_pk     MAX  v(s7_m1)        FROM=3.0n TO=4.0n
  meas tran v_s7_act_pk    MAX  v(s7_a)         FROM=3.0n TO=4.0n
  meas tran v_c8_act_pk    MAX  v(c8_a)         FROM=3.0n TO=4.0n

  let dtpd_7f_s  = tpd_m0_7f_s7 - tpd_base_7f_s7
  let dtpd_7f_ps = dtpd_7f_s * 1e12
  let dpen_7f    = (dtpd_7f_s / tpd_base_7f_s7) * 100
  let tpd_7f_b_ps  = tpd_base_7f_s7 * 1e12
  let tpd_7f_bc4_ps= tpd_base_7f_c4 * 1e12
  let tpd_7f_m0_ps = tpd_m0_7f_s7   * 1e12
  let tpd_7f_m0c4  = tpd_m0_7f_c4   * 1e12
  let tpd_gate7_ps = tpd_gate_7f    * 1e12
  let tpd_m1_ps    = tpd_m1_s3      * 1e12
  let tpd_act_ps   = tpd_m1_act_s7  * 1e12
  let cin1_leak_mv = v_cin1_m1_pk   * 1e3
  let s7_m1_leak_mv= v_s7_m1_pk     * 1e3

  set curplottitle = "AryanBisen-2025102010-Part2-Q3-Mode0vsMode1-Postlayout"
  hardcopy Part2_Q3_Mode0vsMode1_Postlayout.eps v(clk_eval_m1) v(cin1_m0)+2 v(s7_m0)+4 v(cin1_m1)+6 v(s7_m1)+8 v(s7_a)+10
* Zoomed Mode-0 delay penalty edge (C4 -> Cin1 -> S7_base vs. S7_simd0)
  set curplottitle = "AryanBisen-2025102010-Part2-Q4a-DelayPenalty-Zoom-Postlayout"
  hardcopy part2_q4a_delaypenalty_zoom.eps v(clk_eval_m0) v(c4_m0)+2 v(cin1_m0)+4 v(s7_b)+6 v(s7_m0)+6 xlimit 3.20n 4.35n

  * Millivolt-scale Mode-1 isolation zoom (cin1_m1 <= 4.27 mV, s7_m1 <= 2.75 mV)
  let cin1_m1_mv = v(cin1_m1) * 1e3
  let s7_m1_mv   = v(s7_m1)   * 1e3
  set curplottitle = "AryanBisen-2025102010-Part2-Q3-Mode1-Isolation-Zoom-Postlayout"
  hardcopy part2_q3_isolation_zoom.eps cin1_m1_mv s7_m1_mv xlimit 3.0n 4.5n ylimit -1 8
  set sv_c2e_m0      = "$&t_clk2eval_m0"
  set sv_7f_b_raw    = "$&tpd_base_7f_s7"
  set sv_7f_m0_raw   = "$&tpd_m0_7f_s7"
  set sv_m1_s3_raw   = "$&tpd_m1_s3"
  set sv_m1_act_raw  = "$&tpd_m1_act_s7"
  set sv_7f_b_ps     = "$&tpd_7f_b_ps"
  set sv_7f_bc4_ps   = "$&tpd_7f_bc4_ps"
  set sv_bc8_chk_v   = "$&v_base_c8_chk"
  set sv_7f_m0_ps    = "$&tpd_7f_m0_ps"
  set sv_7f_m0c4_ps  = "$&tpd_7f_m0c4"
  set sv_gate7_ps    = "$&tpd_gate7_ps"
  set sv_m0c8_chk_v  = "$&v_m0_c8_chk"
  set sv_dtpd_7f_ps  = "$&dtpd_7f_ps"
  set sv_dpen_7f_pct = "$&dpen_7f"
  set sv_tpd_m1_ps   = "$&tpd_m1_ps"
  set sv_tpd_act_ps  = "$&tpd_act_ps"
  set sv_cin1_mv     = "$&cin1_leak_mv"
  set sv_s7m1_mv     = "$&s7_m1_leak_mv"
  set sv_s7act_v     = "$&v_s7_act_pk"
  set sv_c8act_v     = "$&v_c8_act_pk"

  * Case 2: A=0xFF, B=0x00, C0: 0->1 (Course Q4a exact vector: s7_hl & c8_lh)
  alterparam A7_VAL = 1.8
  reset
  tran 2p 5n
  meas tran tpd_base_ff_c4   TRIG v(clk_eval_b)  VAL=0.9 TD=2.8n RISE=1 TARG v(c4_b)    VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_base_ff_s7   TRIG v(clk_eval_b)  VAL=0.9 TD=2.8n RISE=1 TARG v(s7_b)    VAL=0.9 TD=2.8n FALL=1
  meas tran tpd_base_ff_c8   TRIG v(clk_eval_b)  VAL=0.9 TD=2.8n RISE=1 TARG v(c8_b)    VAL=0.9 TD=2.8n RISE=1

  meas tran tpd_m0_ff_c4     TRIG v(clk_eval_m0) VAL=0.9 TD=2.8n RISE=1 TARG v(c4_m0)   VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_m0_ff_gate   TRIG v(c4_m0)       VAL=0.9 TD=2.8n RISE=1 TARG v(cin1_m0) VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_m0_ff_s7     TRIG v(clk_eval_m0) VAL=0.9 TD=2.8n RISE=1 TARG v(s7_m0)   VAL=0.9 TD=2.8n FALL=1
  meas tran tpd_m0_ff_c8     TRIG v(clk_eval_m0) VAL=0.9 TD=2.8n RISE=1 TARG v(c8_m0)   VAL=0.9 TD=2.8n RISE=1

  let dtpd_ff_s7_s   = tpd_m0_ff_s7 - tpd_base_ff_s7
  let dtpd_ff_c8_s   = tpd_m0_ff_c8 - tpd_base_ff_c8
  let dtpd_ff_s7_ps  = dtpd_ff_s7_s * 1e12
  let dtpd_ff_c8_ps  = dtpd_ff_c8_s * 1e12
  let dpen_ff_s7_pct = (dtpd_ff_s7_s / tpd_base_ff_s7) * 100
  let dpen_ff_c8_pct = (dtpd_ff_c8_s / tpd_base_ff_c8) * 100

  let tpd_ff_b_s7_ps = tpd_base_ff_s7 * 1e12
  let tpd_ff_b_c8_ps = tpd_base_ff_c8 * 1e12
  let tpd_ff_m0_s7_ps= tpd_m0_ff_s7   * 1e12
  let tpd_ff_m0_c8_ps= tpd_m0_ff_c8   * 1e12
  let tpd_ff_gate_ps = tpd_m0_ff_gate * 1e12

  set curplottitle = "AryanBisen-2025102010-Part2-Q4a-DelayPenalty-Postlayout"
  hardcopy Part2_Q4a_DelayPenalty_Postlayout.eps v(clk_eval_m0) v(c4_m0)+2 v(cin1_m0)+4 v(c8_b)+6 v(c8_m0)+8 v(s7_m0)+10
  set curplottitle = "AryanBisen-2025102010-Part2-Q4a-CaseFF-Zoom-Postlayout"
  hardcopy part2_q4a_caseff_zoom.eps v(clk_eval_m0) v(c4_m0)+2 v(cin1_m0)+4 v(c8_b)+6 v(c8_m0)+6 v(s7_b)+8 v(s7_m0)+8 xlimit 3.20n 4.30n

  let b_7f_v       = $sv_7f_b_raw
  let m0_7f_v      = $sv_7f_m0_raw
  let m1_s3_v      = $sv_m1_s3_raw
  let m1_act_v     = $sv_m1_act_raw
  let c2e_v        = $sv_c2e_m0
  let tpd_base_max = max(b_7f_v, max(tpd_base_ff_s7, tpd_base_ff_c8))
  let tpd_m0_max   = max(m0_7f_v, max(tpd_m0_ff_s7, tpd_m0_ff_c8))
  let tpd_m1_worst = max(m1_s3_v, m1_act_v)

  let t_cq          = $dyn_tcq_s
  let t_setup       = $dyn_tsetup_s
  let t_cq_ps       = t_cq * 1e12
  let t_min_base    = t_cq + tpd_base_max + t_setup
  let t_min_simd0   = t_cq + tpd_m0_max   + t_setup
  let t_min_simd1   = t_cq + tpd_m1_worst + t_setup
  let fmax_base_ghz = 1 / (t_min_base  * 1e9)
  let fmax_m0_ghz   = 1 / (t_min_simd0 * 1e9)
  let fmax_m1_ghz   = 1 / (t_min_simd1 * 1e9)

  let tclk_pwr      = max(t_min_simd0, 2 * (c2e_v + tpd_m0_max + t_setup + 50p))
  let fclk_pwr_ghz  = 1 / (tclk_pwr * 1e9)

  set sv_tpd_base_raw = "$&tpd_base_max"
  set sv_tpd_m0_raw   = "$&tpd_m0_max"
  set sv_tclk_pwr     = "$&tclk_pwr"
  set sv_fclk_pwr     = "$&fclk_pwr_ghz"
  set sv_tcq_ps       = "$&t_cq_ps"

  set sv_ff_b_s7_ps   = "$&tpd_ff_b_s7_ps"
  set sv_ff_b_c8_ps   = "$&tpd_ff_b_c8_ps"
  set sv_ff_m0_s7_ps  = "$&tpd_ff_m0_s7_ps"
  set sv_ff_m0_c8_ps  = "$&tpd_ff_m0_c8_ps"
  set sv_ff_gate_ps   = "$&tpd_ff_gate_ps"
  set sv_dtpd_ff_s7   = "$&dtpd_ff_s7_ps"
  set sv_dpen_ff_s7   = "$&dpen_ff_s7_pct"
  set sv_dtpd_ff_c8   = "$&dtpd_ff_c8_ps"
  set sv_dpen_ff_c8   = "$&dpen_ff_c8_pct"
  set sv_fmax_base    = "$&fmax_base_ghz"
  set sv_fmax_m0      = "$&fmax_m0_ghz"
  set sv_fmax_m1      = "$&fmax_m1_ghz"

  * Case 3 (Q4b & Q4c): 10-cycle power and EDP on A=0x7F at T_CLK = $sv_tclk_pwr
  alterparam A7_VAL = 0
  alterparam T_CLK  = $sv_tclk_pwr
  reset
 
  let t_start = 2 * $sv_tclk_pwr
  let t_end   = 12 * $sv_tclk_pwr
  let t_sim   = 13 * $sv_tclk_pwr
  set sv_tstart = "$&t_start"
  set sv_tend   = "$&t_end"
  set sv_tsim   = "$&t_sim"

  tran 5p $sv_tsim

  meas tran s7_rb_min  MIN v(s7_rb)  FROM=$sv_tstart TO=$sv_tend
  meas tran s7_rb_max  MAX v(s7_rb)  FROM=$sv_tstart TO=$sv_tend
  meas tran s7_rm0_min MIN v(s7_rm0) FROM=$sv_tstart TO=$sv_tend
  meas tran s7_rm0_max MAX v(s7_rm0) FROM=$sv_tstart TO=$sv_tend

  let p_base_t  = v(vdd_base)  * -i(vdd_base)
  let p_simd0_t = v(vdd_simd0) * -i(vdd_simd0)
  let p_simd1_t = v(vdd_simd1) * -i(vdd_simd1)
  let p_act_t   = v(vdd_act)   * -i(vdd_act)

  meas tran p_avg_base  AVG p_base_t  FROM=$sv_tstart TO=$sv_tend
  meas tran p_avg_simd0 AVG p_simd0_t FROM=$sv_tstart TO=$sv_tend
  meas tran p_avg_simd1 AVG p_simd1_t FROM=$sv_tstart TO=$sv_tend
  meas tran p_avg_act   AVG p_act_t   FROM=$sv_tstart TO=$sv_tend

  let pwr_pen_pct  = ((p_avg_simd0 - p_avg_base) / p_avg_base) * 100
  let pwr_sav_m1   = ((p_avg_simd0 - p_avg_simd1) / p_avg_simd0) * 100

  let tb_r     = $sv_tpd_base_raw
  let t0_r     = $sv_tpd_m0_raw
  let t1_s3_r  = $sv_m1_s3_raw
  let t1_act_r = $sv_m1_act_raw

  let edp_base_fjps        = p_avg_base  * tb_r * tb_r * 1e27
  let edp_simd0_fjps       = p_avg_simd0 * t0_r * t0_r * 1e27
  let edp_m1_dual_active   = p_avg_act   * t1_act_r * t1_act_r * 1e27
  let edp_m1_single_lane   = p_avg_simd1 * t1_s3_r  * t1_s3_r  * 1e27
  let edp_pen_pct          = ((edp_simd0_fjps - edp_base_fjps) / edp_base_fjps) * 100

  let p_base_mw  = p_avg_base  * 1e3
  let p_simd0_mw = p_avg_simd0 * 1e3
  let p_simd1_mw = p_avg_simd1 * 1e3
  let p_act_mw   = p_avg_act   * 1e3

  let pb_mw = p_base_t  * 1e3
  let p0_mw = p_simd0_t * 1e3
  let p1_mw = p_simd1_t * 1e3
  set curplottitle = "AryanBisen-2025102010-Part2-Q4b-Power10Cycles-Postlayout"
  hardcopy Part2_Q4b_Power10Cycles_Postlayout.eps pb_mw p0_mw+20 p1_mw+40
  let dt_raw = time - $sv_tstart
  let p_mask = (dt_raw > 0)
  let dt_run = dt_raw * p_mask + 1e-12 * (1 - p_mask)
  let prun_base = (integ(p_base_t  * p_mask) / dt_run) * 1e3
  let prun_m0   = (integ(p_simd0_t * p_mask) / dt_run) * 1e3
  let prun_m1   = (integ(p_simd1_t * p_mask) / dt_run) * 1e3
  let prun_act  = (integ(p_act_t   * p_mask) / dt_run) * 1e3
  let t_x0 = $sv_tstart + 50p
  set sv_tx0 = "$&t_x0"
  set curplottitle = "AryanBisen-2025102010-Part2-Q4b-RunningAvgPower-Postlayout"
  hardcopy part2_q4b_running_avg_power.eps prun_base prun_m0 prun_m1 prun_act xlimit $sv_tx0 $sv_tend ylimit 0 4.0
  echo "Part-II 8-Bit SIMD vs Baseline Domino CLA (Post-Layout, A=0xFF/0x00 and A=0x7F/0x00 C0:0->1):"
  echo "case_7f baseline s7_lh=$sv_7f_b_ps ps c4=$sv_7f_bc4_ps ps c8_chk=$sv_bc8_chk_v V"
  echo "case_7f simd_m0  s7_lh=$sv_7f_m0_ps ps c4=$sv_7f_m0c4_ps ps gate=$sv_gate7_ps ps c8_chk=$sv_m0c8_chk_v V delay_penalty_7f=$sv_dtpd_7f_ps ps ($sv_dpen_7f_pct pct)"
  echo "case_ff baseline s7_hl=$sv_ff_b_s7_ps ps c8_lh=$sv_ff_b_c8_ps ps"
  echo "case_ff simd_m0  s7_hl=$sv_ff_m0_s7_ps ps c8_lh=$sv_ff_m0_c8_ps ps gate=$sv_ff_gate_ps ps delay_penalty_ff_s7=$sv_dtpd_ff_s7 ps ($sv_dpen_ff_s7 pct) delay_penalty_ff_c8=$sv_dtpd_ff_c8 ps ($sv_dpen_ff_c8 pct)"
  echo "simd_m1_tpd lane0_s3=$sv_tpd_m1_ps ps lane1_s7_lh=$sv_tpd_act_ps ps"
  echo "mode1_isolation max_cin1=$sv_cin1_mv mV max_s7_glitch=$sv_s7m1_mv mV active_s7=$sv_s7act_v V active_c8=$sv_c8act_v V"
  echo "dff_char tcq=$sv_tcq_ps ps tsetup=$dyn_tsetup_s thold=$dyn_thold_s"
  echo "fmax_sync base=$sv_fmax_base GHz m0=$sv_fmax_m0 GHz m1=$sv_fmax_m1 GHz"
  echo "power_10cycle fmax_op=$sv_fclk_pwr GHz T=$sv_tclk_pwr s"
  echo "s7_rb_min=$&s7_rb_min V s7_rb_max=$&s7_rb_max V s7_rm0_min=$&s7_rm0_min V s7_rm0_max=$&s7_rm0_max V"
  echo "pavg base=$&p_base_mw mW m0=$&p_simd0_mw mW m1=$&p_simd1_mw mW m1_act=$&p_act_mw mW"
  echo "power_penalty=$&pwr_pen_pct pct m1_savings=$&pwr_sav_m1 pct"
  echo "edp base=$&edp_base_fjps fJ*ps m0=$&edp_simd0_fjps fJ*ps m1_dual_active=$&edp_m1_dual_active fJ*ps m1_single_lane=$&edp_m1_single_lane fJ*ps penalty=$&edp_pen_pct pct"
  quit
.endc
.end
