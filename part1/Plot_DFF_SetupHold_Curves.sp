* Part-I Q4: DFF Setup-Time & Hold-Time Sweep Curves (Schematic vs. Flat Post-Layout)
.include TSMC_180nm.txt
.include part1/SchematicDomino_sch.sp
.include part1/PostlayoutDomino.sp

VDD vdd 0 DC 1.8

* Init rising edge at 0.50n (latches Q_lh=0, Q_hl=1.8); Test rising edge at 3.00n
Vclk  clk  0 PWL(0 0 0.50n 0 0.52n 1.8 1.00n 1.8 1.02n 0 3.00n 0 3.02n 1.8 4.50n 1.8)
Vd_lh d_lh 0 PULSE(0 1.8 2.5n 20p 20p 5.0n 10.0n)
Vd_hl d_hl 0 PULSE(1.8 0 2.5n 20p 20p 5.0n 10.0n)

Xdff_lh_sch  d_lh clk q_lh_sch  qb_lh_sch  vdd 0 dff_cell_sch
Xld_lh_sch   q_lh_sch  ql_lh_sch  vdd 0 inv_load_20_10_sch
Xdff_hl_sch  d_hl clk q_hl_sch  qb_hl_sch  vdd 0 dff_cell_sch
Xld_hl_sch   q_hl_sch  ql_hl_sch  vdd 0 inv_load_20_10_sch

Xdff_lh_post d_lh clk q_lh_post qb_lh_post vdd 0 dff_cell
Xld_lh_post  q_lh_post ql_lh_post vdd 0 inv_load_20_10
Xdff_hl_post d_hl clk q_hl_post qb_hl_post vdd 0 dff_cell
Xld_hl_post  q_hl_post ql_hl_post vdd 0 inv_load_20_10

