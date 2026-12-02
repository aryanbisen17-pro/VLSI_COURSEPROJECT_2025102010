* Shared Dynamic DFF Characterization Helper (no hardcoded tcq/tsetup/thold)
* Usage: set dff_mode = 0 (SchematicDomino) | 1 (PostlayoutDomino) | 2 (PostlayoutSIMD8)
*        source CharDFF_Dynamic.sp
* Returns Nutmeg shell vars: dyn_tcq_s, dyn_tsetup_s, dyn_thold_s and restores main circuit via setcirc 3.
Vdummy_char n_dum_char 0 0
.control
  if $dff_mode eq 0
    set char_tmp_file = "ng_dff_char_0.sp"
  end
  if $dff_mode eq 1
    set char_tmp_file = "ng_dff_char_1.sp"
  end
  if $dff_mode eq 2
    set char_tmp_file = "ng_dff_char_2.sp"
  end
  echo "* Auto-generated DFF characterization sub-circuit (mode=$dff_mode)" > $char_tmp_file
  echo ".include TSMC_180nm.txt" >> $char_tmp_file
  if $dff_mode eq 0
    echo ".include part1/SchematicDomino.sp" >> $char_tmp_file
  end
  if $dff_mode eq 1
    echo ".include part1/PostlayoutDomino.sp" >> $char_tmp_file
  end
  if $dff_mode eq 2
    echo ".include part1/PostlayoutDomino.sp" >> $char_tmp_file
  end
  echo ".param T_SU_TEST = 500p" >> $char_tmp_file
  echo ".param T_HD_TEST = 100p" >> $char_tmp_file
  echo "VDD_C  vdd_c 0 DC 'VDD_VAL'" >> $char_tmp_file
  echo "VDD_CL vdd_l 0 DC 'VDD_VAL'" >> $char_tmp_file
  echo "VCLK_C clk_c 0 PWL(" >> $char_tmp_file
  echo "+  0.00n 0   0.20n 0   0.22n 1.8   0.80n 1.8   0.82n 0" >> $char_tmp_file
  echo "+  2.00n 0   2.02n 1.8 4.00n 1.8   4.02n 0" >> $char_tmp_file
  echo "+  6.00n 0   6.02n 1.8 8.00n 1.8   8.02n 0" >> $char_tmp_file
  echo "+ 10.00n 0  10.02n 1.8 11.00n 1.8  11.02n 0" >> $char_tmp_file
  echo "+ 12.00n 0  12.02n 1.8 13.00n 1.8  13.02n 0" >> $char_tmp_file
  echo "+ 14.00n 0  14.02n 1.8 16.00n 1.8  16.02n 0" >> $char_tmp_file
  echo "+ 18.00n 0  18.02n 1.8 20.00n 1.8 )" >> $char_tmp_file
  echo "VD_C d_c 0 PWL(" >> $char_tmp_file
  echo "+  0.00n 0" >> $char_tmp_file
  echo "+  1.00n 0   1.02n 1.8" >> $char_tmp_file
  echo "+ '6.0n - T_SU_TEST'  1.8  '6.0n - T_SU_TEST + 20p'  0" >> $char_tmp_file
  echo "+  8.50n 0   8.52n 1.8" >> $char_tmp_file
  echo "+ '10.0n + T_HD_TEST' 1.8  '10.0n + T_HD_TEST + 20p' 0" >> $char_tmp_file
  echo "+ '14.0n - T_SU_TEST' 0    '14.0n - T_SU_TEST + 20p' 1.8" >> $char_tmp_file
  echo "+ 16.50n 1.8 16.52n 0" >> $char_tmp_file
  echo "+ '18.0n + T_HD_TEST' 0    '18.0n + T_HD_TEST + 20p' 1.8 )" >> $char_tmp_file
  echo "Xdff_c d_c clk_c q_c qb_c vdd_c 0 dff_cell" >> $char_tmp_file
  echo "Xload_c q_c q_cl vdd_l 0 inv_load_20_10" >> $char_tmp_file
  echo ".end" >> $char_tmp_file

  source $char_tmp_file
  tran 2p 20n
  meas tran tcq_lh TRIG v(clk_c) VAL=0.9 TD=1.8n RISE=1 TARG v(q_c) VAL=0.9 TD=1.8n RISE=1
  meas tran tcq_hl TRIG v(clk_c) VAL=0.9 TD=5.8n RISE=1 TARG v(q_c) VAL=0.9 TD=5.8n FALL=1
  let tcq_lh_ps = tcq_lh * 1e12
  let tcq_hl_ps = tcq_hl * 1e12
  let tcq_max = max(tcq_lh, tcq_hl)
  let tcq_max_ps = tcq_max * 1e12
  let lim_hl_v = 1.05 * tcq_hl
  let lim_lh_v = 1.05 * tcq_lh
  set lim_hl_s = "$&lim_hl_v"
  set lim_lh_s = "$&lim_lh_v"
  set dyn_tcq_s = "$&tcq_max"
  set dyn_tcq_lh_s = "$&tcq_lh_ps"
  set dyn_tcq_hl_s = "$&tcq_hl_ps"
  set dyn_tcq_ps_s = "$&tcq_max_ps"

  set dyn_tsetup_s = "500p"
  set dyn_tsetup_hl_s = "500p"
  set dyn_tsetup_lh_s = "500p"
  foreach su_val 140p 120p 100p 90p 80p 70p 60p 50p 40p 35p 30p 25p 20p
    alterparam T_SU_TEST = $su_val
    reset
    tran 2p 16n
    meas tran tcq_su_hl TRIG v(clk_c) VAL=0.9 TD=5.8n  RISE=1 TARG v(q_c) VAL=0.9 TD=5.8n  FALL=1
    meas tran tcq_su_lh TRIG v(clk_c) VAL=0.9 TD=13.8n RISE=1 TARG v(q_c) VAL=0.9 TD=13.8n RISE=1
    let lhl = $lim_hl_s
    let llh = $lim_lh_s
    if (tcq_su_hl <= lhl & tcq_su_hl > 0)
      set dyn_tsetup_hl_s = "$su_val"
    end
    if (tcq_su_lh <= llh & tcq_su_lh > 0)
      set dyn_tsetup_lh_s = "$su_val"
    end
    if (tcq_su_hl <= lhl & tcq_su_hl > 0 & tcq_su_lh <= llh & tcq_su_lh > 0)
      set dyn_tsetup_s = "$su_val"
    end
  end

  alterparam T_SU_TEST = 500p
  set dyn_thold_s = "100p"
  set dyn_thold_lh_s = "100p"
  set dyn_thold_hl_s = "100p"
  foreach hd_val 60p 40p 25p 15p 10p 5p 0p -5p -10p
    alterparam T_HD_TEST = $hd_val
    reset
    tran 2p 20n
    meas tran tcq_hd_lh TRIG v(clk_c) VAL=0.9 TD=9.8n  RISE=1 TARG v(q_c) VAL=0.9 TD=9.8n  RISE=1
    meas tran tcq_hd_hl TRIG v(clk_c) VAL=0.9 TD=17.8n RISE=1 TARG v(q_c) VAL=0.9 TD=17.8n FALL=1
    let llh = $lim_lh_s
    let lhl = $lim_hl_s
    if (tcq_hd_lh <= llh & tcq_hd_lh > 0)
      set dyn_thold_lh_s = "$hd_val"
    end
    if (tcq_hd_hl <= lhl & tcq_hd_hl > 0)
      set dyn_thold_hl_s = "$hd_val"
    end
    if (tcq_hd_lh <= llh & tcq_hd_lh > 0 & tcq_hd_hl <= lhl & tcq_hd_hl > 0)
      set dyn_thold_s = "$hd_val"
    end
  end

  destroy all
  shell rm -f $char_tmp_file
  setcirc 3
.endc
.end
