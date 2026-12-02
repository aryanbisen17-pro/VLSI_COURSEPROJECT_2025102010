* Part II Post-Layout Extracted SPICE Netlist (Magic 8.3 + TSMC0.18um tsmc18 from SCN6M_DEEP.09.tech27)
* Targeted-compaction 7-row dual-nibble layout extraction for carry_gate_simd, TopLayoutBase8 (CLA_8BIT_BASE), and TopLayoutSIMD8 (CLA_8BIT_SIMD).

.subckt carry_gate_simd C_in SIMD_MODE C_out vdd vss
M1000 vss SIMD_MODE C_out 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6642p ps=2.43u
M1001 a_12_10# SIMD_MODE vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1002 C_out a_12_10# C_in 0 cmosn w=1.44u l=0.18u ad=0.6642p pd=2.43u as=0.7776p ps=3.96u
M1003 a_12_10# SIMD_MODE vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1004 C_out SIMD_MODE C_in vdd cmosp w=2.16u l=0.18u ad=1.5552p pd=5.76u as=1.1664p ps=5.4u
C0 C_in vss 0.02066f
C1 C_out vss 0.02119f
C2 vdd SIMD_MODE 0.24973f
C3 a_12_10# vdd 0.11109f
C4 a_12_10# SIMD_MODE 0.09962f
C5 C_in vdd 0.04445f
C6 C_out vdd 0.05525f
C7 C_in SIMD_MODE 0.01339f
C8 a_12_10# C_in 0.31411f
C9 C_out SIMD_MODE 0.02221f
C10 a_12_10# C_out 0.0171f
C11 C_in C_out 0.03177f
C12 SIMD_MODE vss 0.005f
C13 a_12_10# vss 0.02194f
C14 vss 0 0.26958f
C15 C_out 0 0.14447f
C16 C_in 0 0.33961f
C17 SIMD_MODE 0 0.66031f
C18 vdd 0 4.12611f
C19 a_12_10# 0 0.24703f ; **FLOATING
.ends carry_gate_simd

.subckt CLA_8BIT_BASE A0_in A1_in A2_in A3_in A4_in A5_in A6_in A7_in B0_in B1_in B2_in B3_in B4_in B5_in B6_in B7_in C0_in CLK clk_eval0 S0 S1 S2 S3 S4 S5 S6 S7 C4_out C8_out S0_reg S1_reg S2_reg S3_reg S4_reg S5_reg S6_reg S7_reg C8_reg vdd vss
M1000 a_129_593# B0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1001 a_361_701# a_343_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1002 a_417_593# B2_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1003 a_937_701# a_863_701# a_928_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1004 a_210_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1005 vdd a_1012_396# a_1073_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1006 a_1063_116# a_1038_166# S6 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1007 a_1205_224# a_1187_224# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1008 a_129_701# a_55_701# a_120_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1009 a_1121_593# a_1047_593# a_1112_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1010 a_54_113# a_128_368# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1011 a_374_166# a_245_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1012 a_417_701# a_343_701# a_408_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1013 a_408_10# a_385_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1014 vss a_1081_10# a_1104_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1015 vss CLK a_1151_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1016 a_824_593# a_801_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1017 S5_reg a_960_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1018 S7 a_1198_166# a_1194_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1019 a_1137_116# S6 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1020 a_304_593# a_281_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1021 a_1198_166# a_965_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1022 S6 a_853_287# a_1034_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1023 a_699_258# a_708_593# vss 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1024 a_793_10# a_737_10# a_784_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1025 a_874_485# a_851_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1026 a_761_10# a_719_10# a_753_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1027 vss a_1261_224# a_1284_224# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1028 a_868_390# a_943_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1029 vdd a_352_485# a_398_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1030 a_105_368# a_49_368# a_96_368# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1031 a_50_116# a_28_150# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1032 vdd CLK a_1047_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1033 a_241_368# a_125_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1034 a_245_287# a_210_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1035 S7_reg a_1248_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1036 vdd a_856_116# a_903_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1037 a_691_502# a_816_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1038 vss CLK a_383_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1039 a_776_396# a_878_536# a_874_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1040 a_491_368# a_508_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1041 a_1042_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1042 a_187_502# a_296_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1043 a_1171_502# a_1248_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1044 a_361_10# a_343_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1045 a_1049_10# a_1007_10# a_1041_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1046 a_737_701# a_719_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1047 a_1265_593# a_1209_593# a_1256_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1048 a_272_390# a_279_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1049 a_1046_269# a_1016_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1050 a_1081_10# a_1007_10# a_1072_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1051 a_217_701# a_199_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1052 vdd a_54_482# a_119_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1053 vdd CLK a_31_368# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1054 a_133_287# a_98_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1055 a_505_701# a_487_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1056 S0 a_54_113# a_50_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1057 a_592_593# a_569_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1058 a_461_269# a_491_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1059 vdd a_793_10# a_816_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1060 vdd CLK a_863_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1061 a_1198_536# a_1198_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1062 a_801_593# a_777_593# a_793_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1063 vss a_561_10# a_584_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1064 vdd CLK a_343_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1065 a_1110_485# a_1038_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1066 a_529_10# a_487_10# a_521_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1067 a_365_224# a_363_221# a_322_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1068 a_1169_701# a_1151_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1069 a_1225_593# B7_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1070 vdd a_534_482# a_599_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1071 a_475_296# C4_out vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1072 a_281_593# a_257_593# a_273_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1073 a_569_593# a_545_593# a_561_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1074 a_561_10# a_487_10# a_552_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1075 a_98_224# a_125_269# a_98_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1076 vss a_352_485# a_398_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1077 vss a_561_701# a_584_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1078 a_1225_701# a_1151_701# a_1216_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1079 a_928_10# a_905_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1080 a_79_116# a_54_166# S0 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1081 a_370_172# a_326_269# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1082 a_439_549# a_347_502# a_446_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1083 a_352_116# a_326_269# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1084 a_214_536# a_214_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1085 a_558_545# a_534_482# a_416_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1086 a_377_10# S2 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1087 a_210_116# a_180_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1088 a_930_292# C4_out a_973_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1089 a_1112_593# a_1089_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1090 a_776_396# a_878_482# a_874_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1091 a_129_10# a_73_10# a_120_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1092 a_512_485# a_507_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1093 a_714_172# a_692_150# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1094 a_749_224# a_692_150# a_706_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1095 a_98_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1096 a_902_545# a_878_482# a_776_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1097 a_859_296# a_853_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1098 a_1216_10# a_1193_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1099 a_210_292# vss a_219_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1100 vdd a_833_593# a_856_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1101 a_1194_116# a_1012_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1102 a_1176_432# a_1046_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1103 a_1104_390# a_1263_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1104 a_255_368# a_272_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1105 S2 a_374_166# a_370_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1106 a_313_116# S1 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1107 vdd a_313_593# a_336_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1108 vss CLK a_1191_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1109 a_1103_549# a_1011_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1110 S1 a_133_287# a_210_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1111 a_881_10# a_863_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1112 vss CLK a_719_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1113 a_89_701# A0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1114 vdd CLK a_199_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1115 a_818_292# a_853_287# a_859_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1116 vss CLK a_199_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1117 a_790_485# a_718_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1118 a_1025_701# a_1007_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1119 a_237_269# a_255_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1120 vdd CLK a_55_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1121 a_399_172# a_245_287# S2 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1122 a_73_368# a_49_368# a_65_368# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1123 a_558_485# a_534_536# a_416_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1124 a_856_116# a_776_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1125 a_239_116# a_214_166# S1 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1126 a_434_292# C4_out a_475_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1127 a_1169_10# a_1151_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1128 S1_reg a_296_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1129 vdd CLK a_1151_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1130 a_743_172# C4_out S4 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1131 a_65_368# C0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1132 a_491_368# a_416_396# a_477_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1133 a_715_224# vss a_706_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1134 a_1089_593# a_1065_593# a_1081_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1135 vss a_512_116# a_559_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1136 a_385_701# a_361_701# a_377_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1137 a_902_485# a_878_536# a_776_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1138 vdd a_601_593# a_624_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1139 a_374_166# a_245_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1140 a_1042_224# a_1069_269# a_1042_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1141 a_1011_502# a_1104_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1142 a_96_368# a_73_368# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1143 a_331_224# a_326_269# a_322_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1144 a_897_10# S5 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1145 S4 a_718_166# a_714_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1146 a_534_166# a_357_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1147 vdd a_129_10# a_152_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1148 a_1297_116# S7 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1149 a_940_432# a_815_368# a_940_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1150 a_113_593# a_95_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1151 S7 a_965_287# a_1194_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1152 a_1137_116# S6 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1153 a_878_166# a_741_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1154 a_420_432# a_326_269# a_420_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1155 a_783_549# a_691_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1156 a_219_368# a_184_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1157 S6_reg a_1104_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1158 a_1252_224# a_1229_224# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1159 a_1185_10# S7 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1160 a_930_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1161 vdd a_512_485# a_558_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1162 a_856_485# a_851_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1163 a_1229_224# a_1187_224# a_1221_224# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1164 vss a_169_593# a_192_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1165 vss a_457_593# a_480_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1166 vdd a_856_485# a_902_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1167 a_1157_224# C8_out vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1168 a_54_482# a_192_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1169 vss a_856_116# a_903_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1170 vdd CLK a_719_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1171 a_921_593# a_903_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1172 a_374_536# a_374_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1173 a_897_701# A5_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1174 vss CLK a_1007_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1175 a_125_269# a_119_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1176 a_530_545# a_507_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1177 a_845_269# a_851_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1178 a_349_269# a_439_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1179 a_417_10# a_361_10# a_408_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1180 a_377_701# A2_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1181 vdd a_214_482# a_279_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1182 a_344_368# a_326_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1183 S4_reg a_816_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1184 vdd a_937_701# a_960_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1185 a_233_10# S1 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1186 a_133_287# a_98_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1187 a_508_390# a_599_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1188 vdd CLK a_1007_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1189 vdd a_129_701# a_152_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1190 a_784_701# a_761_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1191 a_1193_701# a_1169_701# a_1185_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1192 vdd a_417_701# a_440_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1193 vdd a_1121_593# a_1144_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1194 a_1270_485# a_1198_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1195 a_374_482# a_480_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1196 a_1042_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1197 a_264_701# a_241_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1198 a_552_701# a_529_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1199 vss a_512_485# a_558_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1200 a_89_10# S0 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1201 a_192_485# a_187_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1202 a_416_396# a_534_536# a_530_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1203 vdd a_776_396# a_837_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1204 S3_reg a_584_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1205 a_44_593# a_24_593# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1206 a_761_701# a_719_701# a_753_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1207 a_1223_172# a_965_287# S7 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1208 vss CLK a_95_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1209 a_370_116# a_326_269# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1210 vss a_856_485# a_902_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1211 vss a_105_368# a_128_368# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1212 a_184_432# a_28_150# a_184_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1213 a_241_701# a_199_701# a_233_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1214 a_434_292# a_54_113# a_477_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1215 a_529_701# a_487_701# a_521_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1216 a_874_172# a_776_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1217 a_401_593# a_383_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1218 a_815_368# a_780_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1219 a_1069_269# a_1087_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1220 a_977_593# a_903_593# a_968_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1221 a_530_485# a_507_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1222 a_718_536# a_718_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1223 a_714_116# a_692_150# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1224 a_253_224# a_219_368# a_210_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1225 a_733_269# a_783_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1226 a_1073_368# a_957_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1227 a_363_296# a_357_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1228 a_169_593# a_95_593# a_160_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1229 a_264_10# a_241_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1230 a_475_221# a_580_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1231 a_457_593# a_383_593# a_448_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1232 a_217_10# a_199_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1233 a_930_224# a_957_269# a_930_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1234 a_73_10# a_55_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1235 vss a_1265_593# a_1288_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1236 a_473_116# S2 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1237 a_878_482# a_1000_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1238 a_1198_482# a_1288_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1239 a_1263_549# a_1171_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1240 vdd a_219_368# a_344_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1241 vdd a_1016_116# a_1063_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1242 S2 a_245_287# a_370_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1243 a_313_116# S1 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1244 a_818_292# C4_out a_861_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1245 vss CLK a_903_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1246 a_937_593# B5_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1247 vss a_793_701# a_816_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1248 a_129_593# B0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1249 a_241_426# a_125_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1250 vdd CLK a_487_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1251 a_937_10# a_881_10# a_928_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1252 a_98_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1253 a_417_593# B2_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1254 a_1209_593# a_1191_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1255 a_416_396# a_534_482# a_530_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1256 vdd a_417_10# a_440_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1257 vss a_273_701# a_296_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1258 a_747_296# a_741_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1259 a_1185_701# A7_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1260 a_856_116# a_776_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1261 a_943_549# a_851_502# a_950_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1262 a_491_368# a_508_390# a_477_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1263 a_98_292# vss a_107_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1264 a_753_10# S4 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1265 a_824_593# a_801_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1266 a_399_116# a_374_166# S2 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1267 a_73_701# a_55_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1268 vdd a_1225_701# a_1248_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1269 a_304_593# a_281_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1270 a_1225_10# a_1169_10# a_1216_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1271 a_1072_701# a_1049_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1272 a_743_116# a_718_166# S4 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1273 a_534_166# a_357_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1274 vdd a_32_116# a_79_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1275 a_817_116# S4 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1276 a_706_292# a_741_287# a_747_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1277 a_780_368# a_776_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1278 S5 a_878_166# a_874_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1279 a_1261_224# a_1187_224# a_1252_224# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1280 a_793_593# B4_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1281 a_878_166# a_741_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1282 a_1049_701# a_1007_701# a_1041_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1283 S0_reg a_152_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1284 S4 C4_out a_714_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1285 a_1041_10# S6 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1286 a_385_10# a_361_10# a_377_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1287 a_1016_368# a_1012_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1288 vdd CLK a_383_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1289 a_446_485# a_374_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1290 a_322_292# a_357_287# a_363_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1291 a_273_593# B1_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1292 a_793_701# a_719_701# a_784_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1293 a_1297_116# S7 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1294 a_580_432# a_219_368# a_580_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1295 a_363_221# a_344_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1296 vdd a_692_150# a_780_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1297 a_737_10# a_719_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1298 a_784_10# a_761_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1299 a_273_701# a_199_701# a_264_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1300 a_1265_593# a_1191_593# a_1256_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1301 a_1062_545# a_1038_482# a_934_269# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1302 a_512_116# a_416_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1303 a_507_502# a_584_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1304 a_1221_224# C8_out vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1305 a_434_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1306 a_940_432# a_934_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1307 a_601_593# a_545_593# a_592_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1308 vdd CLK a_1187_224# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1309 a_219_224# vss a_210_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1310 a_521_10# S3 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1311 a_420_432# a_416_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1312 a_753_701# A4_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1313 a_1198_536# a_1198_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1314 a_945_593# a_903_593# a_937_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1315 vdd a_1038_482# a_1103_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1316 a_1025_10# a_1007_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1317 a_1072_10# a_1049_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1318 a_1157_224# C8_out vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1319 a_233_701# A1_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1320 a_1225_593# B7_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1321 a_534_536# a_534_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1322 a_49_368# a_31_368# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1323 a_905_10# a_881_10# a_897_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1324 vdd a_937_10# a_960_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1325 a_137_593# a_95_593# a_129_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1326 a_425_593# a_383_593# a_417_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1327 a_255_368# a_272_390# a_241_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1328 a_561_593# B3_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1329 a_1042_292# a_845_269# a_1051_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1330 a_878_536# a_878_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1331 a_818_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1332 vdd CLK a_55_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1333 a_439_549# a_347_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1334 vdd a_192_116# a_239_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1335 a_930_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1336 a_561_701# a_487_701# a_552_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1337 a_1112_593# a_1089_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1338 a_968_593# a_945_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1339 a_552_10# a_529_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1340 vdd a_1225_10# a_1248_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1341 C8_out a_1042_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1342 a_1016_485# a_1011_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1343 a_505_10# a_487_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1344 vdd a_934_269# a_1016_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1345 a_160_593# a_137_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1346 a_512_485# a_507_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1347 a_184_432# a_180_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1348 a_448_593# a_425_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1349 a_905_701# a_881_701# a_897_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1350 a_1062_485# a_1038_536# a_934_269# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1351 a_54_166# a_54_113# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1352 a_521_701# A3_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1353 vss a_1081_701# a_1104_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1354 vdd a_416_396# a_477_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1355 vdd CLK a_487_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1356 vdd CLK a_1191_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1357 a_120_10# a_97_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1358 a_1223_116# a_1198_166# S7 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1359 a_851_502# a_960_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1360 a_928_701# a_905_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1361 a_1038_166# a_853_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1362 a_971_221# a_940_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1363 a_27_502# a_152_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1364 a_874_116# a_776_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1365 a_347_502# a_440_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1366 a_78_545# a_54_482# a_28_150# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1367 a_868_390# a_943_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1368 a_120_701# a_97_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1369 a_408_701# a_385_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1370 a_438_269# a_420_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1371 vss a_273_10# a_296_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1372 vdd a_718_482# a_783_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1373 a_1193_10# a_1169_10# a_1185_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1374 a_881_701# a_863_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1375 a_32_485# a_27_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1376 a_255_368# a_180_396# a_241_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1377 vdd CLK a_343_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1378 a_361_701# a_343_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1379 a_853_287# a_818_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1380 a_937_701# a_881_701# a_928_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1381 a_473_116# S2 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1382 vdd a_1016_485# a_1062_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1383 vss CLK a_31_368# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1384 a_129_701# a_73_701# a_120_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1385 vss a_1016_116# a_1063_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1386 a_322_292# a_54_113# a_365_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1387 a_417_701# a_361_701# a_408_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1388 a_1233_593# a_1191_593# a_1225_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1389 a_1081_593# B6_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1390 S2_reg a_440_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1391 a_696_485# a_691_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1392 a_1046_269# a_1016_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1393 a_1081_701# a_1007_701# a_1072_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1394 a_818_224# a_845_269# a_818_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1395 a_1034_545# a_1011_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1396 a_1083_221# a_1176_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1397 a_113_593# a_95_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1398 a_1256_593# a_1233_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1399 a_434_224# a_461_269# a_434_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1400 a_706_292# C4_out a_749_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1401 a_273_10# a_199_10# a_264_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1402 a_78_485# a_54_536# a_28_150# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1403 a_241_10# a_217_10# a_233_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1404 a_97_10# a_73_10# a_89_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1405 a_1041_701# A6_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1406 a_54_482# a_192_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1407 a_119_549# a_27_502# a_126_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1408 a_977_116# S5 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1409 a_238_545# a_214_482# a_180_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1410 vss a_32_116# a_79_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1411 a_930_292# a_845_269# a_939_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1412 a_192_116# a_180_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1413 S5 a_741_287# a_874_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1414 a_817_116# S4 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1415 vdd a_169_593# a_192_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1416 a_141_224# a_28_150# a_98_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1417 a_1176_368# a_1046_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1418 vdd a_457_593# a_480_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1419 vss a_1016_485# a_1062_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1420 a_1081_10# a_1025_10# a_1072_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1421 a_512_116# a_416_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1422 a_530_172# a_416_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1423 a_251_296# a_245_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1424 a_599_549# a_507_502# a_606_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1425 a_97_701# a_73_701# a_89_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1426 a_1171_502# a_1248_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1427 a_921_593# a_903_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1428 a_374_536# a_374_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1429 vss a_793_10# a_816_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1430 vss CLK a_863_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1431 a_1216_701# a_1193_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1432 a_837_368# a_733_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1433 vss CLK a_343_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1434 vdd CLK a_863_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1435 a_1169_701# a_1151_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1436 a_708_593# a_688_593# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1437 a_1034_485# a_1011_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1438 a_957_269# a_1103_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1439 a_580_432# a_438_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1440 a_561_10# a_505_10# a_552_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1441 vdd a_32_485# a_78_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1442 a_1073_426# a_957_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1443 a_1225_701# a_1169_701# a_1216_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1444 vss a_977_593# a_1000_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1445 a_73_368# a_31_368# a_65_368# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1446 vdd a_1198_482# a_1263_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1447 S5_reg a_960_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1448 S3 a_534_166# a_530_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1449 a_210_292# a_245_287# a_251_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1450 a_1205_224# a_1187_224# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1451 a_377_10# S2 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1452 a_718_482# a_856_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1453 a_934_269# a_1038_536# a_1034_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1454 vdd a_1081_10# a_1104_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1455 vdd CLK a_1151_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1456 a_408_10# a_385_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1457 a_1085_224# a_1083_221# a_1042_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1458 a_192_485# a_187_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1459 a_238_485# a_214_536# a_180_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1460 a_44_593# a_24_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1461 a_214_482# a_336_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1462 a_322_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1463 vdd CLK a_95_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1464 a_777_593# a_759_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1465 a_50_545# a_27_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1466 a_950_485# a_878_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1467 a_434_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1468 a_107_224# vss a_98_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1469 a_96_368# a_73_368# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1470 S7_reg a_1248_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1471 vss a_192_116# a_239_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1472 a_793_10# a_719_10# a_784_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1473 a_559_172# a_357_287# S3 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1474 a_1176_485# a_1171_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1475 a_761_10# a_737_10# a_753_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1476 vdd a_1261_224# a_1284_224# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1477 vdd a_815_368# a_1176_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1478 a_691_502# a_816_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1479 a_257_593# a_239_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1480 a_54_166# a_54_113# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1481 a_545_593# a_527_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1482 C8_out a_1042_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1483 a_833_593# a_777_593# a_824_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1484 a_878_482# a_1000_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1485 a_187_502# a_296_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1486 a_1198_482# a_1288_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1487 a_903_172# a_741_287# S5 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1488 a_214_166# a_133_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1489 a_313_593# a_257_593# a_304_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1490 a_89_701# A0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1491 vdd a_1265_593# a_1288_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1492 a_706_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1493 vss CLK a_199_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1494 a_1038_166# a_853_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1495 a_54_113# a_128_368# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1496 a_1049_10# a_1025_10# a_1041_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1497 a_361_10# a_343_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1498 a_818_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1499 a_28_150# a_54_536# a_50_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1500 vss a_32_485# a_78_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1501 vss CLK a_55_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1502 a_737_701# a_719_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1503 vdd CLK a_903_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1504 C8_reg a_1284_224# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1505 a_965_287# a_930_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1506 a_534_482# a_624_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1507 a_217_701# a_199_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1508 vdd a_192_485# a_238_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1509 a_934_269# a_1038_482# a_1034_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1510 a_505_701# a_487_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1511 a_1209_593# a_1191_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1512 vss CLK a_1151_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1513 a_851_368# a_868_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1514 a_943_549# a_851_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1515 vdd a_696_116# a_743_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1516 a_385_701# a_343_701# a_377_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1517 a_50_485# a_27_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1518 vdd a_561_10# a_584_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1519 a_529_10# a_505_10# a_521_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1520 S1_reg a_296_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1521 a_54_536# a_54_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1522 a_897_10# S5 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1523 a_853_287# a_818_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1524 a_210_545# a_187_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1525 vdd a_561_701# a_584_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1526 a_125_269# a_119_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1527 a_928_10# a_905_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1528 a_105_368# a_31_368# a_96_368# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1529 vss a_129_10# a_152_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1530 a_845_269# a_851_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1531 vss CLK a_759_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1532 a_1038_536# a_1038_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1533 a_129_10# a_55_10# a_120_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1534 a_793_593# B4_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1535 a_272_390# a_279_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1536 a_508_390# a_599_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1537 a_1051_224# a_1046_269# a_1042_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1538 a_28_150# a_54_482# a_50_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1539 a_1194_545# a_1171_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1540 a_1185_10# S7 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1541 vss CLK a_239_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1542 vdd a_374_482# a_439_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1543 a_273_593# B1_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1544 vss CLK a_527_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1545 a_1065_593# a_1047_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1546 a_461_269# a_491_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1547 a_1216_10# a_1193_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1548 a_180_396# a_214_536# a_210_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1549 vss a_192_485# a_238_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1550 a_1087_368# a_1104_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1551 a_1016_116# a_934_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1552 a_357_287# a_322_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1553 a_192_116# a_180_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1554 a_279_549# a_187_502# a_286_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1555 a_973_224# a_971_221# a_930_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1556 vss CLK a_719_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1557 a_601_593# a_527_593# a_592_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1558 a_398_545# a_374_482# a_326_269# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1559 a_881_10# a_863_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1560 clk_eval0 a_44_593# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1561 a_977_116# S5 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1562 a_434_292# a_237_269# a_443_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1563 vdd CLK a_719_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1564 a_352_485# a_347_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1565 a_1038_482# a_1144_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1566 a_815_368# a_780_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1567 a_945_593# a_921_593# a_937_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1568 a_210_485# a_187_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1569 a_742_545# a_718_482# a_692_150# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1570 a_1069_269# a_1087_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1571 vdd CLK a_199_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1572 a_1025_701# a_1007_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1573 a_534_536# a_534_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1574 a_530_116# a_416_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1575 a_322_224# a_349_269# a_322_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1576 vss a_937_701# a_960_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1577 a_137_593# a_113_593# a_129_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1578 a_344_432# a_219_368# a_344_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1579 a_425_593# a_401_593# a_417_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1580 vss CLK a_1007_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1581 a_741_287# a_706_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1582 vss a_129_701# a_152_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1583 a_1193_701# a_1151_701# a_1185_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1584 a_561_593# B3_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1585 a_153_116# S0 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1586 vss a_417_701# a_440_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1587 a_1169_10# a_1151_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1588 a_878_536# a_878_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1589 a_477_368# a_349_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1590 S4_reg a_816_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1591 a_1011_502# a_1104_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1592 a_210_292# a_54_113# a_253_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1593 a_1121_593# a_1065_593# a_1112_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1594 a_1194_485# a_1171_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1595 a_1104_390# a_1263_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1596 a_89_10# S0 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1597 a_32_116# a_28_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1598 a_818_292# vss a_827_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1599 a_968_593# a_945_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1600 a_1016_485# a_1011_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1601 a_160_593# a_137_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1602 a_633_116# S3 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1603 a_448_593# a_425_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1604 a_180_396# a_214_482# a_210_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1605 vdd a_1176_116# a_1223_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1606 a_139_296# a_133_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1607 a_706_224# a_733_269# a_706_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1608 S6_reg a_1104_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1609 S3 a_357_287# a_530_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1610 a_1012_396# a_1198_536# a_1194_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1611 vdd a_180_396# a_241_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1612 a_398_485# a_374_536# a_326_269# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1613 a_24_593# CLK vdd vdd cmosp w=0.72u l=0.18u ad=0.4536p pd=2.7u as=0.4536p ps=2.7u
M1614 a_696_116# a_692_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1615 C4_out a_434_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1616 vss CLK a_1047_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1617 a_237_269# a_255_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1618 a_264_10# a_241_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1619 a_1252_224# a_1229_224# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1620 a_1087_368# a_1012_396# a_1073_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1621 a_742_485# a_718_536# a_692_150# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1622 a_217_10# a_199_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1623 a_73_10# a_55_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1624 a_214_166# a_133_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1625 a_559_116# a_534_166# S3 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1626 clk_eval0 a_44_593# vss 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1627 a_98_292# a_133_287# a_139_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1628 a_688_593# CLK vdd vdd cmosp w=0.72u l=0.18u ad=0.4536p pd=2.7u as=0.4536p ps=2.7u
M1629 a_1229_224# a_1205_224# a_1221_224# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1630 a_32_485# a_27_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1631 a_903_116# a_878_166# S5 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1632 a_780_432# a_692_150# a_780_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1633 a_126_485# a_54_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1634 vss CLK a_487_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1635 a_1083_296# C8_out vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1636 a_65_368# C0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1637 vss a_417_10# a_440_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1638 a_718_166# C4_out vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1639 a_592_593# a_569_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1640 a_939_224# a_934_269# a_930_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1641 a_940_368# a_934_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1642 a_897_701# A5_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1643 vdd CLK a_1007_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1644 a_322_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1645 a_24_593# CLK vss 0 cmosn w=0.36u l=0.18u ad=0.2268p pd=1.98u as=0.2268p ps=1.98u
M1646 a_801_593# a_759_593# a_793_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1647 a_420_368# a_416_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1648 a_417_10# a_343_10# a_408_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1649 a_1233_593# a_1209_593# a_1225_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1650 C8_reg a_1284_224# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1651 a_377_701# A2_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1652 a_1081_593# B6_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1653 a_606_485# a_534_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1654 a_1012_396# a_1198_482# a_1194_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1655 a_73_701# a_55_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1656 a_696_485# a_691_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1657 a_965_287# a_930_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1658 vss a_1225_701# a_1248_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1659 a_281_593# a_239_593# a_273_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1660 a_569_593# a_527_593# a_561_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1661 a_219_368# a_184_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1662 a_233_10# S1 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1663 a_1034_172# a_934_269# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1664 S3_reg a_584_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1665 vdd a_815_368# a_940_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1666 a_784_701# a_761_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1667 vdd a_696_485# a_742_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1668 a_1222_545# a_1198_482# a_1012_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1669 vss a_696_116# a_743_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1670 a_688_593# CLK vss 0 cmosn w=0.36u l=0.18u ad=0.2268p pd=1.98u as=0.2268p ps=1.98u
M1671 a_214_536# a_214_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1672 vdd a_326_269# a_420_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1673 a_264_701# a_241_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1674 a_706_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1675 a_837_426# a_733_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1676 a_552_701# a_529_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1677 a_1256_593# a_1233_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1678 a_370_545# a_347_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1679 a_1261_224# a_1205_224# a_1252_224# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1680 a_385_10# a_343_10# a_377_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1681 a_1041_10# S6 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1682 a_761_701# a_737_701# a_753_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1683 a_210_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1684 a_1016_432# a_934_269# a_1016_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1685 a_793_701# a_737_701# a_784_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1686 a_119_549# a_27_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1687 a_184_368# a_180_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1688 a_714_545# a_691_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1689 a_241_701# a_217_701# a_233_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1690 a_529_701# a_505_701# a_521_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1691 vss a_833_593# a_856_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1692 a_349_269# a_439_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1693 a_784_10# a_761_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1694 S0_reg a_152_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1695 a_273_701# a_217_701# a_264_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1696 a_737_10# a_719_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1697 vss a_313_593# a_336_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1698 a_1016_116# a_934_269# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1699 a_1221_224# C8_out vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1700 a_1103_549# a_1011_502# a_1110_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1701 a_599_549# a_507_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1702 vdd a_352_116# a_399_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1703 vss CLK a_1187_224# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1704 a_326_269# a_374_536# a_370_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1705 a_521_10# S3 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1706 a_1176_116# a_1012_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1707 a_1042_292# C8_out a_1083_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1708 a_753_701# A4_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1709 a_507_502# a_584_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1710 a_1063_172# a_853_287# S6 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1711 a_344_432# a_326_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1712 a_1025_10# a_1007_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1713 a_1072_10# a_1049_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1714 a_233_701# A1_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1715 vss a_696_485# a_742_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1716 a_1222_485# a_1198_536# a_1012_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1717 a_905_10# a_863_10# a_897_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1718 vss a_937_10# a_960_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1719 a_357_287# a_322_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1720 a_708_593# a_688_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1721 vdd a_793_701# a_816_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1722 a_718_482# a_856_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1723 a_937_10# a_863_10# a_928_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1724 a_971_221# a_940_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1725 vdd a_977_593# a_1000_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1726 a_370_485# a_347_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1727 S6 a_1038_166# a_1034_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1728 vdd a_273_701# a_296_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1729 vss CLK a_55_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1730 a_214_482# a_336_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1731 a_1185_701# A7_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1732 a_561_701# a_505_701# a_552_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1733 a_1089_593# a_1047_593# a_1081_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1734 a_438_269# a_420_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1735 a_753_10# S4 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1736 vss a_601_593# a_624_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1737 a_552_10# a_529_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1738 vss a_1225_10# a_1248_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1739 a_714_485# a_691_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1740 a_505_10# a_487_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1741 a_1198_166# a_965_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1742 a_32_116# a_28_150# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1743 a_50_172# a_28_150# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1744 a_733_269# a_783_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1745 a_245_287# a_210_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1746 a_741_287# a_706_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1747 a_905_701# a_863_701# a_897_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1748 vdd a_105_368# a_128_368# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1749 vdd a_28_150# a_184_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1750 a_475_221# a_580_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1751 a_153_116# S0 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1752 a_1225_10# a_1151_10# a_1216_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1753 a_777_593# a_759_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1754 vdd a_878_482# a_943_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1755 a_1072_701# a_1049_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1756 a_1176_485# a_1171_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1757 a_477_224# a_475_221# a_434_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1758 a_521_701# A3_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1759 a_257_593# a_239_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1760 a_326_269# a_374_482# a_370_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1761 a_692_150# a_718_536# a_714_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1762 a_851_368# a_868_390# a_837_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1763 a_545_593# a_527_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1764 vss CLK a_487_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1765 a_833_593# a_759_593# a_824_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1766 a_696_116# a_692_150# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1767 a_633_116# S3 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1768 a_783_549# a_691_502# a_790_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1769 vdd a_1176_485# a_1222_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1770 a_120_10# a_97_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1771 vss a_1176_116# a_1223_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1772 a_210_224# a_237_269# a_210_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1773 a_1049_701# a_1025_701# a_1041_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1774 a_928_701# a_905_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1775 a_313_593# a_239_593# a_304_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1776 S0 a_54_166# a_50_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1777 a_534_482# a_624_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1778 a_856_485# a_851_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1779 a_1083_221# a_1176_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1780 a_120_701# a_97_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1781 a_408_701# a_385_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1782 C4_out a_434_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1783 a_1193_10# a_1151_10# a_1185_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1784 a_98_292# a_54_113# a_141_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1785 a_706_292# vss a_715_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1786 a_861_224# a_815_368# a_818_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1787 vss CLK a_343_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1788 a_971_296# a_965_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1789 a_322_292# a_237_269# a_331_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1790 a_79_172# a_54_113# S0 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1791 a_718_166# C4_out vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1792 a_286_485# a_214_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1793 a_210_172# a_180_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1794 a_1087_368# a_1104_390# a_1073_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1795 a_54_536# a_54_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1796 a_692_150# a_718_482# a_714_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1797 a_443_224# a_438_269# a_434_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1798 a_1081_701# a_1025_701# a_1072_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1799 a_352_116# a_326_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1800 a_580_368# a_438_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1801 vss a_1121_593# a_1144_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1802 S2_reg a_440_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1803 vss a_1176_485# a_1222_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1804 a_780_432# a_776_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1805 a_930_292# a_965_287# a_971_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1806 a_363_221# a_344_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1807 a_1042_292# C4_out a_1085_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1808 a_1194_172# a_1012_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1809 vdd CLK a_759_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1810 a_1038_536# a_1038_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1811 a_273_10# a_217_10# a_264_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1812 a_1016_432# a_1012_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1813 a_957_269# a_1103_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1814 a_241_10# a_199_10# a_233_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1815 a_1034_116# a_934_269# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1816 a_374_482# a_480_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1817 a_97_10# a_55_10# a_89_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1818 S1 a_214_166# a_210_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1819 a_1041_701# A6_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1820 vdd CLK a_239_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1821 a_699_258# a_708_593# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1822 vdd a_219_368# a_580_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1823 vdd CLK a_527_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1824 a_1065_593# a_1047_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1825 a_827_224# vss a_818_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1826 a_851_502# a_960_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1827 a_401_593# a_383_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1828 a_477_426# a_349_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1829 a_977_593# a_921_593# a_968_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1830 a_718_536# a_718_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1831 a_27_502# a_152_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1832 vdd a_1081_701# a_1104_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1833 a_1038_482# a_1144_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1834 a_1176_432# a_815_368# a_1176_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1835 a_347_502# a_440_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1836 a_279_549# a_187_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1837 a_874_545# a_851_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1838 a_169_593# a_113_593# a_160_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1839 a_97_701# a_55_701# a_89_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1840 a_457_593# a_401_593# a_448_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1841 a_1216_701# a_1193_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1842 a_239_172# a_133_287# S1 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1843 a_352_485# a_347_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1844 a_49_368# a_31_368# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1845 a_1176_116# a_1012_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1846 a_851_368# a_776_396# a_837_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1847 a_1263_549# a_1171_502# a_1270_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1848 vss CLK a_863_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1849 vdd a_273_10# a_296_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1850 vdd a_512_116# a_559_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1851 a_881_701# a_863_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1852 a_937_593# B5_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1853 vss a_352_116# a_399_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
C0 a_1103_549# a_957_269# 0.03048f
C1 a_487_701# a_521_701# 0.10119f
C2 a_440_10# vss 0.0646f
C3 a_1072_701# a_1025_701# 0.1807f
C4 a_1041_701# a_1049_701# 0
C5 a_1191_593# CLK 0.13427f
C6 S3_reg vss 0.10125f
C7 a_965_287# a_971_221# 0.12932f
C8 a_1104_701# vss 0.0646f
C9 a_125_269# CLK 0.2198f
C10 a_815_368# a_940_432# 0.07957f
C11 a_957_269# a_845_269# 0.29415f
C12 a_326_269# a_349_269# 0.29028f
C13 a_377_10# CLK 0
C14 a_928_10# a_905_10# 0.04268f
C15 vdd a_688_593# 0.25496f
C16 a_815_368# a_868_390# 0.09367f
C17 a_1041_701# vss 0.06199f
C18 a_1065_593# a_1081_593# 0.09463f
C19 a_73_10# a_89_10# 0.09463f
C20 a_352_485# a_326_269# 0.01852f
C21 a_1046_269# C4_out 0.00989f
C22 a_279_549# a_286_485# 0
C23 vdd a_1256_593# 0.13546f
C24 vdd a_1209_593# 0.30112f
C25 a_1261_224# a_1252_224# 0
C26 a_1063_116# a_1016_116# 0
C27 vdd a_1194_545# 0
C28 a_699_258# vss 0.54513f
C29 a_977_116# vss 0.02103f
C30 a_326_269# CLK 0.13801f
C31 a_349_269# a_219_368# 0.12027f
C32 vdd a_408_10# 0.13546f
C33 vdd a_512_485# 0.23388f
C34 a_851_502# a_903_593# 0.02087f
C35 a_1081_593# B6_in 0.22426f
C36 vdd a_960_10# 0.2529f
C37 a_273_701# vss 0.02386f
C38 a_214_482# a_238_545# 0.00675f
C39 a_28_150# a_54_536# 0.10046f
C40 a_1104_10# CLK 0
C41 C8_out a_1069_269# 0.02312f
C42 a_199_10# vss 0.04879f
C43 a_199_10# a_233_10# 0.10119f
C44 a_853_287# vss 0.0257f
C45 a_718_536# a_692_150# 0.10046f
C46 a_95_593# a_160_593# 0.0129f
C47 a_113_593# a_129_593# 0.09463f
C48 a_793_10# a_816_10# 0.33767f
C49 a_699_258# a_741_287# 0
C50 a_1171_502# a_1270_485# 0
C51 vdd a_363_221# 0.21653f
C52 a_505_701# CLK 0.01595f
C53 a_273_10# a_296_10# 0.33767f
C54 a_219_224# vss 0
C55 a_133_287# a_239_172# 0.00635f
C56 a_1087_368# a_1073_368# 0
C57 a_461_269# a_491_368# 0.05129f
C58 a_878_482# vss 0.1183f
C59 CLK a_219_368# 0.03087f
C60 a_552_10# a_529_10# 0.04268f
C61 a_133_287# vss 0.0432f
C62 a_27_502# clk_eval0 0.13312f
C63 a_1176_116# a_965_287# 0.00333f
C64 vdd a_398_545# 0
C65 a_214_166# S1 0.10812f
C66 vdd a_1284_224# 0.2529f
C67 a_416_396# a_438_269# 0.03513f
C68 a_897_701# vss 0.06199f
C69 vdd B0_in 0.14004f
C70 vss a_559_116# 0
C71 a_815_368# vss 0.15787f
C72 a_374_482# a_326_269# 0.24921f
C73 vdd a_1151_10# 0.39474f
C74 a_440_701# vss 0.0646f
C75 vdd a_1288_593# 0.2529f
C76 a_1194_116# vss 0
C77 a_96_368# a_49_368# 0.1807f
C78 a_741_287# a_853_287# 0.02106f
C79 a_65_368# a_73_368# 0
C80 a_27_502# a_126_485# 0
C81 a_815_368# a_1104_390# 0.00982f
C82 a_1198_482# a_1222_545# 0.00678f
C83 vdd S1_reg 0.13371f
C84 vdd a_529_701# 0.24684f
C85 vdd a_1016_485# 0.23388f
C86 vdd a_344_432# 0.18936f
C87 a_1284_224# C8_reg 0.08218f
C88 a_343_10# a_417_10# 0.16426f
C89 a_361_10# a_385_10# 0.10882f
C90 a_129_701# vss 0.02386f
C91 CLK A3_in 0.0166f
C92 S0 vss 0.19232f
C93 a_31_368# clk_eval0 0.00408f
C94 a_534_166# S3 0.10812f
C95 a_1169_701# a_1151_701# 0.21354f
C96 a_1025_701# a_1049_701# 0.10882f
C97 a_815_368# a_741_287# 0
C98 a_1007_701# a_1081_701# 0.16426f
C99 a_1011_502# a_1034_545# 0
C100 a_733_269# vss 0.18437f
C101 a_1089_593# CLK 0
C102 a_361_10# vss 0.08368f
C103 vss a_1034_485# 0
C104 a_237_269# a_326_269# 0.13177f
C105 a_1038_166# S6 0.10812f
C106 vdd a_475_296# 0
C107 a_780_432# a_815_368# 0.05814f
C108 a_1025_701# vss 0.08368f
C109 a_425_593# a_401_593# 0.10882f
C110 a_580_432# CLK 0
C111 a_96_368# CLK 0
C112 a_383_593# a_401_593# 0.21354f
C113 vdd a_1216_701# 0.13546f
C114 a_512_485# a_416_396# 0.01852f
C115 a_425_593# vss 0.06446f
C116 a_383_593# vss 0.04879f
C117 a_347_502# B2_in 0.09965f
C118 a_749_224# vss 0
C119 a_1221_224# C8_out 0.22518f
C120 a_930_292# CLK 0
C121 a_73_701# A0_in 0.1855f
C122 a_741_287# a_733_269# 0.02312f
C123 a_699_258# a_706_224# 0.00336f
C124 vdd a_1112_593# 0.13546f
C125 a_192_485# a_238_485# 0
C126 a_120_10# vss 0.06202f
C127 a_1198_482# a_1198_536# 0.36209f
C128 a_237_269# a_219_368# 0.10187f
C129 vdd a_1121_593# 0.18816f
C130 a_1225_701# a_1171_502# 0.0017f
C131 a_1205_224# a_1221_224# 0.09463f
C132 a_902_485# vss 0
C133 a_32_116# vss 0.07518f
C134 a_1187_224# a_1252_224# 0.0129f
C135 a_897_701# a_905_701# 0
C136 a_1198_536# a_1012_396# 0.10046f
C137 a_928_701# a_881_701# 0.1807f
C138 a_434_292# C4_out 0.04416f
C139 vdd a_54_113# 0.89633f
C140 a_1187_224# CLK 0.13454f
C141 a_55_10# CLK 0.13424f
C142 S7_reg vss 0.10125f
C143 a_1263_549# a_1198_482# 0.00993f
C144 a_741_287# a_749_224# 0.0057f
C145 a_706_292# a_715_224# 0
C146 a_601_593# vss 0.02386f
C147 a_940_432# a_934_269# 0.00581f
C148 a_1025_10# CLK 0.01595f
C149 a_245_287# S2 0.21765f
C150 a_487_10# S3 0.05769f
C151 S5_reg a_937_10# 0.0017f
C152 a_97_10# vss 0.06446f
C153 a_818_292# a_818_224# 0.14545f
C154 a_273_10# CLK 0
C155 a_129_10# a_120_10# 0
C156 vdd clk_eval0 1.48913f
C157 a_28_150# a_125_269# 0.45407f
C158 a_868_390# a_934_269# 0.10139f
C159 a_28_150# a_184_368# 0
C160 vdd a_357_287# 0.44866f
C161 vdd C8_out 0.59155f
C162 a_141_224# vss 0
C163 a_1016_432# a_1016_368# 0
C164 a_718_482# vss 0.29655f
C165 a_1087_368# a_1073_426# 0
C166 a_54_482# B0_in 0
C167 a_512_116# vss 0.07518f
C168 a_1046_269# a_1012_396# 0.07194f
C169 a_105_368# vss 0.02386f
C170 a_930_292# C4_out 0.11593f
C171 vdd a_1205_224# 0.30112f
C172 a_753_701# vss 0.06199f
C173 a_851_502# a_878_536# 0.05262f
C174 a_237_269# a_434_292# 0.11095f
C175 a_1042_292# a_1046_269# 0.10207f
C176 A2_in vss 0.03032f
C177 a_965_287# a_957_269# 0.02312f
C178 a_903_116# S5 0
C179 vdd a_1049_10# 0.24684f
C180 CLK B2_in 0.01626f
C181 a_361_701# vss 0.08368f
C182 a_1209_593# a_1256_593# 0.1807f
C183 a_1233_593# a_1225_593# 0
C184 a_561_701# a_584_701# 0.33767f
C185 a_1185_701# A7_in 0.22518f
C186 a_1000_593# vss 0.0646f
C187 a_930_292# a_930_224# 0.14545f
C188 a_1191_593# a_1233_593# 0.11161f
C189 a_440_10# CLK 0
C190 S3_reg CLK 0
C191 vdd a_960_701# 0.2529f
C192 a_718_482# a_856_593# 0.08242f
C193 a_1104_701# CLK 0
C194 vdd a_856_485# 0.23388f
C195 a_239_593# a_281_593# 0.11161f
C196 a_187_502# a_238_545# 0
C197 a_273_701# a_296_701# 0.33767f
C198 vdd a_475_221# 0.2395f
C199 a_133_287# a_98_224# 0.002f
C200 a_1051_224# vss 0
C201 a_461_269# a_434_292# 0.04325f
C202 a_881_701# vss 0.08368f
C203 a_105_368# a_128_368# 0.33767f
C204 a_1041_701# CLK 0
C205 a_347_502# a_440_701# 0.08218f
C206 a_192_116# a_180_396# 0.19208f
C207 a_706_224# a_733_269# 0.00456f
C208 a_534_536# a_599_549# 0.09794f
C209 a_699_258# CLK 0.0406f
C210 a_210_292# a_237_269# 0.04292f
C211 vss a_934_269# 0.09442f
C212 a_273_10# a_264_10# 0
C213 a_1169_701# vss 0.08368f
C214 a_968_593# a_977_593# 0
C215 vdd a_1151_701# 0.39474f
C216 a_73_701# vss 0.08368f
C217 a_863_701# A5_in 0.05769f
C218 a_217_701# vss 0.08368f
C219 a_874_172# a_853_287# 0
C220 vdd S5_reg 0.13371f
C221 vss a_1069_269# 0.04447f
C222 a_273_701# CLK 0
C223 a_1046_269# a_845_269# 0.05347f
C224 a_343_701# a_417_701# 0.16426f
C225 vdd a_1072_701# 0.13546f
C226 a_361_701# a_385_701# 0.10882f
C227 a_239_593# B1_in 0.05743f
C228 a_706_224# a_749_224# 0
C229 a_1171_502# a_1198_536# 0.05262f
C230 a_281_593# vss 0.06446f
C231 a_199_10# CLK 0.13455f
C232 a_853_287# CLK 0
C233 a_818_224# vss 0.17946f
C234 a_153_116# S0 0.13582f
C235 a_1016_116# vss 0.07518f
C236 vdd a_1034_172# 0
C237 a_1225_10# vss 0.02386f
C238 a_1193_701# a_1185_701# 0
C239 a_878_482# CLK 0
C240 a_592_593# vss 0.06202f
C241 a_44_593# clk_eval0 0.06299f
C242 a_903_593# B5_in 0.05743f
C243 a_761_10# vss 0.06446f
C244 a_357_287# a_416_396# 0.08961f
C245 vdd a_552_701# 0.13546f
C246 a_1011_502# a_1081_593# 0.0325f
C247 a_1171_502# a_1263_549# 0.11139f
C248 a_27_502# vss 0.12047f
C249 a_897_701# CLK 0
C250 vdd a_1176_432# 0.18936f
C251 vdd A0_in 0.14077f
C252 a_54_113# a_438_269# 0.02013f
C253 a_425_593# a_347_502# 0
C254 a_815_368# CLK 0.01491f
C255 a_699_258# C4_out 0.02985f
C256 a_383_593# a_347_502# 0.01029f
C257 a_322_224# a_331_224# 0
C258 S7_reg a_1248_10# 0.08218f
C259 vdd a_217_10# 0.30112f
C260 a_440_701# CLK 0
C261 vdd a_818_292# 0.37459f
C262 a_527_593# vss 0.04879f
C263 a_853_287# a_856_116# 0
C264 a_408_701# vss 0.06202f
C265 a_1065_593# a_1089_593# 0.10882f
C266 a_741_287# a_818_224# 0
C267 a_239_116# vss 0
C268 a_601_593# a_534_482# 0.0017f
C269 a_973_224# vss 0
C270 a_878_536# a_943_549# 0.09794f
C271 vss B1_in 0.03994f
C272 a_129_701# CLK 0
C273 a_706_292# a_776_396# 0
C274 clk_eval0 a_438_269# 0.10884f
C275 a_815_368# a_1073_426# 0
C276 a_940_432# a_940_368# 0
C277 vdd a_98_292# 0.37459f
C278 a_363_221# a_344_432# 0.05829f
C279 a_344_368# a_219_368# 0
C280 a_699_258# a_930_224# 0.00336f
C281 a_937_10# vss 0.02386f
C282 S0 CLK 0.01041f
C283 a_374_166# vss 0.02194f
C284 a_881_701# a_905_701# 0.10882f
C285 a_357_287# a_438_269# 0
C286 a_853_287# C4_out 0.0512f
C287 a_863_701# a_937_701# 0.16426f
C288 a_31_368# vss 0.04879f
C289 a_245_287# a_253_224# 0.00569f
C290 vdd a_928_701# 0.13546f
C291 a_1171_502# a_1225_593# 0
C292 vdd a_210_545# 0
C293 a_79_116# vss 0
C294 S2_reg vss 0.10125f
C295 a_326_269# a_420_432# 0.06253f
C296 a_1171_502# a_1191_593# 0.01541f
C297 vdd a_633_116# 0.06453f
C298 a_187_502# a_273_701# 0.0017f
C299 vdd a_940_432# 0.18936f
C300 a_416_396# a_475_221# 0.00973f
C301 a_54_113# a_365_224# 0
C302 a_50_545# clk_eval0 0
C303 a_129_701# a_152_701# 0.33767f
C304 a_1072_10# a_1049_10# 0.04268f
C305 a_851_368# a_776_396# 0.0031f
C306 a_921_593# vss 0.08368f
C307 a_733_269# CLK 0.00973f
C308 vdd a_868_390# 0.19821f
C309 a_691_502# B4_in 0.01625f
C310 a_199_10# a_264_10# 0.0129f
C311 a_361_10# CLK 0.01595f
C312 a_1042_224# a_1083_221# 0.00336f
C313 a_815_368# C4_out 0.07218f
C314 a_1025_701# CLK 0.01595f
C315 a_1038_536# a_1103_549# 0.09794f
C316 a_98_224# a_141_224# 0
C317 a_374_536# vss 0.0838f
C318 a_793_593# a_718_482# 0
C319 a_817_116# vss 0.02103f
C320 a_357_287# a_365_224# 0.0057f
C321 a_322_292# a_331_224# 0
C322 a_425_593# CLK 0
C323 a_1221_224# vss 0.06199f
C324 vdd a_239_593# 0.39474f
C325 a_73_701# a_97_701# 0.10882f
C326 a_438_269# a_475_221# 0.10769f
C327 a_241_426# a_125_269# 0.00339f
C328 a_133_287# a_214_166# 0.2451f
C329 a_343_10# S2 0.05769f
C330 a_793_701# vss 0.02386f
C331 a_383_593# CLK 0.13455f
C332 a_326_269# a_322_224# 0.04389f
C333 a_408_701# a_385_701# 0.04268f
C334 a_897_10# vss 0.06199f
C335 a_217_701# a_241_701# 0.10882f
C336 vdd a_1169_10# 0.30112f
C337 a_120_10# CLK 0
C338 a_530_485# vss 0
C339 vdd a_385_10# 0.24684f
C340 a_137_593# vss 0.06446f
C341 a_937_593# a_921_593# 0.09463f
C342 vdd a_1049_701# 0.24684f
C343 a_957_269# a_971_221# 0.08732f
C344 a_199_701# a_233_701# 0.10119f
C345 a_968_593# a_903_593# 0.0129f
C346 a_1041_10# S6 0.22518f
C347 a_363_221# a_54_113# 0.12491f
C348 vss a_940_368# 0
C349 a_1087_368# a_1012_396# 0.02933f
C350 a_601_593# CLK 0
C351 vdd a_401_593# 0.30112f
C352 vdd a_239_172# 0
C353 vdd a_971_296# 0
C354 a_97_10# CLK 0
C355 a_363_221# clk_eval0 0.01491f
C356 a_401_593# a_448_593# 0.1807f
C357 vdd vss 0.79021f
C358 vdd a_233_10# 0.13526f
C359 a_878_166# vss 0.02194f
C360 a_1038_482# a_1038_536# 0.36178f
C361 a_1225_10# a_1248_10# 0.33767f
C362 a_718_482# CLK 0
C363 a_448_593# vss 0.06202f
C364 a_357_287# a_363_221# 0.12933f
C365 vdd a_1104_390# 0.17985f
C366 a_606_485# vss 0
C367 a_784_701# a_793_701# 0
C368 vdd S0_reg 0.13371f
C369 a_749_224# C4_out 0
C370 a_105_368# CLK 0
C371 a_699_258# a_692_150# 0.01947f
C372 a_1248_701# vss 0.0646f
C373 a_322_292# a_326_269# 0.11485f
C374 a_753_701# CLK 0
C375 a_457_593# a_383_593# 0.16426f
C376 a_50_485# vss 0
C377 C8_reg vss 0.0946f
C378 CLK A2_in 0.0166f
C379 a_507_502# a_508_390# 0
C380 a_361_701# CLK 0.01595f
C381 a_584_10# vss 0.0646f
C382 vdd a_129_10# 0.18816f
C383 vdd a_856_593# 0.2529f
C384 a_1000_593# CLK 0
C385 vdd a_741_287# 0.44866f
C386 a_264_701# vss 0.06202f
C387 a_545_593# a_592_593# 0.1807f
C388 a_569_593# a_561_593# 0
C389 a_741_287# a_878_166# 0.2451f
C390 vdd a_363_296# 0
C391 a_930_292# a_845_269# 0.11095f
C392 a_210_224# a_253_224# 0
C393 vdd a_937_593# 0.13526f
C394 a_241_368# a_255_368# 0
C395 S2 a_473_116# 0.13582f
C396 vdd a_128_368# 0.2529f
C397 a_777_593# vss 0.08368f
C398 a_1081_10# a_1104_10# 0.33767f
C399 a_863_10# vss 0.04879f
C400 a_783_549# a_733_269# 0.03048f
C401 vdd a_784_701# 0.13546f
C402 a_699_258# a_708_593# 0.06299f
C403 vdd a_559_172# 0
C404 vdd a_780_432# 0.18936f
C405 a_881_701# CLK 0.01595f
C406 a_527_593# a_545_593# 0.21354f
C407 a_27_502# a_32_485# 0.20359f
C408 vdd a_1194_172# 0
C409 vdd a_385_701# 0.24684f
C410 a_512_116# C4_out 0
C411 a_1041_10# a_1007_10# 0.10119f
C412 a_1110_485# vss 0
C413 vdd a_1047_593# 0.39474f
C414 a_1121_593# a_1112_593# 0
C415 a_133_287# a_28_150# 0.12932f
C416 S5_reg a_960_10# 0.08218f
C417 a_272_390# vss 0.02795f
C418 a_487_701# a_505_701# 0.21354f
C419 CLK a_934_269# 0.01962f
C420 a_1169_701# CLK 0.01563f
C421 a_753_10# vss 0.06199f
C422 a_1110_485# a_1104_390# 0
C423 a_73_701# CLK 0.01595f
C424 C4_out a_530_172# 0
C425 a_699_258# a_1042_292# 0.06169f
C426 a_696_485# vss 0.06455f
C427 a_217_701# CLK 0.01595f
C428 a_214_536# vss 0.0838f
C429 a_255_368# a_219_368# 0
C430 CLK a_1069_269# 0.00973f
C431 a_374_166# a_352_116# 0.01142f
C432 a_824_593# a_833_593# 0
C433 a_718_482# a_801_593# 0
C434 vdd a_905_701# 0.24684f
C435 a_281_593# CLK 0
C436 a_377_701# a_343_701# 0.10119f
C437 a_219_368# a_580_368# 0
C438 vdd a_718_166# 0.21134f
C439 a_31_368# a_49_368# 0.21354f
C440 a_859_296# CLK 0
C441 a_1016_432# a_1046_269# 0.05815f
C442 a_420_368# vss 0
C443 a_691_502# a_759_593# 0.03131f
C444 vss a_184_432# 0.06451f
C445 S6_reg vss 0.10125f
C446 a_28_150# S0 0
C447 vdd a_214_482# 0.53453f
C448 vdd a_1062_545# 0
C449 vdd a_296_10# 0.2529f
C450 a_592_593# CLK 0
C451 a_44_593# vss 0.08549f
C452 a_416_396# vss 0.04771f
C453 a_761_10# CLK 0
C454 vdd a_97_701# 0.24684f
C455 a_398_485# vss 0
C456 a_27_502# CLK 0.18936f
C457 a_54_113# clk_eval0 0.03882f
C458 vdd B7_in 0.14076f
C459 a_692_150# a_733_269# 0.45386f
C460 a_487_701# A3_in 0.05769f
C461 vdd a_241_701# 0.24684f
C462 a_374_536# a_347_502# 0.05262f
C463 S7 S7_reg 0
C464 a_357_287# a_54_113# 0.05087f
C465 a_718_482# a_783_549# 0.0093f
C466 C4_out a_934_269# 0.18725f
C467 a_54_482# vss 0.29655f
C468 a_815_368# a_1012_396# 0.23921f
C469 vdd a_313_593# 0.18816f
C470 a_89_701# a_73_701# 0.09463f
C471 a_120_701# a_55_701# 0.0129f
C472 a_527_593# CLK 0.13429f
C473 a_125_269# a_180_396# 0.04674f
C474 a_27_502# a_152_701# 0.08218f
C475 a_1011_502# a_1038_536# 0.05262f
C476 a_719_701# vss 0.04879f
C477 vdd a_706_224# 0.00794f
C478 a_408_701# CLK 0
C479 a_475_296# a_475_221# 0.00647f
C480 vdd a_1198_166# 0.21134f
C481 a_1072_10# vss 0.06202f
C482 a_718_536# a_691_502# 0.05261f
C483 a_903_593# a_977_593# 0.16426f
C484 vdd a_1248_10# 0.2529f
C485 a_921_593# a_945_593# 0.10882f
C486 vss a_438_269# 0.11639f
C487 C4_out a_1069_269# 0.04888f
C488 A1_in vss 0.03032f
C489 CLK B1_in 0.00982f
C490 a_357_287# clk_eval0 0
C491 vdd a_534_482# 0.64447f
C492 a_930_224# a_934_269# 0.04389f
C493 a_937_10# CLK 0
C494 a_241_701# a_264_701# 0.04268f
C495 a_31_368# CLK 0.13424f
C496 a_529_701# a_552_701# 0.04268f
C497 a_374_536# a_349_269# 0
C498 a_699_258# a_845_269# 0.27426f
C499 S2_reg CLK 0
C500 a_818_224# C4_out 0.02774f
C501 a_245_287# a_326_269# 0.12973f
C502 a_1205_224# C8_out 0.1855f
C503 a_28_150# a_32_116# 0.1924f
C504 a_505_10# vss 0.08368f
C505 vdd a_545_593# 0.30112f
C506 a_1216_701# a_1151_701# 0.0129f
C507 a_1187_224# a_1229_224# 0.11161f
C508 a_54_113# a_475_221# 0.07218f
C509 a_374_536# a_352_485# 0.02535f
C510 a_580_432# a_580_368# 0
C511 vdd a_347_502# 0.65438f
C512 vdd a_313_116# 0.06453f
C513 a_761_10# a_719_10# 0.11161f
C514 a_921_593# CLK 0.01562f
C515 vdd a_98_224# 0.00794f
C516 vdd a_793_593# 0.13526f
C517 a_365_224# vss 0
C518 a_1034_116# S6 0
C519 a_853_287# a_845_269# 0.02312f
C520 vdd a_352_116# 0.24882f
C521 vdd a_32_485# 0.23388f
C522 vdd a_49_368# 0.30112f
C523 a_688_593# vss 0.05401f
C524 a_793_701# a_816_701# 0.33767f
C525 a_737_701# a_753_701# 0.09463f
C526 a_385_10# a_408_10# 0.04268f
C527 a_719_701# a_784_701# 0.0129f
C528 a_245_287# a_219_368# 0.12932f
C529 a_214_482# a_214_536# 0.36178f
C530 vdd a_153_116# 0.06453f
C531 a_973_224# C4_out 0
C532 a_1169_701# A7_in 0.1855f
C533 a_718_482# a_692_150# 0.24921f
C534 a_851_502# a_878_482# 0.26048f
C535 a_793_701# CLK 0
C536 a_180_396# a_219_368# 0.01258f
C537 a_357_287# a_475_221# 0
C538 a_1011_502# a_1089_593# 0
C539 a_1137_116# S6 0.13582f
C540 a_897_10# CLK 0
C541 vdd a_296_701# 0.2529f
C542 vdd S4_reg 0.13371f
C543 a_1256_593# vss 0.06202f
C544 vdd a_945_593# 0.24684f
C545 a_1209_593# vss 0.08368f
C546 vdd a_349_269# 0.2841f
C547 a_851_368# a_837_368# 0
C548 a_815_368# a_845_269# 0.18099f
C549 a_137_593# CLK 0
C550 a_187_502# B1_in 0.09032f
C551 a_930_224# a_973_224# 0
C552 a_408_10# vss 0.06202f
C553 a_192_116# a_210_116# 0
C554 vdd a_352_485# 0.23388f
C555 a_512_485# vss 0.06455f
C556 a_960_10# vss 0.0646f
C557 vdd a_874_172# 0
C558 a_761_10# a_784_10# 0.04268f
C559 a_1151_10# a_1169_10# 0.21354f
C560 vdd a_1252_224# 0.13546f
C561 vdd a_816_701# 0.2529f
C562 a_824_593# a_759_593# 0.0129f
C563 a_374_482# a_374_536# 0.36178f
C564 a_793_593# a_777_593# 0.09463f
C565 S7 a_1225_10# 0
C566 S6 a_1025_10# 0.1855f
C567 vdd CLK 10.4237f
C568 a_363_221# vss 0.07457f
C569 a_1016_485# a_1062_485# 0
C570 vdd a_169_593# 0.18816f
C571 a_448_593# CLK 0
C572 a_1284_224# vss 0.0646f
C573 a_55_10# a_73_10# 0.21354f
C574 vdd a_152_701# 0.2529f
C575 a_281_593# a_273_593# 0
C576 a_257_593# a_304_593# 0.1807f
C577 a_534_482# a_416_396# 0.24921f
C578 vss B0_in 0.03994f
C579 vdd a_1176_485# 0.23388f
C580 a_27_502# a_95_593# 0.03131f
C581 vdd a_1073_426# 0.18181f
C582 a_1151_10# vss 0.04879f
C583 a_1288_593# vss 0.0646f
C584 a_98_292# a_54_113# 0.11619f
C585 a_965_287# a_930_292# 0.04416f
C586 a_1169_701# a_1193_701# 0.10882f
C587 a_439_549# a_374_536# 0.09794f
C588 a_584_10# CLK 0
C589 a_815_368# a_1176_368# 0
C590 a_507_502# B3_in 0.10889f
C591 S1_reg vss 0.10125f
C592 a_529_701# vss 0.06446f
C593 a_264_701# CLK 0
C594 vdd a_856_116# 0.24882f
C595 a_363_221# a_363_296# 0.00647f
C596 a_1016_485# vss 0.06455f
C597 a_1216_10# a_1193_10# 0.04268f
C598 a_1083_296# CLK 0
C599 a_878_166# a_856_116# 0.01142f
C600 vss a_344_432# 0.06451f
C601 a_98_292# clk_eval0 0.06234f
C602 vdd a_874_545# 0
C603 vdd a_374_482# 0.53072f
C604 a_897_10# a_881_10# 0.09463f
C605 a_863_10# CLK 0.13455f
C606 vdd a_89_701# 0.13526f
C607 a_777_593# CLK 0.01595f
C608 vss a_780_368# 0
C609 a_487_10# a_561_10# 0.16426f
C610 a_1041_701# A6_in 0.22518f
C611 a_245_287# a_210_292# 0.04416f
C612 vdd C4_out 1.19643f
C613 vdd a_719_10# 0.39474f
C614 a_507_502# a_530_545# 0
C615 a_273_593# B1_in 0.22518f
C616 vdd a_457_593# 0.18816f
C617 a_874_116# vss 0
C618 a_1042_292# a_1051_224# 0
C619 vdd a_187_502# 0.6518f
C620 a_1011_502# a_1104_701# 0.08218f
C621 a_32_485# a_54_482# 0.00295f
C622 a_27_502# a_28_150# 0.01749f
C623 a_272_390# CLK 0.08871f
C624 vdd a_264_10# 0.13546f
C625 a_477_224# a_434_224# 0
C626 a_349_269# a_416_396# 0.02178f
C627 a_1012_396# a_934_269# 0.13859f
C628 a_457_593# a_448_593# 0
C629 vdd a_930_224# 0.00794f
C630 a_818_224# a_827_224# 0
C631 a_398_485# a_349_269# 0
C632 vdd a_439_549# 0.4455f
C633 vdd a_214_166# 0.21134f
C634 a_1209_593# B7_in 0.18456f
C635 a_878_482# a_943_549# 0.0093f
C636 a_753_10# CLK 0
C637 vdd a_881_10# 0.30112f
C638 a_210_224# a_219_368# 0.00336f
C639 vdd a_801_593# 0.24684f
C640 a_1216_701# vss 0.06202f
C641 a_584_701# a_507_502# 0.08218f
C642 a_1007_10# a_1025_10# 0.21354f
C643 a_343_10# a_377_10# 0.10119f
C644 vdd a_79_172# 0
C645 a_1012_396# a_1069_269# 0.09759f
C646 a_352_485# a_398_485# 0
C647 vdd a_237_269# 0.39829f
C648 a_1042_292# a_1069_269# 0.04292f
C649 a_1112_593# vss 0.06202f
C650 a_357_287# a_443_224# 0
C651 a_552_10# a_487_10# 0.0129f
C652 a_759_593# B4_in 0.05769f
C653 a_1063_116# vss 0
C654 a_1121_593# vss 0.02386f
C655 a_853_287# S6 0.21801f
C656 S6_reg CLK 0
C657 CLK a_184_432# 0
C658 a_349_269# a_438_269# 0.03785f
C659 a_851_368# a_837_426# 0
C660 a_416_396# CLK 0.18588f
C661 a_780_432# a_780_368# 0
C662 a_477_426# a_508_390# 0.00719f
C663 a_28_150# a_31_368# 0.01586f
C664 a_44_593# CLK 0
C665 a_54_113# a_239_172# 0
C666 vdd a_784_10# 0.13546f
C667 vdd a_783_549# 0.4455f
C668 vdd A7_in 0.15016f
C669 a_95_593# a_137_593# 0.11161f
C670 a_54_113# vss 0.66495f
C671 vdd a_192_485# 0.23388f
C672 a_54_482# CLK 0
C673 a_561_593# B3_in 0.22518f
C674 a_512_485# a_534_482# 0.00296f
C675 a_743_116# a_696_116# 0
C676 vdd S7 0.50958f
C677 a_777_593# a_801_593# 0.10882f
C678 a_863_10# a_881_10# 0.21354f
C679 a_759_593# a_833_593# 0.16426f
C680 a_169_593# a_54_482# 0.00197f
C681 a_1063_172# a_853_287# 0.00636f
C682 vdd a_461_269# 0.2808f
C683 vss clk_eval0 0.34857f
C684 a_719_701# CLK 0.13455f
C685 a_1072_10# CLK 0
C686 C8_out vss 0.0648f
C687 a_753_10# a_719_10# 0.10119f
C688 CLK A1_in 0.0166f
C689 a_357_287# vss 0.33167f
C690 a_878_536# a_776_396# 0.10046f
C691 a_743_172# C4_out 0.00638f
C692 vdd a_558_545# 0
C693 vdd a_95_593# 0.39474f
C694 CLK a_438_269# 0.05047f
C695 S1_reg a_296_10# 0.08218f
C696 a_817_116# S4 0.13582f
C697 a_126_485# vss 0
C698 a_1205_224# vss 0.08368f
C699 a_508_390# a_491_368# 0.15323f
C700 a_214_536# a_187_502# 0.05262f
C701 S7 C8_reg 0
C702 a_934_269# a_845_269# 0.04821f
C703 vdd a_273_593# 0.13526f
C704 a_125_269# a_73_368# 0.03105f
C705 a_199_10# a_241_10# 0.11161f
C706 a_416_396# C4_out 0.08228f
C707 a_54_113# a_128_368# 0.08218f
C708 a_1049_10# vss 0.06446f
C709 a_853_287# a_965_287# 0.12465f
C710 a_505_10# CLK 0.01595f
C711 a_1046_269# a_1042_224# 0.04389f
C712 a_1047_593# a_1112_593# 0.0129f
C713 vdd a_737_701# 0.30112f
C714 a_1185_10# vdd 0.13526f
C715 a_73_10# S0 0.1855f
C716 a_534_536# a_507_502# 0.05262f
C717 a_960_701# vss 0.0646f
C718 a_1025_701# A6_in 0.1855f
C719 a_1121_593# a_1047_593# 0.16426f
C720 a_845_269# a_1069_269# 0.12236f
C721 a_363_296# clk_eval0 0
C722 a_417_10# a_440_10# 0.33767f
C723 a_856_485# vss 0.06455f
C724 a_347_502# a_398_545# 0
C725 a_326_269# a_370_172# 0
C726 a_210_292# a_210_224# 0.14545f
C727 vdd a_692_150# 0.7933f
C728 vss a_475_221# 0.0581f
C729 vdd a_1193_701# 0.24684f
C730 a_818_224# a_845_269# 0.00456f
C731 a_688_593# CLK 0.07128f
C732 a_1081_701# a_1104_701# 0.33767f
C733 a_851_502# a_902_545# 0
C734 vdd a_28_150# 0.71457f
C735 S3 a_559_116# 0
C736 a_133_287# a_180_396# 0.11169f
C737 vdd S4 0.32382f
C738 vdd a_529_10# 0.24684f
C739 vdd a_1065_593# 0.30112f
C740 a_357_287# a_559_172# 0.00635f
C741 a_1072_701# a_1049_701# 0.04268f
C742 a_505_701# a_521_701# 0.09463f
C743 a_1209_593# CLK 0.0153f
C744 a_214_536# a_192_485# 0.02535f
C745 a_363_221# a_349_269# 0.07368f
C746 a_1038_482# a_934_269# 0.24921f
C747 a_1151_701# vss 0.04879f
C748 a_930_292# a_971_221# 0.19701f
C749 a_815_368# a_1016_432# 0
C750 vdd a_747_296# 0
C751 a_408_10# CLK 0
C752 vdd a_708_593# 0.28878f
C753 vdd a_793_10# 0.18816f
C754 S5_reg vss 0.10125f
C755 a_928_10# a_937_10# 0
C756 a_960_10# CLK 0
C757 a_512_485# a_558_485# 0
C758 a_534_536# a_508_390# 0
C759 a_1072_701# vss 0.06202f
C760 a_73_10# a_120_10# 0.1807f
C761 vdd B6_in 0.14075f
C762 a_1085_224# C8_out 0.00569f
C763 vdd a_1198_482# 0.64447f
C764 a_363_221# CLK 0
C765 a_237_269# a_438_269# 0.05363f
C766 a_377_10# S2 0.22518f
C767 vdd a_1233_593# 0.24684f
C768 vdd a_1012_396# 0.6662f
C769 a_1046_269# a_957_269# 0.15519f
C770 a_461_269# a_416_396# 0.01006f
C771 a_1263_549# a_1270_485# 0
C772 a_552_701# vss 0.06202f
C773 vdd a_1042_292# 0.37459f
C774 a_521_701# A3_in 0.22518f
C775 vdd a_521_10# 0.13526f
C776 a_1176_432# vss 0.06451f
C777 vdd a_599_549# 0.4455f
C778 a_50_172# a_28_150# 0
C779 vss a_399_116# 0
C780 CLK B0_in 0.01007f
C781 a_851_502# a_921_593# 0.02284f
C782 a_73_10# a_97_10# 0.10882f
C783 A0_in vss 0.03032f
C784 a_1151_10# CLK 0.13454f
C785 a_217_10# vss 0.08368f
C786 a_599_549# a_606_485# 0
C787 a_696_485# a_692_150# 0.01852f
C788 a_113_593# a_160_593# 0.1807f
C789 a_818_292# vss 0.30303f
C790 a_95_593# a_54_482# 0
C791 a_217_10# a_233_10# 0.09463f
C792 a_137_593# a_129_593# 0
C793 S1_reg CLK 0
C794 a_699_258# a_706_292# 0.06169f
C795 a_326_269# S2 0
C796 a_529_701# CLK 0
C797 a_461_269# a_438_269# 0.01006f
C798 a_753_10# S4 0.22518f
C799 CLK a_344_432# 0
C800 a_552_10# a_561_10# 0
C801 a_98_292# vss 0.30303f
C802 a_192_116# S1 0.01918f
C803 a_928_701# vss 0.06202f
C804 a_508_390# a_219_368# 0.13143f
C805 vdd a_139_296# 0
C806 vss a_633_116# 0.02103f
C807 a_374_482# a_398_545# 0.00675f
C808 a_699_258# a_691_502# 0.13312f
C809 a_940_432# vss 0.06451f
C810 a_54_113# a_98_224# 0.02774f
C811 vdd a_129_593# 0.13526f
C812 a_55_10# a_89_10# 0.10119f
C813 a_1223_116# vss 0
C814 a_28_150# a_184_432# 0.06253f
C815 a_96_368# a_73_368# 0.04268f
C816 a_741_287# a_818_292# 0
C817 a_719_701# a_737_701# 0.21354f
C818 vss a_868_390# 0.02795f
C819 vdd a_561_701# 0.18816f
C820 a_153_116# a_54_113# 0
C821 a_897_701# A5_in 0.22518f
C822 a_928_10# vdd 0.13546f
C823 vdd a_1103_549# 0.4455f
C824 a_98_224# clk_eval0 0.00336f
C825 a_245_287# a_399_172# 0.00635f
C826 vdd a_420_432# 0.18936f
C827 a_210_224# a_219_224# 0
C828 S6 a_934_269# 0
C829 a_32_485# clk_eval0 0.00144f
C830 a_31_368# C0_in 0.05769f
C831 a_119_549# a_54_536# 0.09794f
C832 a_28_150# a_54_482# 0.24921f
C833 a_54_113# a_349_269# 0.01937f
C834 a_512_116# S3 0.01947f
C835 vdd a_845_269# 0.36329f
C836 a_699_258# a_971_221# 0.00973f
C837 vdd a_851_502# 0.6518f
C838 a_1191_593# a_1265_593# 0.16426f
C839 a_239_593# vss 0.04879f
C840 a_443_224# vss 0
C841 a_776_396# a_837_426# 0.01115f
C842 a_237_269# a_363_221# 0.00947f
C843 a_1011_502# a_934_269# 0.01784f
C844 a_1169_10# vss 0.08368f
C845 a_1112_593# CLK 0
C846 a_874_116# a_856_116# 0
C847 a_349_269# clk_eval0 0.00973f
C848 vss a_1062_485# 0
C849 a_1041_701# a_1007_701# 0.10119f
C850 a_1121_593# CLK 0
C851 a_385_10# vss 0.06446f
C852 a_1016_116# S6 0.01918f
C853 a_357_287# a_349_269# 0.02312f
C854 a_1049_701# vss 0.06446f
C855 a_54_113# CLK 0
C856 vdd a_322_224# 0.00794f
C857 a_928_10# a_863_10# 0.0129f
C858 a_417_701# a_440_701# 0.33767f
C859 vdd a_1171_502# 0.68297f
C860 a_401_593# vss 0.08368f
C861 a_505_10# a_529_10# 0.10882f
C862 a_706_292# a_733_269# 0.04292f
C863 vdd a_1038_482# 0.53072f
C864 CLK clk_eval0 0
C865 a_965_287# a_934_269# 0.04776f
C866 a_233_10# vss 0.06199f
C867 a_815_368# a_971_221# 0
C868 a_1248_701# a_1171_502# 0.08218f
C869 vdd a_1144_593# 0.2529f
C870 a_1229_224# a_1221_224# 0
C871 a_1205_224# a_1252_224# 0.1807f
C872 a_1103_549# a_1110_485# 0
C873 C8_out CLK 0.09165f
C874 a_928_701# a_905_701# 0.04268f
C875 a_1104_390# vss 0.35266f
C876 S0_reg vss 0.10125f
C877 vdd a_241_426# 0.18181f
C878 S7 a_1151_10# 0.0577f
C879 a_1205_224# CLK 0.01563f
C880 a_1049_10# CLK 0
C881 a_1016_432# a_934_269# 0.06253f
C882 a_95_593# B0_in 0.05769f
C883 a_856_593# vss 0.0646f
C884 a_741_287# vss 0.27097f
C885 a_129_10# vss 0.02386f
C886 a_688_593# a_708_593# 0.03214f
C887 a_370_116# vss 0
C888 a_54_113# C4_out 0.0512f
C889 a_54_166# S0 0.10812f
C890 vdd C0_in 0.14077f
C891 a_960_701# CLK 0
C892 a_477_426# a_491_368# 0
C893 a_937_593# vss 0.06199f
C894 a_420_368# a_420_432# 0
C895 vdd a_322_292# 0.37459f
C896 a_521_10# a_505_10# 0.09463f
C897 S0_reg a_129_10# 0.0017f
C898 vdd a_370_545# 0
C899 a_128_368# vss 0.0646f
C900 a_129_593# a_54_482# 0
C901 vdd a_1229_224# 0.24684f
C902 a_416_396# a_420_432# 0.03068f
C903 a_491_368# a_477_368# 0
C904 a_784_701# vss 0.06202f
C905 CLK a_475_221# 0
C906 a_780_432# vss 0.06451f
C907 C8_out C4_out 0.0512f
C908 a_930_292# a_957_269# 0.04292f
C909 a_977_116# S5 0.13582f
C910 a_357_287# C4_out 0.02106f
C911 vdd a_1081_10# 0.18816f
C912 a_54_113# a_214_166# 0
C913 a_385_701# vss 0.06446f
C914 a_1185_10# a_1151_10# 0.10119f
C915 a_352_116# a_399_116# 0
C916 a_65_368# a_31_368# 0.10119f
C917 a_1047_593# vss 0.04879f
C918 a_1233_593# a_1256_593# 0.04268f
C919 a_965_287# a_973_224# 0.00569f
C920 a_930_292# a_939_224# 0
C921 a_1209_593# a_1233_593# 0.10882f
C922 vdd a_487_701# 0.39474f
C923 a_79_172# a_54_113# 0.00638f
C924 vdd a_943_549# 0.4455f
C925 a_237_269# a_54_113# 0.03806f
C926 a_343_10# a_361_10# 0.21354f
C927 a_1151_701# CLK 0.13454f
C928 a_1176_116# a_1194_116# 0
C929 vdd a_255_368# 0.22829f
C930 a_461_269# a_475_296# 0
C931 a_239_593# a_313_593# 0.16426f
C932 a_420_432# a_438_269# 0.05814f
C933 a_89_10# S0 0.22518f
C934 a_98_292# a_98_224# 0.14545f
C935 a_1087_368# a_957_269# 0.00473f
C936 a_853_287# S5 0
C937 a_241_426# a_272_390# 0.00719f
C938 S5_reg CLK 0
C939 a_245_287# a_374_166# 0.2451f
C940 a_1085_224# vss 0
C941 a_905_701# vss 0.06446f
C942 a_1072_701# CLK 0
C943 a_1007_701# a_1025_701# 0.21354f
C944 a_54_166# a_32_116# 0.01142f
C945 a_699_258# a_1042_224# 0.00336f
C946 a_237_269# clk_eval0 0.27477f
C947 a_718_482# a_691_502# 0.25786f
C948 vdd A6_in 0.14077f
C949 a_692_150# a_780_368# 0
C950 a_119_549# a_125_269# 0.03048f
C951 a_1263_549# a_1198_536# 0.09794f
C952 a_718_166# vss 0.02194f
C953 a_512_116# a_530_116# 0
C954 a_214_482# vss 0.1183f
C955 C4_out a_475_221# 0.12932f
C956 a_357_287# a_237_269# 0
C957 a_296_10# vss 0.0646f
C958 a_753_701# a_761_701# 0
C959 a_878_482# a_977_593# 0.0017f
C960 vdd S6 0.32382f
C961 a_881_701# A5_in 0.1855f
C962 a_97_701# vss 0.06446f
C963 a_461_269# a_54_113# 0.00981f
C964 a_241_701# vss 0.06446f
C965 vss B7_in 0.03119f
C966 a_552_701# CLK 0
C967 a_903_172# a_853_287# 0
C968 CLK A0_in 0.0166f
C969 vss a_1073_368# 0
C970 a_1288_593# a_1198_482# 0.08218f
C971 vdd a_73_10# 0.30112f
C972 vdd a_1011_502# 0.65438f
C973 a_217_10# CLK 0.01595f
C974 a_313_593# vss 0.02386f
C975 a_706_224# vss 0.17946f
C976 a_818_292# CLK 0
C977 a_1198_166# vss 0.02194f
C978 a_1193_701# a_1216_701# 0.04268f
C979 vdd a_1063_172# 0
C980 a_1248_10# vss 0.0646f
C981 a_199_701# a_273_701# 0.16426f
C982 a_534_482# vss 0.10109f
C983 a_790_485# vss 0
C984 a_357_287# a_461_269# 0
C985 a_921_593# B5_in 0.18487f
C986 a_897_701# a_863_701# 0.10119f
C987 a_699_258# a_776_396# 0.16725f
C988 vdd a_65_368# 0.13526f
C989 a_272_390# a_255_368# 0.15323f
C990 a_928_701# CLK 0
C991 S2_reg a_417_10# 0.0017f
C992 a_322_224# a_365_224# 0
C993 a_401_593# a_347_502# 0.01027f
C994 a_741_287# a_706_224# 0.002f
C995 a_1065_593# a_1112_593# 0.1807f
C996 vdd a_241_10# 0.24684f
C997 a_545_593# vss 0.08368f
C998 a_1089_593# a_1081_593# 0
C999 S6_reg a_1081_10# 0.0017f
C1000 vdd a_965_287# 0.49325f
C1001 a_347_502# vss 0.11006f
C1002 a_434_292# a_434_224# 0.14545f
C1003 a_313_116# vss 0.02103f
C1004 a_853_287# a_1038_166# 0.24511f
C1005 a_97_10# a_89_10# 0
C1006 a_89_701# A0_in 0.22518f
C1007 a_699_258# a_957_269# 0.00939f
C1008 a_853_287# a_776_396# 0
C1009 a_28_150# a_54_113# 0.13639f
C1010 vdd S3 0.32382f
C1011 a_98_224# vss 0.17946f
C1012 a_344_368# a_344_432# 0
C1013 a_793_593# vss 0.06199f
C1014 a_352_116# vss 0.07518f
C1015 a_129_593# B0_in 0.22518f
C1016 a_32_485# vss 0.06455f
C1017 vdd a_245_287# 0.47857f
C1018 a_49_368# vss 0.08368f
C1019 a_461_269# a_475_221# 0.16193f
C1020 a_818_292# C4_out 0.11619f
C1021 a_878_482# a_776_396# 0.24921f
C1022 a_1171_502# a_1256_593# 0
C1023 vdd a_180_396# 0.64205f
C1024 a_1171_502# a_1209_593# 0.03169f
C1025 a_129_701# a_55_701# 0.16426f
C1026 a_1151_701# A7_in 0.05769f
C1027 vdd a_1016_432# 0.18936f
C1028 a_153_116# vss 0.02103f
C1029 a_934_269# a_971_221# 0.00974f
C1030 a_239_593# CLK 0.13419f
C1031 a_1171_502# a_1194_545# 0
C1032 a_1011_502# a_1110_485# 0
C1033 a_28_150# clk_eval0 0.12478f
C1034 vdd a_1297_116# 0.06453f
C1035 a_1072_10# a_1081_10# 0
C1036 vdd a_1007_10# 0.39474f
C1037 a_1169_10# CLK 0.01563f
C1038 S4_reg vss 0.10125f
C1039 a_296_701# vss 0.0646f
C1040 a_349_269# vss 0.24133f
C1041 a_815_368# a_776_396# 0.03243f
C1042 a_1191_593# a_1225_593# 0.10119f
C1043 a_945_593# vss 0.06446f
C1044 a_217_10# a_264_10# 0.1807f
C1045 a_385_10# CLK 0
C1046 C4_out a_633_116# 0
C1047 vdd B5_in 0.14001f
C1048 a_1049_701# CLK 0
C1049 a_352_116# a_370_116# 0
C1050 a_363_221# a_322_224# 0.00336f
C1051 a_352_485# vss 0.06455f
C1052 a_815_368# a_957_269# 0.01971f
C1053 a_187_502# a_210_545# 0
C1054 a_534_166# a_512_116# 0.01142f
C1055 a_824_593# a_718_482# 0
C1056 a_1252_224# vss 0.06202f
C1057 a_133_287# a_192_116# 0.00333f
C1058 a_120_701# a_129_701# 0
C1059 a_816_701# vss 0.0646f
C1060 a_408_701# a_417_701# 0
C1061 a_401_593# CLK 0.01595f
C1062 a_361_10# S2 0.1855f
C1063 a_971_296# CLK 0
C1064 a_313_593# a_214_482# 0.0017f
C1065 CLK vss 0.68313f
C1066 a_233_10# CLK 0
C1067 a_417_593# B2_in 0.22426f
C1068 a_558_485# vss 0
C1069 vdd a_417_10# 0.18816f
C1070 a_169_593# vss 0.02386f
C1071 a_1069_269# a_1083_221# 0.14108f
C1072 a_217_701# a_233_701# 0.09463f
C1073 a_1012_396# C8_out 0.03673f
C1074 a_937_593# a_945_593# 0
C1075 vdd a_1081_701# 0.18816f
C1076 a_968_593# a_921_593# 0.1807f
C1077 a_733_269# a_776_396# 0.08671f
C1078 S0_reg CLK 0
C1079 a_1042_292# C8_out 0.04416f
C1080 a_152_701# vss 0.0646f
C1081 a_1176_485# vss 0.06455f
C1082 a_239_593# a_187_502# 0.02087f
C1083 a_343_701# A2_in 0.05769f
C1084 a_180_396# a_272_390# 0.01087f
C1085 a_343_701# a_361_701# 0.21354f
C1086 a_1193_701# a_1151_701# 0.11161f
C1087 a_1176_485# a_1104_390# 0
C1088 a_1104_390# a_1073_426# 0.00706f
C1089 a_856_593# CLK 0
C1090 a_129_10# CLK 0
C1091 a_741_287# CLK 0
C1092 S3_reg a_561_10# 0.0017f
C1093 a_214_536# a_180_396# 0.10046f
C1094 a_977_593# a_1000_593# 0.33767f
C1095 a_856_116# vss 0.07518f
C1096 a_1038_482# a_1016_485# 0.00295f
C1097 a_322_292# a_363_221# 0.19701f
C1098 a_937_593# CLK 0
C1099 a_374_482# vss 0.11584f
C1100 a_416_396# S3 0
C1101 a_128_368# CLK 0
C1102 a_691_502# a_793_701# 0.0017f
C1103 a_714_485# vss 0
C1104 a_139_296# clk_eval0 0
C1105 a_89_701# vss 0.06199f
C1106 a_784_701# CLK 0
C1107 vss C4_out 0.04957f
C1108 a_125_269# a_219_368# 0.03786f
C1109 vdd A5_in 0.14077f
C1110 a_180_396# a_184_432# 0.03068f
C1111 a_78_485# vss 0
C1112 a_719_10# vss 0.04879f
C1113 a_385_701# CLK 0
C1114 a_457_593# vss 0.02386f
C1115 vdd a_152_10# 0.2529f
C1116 vdd a_706_292# 0.37459f
C1117 a_741_287# a_856_116# 0.00333f
C1118 a_1047_593# CLK 0.13455f
C1119 a_187_502# vss 0.11285f
C1120 a_569_593# a_592_593# 0.04268f
C1121 a_601_593# a_624_593# 0.33767f
C1122 vdd a_210_224# 0.00794f
C1123 a_930_224# vss 0.13434f
C1124 vdd a_968_593# 0.13546f
C1125 a_264_10# vss 0.06202f
C1126 a_1042_224# a_1051_224# 0
C1127 a_439_549# vss 0.07477f
C1128 a_241_368# a_219_368# 0
C1129 a_214_166# vss 0.02194f
C1130 a_881_10# vss 0.08368f
C1131 a_801_593# vss 0.06446f
C1132 a_863_701# a_881_701# 0.21354f
C1133 a_741_287# C4_out 0.06094f
C1134 vdd a_1157_224# 0.06453f
C1135 vdd a_761_701# 0.24684f
C1136 vdd a_691_502# 0.56069f
C1137 a_326_269# a_219_368# 0.14303f
C1138 a_527_593# a_569_593# 0.11161f
C1139 vdd a_851_368# 0.22829f
C1140 S7 a_1169_10# 0.18551f
C1141 a_905_701# CLK 0
C1142 a_54_113# a_322_224# 0.02774f
C1143 vdd a_1223_172# 0
C1144 vdd a_417_701# 0.18816f
C1145 a_237_269# vss 0.16818f
C1146 a_1072_10# a_1007_10# 0.0129f
C1147 a_718_482# B4_in 0
C1148 a_1041_10# a_1025_10# 0.09463f
C1149 a_50_116# a_32_116# 0
C1150 a_1194_485# vss 0
C1151 a_505_10# S3 0.1855f
C1152 a_1121_593# a_1038_482# 0.0017f
C1153 a_98_292# a_28_150# 0.19701f
C1154 a_296_10# CLK 0
C1155 a_1121_593# a_1144_593# 0.33767f
C1156 a_487_701# a_529_701# 0.11161f
C1157 a_214_482# CLK 0
C1158 a_853_287# a_861_224# 0.00569f
C1159 a_818_292# a_827_224# 0
C1160 a_1042_224# a_1069_269# 0.00456f
C1161 a_239_593# a_273_593# 0.10119f
C1162 C4_out a_559_172# 0
C1163 a_97_701# CLK 0
C1164 a_1194_485# a_1104_390# 0
C1165 a_783_549# vss 0.07477f
C1166 A7_in vss 0.03032f
C1167 a_784_10# vss 0.06202f
C1168 a_322_224# clk_eval0 0.00336f
C1169 vdd a_971_221# 0.21653f
C1170 a_527_593# a_507_502# 0.0154f
C1171 a_241_701# CLK 0
C1172 a_192_485# vss 0.06455f
C1173 a_699_258# a_718_536# 0
C1174 a_357_287# a_322_224# 0.002f
C1175 a_851_502# a_960_701# 0.08218f
C1176 a_714_116# vss 0
C1177 vdd a_54_166# 0.21134f
C1178 a_55_701# a_73_701# 0.21354f
C1179 a_718_482# a_833_593# 0.00197f
C1180 a_851_502# a_856_485# 0.20392f
C1181 vdd a_937_701# 0.18816f
C1182 a_934_269# a_1016_368# 0
C1183 S7 vss 0.06725f
C1184 a_377_701# A2_in 0.22518f
C1185 a_313_593# CLK 0
C1186 a_408_701# a_343_701# 0.0129f
C1187 a_31_368# a_73_368# 0.11161f
C1188 a_1087_368# a_1046_269# 0
C1189 a_377_701# a_361_701# 0.09463f
C1190 a_461_269# vss 0.0581f
C1191 a_199_701# a_217_701# 0.21354f
C1192 a_347_502# a_349_269# 0
C1193 a_1185_10# a_1169_10# 0.09463f
C1194 a_1085_224# C4_out 0
C1195 vdd a_343_10# 0.39474f
C1196 a_1038_166# a_934_269# 0.02727f
C1197 a_534_482# CLK 0.00102f
C1198 a_95_593# vss 0.04879f
C1199 vdd a_1007_701# 0.39474f
C1200 a_352_485# a_347_502# 0.20392f
C1201 a_505_701# A3_in 0.1855f
C1202 a_718_166# C4_out 0.24542f
C1203 vdd a_1083_221# 0.21653f
C1204 a_257_593# a_281_593# 0.10882f
C1205 a_322_292# a_54_113# 0.11593f
C1206 a_273_593# vss 0.06199f
C1207 a_545_593# CLK 0.01562f
C1208 vdd a_336_593# 0.2529f
C1209 a_1011_502# a_1016_485# 0.20392f
C1210 vdd a_233_701# 0.13526f
C1211 a_89_701# a_97_701# 0
C1212 a_120_701# a_73_701# 0.1807f
C1213 a_737_701# vss 0.08368f
C1214 a_347_502# CLK 0.05605f
C1215 a_696_485# a_691_502# 0.20359f
C1216 a_383_593# a_417_593# 0.10119f
C1217 a_1185_10# vss 0.06199f
C1218 a_957_269# a_934_269# 0.01945f
C1219 a_425_593# a_417_593# 0
C1220 vdd a_89_10# 0.13526f
C1221 a_214_482# a_187_502# 0.26048f
C1222 a_1038_166# a_1016_116# 0.01142f
C1223 a_878_482# a_878_536# 0.36178f
C1224 a_322_292# clk_eval0 0.06234f
C1225 a_793_593# CLK 0
C1226 a_692_150# vss 0.07307f
C1227 a_357_287# a_322_292# 0.04441f
C1228 a_49_368# CLK 0.01595f
C1229 a_352_485# a_349_269# 0
C1230 a_706_224# C4_out 0.02774f
C1231 a_561_701# a_552_701# 0
C1232 a_1193_701# vss 0.06446f
C1233 a_897_10# S5 0.22518f
C1234 vdd a_1176_116# 0.24882f
C1235 a_753_701# A4_in 0.22518f
C1236 a_28_150# vss 0.08699f
C1237 a_580_432# a_219_368# 0.07921f
C1238 S4 vss 0.19232f
C1239 a_1083_296# a_1083_221# 0.00647f
C1240 a_529_10# vss 0.06446f
C1241 a_1065_593# vss 0.08368f
C1242 a_296_701# CLK 0
C1243 vdd a_569_593# 0.24684f
C1244 a_374_166# S2 0.10812f
C1245 vdd a_521_701# 0.13526f
C1246 S4_reg CLK 0
C1247 a_1187_224# a_1261_224# 0.16426f
C1248 a_1205_224# a_1229_224# 0.10882f
C1249 a_257_593# B1_in 0.18487f
C1250 a_945_593# CLK 0
C1251 a_349_269# CLK 0.01963f
C1252 vdd a_370_172# 0
C1253 a_761_10# a_737_10# 0.10882f
C1254 a_527_593# a_561_593# 0.10119f
C1255 a_827_224# vss 0
C1256 a_1063_116# S6 0
C1257 a_374_482# a_347_502# 0.26439f
C1258 vdd a_824_593# 0.13546f
C1259 a_741_287# a_692_150# 0.12933f
C1260 vdd a_534_166# 0.21134f
C1261 a_699_258# a_1046_269# 0.10884f
C1262 a_818_292# a_845_269# 0.04292f
C1263 vdd a_73_368# 0.24684f
C1264 vdd a_714_172# 0
C1265 a_708_593# vss 0.08549f
C1266 a_793_10# vss 0.02386f
C1267 a_210_292# a_219_368# 0.19701f
C1268 a_417_10# a_408_10# 0
C1269 a_737_701# a_784_701# 0.1807f
C1270 a_719_701# a_761_701# 0.11161f
C1271 vdd a_507_502# 0.60243f
C1272 a_214_482# a_192_485# 0.00295f
C1273 a_718_482# a_742_545# 0.00675f
C1274 vdd S5 0.32382f
C1275 vdd a_210_172# 0
C1276 vdd a_473_116# 0.06453f
C1277 a_816_701# CLK 0
C1278 a_878_166# S5 0.10812f
C1279 vss B6_in 0.03119f
C1280 a_1198_482# vss 0.10109f
C1281 vdd a_343_701# 0.39474f
C1282 a_507_502# a_606_485# 0
C1283 a_1233_593# vss 0.06446f
C1284 a_32_485# a_78_485# 0
C1285 vdd a_977_593# 0.18816f
C1286 vdd a_24_593# 0.25496f
C1287 a_1012_396# vss 0.12496f
C1288 a_780_432# a_692_150# 0.06253f
C1289 a_1198_482# a_1104_390# 0
C1290 a_169_593# CLK 0
C1291 a_741_287# a_827_224# 0
C1292 a_439_549# a_347_502# 0.11139f
C1293 a_374_482# a_349_269# 0
C1294 a_1042_292# vss 0.09001f
C1295 a_521_10# vss 0.06199f
C1296 a_530_485# a_508_390# 0
C1297 a_1012_396# a_1104_390# 0.03107f
C1298 S6 C8_out 0
C1299 a_599_549# vss 0.07477f
C1300 a_192_116# a_239_116# 0
C1301 a_152_701# CLK 0
C1302 vdd a_903_172# 0
C1303 a_1176_368# a_1176_432# 0
C1304 vdd a_1042_224# 0.00794f
C1305 a_783_549# a_790_485# 0
C1306 a_374_482# a_352_485# 0.00295f
C1307 a_793_593# a_801_593# 0
C1308 vdd a_863_701# 0.39474f
C1309 a_824_593# a_777_593# 0.1807f
C1310 a_718_482# a_759_593# 0
C1311 a_199_10# S1 0.05769f
C1312 a_1065_593# a_1047_593# 0.21354f
C1313 a_1198_166# S7 0.10788f
C1314 S7 a_1248_10# 0
C1315 a_187_502# a_296_701# 0.08218f
C1316 a_815_368# a_1046_269# 0.03437f
C1317 a_344_368# vss 0
C1318 S5 a_863_10# 0.05769f
C1319 vdd a_192_593# 0.2529f
C1320 vdd a_1034_545# 0
C1321 a_374_482# CLK 0
C1322 vdd a_508_390# 0.17989f
C1323 a_439_549# a_349_269# 0.03072f
C1324 a_133_287# S1 0.21764f
C1325 a_718_166# a_692_150# 0.02727f
C1326 a_286_485# vss 0
C1327 a_534_482# a_558_545# 0.00678f
C1328 a_89_701# CLK 0
C1329 vdd a_55_701# 0.39474f
C1330 a_281_593# a_304_593# 0.04268f
C1331 vdd a_199_701# 0.39474f
C1332 CLK C4_out 0.50403f
C1333 vdd S2 0.32382f
C1334 a_508_390# a_606_485# 0
C1335 vdd a_487_10# 0.39474f
C1336 a_133_287# a_125_269# 0.02312f
C1337 a_245_287# a_54_113# 0.10265f
C1338 a_718_166# S4 0.10812f
C1339 a_1047_593# B6_in 0.05735f
C1340 a_129_593# vss 0.06199f
C1341 a_718_482# a_718_536# 0.36178f
C1342 a_237_269# a_349_269# 0.12067f
C1343 a_719_10# CLK 0.13455f
C1344 vdd a_257_593# 0.30112f
C1345 a_457_593# CLK 0
C1346 a_54_113# a_180_396# 0.02014f
C1347 a_187_502# CLK 0.16536f
C1348 a_233_701# A1_in 0.22518f
C1349 a_561_701# vss 0.02386f
C1350 vdd a_1038_166# 0.21134f
C1351 a_965_287# C8_out 0.11758f
C1352 a_1216_10# a_1225_10# 0
C1353 vdd a_1193_10# 0.24684f
C1354 a_928_10# vss 0.06202f
C1355 a_903_593# a_921_593# 0.21354f
C1356 a_1103_549# vss 0.07477f
C1357 vss a_420_432# 0.06451f
C1358 a_264_10# CLK 0
C1359 vdd a_561_593# 0.13526f
C1360 a_245_287# clk_eval0 0
C1361 vdd a_776_396# 0.84899f
C1362 a_897_10# a_905_10# 0
C1363 a_706_224# a_692_150# 0.00336f
C1364 vdd a_624_593# 0.2529f
C1365 a_251_296# a_219_368# 0.00647f
C1366 a_1103_549# a_1104_390# 0
C1367 a_878_166# a_776_396# 0.02727f
C1368 vss a_845_269# 0.19963f
C1369 a_487_701# a_552_701# 0.0129f
C1370 a_357_287# S3 0.21765f
C1371 a_801_593# CLK 0
C1372 a_851_502# vss 0.11285f
C1373 a_199_701# a_264_701# 0.0129f
C1374 vdd a_120_701# 0.13546f
C1375 a_881_10# CLK 0.01595f
C1376 a_180_396# clk_eval0 0.0104f
C1377 a_245_287# a_357_287# 0.05157f
C1378 a_534_166# a_416_396# 0.02727f
C1379 vdd B4_in 0.14004f
C1380 vdd a_737_10# 0.30112f
C1381 a_237_269# CLK 0
C1382 a_507_502# a_416_396# 0.01791f
C1383 vdd a_480_593# 0.2529f
C1384 vdd a_957_269# 0.28146f
C1385 vdd a_377_701# 0.13526f
C1386 a_457_593# a_374_482# 0.0017f
C1387 a_818_224# a_861_224# 0
C1388 a_24_593# a_44_593# 0.03214f
C1389 a_784_10# CLK 0
C1390 a_322_224# vss 0.13434f
C1391 vdd a_833_593# 0.18816f
C1392 a_741_287# a_845_269# 0
C1393 vdd a_192_116# 0.24882f
C1394 vdd a_905_10# 0.24684f
C1395 a_1171_502# vss 0.10504f
C1396 a_343_10# a_408_10# 0.0129f
C1397 a_361_10# a_377_10# 0.09463f
C1398 a_439_549# a_374_482# 0.0093f
C1399 a_1007_10# a_1049_10# 0.11161f
C1400 a_930_224# C4_out 0.02774f
C1401 a_1171_502# a_1104_390# 0
C1402 a_461_269# CLK 0
C1403 a_1038_482# vss 0.11584f
C1404 a_28_150# a_98_224# 0.00336f
C1405 a_777_593# B4_in 0.1855f
C1406 a_1176_368# vss 0
C1407 a_1144_593# vss 0.0646f
C1408 vdd a_903_593# 0.39474f
C1409 a_1012_396# a_1198_166# 0.02727f
C1410 a_32_485# a_28_150# 0.01852f
C1411 a_95_593# CLK 0.13352f
C1412 a_1038_482# a_1104_390# 0
C1413 a_943_549# a_868_390# 0.03048f
C1414 a_28_150# a_49_368# 0.01554f
C1415 a_27_502# a_54_536# 0.05261f
C1416 a_113_593# a_137_593# 0.10882f
C1417 a_416_396# a_508_390# 0.03708f
C1418 a_95_593# a_169_593# 0.16426f
C1419 vdd a_1265_593# 0.18816f
C1420 vdd a_279_549# 0.4455f
C1421 a_599_549# a_534_482# 0.00993f
C1422 a_273_593# CLK 0
C1423 a_696_485# a_742_485# 0
C1424 a_863_10# a_905_10# 0.11161f
C1425 a_192_593# a_54_482# 0.08242f
C1426 a_699_258# a_930_292# 0.06169f
C1427 vss C0_in 0.03032f
C1428 a_737_701# CLK 0.01595f
C1429 a_27_502# a_119_549# 0.11139f
C1430 vdd A4_in 0.14077f
C1431 a_322_292# vss 0.09001f
C1432 a_784_10# a_719_10# 0.0129f
C1433 a_753_10# a_737_10# 0.09463f
C1434 a_527_593# B3_in 0.05735f
C1435 vdd a_113_593# 0.30112f
C1436 a_692_150# CLK 0.13198f
C1437 S4_reg a_793_10# 0.0017f
C1438 a_1229_224# vss 0.06446f
C1439 a_461_269# C4_out 0.02344f
C1440 a_210_485# vss 0
C1441 a_192_485# a_187_502# 0.20392f
C1442 a_733_269# a_837_426# 0.00339f
C1443 a_54_113# a_210_224# 0.02774f
C1444 a_217_10# a_241_10# 0.10882f
C1445 vdd a_304_593# 0.13546f
C1446 a_199_701# A1_in 0.05769f
C1447 a_1081_10# vss 0.02386f
C1448 a_28_150# CLK 0.01946f
C1449 S4 CLK 0.01041f
C1450 a_529_10# CLK 0
C1451 a_1065_593# CLK 0.01595f
C1452 a_1216_10# vdd 0.13546f
C1453 a_487_701# vss 0.04879f
C1454 a_512_485# a_507_502# 0.20391f
C1455 vdd a_696_116# 0.24882f
C1456 a_210_224# clk_eval0 0.00336f
C1457 a_943_549# vss 0.07477f
C1458 a_747_296# CLK 0
C1459 vdd a_417_593# 0.13526f
C1460 vss a_255_368# 0.13583f
C1461 vdd a_742_545# 0
C1462 a_210_292# a_219_224# 0
C1463 a_708_593# CLK 0
C1464 a_793_10# CLK 0
C1465 a_487_10# a_505_10# 0.21354f
C1466 vss a_580_368# 0
C1467 vdd a_1225_701# 0.18816f
C1468 a_1157_224# C8_out 0.13582f
C1469 a_279_549# a_272_390# 0.03048f
C1470 CLK B6_in 0.01626f
C1471 a_199_10# a_273_10# 0.16426f
C1472 vdd a_1081_593# 0.13526f
C1473 A6_in vss 0.03032f
C1474 a_237_269# a_461_269# 0.10089f
C1475 vdd a_78_545# 0
C1476 a_98_292# a_180_396# 0.00816f
C1477 a_1046_269# a_1069_269# 0.0103f
C1478 S3 a_633_116# 0.13582f
C1479 vdd a_561_10# 0.18816f
C1480 a_1225_701# a_1248_701# 0.33767f
C1481 a_529_701# a_521_701# 0
C1482 a_1072_701# a_1081_701# 0
C1483 a_54_113# a_54_166# 0.24542f
C1484 a_214_536# a_279_549# 0.09794f
C1485 a_1171_502# B7_in 0.0985f
C1486 a_692_150# C4_out 0.16669f
C1487 a_1038_482# a_1062_545# 0.00675f
C1488 a_1012_396# CLK 0.0104f
C1489 S6 vss 0.21356f
C1490 a_1042_292# CLK 0
C1491 a_815_368# a_1087_368# 0
C1492 S4 C4_out 0.218f
C1493 vdd a_434_224# 0.00794f
C1494 a_521_10# CLK 0
C1495 a_1176_485# a_1198_482# 0.00296f
C1496 vdd a_759_593# 0.39474f
C1497 vdd a_816_10# 0.2529f
C1498 a_719_10# S4 0.05769f
C1499 a_561_10# a_584_10# 0.33767f
C1500 a_73_10# vss 0.08368f
C1501 a_928_701# B5_in 0
C1502 a_1011_502# vss 0.11006f
C1503 a_1176_485# a_1012_396# 0.01852f
C1504 a_1012_396# a_1073_426# 0.0105f
C1505 a_512_485# a_508_390# 0
C1506 vdd a_54_536# 0.21367f
C1507 a_1011_502# a_1104_390# 0
C1508 vdd a_1222_545# 0
C1509 a_55_10# S0 0.05769f
C1510 a_793_10# a_719_10# 0.16426f
C1511 vdd B3_in 0.14001f
C1512 vdd a_552_10# 0.13546f
C1513 a_65_368# vss 0.06199f
C1514 vdd a_718_536# 0.21367f
C1515 vdd a_119_549# 0.4455f
C1516 a_129_593# CLK 0
C1517 a_241_10# vss 0.06446f
C1518 C8_out a_1083_221# 0.12932f
C1519 a_960_701# a_937_701# 0.33767f
C1520 a_1185_10# S7 0.22549f
C1521 a_241_10# a_233_10# 0
C1522 a_1042_292# C4_out 0.11619f
C1523 a_965_287# vss 0.06202f
C1524 a_759_593# a_777_593# 0.21354f
C1525 a_137_593# a_160_593# 0.04268f
C1526 a_113_593# a_54_482# 0
C1527 a_239_116# S1 0
C1528 a_977_116# a_853_287# 0
C1529 vdd a_477_426# 0.18181f
C1530 vdd a_878_536# 0.21367f
C1531 a_561_701# CLK 0
C1532 a_719_701# A4_in 0.05769f
C1533 a_928_10# CLK 0
C1534 S3 vss 0.23839f
C1535 CLK a_420_432# 0
C1536 vdd a_530_545# 0
C1537 a_245_287# vss 0.04912f
C1538 a_1038_536# a_934_269# 0.10046f
C1539 a_349_269# a_322_224# 0.00456f
C1540 CLK a_845_269# 0.02884f
C1541 a_851_502# CLK 0.16536f
C1542 a_180_396# vss 0.17857f
C1543 a_1011_502# a_1047_593# 0.01029f
C1544 a_1016_432# vss 0.06451f
C1545 vdd a_160_593# 0.13546f
C1546 a_699_258# a_815_368# 0.00973f
C1547 a_1297_116# vss 0.02103f
C1548 a_96_368# a_105_368# 0
C1549 a_1007_10# vss 0.04879f
C1550 a_793_10# a_784_10# 0
C1551 a_125_269# a_31_368# 0.01007f
C1552 a_1151_10# a_1193_10# 0.11161f
C1553 a_55_10# a_120_10# 0.0129f
C1554 a_210_172# a_54_113# 0
C1555 a_120_701# B0_in 0
C1556 vdd a_584_701# 0.2529f
C1557 vss B5_in 0.03994f
C1558 vdd a_1198_536# 0.21367f
C1559 a_1041_10# vdd 0.13526f
C1560 vdd a_491_368# 0.22829f
C1561 a_347_502# a_370_545# 0
C1562 a_187_502# a_286_485# 0
C1563 a_49_368# C0_in 0.1855f
C1564 a_78_545# a_54_482# 0.00675f
C1565 a_1265_593# a_1256_593# 0
C1566 a_357_287# a_534_166# 0.2451f
C1567 a_383_593# B2_in 0.05735f
C1568 a_815_368# a_853_287# 0.12932f
C1569 a_1171_502# CLK 0.07296f
C1570 a_55_10# a_97_10# 0.11161f
C1571 a_374_166# a_326_269# 0.02728f
C1572 a_851_502# a_874_545# 0
C1573 a_1011_502# a_1062_545# 0
C1574 vdd a_1263_549# 0.4455f
C1575 a_718_536# a_696_485# 0.02535f
C1576 a_1038_482# CLK 0
C1577 a_1169_701# a_1185_701# 0.09463f
C1578 a_1072_701# a_1007_701# 0.0129f
C1579 a_1041_701# a_1025_701# 0.09463f
C1580 C4_out a_845_269# 0.02816f
C1581 a_1144_593# CLK 0
C1582 a_417_10# vss 0.02386f
C1583 a_1171_502# a_1176_485# 0.20391f
C1584 a_699_258# a_733_269# 0.24063f
C1585 a_1081_701# vss 0.02386f
C1586 a_322_292# a_349_269# 0.04292f
C1587 vdd a_1046_269# 0.37609f
C1588 a_241_426# CLK 0
C1589 a_937_593# B5_in 0.22518f
C1590 a_434_224# a_438_269# 0.04389f
C1591 a_54_482# a_54_536# 0.36178f
C1592 a_928_10# a_881_10# 0.1807f
C1593 a_851_368# a_868_390# 0.15323f
C1594 a_930_224# a_845_269# 0.00123f
C1595 a_692_150# a_747_296# 0.00647f
C1596 a_374_536# a_326_269# 0.10046f
C1597 a_1042_224# C8_out 0.002f
C1598 CLK C0_in 0.0166f
C1599 a_930_292# a_934_269# 0.11498f
C1600 vdd S1 0.32382f
C1601 vdd a_1225_593# 0.13526f
C1602 a_1176_432# a_1083_221# 0.05814f
C1603 vdd a_1191_593# 0.39474f
C1604 a_940_432# a_971_221# 0.05815f
C1605 a_903_116# vss 0
C1606 a_1229_224# a_1252_224# 0.04268f
C1607 a_1034_116# a_1016_116# 0
C1608 a_477_426# a_416_396# 0.01149f
C1609 a_119_549# a_54_482# 0.0093f
C1610 a_928_701# a_937_701# 0
C1611 a_1265_593# a_1288_593# 0.33767f
C1612 a_54_113# a_477_224# 0
C1613 vdd a_125_269# 0.29738f
C1614 vdd a_377_10# 0.13526f
C1615 A5_in vss 0.03032f
C1616 vdd a_534_536# 0.21367f
C1617 a_214_482# a_180_396# 0.24922f
C1618 a_815_368# a_733_269# 0.03785f
C1619 a_1065_593# B6_in 0.18516f
C1620 a_113_593# B0_in 0.1855f
C1621 a_1081_10# CLK 0
C1622 a_152_10# vss 0.0646f
C1623 a_965_287# a_1198_166# 0.2451f
C1624 a_706_292# vss 0.30303f
C1625 a_95_593# a_129_593# 0.10119f
C1626 a_487_701# CLK 0.13455f
C1627 a_237_269# a_322_224# 0.00123f
C1628 a_210_224# vss 0.17946f
C1629 a_357_287# a_477_224# 0
C1630 a_968_593# vss 0.06202f
C1631 a_1087_368# a_1069_269# 0.05116f
C1632 S0_reg a_152_10# 0.08218f
C1633 CLK a_255_368# 0
C1634 a_521_10# a_529_10# 0
C1635 a_552_10# a_505_10# 0.1807f
C1636 a_1038_166# C8_out 0
C1637 vdd a_326_269# 0.81494f
C1638 a_416_396# a_491_368# 0.0248f
C1639 a_160_593# a_54_482# 0
C1640 a_1157_224# vss 0.02103f
C1641 vdd a_1261_224# 0.18816f
C1642 a_691_502# vss 0.12047f
C1643 a_761_701# vss 0.06446f
C1644 a_851_368# vss 0.13583f
C1645 vss a_530_116# 0
C1646 CLK A6_in 0.0166f
C1647 a_129_10# a_152_10# 0.33767f
C1648 a_1216_10# a_1151_10# 0.0129f
C1649 vdd a_1104_10# 0.2529f
C1650 a_54_113# a_192_116# 0
C1651 a_417_701# vss 0.02386f
C1652 a_741_287# a_706_292# 0.04441f
C1653 a_65_368# a_49_368# 0.09463f
C1654 a_96_368# a_31_368# 0.0129f
C1655 a_1198_482# a_1012_396# 0.24921f
C1656 vdd a_505_701# 0.30112f
C1657 a_28_150# a_139_296# 0.00647f
C1658 a_1261_224# C8_reg 0.0017f
C1659 S6 CLK 0.01041f
C1660 vdd a_1038_536# 0.21367f
C1661 a_343_10# a_385_10# 0.11161f
C1662 a_971_296# a_971_221# 0.00647f
C1663 vdd a_219_368# 0.4978f
C1664 a_1176_116# a_1223_116# 0
C1665 a_1042_292# a_1012_396# 0.01224f
C1666 vss a_971_221# 0.06206f
C1667 a_856_485# a_776_396# 0.01852f
C1668 a_32_116# S0 0.01918f
C1669 a_133_287# a_141_224# 0.00569f
C1670 a_98_292# a_107_224# 0
C1671 vdd a_837_426# 0.18181f
C1672 a_54_166# vss 0.02194f
C1673 a_1011_502# CLK 0.05605f
C1674 a_245_287# a_352_116# 0.00333f
C1675 a_1007_701# a_1049_701# 0.11161f
C1676 a_73_10# CLK 0.01595f
C1677 a_937_701# vss 0.02386f
C1678 a_512_116# a_559_116# 0
C1679 a_322_292# a_237_269# 0.11095f
C1680 vss a_950_485# 0
C1681 a_784_701# a_761_701# 0.04268f
C1682 a_343_10# vss 0.04879f
C1683 a_878_482# a_1000_593# 0.08218f
C1684 a_699_258# a_934_269# 0.1959f
C1685 a_1007_701# vss 0.04879f
C1686 a_425_593# a_383_593# 0.11161f
C1687 vdd A3_in 0.14077f
C1688 a_184_368# a_184_432# 0
C1689 a_65_368# CLK 0
C1690 vss a_1083_221# 0.0477f
C1691 vdd a_1185_701# 0.13526f
C1692 vdd a_434_292# 0.37459f
C1693 a_336_593# vss 0.0646f
C1694 a_534_536# a_416_396# 0.10046f
C1695 a_965_287# CLK 0
C1696 a_233_701# vss 0.06199f
C1697 a_241_10# CLK 0
C1698 a_715_224# vss 0
C1699 a_55_701# A0_in 0.05769f
C1700 a_89_10# vss 0.06199f
C1701 a_853_287# a_934_269# 0.07102f
C1702 S2 a_399_116# 0
C1703 a_699_258# a_818_224# 0.00336f
C1704 S3 CLK 0.01041f
C1705 a_874_485# vss 0
C1706 a_1225_701# a_1216_701# 0
C1707 a_237_269# a_255_368# 0.05129f
C1708 vdd a_1089_593# 0.24684f
C1709 a_928_701# a_863_701# 0.0129f
C1710 a_897_701# a_881_701# 0.09463f
C1711 a_1187_224# a_1221_224# 0.10119f
C1712 a_420_368# a_326_269# 0
C1713 a_272_390# a_219_368# 0.05222f
C1714 vdd a_96_368# 0.13546f
C1715 vdd a_580_432# 0.18936f
C1716 a_1176_116# vss 0.07518f
C1717 a_180_396# CLK 0.01947f
C1718 a_326_269# a_416_396# 0.09843f
C1719 a_54_113# a_253_224# 0
C1720 vdd a_1137_116# 0.06453f
C1721 S2_reg a_440_10# 0.08218f
C1722 a_1007_10# CLK 0.13455f
C1723 a_1042_292# a_845_269# 0.11095f
C1724 a_569_593# vss 0.06446f
C1725 a_815_368# a_934_269# 0.04445f
C1726 vdd a_930_292# 0.37459f
C1727 a_706_292# a_706_224# 0.14545f
C1728 S6_reg a_1104_10# 0.08218f
C1729 a_97_10# a_120_10# 0.04268f
C1730 a_853_287# a_818_224# 0.002f
C1731 a_521_701# vss 0.06199f
C1732 a_853_287# a_1016_116# 0.00364f
C1733 CLK B5_in 0.00982f
C1734 a_107_224# vss 0
C1735 a_534_166# vss 0.02194f
C1736 a_815_368# a_1069_269# 0
C1737 vdd a_210_292# 0.37459f
C1738 a_824_593# vss 0.06202f
C1739 a_184_432# a_219_368# 0.05814f
C1740 a_965_287# C4_out 0.05086f
C1741 a_878_482# a_902_545# 0.00675f
C1742 a_73_368# vss 0.06446f
C1743 vdd a_238_545# 0
C1744 a_1171_502# a_1198_482# 0.21034f
C1745 vdd a_1187_224# 0.39474f
C1746 a_416_396# a_219_368# 0.17614f
C1747 a_507_502# vss 0.1128f
C1748 vdd a_1087_368# 0.22829f
C1749 a_815_368# a_859_296# 0.00647f
C1750 S5 vss 0.19193f
C1751 a_1171_502# a_1233_593# 0
C1752 a_815_368# a_818_224# 0.00336f
C1753 a_54_113# a_434_224# 0.02774f
C1754 a_1171_502# a_1012_396# 0.01791f
C1755 S3 C4_out 0
C1756 vss a_473_116# 0.02103f
C1757 a_28_150# C0_in 0
C1758 vdd a_55_10# 0.39474f
C1759 a_691_502# a_790_485# 0
C1760 vdd a_1025_10# 0.30112f
C1761 a_343_701# vss 0.04879f
C1762 vdd a_273_10# 0.18816f
C1763 a_1191_593# a_1256_593# 0.0129f
C1764 a_977_593# vss 0.02386f
C1765 a_1209_593# a_1225_593# 0.09463f
C1766 a_1191_593# a_1209_593# 0.21354f
C1767 a_965_287# a_930_224# 0.002f
C1768 a_241_10# a_264_10# 0.04268f
C1769 a_417_10# CLK 0
C1770 a_24_593# vss 0.05401f
C1771 a_776_396# a_868_390# 0.09007f
C1772 a_1081_701# CLK 0
C1773 a_434_224# clk_eval0 0.00336f
C1774 a_219_368# a_438_269# 0.0446f
C1775 a_239_593# a_257_593# 0.21354f
C1776 a_741_287# S5 0.21764f
C1777 a_357_287# a_434_224# 0
C1778 a_187_502# a_180_396# 0.01786f
C1779 a_1042_224# vss 0.13434f
C1780 a_27_502# a_129_701# 0.0017f
C1781 a_863_701# vss 0.04879f
C1782 vdd B2_in 0.14075f
C1783 a_347_502# a_417_701# 0.0017f
C1784 a_336_593# a_214_482# 0.08218f
C1785 a_54_536# clk_eval0 0
C1786 a_214_166# a_180_396# 0.02727f
C1787 a_434_292# a_416_396# 0
C1788 a_1169_10# a_1193_10# 0.10882f
C1789 a_534_536# a_512_485# 0.02535f
C1790 a_245_287# a_237_269# 0.02312f
C1791 vdd a_440_10# 0.2529f
C1792 a_508_390# vss 0.24886f
C1793 a_241_701# a_233_701# 0
C1794 a_192_593# vss 0.0646f
C1795 vdd S3_reg 0.13371f
C1796 a_968_593# a_945_593# 0.04268f
C1797 vdd a_1104_701# 0.2529f
C1798 a_55_701# vss 0.04879f
C1799 a_199_701# vss 0.04879f
C1800 a_903_172# a_741_287# 0.00635f
C1801 vss a_1016_368# 0
C1802 a_313_593# a_336_593# 0.33767f
C1803 S2 vss 0.21356f
C1804 CLK A5_in 0.0166f
C1805 a_965_287# S7 0.21763f
C1806 a_361_701# A2_in 0.1855f
C1807 a_343_701# a_385_701# 0.11161f
C1808 a_487_10# vss 0.04879f
C1809 vdd a_1041_701# 0.13526f
C1810 a_1225_701# a_1151_701# 0.16426f
C1811 a_434_224# a_475_221# 0.00336f
C1812 a_706_224# a_715_224# 0
C1813 a_257_593# vss 0.08368f
C1814 a_152_10# CLK 0
C1815 a_434_292# a_438_269# 0.10207f
C1816 a_706_292# CLK 0
C1817 a_477_224# vss 0
C1818 vdd a_251_296# 0
C1819 a_119_549# a_126_485# 0
C1820 a_1038_166# vss 0.02194f
C1821 S3_reg a_584_10# 0.08218f
C1822 vdd a_699_258# 0.91991f
C1823 a_192_485# a_180_396# 0.01875f
C1824 a_79_116# S0 0
C1825 vdd a_977_116# 0.06453f
C1826 a_1193_10# vss 0.06446f
C1827 a_1038_482# a_1103_549# 0.0093f
C1828 a_561_593# vss 0.06199f
C1829 a_776_396# vss 0.0625f
C1830 a_968_593# CLK 0
C1831 a_903_116# a_856_116# 0
C1832 a_691_502# a_816_701# 0.08218f
C1833 a_742_485# vss 0
C1834 a_624_593# vss 0.0646f
C1835 a_120_701# vss 0.06202f
C1836 a_363_221# a_326_269# 0.01091f
C1837 a_1157_224# CLK 0
C1838 a_691_502# CLK 0.18936f
C1839 a_1011_502# a_1065_593# 0.01027f
C1840 a_761_701# CLK 0
C1841 a_370_116# S2 0
C1842 vss B4_in 0.03994f
C1843 a_1176_116# a_1198_166# 0.01142f
C1844 a_1297_116# S7 0.13582f
C1845 a_580_432# a_438_269# 0.00581f
C1846 vdd a_273_701# 0.18816f
C1847 a_417_701# CLK 0
C1848 S7_reg a_1225_10# 0.0017f
C1849 a_737_10# vss 0.08368f
C1850 vdd a_199_10# 0.39474f
C1851 a_480_593# vss 0.0646f
C1852 a_1261_224# a_1284_224# 0.33767f
C1853 a_957_269# vss 0.05911f
C1854 vdd a_853_287# 0.78181f
C1855 a_377_701# vss 0.06199f
C1856 a_853_287# a_878_166# 0
C1857 a_210_116# vss 0
C1858 a_601_593# a_592_593# 0
C1859 a_957_269# a_1104_390# 0.16989f
C1860 a_939_224# vss 0
C1861 a_741_287# a_776_396# 0.15865f
C1862 a_28_150# a_65_368# 0.00251f
C1863 vdd a_878_482# 0.53453f
C1864 a_878_536# a_856_485# 0.02535f
C1865 a_1042_224# a_1085_224# 0
C1866 a_192_116# vss 0.07518f
C1867 vdd a_133_287# 0.46254f
C1868 a_815_368# a_940_368# 0
C1869 a_863_701# a_905_701# 0.11161f
C1870 a_1270_485# vss 0
C1871 a_833_593# vss 0.02386f
C1872 CLK a_971_221# 0.01491f
C1873 a_905_10# vss 0.06446f
C1874 a_1011_502# B6_in 0.09965f
C1875 vdd a_897_701# 0.13526f
C1876 a_706_292# C4_out 0.11619f
C1877 a_326_269# a_344_432# 0.00581f
C1878 a_937_701# CLK 0
C1879 a_527_593# a_601_593# 0.16426f
C1880 a_264_701# a_273_701# 0
C1881 a_50_116# vss 0
C1882 vdd a_815_368# 0.92627f
C1883 a_545_593# a_569_593# 0.10882f
C1884 a_1104_390# a_1270_485# 0
C1885 a_1041_10# a_1049_10# 0
C1886 a_1072_10# a_1025_10# 0.1807f
C1887 a_507_502# a_534_482# 0.21034f
C1888 a_79_116# a_32_116# 0
C1889 vdd a_440_701# 0.2529f
C1890 a_780_432# a_776_396# 0.03102f
C1891 a_1222_485# vss 0
C1892 a_903_593# vss 0.04879f
C1893 a_1144_593# a_1038_482# 0.08218f
C1894 a_343_10# CLK 0.13455f
C1895 a_487_701# a_561_701# 0.16426f
C1896 a_784_701# B4_in 0
C1897 a_505_701# a_529_701# 0.10882f
C1898 a_1222_485# a_1104_390# 0
C1899 a_239_593# a_304_593# 0.0129f
C1900 a_856_593# a_833_593# 0.33767f
C1901 a_28_150# a_180_396# 0.23497f
C1902 a_1007_701# CLK 0.13455f
C1903 vdd a_129_701# 0.18816f
C1904 vdd S0 0.32382f
C1905 a_54_113# S1 0
C1906 a_1038_536# a_1016_485# 0.02535f
C1907 a_545_593# a_507_502# 0.03137f
C1908 a_279_549# vss 0.07477f
C1909 a_98_224# a_107_224# 0
C1910 a_219_368# a_344_432# 0.07921f
C1911 a_1265_593# vss 0.02386f
C1912 CLK a_1083_221# 0.01491f
C1913 a_322_292# a_322_224# 0.14545f
C1914 a_743_116# vss 0
C1915 a_699_258# a_696_485# 0.00144f
C1916 a_851_502# a_943_549# 0.11139f
C1917 a_55_701# a_97_701# 0.11161f
C1918 a_336_593# CLK 0
C1919 a_233_701# CLK 0
C1920 a_377_701# a_385_701# 0
C1921 a_552_701# B3_in 0
C1922 a_408_701# a_361_701# 0.1807f
C1923 a_49_368# a_73_368# 0.10882f
C1924 a_199_701# a_241_701# 0.11161f
C1925 a_31_368# a_105_368# 0.16426f
C1926 a_1216_10# a_1169_10# 0.1807f
C1927 a_965_287# a_1012_396# 0.14703f
C1928 a_237_269# a_210_224# 0.00456f
C1929 A4_in vss 0.03032f
C1930 vdd a_733_269# 0.29053f
C1931 C4_out a_971_221# 0.07218f
C1932 a_89_10# CLK 0
C1933 vdd a_361_10# 0.30112f
C1934 a_113_593# vss 0.08368f
C1935 a_1016_116# a_934_269# 0.19208f
C1936 a_446_485# vss 0
C1937 a_937_593# a_903_593# 0.10119f
C1938 a_125_269# clk_eval0 0.00973f
C1939 vdd a_1025_701# 0.30112f
C1940 a_534_482# a_508_390# 0
C1941 a_521_10# S3 0.22518f
C1942 a_930_224# a_971_221# 0.00336f
C1943 a_304_593# vss 0.06202f
C1944 vdd a_425_593# 0.24684f
C1945 a_54_113# a_326_269# 0.12073f
C1946 vdd a_383_593# 0.39474f
C1947 a_120_701# a_97_701# 0.04268f
C1948 a_1016_432# a_1012_396# 0.03068f
C1949 a_1011_502# a_1103_549# 0.11139f
C1950 a_569_593# CLK 0
C1951 a_521_701# CLK 0
C1952 a_443_224# a_434_224# 0
C1953 a_425_593# a_448_593# 0.04268f
C1954 a_783_549# a_691_502# 0.11139f
C1955 a_1216_10# vss 0.06202f
C1956 a_696_116# vss 0.07518f
C1957 a_383_593# a_448_593# 0.0129f
C1958 vdd a_120_10# 0.13546f
C1959 a_401_593# a_417_593# 0.09463f
C1960 C4_out a_1083_221# 0.07218f
C1961 a_253_224# vss 0
C1962 vdd a_32_116# 0.24882f
C1963 a_824_593# CLK 0
C1964 a_417_593# vss 0.06199f
C1965 a_73_368# CLK 0
C1966 a_326_269# clk_eval0 0.12846f
C1967 a_1225_701# vss 0.02386f
C1968 a_534_482# a_624_593# 0.08218f
C1969 a_699_258# a_714_545# 0
C1970 a_507_502# CLK 0.14702f
C1971 a_357_287# a_326_269# 0.02013f
C1972 S5 CLK 0.01041f
C1973 vdd S7_reg 0.13371f
C1974 a_241_426# a_255_368# 0
C1975 a_54_113# a_219_368# 0.23838f
C1976 vdd a_601_593# 0.18816f
C1977 a_1081_593# vss 0.06199f
C1978 a_561_10# vss 0.02386f
C1979 a_343_701# CLK 0.13455f
C1980 a_352_116# S2 0.01918f
C1981 vdd a_97_10# 0.24684f
C1982 a_977_593# CLK 0
C1983 a_24_593# CLK 0.07128f
C1984 vdd a_399_172# 0
C1985 a_545_593# a_561_593# 0.09463f
C1986 a_527_593# a_592_593# 0.0129f
C1987 a_861_224# vss 0
C1988 a_434_224# vss 0.13434f
C1989 vdd a_718_482# 0.51547f
C1990 vdd a_512_116# 0.24882f
C1991 clk_eval0 a_219_368# 0.01491f
C1992 a_706_292# a_692_150# 0.19701f
C1993 vdd a_105_368# 0.18816f
C1994 a_759_593# vss 0.04879f
C1995 a_816_10# vss 0.0646f
C1996 a_737_701# a_761_701# 0.10882f
C1997 a_214_482# a_279_549# 0.0093f
C1998 vdd a_753_701# 0.13526f
C1999 a_856_116# S5 0.01918f
C2000 a_1011_502# a_1038_482# 0.26439f
C2001 a_863_701# CLK 0.13455f
C2002 vdd a_530_172# 0
C2003 a_1046_269# a_1176_432# 0.00581f
C2004 vdd A2_in 0.14077f
C2005 vdd a_361_701# 0.30112f
C2006 a_54_536# vss 0.0838f
C2007 a_793_593# B4_in 0.22518f
C2008 a_534_166# C4_out 0
C2009 a_691_502# a_692_150# 0.01749f
C2010 a_714_172# C4_out 0
C2011 S1_reg a_273_10# 0.0017f
C2012 vdd a_1000_593# 0.2529f
C2013 a_1089_593# a_1112_593# 0.04268f
C2014 a_192_593# CLK 0
C2015 a_741_287# a_861_224# 0
C2016 a_54_113# a_434_292# 0.11619f
C2017 a_508_390# CLK 0.01007f
C2018 a_55_701# CLK 0.13424f
C2019 C4_out a_473_116# 0
C2020 a_558_485# a_508_390# 0
C2021 a_169_593# a_192_593# 0.33767f
C2022 a_552_10# vss 0.06202f
C2023 vss B3_in 0.03994f
C2024 a_199_701# CLK 0.13455f
C2025 a_718_536# vss 0.0838f
C2026 S2 CLK 0.01041f
C2027 a_119_549# vss 0.07477f
C2028 a_487_10# CLK 0.13455f
C2029 a_1047_593# a_1081_593# 0.10119f
C2030 a_718_482# a_777_593# 0
C2031 vdd a_881_701# 0.30112f
C2032 a_824_593# a_801_593# 0.04268f
C2033 a_851_502# B5_in 0.09032f
C2034 a_434_292# clk_eval0 0.06169f
C2035 a_257_593# CLK 0.01562f
C2036 a_217_10# S1 0.1855f
C2037 a_357_287# a_434_292# 0
C2038 a_718_166# a_696_116# 0.01142f
C2039 a_878_536# vss 0.0838f
C2040 S5 a_881_10# 0.1855f
C2041 vdd a_934_269# 0.72002f
C2042 a_1042_224# C4_out 0.02774f
C2043 vdd a_1169_701# 0.30112f
C2044 a_370_485# vss 0
C2045 a_624_593# CLK 0
C2046 a_1176_116# S7 0.01918f
C2047 a_561_593# CLK 0
C2048 vss a_477_368# 0
C2049 a_776_396# CLK 0.00973f
C2050 vdd a_73_701# 0.30112f
C2051 a_28_150# a_54_166# 0.02728f
C2052 a_120_701# CLK 0
C2053 a_65_368# C0_in 0.22518f
C2054 vdd a_217_701# 0.30112f
C2055 a_313_593# a_304_593# 0
C2056 a_1012_396# a_1157_224# 0
C2057 CLK B4_in 0.01007f
C2058 vdd a_1069_269# 0.16537f
C2059 a_98_292# a_125_269# 0.04292f
C2060 a_160_593# vss 0.06202f
C2061 a_718_482# a_696_485# 0.00295f
C2062 a_210_292# a_54_113# 0.12871f
C2063 a_737_10# CLK 0.01595f
C2064 a_1137_116# C8_out 0
C2065 a_957_269# CLK 0.00973f
C2066 a_89_701# a_55_701# 0.10119f
C2067 vdd a_281_593# 0.24684f
C2068 vdd a_859_296# 0
C2069 a_241_426# a_180_396# 0.0105f
C2070 a_480_593# CLK 0
C2071 a_377_701# CLK 0
C2072 vdd a_818_224# 0.00794f
C2073 a_584_701# vss 0.0646f
C2074 a_1198_536# vss 0.0838f
C2075 vdd a_1016_116# 0.24882f
C2076 a_1041_10# vss 0.06199f
C2077 a_347_502# a_446_485# 0
C2078 a_903_593# a_945_593# 0.11161f
C2079 vdd a_1225_10# 0.18816f
C2080 a_434_292# a_475_221# 0.19701f
C2081 vdd a_902_545# 0
C2082 vdd a_592_593# 0.13546f
C2083 vss a_491_368# 0.13583f
C2084 a_210_292# clk_eval0 0.06234f
C2085 vdd a_761_10# 0.24684f
C2086 a_856_116# a_776_396# 0.19208f
C2087 a_1198_536# a_1104_390# 0
C2088 a_905_10# CLK 0
C2089 vss a_837_368# 0
C2090 vdd a_27_502# 0.56069f
C2091 a_833_593# CLK 0
C2092 a_512_116# a_416_396# 0.19208f
C2093 a_505_701# a_552_701# 0.1807f
C2094 a_217_701# a_264_701# 0.1807f
C2095 a_477_224# C4_out 0.00569f
C2096 a_957_269# a_1073_426# 0.01295f
C2097 a_1187_224# C8_out 0.05769f
C2098 a_776_396# C4_out 0.32061f
C2099 a_1263_549# vss 0.07477f
C2100 a_257_593# a_187_502# 0.02284f
C2101 vdd a_527_593# 0.39474f
C2102 a_1185_701# a_1151_701# 0.10119f
C2103 vdd a_408_701# 0.13546f
C2104 a_1263_549# a_1104_390# 0.03072f
C2105 a_580_432# a_475_221# 0.05814f
C2106 a_1187_224# a_1205_224# 0.21354f
C2107 a_903_593# CLK 0.13419f
C2108 a_180_396# a_210_485# 0
C2109 vdd B1_in 0.14001f
C2110 a_480_593# a_374_482# 0.08218f
C2111 a_349_269# a_446_485# 0
C2112 a_1046_269# vss 0.26424f
C2113 a_417_593# a_347_502# 0.0325f
C2114 a_331_224# vss 0
C2115 vdd a_374_166# 0.21134f
C2116 a_957_269# C4_out 0.00939f
C2117 vdd a_31_368# 0.39474f
C2118 vdd a_937_10# 0.18816f
C2119 a_1046_269# a_1104_390# 0.0307f
C2120 a_1176_485# a_1222_485# 0
C2121 a_719_701# a_753_701# 0.10119f
C2122 a_1007_10# a_1081_10# 0.16426f
C2123 a_1025_10# a_1049_10# 0.10882f
C2124 vdd S2_reg 0.13371f
C2125 a_719_10# a_737_10# 0.21354f
C2126 a_385_10# a_377_10# 0
C2127 a_361_10# a_408_10# 0.1807f
C2128 a_1012_396# a_1083_221# 0.00973f
C2129 a_1042_292# a_1083_221# 0.19701f
C2130 a_180_396# a_255_368# 0.00258f
C2131 a_457_593# a_480_593# 0.33767f
C2132 a_1225_593# vss 0.06199f
C2133 S1 vss 0.19193f
C2134 CLK A4_in 0.0166f
C2135 a_233_10# S1 0.22518f
C2136 a_957_269# a_930_224# 0.00456f
C2137 vdd a_921_593# 0.30112f
C2138 a_1191_593# vss 0.04879f
C2139 a_28_150# a_73_368# 0.00938f
C2140 a_851_368# a_845_269# 0.05129f
C2141 a_264_701# B1_in 0
C2142 a_113_593# CLK 0.01595f
C2143 a_125_269# vss 0.18566f
C2144 a_930_224# a_939_224# 0
C2145 a_184_368# vss 0
C2146 vdd a_374_536# 0.21367f
C2147 a_377_10# vss 0.06199f
C2148 a_534_536# vss 0.0838f
C2149 a_868_390# a_837_426# 0.00719f
C2150 vdd a_817_116# 0.06453f
C2151 a_1176_116# a_1012_396# 0.19208f
C2152 a_304_593# CLK 0
C2153 a_761_10# a_753_10# 0
C2154 vdd a_1221_224# 0.13526f
C2155 a_214_166# a_192_116# 0.01142f
C2156 a_793_593# a_759_593# 0.10119f
C2157 vdd a_793_701# 0.18816f
C2158 a_897_10# vdd 0.13526f
C2159 a_881_10# a_905_10# 0.10882f
C2160 a_863_10# a_937_10# 0.16426f
C2161 a_845_269# a_971_221# 0.00973f
C2162 S7 a_1193_10# 0
C2163 a_251_296# clk_eval0 0
C2164 S6 a_1007_10# 0.05769f
C2165 a_241_368# vss 0
C2166 a_784_10# a_737_10# 0.1807f
C2167 a_851_502# a_937_701# 0.0017f
C2168 a_32_485# a_54_536# 0.02535f
C2169 vdd a_137_593# 0.24684f
C2170 a_545_593# B3_in 0.18456f
C2171 a_417_593# CLK 0
C2172 a_326_269# vss 0.05017f
C2173 S4_reg a_816_10# 0.08218f
C2174 a_238_485# vss 0
C2175 a_1261_224# vss 0.02386f
C2176 a_257_593# a_273_593# 0.09463f
C2177 a_279_549# a_187_502# 0.11139f
C2178 a_851_502# a_950_485# 0
C2179 a_217_701# A1_in 0.1855f
C2180 a_133_287# a_54_113# 0.19603f
C2181 a_1104_10# vss 0.0646f
C2182 a_1081_593# CLK 0
C2183 a_561_10# CLK 0
C2184 a_853_287# C8_out 0
C2185 a_505_701# vss 0.08368f
C2186 vdd a_878_166# 0.21134f
C2187 a_27_502# a_54_482# 0.25786f
C2188 a_599_549# a_507_502# 0.11139f
C2189 a_1185_10# a_1193_10# 0
C2190 a_1038_536# vss 0.0838f
C2191 vss a_219_368# 0.28596f
C2192 vdd a_448_593# 0.13546f
C2193 a_897_10# a_863_10# 0.10119f
C2194 a_133_287# clk_eval0 0
C2195 a_1038_536# a_1104_390# 0
C2196 a_434_292# a_443_224# 0
C2197 vdd a_1248_701# 0.2529f
C2198 a_759_593# CLK 0.13352f
C2199 a_816_10# CLK 0
C2200 a_439_549# a_446_485# 0
C2201 a_487_10# a_529_10# 0.11161f
C2202 a_692_150# a_776_396# 0.08771f
C2203 a_696_116# C4_out 0.00365f
C2204 a_1046_269# a_1073_368# 0
C2205 vdd C8_reg 0.14617f
C2206 a_54_113# S0 0.21765f
C2207 vdd a_584_10# 0.2529f
C2208 a_1042_292# a_1042_224# 0.14545f
C2209 a_1011_502# a_1081_701# 0.0017f
C2210 a_477_426# a_349_269# 0.00339f
C2211 vdd a_264_701# 0.13546f
C2212 vdd a_1083_296# 0
C2213 a_552_10# CLK 0
C2214 a_1225_593# B7_in 0.22518f
C2215 A3_in vss 0.03032f
C2216 CLK B3_in 0.00973f
C2217 vdd a_777_593# 0.30112f
C2218 a_878_482# a_856_485# 0.00295f
C2219 a_1191_593# B7_in 0.05735f
C2220 vdd a_863_10# 0.39474f
C2221 a_737_10# S4 0.1855f
C2222 a_1185_701# vss 0.06199f
C2223 a_561_701# a_507_502# 0.0017f
C2224 a_599_549# a_508_390# 0.03072f
C2225 a_434_292# vss 0.09001f
C2226 a_861_224# C4_out 0
C2227 vdd a_50_172# 0
C2228 a_434_224# C4_out 0.002f
C2229 a_477_426# CLK 0
C2230 a_1034_116# vss 0
C2231 a_521_10# a_487_10# 0.10119f
C2232 a_1089_593# vss 0.06446f
C2233 vdd a_272_390# 0.18823f
C2234 vdd a_753_10# 0.13526f
C2235 a_96_368# vss 0.06202f
C2236 a_95_593# a_113_593# 0.21354f
C2237 a_580_432# vss 0.06451f
C2238 vdd a_696_485# 0.23388f
C2239 a_54_113# a_32_116# 0.00333f
C2240 vdd a_214_536# 0.21367f
C2241 vdd a_743_172# 0
C2242 a_1137_116# vss 0.02103f
C2243 a_714_116# a_696_116# 0
C2244 a_534_536# a_534_482# 0.36209f
C2245 a_160_593# CLK 0
C2246 a_719_701# a_793_701# 0.16426f
C2247 a_930_292# vss 0.09001f
C2248 a_759_593# a_801_593# 0.11161f
C2249 a_169_593# a_160_593# 0
C2250 a_1216_10# S7 0
C2251 a_137_593# a_54_482# 0
C2252 a_584_701# CLK 0
C2253 a_699_258# a_818_292# 0.06169f
C2254 a_957_269# a_1012_396# 0.22997f
C2255 a_737_701# A4_in 0.1855f
C2256 a_313_116# S1 0.13582f
C2257 a_1041_10# CLK 0
C2258 a_1034_172# a_853_287# 0
C2259 vdd S6_reg 0.13371f
C2260 vdd a_184_432# 0.18936f
C2261 a_1042_224# a_845_269# 0.00123f
C2262 a_237_269# a_434_224# 0.00123f
C2263 CLK a_491_368# 0
C2264 a_210_292# vss 0.30303f
C2265 vdd a_416_396# 0.64393f
C2266 vdd a_44_593# 0.28878f
C2267 a_1016_485# a_934_269# 0.01852f
C2268 a_943_549# a_950_485# 0
C2269 a_743_116# S4 0
C2270 a_1187_224# vss 0.04879f
C2271 a_1087_368# vss 0.13583f
C2272 a_98_224# a_125_269# 0.00456f
C2273 a_54_113# a_141_224# 0
C2274 a_199_10# a_217_10# 0.21354f
C2275 vdd a_54_482# 0.51547f
C2276 a_1176_485# a_1198_536# 0.02535f
C2277 a_1025_10# vss 0.08368f
C2278 a_853_287# a_818_292# 0.04416f
C2279 a_55_10# vss 0.04879f
C2280 a_54_113# a_105_368# 0.0017f
C2281 a_125_269# a_49_368# 0.01007f
C2282 a_1151_10# a_1225_10# 0.16426f
C2283 a_1087_368# a_1104_390# 0.15323f
C2284 a_273_10# vss 0.02386f
C2285 a_937_10# a_960_10# 0.33767f
C2286 vdd a_719_701# 0.39474f
C2287 a_27_502# B0_in 0.01625f
C2288 a_1089_593# a_1047_593# 0.11161f
C2289 a_1072_10# vdd 0.13546f
C2290 a_1007_701# A6_in 0.05769f
C2291 vdd A1_in 0.14077f
C2292 a_815_368# a_1176_432# 0.07955f
C2293 a_1046_269# CLK 0.00989f
C2294 a_461_269# a_434_224# 0.00456f
C2295 vdd a_438_269# 0.38225f
C2296 a_347_502# a_326_269# 0.01784f
C2297 vdd a_714_545# 0
C2298 a_1265_593# a_1198_482# 0.0017f
C2299 a_856_485# a_902_485# 0
C2300 a_245_287# a_210_224# 0.002f
C2301 a_357_287# a_512_116# 0.00333f
C2302 a_815_368# a_818_292# 0.19701f
C2303 a_696_116# a_692_150# 0.19208f
C2304 a_401_593# B2_in 0.18516f
C2305 a_133_287# a_98_292# 0.04416f
C2306 a_55_10# a_129_10# 0.16426f
C2307 a_776_396# a_845_269# 0.10639f
C2308 a_352_116# a_326_269# 0.1924f
C2309 a_965_287# a_1223_172# 0.00635f
C2310 a_851_502# a_776_396# 0.01784f
C2311 vss B2_in 0.03119f
C2312 vdd a_50_545# 0
C2313 S3 a_530_116# 0
C2314 a_696_116# S4 0.01918f
C2315 a_718_536# a_783_549# 0.09794f
C2316 vdd a_505_10# 0.30112f
C2317 a_1169_701# a_1216_701# 0.1807f
C2318 S1 CLK 0.01041f
C2319 S7_reg 0 0.39939f
C2320 S6_reg 0 0.39939f
C2321 S5_reg 0 0.39939f
C2322 S4_reg 0 0.39939f
C2323 S3_reg 0 0.39939f
C2324 S2_reg 0 0.39939f
C2325 S1_reg 0 0.39939f
C2326 S0_reg 0 0.39939f
C2327 S7 0 2.45398f
C2328 S6 0 2.28429f
C2329 S5 0 2.13512f
C2330 S4 0 2.13879f
C2331 S3 0 2.45048f
C2332 S2 0 2.28429f
C2333 S1 0 2.13512f
C2334 S0 0 2.13879f
C2335 C8_reg 0 0.41174f
C2336 C8_out 0 3.03259f
C2337 C4_out 0 7.31113f
C2338 C0_in 0 0.54045f
C2339 clk_eval0 0 5.35811f
C2340 B7_in 0 0.5247f
C2341 B6_in 0 0.52149f
C2342 B5_in 0 0.52435f
C2343 B4_in 0 0.54194f
C2344 B3_in 0 0.52435f
C2345 B2_in 0 0.52149f
C2346 B1_in 0 0.52435f
C2347 B0_in 0 0.54194f
C2348 vss 0 48.1307f
C2349 A7_in 0 0.53186f
C2350 A6_in 0 0.54045f
C2351 A5_in 0 0.54045f
C2352 A4_in 0 0.54045f
C2353 A3_in 0 0.54045f
C2354 A2_in 0 0.54045f
C2355 A1_in 0 0.54045f
C2356 A0_in 0 0.54045f
C2357 CLK 0 54.403f
C2358 vdd 0 0.5176p
C2359 a_1216_10# 0 0.11504f ; **FLOATING
C2360 a_1185_10# 0 0.0944f ; **FLOATING
C2361 a_1072_10# 0 0.11504f ; **FLOATING
C2362 a_1041_10# 0 0.0944f ; **FLOATING
C2363 a_928_10# 0 0.11504f ; **FLOATING
C2364 a_897_10# 0 0.0944f ; **FLOATING
C2365 a_784_10# 0 0.11504f ; **FLOATING
C2366 a_753_10# 0 0.0944f ; **FLOATING
C2367 a_552_10# 0 0.11504f ; **FLOATING
C2368 a_521_10# 0 0.0944f ; **FLOATING
C2369 a_408_10# 0 0.11504f ; **FLOATING
C2370 a_377_10# 0 0.0944f ; **FLOATING
C2371 a_264_10# 0 0.11504f ; **FLOATING
C2372 a_233_10# 0 0.0944f ; **FLOATING
C2373 a_120_10# 0 0.11504f ; **FLOATING
C2374 a_89_10# 0 0.0944f ; **FLOATING
C2375 a_1248_10# 0 0.64258f ; **FLOATING
C2376 a_1225_10# 0 0.41364f ; **FLOATING
C2377 a_1193_10# 0 0.39082f ; **FLOATING
C2378 a_1169_10# 0 0.85808f ; **FLOATING
C2379 a_1151_10# 0 1.5037f ; **FLOATING
C2380 a_1104_10# 0 0.64258f ; **FLOATING
C2381 a_1081_10# 0 0.41364f ; **FLOATING
C2382 a_1049_10# 0 0.39082f ; **FLOATING
C2383 a_1025_10# 0 0.85808f ; **FLOATING
C2384 a_1007_10# 0 1.5037f ; **FLOATING
C2385 a_960_10# 0 0.64258f ; **FLOATING
C2386 a_937_10# 0 0.41364f ; **FLOATING
C2387 a_905_10# 0 0.39082f ; **FLOATING
C2388 a_881_10# 0 0.85808f ; **FLOATING
C2389 a_863_10# 0 1.5037f ; **FLOATING
C2390 a_816_10# 0 0.64258f ; **FLOATING
C2391 a_793_10# 0 0.41364f ; **FLOATING
C2392 a_761_10# 0 0.39082f ; **FLOATING
C2393 a_737_10# 0 0.85808f ; **FLOATING
C2394 a_719_10# 0 1.5037f ; **FLOATING
C2395 a_584_10# 0 0.64258f ; **FLOATING
C2396 a_561_10# 0 0.41364f ; **FLOATING
C2397 a_529_10# 0 0.39082f ; **FLOATING
C2398 a_505_10# 0 0.85808f ; **FLOATING
C2399 a_487_10# 0 1.5037f ; **FLOATING
C2400 a_440_10# 0 0.64258f ; **FLOATING
C2401 a_417_10# 0 0.41364f ; **FLOATING
C2402 a_385_10# 0 0.39082f ; **FLOATING
C2403 a_361_10# 0 0.85808f ; **FLOATING
C2404 a_343_10# 0 1.5037f ; **FLOATING
C2405 a_296_10# 0 0.64258f ; **FLOATING
C2406 a_273_10# 0 0.41364f ; **FLOATING
C2407 a_241_10# 0 0.39082f ; **FLOATING
C2408 a_217_10# 0 0.85808f ; **FLOATING
C2409 a_199_10# 0 1.5037f ; **FLOATING
C2410 a_152_10# 0 0.64258f ; **FLOATING
C2411 a_129_10# 0 0.41364f ; **FLOATING
C2412 a_97_10# 0 0.39082f ; **FLOATING
C2413 a_73_10# 0 0.85808f ; **FLOATING
C2414 a_55_10# 0 1.5037f ; **FLOATING
C2415 a_1297_116# 0 0.14903f ; **FLOATING
C2416 a_1137_116# 0 0.14903f ; **FLOATING
C2417 a_977_116# 0 0.14903f ; **FLOATING
C2418 a_817_116# 0 0.14903f ; **FLOATING
C2419 a_633_116# 0 0.14903f ; **FLOATING
C2420 a_473_116# 0 0.14903f ; **FLOATING
C2421 a_313_116# 0 0.14903f ; **FLOATING
C2422 a_153_116# 0 0.14903f ; **FLOATING
C2423 a_1176_116# 0 1.11145f ; **FLOATING
C2424 a_1198_166# 0 0.74135f ; **FLOATING
C2425 a_1016_116# 0 1.11145f ; **FLOATING
C2426 a_1038_166# 0 0.74135f ; **FLOATING
C2427 a_856_116# 0 1.11145f ; **FLOATING
C2428 a_878_166# 0 0.74135f ; **FLOATING
C2429 a_696_116# 0 1.11145f ; **FLOATING
C2430 a_718_166# 0 0.74135f ; **FLOATING
C2431 a_512_116# 0 1.11145f ; **FLOATING
C2432 a_534_166# 0 0.74135f ; **FLOATING
C2433 a_352_116# 0 1.11145f ; **FLOATING
C2434 a_374_166# 0 0.74135f ; **FLOATING
C2435 a_192_116# 0 1.11145f ; **FLOATING
C2436 a_214_166# 0 0.74135f ; **FLOATING
C2437 a_32_116# 0 1.11145f ; **FLOATING
C2438 a_54_166# 0 0.74135f ; **FLOATING
C2439 a_1042_224# 0 0.42788f ; **FLOATING
C2440 a_1252_224# 0 0.11504f ; **FLOATING
C2441 a_1221_224# 0 0.0944f ; **FLOATING
C2442 a_1157_224# 0 0.14903f ; **FLOATING
C2443 a_930_224# 0 0.42788f ; **FLOATING
C2444 a_818_224# 0 0.42788f ; **FLOATING
C2445 a_706_224# 0 0.42788f ; **FLOATING
C2446 a_434_224# 0 0.42788f ; **FLOATING
C2447 a_322_224# 0 0.42788f ; **FLOATING
C2448 a_210_224# 0 0.42788f ; **FLOATING
C2449 a_98_224# 0 0.42788f ; **FLOATING
C2450 a_1284_224# 0 0.64258f ; **FLOATING
C2451 a_1261_224# 0 0.41364f ; **FLOATING
C2452 a_1229_224# 0 0.39082f ; **FLOATING
C2453 a_1205_224# 0 0.85808f ; **FLOATING
C2454 a_1187_224# 0 1.5037f ; **FLOATING
C2455 a_1042_292# 0 0.57353f ; **FLOATING
C2456 a_930_292# 0 0.57353f ; **FLOATING
C2457 a_965_287# 0 3.35711f ; **FLOATING
C2458 a_818_292# 0 0.57353f ; **FLOATING
C2459 a_853_287# 0 3.4082f ; **FLOATING
C2460 a_706_292# 0 0.57353f ; **FLOATING
C2461 a_741_287# 0 3.06516f ; **FLOATING
C2462 a_434_292# 0 0.57353f ; **FLOATING
C2463 a_322_292# 0 0.57353f ; **FLOATING
C2464 a_357_287# 0 3.55889f ; **FLOATING
C2465 a_210_292# 0 0.57353f ; **FLOATING
C2466 a_245_287# 0 2.91604f ; **FLOATING
C2467 a_98_292# 0 0.57353f ; **FLOATING
C2468 a_133_287# 0 2.30672f ; **FLOATING
C2469 a_1083_221# 0 1.83338f ; **FLOATING
C2470 a_1069_269# 0 0.99869f ; **FLOATING
C2471 a_1073_426# 0 0.11443f ; **FLOATING
C2472 a_971_221# 0 0.7393f ; **FLOATING
C2473 a_845_269# 0 2.08951f ; **FLOATING
C2474 a_837_426# 0 0.11443f ; **FLOATING
C2475 a_475_221# 0 1.50281f ; **FLOATING
C2476 a_461_269# 0 1.13035f ; **FLOATING
C2477 a_477_426# 0 0.11443f ; **FLOATING
C2478 a_363_221# 0 0.74127f ; **FLOATING
C2479 a_237_269# 0 2.56075f ; **FLOATING
C2480 a_241_426# 0 0.11443f ; **FLOATING
C2481 a_54_113# 0 5.59403f ; **FLOATING
C2482 a_96_368# 0 0.11504f ; **FLOATING
C2483 a_65_368# 0 0.0944f ; **FLOATING
C2484 a_1176_432# 0 0.45906f ; **FLOATING
C2485 a_1046_269# 0 2.28919f ; **FLOATING
C2486 a_1087_368# 0 0.48353f ; **FLOATING
C2487 a_1016_432# 0 0.45906f ; **FLOATING
C2488 a_940_432# 0 0.45906f ; **FLOATING
C2489 a_815_368# 0 4.20456f ; **FLOATING
C2490 a_851_368# 0 0.48353f ; **FLOATING
C2491 a_780_432# 0 0.45906f ; **FLOATING
C2492 a_580_432# 0 0.45906f ; **FLOATING
C2493 a_438_269# 0 2.33209f ; **FLOATING
C2494 a_491_368# 0 0.48353f ; **FLOATING
C2495 a_420_432# 0 0.45906f ; **FLOATING
C2496 a_344_432# 0 0.45906f ; **FLOATING
C2497 a_219_368# 0 3.4889f ; **FLOATING
C2498 a_255_368# 0 0.48353f ; **FLOATING
C2499 a_184_432# 0 0.45906f ; **FLOATING
C2500 a_128_368# 0 0.64258f ; **FLOATING
C2501 a_105_368# 0 0.41364f ; **FLOATING
C2502 a_73_368# 0 0.39082f ; **FLOATING
C2503 a_49_368# 0 0.85808f ; **FLOATING
C2504 a_31_368# 0 1.5037f ; **FLOATING
C2505 a_1104_390# 0 2.70345f ; **FLOATING
C2506 a_1012_396# 0 3.7622f ; **FLOATING
C2507 a_957_269# 0 2.41641f ; **FLOATING
C2508 a_934_269# 0 3.9928f ; **FLOATING
C2509 a_868_390# 0 1.51763f ; **FLOATING
C2510 a_776_396# 0 4.17382f ; **FLOATING
C2511 a_733_269# 0 2.47753f ; **FLOATING
C2512 a_692_150# 0 3.25349f ; **FLOATING
C2513 a_508_390# 0 1.92539f ; **FLOATING
C2514 a_416_396# 0 3.12632f ; **FLOATING
C2515 a_349_269# 0 1.95675f ; **FLOATING
C2516 a_326_269# 0 3.49246f ; **FLOATING
C2517 a_272_390# 0 1.2498f ; **FLOATING
C2518 a_180_396# 0 3.5188f ; **FLOATING
C2519 a_125_269# 0 2.14877f ; **FLOATING
C2520 a_28_150# 0 3.70527f ; **FLOATING
C2521 a_1263_549# 0 0.42507f ; **FLOATING
C2522 a_1176_485# 0 0.82428f ; **FLOATING
C2523 a_1198_536# 0 0.64895f ; **FLOATING
C2524 a_1103_549# 0 0.42507f ; **FLOATING
C2525 a_1016_485# 0 0.82428f ; **FLOATING
C2526 a_1038_536# 0 0.64895f ; **FLOATING
C2527 a_943_549# 0 0.42507f ; **FLOATING
C2528 a_856_485# 0 0.82428f ; **FLOATING
C2529 a_878_536# 0 0.64895f ; **FLOATING
C2530 a_783_549# 0 0.42507f ; **FLOATING
C2531 a_696_485# 0 0.82428f ; **FLOATING
C2532 a_718_536# 0 0.64895f ; **FLOATING
C2533 a_599_549# 0 0.42507f ; **FLOATING
C2534 a_512_485# 0 0.82428f ; **FLOATING
C2535 a_534_536# 0 0.64895f ; **FLOATING
C2536 a_439_549# 0 0.42507f ; **FLOATING
C2537 a_352_485# 0 0.82428f ; **FLOATING
C2538 a_374_536# 0 0.64895f ; **FLOATING
C2539 a_279_549# 0 0.42507f ; **FLOATING
C2540 a_192_485# 0 0.82428f ; **FLOATING
C2541 a_214_536# 0 0.64895f ; **FLOATING
C2542 a_119_549# 0 0.42507f ; **FLOATING
C2543 a_32_485# 0 0.82428f ; **FLOATING
C2544 a_54_536# 0 0.64895f ; **FLOATING
C2545 a_1198_482# 0 2.10137f ; **FLOATING
C2546 a_1256_593# 0 0.11504f ; **FLOATING
C2547 a_1225_593# 0 0.0944f ; **FLOATING
C2548 a_1038_482# 0 2.23595f ; **FLOATING
C2549 a_1112_593# 0 0.11504f ; **FLOATING
C2550 a_1081_593# 0 0.0944f ; **FLOATING
C2551 a_878_482# 0 2.42871f ; **FLOATING
C2552 a_968_593# 0 0.11504f ; **FLOATING
C2553 a_937_593# 0 0.0944f ; **FLOATING
C2554 a_718_482# 0 2.51847f ; **FLOATING
C2555 a_824_593# 0 0.11504f ; **FLOATING
C2556 a_793_593# 0 0.0944f ; **FLOATING
C2557 a_699_258# 0 3.75556f ; **FLOATING
C2558 a_534_482# 0 2.10137f ; **FLOATING
C2559 a_592_593# 0 0.11504f ; **FLOATING
C2560 a_561_593# 0 0.0944f ; **FLOATING
C2561 a_374_482# 0 2.23595f ; **FLOATING
C2562 a_448_593# 0 0.11504f ; **FLOATING
C2563 a_417_593# 0 0.0944f ; **FLOATING
C2564 a_214_482# 0 2.42871f ; **FLOATING
C2565 a_304_593# 0 0.11504f ; **FLOATING
C2566 a_273_593# 0 0.0944f ; **FLOATING
C2567 a_54_482# 0 2.51847f ; **FLOATING
C2568 a_160_593# 0 0.11504f ; **FLOATING
C2569 a_129_593# 0 0.0944f ; **FLOATING
C2570 a_1288_593# 0 0.64258f ; **FLOATING
C2571 a_1265_593# 0 0.41364f ; **FLOATING
C2572 a_1233_593# 0 0.39082f ; **FLOATING
C2573 a_1209_593# 0 0.85808f ; **FLOATING
C2574 a_1191_593# 0 1.5037f ; **FLOATING
C2575 a_1144_593# 0 0.64258f ; **FLOATING
C2576 a_1121_593# 0 0.41364f ; **FLOATING
C2577 a_1089_593# 0 0.39082f ; **FLOATING
C2578 a_1065_593# 0 0.85808f ; **FLOATING
C2579 a_1047_593# 0 1.5037f ; **FLOATING
C2580 a_1000_593# 0 0.64258f ; **FLOATING
C2581 a_977_593# 0 0.41364f ; **FLOATING
C2582 a_945_593# 0 0.39082f ; **FLOATING
C2583 a_921_593# 0 0.85808f ; **FLOATING
C2584 a_903_593# 0 1.5037f ; **FLOATING
C2585 a_856_593# 0 0.64258f ; **FLOATING
C2586 a_833_593# 0 0.41364f ; **FLOATING
C2587 a_801_593# 0 0.39082f ; **FLOATING
C2588 a_777_593# 0 0.85808f ; **FLOATING
C2589 a_759_593# 0 1.5037f ; **FLOATING
C2590 a_708_593# 0 0.38947f ; **FLOATING
C2591 a_688_593# 0 0.48346f ; **FLOATING
C2592 a_624_593# 0 0.64258f ; **FLOATING
C2593 a_601_593# 0 0.41364f ; **FLOATING
C2594 a_569_593# 0 0.39082f ; **FLOATING
C2595 a_545_593# 0 0.85808f ; **FLOATING
C2596 a_527_593# 0 1.5037f ; **FLOATING
C2597 a_480_593# 0 0.64258f ; **FLOATING
C2598 a_457_593# 0 0.41364f ; **FLOATING
C2599 a_425_593# 0 0.39082f ; **FLOATING
C2600 a_401_593# 0 0.85808f ; **FLOATING
C2601 a_383_593# 0 1.5037f ; **FLOATING
C2602 a_336_593# 0 0.64258f ; **FLOATING
C2603 a_313_593# 0 0.41364f ; **FLOATING
C2604 a_281_593# 0 0.39082f ; **FLOATING
C2605 a_257_593# 0 0.85808f ; **FLOATING
C2606 a_239_593# 0 1.5037f ; **FLOATING
C2607 a_192_593# 0 0.64258f ; **FLOATING
C2608 a_169_593# 0 0.41364f ; **FLOATING
C2609 a_137_593# 0 0.39082f ; **FLOATING
C2610 a_113_593# 0 0.85808f ; **FLOATING
C2611 a_95_593# 0 1.5037f ; **FLOATING
C2612 a_44_593# 0 0.38947f ; **FLOATING
C2613 a_24_593# 0 0.48346f ; **FLOATING
C2614 a_1171_502# 0 2.77714f ; **FLOATING
C2615 a_1216_701# 0 0.11504f ; **FLOATING
C2616 a_1185_701# 0 0.0944f ; **FLOATING
C2617 a_1011_502# 0 2.76834f ; **FLOATING
C2618 a_1072_701# 0 0.11504f ; **FLOATING
C2619 a_1041_701# 0 0.0944f ; **FLOATING
C2620 a_851_502# 0 2.82518f ; **FLOATING
C2621 a_928_701# 0 0.11504f ; **FLOATING
C2622 a_897_701# 0 0.0944f ; **FLOATING
C2623 a_691_502# 0 2.86798f ; **FLOATING
C2624 a_784_701# 0 0.11504f ; **FLOATING
C2625 a_753_701# 0 0.0944f ; **FLOATING
C2626 a_507_502# 0 2.59473f ; **FLOATING
C2627 a_552_701# 0 0.11504f ; **FLOATING
C2628 a_521_701# 0 0.0944f ; **FLOATING
C2629 a_347_502# 0 2.76834f ; **FLOATING
C2630 a_408_701# 0 0.11504f ; **FLOATING
C2631 a_377_701# 0 0.0944f ; **FLOATING
C2632 a_187_502# 0 2.82518f ; **FLOATING
C2633 a_264_701# 0 0.11504f ; **FLOATING
C2634 a_233_701# 0 0.0944f ; **FLOATING
C2635 a_27_502# 0 2.86798f ; **FLOATING
C2636 a_120_701# 0 0.11504f ; **FLOATING
C2637 a_89_701# 0 0.0944f ; **FLOATING
C2638 a_1248_701# 0 0.64258f ; **FLOATING
C2639 a_1225_701# 0 0.41364f ; **FLOATING
C2640 a_1193_701# 0 0.39082f ; **FLOATING
C2641 a_1169_701# 0 0.85808f ; **FLOATING
C2642 a_1151_701# 0 1.5037f ; **FLOATING
C2643 a_1104_701# 0 0.64258f ; **FLOATING
C2644 a_1081_701# 0 0.41364f ; **FLOATING
C2645 a_1049_701# 0 0.39082f ; **FLOATING
C2646 a_1025_701# 0 0.85808f ; **FLOATING
C2647 a_1007_701# 0 1.5037f ; **FLOATING
C2648 a_960_701# 0 0.64258f ; **FLOATING
C2649 a_937_701# 0 0.41364f ; **FLOATING
C2650 a_905_701# 0 0.39082f ; **FLOATING
C2651 a_881_701# 0 0.85808f ; **FLOATING
C2652 a_863_701# 0 1.5037f ; **FLOATING
C2653 a_816_701# 0 0.64258f ; **FLOATING
C2654 a_793_701# 0 0.41364f ; **FLOATING
C2655 a_761_701# 0 0.39082f ; **FLOATING
C2656 a_737_701# 0 0.85808f ; **FLOATING
C2657 a_719_701# 0 1.5037f ; **FLOATING
C2658 a_584_701# 0 0.64258f ; **FLOATING
C2659 a_561_701# 0 0.41364f ; **FLOATING
C2660 a_529_701# 0 0.39082f ; **FLOATING
C2661 a_505_701# 0 0.85808f ; **FLOATING
C2662 a_487_701# 0 1.5037f ; **FLOATING
C2663 a_440_701# 0 0.64258f ; **FLOATING
C2664 a_417_701# 0 0.41364f ; **FLOATING
C2665 a_385_701# 0 0.39082f ; **FLOATING
C2666 a_361_701# 0 0.85808f ; **FLOATING
C2667 a_343_701# 0 1.5037f ; **FLOATING
C2668 a_296_701# 0 0.64258f ; **FLOATING
C2669 a_273_701# 0 0.41364f ; **FLOATING
C2670 a_241_701# 0 0.39082f ; **FLOATING
C2671 a_217_701# 0 0.85808f ; **FLOATING
C2672 a_199_701# 0 1.5037f ; **FLOATING
C2673 a_152_701# 0 0.64258f ; **FLOATING
C2674 a_129_701# 0 0.41364f ; **FLOATING
C2675 a_97_701# 0 0.39082f ; **FLOATING
C2676 a_73_701# 0 0.85808f ; **FLOATING
C2677 a_55_701# 0 1.5037f ; **FLOATING
.ends CLA_8BIT_BASE

.subckt CLA_8BIT_SIMD A0_in A1_in A2_in A3_in A4_in A5_in A6_in A7_in B0_in B1_in B2_in B3_in B4_in B5_in B6_in B7_in C0_in SIMD_MODE CLK clk_eval0 S0 S1 S2 S3 S4 S5 S6 S7 C4_out Cin1_node C8_out S0_reg S1_reg S2_reg S3_reg S4_reg S5_reg S6_reg S7_reg C8_reg vdd vss
M1000 a_129_593# B0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1001 a_361_701# a_343_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1002 a_417_593# B2_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1003 a_937_701# a_863_701# a_928_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1004 a_210_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1005 vdd a_1012_396# a_1073_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1006 a_1063_116# a_1038_166# S6 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1007 a_1205_224# a_1187_224# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1008 a_129_701# a_55_701# a_120_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1009 a_1121_593# a_1047_593# a_1112_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1010 a_54_113# a_128_368# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1011 a_374_166# a_245_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1012 a_417_701# a_343_701# a_408_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1013 a_408_10# a_385_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1014 vss a_1081_10# a_1104_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1015 vss CLK a_1151_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1016 a_824_593# a_801_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1017 S5_reg a_960_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1018 S7 a_1198_166# a_1194_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1019 a_1137_116# S6 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1020 a_304_593# a_281_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1021 a_1198_166# a_965_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1022 S6 a_853_287# a_1034_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1023 a_699_258# a_708_593# vss 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1024 a_793_10# a_737_10# a_784_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1025 a_874_485# a_851_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1026 a_761_10# a_719_10# a_753_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1027 vss a_1261_224# a_1284_224# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1028 a_868_390# a_943_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1029 vdd a_352_485# a_398_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1030 a_105_368# a_49_368# a_96_368# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1031 a_50_116# a_28_150# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1032 vdd CLK a_1047_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1033 a_241_368# a_125_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1034 a_245_287# a_210_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1035 S7_reg a_1248_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1036 vdd a_856_116# a_903_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1037 a_691_502# a_816_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1038 vss CLK a_383_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1039 a_776_396# a_878_536# a_874_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1040 a_491_368# a_508_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1041 a_1042_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1042 a_187_502# a_296_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1043 a_1171_502# a_1248_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1044 a_361_10# a_343_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1045 a_1049_10# a_1007_10# a_1041_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1046 a_737_701# a_719_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1047 a_1265_593# a_1209_593# a_1256_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1048 a_272_390# a_279_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1049 a_1046_269# a_1016_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1050 a_1081_10# a_1007_10# a_1072_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1051 a_217_701# a_199_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1052 vdd a_54_482# a_119_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1053 vdd CLK a_31_368# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1054 a_133_287# a_98_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1055 a_505_701# a_487_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1056 S0 a_54_113# a_50_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1057 a_592_593# a_569_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1058 a_461_269# a_491_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1059 vdd a_793_10# a_816_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1060 vdd CLK a_863_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1061 a_1198_536# a_1198_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1062 a_801_593# a_777_593# a_793_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1063 vss a_561_10# a_584_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1064 vdd CLK a_343_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1065 a_1110_485# a_1038_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1066 a_529_10# a_487_10# a_521_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1067 a_365_224# a_363_221# a_322_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1068 a_1169_701# a_1151_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1069 a_1225_593# B7_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1070 vdd a_534_482# a_599_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1071 a_475_296# C4_out vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1072 a_281_593# a_257_593# a_273_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1073 a_569_593# a_545_593# a_561_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1074 a_561_10# a_487_10# a_552_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1075 a_98_224# a_125_269# a_98_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1076 vss a_352_485# a_398_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1077 vss a_561_701# a_584_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1078 a_1225_701# a_1151_701# a_1216_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1079 a_928_10# a_905_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1080 a_79_116# a_54_166# S0 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1081 a_370_172# a_326_269# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1082 a_439_549# a_347_502# a_446_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1083 a_352_116# a_326_269# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1084 a_214_536# a_214_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1085 a_558_545# a_534_482# a_416_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1086 a_377_10# S2 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1087 a_210_116# a_180_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1088 a_930_292# Cin1_node a_973_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1089 a_1112_593# a_1089_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1090 a_776_396# a_878_482# a_874_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1091 a_129_10# a_73_10# a_120_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1092 a_512_485# a_507_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1093 a_714_172# a_692_150# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1094 a_749_224# a_692_150# a_706_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1095 a_98_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1096 a_902_545# a_878_482# a_776_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1097 a_859_296# a_853_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1098 a_1216_10# a_1193_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1099 a_210_292# vss a_219_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1100 vdd a_833_593# a_856_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1101 a_1194_116# a_1012_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1102 a_1176_432# a_1046_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1103 a_1104_390# a_1263_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1104 a_255_368# a_272_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1105 S2 a_374_166# a_370_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1106 a_313_116# S1 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1107 vdd a_313_593# a_336_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1108 vss CLK a_1191_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1109 a_1103_549# a_1011_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1110 S1 a_133_287# a_210_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1111 a_881_10# a_863_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1112 vss CLK a_719_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1113 a_89_701# A0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1114 vdd CLK a_199_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1115 a_818_292# a_853_287# a_859_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1116 vss CLK a_199_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1117 a_790_485# a_718_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1118 a_1025_701# a_1007_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1119 a_237_269# a_255_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1120 vdd CLK a_55_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1121 a_399_172# a_245_287# S2 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1122 a_73_368# a_49_368# a_65_368# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1123 a_558_485# a_534_536# a_416_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1124 a_856_116# a_776_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1125 a_239_116# a_214_166# S1 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1126 a_434_292# C4_out a_475_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1127 a_1169_10# a_1151_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1128 S1_reg a_296_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1129 vdd CLK a_1151_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1130 a_743_172# Cin1_node S4 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1131 a_65_368# C0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1132 a_491_368# a_416_396# a_477_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1133 a_715_224# vss a_706_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1134 a_1089_593# a_1065_593# a_1081_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1135 vss a_512_116# a_559_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1136 a_385_701# a_361_701# a_377_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1137 a_902_485# a_878_536# a_776_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1138 vdd a_601_593# a_624_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1139 a_374_166# a_245_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1140 a_1042_224# a_1069_269# a_1042_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1141 a_1011_502# a_1104_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1142 a_96_368# a_73_368# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1143 a_331_224# a_326_269# a_322_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1144 a_897_10# S5 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1145 S4 a_718_166# a_714_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1146 a_534_166# a_357_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1147 vdd a_129_10# a_152_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1148 a_1297_116# S7 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1149 a_940_432# a_815_368# a_940_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1150 a_113_593# a_95_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1151 S7 a_965_287# a_1194_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1152 a_1137_116# S6 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1153 a_878_166# a_741_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1154 a_420_432# a_326_269# a_420_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1155 a_783_549# a_691_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1156 a_219_368# a_184_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1157 S6_reg a_1104_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1158 a_1252_224# a_1229_224# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1159 a_1185_10# S7 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1160 a_930_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1161 vdd a_512_485# a_558_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1162 a_856_485# a_851_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1163 a_1229_224# a_1187_224# a_1221_224# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1164 vss a_169_593# a_192_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1165 vss a_457_593# a_480_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1166 vdd a_856_485# a_902_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1167 a_1157_224# C8_out vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1168 a_54_482# a_192_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1169 vss a_856_116# a_903_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1170 vdd CLK a_719_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1171 a_921_593# a_903_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1172 a_374_536# a_374_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1173 a_897_701# A5_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1174 vss CLK a_1007_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1175 a_125_269# a_119_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1176 a_530_545# a_507_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1177 a_845_269# a_851_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1178 a_349_269# a_439_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1179 a_417_10# a_361_10# a_408_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1180 a_377_701# A2_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1181 vdd a_214_482# a_279_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1182 a_344_368# a_326_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1183 S4_reg a_816_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1184 vdd a_937_701# a_960_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1185 a_233_10# S1 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1186 a_133_287# a_98_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1187 a_508_390# a_599_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1188 vdd CLK a_1007_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1189 vdd a_129_701# a_152_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1190 a_784_701# a_761_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1191 a_1193_701# a_1169_701# a_1185_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1192 vdd a_417_701# a_440_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1193 vdd a_1121_593# a_1144_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1194 a_1270_485# a_1198_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1195 a_374_482# a_480_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1196 a_1042_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1197 a_264_701# a_241_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1198 a_608_224# SIMD_MODE vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1199 a_552_701# a_529_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1200 vss a_512_485# a_558_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1201 a_89_10# S0 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1202 a_192_485# a_187_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1203 a_416_396# a_534_536# a_530_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1204 vdd a_776_396# a_837_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1205 S3_reg a_584_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1206 a_44_593# a_24_593# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1207 a_761_701# a_719_701# a_753_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1208 a_1223_172# a_965_287# S7 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1209 vss CLK a_95_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1210 a_370_116# a_326_269# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1211 vss a_856_485# a_902_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1212 vss a_105_368# a_128_368# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1213 a_184_432# a_28_150# a_184_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1214 a_241_701# a_199_701# a_233_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1215 a_434_292# a_54_113# a_477_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1216 a_529_701# a_487_701# a_521_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1217 a_874_172# a_776_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1218 a_401_593# a_383_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1219 a_815_368# a_780_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1220 a_1069_269# a_1087_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1221 a_977_593# a_903_593# a_968_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1222 a_530_485# a_507_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1223 a_718_536# a_718_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1224 a_714_116# a_692_150# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1225 a_253_224# a_219_368# a_210_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1226 a_733_269# a_783_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1227 a_1073_368# a_957_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1228 a_363_296# a_357_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1229 a_169_593# a_95_593# a_160_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1230 a_475_221# a_580_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1231 a_264_10# a_241_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1232 a_457_593# a_383_593# a_448_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1233 a_217_10# a_199_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1234 a_930_224# a_957_269# a_930_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1235 a_73_10# a_55_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1236 vss a_1265_593# a_1288_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1237 a_473_116# S2 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1238 a_878_482# a_1000_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1239 a_1198_482# a_1288_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1240 a_1263_549# a_1171_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1241 vdd a_219_368# a_344_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1242 vdd a_1016_116# a_1063_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1243 S2 a_245_287# a_370_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1244 a_313_116# S1 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1245 a_818_292# Cin1_node a_861_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1246 vss CLK a_903_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1247 a_937_593# B5_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1248 vss a_793_701# a_816_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1249 a_129_593# B0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1250 a_241_426# a_125_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1251 vdd CLK a_487_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1252 a_937_10# a_881_10# a_928_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1253 a_98_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1254 a_417_593# B2_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1255 a_1209_593# a_1191_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1256 a_416_396# a_534_482# a_530_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1257 vdd a_417_10# a_440_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1258 vss a_273_701# a_296_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1259 a_747_296# a_741_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1260 a_1185_701# A7_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1261 a_856_116# a_776_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1262 a_943_549# a_851_502# a_950_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1263 a_491_368# a_508_390# a_477_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1264 a_98_292# vss a_107_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1265 a_753_10# S4 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1266 a_824_593# a_801_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1267 a_399_116# a_374_166# S2 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1268 a_73_701# a_55_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1269 vdd a_1225_701# a_1248_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1270 a_304_593# a_281_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1271 a_1225_10# a_1169_10# a_1216_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1272 a_1072_701# a_1049_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1273 a_743_116# a_718_166# S4 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1274 a_534_166# a_357_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1275 vdd a_32_116# a_79_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1276 a_780_368# a_776_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1277 a_817_116# S4 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1278 a_706_292# a_741_287# a_747_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1279 S5 a_878_166# a_874_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1280 a_1261_224# a_1187_224# a_1252_224# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1281 a_793_593# B4_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1282 a_878_166# a_741_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1283 a_1049_701# a_1007_701# a_1041_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1284 S0_reg a_152_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1285 S4 Cin1_node a_714_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1286 a_1041_10# S6 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1287 a_385_10# a_361_10# a_377_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1288 a_1016_368# a_1012_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1289 vdd CLK a_383_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1290 a_446_485# a_374_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1291 a_322_292# a_357_287# a_363_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1292 a_273_593# B1_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1293 a_793_701# a_719_701# a_784_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1294 a_1297_116# S7 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1295 a_580_432# a_219_368# a_580_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1296 a_363_221# a_344_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1297 vdd a_692_150# a_780_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1298 a_737_10# a_719_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1299 a_784_10# a_761_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1300 a_273_701# a_199_701# a_264_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1301 a_1265_593# a_1191_593# a_1256_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1302 a_1062_545# a_1038_482# a_934_269# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1303 a_512_116# a_416_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1304 a_507_502# a_584_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1305 a_1221_224# C8_out vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1306 a_434_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1307 a_940_432# a_934_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1308 a_601_593# a_545_593# a_592_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1309 vdd CLK a_1187_224# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1310 a_219_224# vss a_210_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1311 a_521_10# S3 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1312 a_420_432# a_416_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1313 a_753_701# A4_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1314 a_1198_536# a_1198_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1315 a_945_593# a_903_593# a_937_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1316 vdd a_1038_482# a_1103_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1317 a_1025_10# a_1007_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1318 a_1072_10# a_1049_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1319 a_1157_224# C8_out vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1320 a_233_701# A1_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1321 a_1225_593# B7_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1322 a_534_536# a_534_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1323 a_49_368# a_31_368# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1324 a_905_10# a_881_10# a_897_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1325 vdd a_937_10# a_960_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1326 a_137_593# a_95_593# a_129_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1327 a_425_593# a_383_593# a_417_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1328 a_255_368# a_272_390# a_241_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1329 a_561_593# B3_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1330 a_1042_292# a_845_269# a_1051_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1331 a_878_536# a_878_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1332 a_818_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1333 vdd CLK a_55_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1334 a_439_549# a_347_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1335 vdd a_192_116# a_239_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1336 a_930_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1337 a_561_701# a_487_701# a_552_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1338 a_1112_593# a_1089_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1339 a_968_593# a_945_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1340 a_552_10# a_529_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1341 vdd a_1225_10# a_1248_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1342 C8_out a_1042_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1343 a_1016_485# a_1011_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1344 a_505_10# a_487_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1345 vdd a_934_269# a_1016_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1346 a_160_593# a_137_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1347 a_512_485# a_507_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1348 a_184_432# a_180_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1349 a_448_593# a_425_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1350 a_905_701# a_881_701# a_897_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1351 a_1062_485# a_1038_536# a_934_269# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1352 a_54_166# a_54_113# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1353 a_521_701# A3_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1354 vss a_1081_701# a_1104_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1355 vdd a_416_396# a_477_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1356 vdd CLK a_487_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1357 vdd CLK a_1191_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1358 a_120_10# a_97_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1359 a_1223_116# a_1198_166# S7 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1360 a_851_502# a_960_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1361 a_928_701# a_905_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1362 a_1038_166# a_853_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1363 a_971_221# a_940_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1364 a_27_502# a_152_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1365 a_874_116# a_776_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1366 a_347_502# a_440_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1367 a_78_545# a_54_482# a_28_150# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1368 a_868_390# a_943_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1369 a_120_701# a_97_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1370 a_408_701# a_385_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1371 a_438_269# a_420_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1372 vss a_273_10# a_296_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1373 vdd a_718_482# a_783_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1374 a_1193_10# a_1169_10# a_1185_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1375 a_881_701# a_863_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1376 a_32_485# a_27_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1377 a_255_368# a_180_396# a_241_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1378 vdd CLK a_343_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1379 a_361_701# a_343_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1380 a_853_287# a_818_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1381 a_937_701# a_881_701# a_928_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1382 a_473_116# S2 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1383 vdd a_1016_485# a_1062_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1384 vss CLK a_31_368# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1385 a_129_701# a_73_701# a_120_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1386 vss a_1016_116# a_1063_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1387 a_322_292# a_54_113# a_365_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1388 a_417_701# a_361_701# a_408_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1389 a_1233_593# a_1191_593# a_1225_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1390 a_1081_593# B6_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1391 S2_reg a_440_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1392 a_696_485# a_691_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1393 a_1046_269# a_1016_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1394 a_1081_701# a_1007_701# a_1072_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1395 a_818_224# a_845_269# a_818_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1396 a_1034_545# a_1011_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1397 a_1083_221# a_1176_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1398 a_113_593# a_95_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1399 a_1256_593# a_1233_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1400 a_434_224# a_461_269# a_434_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1401 a_706_292# Cin1_node a_749_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1402 a_273_10# a_199_10# a_264_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1403 a_78_485# a_54_536# a_28_150# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1404 a_241_10# a_217_10# a_233_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1405 a_97_10# a_73_10# a_89_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1406 a_1041_701# A6_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1407 a_54_482# a_192_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1408 a_119_549# a_27_502# a_126_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1409 a_977_116# S5 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1410 a_238_545# a_214_482# a_180_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1411 vss a_32_116# a_79_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1412 a_930_292# a_845_269# a_939_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1413 a_192_116# a_180_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1414 S5 a_741_287# a_874_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1415 a_817_116# S4 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1416 vdd a_169_593# a_192_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1417 a_141_224# a_28_150# a_98_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1418 a_1176_368# a_1046_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1419 vdd a_457_593# a_480_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1420 vss a_1016_485# a_1062_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1421 a_1081_10# a_1025_10# a_1072_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1422 a_512_116# a_416_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1423 a_530_172# a_416_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1424 a_251_296# a_245_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1425 a_599_549# a_507_502# a_606_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1426 a_97_701# a_73_701# a_89_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1427 a_1171_502# a_1248_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1428 a_921_593# a_903_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1429 a_374_536# a_374_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1430 vss a_793_10# a_816_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1431 vss CLK a_863_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1432 a_1216_701# a_1193_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1433 a_837_368# a_733_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1434 vss CLK a_343_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1435 vdd CLK a_863_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1436 a_1169_701# a_1151_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1437 a_708_593# a_688_593# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1438 a_1034_485# a_1011_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1439 a_957_269# a_1103_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1440 a_580_432# a_438_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1441 a_561_10# a_505_10# a_552_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1442 vdd a_32_485# a_78_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1443 a_1073_426# a_957_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1444 a_1225_701# a_1169_701# a_1216_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1445 vss a_977_593# a_1000_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1446 a_73_368# a_31_368# a_65_368# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1447 vdd a_1198_482# a_1263_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1448 S5_reg a_960_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1449 S3 a_534_166# a_530_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1450 a_210_292# a_245_287# a_251_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1451 a_1205_224# a_1187_224# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1452 a_377_10# S2 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1453 a_718_482# a_856_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1454 a_934_269# a_1038_536# a_1034_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1455 vdd a_1081_10# a_1104_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1456 vdd CLK a_1151_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1457 a_408_10# a_385_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1458 a_1085_224# a_1083_221# a_1042_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1459 a_192_485# a_187_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1460 a_238_485# a_214_536# a_180_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1461 Cin1_node a_608_224# C4_out 0 cmosn w=1.44u l=0.18u ad=0.6642p pd=2.43u as=0.7776p ps=3.96u
M1462 a_44_593# a_24_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1463 a_214_482# a_336_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1464 a_322_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1465 vdd CLK a_95_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1466 a_777_593# a_759_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1467 a_50_545# a_27_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1468 a_950_485# a_878_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1469 a_434_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1470 a_107_224# vss a_98_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1471 a_96_368# a_73_368# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1472 S7_reg a_1248_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1473 vss a_192_116# a_239_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1474 a_793_10# a_719_10# a_784_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1475 a_559_172# a_357_287# S3 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1476 a_1176_485# a_1171_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1477 a_761_10# a_737_10# a_753_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1478 vdd a_1261_224# a_1284_224# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1479 vdd a_815_368# a_1176_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1480 a_691_502# a_816_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1481 a_257_593# a_239_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1482 a_54_166# a_54_113# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1483 a_545_593# a_527_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1484 C8_out a_1042_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1485 a_833_593# a_777_593# a_824_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1486 a_878_482# a_1000_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1487 a_187_502# a_296_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1488 a_1198_482# a_1288_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1489 a_903_172# a_741_287# S5 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1490 a_214_166# a_133_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1491 a_313_593# a_257_593# a_304_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1492 a_89_701# A0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1493 vdd a_1265_593# a_1288_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1494 a_706_224# a_699_258# vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1495 vss CLK a_199_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1496 a_1038_166# a_853_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1497 a_54_113# a_128_368# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1498 a_1049_10# a_1025_10# a_1041_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1499 a_361_10# a_343_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1500 a_818_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1501 a_28_150# a_54_536# a_50_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1502 vss a_32_485# a_78_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1503 vss CLK a_55_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1504 a_737_701# a_719_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1505 vdd CLK a_903_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1506 C8_reg a_1284_224# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1507 a_965_287# a_930_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1508 a_534_482# a_624_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1509 a_217_701# a_199_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1510 vdd a_192_485# a_238_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1511 a_934_269# a_1038_482# a_1034_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1512 a_505_701# a_487_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1513 a_1209_593# a_1191_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1514 vss CLK a_1151_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1515 a_851_368# a_868_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1516 a_943_549# a_851_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1517 vdd a_696_116# a_743_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1518 a_385_701# a_343_701# a_377_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1519 a_50_485# a_27_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1520 vdd a_561_10# a_584_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1521 a_529_10# a_505_10# a_521_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1522 S1_reg a_296_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1523 a_54_536# a_54_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1524 a_897_10# S5 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1525 a_853_287# a_818_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1526 a_210_545# a_187_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1527 vdd a_561_701# a_584_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1528 a_125_269# a_119_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1529 a_928_10# a_905_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1530 a_105_368# a_31_368# a_96_368# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1531 vss a_129_10# a_152_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1532 a_845_269# a_851_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1533 vss CLK a_759_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1534 a_1038_536# a_1038_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1535 a_129_10# a_55_10# a_120_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1536 a_793_593# B4_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1537 a_272_390# a_279_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1538 a_508_390# a_599_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1539 a_1051_224# a_1046_269# a_1042_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1540 a_28_150# a_54_482# a_50_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1541 a_1194_545# a_1171_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1542 a_1185_10# S7 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1543 vss CLK a_239_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1544 vdd a_374_482# a_439_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1545 a_273_593# B1_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1546 vss CLK a_527_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1547 a_1065_593# a_1047_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1548 a_461_269# a_491_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1549 a_1216_10# a_1193_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1550 a_180_396# a_214_536# a_210_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1551 vss a_192_485# a_238_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1552 a_1087_368# a_1104_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1553 a_1016_116# a_934_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1554 a_357_287# a_322_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1555 a_192_116# a_180_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1556 a_279_549# a_187_502# a_286_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1557 a_973_224# a_971_221# a_930_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1558 vss CLK a_719_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1559 a_601_593# a_527_593# a_592_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1560 a_398_545# a_374_482# a_326_269# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1561 a_881_10# a_863_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1562 clk_eval0 a_44_593# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1563 a_977_116# S5 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1564 a_434_292# a_237_269# a_443_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1565 vdd CLK a_719_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1566 a_352_485# a_347_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1567 a_1038_482# a_1144_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1568 a_815_368# a_780_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1569 a_945_593# a_921_593# a_937_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1570 a_210_485# a_187_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1571 a_742_545# a_718_482# a_692_150# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1572 a_1069_269# a_1087_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1573 vdd CLK a_199_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1574 a_1025_701# a_1007_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1575 a_534_536# a_534_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1576 a_530_116# a_416_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1577 a_322_224# a_349_269# a_322_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1578 vss a_937_701# a_960_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1579 a_137_593# a_113_593# a_129_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1580 a_344_432# a_219_368# a_344_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1581 a_425_593# a_401_593# a_417_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1582 vss CLK a_1007_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1583 a_741_287# a_706_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1584 vss a_129_701# a_152_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1585 a_1193_701# a_1151_701# a_1185_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1586 a_561_593# B3_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1587 a_153_116# S0 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1588 vss a_417_701# a_440_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1589 a_1169_10# a_1151_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1590 a_878_536# a_878_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1591 a_477_368# a_349_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1592 S4_reg a_816_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1593 a_1011_502# a_1104_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1594 a_210_292# a_54_113# a_253_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1595 a_1121_593# a_1065_593# a_1112_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1596 a_1194_485# a_1171_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1597 a_1104_390# a_1263_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1598 a_89_10# S0 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1599 a_32_116# a_28_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1600 a_818_292# vss a_827_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1601 a_968_593# a_945_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1602 a_1016_485# a_1011_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1603 a_160_593# a_137_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1604 a_633_116# S3 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1605 a_448_593# a_425_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1606 a_180_396# a_214_482# a_210_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1607 vdd a_1176_116# a_1223_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1608 a_139_296# a_133_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1609 a_706_224# a_733_269# a_706_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1610 S6_reg a_1104_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1611 S3 a_357_287# a_530_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1612 a_1012_396# a_1198_536# a_1194_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1613 vdd a_180_396# a_241_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1614 a_398_485# a_374_536# a_326_269# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1615 a_24_593# CLK vdd vdd cmosp w=0.72u l=0.18u ad=0.4536p pd=2.7u as=0.4536p ps=2.7u
M1616 a_696_116# a_692_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1617 C4_out a_434_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1618 vss CLK a_1047_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1619 Cin1_node SIMD_MODE C4_out vdd cmosp w=2.16u l=0.18u ad=1.5552p pd=5.76u as=1.1664p ps=5.4u
M1620 a_237_269# a_255_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1621 a_264_10# a_241_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1622 a_1252_224# a_1229_224# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1623 a_1087_368# a_1012_396# a_1073_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1624 a_742_485# a_718_536# a_692_150# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1625 a_217_10# a_199_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1626 a_73_10# a_55_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1627 a_214_166# a_133_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1628 a_559_116# a_534_166# S3 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1629 clk_eval0 a_44_593# vss 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1630 a_98_292# a_133_287# a_139_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1631 a_688_593# CLK vdd vdd cmosp w=0.72u l=0.18u ad=0.4536p pd=2.7u as=0.4536p ps=2.7u
M1632 a_1229_224# a_1205_224# a_1221_224# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1633 a_32_485# a_27_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1634 a_903_116# a_878_166# S5 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1635 a_780_432# a_692_150# a_780_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1636 a_126_485# a_54_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1637 vss CLK a_487_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1638 a_1083_296# C8_out vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1639 a_65_368# C0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1640 vss a_417_10# a_440_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1641 a_718_166# Cin1_node vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1642 a_592_593# a_569_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1643 a_939_224# a_934_269# a_930_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1644 a_940_368# a_934_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1645 a_897_701# A5_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1646 vdd CLK a_1007_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1647 a_322_292# clk_eval0 vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1648 a_24_593# CLK vss 0 cmosn w=0.36u l=0.18u ad=0.2268p pd=1.98u as=0.2268p ps=1.98u
M1649 a_801_593# a_759_593# a_793_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1650 a_420_368# a_416_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1651 a_417_10# a_343_10# a_408_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1652 a_1233_593# a_1209_593# a_1225_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1653 C8_reg a_1284_224# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1654 a_377_701# A2_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1655 a_1081_593# B6_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1656 a_606_485# a_534_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1657 a_1012_396# a_1198_482# a_1194_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1658 a_73_701# a_55_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1659 a_696_485# a_691_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1660 a_965_287# a_930_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1661 vss a_1225_701# a_1248_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1662 a_281_593# a_239_593# a_273_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1663 a_569_593# a_527_593# a_561_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1664 a_219_368# a_184_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1665 a_233_10# S1 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1666 a_1034_172# a_934_269# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1667 S3_reg a_584_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1668 vdd a_815_368# a_940_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1669 a_784_701# a_761_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1670 vdd a_696_485# a_742_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1671 a_1222_545# a_1198_482# a_1012_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1672 vss a_696_116# a_743_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1673 a_688_593# CLK vss 0 cmosn w=0.36u l=0.18u ad=0.2268p pd=1.98u as=0.2268p ps=1.98u
M1674 a_214_536# a_214_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1675 vdd a_326_269# a_420_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1676 a_264_701# a_241_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1677 a_837_426# a_733_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1678 a_706_292# a_699_258# vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1679 a_608_224# SIMD_MODE vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1680 a_552_701# a_529_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1681 a_1256_593# a_1233_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1682 a_370_545# a_347_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1683 a_1261_224# a_1205_224# a_1252_224# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1684 a_385_10# a_343_10# a_377_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1685 a_1041_10# S6 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1686 a_761_701# a_737_701# a_753_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1687 a_210_224# clk_eval0 vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1688 a_1016_432# a_934_269# a_1016_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1689 a_793_701# a_737_701# a_784_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1690 a_119_549# a_27_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1691 a_184_368# a_180_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1692 a_714_545# a_691_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1693 a_241_701# a_217_701# a_233_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1694 a_529_701# a_505_701# a_521_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1695 vss a_833_593# a_856_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1696 a_349_269# a_439_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1697 a_784_10# a_761_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1698 S0_reg a_152_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1699 a_273_701# a_217_701# a_264_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1700 a_737_10# a_719_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1701 vss a_313_593# a_336_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1702 a_1016_116# a_934_269# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1703 a_1221_224# C8_out vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1704 a_1103_549# a_1011_502# a_1110_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1705 a_599_549# a_507_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1706 vdd a_352_116# a_399_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1707 vss CLK a_1187_224# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1708 a_326_269# a_374_536# a_370_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1709 a_521_10# S3 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1710 a_1176_116# a_1012_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1711 a_1042_292# C8_out a_1083_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1712 a_753_701# A4_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1713 a_507_502# a_584_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1714 a_1063_172# a_853_287# S6 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1715 a_344_432# a_326_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1716 a_1025_10# a_1007_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1717 a_1072_10# a_1049_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1718 a_233_701# A1_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1719 vss a_696_485# a_742_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1720 a_1222_485# a_1198_536# a_1012_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1721 a_905_10# a_863_10# a_897_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1722 vss a_937_10# a_960_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1723 vss SIMD_MODE Cin1_node 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6642p ps=2.43u
M1724 a_357_287# a_322_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1725 a_708_593# a_688_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1726 vdd a_793_701# a_816_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1727 a_718_482# a_856_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1728 a_937_10# a_863_10# a_928_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1729 a_971_221# a_940_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1730 vdd a_977_593# a_1000_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1731 a_370_485# a_347_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1732 S6 a_1038_166# a_1034_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1733 vdd a_273_701# a_296_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1734 vss CLK a_55_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1735 a_214_482# a_336_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1736 a_1185_701# A7_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1737 a_561_701# a_505_701# a_552_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1738 a_1089_593# a_1047_593# a_1081_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1739 a_438_269# a_420_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1740 a_753_10# S4 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1741 vss a_601_593# a_624_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1742 a_552_10# a_529_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1743 vss a_1225_10# a_1248_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1744 a_714_485# a_691_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1745 a_505_10# a_487_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1746 a_1198_166# a_965_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1747 a_32_116# a_28_150# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1748 a_50_172# a_28_150# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1749 a_733_269# a_783_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1750 a_245_287# a_210_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1751 a_741_287# a_706_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1752 a_905_701# a_863_701# a_897_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1753 vdd a_105_368# a_128_368# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1754 vdd a_28_150# a_184_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1755 a_475_221# a_580_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1756 a_153_116# S0 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1757 a_1225_10# a_1151_10# a_1216_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1758 a_777_593# a_759_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1759 vdd a_878_482# a_943_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1760 a_1072_701# a_1049_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1761 a_1176_485# a_1171_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1762 a_477_224# a_475_221# a_434_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1763 a_521_701# A3_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1764 a_257_593# a_239_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1765 a_326_269# a_374_482# a_370_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1766 a_692_150# a_718_536# a_714_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1767 a_851_368# a_868_390# a_837_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1768 a_545_593# a_527_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1769 vss CLK a_487_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1770 a_833_593# a_759_593# a_824_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1771 a_696_116# a_692_150# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1772 a_633_116# S3 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1773 a_783_549# a_691_502# a_790_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1774 vdd a_1176_485# a_1222_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1775 a_120_10# a_97_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1776 vss a_1176_116# a_1223_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1777 a_210_224# a_237_269# a_210_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1778 a_1049_701# a_1025_701# a_1041_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1779 a_928_701# a_905_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1780 a_313_593# a_239_593# a_304_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1781 S0 a_54_166# a_50_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1782 a_534_482# a_624_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1783 a_856_485# a_851_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1784 a_1083_221# a_1176_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1785 a_120_701# a_97_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1786 a_408_701# a_385_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1787 C4_out a_434_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1788 a_1193_10# a_1151_10# a_1185_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1789 a_98_292# a_54_113# a_141_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1790 a_706_292# vss a_715_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1791 a_861_224# a_815_368# a_818_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1792 vss CLK a_343_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1793 a_971_296# a_965_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1794 a_322_292# a_237_269# a_331_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1795 a_79_172# a_54_113# S0 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1796 a_718_166# Cin1_node vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1797 a_286_485# a_214_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1798 a_210_172# a_180_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1799 a_1087_368# a_1104_390# a_1073_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1800 a_54_536# a_54_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1801 a_692_150# a_718_482# a_714_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1802 a_443_224# a_438_269# a_434_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1803 a_1081_701# a_1025_701# a_1072_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1804 a_352_116# a_326_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1805 a_580_368# a_438_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1806 vss a_1121_593# a_1144_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1807 S2_reg a_440_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1808 vss a_1176_485# a_1222_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1809 a_780_432# a_776_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1810 a_930_292# a_965_287# a_971_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1811 a_363_221# a_344_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1812 a_1042_292# Cin1_node a_1085_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1813 a_1194_172# a_1012_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1814 vdd CLK a_759_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1815 a_1038_536# a_1038_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1816 a_273_10# a_217_10# a_264_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1817 a_1016_432# a_1012_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1818 a_957_269# a_1103_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1819 a_241_10# a_199_10# a_233_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1820 a_1034_116# a_934_269# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1821 a_374_482# a_480_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1822 a_97_10# a_55_10# a_89_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1823 S1 a_214_166# a_210_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1824 a_1041_701# A6_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1825 vdd CLK a_239_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1826 a_699_258# a_708_593# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1827 vdd a_219_368# a_580_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1828 vdd CLK a_527_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1829 a_1065_593# a_1047_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1830 a_827_224# vss a_818_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1831 a_851_502# a_960_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1832 a_401_593# a_383_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1833 a_477_426# a_349_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1834 a_977_593# a_921_593# a_968_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1835 a_718_536# a_718_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1836 a_27_502# a_152_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1837 vdd a_1081_701# a_1104_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1838 a_1038_482# a_1144_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1839 a_1176_432# a_815_368# a_1176_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1840 a_347_502# a_440_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1841 a_279_549# a_187_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1842 a_874_545# a_851_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1843 a_169_593# a_113_593# a_160_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1844 a_97_701# a_55_701# a_89_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1845 a_457_593# a_401_593# a_448_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1846 a_1216_701# a_1193_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1847 a_239_172# a_133_287# S1 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1848 a_352_485# a_347_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1849 a_49_368# a_31_368# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1850 a_1176_116# a_1012_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1851 a_851_368# a_776_396# a_837_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1852 a_1263_549# a_1171_502# a_1270_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1853 vss CLK a_863_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1854 vdd a_273_10# a_296_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1855 vdd a_512_116# a_559_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1856 a_881_701# a_863_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1857 a_937_593# B5_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1858 vss a_352_116# a_399_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
C0 a_347_502# B2_in 0.09965f
C1 a_210_224# a_54_113# 0.02774f
C2 a_383_593# vss 0.04879f
C3 a_31_368# clk_eval0 0.00408f
C4 a_719_701# a_737_701# 0.21354f
C5 a_264_701# vss 0.06202f
C6 a_343_10# CLK 0.13455f
C7 a_507_502# a_534_536# 0.05262f
C8 a_239_172# a_133_287# 0.00635f
C9 a_718_536# a_696_485# 0.02535f
C10 vss C8_out 0.0648f
C11 a_1012_396# a_1198_536# 0.10046f
C12 a_527_593# B3_in 0.05735f
C13 a_54_482# vdd 0.51547f
C14 A2_in vdd 0.14077f
C15 a_569_593# vdd 0.24684f
C16 a_273_701# CLK 0
C17 a_1265_593# a_1198_482# 0.0017f
C18 a_365_224# vss 0
C19 a_714_172# Cin1_node 0
C20 a_534_536# a_508_390# 0
C21 a_968_593# a_903_593# 0.0129f
C22 a_217_10# a_233_10# 0.09463f
C23 a_343_10# a_361_10# 0.21354f
C24 a_1221_224# a_1229_224# 0
C25 a_184_432# vdd 0.18936f
C26 a_534_536# vdd 0.21367f
C27 a_1252_224# a_1205_224# 0.1807f
C28 a_937_10# a_928_10# 0
C29 a_793_10# vdd 0.18816f
C30 a_1176_368# a_1176_432# 0
C31 a_824_593# vdd 0.13546f
C32 a_487_701# vdd 0.39474f
C33 a_1104_390# a_1038_482# 0
C34 a_153_116# S0 0.13582f
C35 a_863_701# a_881_701# 0.21354f
C36 a_552_701# vss 0.06202f
C37 vss a_416_396# 0.04737f
C38 a_255_368# a_272_390# 0.15323f
C39 a_219_368# a_508_390# 0.13143f
C40 a_1012_396# a_1046_269# 0.07194f
C41 S7 C8_reg 0
C42 S3_reg CLK 0
C43 vss a_928_10# 0.06202f
C44 a_79_172# a_54_113# 0.00638f
C45 a_54_482# B0_in 0
C46 a_210_224# a_219_224# 0
C47 B3_in CLK 0.00973f
C48 a_219_368# vdd 0.4978f
C49 vss a_54_113# 0.66462f
C50 vss A3_in 0.03032f
C51 vss a_1137_116# 0.02103f
C52 a_699_258# a_741_287# 0
C53 a_753_701# vss 0.06199f
C54 a_1038_536# vdd 0.21367f
C55 a_878_536# vdd 0.21367f
C56 a_1205_224# vss 0.08368f
C57 a_457_593# a_383_593# 0.16426f
C58 a_31_368# a_73_368# 0.11161f
C59 a_219_368# a_251_296# 0.00647f
C60 a_930_224# vss 0.13434f
C61 a_199_10# a_217_10# 0.21354f
C62 vss a_505_10# 0.08368f
C63 a_853_287# a_1038_166# 0.24511f
C64 a_417_10# vdd 0.18816f
C65 a_1000_593# vss 0.0646f
C66 vss a_272_390# 0.02795f
C67 a_44_593# vss 0.08549f
C68 a_28_150# a_98_224# 0.00336f
C69 a_737_701# vss 0.08368f
C70 a_1065_593# a_1112_593# 0.1807f
C71 a_851_502# a_878_536# 0.05262f
C72 a_343_701# a_385_701# 0.11161f
C73 a_1011_502# a_1081_593# 0.0325f
C74 a_1089_593# CLK 0
C75 a_1047_593# B6_in 0.05735f
C76 vss a_897_10# 0.06199f
C77 a_1049_10# a_1041_10# 0
C78 a_1025_10# a_1072_10# 0.1807f
C79 a_187_502# a_286_485# 0
C80 a_1256_593# vdd 0.13546f
C81 vdd a_1062_545# 0
C82 vss a_55_10# 0.04879f
C83 clk_eval0 vdd 1.48913f
C84 a_1011_502# vss 0.11006f
C85 a_529_701# a_552_701# 0.04268f
C86 a_881_701# vss 0.08368f
C87 a_699_258# a_1042_292# 0.06169f
C88 a_845_269# a_971_221# 0.00973f
C89 a_296_701# CLK 0
C90 vdd a_940_432# 0.18936f
C91 a_878_482# a_902_545# 0.00675f
C92 a_336_593# a_214_482# 0.08218f
C93 vss a_214_166# 0.02194f
C94 a_352_485# a_347_502# 0.20392f
C95 a_219_368# a_580_368# 0
C96 vss a_219_224# 0
C97 a_119_549# a_126_485# 0
C98 a_180_396# a_241_426# 0.0105f
C99 a_377_10# vdd 0.13526f
C100 a_251_296# clk_eval0 0
C101 vss a_217_10# 0.08368f
C102 vss a_776_396# 0.0625f
C103 a_239_593# vss 0.04879f
C104 S1_reg a_273_10# 0.0017f
C105 a_818_224# a_818_292# 0.14545f
C106 a_1121_593# a_1112_593# 0
C107 a_461_269# a_434_292# 0.04325f
C108 S5 a_977_116# 0.13582f
C109 a_363_221# CLK 0
C110 a_1042_224# vss 0.13434f
C111 a_853_287# a_977_116# 0
C112 a_1151_701# CLK 0.13454f
C113 a_561_10# a_552_10# 0
C114 a_733_269# vss 0.18437f
C115 a_281_593# vss 0.06446f
C116 a_89_701# a_97_701# 0
C117 a_120_701# vdd 0.13546f
C118 C8_reg vdd 0.14617f
C119 a_374_536# a_326_269# 0.10046f
C120 a_475_221# vdd 0.21665f
C121 a_279_549# a_272_390# 0.03048f
C122 a_1194_485# a_1104_390# 0
C123 a_1198_536# a_1263_549# 0.09794f
C124 a_592_593# vss 0.06202f
C125 a_688_593# vss 0.05401f
C126 a_930_224# a_930_292# 0.14545f
C127 a_50_116# vss 0
C128 a_1225_701# a_1248_701# 0.33767f
C129 a_399_172# vdd 0
C130 a_1209_593# a_1256_593# 0.1807f
C131 a_374_536# a_439_549# 0.09794f
C132 a_199_701# CLK 0.13455f
C133 a_1233_593# a_1225_593# 0
C134 a_180_396# a_192_116# 0.19208f
C135 a_357_287# clk_eval0 0
C136 a_480_593# vdd 0.2529f
C137 a_352_116# S2 0.01918f
C138 CLK A1_in 0.0166f
C139 a_777_593# B4_in 0.1855f
C140 a_245_287# S2 0.21765f
C141 a_374_482# a_347_502# 0.26439f
C142 a_73_368# vdd 0.24684f
C143 a_881_701# A5_in 0.1855f
C144 a_1194_545# vdd 0
C145 a_863_10# a_928_10# 0.0129f
C146 a_184_432# a_184_368# 0
C147 a_385_701# vdd 0.24684f
C148 a_408_701# vss 0.06202f
C149 a_1038_166# a_934_269# 0.02727f
C150 vss a_50_485# 0
C151 a_120_701# B0_in 0
C152 vss S0 0.19232f
C153 a_420_432# a_416_396# 0.03068f
C154 a_971_221# vdd 0.21653f
C155 a_97_10# a_55_10# 0.11161f
C156 a_856_593# vss 0.0646f
C157 a_968_593# a_977_593# 0
C158 a_718_536# vdd 0.21367f
C159 a_1104_10# vss 0.0646f
C160 a_1073_426# vdd 0.18181f
C161 a_434_224# clk_eval0 0.00336f
C162 a_1041_701# CLK 0
C163 a_699_258# a_1046_269# 0.10884f
C164 a_1025_10# S6 0.1855f
C165 a_827_224# vss 0
C166 S3 vss 0.23839f
C167 a_28_150# a_65_368# 0.00251f
C168 a_475_221# a_357_287# 0
C169 a_863_10# a_897_10# 0.10119f
C170 a_928_701# CLK 0
C171 a_1104_390# vdd 0.17985f
C172 vss a_89_10# 0.06199f
C173 a_815_368# a_1176_432# 0.07955f
C174 vss a_741_287# 0.27097f
C175 a_633_116# vdd 0.06453f
C176 a_921_593# vss 0.08368f
C177 a_343_10# vdd 0.39474f
C178 vss a_126_485# 0
C179 a_719_10# CLK 0.13455f
C180 a_1169_10# a_1193_10# 0.10882f
C181 a_374_482# a_352_485# 0.00295f
C182 a_833_593# a_856_593# 0.33767f
C183 a_561_701# vss 0.02386f
C184 a_1270_485# a_1263_549# 0
C185 a_239_593# a_304_593# 0.0129f
C186 a_349_269# CLK 0.01963f
C187 S4 Cin1_node 0.218f
C188 a_692_150# a_706_224# 0.00336f
C189 a_273_701# vdd 0.18816f
C190 a_853_287# C8_out 0
C191 a_374_536# vss 0.0838f
C192 a_1288_593# vss 0.0646f
C193 vss a_1194_116# 0
C194 a_699_258# a_818_292# 0.06169f
C195 a_507_502# B3_in 0.10889f
C196 a_281_593# a_304_593# 0.04268f
C197 a_24_593# CLK 0.07128f
C198 vss a_141_224# 0
C199 vss a_1042_292# 0.09001f
C200 a_1081_10# a_1104_10# 0.33767f
C201 a_1151_10# a_1225_10# 0.16426f
C202 a_137_593# vss 0.06446f
C203 S3_reg vdd 0.13371f
C204 vss a_129_10# 0.02386f
C205 a_1011_502# a_1103_549# 0.11139f
C206 a_475_221# a_434_224# 0.00336f
C207 a_1191_593# CLK 0.13427f
C208 a_971_296# CLK 0
C209 a_601_593# a_534_482# 0.0017f
C210 a_878_482# a_856_485# 0.00295f
C211 B3_in vdd 0.14001f
C212 a_1049_701# CLK 0
C213 a_214_482# vss 0.1183f
C214 a_180_396# a_210_485# 0
C215 a_73_701# A0_in 0.1855f
C216 S1_reg CLK 0
C217 a_606_485# vss 0
C218 a_505_10# a_521_10# 0.09463f
C219 a_793_593# a_777_593# 0.09463f
C220 a_1225_701# vdd 0.18816f
C221 a_1151_701# a_1169_701# 0.21354f
C222 S2_reg a_440_10# 0.08218f
C223 a_1171_502# a_1225_593# 0
C224 a_401_593# CLK 0.01595f
C225 a_1012_396# a_1073_426# 0.0105f
C226 vss a_881_10# 0.08368f
C227 a_968_593# vss 0.06202f
C228 a_928_701# B5_in 0
C229 a_1012_396# a_1104_390# 0.03107f
C230 S4_reg vss 0.10125f
C231 a_133_287# vdd 0.46254f
C232 a_448_593# vss 0.06202f
C233 a_1089_593# vdd 0.24684f
C234 S0_reg a_152_10# 0.08218f
C235 a_98_292# clk_eval0 0.06234f
C236 a_119_549# a_54_482# 0.0093f
C237 a_1069_269# C8_out 0.02312f
C238 a_97_10# a_89_10# 0
C239 a_1261_224# C8_reg 0.0017f
C240 a_874_116# a_856_116# 0
C241 S7 a_1216_10# 0
C242 a_521_701# a_487_701# 0.10119f
C243 a_491_368# vss 0.13583f
C244 a_50_172# a_28_150# 0
C245 S5 a_897_10# 0.22518f
C246 a_1112_593# vss 0.06202f
C247 a_128_368# a_54_113# 0.08218f
C248 a_296_701# vdd 0.2529f
C249 vss a_1198_536# 0.0838f
C250 a_1041_701# a_1007_701# 0.10119f
C251 vss a_780_432# 0.06451f
C252 a_219_368# a_125_269# 0.03786f
C253 a_817_116# vdd 0.06453f
C254 a_27_502# a_129_701# 0.0017f
C255 a_214_482# a_238_545# 0.00675f
C256 a_777_593# vss 0.08368f
C257 a_434_292# vdd 0.37459f
C258 a_505_701# CLK 0.01595f
C259 a_199_701# a_217_701# 0.21354f
C260 a_1265_593# vdd 0.18816f
C261 CLK a_1041_10# 0
C262 a_512_485# a_558_485# 0
C263 a_279_549# a_214_482# 0.0093f
C264 a_217_701# A1_in 0.1855f
C265 a_363_221# vdd 0.21653f
C266 a_706_224# a_706_292# 0.14545f
C267 a_776_396# a_853_287# 0
C268 CLK a_241_426# 0
C269 a_1151_701# vdd 0.39474f
C270 a_937_593# a_921_593# 0.09463f
C271 a_55_701# vss 0.04879f
C272 a_1025_10# vss 0.08368f
C273 a_113_593# a_137_593# 0.10882f
C274 a_784_701# CLK 0
C275 vdd a_1016_116# 0.24882f
C276 a_95_593# a_169_593# 0.16426f
C277 a_32_485# vss 0.06455f
C278 vss a_1062_485# 0
C279 vss a_1193_10# 0.06446f
C280 a_749_224# Cin1_node 0
C281 a_559_172# vdd 0
C282 a_691_502# a_718_536# 0.05261f
C283 a_529_10# CLK 0
C284 a_219_368# a_326_269# 0.14303f
C285 vss a_1046_269# 0.26424f
C286 a_192_593# a_54_482# 0.08242f
C287 a_125_269# clk_eval0 0.00973f
C288 a_1047_593# CLK 0.13455f
C289 a_457_593# a_448_593# 0
C290 a_73_10# CLK 0.01595f
C291 Cin1_node a_696_116# 0.00365f
C292 vss a_552_10# 0.06202f
C293 a_761_701# CLK 0
C294 a_28_150# a_180_396# 0.23497f
C295 a_199_701# vdd 0.39474f
C296 a_214_536# vss 0.0838f
C297 a_187_502# a_180_396# 0.01786f
C298 A1_in vdd 0.14077f
C299 a_129_701# CLK 0
C300 C0_in a_65_368# 0.22518f
C301 C8_out Cin1_node 0.0512f
C302 a_1007_701# a_1049_701# 0.11161f
C303 a_192_485# a_187_502# 0.20392f
C304 a_1270_485# vss 0
C305 a_905_701# CLK 0
C306 vss a_818_292# 0.30303f
C307 a_558_485# a_508_390# 0
C308 a_219_368# a_210_224# 0.00336f
C309 a_357_287# a_434_292# 0
C310 a_930_224# a_934_269# 0.04389f
C311 a_370_545# vdd 0
C312 a_363_221# a_357_287# 0.12933f
C313 S4 a_743_116# 0
C314 a_1034_172# vdd 0
C315 a_326_269# clk_eval0 0.12846f
C316 S2_reg CLK 0
C317 a_569_593# a_561_593# 0
C318 a_545_593# a_592_593# 0.1807f
C319 a_241_10# CLK 0
C320 a_1216_10# vdd 0.13546f
C321 a_54_482# vss 0.29655f
C322 S3 a_521_10# 0.22518f
C323 a_863_10# a_881_10# 0.21354f
C324 B2_in CLK 0.01626f
C325 vss A2_in 0.03032f
C326 a_255_368# a_219_368# 0
C327 a_569_593# vss 0.06446f
C328 a_559_172# a_357_287# 0.00635f
C329 a_1041_701# vdd 0.13526f
C330 S3_reg a_561_10# 0.0017f
C331 a_928_701# vdd 0.13546f
C332 a_1042_224# a_1069_269# 0.00456f
C333 vss a_534_536# 0.0838f
C334 a_461_269# C4_out 0.02344f
C335 a_54_482# a_78_545# 0.00675f
C336 a_377_701# A2_in 0.22518f
C337 a_313_593# CLK 0
C338 a_184_432# vss 0.06451f
C339 a_1011_502# a_934_269# 0.01784f
C340 a_192_485# a_180_396# 0.01875f
C341 a_139_296# vdd 0
C342 vss a_793_10# 0.02386f
C343 a_699_258# a_971_221# 0.00973f
C344 a_824_593# vss 0.06202f
C345 S5 a_741_287# 0.21764f
C346 a_487_701# vss 0.04879f
C347 a_719_10# vdd 0.39474f
C348 a_733_269# a_783_549# 0.03048f
C349 a_210_224# clk_eval0 0.00336f
C350 a_741_287# a_853_287# 0.02106f
C351 a_214_536# a_279_549# 0.09794f
C352 a_73_368# a_125_269# 0.03105f
C353 a_965_287# a_957_269# 0.02312f
C354 a_349_269# vdd 0.2841f
C355 a_1104_390# a_1263_549# 0.03072f
C356 a_534_482# CLK 0.00245f
C357 a_434_292# a_434_224# 0.14545f
C358 a_347_502# a_417_701# 0.0017f
C359 a_930_224# Cin1_node 0.02774f
C360 a_219_368# vss 0.28596f
C361 a_859_296# a_815_368# 0.00647f
C362 a_699_258# a_718_536# 0
C363 B7_in vdd 0.14076f
C364 a_776_396# a_815_368# 0.03243f
C365 a_219_368# a_580_432# 0.07921f
C366 a_719_10# a_737_10# 0.21354f
C367 a_73_368# a_96_368# 0.04268f
C368 a_960_10# CLK 0
C369 a_217_10# a_264_10# 0.1807f
C370 a_718_482# a_801_593# 0
C371 vss a_1038_536# 0.0838f
C372 a_824_593# a_833_593# 0
C373 a_24_593# vdd 0.25496f
C374 vss a_878_536# 0.0838f
C375 a_1073_368# vss 0
C376 a_241_701# a_264_701# 0.04268f
C377 a_743_172# vdd 0
C378 a_534_166# vdd 0.21134f
C379 a_1089_593# a_1065_593# 0.10882f
C380 a_347_502# CLK 0.05605f
C381 a_477_426# a_416_396# 0.01149f
C382 a_733_269# a_815_368# 0.03785f
C383 a_210_292# vdd 0.37459f
C384 vss a_417_10# 0.02386f
C385 a_1191_593# vdd 0.39474f
C386 a_1225_701# a_1216_701# 0
C387 a_971_296# vdd 0
C388 a_322_292# a_237_269# 0.11095f
C389 CLK a_65_368# 0
C390 a_1049_701# vdd 0.24684f
C391 S1_reg vdd 0.13371f
C392 a_1256_593# vss 0.06202f
C393 a_529_701# a_487_701# 0.11161f
C394 a_753_701# A4_in 0.22518f
C395 vdd a_878_166# 0.21134f
C396 a_793_10# a_784_10# 0
C397 vss clk_eval0 0.34857f
C398 a_776_396# Cin1_node 0.32061f
C399 a_133_287# a_98_292# 0.04416f
C400 a_1151_10# CLK 0.13454f
C401 CLK a_120_10# 0
C402 vss a_940_432# 0.06451f
C403 a_401_593# vdd 0.30112f
C404 a_187_502# B1_in 0.09032f
C405 a_357_287# a_349_269# 0.02312f
C406 a_357_287# a_477_224# 0
C407 a_137_593# a_160_593# 0.04268f
C408 a_759_593# a_777_593# 0.21354f
C409 a_945_593# CLK 0
C410 a_1198_482# a_1176_485# 0.00296f
C411 a_113_593# a_54_482# 0
C412 a_1042_224# Cin1_node 0.02774f
C413 a_28_150# C0_in 0
C414 a_420_368# a_326_269# 0
C415 a_737_701# A4_in 0.1855f
C416 S5 a_881_10# 0.1855f
C417 vss a_377_10# 0.06199f
C418 a_584_701# CLK 0
C419 a_1104_10# S6_reg 0.08218f
C420 CLK A0_in 0.0166f
C421 a_608_224# vdd 0.11109f
C422 a_534_166# a_512_116# 0.01142f
C423 a_1209_593# B7_in 0.18456f
C424 S6 a_1063_116# 0
C425 a_1171_502# a_1233_593# 0
C426 a_1007_10# a_1025_10# 0.21354f
C427 a_816_701# CLK 0
C428 a_357_287# a_534_166# 0.2451f
C429 a_54_536# a_32_485# 0.02535f
C430 a_1185_701# a_1169_701# 0.09463f
C431 a_1216_701# a_1151_701# 0.0129f
C432 vdd a_558_545# 0
C433 a_1191_593# a_1209_593# 0.21354f
C434 a_120_701# vss 0.06202f
C435 a_475_221# vss 0.23558f
C436 a_505_701# vdd 0.30112f
C437 vss C8_reg 0.0946f
C438 a_718_482# a_692_150# 0.24921f
C439 a_743_116# a_696_116# 0
C440 a_169_593# CLK 0
C441 a_1187_224# a_1229_224# 0.11161f
C442 a_152_10# CLK 0
C443 a_580_432# a_475_221# 0.05814f
C444 a_741_287# a_815_368# 0
C445 a_1041_10# vdd 0.13526f
C446 a_1069_269# a_1042_292# 0.04292f
C447 a_434_224# a_477_224# 0
C448 a_27_502# a_28_150# 0.01749f
C449 a_1087_368# a_1046_269# 0
C450 a_480_593# vss 0.0646f
C451 vdd a_241_426# 0.18181f
C452 a_487_10# a_529_10# 0.11161f
C453 a_133_287# a_125_269# 0.02312f
C454 a_784_701# vdd 0.13546f
C455 a_73_368# vss 0.06446f
C456 a_1229_224# vdd 0.24684f
C457 a_349_269# a_446_485# 0
C458 S4 a_696_116# 0.01918f
C459 a_98_224# vdd 0.00794f
C460 a_399_116# vss 0
C461 a_529_10# vdd 0.24684f
C462 a_878_166# a_856_116# 0.01142f
C463 a_385_701# vss 0.06446f
C464 a_905_10# CLK 0
C465 a_1047_593# vdd 0.39474f
C466 a_878_482# CLK 0
C467 a_73_10# vdd 0.30112f
C468 a_971_221# vss 0.06206f
C469 a_761_701# vdd 0.24684f
C470 a_374_482# CLK 0
C471 S3 Cin1_node 0
C472 C8_out a_1038_166# 0
C473 a_377_701# a_385_701# 0
C474 a_408_701# a_361_701# 0.1807f
C475 a_129_701# vdd 0.18816f
C476 a_741_287# Cin1_node 0.06094f
C477 a_273_593# B1_in 0.22518f
C478 a_534_482# a_512_485# 0.00296f
C479 a_401_593# a_425_593# 0.10882f
C480 a_31_368# a_65_368# 0.10119f
C481 a_54_482# a_54_536# 0.36178f
C482 a_420_368# vss 0
C483 a_477_368# a_491_368# 0
C484 a_461_269# a_438_269# 0.01006f
C485 a_1185_701# vdd 0.13526f
C486 a_438_269# CLK 0.05047f
C487 a_905_701# vdd 0.24684f
C488 a_824_593# a_759_593# 0.0129f
C489 B6_in CLK 0.01626f
C490 vss a_718_536# 0.0838f
C491 a_1151_10# S7 0.0577f
C492 a_187_502# CLK 0.16536f
C493 a_28_150# CLK 0.01946f
C494 a_1104_390# vss 0.35266f
C495 a_192_116# vdd 0.24882f
C496 S6 a_1016_116# 0.01918f
C497 S1 a_54_113# 0
C498 vss a_343_10# 0.04879f
C499 a_633_116# vss 0.02103f
C500 a_706_224# vdd 0.00794f
C501 S2_reg vdd 0.13371f
C502 a_1038_536# a_1103_549# 0.09794f
C503 vss a_874_116# 0
C504 a_241_10# vdd 0.24684f
C505 a_245_287# a_237_269# 0.02312f
C506 a_322_292# a_54_113# 0.11593f
C507 a_928_701# a_937_701# 0
C508 a_853_287# a_818_292# 0.04416f
C509 a_902_545# vdd 0
C510 a_940_368# a_940_432# 0
C511 a_801_593# CLK 0
C512 B2_in vdd 0.14075f
C513 a_273_701# vss 0.02386f
C514 a_457_593# a_480_593# 0.33767f
C515 a_741_287# a_903_172# 0.00635f
C516 a_507_502# a_534_482# 0.21034f
C517 a_1042_292# Cin1_node 0.11619f
C518 a_27_502# a_95_593# 0.03131f
C519 a_1049_10# CLK 0
C520 S0_reg CLK 0
C521 C4_out vdd 0.4978f
C522 a_851_502# a_902_545# 0
C523 a_73_701# CLK 0.01595f
C524 a_313_593# vdd 0.18816f
C525 CLK a_957_269# 0.00973f
C526 a_95_593# a_129_593# 0.10119f
C527 a_692_150# a_706_292# 0.19701f
C528 a_534_482# a_508_390# 0
C529 a_363_221# a_326_269# 0.01091f
C530 a_180_396# CLK 0.01947f
C531 a_561_593# B3_in 0.22518f
C532 S3_reg vss 0.10125f
C533 a_534_482# vdd 0.64447f
C534 S3 a_559_116# 0
C535 CLK a_753_10# 0
C536 a_780_432# a_815_368# 0.05814f
C537 vss a_1063_116# 0
C538 a_1069_269# a_1046_269# 0.0103f
C539 a_1073_368# a_1087_368# 0
C540 a_160_593# a_54_482# 0
C541 a_214_166# S1 0.10812f
C542 a_322_224# vdd 0.00794f
C543 vss B3_in 0.03994f
C544 a_527_593# a_601_593# 0.16426f
C545 a_545_593# a_569_593# 0.10882f
C546 a_960_10# vdd 0.2529f
C547 a_971_221# a_930_292# 0.19701f
C548 a_245_287# a_352_116# 0.00333f
C549 a_1169_10# a_1216_10# 0.1807f
C550 S1 a_217_10# 0.1855f
C551 a_1011_502# a_1104_701# 0.08218f
C552 a_54_536# clk_eval0 0
C553 a_79_116# a_32_116# 0
C554 a_837_426# a_776_396# 0.01115f
C555 a_1225_701# vss 0.02386f
C556 a_1089_593# a_1081_593# 0
C557 a_965_287# CLK 0
C558 a_347_502# vdd 0.65438f
C559 a_1157_224# C8_out 0.13582f
C560 a_95_593# CLK 0.13352f
C561 a_133_287# vss 0.0432f
C562 a_837_426# a_733_269# 0.00339f
C563 a_1089_593# vss 0.06446f
C564 a_512_116# C4_out 0
C565 a_815_368# a_1046_269# 0.03437f
C566 a_239_116# vss 0
C567 vdd a_65_368# 0.13526f
C568 a_584_701# a_507_502# 0.08218f
C569 a_357_287# C4_out 0.02104f
C570 a_273_593# CLK 0
C571 a_241_368# a_219_368# 0
C572 a_1025_701# A6_in 0.1855f
C573 a_54_113# a_237_269# 0.03806f
C574 a_601_593# CLK 0
C575 a_692_150# CLK 0.13198f
C576 a_401_593# a_417_593# 0.09463f
C577 a_1151_10# vdd 0.39474f
C578 S2 a_377_10# 0.22518f
C579 a_120_10# vdd 0.13546f
C580 a_296_701# vss 0.0646f
C581 a_816_10# CLK 0
C582 a_606_485# a_599_549# 0
C583 a_692_150# a_696_485# 0.01852f
C584 a_945_593# vdd 0.24684f
C585 a_718_482# CLK 0
C586 a_31_368# a_28_150# 0.01586f
C587 a_473_116# C4_out 0
C588 a_780_368# vss 0
C589 vss a_817_116# 0.02103f
C590 a_89_701# a_55_701# 0.10119f
C591 a_584_701# vdd 0.2529f
C592 a_273_10# CLK 0
C593 a_357_287# a_322_224# 0.002f
C594 a_818_292# a_815_368# 0.19701f
C595 a_434_292# vss 0.09001f
C596 a_718_482# a_696_485# 0.00295f
C597 a_1265_593# vss 0.02386f
C598 a_352_485# vdd 0.23388f
C599 a_363_221# vss 0.07457f
C600 A0_in vdd 0.14077f
C601 Cin1_node a_1046_269# 0.00989f
C602 a_344_432# CLK 0
C603 a_477_426# a_491_368# 0
C604 a_420_368# a_420_432# 0
C605 a_816_701# vdd 0.2529f
C606 a_1151_701# vss 0.04879f
C607 a_1047_593# a_1065_593# 0.21354f
C608 a_1221_224# a_1187_224# 0.10119f
C609 a_326_269# a_349_269# 0.29028f
C610 a_363_296# vdd 0
C611 vss a_1016_116# 0.07518f
C612 a_434_224# C4_out 0.002f
C613 a_1110_485# vss 0
C614 S7 a_1225_10# 0
C615 a_1083_221# CLK 0.01491f
C616 a_152_10# vdd 0.2529f
C617 a_928_701# a_863_701# 0.0129f
C618 a_169_593# vdd 0.18816f
C619 a_897_701# a_881_701# 0.09463f
C620 a_878_536# a_943_549# 0.09794f
C621 a_608_224# SIMD_MODE 0.09963f
C622 a_245_287# a_54_113# 0.10265f
C623 a_439_549# a_349_269# 0.03072f
C624 a_440_10# CLK 0
C625 a_708_593# CLK 0
C626 a_1104_390# a_1103_549# 0
C627 a_129_701# a_152_701# 0.33767f
C628 a_1221_224# vdd 0.13526f
C629 a_845_269# a_957_269# 0.29415f
C630 a_199_701# vss 0.04879f
C631 a_425_593# a_347_502# 0
C632 a_399_116# S2 0
C633 a_818_292# Cin1_node 0.11619f
C634 B1_in CLK 0.00982f
C635 a_54_166# a_54_113# 0.24542f
C636 vss A1_in 0.03032f
C637 a_98_292# a_98_224# 0.14545f
C638 a_719_10# a_761_10# 0.11161f
C639 a_856_485# vdd 0.23388f
C640 C0_in CLK 0.0166f
C641 a_1121_593# a_1047_593# 0.16426f
C642 a_1038_482# a_1016_485# 0.00295f
C643 a_784_701# B4_in 0
C644 a_905_10# vdd 0.24684f
C645 a_1038_536# a_934_269# 0.10046f
C646 a_878_482# vdd 0.53453f
C647 C8_out a_1137_116# 0
C648 S7 a_965_287# 0.21763f
C649 a_374_482# vdd 0.53072f
C650 a_851_502# a_856_485# 0.20392f
C651 vss a_558_485# 0
C652 CLK a_408_10# 0
C653 a_50_172# vdd 0
C654 a_1016_368# a_1016_432# 0
C655 a_1073_426# a_1087_368# 0
C656 a_1205_224# C8_out 0.1855f
C657 a_1104_390# a_1087_368# 0.15323f
C658 a_878_482# a_851_502# 0.26048f
C659 a_210_172# a_54_113# 0
C660 vss a_1216_10# 0.06202f
C661 S6 a_1041_10# 0.22518f
C662 a_365_224# a_54_113# 0
C663 a_438_269# vdd 0.38225f
C664 a_210_292# a_210_224# 0.14545f
C665 S2 a_343_10# 0.05769f
C666 a_347_502# a_446_485# 0
C667 vdd a_1034_545# 0
C668 B6_in vdd 0.14075f
C669 a_28_150# vdd 0.71457f
C670 a_1072_701# a_1049_701# 0.04268f
C671 a_361_10# a_408_10# 0.1807f
C672 a_1041_701# vss 0.06199f
C673 a_385_10# a_377_10# 0
C674 a_505_701# a_521_701# 0.09463f
C675 a_361_701# A2_in 0.1855f
C676 a_706_292# CLK 0
C677 a_928_701# vss 0.06202f
C678 a_187_502# vdd 0.6518f
C679 a_1176_485# vdd 0.23388f
C680 a_706_224# a_715_224# 0
C681 a_692_150# a_718_166# 0.02727f
C682 a_125_269# a_241_426# 0.00339f
C683 a_27_502# CLK 0.18936f
C684 a_934_269# a_940_432# 0.00581f
C685 vss a_719_10# 0.04879f
C686 vss a_349_269# 0.24133f
C687 a_818_224# a_861_224# 0
C688 a_801_593# vdd 0.24684f
C689 a_417_593# B2_in 0.22426f
C690 a_965_287# a_1198_166# 0.2451f
C691 a_477_224# vss 0
C692 a_28_150# a_32_116# 0.1924f
C693 a_815_368# a_940_432# 0.07957f
C694 a_125_269# a_98_224# 0.00456f
C695 a_129_593# CLK 0
C696 a_97_701# a_55_701# 0.11161f
C697 a_73_701# vdd 0.30112f
C698 a_527_593# CLK 0.13429f
C699 a_1049_10# vdd 0.24684f
C700 S0_reg vdd 0.13371f
C701 a_903_593# a_945_593# 0.11161f
C702 vdd a_957_269# 0.28146f
C703 vss B7_in 0.03119f
C704 a_1225_10# vdd 0.18816f
C705 a_24_593# vss 0.05401f
C706 a_105_368# CLK 0
C707 a_180_396# vdd 0.64205f
C708 vss a_534_166# 0.02194f
C709 a_699_258# a_706_224# 0.00336f
C710 a_417_701# CLK 0
C711 a_1042_224# C8_out 0.002f
C712 a_534_536# a_599_549# 0.09794f
C713 a_753_10# vdd 0.13526f
C714 a_210_292# vss 0.30303f
C715 a_313_593# a_336_593# 0.33767f
C716 a_257_593# a_187_502# 0.02284f
C717 SIMD_MODE C4_out 0.05775f
C718 a_438_269# a_357_287# 0
C719 a_192_485# vdd 0.23388f
C720 a_1191_593# vss 0.04879f
C721 a_1194_172# vdd 0
C722 vss a_902_485# 0
C723 a_737_701# a_753_701# 0.09463f
C724 a_719_701# a_784_701# 0.0129f
C725 a_344_368# a_344_432# 0
C726 S1_reg vss 0.10125f
C727 a_1049_701# vss 0.06446f
C728 a_461_269# CLK 0
C729 a_417_593# a_347_502# 0.0325f
C730 vss a_878_166# 0.02194f
C731 a_965_287# vdd 0.49325f
C732 a_214_166# a_54_113# 0
C733 a_737_10# a_753_10# 0.09463f
C734 a_31_368# C0_in 0.05769f
C735 a_719_10# a_784_10# 0.0129f
C736 a_719_701# a_761_701# 0.11161f
C737 a_95_593# vdd 0.39474f
C738 a_691_502# a_816_701# 0.08218f
C739 a_401_593# vss 0.08368f
C740 a_54_166# S0 0.10812f
C741 a_1110_485# a_1103_549# 0
C742 a_361_10# CLK 0.01595f
C743 a_718_536# a_783_549# 0.09794f
C744 a_1012_396# a_1176_485# 0.01852f
C745 a_971_221# a_934_269# 0.00974f
C746 a_273_593# vdd 0.13526f
C747 a_322_224# a_331_224# 0
C748 a_545_593# B3_in 0.18456f
C749 a_601_593# vdd 0.18816f
C750 a_255_368# a_241_426# 0
C751 a_971_221# a_815_368# 0
C752 a_608_224# vss 0.02194f
C753 a_1038_482# CLK 0
C754 a_241_10# a_233_10# 0
C755 a_692_150# vdd 0.7932f
C756 a_749_224# a_741_287# 0.0057f
C757 a_438_269# a_434_224# 0.04389f
C758 a_343_10# a_385_10# 0.11161f
C759 a_1252_224# a_1229_224# 0.04268f
C760 a_718_482# vdd 0.51547f
C761 a_816_10# vdd 0.2529f
C762 a_273_10# vdd 0.18816f
C763 a_1012_396# a_957_269# 0.22997f
C764 a_95_593# B0_in 0.05769f
C765 a_863_701# a_905_701# 0.11161f
C766 a_1193_701# a_1151_701# 0.11161f
C767 a_1073_426# a_815_368# 0
C768 a_505_701# vss 0.08368f
C769 a_1104_390# a_815_368# 0.00982f
C770 vss a_1041_10# 0.06199f
C771 a_1176_116# a_1194_116# 0
C772 a_210_224# a_253_224# 0
C773 a_344_432# vdd 0.18936f
C774 a_971_221# Cin1_node 0.07218f
C775 a_1016_485# vdd 0.23388f
C776 a_784_701# vss 0.06202f
C777 B5_in CLK 0.00982f
C778 a_1081_593# a_1047_593# 0.10119f
C779 a_257_593# a_273_593# 0.09463f
C780 a_1229_224# vss 0.06446f
C781 a_1083_221# vdd 0.21653f
C782 a_199_10# a_241_10# 0.11161f
C783 a_28_150# a_184_368# 0
C784 vss a_98_224# 0.17946f
C785 a_939_224# vss 0
C786 vss a_529_10# 0.06446f
C787 a_1046_269# a_1176_432# 0.00581f
C788 a_49_368# a_73_368# 0.10882f
C789 a_31_368# a_105_368# 0.16426f
C790 a_322_224# a_326_269# 0.04389f
C791 a_1151_10# a_1169_10# 0.21354f
C792 S0 a_54_113# 0.21765f
C793 a_1012_396# a_965_287# 0.14703f
C794 vss a_73_10# 0.08368f
C795 vss a_286_485# 0
C796 a_853_287# a_1016_116# 0.00364f
C797 a_440_10# vdd 0.2529f
C798 a_708_593# vdd 0.28878f
C799 a_1047_593# vss 0.04879f
C800 S3 a_416_396# 0
C801 a_761_701# vss 0.06446f
C802 a_361_701# a_385_701# 0.10882f
C803 a_343_701# a_417_701# 0.16426f
C804 a_1065_593# B6_in 0.18516f
C805 a_129_701# vss 0.02386f
C806 B1_in vdd 0.14001f
C807 a_733_269# a_776_396# 0.08671f
C808 a_281_593# a_239_593# 0.11161f
C809 a_633_116# Cin1_node 0
C810 a_1198_482# vdd 0.64447f
C811 a_347_502# a_326_269# 0.01784f
C812 a_1042_292# C8_out 0.04416f
C813 a_1049_10# a_1072_10# 0.04268f
C814 a_1193_10# a_1185_10# 0
C815 a_1007_701# CLK 0.13455f
C816 a_31_368# CLK 0.13424f
C817 C0_in vdd 0.14077f
C818 a_561_701# a_552_701# 0
C819 a_1185_701# vss 0.06199f
C820 a_905_701# vss 0.06446f
C821 vdd a_1016_432# 0.18936f
C822 a_505_701# a_529_701# 0.10882f
C823 vss a_192_116# 0.07518f
C824 a_343_701# CLK 0.13455f
C825 a_233_701# a_199_701# 0.10119f
C826 a_439_549# a_347_502# 0.11139f
C827 vss a_253_224# 0
C828 a_851_502# a_950_485# 0
C829 a_233_701# A1_in 0.22518f
C830 a_845_269# CLK 0.02884f
C831 a_408_10# vdd 0.13546f
C832 S0 a_55_10# 0.05769f
C833 a_1171_502# a_1198_536# 0.05262f
C834 S3 a_505_10# 0.1855f
C835 a_706_224# vss 0.17946f
C836 S2_reg vss 0.10125f
C837 vss a_241_10# 0.06446f
C838 a_239_172# vdd 0
C839 vss B2_in 0.03119f
C840 a_98_292# a_28_150# 0.19701f
C841 a_1051_224# vss 0
C842 a_853_287# a_1034_172# 0
C843 a_383_593# a_448_593# 0.0129f
C844 a_527_593# a_507_502# 0.0154f
C845 a_1169_701# CLK 0.01563f
C846 vss C4_out 0.04355f
C847 a_706_292# vdd 0.37459f
C848 a_141_224# a_54_113# 0
C849 a_257_593# B1_in 0.18487f
C850 a_120_701# a_97_701# 0.04268f
C851 a_55_10# a_89_10# 0.10119f
C852 a_313_593# vss 0.02386f
C853 a_279_549# a_286_485# 0
C854 a_352_485# a_326_269# 0.01852f
C855 a_27_502# vdd 0.56069f
C856 a_1012_396# a_1083_221# 0.00973f
C857 a_960_10# a_937_10# 0.33767f
C858 a_1222_485# a_1104_390# 0
C859 a_98_224# a_107_224# 0
C860 a_129_593# vdd 0.13526f
C861 a_534_482# vss 0.10109f
C862 a_973_224# a_965_287# 0.00569f
C863 a_939_224# a_930_292# 0
C864 a_217_701# CLK 0.01595f
C865 a_527_593# vdd 0.39474f
C866 a_1233_593# a_1256_593# 0.04268f
C867 a_845_269# a_851_368# 0.05129f
C868 a_79_116# vss 0
C869 a_322_292# clk_eval0 0.06234f
C870 a_322_224# vss 0.13434f
C871 a_776_396# a_741_287# 0.15865f
C872 a_98_292# a_180_396# 0.00816f
C873 a_960_10# vss 0.0646f
C874 a_105_368# vdd 0.18816f
C875 a_507_502# CLK 0.14702f
C876 a_73_10# a_97_10# 0.10882f
C877 a_881_10# a_928_10# 0.1807f
C878 a_1012_396# a_1198_482# 0.24921f
C879 a_691_502# a_692_150# 0.01749f
C880 a_1187_224# CLK 0.13454f
C881 a_1016_116# a_934_269# 0.19208f
C882 vss a_78_485# 0
C883 a_417_701# vdd 0.18816f
C884 a_27_502# B0_in 0.01625f
C885 a_347_502# vss 0.11006f
C886 a_1171_502# a_1270_485# 0
C887 a_487_10# CLK 0.13455f
C888 a_491_368# a_416_396# 0.0248f
C889 a_1012_396# a_1016_432# 0.03068f
C890 a_733_269# a_741_287# 0.02312f
C891 a_129_10# a_55_10# 0.16426f
C892 CLK a_508_390# 0.01007f
C893 a_718_482# a_691_502# 0.25786f
C894 a_28_150# a_125_269# 0.45407f
C895 a_129_593# B0_in 0.22518f
C896 CLK vdd 10.4446f
C897 vss a_65_368# 0.06199f
C898 a_461_269# vdd 0.28091f
C899 a_219_368# a_237_269# 0.10187f
C900 a_878_482# a_977_593# 0.0017f
C901 a_699_258# a_957_269# 0.00939f
C902 a_1151_701# A7_in 0.05769f
C903 a_696_485# vdd 0.23388f
C904 a_1151_10# vss 0.04879f
C905 a_169_593# a_192_593# 0.33767f
C906 a_374_482# a_326_269# 0.24921f
C907 a_861_224# vss 0
C908 vss a_120_10# 0.06202f
C909 a_851_502# CLK 0.16536f
C910 a_881_10# a_897_10# 0.09463f
C911 S5 a_878_166# 0.10812f
C912 a_1042_224# a_1042_292# 0.14545f
C913 a_361_10# vdd 0.30112f
C914 a_853_287# a_878_166# 0
C915 a_475_221# a_475_296# 0.00647f
C916 vss a_210_485# 0
C917 a_945_593# vss 0.06446f
C918 a_374_482# a_439_549# 0.0093f
C919 a_737_10# CLK 0.01595f
C920 a_584_701# vss 0.0646f
C921 S0 a_89_10# 0.22518f
C922 a_1007_10# a_1041_10# 0.10119f
C923 a_1038_482# vdd 0.53072f
C924 a_125_269# a_180_396# 0.04674f
C925 a_352_485# vss 0.06455f
C926 vss a_1223_116# 0
C927 vss A0_in 0.03032f
C928 B0_in CLK 0.01007f
C929 a_816_701# vss 0.0646f
C930 clk_eval0 a_237_269# 0.27477f
C931 vdd a_851_368# 0.22829f
C932 a_313_593# a_304_593# 0
C933 a_257_593# CLK 0.01562f
C934 S7 a_1198_166# 0.10788f
C935 a_219_368# a_245_287# 0.12932f
C936 vss a_152_10# 0.0646f
C937 a_827_224# a_741_287# 0
C938 a_692_150# SIMD_MODE 0.17381f
C939 a_169_593# vss 0.02386f
C940 a_718_482# B4_in 0
C941 a_461_269# a_357_287# 0
C942 a_1209_593# CLK 0.0153f
C943 a_624_593# a_534_482# 0.08218f
C944 a_1221_224# vss 0.06199f
C945 a_699_258# a_692_150# 0.01947f
C946 a_1081_701# CLK 0
C947 a_776_396# a_780_432# 0.03102f
C948 B5_in vdd 0.14001f
C949 a_529_10# a_521_10# 0
C950 a_505_10# a_552_10# 0.1807f
C951 a_714_485# vss 0
C952 a_1012_396# CLK 0.0104f
C953 a_1225_593# B7_in 0.22518f
C954 a_1171_502# a_1256_593# 0
C955 a_1248_701# vdd 0.2529f
C956 vss a_856_485# 0.06455f
C957 a_793_593# a_801_593# 0
C958 a_192_485# a_238_485# 0
C959 vss a_905_10# 0.06446f
C960 a_425_593# CLK 0
C961 a_878_482# vss 0.1183f
C962 a_851_502# B5_in 0.09032f
C963 a_374_482# vss 0.11584f
C964 a_1193_701# a_1185_701# 0
C965 a_534_536# a_416_396# 0.10046f
C966 a_1191_593# a_1225_593# 0.10119f
C967 a_313_116# vdd 0.06453f
C968 a_1081_593# B6_in 0.22426f
C969 a_245_287# clk_eval0 0
C970 S7_reg a_1225_10# 0.0017f
C971 a_97_10# a_120_10# 0.04268f
C972 a_1284_224# C8_reg 0.08218f
C973 a_552_701# a_487_701# 0.0129f
C974 a_1007_701# vdd 0.39474f
C975 a_461_269# a_434_224# 0.00456f
C976 S7 vdd 0.50958f
C977 a_31_368# vdd 0.39474f
C978 a_438_269# vss 0.11605f
C979 vdd a_718_166# 0.21134f
C980 a_438_269# a_580_432# 0.00581f
C981 a_868_390# a_851_368# 0.15323f
C982 a_343_701# vdd 0.39474f
C983 vss B6_in 0.03119f
C984 a_761_10# a_753_10# 0
C985 vss a_28_150# 0.08699f
C986 a_187_502# vss 0.11285f
C987 vss a_1176_485# 0.06455f
C988 a_1042_224# a_1046_269# 0.04389f
C989 a_487_701# A3_in 0.05769f
C990 a_27_502# a_152_701# 0.08218f
C991 a_219_368# a_416_396# 0.17614f
C992 a_874_172# vdd 0
C993 a_507_502# a_512_485# 0.20391f
C994 a_699_258# a_708_593# 0.06299f
C995 a_845_269# vdd 0.36329f
C996 a_1198_482# a_1263_549# 0.00993f
C997 a_903_593# CLK 0.13419f
C998 a_255_368# a_180_396# 0.00258f
C999 a_199_701# a_241_701# 0.11161f
C1000 a_801_593# vss 0.06446f
C1001 CLK a_1072_10# 0
C1002 a_512_485# a_508_390# 0
C1003 a_507_502# a_530_545# 0
C1004 a_219_368# a_54_113# 0.23838f
C1005 a_743_172# Cin1_node 0.00638f
C1006 a_937_593# a_945_593# 0
C1007 a_968_593# a_921_593# 0.1807f
C1008 a_1034_116# a_1016_116# 0
C1009 a_715_224# a_706_292# 0
C1010 a_512_485# vdd 0.23388f
C1011 a_73_701# vss 0.08368f
C1012 a_1169_701# vdd 0.30112f
C1013 S0_reg vss 0.10125f
C1014 a_1049_10# vss 0.06446f
C1015 a_133_287# S1 0.21764f
C1016 vdd a_1198_166# 0.21134f
C1017 a_691_502# CLK 0.18936f
C1018 vss a_957_269# 0.05911f
C1019 vss a_1225_10# 0.02386f
C1020 a_239_116# S1 0
C1021 vss a_180_396# 0.17857f
C1022 vdd a_530_545# 0
C1023 a_561_10# CLK 0
C1024 a_344_432# a_326_269# 0.00581f
C1025 a_1171_502# a_1194_545# 0
C1026 a_691_502# a_696_485# 0.20359f
C1027 a_399_172# a_245_287# 0.00635f
C1028 a_1065_593# CLK 0.01595f
C1029 a_219_368# a_272_390# 0.05222f
C1030 a_457_593# a_374_482# 0.0017f
C1031 a_1083_221# a_1083_296# 0.00647f
C1032 vss a_753_10# 0.06199f
C1033 a_692_150# a_747_296# 0.00647f
C1034 a_477_426# a_349_269# 0.00339f
C1035 a_192_485# vss 0.06455f
C1036 a_217_701# vdd 0.30112f
C1037 a_399_116# a_352_116# 0
C1038 a_152_701# CLK 0
C1039 a_187_502# a_238_545# 0
C1040 a_507_502# a_508_390# 0
C1041 a_793_593# a_718_482# 0
C1042 a_699_258# a_706_292# 0.06169f
C1043 a_1007_701# a_1081_701# 0.16426f
C1044 a_507_502# vdd 0.60243f
C1045 clk_eval0 a_54_113# 0.03882f
C1046 a_199_10# a_273_10# 0.16426f
C1047 a_1187_224# vdd 0.39474f
C1048 a_279_549# a_187_502# 0.11139f
C1049 a_937_701# CLK 0
C1050 vss a_965_287# 0.06202f
C1051 a_487_10# vdd 0.39474f
C1052 a_1011_502# a_1038_536# 0.05262f
C1053 a_95_593# vss 0.04879f
C1054 a_1225_10# a_1248_10# 0.33767f
C1055 a_608_224# Cin1_node 0.01775f
C1056 vdd a_508_390# 0.17989f
C1057 a_1063_172# vdd 0
C1058 a_363_221# a_322_292# 0.19701f
C1059 a_1171_502# a_1104_390# 0
C1060 S4 a_817_116# 0.13582f
C1061 a_1121_593# CLK 0
C1062 a_569_593# a_592_593# 0.04268f
C1063 a_417_593# CLK 0
C1064 a_903_593# B5_in 0.05743f
C1065 a_44_593# clk_eval0 0.06299f
C1066 a_530_116# a_512_116# 0
C1067 a_863_10# a_905_10# 0.11161f
C1068 a_273_593# vss 0.06199f
C1069 a_601_593# vss 0.02386f
C1070 a_878_536# a_776_396# 0.10046f
C1071 a_475_221# a_416_396# 0.00973f
C1072 a_692_150# vss 0.07262f
C1073 S3_reg a_584_10# 0.08218f
C1074 a_851_502# vdd 0.6518f
C1075 B4_in CLK 0.01007f
C1076 a_251_296# vdd 0
C1077 a_32_116# vdd 0.24882f
C1078 a_1011_502# a_1062_545# 0
C1079 a_27_502# a_119_549# 0.11139f
C1080 a_336_593# CLK 0
C1081 vss a_816_10# 0.0646f
C1082 a_718_482# vss 0.29655f
C1083 a_475_221# a_54_113# 0.08935f
C1084 vss a_273_10# 0.02386f
C1085 SIMD_MODE CLK 0.61904f
C1086 a_1012_396# a_1198_166# 0.02727f
C1087 a_1038_166# a_1016_116# 0.01142f
C1088 a_737_10# vdd 0.30112f
C1089 a_861_224# a_853_287# 0.00569f
C1090 a_827_224# a_818_292# 0
C1091 a_930_292# a_957_269# 0.04292f
C1092 S1_reg a_296_10# 0.08218f
C1093 a_1121_593# a_1038_482# 0.0017f
C1094 a_741_287# a_818_292# 0
C1095 a_874_545# vdd 0
C1096 a_699_258# CLK 0.0406f
C1097 B0_in vdd 0.14004f
C1098 a_1042_292# a_1046_269# 0.10207f
C1099 a_434_292# a_443_224# 0
C1100 a_347_502# a_440_701# 0.08218f
C1101 a_344_432# vss 0.06451f
C1102 a_845_269# a_818_224# 0.00456f
C1103 a_420_432# a_438_269# 0.05814f
C1104 a_699_258# a_696_485# 0.00144f
C1105 a_851_502# a_874_545# 0
C1106 a_105_368# a_96_368# 0
C1107 S6 CLK 0.01041f
C1108 a_718_482# a_833_593# 0.00197f
C1109 a_1185_701# A7_in 0.22518f
C1110 a_257_593# vdd 0.30112f
C1111 a_965_287# a_1223_172# 0.00635f
C1112 vss a_1016_485# 0.06455f
C1113 a_241_10# a_264_10# 0.04268f
C1114 CLK a_1169_10# 0.01563f
C1115 a_125_269# CLK 0.2198f
C1116 a_1083_221# vss 0.0477f
C1117 a_512_116# vdd 0.24882f
C1118 a_273_701# a_264_701# 0
C1119 a_521_701# CLK 0
C1120 a_1225_701# a_1171_502# 0.0017f
C1121 a_357_287# vdd 0.45187f
C1122 vss a_440_10# 0.0646f
C1123 a_708_593# vss 0.08549f
C1124 a_1209_593# vdd 0.30112f
C1125 a_434_292# a_237_269# 0.11095f
C1126 a_965_287# a_930_292# 0.04416f
C1127 a_868_390# vdd 0.19821f
C1128 a_214_536# a_214_482# 0.36178f
C1129 a_363_221# a_237_269# 0.00947f
C1130 CLK a_96_368# 0
C1131 vss B1_in 0.03994f
C1132 a_971_221# a_930_224# 0.00336f
C1133 a_1081_701# vdd 0.18816f
C1134 a_1198_482# vss 0.10109f
C1135 vdd a_856_116# 0.24882f
C1136 a_1012_396# vdd 0.6662f
C1137 a_561_701# a_487_701# 0.16426f
C1138 a_95_593# a_113_593# 0.21354f
C1139 vss C0_in 0.03032f
C1140 a_706_224# Cin1_node 0.02774f
C1141 vss a_950_485# 0
C1142 a_473_116# vdd 0.06453f
C1143 a_1083_296# CLK 0
C1144 a_322_292# a_349_269# 0.04292f
C1145 a_425_593# vdd 0.24684f
C1146 a_54_536# a_28_150# 0.10046f
C1147 vss a_1016_432# 0.06451f
C1148 CLK a_233_10# 0
C1149 a_137_593# a_54_482# 0
C1150 a_759_593# a_801_593# 0.11161f
C1151 a_169_593# a_160_593# 0
C1152 a_977_593# CLK 0
C1153 a_326_269# CLK 0.13801f
C1154 vss a_408_10# 0.06202f
C1155 a_1103_549# a_957_269# 0.03048f
C1156 a_719_701# CLK 0.13455f
C1157 Cin1_node C4_out 0.06378f
C1158 S4 a_719_10# 0.05769f
C1159 a_434_224# vdd 0.00794f
C1160 a_601_593# a_624_593# 0.33767f
C1161 a_1072_701# CLK 0
C1162 a_357_287# a_512_116# 0.00333f
C1163 vss a_706_292# 0.30303f
C1164 a_1007_10# a_1049_10# 0.11161f
C1165 a_818_224# vdd 0.00794f
C1166 a_863_701# CLK 0.13455f
C1167 a_552_701# B3_in 0
C1168 a_1216_701# a_1169_701# 0.1807f
C1169 a_793_593# CLK 0
C1170 a_903_593# vdd 0.39474f
C1171 a_27_502# vss 0.12047f
C1172 a_761_10# CLK 0
C1173 a_1011_502# a_1104_390# 0
C1174 a_1191_593# a_1233_593# 0.11161f
C1175 a_192_593# CLK 0
C1176 a_747_296# CLK 0
C1177 a_199_10# CLK 0.13455f
C1178 a_718_482# a_742_545# 0.00675f
C1179 a_527_593# a_561_593# 0.10119f
C1180 a_957_269# a_1087_368# 0.00473f
C1181 a_1072_10# vdd 0.13546f
C1182 a_1187_224# a_1261_224# 0.16426f
C1183 a_129_593# vss 0.06199f
C1184 a_851_502# a_903_593# 0.02087f
C1185 a_370_116# vss 0
C1186 a_527_593# vss 0.04879f
C1187 a_255_368# CLK 0
C1188 a_487_10# a_561_10# 0.16426f
C1189 S4_reg a_793_10# 0.0017f
C1190 a_691_502# vdd 0.56069f
C1191 a_105_368# vss 0.02386f
C1192 a_1261_224# vdd 0.18816f
C1193 a_699_258# a_845_269# 0.27426f
C1194 S7 a_1169_10# 0.18551f
C1195 a_417_701# vss 0.02386f
C1196 a_561_10# vdd 0.18816f
C1197 a_742_485# a_696_485# 0
C1198 a_1081_593# CLK 0
C1199 a_937_10# CLK 0
C1200 a_31_368# a_125_269# 0.01007f
C1201 a_1065_593# vdd 0.30112f
C1202 a_133_287# a_54_113# 0.19603f
C1203 a_561_593# CLK 0
C1204 a_349_269# a_237_269# 0.12067f
C1205 a_408_701# a_385_701# 0.04268f
C1206 a_152_701# vdd 0.2529f
C1207 a_878_482# a_943_549# 0.0093f
C1208 a_357_287# a_434_224# 0
C1209 a_861_224# Cin1_node 0
C1210 vss CLK 0.68279f
C1211 a_54_482# a_32_485# 0.00295f
C1212 a_461_269# vss 0.05776f
C1213 a_534_482# a_599_549# 0.00993f
C1214 a_31_368# a_96_368# 0.0129f
C1215 a_49_368# a_65_368# 0.09463f
C1216 a_580_432# CLK 0
C1217 a_1216_701# vdd 0.13546f
C1218 a_718_482# a_759_593# 0
C1219 a_824_593# a_777_593# 0.1807f
C1220 a_434_292# a_416_396# 0
C1221 a_1016_368# vss 0
C1222 vss a_696_485# 0.06455f
C1223 a_199_701# a_264_701# 0.0129f
C1224 a_937_701# vdd 0.18816f
C1225 a_398_485# a_349_269# 0
C1226 a_374_166# vdd 0.21134f
C1227 a_89_701# A0_in 0.22518f
C1228 a_377_701# CLK 0
C1229 a_98_292# vdd 0.37459f
C1230 vss a_361_10# 0.08368f
C1231 a_1121_593# vdd 0.18816f
C1232 a_417_593# vdd 0.13526f
C1233 a_851_502# a_937_701# 0.0017f
C1234 a_853_287# a_965_287# 0.12465f
C1235 a_210_292# a_237_269# 0.04292f
C1236 a_434_292# a_54_113# 0.11619f
C1237 a_833_593# CLK 0
C1238 a_363_221# a_54_113# 0.12491f
C1239 a_903_116# a_856_116# 0
C1240 a_1011_502# a_1089_593# 0
C1241 a_1038_482# vss 0.11584f
C1242 a_133_287# a_214_166# 0.2451f
C1243 a_210_116# a_192_116# 0
C1244 S7 a_1297_116# 0.13582f
C1245 B4_in vdd 0.14004f
C1246 a_1081_10# CLK 0
C1247 a_1041_701# a_1025_701# 0.09463f
C1248 a_336_593# vdd 0.2529f
C1249 a_1263_549# vdd 0.4455f
C1250 a_1041_701# A6_in 0.22518f
C1251 vss a_851_368# 0.13583f
C1252 a_1072_701# a_1007_701# 0.0129f
C1253 a_113_593# a_129_593# 0.09463f
C1254 a_95_593# a_160_593# 0.0129f
C1255 SIMD_MODE vdd 0.30383f
C1256 a_50_545# clk_eval0 0
C1257 a_1171_502# B7_in 0.0985f
C1258 a_529_701# CLK 0
C1259 a_699_258# vdd 0.91991f
C1260 S3 a_633_116# 0.13582f
C1261 S7 S7_reg 0
C1262 CLK a_784_10# 0
C1263 a_1073_368# a_1046_269# 0
C1264 a_153_116# vdd 0.06453f
C1265 a_192_116# S1 0.01918f
C1266 CLK A5_in 0.0166f
C1267 a_457_593# CLK 0
C1268 a_1171_502# a_1191_593# 0.01541f
C1269 S6 vdd 0.32382f
C1270 vss B5_in 0.03994f
C1271 a_1169_10# vdd 0.30112f
C1272 a_245_287# a_210_292# 0.04416f
C1273 a_32_485# clk_eval0 0.00144f
C1274 a_125_269# vdd 0.29738f
C1275 a_930_292# CLK 0
C1276 a_934_269# a_957_269# 0.01945f
C1277 a_1011_502# a_1110_485# 0
C1278 a_1248_701# vss 0.0646f
C1279 a_521_701# vdd 0.13526f
C1280 a_97_10# CLK 0
C1281 a_113_593# CLK 0.01595f
C1282 a_957_269# a_815_368# 0.01971f
C1283 a_119_549# vdd 0.4455f
C1284 a_313_116# vss 0.02103f
C1285 vdd a_96_368# 0.13546f
C1286 a_304_593# CLK 0
C1287 a_624_593# CLK 0
C1288 a_1007_701# vss 0.04879f
C1289 a_1025_701# a_1049_701# 0.10882f
C1290 S7 vss 0.06725f
C1291 a_31_368# vss 0.04879f
C1292 vss a_718_166# 0.02194f
C1293 a_349_269# a_416_396# 0.02178f
C1294 a_425_593# a_417_593# 0
C1295 a_233_10# vdd 0.13526f
C1296 a_219_368# a_184_432# 0.05814f
C1297 a_1083_296# vdd 0
C1298 a_343_701# vss 0.04879f
C1299 a_326_269# vdd 0.81494f
C1300 a_863_10# CLK 0.13455f
C1301 a_977_593# vdd 0.18816f
C1302 a_784_701# a_793_701# 0
C1303 a_965_287# a_934_269# 0.04776f
C1304 a_49_368# a_28_150# 0.01554f
C1305 a_937_593# CLK 0
C1306 a_530_172# C4_out 0
C1307 a_89_701# a_73_701# 0.09463f
C1308 a_845_269# vss 0.19963f
C1309 a_120_701# a_55_701# 0.0129f
C1310 a_27_502# a_54_536# 0.05261f
C1311 a_719_701# vdd 0.39474f
C1312 a_322_292# a_322_224# 0.14545f
C1313 a_477_224# a_54_113# 0
C1314 a_349_269# a_54_113# 0.01937f
C1315 a_377_701# a_343_701# 0.10119f
C1316 a_718_482# a_783_549# 0.0093f
C1317 Cin1_node a_957_269# 0.00939f
C1318 a_383_593# a_401_593# 0.21354f
C1319 a_439_549# vdd 0.4455f
C1320 a_344_368# vss 0
C1321 a_1297_116# vdd 0.06453f
C1322 a_534_166# a_416_396# 0.02727f
C1323 a_420_432# CLK 0
C1324 a_1072_701# vdd 0.13546f
C1325 a_1169_701# vss 0.08368f
C1326 vss a_512_485# 0.06455f
C1327 a_863_701# vdd 0.39474f
C1328 a_1252_224# a_1187_224# 0.0129f
C1329 vss a_1198_166# 0.02194f
C1330 a_1194_485# vss 0
C1331 a_761_10# vdd 0.24684f
C1332 a_210_224# vdd 0.00794f
C1333 a_370_116# S2 0
C1334 a_793_593# vdd 0.13526f
C1335 a_530_116# vss 0
C1336 S7 a_1248_10# 0
C1337 S7_reg vdd 0.13371f
C1338 a_747_296# vdd 0
C1339 a_928_701# a_881_701# 0.1807f
C1340 a_192_593# vdd 0.2529f
C1341 a_199_10# vdd 0.39474f
C1342 a_897_701# a_905_701# 0
C1343 a_210_292# a_54_113# 0.12871f
C1344 a_1069_269# a_1083_221# 0.14108f
C1345 a_1222_485# a_1176_485# 0
C1346 a_759_593# CLK 0.13352f
C1347 a_1104_390# a_1198_536# 0
C1348 a_1252_224# vdd 0.13546f
C1349 a_24_593# a_44_593# 0.03214f
C1350 a_965_287# Cin1_node 0.05086f
C1351 a_217_701# vss 0.08368f
C1352 a_255_368# vdd 0.22829f
C1353 a_133_287# a_141_224# 0.00569f
C1354 a_737_10# a_761_10# 0.10882f
C1355 a_691_502# a_790_485# 0
C1356 a_1007_10# CLK 0.13455f
C1357 a_219_368# clk_eval0 0.01491f
C1358 a_699_258# a_818_224# 0.00336f
C1359 a_273_10# a_264_10# 0
C1360 a_357_287# a_326_269# 0.02013f
C1361 a_507_502# vss 0.1128f
C1362 a_1038_482# a_1103_549# 0.0093f
C1363 a_1187_224# vss 0.04879f
C1364 a_943_549# a_950_485# 0
C1365 a_1016_485# a_934_269# 0.01852f
C1366 a_937_10# vdd 0.18816f
C1367 vss a_487_10# 0.04879f
C1368 a_691_502# B4_in 0.01625f
C1369 a_1081_593# vdd 0.13526f
C1370 S2 CLK 0.01041f
C1371 a_561_593# vdd 0.13526f
C1372 a_692_150# Cin1_node 0.16669f
C1373 vss a_508_390# 0.24886f
C1374 CLK a_521_10# 0
C1375 a_79_172# vdd 0
C1376 a_937_593# B5_in 0.22518f
C1377 a_1265_593# a_1288_593# 0.33767f
C1378 a_1104_390# a_1046_269# 0.0307f
C1379 a_527_593# a_545_593# 0.21354f
C1380 vss vdd 0.79021f
C1381 a_322_224# a_237_269# 0.00123f
C1382 a_845_269# a_930_292# 0.11095f
C1383 a_691_502# a_699_258# 0.13312f
C1384 a_580_432# vdd 0.18936f
C1385 S2 a_361_10# 0.1855f
C1386 a_245_287# a_253_224# 0.00569f
C1387 a_210_292# a_219_224# 0
C1388 a_505_701# a_552_701# 0.1807f
C1389 S5 CLK 0.01041f
C1390 a_1072_701# a_1081_701# 0
C1391 a_78_545# vdd 0
C1392 a_385_10# a_408_10# 0.04268f
C1393 a_377_701# vdd 0.13526f
C1394 a_851_502# vss 0.11285f
C1395 a_853_287# CLK 0
C1396 vss a_32_116# 0.07518f
C1397 a_706_224# a_749_224# 0
C1398 a_233_701# CLK 0
C1399 a_934_269# a_1016_432# 0.06253f
C1400 a_105_368# a_128_368# 0.33767f
C1401 a_505_701# A3_in 0.1855f
C1402 vss a_737_10# 0.08368f
C1403 a_1104_390# a_1270_485# 0
C1404 a_960_10# S5_reg 0.08218f
C1405 a_815_368# a_1016_432# 0
C1406 a_833_593# vdd 0.18816f
C1407 a_1089_593# a_1112_593# 0.04268f
C1408 a_417_701# a_440_701# 0.33767f
C1409 a_1083_221# Cin1_node 0.07218f
C1410 a_160_593# CLK 0
C1411 a_776_396# a_878_166# 0.02727f
C1412 a_545_593# CLK 0.01562f
C1413 vss B0_in 0.03994f
C1414 a_97_701# a_73_701# 0.10882f
C1415 a_1081_10# vdd 0.18816f
C1416 a_1151_10# a_1185_10# 0.10119f
C1417 a_903_593# a_977_593# 0.16426f
C1418 a_1248_10# vdd 0.2529f
C1419 a_128_368# CLK 0
C1420 a_257_593# vss 0.08368f
C1421 a_98_224# a_54_113# 0.02774f
C1422 a_383_593# B2_in 0.05735f
C1423 a_238_545# vdd 0
C1424 vss a_714_116# 0
C1425 a_580_368# vss 0
C1426 a_440_701# CLK 0
C1427 vss a_512_116# 0.07518f
C1428 a_529_701# vdd 0.24684f
C1429 a_439_549# a_446_485# 0
C1430 a_580_432# a_580_368# 0
C1431 a_1205_224# a_1229_224# 0.10882f
C1432 a_272_390# a_241_426# 0.00719f
C1433 a_784_10# vdd 0.13546f
C1434 a_357_287# vss 0.33167f
C1435 a_1209_593# vss 0.08368f
C1436 a_279_549# vdd 0.4455f
C1437 a_930_224# a_939_224# 0
C1438 A5_in vdd 0.14077f
C1439 a_737_701# a_784_701# 0.1807f
C1440 a_457_593# vdd 0.18816f
C1441 a_1223_172# vdd 0
C1442 a_761_701# a_753_701# 0
C1443 a_780_368# a_780_432# 0
C1444 a_505_10# a_529_10# 0.10882f
C1445 vss a_868_390# 0.02795f
C1446 a_98_292# a_125_269# 0.04292f
C1447 a_273_10# a_296_10# 0.33767f
C1448 a_1081_701# vss 0.02386f
C1449 vss a_856_116# 0.07518f
C1450 a_1012_396# vss 0.12496f
C1451 a_930_292# vdd 0.37459f
C1452 a_1069_269# CLK 0.00973f
C1453 a_473_116# vss 0.02103f
C1454 a_192_116# a_54_113# 0
C1455 a_737_10# a_784_10# 0.1807f
C1456 a_49_368# C0_in 0.1855f
C1457 a_425_593# vss 0.06446f
C1458 a_253_224# a_54_113# 0
C1459 a_113_593# vdd 0.30112f
C1460 a_737_701# a_761_701# 0.10882f
C1461 a_793_701# a_816_701# 0.33767f
C1462 a_97_10# vdd 0.24684f
C1463 a_385_10# CLK 0
C1464 a_374_536# a_349_269# 0
C1465 a_352_485# a_398_485# 0
C1466 S6_reg CLK 0
C1467 S3 a_534_166# 0.10812f
C1468 a_1104_390# a_1038_536# 0
C1469 a_73_10# a_55_10# 0.21354f
C1470 C4_out a_416_396# 0.08228f
C1471 a_1011_502# a_1047_593# 0.01029f
C1472 a_706_292# Cin1_node 0.11619f
C1473 a_304_593# vdd 0.13546f
C1474 a_383_593# a_347_502# 0.01029f
C1475 a_322_224# a_365_224# 0
C1476 a_326_269# a_374_166# 0.02728f
C1477 a_624_593# vdd 0.2529f
C1478 a_971_221# a_940_432# 0.05815f
C1479 a_434_224# vss 0.13434f
C1480 a_742_545# vdd 0
C1481 CLK a_934_269# 0.01962f
C1482 a_343_10# a_417_10# 0.16426f
C1483 a_361_10# a_385_10# 0.10882f
C1484 C4_out a_54_113# 0.0512f
C1485 a_1252_224# a_1261_224# 0
C1486 a_534_482# a_416_396# 0.24921f
C1487 a_818_224# vss 0.17946f
C1488 a_863_10# vdd 0.39474f
C1489 CLK a_815_368# 0.01491f
C1490 a_937_593# vdd 0.13526f
C1491 a_1016_368# a_934_269# 0
C1492 a_741_287# a_878_166# 0.2451f
C1493 a_113_593# B0_in 0.1855f
C1494 a_903_593# vss 0.04879f
C1495 CLK a_264_10# 0
C1496 a_863_701# a_937_701# 0.16426f
C1497 a_881_701# a_905_701# 0.10882f
C1498 vss a_903_116# 0
C1499 vss a_446_485# 0
C1500 a_1193_701# a_1169_701# 0.10882f
C1501 a_214_166# a_192_116# 0.01142f
C1502 a_1176_116# a_1223_116# 0
C1503 a_853_287# a_874_172# 0
C1504 vss a_1072_10# 0.06202f
C1505 a_845_269# a_853_287# 0.02312f
C1506 a_322_224# a_54_113# 0.02774f
C1507 S4 a_753_10# 0.22518f
C1508 a_420_432# vdd 0.18936f
C1509 vss a_184_368# 0
C1510 a_1038_482# a_934_269# 0.24921f
C1511 a_343_10# a_377_10# 0.10119f
C1512 a_438_269# a_237_269# 0.05363f
C1513 a_1103_549# vdd 0.4455f
C1514 a_1081_593# a_1065_593# 0.09463f
C1515 a_691_502# vss 0.12047f
C1516 a_1261_224# vss 0.02386f
C1517 a_119_549# a_125_269# 0.03048f
C1518 a_257_593# a_304_593# 0.1807f
C1519 a_217_10# a_241_10# 0.10882f
C1520 a_89_701# CLK 0
C1521 a_973_224# vss 0
C1522 vss a_561_10# 0.02386f
C1523 Cin1_node CLK 0.50403f
C1524 a_1065_593# vss 0.08368f
C1525 vss a_370_485# 0
C1526 a_759_593# vdd 0.39474f
C1527 a_793_593# B4_in 0.22518f
C1528 a_1042_224# a_1051_224# 0
C1529 a_733_269# a_706_224# 0.00456f
C1530 a_152_701# vss 0.0646f
C1531 a_347_502# a_398_545# 0
C1532 a_1081_10# a_1072_10# 0
C1533 a_1007_10# vdd 0.39474f
C1534 a_54_536# vdd 0.21367f
C1535 a_313_593# a_239_593# 0.16426f
C1536 S0 a_73_10# 0.1855f
C1537 a_1193_10# a_1216_10# 0.04268f
C1538 a_487_10# a_521_10# 0.10119f
C1539 a_49_368# CLK 0.01595f
C1540 a_1216_701# vss 0.06202f
C1541 a_937_701# vss 0.02386f
C1542 a_233_701# a_217_701# 0.09463f
C1543 a_361_701# CLK 0.01595f
C1544 a_1193_701# vdd 0.24684f
C1545 vdd a_1087_368# 0.22829f
C1546 vss a_374_166# 0.02194f
C1547 S2 vdd 0.32382f
C1548 a_1221_224# C8_out 0.22518f
C1549 a_98_292# vss 0.30303f
C1550 a_521_10# vdd 0.13526f
C1551 a_1121_593# vss 0.02386f
C1552 a_1171_502# a_1176_485# 0.20391f
C1553 a_417_593# vss 0.06199f
C1554 a_715_224# vss 0
C1555 vss a_790_485# 0
C1556 a_133_287# clk_eval0 0
C1557 a_1069_269# a_845_269# 0.12236f
C1558 CLK A4_in 0.0166f
C1559 a_853_287# a_1063_172# 0.00636f
C1560 a_477_426# CLK 0
C1561 a_1085_224# vss 0
C1562 a_73_10# a_89_10# 0.09463f
C1563 S5 vdd 0.32382f
C1564 a_401_593# a_448_593# 0.1807f
C1565 a_853_287# vdd 0.78181f
C1566 vss B4_in 0.03994f
C1567 a_545_593# a_507_502# 0.03137f
C1568 a_54_166# a_28_150# 0.02728f
C1569 a_336_593# vss 0.0646f
C1570 vss a_1263_549# 0.07477f
C1571 a_233_701# vdd 0.13526f
C1572 a_55_10# a_120_10# 0.0129f
C1573 a_296_10# CLK 0
C1574 vss SIMD_MODE 0.03107f
C1575 a_1104_390# a_1073_426# 0.00706f
C1576 a_845_269# a_934_269# 0.04821f
C1577 a_699_258# vss 0.54513f
C1578 a_98_224# a_141_224# 0
C1579 a_160_593# vdd 0.13546f
C1580 a_153_116# vss 0.02103f
C1581 a_845_269# a_815_368# 0.18099f
C1582 a_241_701# CLK 0
C1583 a_434_292# clk_eval0 0.06169f
C1584 a_1265_593# a_1256_593# 0
C1585 a_837_368# a_851_368# 0
C1586 a_545_593# vdd 0.30112f
C1587 a_331_224# vss 0
C1588 a_706_224# a_741_287# 0.002f
C1589 a_937_593# a_903_593# 0.10119f
C1590 a_199_10# a_233_10# 0.10119f
C1591 a_363_221# clk_eval0 0.01491f
C1592 a_1221_224# a_1205_224# 0.09463f
C1593 S6 vss 0.21356f
C1594 a_128_368# vdd 0.2529f
C1595 vss a_1169_10# 0.08368f
C1596 a_1222_545# a_1198_482# 0.00678f
C1597 a_905_10# a_928_10# 0.04268f
C1598 a_79_116# S0 0
C1599 S3 C4_out 0
C1600 a_440_701# vdd 0.2529f
C1601 a_1083_221# a_1176_432# 0.05814f
C1602 vss a_125_269# 0.18566f
C1603 a_521_701# vss 0.06199f
C1604 a_438_269# a_416_396# 0.03513f
C1605 a_1012_396# a_1087_368# 0.02933f
C1606 Cin1_node a_718_166# 0.24542f
C1607 a_473_116# S2 0.13582f
C1608 a_119_549# vss 0.07477f
C1609 a_187_502# a_210_545# 0
C1610 vss a_96_368# 0.06202f
C1611 a_98_292# a_107_224# 0
C1612 a_97_701# CLK 0
C1613 a_719_10# a_793_10# 0.16426f
C1614 a_845_269# Cin1_node 0.02816f
C1615 a_438_269# a_54_113# 0.01987f
C1616 a_878_482# a_1000_593# 0.08218f
C1617 a_1169_701# A7_in 0.1855f
C1618 a_943_549# vdd 0.4455f
C1619 a_1069_269# vdd 0.16537f
C1620 a_1176_116# a_965_287# 0.00333f
C1621 a_374_482# a_398_545# 0.00675f
C1622 a_783_549# vdd 0.4455f
C1623 a_475_221# a_434_292# 0.19701f
C1624 a_28_150# a_54_113# 0.13639f
C1625 S5 a_856_116# 0.01918f
C1626 a_905_10# a_897_10# 0
C1627 vss a_233_10# 0.06199f
C1628 a_1051_224# a_1042_292# 0
C1629 a_31_368# a_49_368# 0.21354f
C1630 S6_reg vdd 0.13371f
C1631 vss a_326_269# 0.05017f
C1632 a_851_502# a_943_549# 0.11139f
C1633 a_385_10# vdd 0.24684f
C1634 a_977_593# vss 0.02386f
C1635 a_853_287# a_856_116# 0
C1636 vss a_238_485# 0
C1637 a_219_368# a_349_269# 0.12027f
C1638 a_719_701# vss 0.04879f
C1639 a_1047_593# a_1112_593# 0.0129f
C1640 a_343_701# a_361_701# 0.21354f
C1641 a_965_287# C8_out 0.11758f
C1642 a_1007_10# a_1072_10# 0.0129f
C1643 a_1025_10# a_1041_10# 0.09463f
C1644 a_1225_593# vdd 0.13526f
C1645 a_691_502# a_759_593# 0.03131f
C1646 a_439_549# vss 0.07477f
C1647 vss a_1297_116# 0.02103f
C1648 a_529_701# a_521_701# 0
C1649 vdd a_934_269# 0.72002f
C1650 a_856_485# a_776_396# 0.01852f
C1651 a_699_258# a_930_292# 0.06169f
C1652 a_1072_701# vss 0.06202f
C1653 vdd a_815_368# 0.92627f
C1654 a_863_701# vss 0.04879f
C1655 a_692_150# a_696_116# 0.19208f
C1656 a_878_482# a_776_396# 0.24921f
C1657 a_1011_502# a_1034_545# 0
C1658 a_1011_502# B6_in 0.09965f
C1659 a_374_536# a_347_502# 0.05262f
C1660 a_313_593# a_214_482# 0.0017f
C1661 vss a_210_224# 0.17946f
C1662 a_180_396# a_54_113# 0.02014f
C1663 vss a_761_10# 0.06446f
C1664 S7_reg vss 0.10125f
C1665 a_793_593# vss 0.06199f
C1666 S1 CLK 0.01041f
C1667 a_264_10# vdd 0.13546f
C1668 a_930_224# a_957_269# 0.00456f
C1669 a_192_593# vss 0.0646f
C1670 a_219_368# a_210_292# 0.19701f
C1671 vss a_199_10# 0.04879f
C1672 a_139_296# clk_eval0 0
C1673 a_818_224# a_853_287# 0.002f
C1674 a_861_224# a_741_287# 0
C1675 S5 a_903_116# 0
C1676 a_349_269# clk_eval0 0.00973f
C1677 A7_in vdd 0.15016f
C1678 a_1252_224# vss 0.06202f
C1679 a_129_701# a_55_701# 0.16426f
C1680 a_921_593# a_945_593# 0.10882f
C1681 a_255_368# vss 0.13583f
C1682 a_461_269# a_475_296# 0
C1683 a_187_502# a_239_593# 0.02087f
C1684 a_1104_701# CLK 0
C1685 a_943_549# a_868_390# 0.03048f
C1686 a_529_10# a_552_10# 0.04268f
C1687 a_180_396# a_272_390# 0.01087f
C1688 a_742_485# vss 0
C1689 S4 CLK 0.01041f
C1690 a_273_701# a_296_701# 0.33767f
C1691 a_561_701# a_584_701# 0.33767f
C1692 a_714_172# vdd 0
C1693 a_1171_502# a_1198_482# 0.21034f
C1694 a_89_701# vdd 0.13526f
C1695 Cin1_node vdd 0.81114f
C1696 vss a_937_10# 0.02386f
C1697 a_1012_396# a_1069_269# 0.09759f
C1698 a_1110_485# a_1104_390# 0
C1699 a_1081_593# vss 0.06199f
C1700 a_561_593# vss 0.06199f
C1701 a_1193_701# a_1216_701# 0.04268f
C1702 a_374_536# a_352_485# 0.02535f
C1703 a_370_172# vdd 0
C1704 a_1191_593# a_1256_593# 0.0129f
C1705 a_1209_593# a_1225_593# 0.09463f
C1706 a_930_224# a_965_287# 0.002f
C1707 a_180_396# a_214_166# 0.02727f
C1708 a_837_426# a_851_368# 0
C1709 S7_reg a_1248_10# 0.08218f
C1710 a_210_292# clk_eval0 0.06234f
C1711 a_374_166# S2 0.10812f
C1712 a_129_10# a_120_10# 0
C1713 a_1083_221# C8_out 0.12932f
C1714 a_759_593# B4_in 0.05769f
C1715 a_868_390# a_934_269# 0.10139f
C1716 a_580_432# vss 0.06451f
C1717 a_49_368# vdd 0.30112f
C1718 a_863_701# A5_in 0.05769f
C1719 a_505_701# a_487_701# 0.21354f
C1720 a_868_390# a_815_368# 0.09367f
C1721 a_761_10# a_784_10# 0.04268f
C1722 a_361_701# vdd 0.30112f
C1723 a_1012_396# a_934_269# 0.13859f
C1724 a_377_701# vss 0.06199f
C1725 a_264_701# B1_in 0
C1726 a_903_172# vdd 0
C1727 a_507_502# a_599_549# 0.11139f
C1728 a_1012_396# a_815_368# 0.23921f
C1729 a_477_426# a_508_390# 0.00719f
C1730 a_199_701# a_273_701# 0.16426f
C1731 a_217_701# a_241_701# 0.10882f
C1732 a_833_593# vss 0.02386f
C1733 a_28_150# S0 0
C1734 A4_in vdd 0.14077f
C1735 a_599_549# a_508_390# 0.03072f
C1736 a_477_426# vdd 0.18181f
C1737 a_461_269# a_237_269# 0.10089f
C1738 a_968_593# a_945_593# 0.04268f
C1739 CLK a_237_269# 0
C1740 a_1063_116# a_1016_116# 0
C1741 a_1081_10# vss 0.02386f
C1742 a_599_549# vdd 0.4455f
C1743 vss a_1248_10# 0.0646f
C1744 a_1007_10# S6 0.05769f
C1745 a_897_701# CLK 0
C1746 a_129_10# a_152_10# 0.33767f
C1747 a_313_116# S1 0.13582f
C1748 a_793_701# CLK 0
C1749 a_296_10# vdd 0.2529f
C1750 a_370_116# a_352_116# 0
C1751 a_1225_701# a_1151_701# 0.16426f
C1752 a_32_485# a_78_485# 0
C1753 a_420_432# a_326_269# 0.06253f
C1754 a_691_502# a_783_549# 0.11139f
C1755 a_374_482# a_374_536# 0.36178f
C1756 a_584_10# CLK 0
C1757 S5_reg CLK 0
C1758 a_529_701# vss 0.06446f
C1759 a_239_593# a_273_593# 0.10119f
C1760 a_818_224# a_815_368# 0.00336f
C1761 vss a_784_10# 0.06202f
C1762 a_241_701# vdd 0.24684f
C1763 a_692_150# a_776_396# 0.08771f
C1764 vss A5_in 0.03032f
C1765 a_279_549# vss 0.07477f
C1766 a_1157_224# CLK 0
C1767 a_457_593# vss 0.02386f
C1768 a_119_549# a_54_536# 0.09794f
C1769 a_1171_502# CLK 0.07296f
C1770 a_281_593# a_273_593# 0
C1771 vss a_107_224# 0
C1772 a_971_221# a_971_296# 0.00647f
C1773 a_692_150# a_733_269# 0.45386f
C1774 a_960_701# CLK 0
C1775 S4 a_718_166# 0.10812f
C1776 vss a_930_292# 0.09001f
C1777 S6 a_853_287# 0.21801f
C1778 a_1151_10# a_1193_10# 0.11161f
C1779 a_1011_502# a_1016_485# 0.20392f
C1780 a_98_224# clk_eval0 0.00336f
C1781 vss a_97_10# 0.06446f
C1782 a_113_593# vss 0.08368f
C1783 a_1144_593# CLK 0
C1784 a_601_593# a_592_593# 0
C1785 a_239_172# a_54_113# 0
C1786 a_97_701# vdd 0.24684f
C1787 a_818_224# Cin1_node 0.02774f
C1788 a_304_593# vss 0.06202f
C1789 a_326_269# S2 0
C1790 a_559_116# a_512_116# 0
C1791 A6_in CLK 0.0166f
C1792 a_534_482# a_534_536# 0.36209f
C1793 a_863_10# a_937_10# 0.16426f
C1794 a_881_10# a_905_10# 0.10882f
C1795 a_624_593# vss 0.0646f
C1796 a_1025_701# CLK 0.01595f
C1797 a_55_701# A0_in 0.05769f
C1798 a_783_549# a_790_485# 0
C1799 a_793_593# a_759_593# 0.10119f
C1800 S2_reg a_417_10# 0.0017f
C1801 a_940_368# vss 0
C1802 a_1042_224# a_1083_221# 0.00336f
C1803 a_383_593# CLK 0.13455f
C1804 a_187_502# a_214_482# 0.26048f
C1805 a_264_701# CLK 0
C1806 a_937_593# vss 0.06199f
C1807 vss a_863_10# 0.04879f
C1808 C8_out CLK 0.09165f
C1809 a_239_593# B1_in 0.05743f
C1810 S0_reg a_129_10# 0.0017f
C1811 a_1144_593# a_1038_482# 0.08218f
C1812 a_973_224# Cin1_node 0
C1813 S7 a_1185_10# 0.22549f
C1814 a_420_432# vss 0.06451f
C1815 a_105_368# a_54_113# 0.0017f
C1816 vss a_1103_549# 0.07477f
C1817 a_718_482# a_856_593# 0.08242f
C1818 a_120_701# a_129_701# 0
C1819 a_837_426# vdd 0.18181f
C1820 S1 vdd 0.32382f
C1821 a_1176_368# vss 0
C1822 a_214_482# a_180_396# 0.24922f
C1823 a_688_593# a_708_593# 0.03214f
C1824 a_692_150# a_741_287# 0.12933f
C1825 CLK a_416_396# 0.18588f
C1826 a_552_701# CLK 0
C1827 a_461_269# a_416_396# 0.0104f
C1828 a_322_292# vdd 0.37459f
C1829 a_1233_593# vdd 0.24684f
C1830 a_1248_701# a_1171_502# 0.08218f
C1831 a_759_593# vss 0.04879f
C1832 CLK a_928_10# 0
C1833 a_199_701# A1_in 0.05769f
C1834 a_1198_536# a_1176_485# 0.02535f
C1835 a_192_485# a_214_482# 0.00295f
C1836 CLK A3_in 0.0166f
C1837 a_699_258# a_934_269# 0.1959f
C1838 a_475_296# vdd 0
C1839 CLK a_54_113# 0
C1840 a_1104_701# vdd 0.2529f
C1841 a_776_396# a_706_292# 0
C1842 a_461_269# a_54_113# 0.01015f
C1843 a_54_536# vss 0.0838f
C1844 S4 vdd 0.32382f
C1845 a_322_224# clk_eval0 0.00336f
C1846 a_699_258# a_815_368# 0.00973f
C1847 a_1007_10# vss 0.04879f
C1848 a_95_593# a_137_593# 0.11161f
C1849 a_1222_545# vdd 0
C1850 a_753_701# CLK 0
C1851 vss a_1034_485# 0
C1852 vdd a_1038_166# 0.21134f
C1853 a_1205_224# CLK 0.01563f
C1854 S6 a_934_269# 0
C1855 a_530_172# vdd 0
C1856 a_1193_701# vss 0.06446f
C1857 vss a_1087_368# 0.13583f
C1858 a_505_10# CLK 0.01595f
C1859 vss S2 0.21356f
C1860 a_32_485# a_28_150# 0.01852f
C1861 a_733_269# a_706_292# 0.04292f
C1862 a_169_593# a_54_482# 0.00197f
C1863 a_1000_593# CLK 0
C1864 a_1085_224# Cin1_node 0
C1865 a_777_593# a_801_593# 0.10882f
C1866 a_759_593# a_833_593# 0.16426f
C1867 vss a_521_10# 0.06199f
C1868 a_44_593# CLK 0
C1869 a_272_390# CLK 0.08871f
C1870 a_363_221# a_349_269# 0.07368f
C1871 a_737_701# CLK 0.01595f
C1872 a_475_221# C4_out 0.12932f
C1873 S4 a_737_10# 0.1855f
C1874 CLK a_897_10# 0
C1875 vdd a_1176_432# 0.18936f
C1876 S7 a_1176_116# 0.01918f
C1877 SIMD_MODE Cin1_node 0.02244f
C1878 a_241_368# a_255_368# 0
C1879 a_55_10# CLK 0.13424f
C1880 a_1007_701# a_1025_701# 0.21354f
C1881 a_1007_701# A6_in 0.05769f
C1882 a_214_536# a_187_502# 0.05262f
C1883 S5 vss 0.19193f
C1884 a_55_701# a_73_701# 0.21354f
C1885 a_1011_502# CLK 0.05605f
C1886 a_1025_10# a_1049_10# 0.10882f
C1887 a_1007_10# a_1081_10# 0.16426f
C1888 a_881_701# CLK 0.01595f
C1889 vss a_853_287# 0.0257f
C1890 a_530_485# a_508_390# 0
C1891 a_699_258# Cin1_node 0.02985f
C1892 a_718_166# a_696_116# 0.01142f
C1893 a_837_426# a_868_390# 0.00719f
C1894 a_357_287# a_322_292# 0.04441f
C1895 a_233_701# vss 0.06199f
C1896 a_977_116# vdd 0.06453f
C1897 a_1191_593# a_1265_593# 0.16426f
C1898 a_1209_593# a_1233_593# 0.10882f
C1899 a_859_296# CLK 0
C1900 a_527_593# a_592_593# 0.0129f
C1901 a_545_593# a_561_593# 0.09463f
C1902 a_217_10# CLK 0.01595f
C1903 a_957_269# a_1046_269# 0.15519f
C1904 a_776_396# CLK 0.00973f
C1905 a_239_593# CLK 0.13419f
C1906 a_1083_221# a_1042_292# 0.19701f
C1907 a_1185_10# vdd 0.13526f
C1908 a_160_593# vss 0.06202f
C1909 a_545_593# vss 0.08368f
C1910 a_241_368# vss 0
C1911 vdd a_237_269# 0.39829f
C1912 a_1288_593# a_1198_482# 0.08218f
C1913 S4_reg a_816_10# 0.08218f
C1914 a_1176_116# a_1198_166# 0.01142f
C1915 a_793_701# vdd 0.18816f
C1916 a_897_701# vdd 0.13526f
C1917 a_1081_701# a_1104_701# 0.33767f
C1918 a_1011_502# a_1038_482# 0.26439f
C1919 a_1284_224# vdd 0.2529f
C1920 a_733_269# CLK 0.00973f
C1921 a_128_368# vss 0.0646f
C1922 a_54_482# a_28_150# 0.24921f
C1923 a_281_593# CLK 0
C1924 a_214_536# a_180_396# 0.10046f
C1925 a_440_701# vss 0.0646f
C1926 a_692_150# a_780_432# 0.06253f
C1927 a_584_10# vdd 0.2529f
C1928 a_363_296# clk_eval0 0
C1929 S5_reg vdd 0.13371f
C1930 a_214_536# a_192_485# 0.02535f
C1931 a_49_368# a_125_269# 0.01007f
C1932 a_741_287# a_706_292# 0.04441f
C1933 a_184_432# a_28_150# 0.06253f
C1934 a_878_536# a_856_485# 0.02535f
C1935 a_592_593# CLK 0
C1936 a_357_287# a_443_224# 0
C1937 a_688_593# CLK 0.07128f
C1938 a_408_701# a_417_701# 0
C1939 a_1157_224# vdd 0.06453f
C1940 a_878_482# a_878_536# 0.36178f
C1941 a_133_287# a_98_224# 0.002f
C1942 a_776_396# a_851_368# 0.0031f
C1943 a_219_368# a_438_269# 0.0446f
C1944 a_477_368# vss 0
C1945 a_27_502# a_126_485# 0
C1946 a_73_368# a_65_368# 0
C1947 a_49_368# a_96_368# 0.1807f
C1948 a_1171_502# vdd 0.68297f
C1949 vss a_943_549# 0.07477f
C1950 a_960_701# vdd 0.2529f
C1951 a_824_593# a_801_593# 0.04268f
C1952 a_199_10# a_264_10# 0.0129f
C1953 a_718_482# a_777_593# 0
C1954 a_1069_269# vss 0.04447f
C1955 a_217_701# a_264_701# 0.1807f
C1956 a_1089_593# a_1047_593# 0.11161f
C1957 vss a_783_549# 0.07477f
C1958 a_352_116# vdd 0.24882f
C1959 a_370_172# a_326_269# 0
C1960 a_408_701# CLK 0
C1961 S6_reg vss 0.10125f
C1962 S0 CLK 0.01041f
C1963 a_245_287# vdd 0.47857f
C1964 vss a_385_10# 0.06446f
C1965 a_1144_593# vdd 0.2529f
C1966 a_851_502# a_960_701# 0.08218f
C1967 a_512_485# a_416_396# 0.01852f
C1968 a_357_287# a_237_269# 0
C1969 a_1176_116# vdd 0.24882f
C1970 a_184_432# a_180_396# 0.03068f
C1971 a_856_593# CLK 0
C1972 a_1187_224# C8_out 0.05769f
C1973 a_1025_701# vdd 0.30112f
C1974 a_845_269# a_930_224# 0.00123f
C1975 A6_in vdd 0.14077f
C1976 a_54_166# vdd 0.21134f
C1977 a_133_287# a_192_116# 0.00333f
C1978 a_1225_593# vss 0.06199f
C1979 vss a_934_269# 0.09442f
C1980 vdd a_696_116# 0.24882f
C1981 S3 CLK 0.01041f
C1982 a_1104_10# CLK 0
C1983 a_434_224# a_443_224# 0
C1984 a_239_116# a_192_116# 0
C1985 a_1041_701# a_1049_701# 0
C1986 a_438_269# clk_eval0 0.10884f
C1987 vss a_815_368# 0.15787f
C1988 a_741_287# CLK 0
C1989 a_383_593# vdd 0.39474f
C1990 a_264_701# vdd 0.13546f
C1991 CLK a_89_10# 0
C1992 a_95_593# a_54_482# 0
C1993 a_54_166# a_32_116# 0.01142f
C1994 a_137_593# a_129_593# 0
C1995 a_113_593# a_160_593# 0.1807f
C1996 a_219_368# a_180_396# 0.01258f
C1997 a_1198_482# a_1198_536# 0.36209f
C1998 a_28_150# clk_eval0 0.12478f
C1999 a_921_593# CLK 0.01562f
C2000 C8_out vdd 0.59155f
C2001 a_1016_485# a_1062_485# 0
C2002 vss a_264_10# 0.06202f
C2003 a_561_701# CLK 0
C2004 S5 a_863_10# 0.05769f
C2005 a_719_701# A4_in 0.05769f
C2006 a_507_502# a_416_396# 0.01791f
C2007 a_210_172# vdd 0
C2008 a_1081_10# S6_reg 0.0017f
C2009 S6 a_1034_116# 0
C2010 A7_in vss 0.03032f
C2011 a_1191_593# B7_in 0.05735f
C2012 a_1171_502# a_1209_593# 0.03169f
C2013 a_434_224# a_237_269# 0.00123f
C2014 a_416_396# a_508_390# 0.03708f
C2015 a_1012_396# a_1157_224# 0
C2016 a_1185_701# a_1151_701# 0.10119f
C2017 a_845_269# a_776_396# 0.10639f
C2018 a_245_287# a_357_287# 0.05157f
C2019 a_552_701# vdd 0.13546f
C2020 vdd a_416_396# 0.64405f
C2021 a_89_701# vss 0.06199f
C2022 a_1042_292# CLK 0
C2023 a_1171_502# a_1012_396# 0.01791f
C2024 a_1042_224# a_845_269# 0.00123f
C2025 vss Cin1_node 0.05308f
C2026 a_210_545# vdd 0
C2027 a_129_10# CLK 0
C2028 a_137_593# CLK 0
C2029 a_480_593# a_374_482# 0.08218f
C2030 a_714_116# a_696_116# 0
C2031 a_438_269# a_475_221# 0.12654f
C2032 a_928_10# vdd 0.13546f
C2033 a_180_396# clk_eval0 0.0104f
C2034 a_1187_224# a_1205_224# 0.21354f
C2035 A3_in vdd 0.14077f
C2036 a_793_10# a_816_10# 0.33767f
C2037 a_1016_432# a_1046_269# 0.05815f
C2038 vdd a_54_113# 0.89644f
C2039 a_1137_116# vdd 0.06453f
C2040 a_214_482# CLK 0
C2041 a_824_593# a_718_482# 0
C2042 a_487_10# a_505_10# 0.21354f
C2043 a_434_292# C4_out 0.04416f
C2044 a_1012_396# a_1176_116# 0.19208f
C2045 a_753_701# vdd 0.13526f
C2046 a_49_368# vss 0.08368f
C2047 a_1205_224# vdd 0.30112f
C2048 a_930_224# vdd 0.00794f
C2049 a_361_701# vss 0.08368f
C2050 a_505_10# vdd 0.30112f
C2051 a_32_116# a_54_113# 0.00333f
C2052 a_881_10# CLK 0.01595f
C2053 a_1000_593# vdd 0.2529f
C2054 a_691_502# a_793_701# 0.0017f
C2055 a_930_292# a_934_269# 0.11498f
C2056 a_44_593# vdd 0.28878f
C2057 a_73_368# a_28_150# 0.00938f
C2058 a_398_545# vdd 0
C2059 a_272_390# vdd 0.18823f
C2060 a_837_368# vss 0
C2061 a_120_701# a_73_701# 0.1807f
C2062 a_968_593# CLK 0
C2063 a_737_701# vdd 0.30112f
C2064 a_448_593# CLK 0
C2065 S4_reg CLK 0
C2066 a_27_502# a_32_485# 0.20359f
C2067 a_322_292# a_331_224# 0
C2068 a_1261_224# a_1284_224# 0.33767f
C2069 a_357_287# a_365_224# 0.0057f
C2070 a_408_701# a_343_701# 0.0129f
C2071 a_377_701# a_361_701# 0.09463f
C2072 a_921_593# B5_in 0.18487f
C2073 a_1012_396# C8_out 0.03673f
C2074 a_897_10# vdd 0.13526f
C2075 a_363_221# a_322_224# 0.00336f
C2076 a_383_593# a_425_593# 0.11161f
C2077 vss A4_in 0.03032f
C2078 a_219_368# a_344_432# 0.07921f
C2079 a_55_10# vdd 0.39474f
C2080 a_561_10# a_584_10# 0.33767f
C2081 a_1112_593# CLK 0
C2082 a_512_116# a_416_396# 0.19208f
C2083 a_491_368# CLK 0
C2084 a_1011_502# vdd 0.65438f
C2085 a_714_545# vdd 0
C2086 a_461_269# a_491_368# 0.05129f
C2087 vss a_599_549# 0.07477f
C2088 a_881_701# vdd 0.30112f
C2089 a_214_166# vdd 0.21134f
C2090 a_357_287# a_416_396# 0.08961f
C2091 a_1222_485# vss 0
C2092 a_559_116# vss 0
C2093 S6 a_1038_166# 0.10812f
C2094 vss a_296_10# 0.0646f
C2095 S5 a_853_287# 0
C2096 a_1038_536# a_1016_485# 0.02535f
C2097 a_928_701# a_905_701# 0.04268f
C2098 a_239_593# vdd 0.39474f
C2099 a_859_296# vdd 0
C2100 a_217_10# vdd 0.30112f
C2101 a_776_396# vdd 0.84899f
C2102 a_940_368# a_815_368# 0
C2103 a_357_287# a_54_113# 0.05087f
C2104 a_777_593# CLK 0.01595f
C2105 a_1104_390# a_1176_485# 0
C2106 a_1042_224# vdd 0.00794f
C2107 a_930_292# Cin1_node 0.11593f
C2108 a_971_221# a_957_269# 0.08732f
C2109 a_845_269# a_741_287# 0
C2110 a_241_701# vss 0.06446f
C2111 S1 a_233_10# 0.22518f
C2112 a_55_701# CLK 0.13424f
C2113 a_851_502# a_776_396# 0.01784f
C2114 a_1025_10# CLK 0.01595f
C2115 a_733_269# vdd 0.29053f
C2116 a_273_701# a_187_502# 0.0017f
C2117 a_417_10# a_440_10# 0.33767f
C2118 a_322_292# a_326_269# 0.11485f
C2119 a_281_593# vdd 0.24684f
C2120 a_27_502# a_54_482# 0.25786f
C2121 CLK a_1046_269# 0.00989f
C2122 a_1073_426# a_957_269# 0.01295f
C2123 S3 a_530_116# 0
C2124 a_1104_390# a_957_269# 0.16989f
C2125 a_688_593# vdd 0.25496f
C2126 a_937_701# a_960_701# 0.33767f
C2127 a_592_593# vdd 0.13546f
C2128 a_129_593# a_54_482# 0
C2129 a_1176_368# a_815_368# 0
C2130 a_1069_269# a_1087_368# 0.05116f
C2131 vss a_1034_116# 0
C2132 CLK a_552_10# 0
C2133 a_374_166# a_352_116# 0.01142f
C2134 a_97_701# vss 0.06446f
C2135 a_477_224# C4_out 0.00569f
C2136 a_971_221# a_965_287# 0.12932f
C2137 a_845_269# a_1042_292# 0.11095f
C2138 a_527_593# a_569_593# 0.11161f
C2139 a_257_593# a_239_593# 0.21354f
C2140 a_434_224# a_54_113# 0.02774f
C2141 a_245_287# a_374_166# 0.2451f
C2142 a_347_502# a_370_545# 0
C2143 a_1169_10# a_1185_10# 0.09463f
C2144 S1 a_199_10# 0.05769f
C2145 a_50_116# a_32_116# 0
C2146 a_1011_502# a_1081_701# 0.0017f
C2147 a_417_10# a_408_10# 0
C2148 a_363_221# a_363_296# 0.00647f
C2149 a_818_292# CLK 0
C2150 a_408_701# vdd 0.13546f
C2151 S0 vdd 0.32382f
C2152 a_1121_593# a_1144_593# 0.33767f
C2153 a_534_166# C4_out 0
C2154 a_776_396# a_868_390# 0.09007f
C2155 a_322_224# a_349_269# 0.00456f
C2156 a_1171_502# a_1263_549# 0.11139f
C2157 a_815_368# a_1087_368# 0
C2158 a_856_593# vdd 0.2529f
C2159 S3 a_487_10# 0.05769f
C2160 a_257_593# a_281_593# 0.10882f
C2161 a_210_116# vss 0
C2162 a_561_701# a_507_502# 0.0017f
C2163 a_54_482# CLK 0
C2164 a_133_287# a_28_150# 0.12932f
C2165 a_32_116# S0 0.01918f
C2166 a_569_593# CLK 0
C2167 CLK A2_in 0.0166f
C2168 a_776_396# a_856_116# 0.19208f
C2169 a_383_593# a_417_593# 0.10119f
C2170 a_347_502# a_349_269# 0
C2171 a_1151_10# a_1216_10# 0.0129f
C2172 S3 vdd 0.32382f
C2173 a_1104_10# vdd 0.2529f
C2174 a_89_10# vdd 0.13526f
C2175 a_184_432# CLK 0
C2176 a_741_287# vdd 0.44866f
C2177 a_692_150# a_718_536# 0.10046f
C2178 a_401_593# B2_in 0.18516f
C2179 vss a_743_116# 0
C2180 a_824_593# CLK 0
C2181 a_921_593# vdd 0.30112f
C2182 a_793_10# CLK 0
C2183 a_853_287# a_934_269# 0.07102f
C2184 a_487_701# CLK 0.13455f
C2185 vss S1 0.19193f
C2186 a_1085_224# C8_out 0.00569f
C2187 a_326_269# a_237_269# 0.13177f
C2188 a_561_701# vdd 0.18816f
C2189 a_853_287# a_815_368# 0.12932f
C2190 a_187_502# a_296_701# 0.08218f
C2191 a_27_502# clk_eval0 0.13312f
C2192 a_322_292# vss 0.09001f
C2193 a_718_482# a_718_536# 0.36178f
C2194 a_1288_593# vdd 0.2529f
C2195 a_930_224# a_973_224# 0
C2196 a_374_536# vdd 0.21367f
C2197 a_438_269# a_434_292# 0.10207f
C2198 a_1233_593# vss 0.06446f
C2199 a_851_502# a_921_593# 0.02284f
C2200 a_719_701# a_793_701# 0.16426f
C2201 a_761_701# a_784_701# 0.04268f
C2202 a_219_368# CLK 0.03087f
C2203 a_1104_701# vss 0.0646f
C2204 vss a_1038_166# 0.02194f
C2205 a_608_224# C4_out 0.31571f
C2206 S4 vss 0.19232f
C2207 a_133_287# a_180_396# 0.11169f
C2208 a_1042_292# vdd 0.37459f
C2209 S7 a_1193_10# 0
C2210 a_210_224# a_237_269# 0.00456f
C2211 a_507_502# a_606_485# 0
C2212 a_897_701# a_863_701# 0.10119f
C2213 a_129_10# vdd 0.18816f
C2214 a_137_593# vdd 0.24684f
C2215 a_98_292# a_54_113# 0.11619f
C2216 a_352_485# a_349_269# 0
C2217 S6 C8_out 0
C2218 a_417_10# CLK 0
C2219 S3 a_512_116# 0.01947f
C2220 a_853_287# Cin1_node 0.0512f
C2221 a_606_485# a_508_390# 0
C2222 a_1011_502# a_1065_593# 0.01027f
C2223 S3 a_357_287# 0.21765f
C2224 a_214_482# vdd 0.53453f
C2225 a_401_593# a_347_502# 0.01027f
C2226 vss a_1176_432# 0.06451f
C2227 a_326_269# a_352_116# 0.1924f
C2228 a_443_224# vss 0
C2229 a_255_368# a_237_269# 0.05129f
C2230 a_845_269# a_1046_269# 0.05347f
C2231 a_245_287# a_326_269# 0.12973f
C2232 clk_eval0 CLK 0
C2233 a_1038_482# a_1038_536# 0.36178f
C2234 a_534_482# a_558_545# 0.00678f
C2235 a_1104_390# a_1198_482# 0
C2236 a_968_593# vdd 0.13546f
C2237 a_881_10# vdd 0.30112f
C2238 vss a_530_485# 0
C2239 S4_reg vdd 0.13371f
C2240 CLK a_377_10# 0
C2241 a_741_287# a_856_116# 0.00333f
C2242 a_448_593# vdd 0.13546f
C2243 vss a_977_116# 0.02103f
C2244 a_1069_269# a_815_368# 0
C2245 a_491_368# a_508_390# 0.15323f
C2246 a_153_116# a_54_113# 0
C2247 vss a_1185_10# 0.06199f
C2248 a_853_287# a_903_172# 0
C2249 a_845_269# a_818_292# 0.04292f
C2250 a_1112_593# vdd 0.13546f
C2251 a_491_368# vdd 0.22829f
C2252 a_245_287# a_210_224# 0.002f
C2253 vss a_237_269# 0.16818f
C2254 a_1072_701# a_1025_701# 0.1807f
C2255 a_1038_482# a_1062_545# 0.00675f
C2256 S6 a_1137_116# 0.13582f
C2257 S5_reg a_937_10# 0.0017f
C2258 a_699_258# a_930_224# 0.00336f
C2259 a_343_10# a_408_10# 0.0129f
C2260 a_361_10# a_377_10# 0.09463f
C2261 a_897_701# vss 0.06199f
C2262 a_50_545# vdd 0
C2263 vdd a_780_432# 0.18936f
C2264 a_793_701# vss 0.02386f
C2265 a_1198_536# vdd 0.21367f
C2266 a_343_701# A2_in 0.05769f
C2267 a_1284_224# vss 0.0646f
C2268 a_374_482# a_349_269# 0
C2269 a_120_701# CLK 0
C2270 a_521_701# A3_in 0.22518f
C2271 a_934_269# a_815_368# 0.04445f
C2272 a_475_221# CLK 0
C2273 vss a_584_10# 0.0646f
C2274 a_461_269# a_475_221# 0.08918f
C2275 S5_reg vss 0.10125f
C2276 a_139_296# a_28_150# 0.00647f
C2277 a_777_593# vdd 0.30112f
C2278 a_780_368# a_692_150# 0
C2279 a_1012_396# a_1042_292# 0.01224f
C2280 vss a_398_485# 0
C2281 a_818_224# a_827_224# 0
C2282 a_818_224# a_741_287# 0
C2283 a_438_269# a_349_269# 0.03785f
C2284 a_1069_269# Cin1_node 0.04888f
C2285 a_1157_224# vss 0.02103f
C2286 a_480_593# CLK 0
C2287 a_1042_224# a_1085_224# 0
C2288 a_699_258# a_714_545# 0
C2289 a_55_701# vdd 0.39474f
C2290 a_1025_10# vdd 0.30112f
C2291 a_326_269# a_416_396# 0.09843f
C2292 a_903_593# a_921_593# 0.21354f
C2293 a_32_485# vdd 0.23388f
C2294 a_1225_10# a_1216_10# 0
C2295 a_856_485# a_902_485# 0
C2296 a_1193_10# vdd 0.24684f
C2297 a_487_10# a_552_10# 0.0129f
C2298 a_73_368# CLK 0
C2299 a_1171_502# vss 0.10504f
C2300 a_385_701# CLK 0
C2301 a_960_701# vss 0.0646f
C2302 vdd a_1046_269# 0.37609f
C2303 vss a_352_116# 0.07518f
C2304 a_233_701# a_241_701# 0
C2305 a_534_536# a_512_485# 0.02535f
C2306 a_326_269# a_54_113# 0.12073f
C2307 a_699_258# a_776_396# 0.16725f
C2308 a_971_221# CLK 0.01491f
C2309 a_552_10# vdd 0.13546f
C2310 a_245_287# vss 0.04912f
C2311 Cin1_node a_934_269# 0.18725f
C2312 a_1144_593# vss 0.0646f
C2313 a_749_224# vss 0
C2314 a_1042_224# a_699_258# 0.00336f
C2315 a_214_536# vdd 0.21367f
C2316 vss a_874_485# 0
C2317 a_1176_116# vss 0.07518f
C2318 a_719_701# a_753_701# 0.10119f
C2319 Cin1_node a_815_368# 0.07218f
C2320 a_363_221# a_344_432# 0.05829f
C2321 a_344_368# a_219_368# 0
C2322 a_1025_701# vss 0.08368f
C2323 a_73_10# a_120_10# 0.1807f
C2324 A6_in vss 0.03032f
C2325 a_54_166# vss 0.02194f
C2326 a_699_258# a_733_269# 0.24063f
C2327 vss a_696_116# 0.07518f
C2328 a_897_701# A5_in 0.22518f
C2329 a_977_593# a_1000_593# 0.33767f
C2330 a_425_593# a_448_593# 0.04268f
C2331 a_818_292# vdd 0.37459f
C2332 a_719_10# a_753_10# 0.10119f
C2333 S7_reg 0 0.39939f
C2334 S6_reg 0 0.39939f
C2335 S5_reg 0 0.39939f
C2336 S4_reg 0 0.39939f
C2337 S3_reg 0 0.39939f
C2338 S2_reg 0 0.39939f
C2339 S1_reg 0 0.39939f
C2340 S0_reg 0 0.39939f
C2341 S7 0 2.45398f
C2342 S6 0 2.28429f
C2343 S5 0 2.13512f
C2344 S4 0 2.13879f
C2345 S3 0 2.45048f
C2346 S2 0 2.28429f
C2347 S1 0 2.13512f
C2348 S0 0 2.13879f
C2349 C8_reg 0 0.41174f
C2350 Cin1_node 0 5.24015f
C2351 C8_out 0 3.03259f
C2352 SIMD_MODE 0 1.92542f
C2353 C4_out 0 2.82724f
C2354 C0_in 0 0.54045f
C2355 clk_eval0 0 5.35811f
C2356 B7_in 0 0.5247f
C2357 B6_in 0 0.52149f
C2358 B5_in 0 0.52435f
C2359 B4_in 0 0.54194f
C2360 B3_in 0 0.52435f
C2361 B2_in 0 0.52149f
C2362 B1_in 0 0.52435f
C2363 B0_in 0 0.54194f
C2364 vss 0 47.4656f
C2365 A7_in 0 0.53186f
C2366 A6_in 0 0.54045f
C2367 A5_in 0 0.54045f
C2368 A4_in 0 0.54045f
C2369 A3_in 0 0.54045f
C2370 A2_in 0 0.54045f
C2371 A1_in 0 0.54045f
C2372 A0_in 0 0.54045f
C2373 CLK 0 54.187f
C2374 vdd 0 0.52149p
C2375 a_1216_10# 0 0.11504f ; **FLOATING
C2376 a_1185_10# 0 0.0944f ; **FLOATING
C2377 a_1072_10# 0 0.11504f ; **FLOATING
C2378 a_1041_10# 0 0.0944f ; **FLOATING
C2379 a_928_10# 0 0.11504f ; **FLOATING
C2380 a_897_10# 0 0.0944f ; **FLOATING
C2381 a_784_10# 0 0.11504f ; **FLOATING
C2382 a_753_10# 0 0.0944f ; **FLOATING
C2383 a_552_10# 0 0.11504f ; **FLOATING
C2384 a_521_10# 0 0.0944f ; **FLOATING
C2385 a_408_10# 0 0.11504f ; **FLOATING
C2386 a_377_10# 0 0.0944f ; **FLOATING
C2387 a_264_10# 0 0.11504f ; **FLOATING
C2388 a_233_10# 0 0.0944f ; **FLOATING
C2389 a_120_10# 0 0.11504f ; **FLOATING
C2390 a_89_10# 0 0.0944f ; **FLOATING
C2391 a_1248_10# 0 0.64258f ; **FLOATING
C2392 a_1225_10# 0 0.41364f ; **FLOATING
C2393 a_1193_10# 0 0.39082f ; **FLOATING
C2394 a_1169_10# 0 0.85808f ; **FLOATING
C2395 a_1151_10# 0 1.5037f ; **FLOATING
C2396 a_1104_10# 0 0.64258f ; **FLOATING
C2397 a_1081_10# 0 0.41364f ; **FLOATING
C2398 a_1049_10# 0 0.39082f ; **FLOATING
C2399 a_1025_10# 0 0.85808f ; **FLOATING
C2400 a_1007_10# 0 1.5037f ; **FLOATING
C2401 a_960_10# 0 0.64258f ; **FLOATING
C2402 a_937_10# 0 0.41364f ; **FLOATING
C2403 a_905_10# 0 0.39082f ; **FLOATING
C2404 a_881_10# 0 0.85808f ; **FLOATING
C2405 a_863_10# 0 1.5037f ; **FLOATING
C2406 a_816_10# 0 0.64258f ; **FLOATING
C2407 a_793_10# 0 0.41364f ; **FLOATING
C2408 a_761_10# 0 0.39082f ; **FLOATING
C2409 a_737_10# 0 0.85808f ; **FLOATING
C2410 a_719_10# 0 1.5037f ; **FLOATING
C2411 a_584_10# 0 0.64258f ; **FLOATING
C2412 a_561_10# 0 0.41364f ; **FLOATING
C2413 a_529_10# 0 0.39082f ; **FLOATING
C2414 a_505_10# 0 0.85808f ; **FLOATING
C2415 a_487_10# 0 1.5037f ; **FLOATING
C2416 a_440_10# 0 0.64258f ; **FLOATING
C2417 a_417_10# 0 0.41364f ; **FLOATING
C2418 a_385_10# 0 0.39082f ; **FLOATING
C2419 a_361_10# 0 0.85808f ; **FLOATING
C2420 a_343_10# 0 1.5037f ; **FLOATING
C2421 a_296_10# 0 0.64258f ; **FLOATING
C2422 a_273_10# 0 0.41364f ; **FLOATING
C2423 a_241_10# 0 0.39082f ; **FLOATING
C2424 a_217_10# 0 0.85808f ; **FLOATING
C2425 a_199_10# 0 1.5037f ; **FLOATING
C2426 a_152_10# 0 0.64258f ; **FLOATING
C2427 a_129_10# 0 0.41364f ; **FLOATING
C2428 a_97_10# 0 0.39082f ; **FLOATING
C2429 a_73_10# 0 0.85808f ; **FLOATING
C2430 a_55_10# 0 1.5037f ; **FLOATING
C2431 a_1297_116# 0 0.14903f ; **FLOATING
C2432 a_1137_116# 0 0.14903f ; **FLOATING
C2433 a_977_116# 0 0.14903f ; **FLOATING
C2434 a_817_116# 0 0.14903f ; **FLOATING
C2435 a_633_116# 0 0.14903f ; **FLOATING
C2436 a_473_116# 0 0.14903f ; **FLOATING
C2437 a_313_116# 0 0.14903f ; **FLOATING
C2438 a_153_116# 0 0.14903f ; **FLOATING
C2439 a_1176_116# 0 1.11145f ; **FLOATING
C2440 a_1198_166# 0 0.74135f ; **FLOATING
C2441 a_1016_116# 0 1.11145f ; **FLOATING
C2442 a_1038_166# 0 0.74135f ; **FLOATING
C2443 a_856_116# 0 1.11145f ; **FLOATING
C2444 a_878_166# 0 0.74135f ; **FLOATING
C2445 a_696_116# 0 1.11145f ; **FLOATING
C2446 a_718_166# 0 0.74135f ; **FLOATING
C2447 a_512_116# 0 1.11145f ; **FLOATING
C2448 a_534_166# 0 0.74135f ; **FLOATING
C2449 a_352_116# 0 1.11145f ; **FLOATING
C2450 a_374_166# 0 0.74135f ; **FLOATING
C2451 a_192_116# 0 1.11145f ; **FLOATING
C2452 a_214_166# 0 0.74135f ; **FLOATING
C2453 a_32_116# 0 1.11145f ; **FLOATING
C2454 a_54_166# 0 0.74135f ; **FLOATING
C2455 a_1042_224# 0 0.42788f ; **FLOATING
C2456 a_1252_224# 0 0.11504f ; **FLOATING
C2457 a_1221_224# 0 0.0944f ; **FLOATING
C2458 a_1157_224# 0 0.14903f ; **FLOATING
C2459 a_930_224# 0 0.42788f ; **FLOATING
C2460 a_818_224# 0 0.42788f ; **FLOATING
C2461 a_706_224# 0 0.42788f ; **FLOATING
C2462 a_434_224# 0 0.42788f ; **FLOATING
C2463 a_608_224# 0 0.24703f ; **FLOATING
C2464 a_322_224# 0 0.42788f ; **FLOATING
C2465 a_210_224# 0 0.42788f ; **FLOATING
C2466 a_98_224# 0 0.42788f ; **FLOATING
C2467 a_1284_224# 0 0.64258f ; **FLOATING
C2468 a_1261_224# 0 0.41364f ; **FLOATING
C2469 a_1229_224# 0 0.39082f ; **FLOATING
C2470 a_1205_224# 0 0.85808f ; **FLOATING
C2471 a_1187_224# 0 1.5037f ; **FLOATING
C2472 a_1042_292# 0 0.57353f ; **FLOATING
C2473 a_930_292# 0 0.57353f ; **FLOATING
C2474 a_965_287# 0 3.35711f ; **FLOATING
C2475 a_818_292# 0 0.57353f ; **FLOATING
C2476 a_853_287# 0 3.4082f ; **FLOATING
C2477 a_706_292# 0 0.57353f ; **FLOATING
C2478 a_741_287# 0 3.06516f ; **FLOATING
C2479 a_434_292# 0 0.57353f ; **FLOATING
C2480 a_322_292# 0 0.57353f ; **FLOATING
C2481 a_357_287# 0 3.55889f ; **FLOATING
C2482 a_210_292# 0 0.57353f ; **FLOATING
C2483 a_245_287# 0 2.91604f ; **FLOATING
C2484 a_98_292# 0 0.57353f ; **FLOATING
C2485 a_133_287# 0 2.30672f ; **FLOATING
C2486 a_1083_221# 0 1.83338f ; **FLOATING
C2487 a_1069_269# 0 0.99869f ; **FLOATING
C2488 a_1073_426# 0 0.11443f ; **FLOATING
C2489 a_971_221# 0 0.7393f ; **FLOATING
C2490 a_845_269# 0 2.08951f ; **FLOATING
C2491 a_837_426# 0 0.11443f ; **FLOATING
C2492 a_475_221# 0 1.1121f ; **FLOATING
C2493 a_461_269# 0 1.39563f ; **FLOATING
C2494 a_477_426# 0 0.11443f ; **FLOATING
C2495 a_363_221# 0 0.74127f ; **FLOATING
C2496 a_237_269# 0 2.56075f ; **FLOATING
C2497 a_241_426# 0 0.11443f ; **FLOATING
C2498 a_54_113# 0 5.58991f ; **FLOATING
C2499 a_96_368# 0 0.11504f ; **FLOATING
C2500 a_65_368# 0 0.0944f ; **FLOATING
C2501 a_1176_432# 0 0.45906f ; **FLOATING
C2502 a_1046_269# 0 2.28919f ; **FLOATING
C2503 a_1087_368# 0 0.48353f ; **FLOATING
C2504 a_1016_432# 0 0.45906f ; **FLOATING
C2505 a_940_432# 0 0.45906f ; **FLOATING
C2506 a_815_368# 0 4.20456f ; **FLOATING
C2507 a_851_368# 0 0.48353f ; **FLOATING
C2508 a_780_432# 0 0.45906f ; **FLOATING
C2509 a_580_432# 0 0.45906f ; **FLOATING
C2510 a_438_269# 0 2.32944f ; **FLOATING
C2511 a_491_368# 0 0.48353f ; **FLOATING
C2512 a_420_432# 0 0.45906f ; **FLOATING
C2513 a_344_432# 0 0.45906f ; **FLOATING
C2514 a_219_368# 0 3.4889f ; **FLOATING
C2515 a_255_368# 0 0.48353f ; **FLOATING
C2516 a_184_432# 0 0.45906f ; **FLOATING
C2517 a_128_368# 0 0.64258f ; **FLOATING
C2518 a_105_368# 0 0.41364f ; **FLOATING
C2519 a_73_368# 0 0.39082f ; **FLOATING
C2520 a_49_368# 0 0.85808f ; **FLOATING
C2521 a_31_368# 0 1.5037f ; **FLOATING
C2522 a_1104_390# 0 2.70345f ; **FLOATING
C2523 a_1012_396# 0 3.7622f ; **FLOATING
C2524 a_957_269# 0 2.41641f ; **FLOATING
C2525 a_934_269# 0 3.9928f ; **FLOATING
C2526 a_868_390# 0 1.51763f ; **FLOATING
C2527 a_776_396# 0 4.17382f ; **FLOATING
C2528 a_733_269# 0 2.47753f ; **FLOATING
C2529 a_692_150# 0 3.2202f ; **FLOATING
C2530 a_508_390# 0 1.92539f ; **FLOATING
C2531 a_416_396# 0 3.12632f ; **FLOATING
C2532 a_349_269# 0 1.95675f ; **FLOATING
C2533 a_326_269# 0 3.49246f ; **FLOATING
C2534 a_272_390# 0 1.2498f ; **FLOATING
C2535 a_180_396# 0 3.5188f ; **FLOATING
C2536 a_125_269# 0 2.14877f ; **FLOATING
C2537 a_28_150# 0 3.70527f ; **FLOATING
C2538 a_1263_549# 0 0.42507f ; **FLOATING
C2539 a_1176_485# 0 0.82428f ; **FLOATING
C2540 a_1198_536# 0 0.64895f ; **FLOATING
C2541 a_1103_549# 0 0.42507f ; **FLOATING
C2542 a_1016_485# 0 0.82428f ; **FLOATING
C2543 a_1038_536# 0 0.64895f ; **FLOATING
C2544 a_943_549# 0 0.42507f ; **FLOATING
C2545 a_856_485# 0 0.82428f ; **FLOATING
C2546 a_878_536# 0 0.64895f ; **FLOATING
C2547 a_783_549# 0 0.42507f ; **FLOATING
C2548 a_696_485# 0 0.82428f ; **FLOATING
C2549 a_718_536# 0 0.64895f ; **FLOATING
C2550 a_599_549# 0 0.42507f ; **FLOATING
C2551 a_512_485# 0 0.82428f ; **FLOATING
C2552 a_534_536# 0 0.64895f ; **FLOATING
C2553 a_439_549# 0 0.42507f ; **FLOATING
C2554 a_352_485# 0 0.82428f ; **FLOATING
C2555 a_374_536# 0 0.64895f ; **FLOATING
C2556 a_279_549# 0 0.42507f ; **FLOATING
C2557 a_192_485# 0 0.82428f ; **FLOATING
C2558 a_214_536# 0 0.64895f ; **FLOATING
C2559 a_119_549# 0 0.42507f ; **FLOATING
C2560 a_32_485# 0 0.82428f ; **FLOATING
C2561 a_54_536# 0 0.64895f ; **FLOATING
C2562 a_1198_482# 0 2.10137f ; **FLOATING
C2563 a_1256_593# 0 0.11504f ; **FLOATING
C2564 a_1225_593# 0 0.0944f ; **FLOATING
C2565 a_1038_482# 0 2.23595f ; **FLOATING
C2566 a_1112_593# 0 0.11504f ; **FLOATING
C2567 a_1081_593# 0 0.0944f ; **FLOATING
C2568 a_878_482# 0 2.42871f ; **FLOATING
C2569 a_968_593# 0 0.11504f ; **FLOATING
C2570 a_937_593# 0 0.0944f ; **FLOATING
C2571 a_718_482# 0 2.51847f ; **FLOATING
C2572 a_824_593# 0 0.11504f ; **FLOATING
C2573 a_793_593# 0 0.0944f ; **FLOATING
C2574 a_699_258# 0 3.75556f ; **FLOATING
C2575 a_534_482# 0 2.10137f ; **FLOATING
C2576 a_592_593# 0 0.11504f ; **FLOATING
C2577 a_561_593# 0 0.0944f ; **FLOATING
C2578 a_374_482# 0 2.23595f ; **FLOATING
C2579 a_448_593# 0 0.11504f ; **FLOATING
C2580 a_417_593# 0 0.0944f ; **FLOATING
C2581 a_214_482# 0 2.42871f ; **FLOATING
C2582 a_304_593# 0 0.11504f ; **FLOATING
C2583 a_273_593# 0 0.0944f ; **FLOATING
C2584 a_54_482# 0 2.51847f ; **FLOATING
C2585 a_160_593# 0 0.11504f ; **FLOATING
C2586 a_129_593# 0 0.0944f ; **FLOATING
C2587 a_1288_593# 0 0.64258f ; **FLOATING
C2588 a_1265_593# 0 0.41364f ; **FLOATING
C2589 a_1233_593# 0 0.39082f ; **FLOATING
C2590 a_1209_593# 0 0.85808f ; **FLOATING
C2591 a_1191_593# 0 1.5037f ; **FLOATING
C2592 a_1144_593# 0 0.64258f ; **FLOATING
C2593 a_1121_593# 0 0.41364f ; **FLOATING
C2594 a_1089_593# 0 0.39082f ; **FLOATING
C2595 a_1065_593# 0 0.85808f ; **FLOATING
C2596 a_1047_593# 0 1.5037f ; **FLOATING
C2597 a_1000_593# 0 0.64258f ; **FLOATING
C2598 a_977_593# 0 0.41364f ; **FLOATING
C2599 a_945_593# 0 0.39082f ; **FLOATING
C2600 a_921_593# 0 0.85808f ; **FLOATING
C2601 a_903_593# 0 1.5037f ; **FLOATING
C2602 a_856_593# 0 0.64258f ; **FLOATING
C2603 a_833_593# 0 0.41364f ; **FLOATING
C2604 a_801_593# 0 0.39082f ; **FLOATING
C2605 a_777_593# 0 0.85808f ; **FLOATING
C2606 a_759_593# 0 1.5037f ; **FLOATING
C2607 a_708_593# 0 0.38947f ; **FLOATING
C2608 a_688_593# 0 0.48346f ; **FLOATING
C2609 a_624_593# 0 0.64258f ; **FLOATING
C2610 a_601_593# 0 0.41364f ; **FLOATING
C2611 a_569_593# 0 0.39082f ; **FLOATING
C2612 a_545_593# 0 0.85808f ; **FLOATING
C2613 a_527_593# 0 1.5037f ; **FLOATING
C2614 a_480_593# 0 0.64258f ; **FLOATING
C2615 a_457_593# 0 0.41364f ; **FLOATING
C2616 a_425_593# 0 0.39082f ; **FLOATING
C2617 a_401_593# 0 0.85808f ; **FLOATING
C2618 a_383_593# 0 1.5037f ; **FLOATING
C2619 a_336_593# 0 0.64258f ; **FLOATING
C2620 a_313_593# 0 0.41364f ; **FLOATING
C2621 a_281_593# 0 0.39082f ; **FLOATING
C2622 a_257_593# 0 0.85808f ; **FLOATING
C2623 a_239_593# 0 1.5037f ; **FLOATING
C2624 a_192_593# 0 0.64258f ; **FLOATING
C2625 a_169_593# 0 0.41364f ; **FLOATING
C2626 a_137_593# 0 0.39082f ; **FLOATING
C2627 a_113_593# 0 0.85808f ; **FLOATING
C2628 a_95_593# 0 1.5037f ; **FLOATING
C2629 a_44_593# 0 0.38947f ; **FLOATING
C2630 a_24_593# 0 0.48346f ; **FLOATING
C2631 a_1171_502# 0 2.77714f ; **FLOATING
C2632 a_1216_701# 0 0.11504f ; **FLOATING
C2633 a_1185_701# 0 0.0944f ; **FLOATING
C2634 a_1011_502# 0 2.76834f ; **FLOATING
C2635 a_1072_701# 0 0.11504f ; **FLOATING
C2636 a_1041_701# 0 0.0944f ; **FLOATING
C2637 a_851_502# 0 2.82518f ; **FLOATING
C2638 a_928_701# 0 0.11504f ; **FLOATING
C2639 a_897_701# 0 0.0944f ; **FLOATING
C2640 a_691_502# 0 2.86798f ; **FLOATING
C2641 a_784_701# 0 0.11504f ; **FLOATING
C2642 a_753_701# 0 0.0944f ; **FLOATING
C2643 a_507_502# 0 2.59473f ; **FLOATING
C2644 a_552_701# 0 0.11504f ; **FLOATING
C2645 a_521_701# 0 0.0944f ; **FLOATING
C2646 a_347_502# 0 2.76834f ; **FLOATING
C2647 a_408_701# 0 0.11504f ; **FLOATING
C2648 a_377_701# 0 0.0944f ; **FLOATING
C2649 a_187_502# 0 2.82518f ; **FLOATING
C2650 a_264_701# 0 0.11504f ; **FLOATING
C2651 a_233_701# 0 0.0944f ; **FLOATING
C2652 a_27_502# 0 2.86798f ; **FLOATING
C2653 a_120_701# 0 0.11504f ; **FLOATING
C2654 a_89_701# 0 0.0944f ; **FLOATING
C2655 a_1248_701# 0 0.64258f ; **FLOATING
C2656 a_1225_701# 0 0.41364f ; **FLOATING
C2657 a_1193_701# 0 0.39082f ; **FLOATING
C2658 a_1169_701# 0 0.85808f ; **FLOATING
C2659 a_1151_701# 0 1.5037f ; **FLOATING
C2660 a_1104_701# 0 0.64258f ; **FLOATING
C2661 a_1081_701# 0 0.41364f ; **FLOATING
C2662 a_1049_701# 0 0.39082f ; **FLOATING
C2663 a_1025_701# 0 0.85808f ; **FLOATING
C2664 a_1007_701# 0 1.5037f ; **FLOATING
C2665 a_960_701# 0 0.64258f ; **FLOATING
C2666 a_937_701# 0 0.41364f ; **FLOATING
C2667 a_905_701# 0 0.39082f ; **FLOATING
C2668 a_881_701# 0 0.85808f ; **FLOATING
C2669 a_863_701# 0 1.5037f ; **FLOATING
C2670 a_816_701# 0 0.64258f ; **FLOATING
C2671 a_793_701# 0 0.41364f ; **FLOATING
C2672 a_761_701# 0 0.39082f ; **FLOATING
C2673 a_737_701# 0 0.85808f ; **FLOATING
C2674 a_719_701# 0 1.5037f ; **FLOATING
C2675 a_584_701# 0 0.64258f ; **FLOATING
C2676 a_561_701# 0 0.41364f ; **FLOATING
C2677 a_529_701# 0 0.39082f ; **FLOATING
C2678 a_505_701# 0 0.85808f ; **FLOATING
C2679 a_487_701# 0 1.5037f ; **FLOATING
C2680 a_440_701# 0 0.64258f ; **FLOATING
C2681 a_417_701# 0 0.41364f ; **FLOATING
C2682 a_385_701# 0 0.39082f ; **FLOATING
C2683 a_361_701# 0 0.85808f ; **FLOATING
C2684 a_343_701# 0 1.5037f ; **FLOATING
C2685 a_296_701# 0 0.64258f ; **FLOATING
C2686 a_273_701# 0 0.41364f ; **FLOATING
C2687 a_241_701# 0 0.39082f ; **FLOATING
C2688 a_217_701# 0 0.85808f ; **FLOATING
C2689 a_199_701# 0 1.5037f ; **FLOATING
C2690 a_152_701# 0 0.64258f ; **FLOATING
C2691 a_129_701# 0 0.41364f ; **FLOATING
C2692 a_97_701# 0 0.39082f ; **FLOATING
C2693 a_73_701# 0 0.85808f ; **FLOATING
C2694 a_55_701# 0 1.5037f ; **FLOATING
.ends CLA_8BIT_SIMD