.control
  set hcopypscolor = 1
  set color0 = white
  set color1 = black

  * --- 1. SETUP-TIME SWEEP (-30p to +150p before 3.00n edge, step 5p) ---
  setplot new
  set suplot = $curplot
  let n_su = 37
  let su_ps       = vector(n_su)
  let tcq_lh_sch  = vector(n_su)
  let tcq_hl_sch  = vector(n_su)
  let tcq_lh_post = vector(n_su)
  let tcq_hl_post = vector(n_su)
  let idx = 0

  while idx < n_su
    let skew_ps = -30 + idx * 5
    let td_s    = 3.0e-9 - skew_ps * 1e-12
    set sv_td   = "$&td_s"
    set sv_sk   = "$&skew_ps"

    alter @Vd_lh[pulse] = [ 0 1.8 $sv_td 20p 20p 5.0n 10.0n ]
    alter @Vd_hl[pulse] = [ 1.8 0 $sv_td 20p 20p 5.0n 10.0n ]
    tran 2p 4.3n
    set tplot = $curplot

    meas tran v_lh_s FIND v(q_lh_sch)  AT=4.2n
    meas tran v_hl_s FIND v(q_hl_sch)  AT=4.2n
    meas tran v_lh_p FIND v(q_lh_post) AT=4.2n
    meas tran v_hl_p FIND v(q_hl_post) AT=4.2n

    let d_lh_s = 0
    let d_hl_s = 0
    let d_lh_p = 0
    let d_hl_p = 0

    if v_lh_s > 1.44
      meas tran m_lhs TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_lh_sch)  VAL=0.9 TD=2.8n RISE=1
      let d_lh_s = m_lhs * 1e12
    end
    if v_hl_s < 0.36
      meas tran m_hls TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_hl_sch)  VAL=0.9 TD=2.8n FALL=1
      let d_hl_s = m_hls * 1e12
    end
    if v_lh_p > 1.44
      meas tran m_lhp TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_lh_post) VAL=0.9 TD=2.8n RISE=1
      let d_lh_p = m_lhp * 1e12
    end
    if v_hl_p < 0.36
      meas tran m_hlp TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_hl_post) VAL=0.9 TD=2.8n FALL=1
      let d_hl_p = m_hlp * 1e12
    end

    set sv_dlhs = "$&d_lh_s"
    set sv_dhls = "$&d_hl_s"
    set sv_dlhp = "$&d_lh_p"
    set sv_dhlp = "$&d_hl_p"

    setplot $suplot
    destroy $tplot
    let su_ps[idx]       = ($sv_sk)
    let tcq_lh_sch[idx]  = ($sv_dlhs)
    let tcq_hl_sch[idx]  = ($sv_dhls)
    let tcq_lh_post[idx] = ($sv_dlhp)
    let tcq_hl_post[idx] = ($sv_dhlp)
    let idx = idx + 1
  end

  setplot $suplot
  setscale su_ps
  let s_lhs = tcq_lh_sch[36]
  let s_hls = tcq_hl_sch[36]
  let s_lhp = tcq_lh_post[36]
  let s_hlp = tcq_hl_post[36]
  echo "Setup flat nominal (@+150p): sch LH=$&s_lhs HL=$&s_hls ps | post LH=$&s_lhp HL=$&s_hlp ps" 
  set curplottitle = "AryanBisen-2025102010-Part1-Q4-DFF-SetupCurve"
  hardcopy part1_q4_dff_setup_curve.eps tcq_lh_sch tcq_hl_sch tcq_lh_post tcq_hl_post ylimit 0 360

  * --- 2. HOLD-TIME SWEEP (-30p to +80p after 3.00n edge, step 5p) ---
  setplot new
  set hplot = $curplot
  let n_h = 23
  let h_ps        = vector(n_h)
  let tcq_lh_sch  = vector(n_h)
  let tcq_hl_sch  = vector(n_h)
  let tcq_lh_post = vector(n_h)
  let tcq_hl_post = vector(n_h)
  let idx = 0

  while idx < n_h
    let hold_ps = -30 + idx * 5
    let pw_s    = (1.5e-9 + hold_ps * 1e-12) - 20p
    set sv_pw   = "$&pw_s"
    set sv_hp   = "$&hold_ps"

    alter @Vd_lh[pulse] = [ 0 1.8 1.5n 20p 20p $sv_pw 10.0n ]
    alter @Vd_hl[pulse] = [ 1.8 0 1.5n 20p 20p $sv_pw 10.0n ]
    tran 2p 4.3n
    set tplot = $curplot

    meas tran v_lh_s FIND v(q_lh_sch)  AT=4.2n
    meas tran v_hl_s FIND v(q_hl_sch)  AT=4.2n
    meas tran v_lh_p FIND v(q_lh_post) AT=4.2n
    meas tran v_hl_p FIND v(q_hl_post) AT=4.2n

    let d_lh_s = 0
    let d_hl_s = 0
    let d_lh_p = 0
    let d_hl_p = 0

    if v_lh_s > 1.44
      meas tran m_lhs TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_lh_sch)  VAL=0.9 TD=2.8n RISE=1
      let d_lh_s = m_lhs * 1e12
    end
    if v_hl_s < 0.36
      meas tran m_hls TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_hl_sch)  VAL=0.9 TD=2.8n FALL=1
      let d_hl_s = m_hls * 1e12
    end
    if v_lh_p > 1.44
      meas tran m_lhp TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_lh_post) VAL=0.9 TD=2.8n RISE=1
      let d_lh_p = m_lhp * 1e12
    end
    if v_hl_p < 0.36
      meas tran m_hlp TRIG v(clk) VAL=0.9 TD=2.8n RISE=1 TARG v(q_hl_post) VAL=0.9 TD=2.8n FALL=1
      let d_hl_p = m_hlp * 1e12
    end

    set sv_dlhs = "$&d_lh_s"
    set sv_dhls = "$&d_hl_s"
    set sv_dlhp = "$&d_lh_p"
    set sv_dhlp = "$&d_hl_p"

    setplot $hplot
    destroy $tplot
    let h_ps[idx]        = ($sv_hp)
    let tcq_lh_sch[idx]  = ($sv_dlhs)
    let tcq_hl_sch[idx]  = ($sv_dhls)
    let tcq_lh_post[idx] = ($sv_dlhp)
    let tcq_hl_post[idx] = ($sv_dhlp)
    let idx = idx + 1
  end

  setplot $hplot
  setscale h_ps
  let h_lhs = tcq_lh_sch[22]
  let h_hls = tcq_hl_sch[22]
  let h_lhp = tcq_lh_post[22]
  let h_hlp = tcq_hl_post[22]
  echo "Hold flat nominal  (@+80p):  sch LH=$&h_lhs HL=$&h_hls ps | post LH=$&h_lhp HL=$&h_hlp ps" 
  set curplottitle = "AryanBisen-2025102010-Part1-Q4-DFF-HoldCurve"
  hardcopy part1_q4_dff_hold_curve.eps tcq_lh_sch tcq_hl_sch tcq_lh_post tcq_hl_post ylimit 0 360

  quit
.endc
.end
