set part "xc7s50csga324-1"
file mkdir reports

# --- 1. Build 4-Bit CLA Bitstream ---
create_project -in_memory -part $part
read_verilog cla_4bit.v
read_xdc     cla_4bit.xdc
synth_design -top cla_4bit -part $part
opt_design
place_design
route_design
report_utilization    -file reports/cla_4bit_utilization.rpt
report_timing_summary -file reports/cla_4bit_timing.rpt
report_power          -file reports/cla_4bit_power.rpt
write_bitstream -force reports/cla_4bit.bit
close_project

# --- 2. Build 8-Bit SIMD CLA Bitstream ---
create_project -in_memory -part $part
read_verilog simd_cla_8bit.v
read_xdc     simd_cla_8bit.xdc
synth_design -top simd_cla_8bit -part $part
opt_design
place_design
route_design
report_utilization    -file reports/simd_cla_8bit_utilization.rpt
report_timing_summary -file reports/simd_cla_8bit_timing.rpt
report_power          -file reports/simd_cla_8bit_power.rpt
write_bitstream -force reports/simd_cla_8bit.bit
close_project
