* Auto-generated DFF characterization sub-circuit (mode=1)
.include TSMC_180nm.txt
.include part1/PostlayoutDomino.sp
.param T_SU_TEST = 500p
.param T_HD_TEST = 100p
VDD_C  vdd_c 0 DC 'VDD_VAL'
VDD_CL vdd_l 0 DC 'VDD_VAL'
VCLK_C clk_c 0 PWL(
+  0.00n 0   0.20n 0   0.22n 1.8   0.80n 1.8   0.82n 0
+  2.00n 0   2.02n 1.8 4.00n 1.8   4.02n 0
+  6.00n 0   6.02n 1.8 8.00n 1.8   8.02n 0
+ 10.00n 0  10.02n 1.8 11.00n 1.8  11.02n 0
+ 12.00n 0  12.02n 1.8 13.00n 1.8  13.02n 0
+ 14.00n 0  14.02n 1.8 16.00n 1.8  16.02n 0
+ 18.00n 0  18.02n 1.8 20.00n 1.8 )
VD_C d_c 0 PWL(
+  0.00n 0
+  1.00n 0   1.02n 1.8
+ '6.0n - T_SU_TEST'  1.8  '6.0n - T_SU_TEST + 20p'  0
+  8.50n 0   8.52n 1.8
+ '10.0n + T_HD_TEST' 1.8  '10.0n + T_HD_TEST + 20p' 0
+ '14.0n - T_SU_TEST' 0    '14.0n - T_SU_TEST + 20p' 1.8
+ 16.50n 1.8 16.52n 0
+ '18.0n + T_HD_TEST' 0    '18.0n + T_HD_TEST + 20p' 1.8 )
Xdff_c d_c clk_c q_c qb_c vdd_c 0 dff_cell
Xload_c q_c q_cl vdd_l 0 inv_load_20_10
.end
