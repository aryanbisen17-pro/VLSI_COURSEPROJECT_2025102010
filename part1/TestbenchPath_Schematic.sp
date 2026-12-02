Part-I (Q6, Q8-Q11): 4-Bit Domino CLA - Functional, Critical Path, fmax & Power (Schematic)

.include TSMC_180nm.txt
.include part1/SchematicDomino.sp

.param T_CLK     = 2.0n
.param VDD_VAL   = 1.8
.param FUNC_MODE = 0
.param C0_V1     = 0
.param C0_V2     = 1.8
.param DA0       = 0
.param DA1       = 0
.param DA2       = 0
.param DA3       = 0
.param DB0       = 1.8
.param DB1       = 1.8
.param DB2       = 1.8
.param DB3       = 0

VDD vdd 0 DC {VDD_VAL}

Vclk   clk      0 PULSE(0 1.8 0 50p 50p {T_CLK/2 - 50p} {T_CLK})
V_FSEL func_sel 0 DC {FUNC_MODE}

V_DA0 d_a0 0 DC {DA0}
V_DA1 d_a1 0 DC {DA1}
V_DA2 d_a2 0 DC {DA2}
V_DA3 d_a3 0 DC {DA3}
V_DB0 d_b0 0 DC {DB0}
V_DB1 d_b1 0 DC {DB1}
V_DB2 d_b2 0 DC {DB2}
V_DB3 d_b3 0 DC {DB3}
V_DC0 d_c0 0 PULSE({C0_V1} {C0_V2} 0.1n 50p 50p {T_CLK} {2*T_CLK})

* Multi-cycle functional vectors (v1:0+0+0, v2:5+3+0, v3:5+A+1, v4:F+0+0)
V_FA0 f_a0 0 PWL(0 0 1.2n 0 1.25n 1.8)
V_FA1 f_a1 0 PWL(0 0 5.2n 0 5.25n 1.8)
V_FA2 f_a2 0 PWL(0 0 1.2n 0 1.25n 1.8)
V_FA3 f_a3 0 PWL(0 0 5.2n 0 5.25n 1.8)
V_FB0 f_b0 0 PWL(0 0 1.2n 0 1.25n 1.8 3.2n 1.8 3.25n 0)
V_FB1 f_b1 0 PWL(0 0 1.2n 0 1.25n 1.8 5.2n 1.8 5.25n 0)
V_FB2 f_b2 0 DC 0
V_FB3 f_b3 0 PWL(0 0 3.2n 0 3.25n 1.8 5.2n 1.8 5.25n 0)
V_FC0 f_c0 0 PWL(0 0 3.2n 0 3.25n 1.8 5.2n 1.8 5.25n 0)

B_A0 a0_in 0 V = (v(func_sel) > 0.9) ? v(f_a0) : v(d_a0)
B_A1 a1_in 0 V = (v(func_sel) > 0.9) ? v(f_a1) : v(d_a1)
B_A2 a2_in 0 V = (v(func_sel) > 0.9) ? v(f_a2) : v(d_a2)
B_A3 a3_in 0 V = (v(func_sel) > 0.9) ? v(f_a3) : v(d_a3)
B_B0 b0_in 0 V = (v(func_sel) > 0.9) ? v(f_b0) : v(d_b0)
B_B1 b1_in 0 V = (v(func_sel) > 0.9) ? v(f_b1) : v(d_b1)
B_B2 b2_in 0 V = (v(func_sel) > 0.9) ? v(f_b2) : v(d_b2)
B_B3 b3_in 0 V = (v(func_sel) > 0.9) ? v(f_b3) : v(d_b3)
B_C0 c0_in 0 V = (v(func_sel) > 0.9) ? v(f_c0) : v(d_c0)

Xdff_a0 a0_in clk a0 a0_b vdd 0 dff_cell
Xdff_a1 a1_in clk a1 a1_b vdd 0 dff_cell
Xdff_a2 a2_in clk a2 a2_b vdd 0 dff_cell
Xdff_a3 a3_in clk a3 a3_b vdd 0 dff_cell
Xdff_b0 b0_in clk b0 b0_b vdd 0 dff_cell
Xdff_b1 b1_in clk b1 b1_b vdd 0 dff_cell
Xdff_b2 b2_in clk b2 b2_b vdd 0 dff_cell
Xdff_b3 b3_in clk b3 b3_b vdd 0 dff_cell
Xdff_c0 c0_in clk c0 c0_b vdd 0 dff_cell

Xpls clk clk_eval vdd 0 Pulse_Generator

Xpg_bank a0 a1 a2 a3 b0 b1 b2 b3 p0 p1 p2 p3 g0 g1 g2 g3 p10 g10 p32 g32 p20 p30 vdd 0 P_G_Gen

