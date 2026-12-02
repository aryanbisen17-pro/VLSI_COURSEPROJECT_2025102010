Run Commands

0. Extraction

drc check; drc catchup; drc count
extract style TSMC0.18um(tsmc18)from:t11b
extract all
ext2spice lvs
ext2spice hierarchy off
ext2spice subcircuits top on
ext2spice cthresh 0
ext2spice format ngspice
ext2spice -o /part1/TopLayoutDomino.spice


1. NGSPICE Transistor-Level Simulations

Run from the repository root (.).

Part I: Sub-blocks and DFF characterization (Q3, Q4)
ngspice -b part1/TestbenchDFF_Schematic.sp
ngspice -b part1/TestbenchDFF_Postlayout.sp

Part I: 4-Bit Domino CLA functional, critical path, fmax and power (Q6, Q8-Q11)
ngspice -b part1/TestbenchPath_Schematic.sp
ngspice -b part1/TestbenchPath_Postlayout.sp

Part II: 8-Bit SIMD vs. Baseline CLA post-layout comparison (Q3, Q4)
ngspice -b part2/TestbenchSIMD8_Postlayout.sp


2. Magic VLSI Layout Inspection and DRC Verification

Run from the repository root (.) using SCN6M_DEEP.09.tech27.

Open top-level layouts in Magic GUI
magic -T SCN6M_DEEP.09.tech27 part1/TopLayoutDomino.mag
magic -T SCN6M_DEEP.09.tech27 part2/TopLayoutBase8.mag
magic -T SCN6M_DEEP.09.tech27 part2/TopLayoutSIMD8.mag

Batch DRC check across all Part-I and Part-II layouts
for cell in part1/inv_load_20_10 part1/pg_cell part1/and2_fast part1/grp_pg2 part1/pulse_gen part1/domino_carry_c4 part1/sum_xor_cell part1/dff_cell part1/TopLayoutDomino part2/carry_gate_simd part2/TopLayoutBase8 part2/TopLayoutSIMD8; do
  printf "addpath part1\naddpath part2\nload %s\nselect top cell\ndrc check\ndrc catchup\ndrc count\nquit -noprompt\n" "$(basename "$cell")" \
  | magic -dnull -noconsole -rcfile /dev/null -T SCN6M_DEEP.09.tech27 2>/dev/null \
  | grep -E "read from|Total DRC"
done


3. Icarus Verilog RTL Verification and GTKWave

Note: fpga/cla_4bit.v and fpga/simd_cla_8bit.v are standalone builds that share internal submodule names (dff_cell, pg_cell, grp_pg2, etc.); compile each design separately as shown below rather than passing both .v files to a single iverilog invocation.

Run from the repository root (.).

4-Bit CLA (512 / 512 exhaustive vectors)
iverilog -o sim_cla4 fpga/cla_4bit.v fpga/tb_cla_4bit.v && vvp sim_cla4

8-Bit SIMD CLA (1,006 / 1,006 directed and randomized vectors across Mode 0 and Mode 1)
iverilog -o sim_simd8 fpga/simd_cla_8bit.v fpga/tb_simd_cla_8bit.v && vvp sim_simd8

View generated VCD waveforms in GTKWave
gtkwave cla_4bit_waves.vcd &
gtkwave simd_cla_8bit_waves.vcd &


4. Vivado Batch Synthesis, P&R, Reports and Bitstream Generation

Run from fpga/ (replace vivado with /opt/Xilinx/2026.2/Vivado/bin/vivado if Vivado is not in PATH).

cd fpga
vivado -mode batch -source build_bitstreams.tcl

Outputs generated in fpga/reports/:

Bitstreams: cla_4bit.bit, simd_cla_8bit.bit
Reports: cla_4bit_{utilization,timing,power}.rpt, simd_cla_8bit_{utilization,timing,power}.rpt


5. Vivado GUI: Implemented Schematic and Timing Summary (No .xpr Needed)

Run from fpga/.

cd fpga
vivado -mode gui

In the Vivado Tcl Console, run either block to synthesize, place, and route in memory:

Option A: 4-Bit CLA (cla_4bit)
create_project -in_memory -part xc7s50csga324-1
read_verilog cla_4bit.v
read_xdc cla_4bit.xdc
synth_design -top cla_4bit -part xc7s50csga324-1
opt_design; place_design; route_design

Option B: 8-Bit SIMD CLA (simd_cla_8bit) - run close_project first if switching
close_project
create_project -in_memory -part xc7s50csga324-1
read_verilog simd_cla_8bit.v
read_xdc simd_cla_8bit.xdc
synth_design -top simd_cla_8bit -part xc7s50csga324-1
opt_design; place_design; route_design

Then in the GUI:

Schematic: Select the top module in the Netlist pane and press F4.
Timing Summary: Reports -> Timing -> Report Timing Summary... -> OK.
Utilization: Reports -> Report Utilization... -> OK.


6. Programming the RealDigital Boolean Board (Spartan-7 xc7s50csga324-1)

Run from fpga/ after building the bitstreams in Step 4.

Connect the Boolean Board via USB and switch power ON.
Open Vivado GUI (vivado -mode gui), click Open Hardware Manager -> Open target -> Auto Connect.
Right-click xc7s50_0 -> Program Device..., select fpga/reports/cla_4bit.bit or fpga/reports/simd_cla_8bit.bit, and click Program.
To disconnect cleanly: right-click the target -> Close Target, switch board power OFF, then unplug USB.