Xcla_carry c0 p0 p1 p2 p3 g0 g1 g2 g3 p10 g10 p32 g32 p20 p30 clk_eval
+ c1 c2 c3 c4 dyn_c1 dyn_c2 dyn_c3 dyn_c4 vdd 0 Domino_Carry_C1_C4

Xsum_bank p0 p1 p2 p3 c0 c1 c2 c3 s0 s1 s2 s3 vdd 0 Sum_XOR

Xload_s0 s0 s0_inv vdd 0 inv_load_20_10
Xload_s1 s1 s1_inv vdd 0 inv_load_20_10
Xload_s2 s2 s2_inv vdd 0 inv_load_20_10
Xload_s3 s3 s3_inv vdd 0 inv_load_20_10
Xload_c4 c4 c4_inv vdd 0 inv_load_20_10

Xdff_s0 s0 clk s0_reg s0_reg_b vdd 0 dff_cell
Xdff_s1 s1 clk s1_reg s1_reg_b vdd 0 dff_cell
Xdff_s2 s2 clk s2_reg s2_reg_b vdd 0 dff_cell
Xdff_s3 s3 clk s3_reg s3_reg_b vdd 0 dff_cell
Xdff_c4 c4 clk c4_reg c4_reg_b vdd 0 dff_cell

.control
  set dff_mode = 0
  source CharDFF_Dynamic.sp

  * Case A: A=0x0, B=0x7, C0: 0->1 (s3_lh critical rising sum)
  tran 2p 6n
  meas tran t_clk2eval TRIG v(clk)      VAL=0.9 TD=2.8n FALL=1 TARG v(clk_eval) VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_s0_hl  TRIG v(c0)       VAL=0.9 TD=2.0n RISE=1 TARG v(s0)       VAL=0.9 TD=2.0n FALL=1
  meas tran tpd_s1_hl  TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(s1)       VAL=0.9 TD=2.8n FALL=1
  meas tran tpd_s2_hl  TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(s2)       VAL=0.9 TD=2.8n FALL=1
  meas tran tpd_s3_lh  TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(s3)       VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_c3_lh  TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(c3)       VAL=0.9 TD=2.8n RISE=1
  meas tran v_07_s3reg FIND v(s3_reg)   AT=4.5n

  let t_c2e_ps  = t_clk2eval * 1e12
  let tpd_s0_ps = tpd_s0_hl  * 1e12
  let tpd_s1_ps = tpd_s1_hl  * 1e12
  let tpd_s2_ps = tpd_s2_hl  * 1e12
  let tpd_s3_ps = tpd_s3_lh  * 1e12
  let tpd_c3_ps = tpd_c3_lh  * 1e12
  set sv_c2e_raw   = "$&t_clk2eval"
  set sv_s3lh_raw  = "$&tpd_s3_lh"
  set sv_c2e_ps    = "$&t_c2e_ps"
  set sv_s0_ps     = "$&tpd_s0_ps"
  set sv_s1_ps     = "$&tpd_s1_ps"
  set sv_s2_ps     = "$&tpd_s2_ps"
  set sv_s3_ps     = "$&tpd_s3_ps"
  set sv_c3_ps     = "$&tpd_c3_ps"
  set sv_07_s3reg  = "$&v_07_s3reg"
set hcopypscolor = 1
  set color0 = white
  set color1 = black
  set curplottitle = "AryanBisen-2025102010-Part1-Q9-Case07-RisingS3-Schematic"
  hardcopy Part1_Q9_Case07_RisingS3_Schematic.eps v(clk) v(clk_eval)+2 v(c0)+4 v(c3)+6 v(s3)+8 v(s3_reg)+10
  set curplottitle = "AryanBisen-2025102010-Part1-Q9-CriticalPath-Zoom-Schematic"
  hardcopy Part1_Q9_CriticalPath_Zoom_Schematic.eps v(clk_eval) v(c3)+2 v(s3)+4 xlimit 3.10n 4.10n
  * Case B: A=0xF, B=0x0, C0: 0->1 (Q9 critical carry out c4_lh & s3_hl)
  alterparam DA0 = 1.8
  alterparam DA1 = 1.8
  alterparam DA2 = 1.8
  alterparam DA3 = 1.8
  alterparam DB0 = 0
  alterparam DB1 = 0
  alterparam DB2 = 0
  alterparam DB3 = 0
  reset
  tran 2p 6n
  meas tran tpd_ff_c3_lh TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(c3) VAL=0.9 TD=2.8n RISE=1
  meas tran tpd_ff_s3_hl TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(s3) VAL=0.9 TD=2.8n FALL=1
  meas tran tpd_ff_c4_lh TRIG v(clk_eval) VAL=0.9 TD=2.8n RISE=1 TARG v(c4) VAL=0.9 TD=2.8n RISE=1
  meas tran v_c4_chk     MAX  v(c4)       FROM=3.0n TO=4.0n
  meas tran v_s3reg_chk  FIND v(s3_reg)   AT=4.5n
  meas tran v_c4reg_chk  FIND v(c4_reg)   AT=4.5n

  let s3_07_v       = $sv_s3lh_raw
  let c2e_v         = $sv_c2e_raw
  let tpd_max       = max(s3_07_v, max(tpd_ff_s3_hl, tpd_ff_c4_lh))
  let t_cq          = $dyn_tcq_s
  let t_setup       = $dyn_tsetup_s
  let t_hold        = $dyn_thold_s
  let t_cq_ps       = t_cq * 1e12

  let t_min_doc     = tpd_max + t_setup + t_hold
  let t_min_sync    = t_cq + tpd_max + t_setup
  let t_min_50pct   = max(t_min_sync, 2 * (c2e_v + tpd_max + t_setup + 40p))

  let f_max_doc_ghz = 1 / (t_min_doc   * 1e9)
  let f_max_syn_ghz = 1 / (t_min_sync  * 1e9)
  let f_max_op_ghz  = 1 / (t_min_50pct * 1e9)

  let tpd_ff_s3_ps  = tpd_ff_s3_hl * 1e12
  let tpd_ff_c4_ps  = tpd_ff_c4_lh * 1e12
  let tpd_ff_c3_ps  = tpd_ff_c3_lh * 1e12
  let tpd_max_ps    = tpd_max * 1e12

  set hcopypscolor = 1
  set color0 = white
  set color1 = black
  set curplottitle = "AryanBisen-2025102010-Part1-Q9-CriticalPath-Schematic"
  hardcopy Part1_Q9_CriticalPath_Schematic.eps v(clk) v(clk_eval)+2 v(c0)+4 v(c3)+6 v(s3)+8 v(c4)+10

  set sv_tpd_raw   = "$&tpd_max"
  set sv_tcq_ps    = "$&t_cq_ps"
  set sv_tclk_op   = "$&t_min_50pct"
  set sv_ff_s3_ps  = "$&tpd_ff_s3_ps"
  set sv_ff_c4_ps  = "$&tpd_ff_c4_ps"
  set sv_ff_c3_ps  = "$&tpd_ff_c3_ps"
  set sv_c4chk     = "$&v_c4_chk"
  set sv_tpd_ps    = "$&tpd_max_ps"
  set sv_fdoc_ghz  = "$&f_max_doc_ghz"
  set sv_fsyn_ghz  = "$&f_max_syn_ghz"
  set sv_fop_ghz   = "$&f_max_op_ghz"
  set sv_s3reg     = "$&v_s3reg_chk"
  set sv_c4reg     = "$&v_c4reg_chk"

  alterparam T_CLK = $sv_tclk_op
  reset
  let t_pstart = 2 * $sv_tclk_op
  let t_pend   = 12 * $sv_tclk_op
  let t_psim   = 13 * $sv_tclk_op
  set sv_tstart = "$&t_pstart"
  set sv_tend   = "$&t_pend"
  set sv_tsim   = "$&t_psim"

  tran 2p $sv_tsim

  meas tran s3reg_min_op MIN v(s3_reg) FROM=$sv_tstart TO=$sv_tend
  meas tran s3reg_max_op MAX v(s3_reg) FROM=$sv_tstart TO=$sv_tend
  meas tran c4reg_min_op MIN v(c4_reg) FROM=$sv_tstart TO=$sv_tend
  meas tran c4reg_max_op MAX v(c4_reg) FROM=$sv_tstart TO=$sv_tend

  let pwr_w  = v(vdd) * -i(vdd)
  let pwr_mw = pwr_w * 1e3
  meas tran p_avg_w AVG pwr_w FROM=$sv_tstart TO=$sv_tend

  let tpd_r    = $sv_tpd_raw
  let p_avg_mw = p_avg_w * 1e3
  let pdp_fj   = p_avg_w * tpd_r * 1e15

  set sv_pavg_mw  = "$&p_avg_mw"
  set sv_pdp_fj   = "$&pdp_fj"
  set sv_s3min_op = "$&s3reg_min_op"
  set sv_s3max_op = "$&s3reg_max_op"
  set sv_c4min_op = "$&c4reg_min_op"
  set sv_c4op     = "$&c4reg_max_op"

  set curplottitle = "AryanBisen-2025102010-Part1-Q11-Power-At-fmax-Schematic"
  hardcopy Part1_Q11_Power_Schematic.eps pwr_mw
let dt_raw = time - $sv_tstart
  let p_mask = (dt_raw > 0)
  let dt_run = dt_raw * p_mask + 1e-12 * (1 - p_mask)
  let pavg_run_mw = integ(pwr_mw * p_mask) / dt_run
  let t_x0 = $sv_tstart + 50p
  set sv_tx0 = "$&t_x0"
  set curplottitle = "AryanBisen-2025102010-Part1-Q11-RunningAvgPower-Schematic"
  hardcopy Part1_Q11_RunningAvgPower_Schematic.eps pavg_run_mw xlimit $sv_tx0 $sv_tend ylimit 0 3.5
  * Q6 Functional 4-vector sweep & plot (v1..v4)
  alterparam T_CLK     = 2.0n
  alterparam FUNC_MODE = 1.8
  reset
  tran 5p 10n
  set curplottitle = "AryanBisen-2025102010-Part1-Q6-Functional-Schematic"
  hardcopy Part1_Q6_Functional_Schematic.eps v(clk) v(s0_reg)+2 v(s1_reg)+4 v(s2_reg)+6 v(s3_reg)+8 v(c4_reg)+10

  meas tran v1_s0 FIND v(s0_reg) AT=3.5n
  meas tran v1_s1 FIND v(s1_reg) AT=3.5n
  meas tran v1_s2 FIND v(s2_reg) AT=3.5n
  meas tran v1_s3 FIND v(s3_reg) AT=3.5n
  meas tran v1_c4 FIND v(c4_reg) AT=3.5n
  meas tran v2_s0 FIND v(s0_reg) AT=5.5n
  meas tran v2_s1 FIND v(s1_reg) AT=5.5n
  meas tran v2_s2 FIND v(s2_reg) AT=5.5n
  meas tran v2_s3 FIND v(s3_reg) AT=5.5n
  meas tran v2_c4 FIND v(c4_reg) AT=5.5n
  meas tran v3_s0 FIND v(s0_reg) AT=7.5n
  meas tran v3_s1 FIND v(s1_reg) AT=7.5n
  meas tran v3_s2 FIND v(s2_reg) AT=7.5n
  meas tran v3_s3 FIND v(s3_reg) AT=7.5n
  meas tran v3_c4 FIND v(c4_reg) AT=7.5n
  meas tran v4_s0 FIND v(s0_reg) AT=9.5n
  meas tran v4_s1 FIND v(s1_reg) AT=9.5n
  meas tran v4_s2 FIND v(s2_reg) AT=9.5n
  meas tran v4_s3 FIND v(s3_reg) AT=9.5n
  meas tran v4_c4 FIND v(c4_reg) AT=9.5n

  echo "Part-I 4-Bit Domino CLA Summary (Schematic, Both A=0x0/B=0x7 and A=0xF/B=0x0 C0:0->1):"
  echo "clk_to_eval=$sv_c2e_ps ps"
  echo "case_07 s0=$sv_s0_ps ps s1=$sv_s1_ps ps s2=$sv_s2_ps ps s3_lh=$sv_s3_ps ps c3=$sv_c3_ps ps s3_reg=$sv_07_s3reg V"
  echo "case_ff c3=$sv_ff_c3_ps ps s3_hl=$sv_ff_s3_ps ps c4_lh=$sv_ff_c4_ps ps c4_chk=$sv_c4chk V s3_reg=$sv_s3reg V c4_reg=$sv_c4reg V"
  echo "tpd_max=$sv_tpd_ps ps"
  echo "dff_char tcq=$sv_tcq_ps ps tsetup=$dyn_tsetup_s thold=$dyn_thold_s"
  echo "fmax_doc=$sv_fdoc_ghz GHz fmax_sync=$sv_fsyn_ghz GHz fmax_op=$sv_fop_ghz GHz (T=$sv_tclk_op s)"
  echo "fmax_op_check s3_min=$sv_s3min_op V s3_max=$sv_s3max_op V c4_min=$sv_c4min_op V c4_max=$sv_c4op V"
  echo "pavg=$sv_pavg_mw mW pdp=$sv_pdp_fj fJ"
  echo "v1 (0+0+0 -> 0_0000): $&v1_c4, $&v1_s3, $&v1_s2, $&v1_s1, $&v1_s0"
  echo "v2 (5+3+0 -> 0_1000): $&v2_c4, $&v2_s3, $&v2_s2, $&v2_s1, $&v2_s0"
  echo "v3 (5+A+1 -> 1_0000): $&v3_c4, $&v3_s3, $&v3_s2, $&v3_s1, $&v3_s0"
  echo "v4 (F+0+0 -> 0_1111): $&v4_c4, $&v4_s3, $&v4_s2, $&v4_s1, $&v4_s0"
  quit
.endc
.end
