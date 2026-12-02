* Part I Post-Layout Extracted SPICE Netlist (Magic 8.3 + TSMC0.18um tsmc18 from SCN6M_DEEP.09.tech27)
* Targeted-compaction 7-row stage-balanced layout extraction

.param VDD_VAL = 1.8
.param LMIN    = 0.18u
.param LAMBDA  = 0.09u
.param WN_DOM  = 1.62u
.param WP_PRE  = 0.72u
.param WP_KEEP = 0.36u
.param WP_SKEW = 2.16u
.param WN_SKEW = 0.45u
.param WP_SUM  = 1.80u
.param WN_SUM  = 0.90u

.subckt inv_load_20_10 in out vdd vss
M1000 out in vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1001 out in vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
C0 vdd in 0.09149f
C1 vdd out 0.06453f
C2 in vss 0.00258f
C3 out vss 0.02103f
C4 in out 0.13581f
C5 vss 0 0.12922f
C6 out 0 0.14903f
C7 in 0 0.28896f
C8 vdd 0 2.0294f
.ends inv_load_20_10

.subckt pg_cell A B P G vdd vss
M1000 a_99_74# A a_106_10# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1001 P a_34_61# a_30_70# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1002 a_58_10# a_34_61# P 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1003 a_12_10# A vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1004 a_34_61# B vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1005 vss a_12_10# a_58_10# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1006 a_58_70# B P vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1007 vdd B a_99_74# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1008 G a_99_74# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1009 vdd a_12_10# a_58_70# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1010 a_99_74# A vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1011 a_30_10# A vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1012 a_12_10# A vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1013 a_34_61# B vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1014 a_30_70# A vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1015 a_106_10# B vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1016 P B a_30_10# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1017 G a_99_74# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
C0 a_34_61# a_99_74# 0.09794f
C1 vdd B 0.37123f
C2 vdd a_30_70# 0
C3 vdd A 0.38627f
C4 vdd P 0.06899f
C5 A B 0.20999f
C6 a_34_61# a_12_10# 0.02535f
C7 B P 0.23879f
C8 a_34_61# vss 0.0838f
C9 A P 0.00776f
C10 A a_106_10# 0
C11 vdd a_58_70# 0
C12 vdd a_34_61# 0.21373f
C13 a_34_61# B 0.34995f
C14 A a_34_61# 0.05261f
C15 a_99_74# vss 0.07477f
C16 a_34_61# P 0.07865f
C17 a_12_10# a_58_10# 0
C18 a_30_10# vss 0
C19 a_58_10# vss 0
C20 a_99_74# G 0.03004f
C21 a_12_10# vss 0.06455f
C22 vdd a_99_74# 0.4455f
C23 a_99_74# B 0.0093f
C24 vss G 0.02103f
C25 A a_99_74# 0.11139f
C26 vdd a_12_10# 0.23388f
C27 a_99_74# a_106_10# 0
C28 a_12_10# B 0.00293f
C29 B vss 0.00649f
C30 A a_12_10# 0.18438f
C31 vdd G 0.06449f
C32 A vss 0.00573f
C33 a_12_10# P 0.00845f
C34 P vss 0.02098f
C35 a_106_10# vss 0
C36 G 0 0.16281f
C37 vss 0 0.65969f
C38 P 0 0.12217f
C39 B 0 0.84539f
C40 A 0 1.40286f
C41 vdd 0 10.0333f
C42 a_99_74# 0 0.42507f ; **FLOATING
C43 a_12_10# 0 0.82428f ; **FLOATING
C44 a_34_61# 0 0.67464f ; **FLOATING
.ends pg_cell

.subckt AND2_FAST A B Y vdd vss
M1000 Y a_12_74# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1001 a_12_74# A vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1002 vdd B a_12_74# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1003 Y a_12_74# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1004 a_12_10# A vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1005 a_12_74# B a_12_10# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
C0 vdd A 0.09858f
C1 vss a_12_10# 0
C2 a_12_74# a_12_10# 0
C3 vdd B 0.09f
C4 vss A 0.00274f
C5 a_12_74# A 0.0058f
C6 vss B 0.00105f
C7 a_12_74# B 0.06238f
C8 Y vdd 0.06496f
C9 a_12_74# vdd 0.18936f
C10 Y vss 0.02107f
C11 a_12_74# Y 0.03004f
C12 a_12_10# B 0
C13 a_12_74# vss 0.06451f
C14 vss 0 0.282f
C15 Y 0 0.16231f
C16 B 0 0.30482f
C17 A 0 0.30223f
C18 vdd 0 4.44023f
C19 a_12_74# 0 0.46397f ; **FLOATING
.ends AND2_FAST

.subckt GRP_PG2 P_hi G_hi P_lo G_lo P_grp G_grp vdd vss
M1000 P_grp a_12_74# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1001 vdd P_hi a_69_68# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1002 a_83_10# G_hi a_69_68# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1003 G_grp a_83_10# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1004 a_12_74# P_hi vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1005 vdd P_lo a_12_74# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1006 a_69_10# G_lo vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1007 a_69_68# G_lo vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1008 P_grp a_12_74# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1009 a_12_10# P_hi vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1010 G_grp a_83_10# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1011 a_12_74# P_lo a_12_10# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1012 a_83_10# P_hi a_69_10# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1013 a_83_10# G_hi vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
C0 vdd a_83_10# 0.22838f
C1 vdd a_69_68# 0.18181f
C2 a_83_10# vss 0.13583f
C3 vdd G_hi 0.08115f
C4 a_69_10# vss 0
C5 G_hi vss 0.00258f
C6 G_grp a_83_10# 0.03004f
C7 P_hi P_grp 0.00876f
C8 P_hi P_lo 0.00123f
C9 vdd P_hi 0.24975f
C10 P_hi vss 0.00379f
C11 vdd P_grp 0.12687f
C12 P_lo a_12_10# 0
C13 P_grp vss 0.06242f
C14 a_12_74# P_hi 0.01868f
C15 vdd P_lo 0.09f
C16 a_12_10# vss 0
C17 P_lo vss 0.00105f
C18 a_12_74# P_grp 0.03004f
C19 G_lo a_69_68# 0.00338f
C20 a_83_10# a_69_68# 0
C21 a_12_74# a_12_10# 0
C22 a_12_74# P_lo 0.06238f
C23 vdd a_12_74# 0.18936f
C24 a_69_10# a_83_10# 0
C25 a_83_10# G_hi 0.08236f
C26 G_hi a_69_68# 0.00355f
C27 a_12_74# vss 0.06451f
C28 G_grp vdd 0.06496f
C29 G_grp vss 0.02107f
C30 G_lo P_hi 0.00155f
C31 a_83_10# P_hi 0.00258f
C32 P_hi a_69_68# 0.0105f
C33 vdd G_lo 0.08341f
C34 G_lo vss 0.00274f
C35 G_grp 0 0.16231f
C36 vss 0 0.64863f
C37 P_grp 0 0.13312f
C38 G_hi 0 0.28484f
C39 G_lo 0 0.28299f
C40 P_lo 0 0.30482f
C41 P_hi 0 1.45606f
C42 vdd 0 10.0601f
C43 a_69_68# 0 0.11443f ; **FLOATING
C44 a_83_10# 0 0.50016f ; **FLOATING
C45 a_12_74# 0 0.46397f ; **FLOATING
.ends GRP_PG2

.subckt Pulse_Generator CLK CLK_eval vdd vss
M1000 a_32_10# a_12_10# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1001 CLK_eval a_32_10# vss 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1002 a_12_10# CLK vdd vdd cmosp w=0.72u l=0.18u ad=0.4536p pd=2.7u as=0.4536p ps=2.7u
M1003 a_32_10# a_12_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1004 CLK_eval a_32_10# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1005 a_12_10# CLK vss 0 cmosn w=0.36u l=0.18u ad=0.2268p pd=1.98u as=0.2268p ps=1.98u
C0 CLK_eval a_32_10# 0.02908f
C1 a_12_10# CLK 0.07095f
C2 a_32_10# vdd 0.28878f
C3 a_12_10# vdd 0.25496f
C4 CLK vdd 0.10772f
C5 a_32_10# vss 0.08549f
C6 CLK_eval vdd 0.06002f
C7 a_12_10# vss 0.05401f
C8 CLK vss 0.0021f
C9 CLK_eval vss 0.02109f
C10 a_12_10# a_32_10# 0.03214f
C11 vss 0 0.29891f
C12 CLK_eval 0 0.15982f
C13 CLK 0 0.3519f
C14 vdd 0 4.69748f
C15 a_32_10# 0 0.3944f ; **FLOATING
C16 a_12_10# 0 0.48346f ; **FLOATING
.ends Pulse_Generator

.subckt domino_carry_c4 CLK_eval P30 C0 G10 P32 G32 dyn_c4 C4 vdd vss
M1000 C4 dyn_c4 vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1001 dyn_c4 C0 a_53_10# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1002 a_10_10# G32 dyn_c4 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1003 a_53_10# P30 a_10_10# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1004 a_19_10# P32 a_10_10# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1005 a_51_82# C4 vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1006 dyn_c4 CLK_eval vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1007 dyn_c4 G10 a_19_10# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1008 a_10_10# CLK_eval vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1009 dyn_c4 C4 a_51_82# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1010 C4 dyn_c4 vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
C0 CLK_eval vdd 0.1777f
C1 a_10_10# P30 0.00336f
C2 C4 dyn_c4 0.04128f
C3 G32 a_10_10# 0.00456f
C4 a_10_10# vdd 0.00827f
C5 a_51_82# P30 0.00361f
C6 a_53_10# vss 0
C7 a_19_10# dyn_c4 0
C8 vdd a_51_82# 0
C9 C4 vss 0.02086f
C10 dyn_c4 vss 0.09001f
C11 dyn_c4 P32 0.09536f
C12 a_19_10# vss 0
C13 P32 vss 0.00105f
C14 a_10_10# CLK_eval 0.00336f
C15 G10 dyn_c4 0.10064f
C16 C4 P30 0.10891f
C17 dyn_c4 P30 0.19635f
C18 G32 C4 0.01569f
C19 C4 vdd 0.19508f
C20 G32 dyn_c4 0.04292f
C21 G10 vss 0.00105f
C22 vdd dyn_c4 0.37462f
C23 P30 vss 0.00105f
C24 dyn_c4 C0 0.09885f
C25 G32 vss 0.00105f
C26 vdd P32 0.07652f
C27 vdd vss 0
C28 C0 vss 0.00105f
C29 CLK_eval dyn_c4 0.06122f
C30 a_10_10# a_53_10# 0
C31 a_10_10# dyn_c4 0.14545f
C32 G10 G32 0.06803f
C33 G10 vdd 0.07391f
C34 CLK_eval vss 0.00323f
C35 CLK_eval P32 0.10778f
C36 G32 P30 0.06421f
C37 vdd P30 0.12375f
C38 a_10_10# a_19_10# 0
C39 a_10_10# P32 0.01534f
C40 a_10_10# vss 0.13434f
C41 P30 C0 0.0321f
C42 G32 vdd 0.08025f
C43 vdd C0 0.0357f
C44 G10 a_10_10# 0.00123f
C45 vss 0 0.39561f
C46 C0 0 0.10263f
C47 P30 0 0.09376f
C48 G32 0 0.12961f
C49 G10 0 0.17943f
C50 P32 0 0.12988f
C51 dyn_c4 0 0.57547f
C52 C4 0 0.86379f
C53 CLK_eval 0 0.24866f
C54 vdd 0 6.81481f
C55 a_10_10# 0 0.52727f ; **FLOATING
.ends domino_carry_c4

.subckt sum_xor_cell P C S vdd vss
M1000 a_30_66# P vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1001 a_34_60# C vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1002 a_59_10# a_34_60# S 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1003 a_12_10# P vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1004 vdd a_12_10# a_59_66# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1005 S a_34_60# a_30_66# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1006 a_30_10# P vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1007 a_34_60# C vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1008 a_59_66# C S vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1009 a_12_10# P vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1010 vss a_12_10# a_59_10# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1011 S C a_30_10# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
C0 P vss 0.00484f
C1 vdd P 0.24231f
C2 C a_12_10# 0.00333f
C3 a_12_10# a_30_10# 0
C4 a_34_60# a_12_10# 0.01142f
C5 S a_12_10# 0.00877f
C6 vss C 0.00383f
C7 vss a_30_10# 0
C8 vdd a_59_66# 0
C9 vss a_34_60# 0.02194f
C10 vdd C 0.24187f
C11 vss S 0.021f
C12 vdd a_34_60# 0.2114f
C13 P C 0.06094f
C14 vdd S 0.06402f
C15 P a_34_60# 0.02727f
C16 a_12_10# a_59_10# 0
C17 C a_34_60# 0.23306f
C18 vss a_59_10# 0
C19 C S 0.20667f
C20 vss a_12_10# 0.07518f
C21 S a_34_60# 0.08413f
C22 vdd a_12_10# 0.24882f
C23 vdd a_30_66# 0
C24 P a_12_10# 0.19207f
C25 vss 0 0.47517f
C26 S 0 0.11952f
C27 C 0 0.76779f
C28 P 0 0.58394f
C29 vdd 0 7.37698f
C30 a_12_10# 0 1.11145f ; **FLOATING
C31 a_34_60# 0 0.76704f ; **FLOATING
.ends sum_xor_cell

.subckt dff_cell D CLK Q QB vdd vss
M1000 a_77_10# a_3_10# a_68_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1001 a_45_10# a_3_10# a_37_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1002 vdd CLK a_3_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1003 vdd a_77_10# QB vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1004 a_21_10# a_3_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1005 a_68_10# a_45_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1006 a_37_10# D vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1007 Q QB vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1008 a_77_10# a_21_10# a_68_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1009 a_45_10# a_21_10# a_37_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1010 vss CLK a_3_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1011 vss a_77_10# QB 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1012 a_37_10# D vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1013 a_21_10# a_3_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1014 a_68_10# a_45_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1015 Q QB vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
C0 vdd CLK 0.08964f
C1 CLK vss 0.01606f
C2 a_3_10# D 0.04133f
C3 D a_37_10# 0.20763f
C4 a_3_10# a_68_10# 0.0129f
C5 vdd D 0.12191f
C6 a_21_10# D 0.14636f
C7 Q QB 0.04089f
C8 vss D 0.01274f
C9 a_77_10# a_68_10# 0
C10 a_77_10# QB 0.33767f
C11 vdd a_68_10# 0.13546f
C12 a_21_10# a_68_10# 0.1807f
C13 vdd QB 0.2529f
C14 vss a_68_10# 0.06202f
C15 vss QB 0.0646f
C16 a_45_10# a_3_10# 0.11161f
C17 a_45_10# a_37_10# 0
C18 vdd a_45_10# 0.24684f
C19 a_45_10# a_21_10# 0.10882f
C20 a_45_10# vss 0.06446f
C21 a_77_10# a_3_10# 0.16426f
C22 a_3_10# a_37_10# 0.10119f
C23 vdd a_3_10# 0.39474f
C24 a_3_10# a_21_10# 0.21354f
C25 a_45_10# a_68_10# 0.04268f
C26 vdd Q 0.13321f
C27 vss a_3_10# 0.04879f
C28 Q vss 0.05526f
C29 vdd a_77_10# 0.18816f
C30 vdd a_37_10# 0.13526f
C31 a_21_10# a_37_10# 0.09463f
C32 a_77_10# vss 0.02386f
C33 vss a_37_10# 0.06199f
C34 CLK a_3_10# 0.11373f
C35 vdd a_21_10# 0.30112f
C36 vss a_21_10# 0.08368f
C37 vss 0 0.50573f
C38 Q 0 0.1333f
C39 QB 0 0.67837f
C40 D 0 0.26958f
C41 CLK 0 0.3436f
C42 vdd 0 8.87008f
C43 a_68_10# 0 0.11504f ; **FLOATING
C44 a_37_10# 0 0.09736f ; **FLOATING
C45 a_77_10# 0 0.41364f ; **FLOATING
C46 a_45_10# 0 0.39082f ; **FLOATING
C47 a_21_10# 0 0.86594f ; **FLOATING
C48 a_3_10# 0 1.55523f ; **FLOATING
.ends dff_cell

.subckt Domino_Carry_C1_C4 C0 P0 P1 P2 P3 G0 G1 G2 G3 P10 G10 P32 G32 P20 P30 CLK_eval C1 C2 C3 C4 dyn_c1 dyn_c2 dyn_c3 dyn_c4 vdd vss
Xdom1 CLK_eval P0  C0 vss vss G0  dyn_c1 C1 vdd vss domino_carry_c4
Xdom2 CLK_eval P10 C0 vss vss G10 dyn_c2 C2 vdd vss domino_carry_c4
Xdom3 CLK_eval P20 C0 G10 P2  G2  dyn_c3 C3 vdd vss domino_carry_c4
Xdom4 CLK_eval P30 C0 G10 P32 G32 dyn_c4 C4 vdd vss domino_carry_c4
.ends Domino_Carry_C1_C4

.subckt CLA_4BIT_TOP A0_in A1_in A2_in A3_in B0_in B1_in B2_in B3_in C0_in CLK clk_eval c0 c3 c4 s0 s1 s2 s3 s0_reg s1_reg s2_reg s3_reg c4_reg vdd vss
M1000 a_313_224# a_311_221# a_270_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1001 a_129_593# B0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1002 a_361_701# a_343_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1003 a_417_593# B2_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1004 a_423_296# c4 vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1005 a_436_432# a_274_269# a_436_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1006 a_129_701# a_55_701# a_120_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1007 a_374_166# a_193_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1008 a_417_701# a_343_701# a_408_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1009 a_408_10# a_385_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1010 c4_reg a_624_224# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1011 a_304_593# a_281_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1012 a_81_287# a_46_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1013 a_46_224# clk_eval vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1014 a_382_224# clk_eval vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1015 vdd a_199_221# a_596_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1016 a_167_224# vss a_158_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1017 vdd a_352_485# a_398_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1018 a_50_116# a_28_150# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1019 vss CLK a_383_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1020 a_360_368# a_274_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1021 a_187_502# a_296_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1022 a_361_10# a_343_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1023 a_288_390# a_279_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1024 a_217_701# a_199_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1025 vdd a_54_482# a_119_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1026 a_505_701# a_487_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1027 s0 c0 a_50_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1028 vss CLK a_527_224# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1029 vdd a_199_221# a_360_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1030 a_592_593# a_569_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1031 a_382_292# c4 a_423_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1032 vss a_561_10# a_584_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1033 vdd CLK a_343_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1034 a_529_10# a_487_10# a_521_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1035 vss a_121_368# a_144_368# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1036 a_257_426# a_73_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1037 vdd a_534_482# a_599_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1038 a_569_593# a_545_593# a_561_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1039 a_281_593# a_257_593# a_273_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1040 a_561_10# a_487_10# a_552_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1041 vss a_352_485# a_398_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1042 a_79_116# a_54_166# s0 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1043 vss a_561_701# a_584_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1044 a_370_172# a_274_269# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1045 a_352_116# a_274_269# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1046 a_439_549# a_347_502# a_446_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1047 a_423_221# a_596_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1048 a_377_10# s2 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1049 a_210_116# a_188_150# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1050 a_558_545# a_534_482# a_432_396# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1051 a_214_536# a_214_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1052 a_129_10# a_73_10# a_120_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1053 a_512_485# a_507_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1054 a_313_116# s1 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1055 s2 a_374_166# a_370_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1056 vdd a_313_593# a_336_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1057 a_507_368# a_524_390# a_493_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1058 s1 a_81_287# a_210_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1059 a_311_221# a_360_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1060 a_89_701# A0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1061 vdd CLK a_199_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1062 vss CLK a_199_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1063 vdd CLK a_55_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1064 a_399_172# a_193_287# s2 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1065 a_436_432# a_432_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1066 a_239_116# a_214_166# s1 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1067 a_46_224# a_73_269# a_46_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1068 a_558_485# a_534_536# a_432_396# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1069 s1_reg a_296_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1070 a_65_368# a_47_368# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1071 vss a_512_116# a_559_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1072 a_385_701# a_361_701# a_377_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1073 a_271_368# a_288_390# a_257_426# vdd cmosp w=1.62u l=0.18u ad=1.3122p pd=4.86u as=1.0206p ps=4.5u
M1074 a_374_166# a_193_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1075 vdd a_601_593# a_624_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1076 a_534_166# c3 vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1077 a_592_224# a_569_224# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1078 a_185_269# a_271_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1079 vdd a_129_10# a_152_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1080 a_199_296# a_193_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1081 a_113_593# a_95_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1082 a_382_292# c0 a_425_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1083 a_569_224# a_527_224# a_561_224# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1084 a_507_368# a_432_396# a_493_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1085 a_497_224# c4 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1086 a_81_287# a_46_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1087 vdd a_512_485# a_558_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1088 vss a_169_593# a_192_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1089 vss a_457_593# a_480_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1090 a_54_482# a_192_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1091 a_374_536# a_374_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1092 a_530_545# a_507_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1093 a_73_269# a_119_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1094 a_200_432# a_188_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1095 a_417_10# a_361_10# a_408_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1096 a_297_269# a_439_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1097 a_46_292# clk_eval vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1098 a_377_701# A2_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1099 vdd a_214_482# a_279_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1100 a_382_292# clk_eval vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1101 a_233_10# s1 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1102 vss CLK a_47_368# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1103 a_524_390# a_599_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1104 vdd a_129_701# a_152_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1105 a_311_296# c3 vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1106 a_112_368# a_89_368# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1107 vdd a_417_701# a_440_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1108 a_374_482# a_480_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1109 a_264_701# a_241_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1110 a_89_10# s0 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1111 vss a_512_485# a_558_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1112 a_552_701# a_529_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1113 a_432_396# a_534_536# a_530_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1114 a_192_485# a_187_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1115 s3_reg a_584_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1116 a_44_593# a_24_593# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1117 a_386_269# a_436_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1118 a_370_116# a_274_269# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1119 vss CLK a_95_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1120 a_241_701# a_199_701# a_233_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1121 a_529_701# a_487_701# a_521_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1122 a_270_224# clk_eval vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1123 a_271_368# a_188_150# a_257_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1124 a_401_593# a_383_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1125 vss a_601_224# a_624_224# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1126 a_270_292# c3 a_311_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1127 a_530_485# a_507_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1128 a_264_10# a_241_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1129 a_169_593# a_95_593# a_160_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1130 a_217_10# a_199_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1131 a_457_593# a_383_593# a_448_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1132 a_73_10# a_55_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1133 a_473_116# s2 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1134 a_313_116# s1 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1135 s2 a_193_287# a_370_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1136 a_200_432# a_28_150# a_200_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1137 vdd CLK a_487_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1138 a_129_593# B0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1139 vdd a_417_10# a_440_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1140 a_432_396# a_534_482# a_530_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1141 a_417_593# B2_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1142 vss a_273_701# a_296_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1143 a_596_432# a_386_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1144 a_399_116# a_374_166# s2 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1145 a_73_701# a_55_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1146 a_601_224# a_527_224# a_592_224# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1147 a_304_593# a_281_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1148 a_534_166# c3 vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1149 vdd a_32_116# a_79_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1150 a_46_292# vss a_55_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1151 s0_reg a_152_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1152 a_385_10# a_361_10# a_377_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1153 a_561_224# c4 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1154 a_446_485# a_374_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1155 vdd CLK a_383_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1156 a_273_593# B1_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1157 a_273_701# a_199_701# a_264_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1158 a_512_116# a_432_396# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1159 a_89_368# a_47_368# a_81_368# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1160 a_507_502# a_584_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1161 a_497_224# c4 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1162 a_601_593# a_545_593# a_592_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1163 a_521_10# s3 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1164 a_382_292# a_185_269# a_391_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1165 a_233_701# A1_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1166 a_534_536# a_534_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1167 a_137_593# a_95_593# a_129_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1168 a_425_593# a_383_593# a_417_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1169 c4 a_382_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1170 a_561_593# B3_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1171 vdd CLK a_55_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1172 vdd a_192_116# a_239_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1173 a_439_549# a_347_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1174 a_561_701# a_487_701# a_552_701# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1175 a_552_10# a_529_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1176 a_505_10# a_487_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1177 a_512_485# a_507_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1178 a_160_593# a_137_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1179 c0 a_144_368# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1180 a_448_593# a_425_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1181 a_382_224# a_409_269# a_382_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1182 a_54_166# c0 vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1183 a_521_701# A3_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1184 a_270_292# c0 a_313_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1185 vdd CLK a_487_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1186 a_596_432# a_199_221# a_596_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1187 a_120_10# a_97_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1188 a_27_502# a_152_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1189 a_347_502# a_440_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1190 a_78_545# a_54_482# a_28_150# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1191 a_120_701# a_97_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1192 a_408_701# a_385_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1193 vss a_273_10# a_296_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1194 a_121_368# a_47_368# a_112_368# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1195 a_32_485# a_27_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1196 vdd CLK a_343_10# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1197 a_361_701# a_343_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1198 a_473_116# s2 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1199 vdd a_432_396# a_493_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1200 a_129_701# a_73_701# a_120_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1201 a_360_432# a_199_221# a_360_368# 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1202 a_417_701# a_361_701# a_408_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1203 a_158_224# clk_eval vss 0 cmosn w=1.62u l=0.18u ad=0.5103p pd=2.25u as=0.729p ps=4.14u
M1204 a_270_292# clk_eval vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1205 s2_reg a_440_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1206 a_158_292# a_193_287# a_199_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1207 a_409_269# a_507_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1208 a_493_368# a_297_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1209 a_113_593# a_95_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1210 a_273_10# a_199_10# a_264_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1211 a_241_10# a_217_10# a_233_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1212 a_78_485# a_54_536# a_28_150# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1213 a_97_10# a_73_10# a_89_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1214 a_119_549# a_27_502# a_126_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1215 a_54_482# a_192_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1216 vss a_32_116# a_79_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1217 a_238_545# a_214_482# a_188_150# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1218 a_192_116# a_188_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1219 vdd a_169_593# a_192_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1220 vdd a_457_593# a_480_593# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1221 a_530_172# a_432_396# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1222 a_512_116# a_432_396# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1223 a_599_549# a_507_502# a_606_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1224 a_97_701# a_73_701# a_89_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1225 a_374_536# a_374_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1226 vss CLK a_343_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1227 a_545_224# a_527_224# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1228 vdd a_188_150# a_257_426# vdd cmosp w=1.62u l=0.18u ad=1.0206p pd=4.5u as=0.8748p ps=2.7u
M1229 a_89_224# a_28_150# a_46_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1230 a_561_10# a_505_10# a_552_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1231 vdd a_32_485# a_78_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1232 a_436_368# a_432_396# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1233 s3 a_534_166# a_530_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1234 a_377_10# s2 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1235 a_158_224# a_185_269# a_158_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1236 a_199_221# a_200_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1237 a_408_10# a_385_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1238 a_192_485# a_187_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1239 a_238_485# a_214_536# a_188_150# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1240 a_44_593# a_24_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1241 c4 a_382_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1242 a_214_482# a_336_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1243 a_50_545# a_27_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1244 vdd CLK a_95_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1245 vss a_192_116# a_239_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
M1246 a_559_172# c3 s3 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1247 a_54_166# c0 vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1248 a_81_368# C0_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1249 a_257_593# a_239_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1250 a_270_292# a_185_269# a_279_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1251 a_545_593# a_527_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1252 a_187_502# a_296_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1253 a_214_166# a_81_287# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1254 a_313_593# a_257_593# a_304_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1255 c3 a_270_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1256 a_89_701# A0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1257 a_55_224# vss a_46_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1258 vss CLK a_199_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1259 a_361_10# a_343_10# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1260 vss CLK a_55_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1261 vss a_32_485# a_78_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1262 a_28_150# a_54_536# a_50_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1263 a_534_482# a_624_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1264 vdd a_274_269# a_436_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1265 a_217_701# a_199_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1266 vdd a_192_485# a_238_545# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=3.78u as=0.648p ps=2.34u
M1267 a_505_701# a_487_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1268 vdd CLK a_527_224# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1269 a_270_224# a_297_269# a_270_292# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.729p ps=4.14u
M1270 a_385_701# a_343_701# a_377_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1271 vdd a_561_10# a_584_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1272 a_50_485# a_27_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1273 a_529_10# a_505_10# a_521_10# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1274 a_200_368# a_188_150# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1275 s1_reg a_296_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1276 a_158_292# c0 a_201_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1277 a_54_536# a_54_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1278 a_210_545# a_187_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1279 vdd a_561_701# a_584_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1280 a_73_269# a_119_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1281 vss a_129_10# a_152_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1282 a_391_224# a_386_269# a_382_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1283 a_129_10# a_55_10# a_120_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1284 a_288_390# a_279_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1285 a_360_432# a_274_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1286 a_524_390# a_599_549# vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1287 a_28_150# a_54_482# a_50_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1288 vdd a_374_482# a_439_549# vdd cmosp w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1289 vss CLK a_239_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1290 vss CLK a_527_593# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1291 a_273_593# B1_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1292 vss a_192_485# a_238_485# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=2.34u as=0.324p ps=1.62u
M1293 a_188_150# a_214_536# a_210_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1294 a_192_116# a_188_150# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1295 a_158_292# clk_eval vdd vdd cmosp w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.324p ps=2.34u
M1296 a_279_549# a_187_502# a_286_485# 0 cmosn w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1297 a_386_269# a_436_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1298 a_398_545# a_374_482# a_274_269# vdd cmosp w=1.44u l=0.18u ad=0.648p pd=2.34u as=1.296p ps=3.24u
M1299 a_601_593# a_527_593# a_592_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1300 clk_eval a_44_593# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1301 a_352_485# a_347_502# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1302 a_423_221# a_596_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1303 vdd a_121_368# a_144_368# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1304 a_210_485# a_187_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1305 vdd CLK a_199_701# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1306 a_530_116# a_432_396# vss 0 cmosn w=0.9u l=0.18u ad=0.162p pd=1.26u as=0.405p ps=2.7u
M1307 a_534_536# a_534_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1308 a_137_593# a_113_593# a_129_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1309 a_425_593# a_401_593# a_417_593# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1310 vss a_129_701# a_152_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1311 a_153_116# s0 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1312 a_561_593# B3_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1313 vss a_417_701# a_440_701# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1314 a_89_10# s0 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1315 a_32_116# a_28_150# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1316 a_596_368# a_386_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1317 a_633_116# s3 vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1318 a_160_593# a_137_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1319 a_188_150# a_214_482# a_210_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1320 a_448_593# a_425_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1321 s3 c3 a_530_116# 0 cmosn w=0.9u l=0.18u ad=0.8505p pd=2.79u as=0.162p ps=1.26u
M1322 a_592_224# a_569_224# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1323 a_311_221# a_360_432# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1324 a_398_485# a_374_536# a_274_269# 0 cmosn w=0.72u l=0.18u ad=0.324p pd=1.62u as=0.648p ps=2.52u
M1325 a_24_593# CLK vdd vdd cmosp w=0.72u l=0.18u ad=0.4536p pd=2.7u as=0.4536p ps=2.7u
M1326 a_264_10# a_241_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1327 a_217_10# a_199_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1328 a_569_224# a_545_224# a_561_224# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1329 a_87_296# a_81_287# vdd vdd cmosp w=0.36u l=0.18u ad=64.8f pd=0.72u as=0.162p ps=1.62u
M1330 a_214_166# a_81_287# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1331 a_73_10# a_55_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1332 a_559_116# a_534_166# s3 0 cmosn w=0.9u l=0.18u ad=0.486p pd=1.98u as=0.8505p ps=2.79u
M1333 a_493_426# a_297_269# vdd vdd cmosp w=1.62u l=0.18u ad=0.8748p pd=2.7u as=1.0206p ps=4.5u
M1334 clk_eval a_44_593# vss 0 cmosn w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1335 a_32_485# a_27_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1336 vss CLK a_487_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1337 a_126_485# a_54_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1338 vss a_417_10# a_440_10# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1339 c3 a_270_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1340 a_65_368# a_47_368# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1341 a_592_593# a_569_593# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1342 a_185_269# a_271_368# vdd vdd cmosp w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=4.86u
M1343 a_24_593# CLK vss 0 cmosn w=0.36u l=0.18u ad=0.2268p pd=1.98u as=0.2268p ps=1.98u
M1344 a_417_10# a_343_10# a_408_10# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1345 a_46_292# a_81_287# a_87_296# vdd cmosp w=0.36u l=0.18u ad=0.2592p pd=2.16u as=64.8f ps=0.72u
M1346 a_377_701# A2_in vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1347 a_606_485# a_534_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1348 a_73_701# a_55_701# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1349 a_158_292# vss a_167_224# 0 cmosn w=1.62u l=0.18u ad=0.729p pd=4.14u as=0.5832p ps=2.34u
M1350 a_569_593# a_527_593# a_561_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1351 a_281_593# a_239_593# a_273_593# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1352 a_233_10# s1 vdd vdd cmosp w=1.08u l=0.18u ad=0.2916p pd=1.62u as=0.486p ps=3.06u
M1353 a_601_224# a_545_224# a_592_224# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1354 s3_reg a_584_10# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1355 a_193_287# a_158_292# vss 0 cmosn w=0.45u l=0.18u ad=0.2835p pd=2.16u as=0.2835p ps=2.16u
M1356 a_214_536# a_214_482# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1357 a_264_701# a_241_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1358 a_552_701# a_529_701# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1359 a_370_545# a_347_502# vdd vdd cmosp w=1.44u l=0.18u ad=0.2592p pd=1.8u as=0.648p ps=3.78u
M1360 a_385_10# a_343_10# a_377_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1361 a_425_224# a_423_221# a_382_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1362 a_561_224# c4 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1363 a_119_549# a_27_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1364 a_241_701# a_217_701# a_233_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1365 a_529_701# a_505_701# a_521_701# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1366 a_257_368# a_73_269# vss 0 cmosn w=1.08u l=0.18u ad=0.5832p pd=2.16u as=0.6804p ps=3.42u
M1367 s0_reg a_152_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1368 a_297_269# a_439_549# vdd vdd cmosp w=1.8u l=0.18u ad=1.134p pd=4.86u as=1.134p ps=4.86u
M1369 a_273_701# a_217_701# a_264_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1370 vdd a_601_224# a_624_224# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1371 vss a_313_593# a_336_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1372 vdd a_352_116# a_399_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1373 c0 a_144_368# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1374 a_599_549# a_507_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1375 a_521_10# s3 vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1376 a_274_269# a_374_536# a_370_545# vdd cmosp w=1.44u l=0.18u ad=1.296p pd=3.24u as=0.2592p ps=1.8u
M1377 a_279_224# a_274_269# a_270_224# 0 cmosn w=1.62u l=0.18u ad=0.5832p pd=2.34u as=0.5103p ps=2.25u
M1378 a_507_502# a_584_701# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1379 a_233_701# A1_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1380 vdd CLK a_47_368# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1381 c4_reg a_624_224# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1382 a_112_368# a_89_368# vdd vdd cmosp w=1.08u l=0.18u ad=0.3402p pd=1.71u as=0.486p ps=3.06u
M1383 a_121_368# a_65_368# a_112_368# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1384 a_370_485# a_347_502# vss 0 cmosn w=0.72u l=0.18u ad=0.1296p pd=1.08u as=0.324p ps=2.34u
M1385 vdd a_273_701# a_296_701# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1386 vss CLK a_55_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1387 a_214_482# a_336_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1388 a_561_701# a_505_701# a_552_701# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1389 a_507_368# a_524_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1390 a_552_10# a_529_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1391 vss a_601_593# a_624_593# 0 cmosn w=0.72u l=0.18u ad=0.3078p pd=1.62u as=0.324p ps=2.34u
M1392 a_505_10# a_487_10# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1393 a_32_116# a_28_150# vss 0 cmosn w=0.54u l=0.18u ad=0.3402p pd=2.34u as=0.3402p ps=2.34u
M1394 a_50_172# a_28_150# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1395 a_153_116# s0 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1396 a_521_701# A3_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1397 a_274_269# a_374_482# a_370_485# 0 cmosn w=0.72u l=0.18u ad=0.648p pd=2.52u as=0.1296p ps=1.08u
M1398 a_257_593# a_239_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1399 a_409_269# a_507_368# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1400 a_545_593# a_527_593# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.4374p ps=1.89u
M1401 vss CLK a_487_701# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1402 a_633_116# s3 vss 0 cmosn w=0.9u l=0.18u ad=0.567p pd=3.06u as=0.567p ps=3.06u
M1403 a_120_10# a_97_10# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1404 a_313_593# a_239_593# a_304_593# vdd cmosp w=1.08u l=0.18u ad=1.8468p pd=5.58u as=0.3402p ps=1.71u
M1405 s0 a_54_166# a_50_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1406 a_271_368# a_288_390# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1407 a_534_482# a_624_593# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1408 a_120_701# a_97_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1409 a_408_701# a_385_701# vss 0 cmosn w=0.72u l=0.18u ad=0.2268p pd=1.35u as=0.324p ps=2.34u
M1410 vdd a_28_150# a_200_432# vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.5832p ps=2.16u
M1411 vss CLK a_343_10# 0 cmosn w=0.54u l=0.18u ad=0.2187p pd=1.35u as=0.243p ps=1.98u
M1412 a_79_172# c0 s0 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1413 a_46_292# c0 a_89_224# 0 cmosn w=1.62u l=0.18u ad=1.6038p pd=5.22u as=0.4374p ps=2.16u
M1414 a_286_485# a_214_482# vss 0 cmosn w=1.08u l=0.18u ad=0.3888p pd=1.8u as=0.486p ps=3.06u
M1415 a_210_172# a_188_150# vdd vdd cmosp w=1.8u l=0.18u ad=0.324p pd=2.16u as=0.81p ps=4.5u
M1416 a_54_536# a_54_482# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1417 a_352_116# a_274_269# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1418 s2_reg a_440_10# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1419 a_273_10# a_217_10# a_264_10# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1420 a_241_10# a_199_10# a_233_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1421 a_374_482# a_480_593# vss 0 cmosn w=0.9u l=0.18u ad=0.486p pd=2.88u as=0.3078p ps=1.62u
M1422 a_97_10# a_55_10# a_89_10# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1423 s1 a_214_166# a_210_172# vdd cmosp w=1.8u l=0.18u ad=1.701p pd=3.69u as=0.324p ps=2.16u
M1424 vdd CLK a_239_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1425 a_193_287# a_158_292# vdd vdd cmosp w=2.16u l=0.18u ad=1.3608p pd=5.58u as=1.3608p ps=5.58u
M1426 vdd CLK a_527_593# vdd cmosp w=1.08u l=0.18u ad=0.4374p pd=1.89u as=0.486p ps=3.06u
M1427 a_89_368# a_65_368# a_81_368# vdd cmosp w=1.08u l=0.18u ad=1.1664p pd=4.32u as=0.2916p ps=1.62u
M1428 a_199_221# a_200_432# vss 0 cmosn w=0.9u l=0.18u ad=0.729p pd=3.42u as=0.567p ps=3.06u
M1429 a_401_593# a_383_593# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1430 a_27_502# a_152_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1431 a_347_502# a_440_701# vdd vdd cmosp w=1.8u l=0.18u ad=0.972p pd=4.68u as=0.5832p ps=2.52u
M1432 a_81_368# C0_in vss 0 cmosn w=0.72u l=0.18u ad=0.1944p pd=1.26u as=0.324p ps=2.34u
M1433 a_279_549# a_187_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.486p pd=3.06u as=0.3888p ps=1.8u
M1434 a_169_593# a_113_593# a_160_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1435 a_97_701# a_55_701# a_89_701# 0 cmosn w=0.72u l=0.18u ad=0.7776p pd=3.6u as=0.1944p ps=1.26u
M1436 a_201_224# a_199_221# a_158_224# 0 cmosn w=1.62u l=0.18u ad=0.4374p pd=2.16u as=0.4374p ps=2.16u
M1437 a_457_593# a_401_593# a_448_593# 0 cmosn w=0.72u l=0.18u ad=1.2312p pd=4.86u as=0.2268p ps=1.35u
M1438 a_239_172# a_81_287# s1 vdd cmosp w=1.8u l=0.18u ad=0.972p pd=2.88u as=1.701p ps=3.69u
M1439 a_352_485# a_347_502# vdd vdd cmosp w=1.08u l=0.18u ad=0.6804p pd=3.42u as=0.6804p ps=3.42u
M1440 vdd a_512_116# a_559_172# vdd cmosp w=1.8u l=0.18u ad=0.81p pd=4.5u as=0.972p ps=2.88u
M1441 vdd a_273_10# a_296_10# vdd cmosp w=1.08u l=0.18u ad=0.5832p pd=2.52u as=0.486p ps=3.06u
M1442 a_545_224# a_527_224# vss 0 cmosn w=0.54u l=0.18u ad=0.243p pd=1.98u as=0.2187p ps=1.35u
M1443 vss a_352_116# a_399_116# 0 cmosn w=0.9u l=0.18u ad=0.405p pd=2.7u as=0.486p ps=1.98u
C0 a_73_269# a_119_549# 0.03048f
C1 vdd a_97_10# 0.24684f
C2 clk_eval a_28_150# 0.02465f
C3 a_160_593# a_95_593# 0.0129f
C4 a_113_593# a_129_593# 0.09463f
C5 a_187_502# a_296_701# 0.08218f
C6 a_386_269# a_596_432# 0.00581f
C7 a_271_368# vss 0.13583f
C8 a_239_593# a_281_593# 0.11161f
C9 a_152_10# a_129_10# 0.33767f
C10 a_24_593# vdd 0.25496f
C11 a_188_150# clk_eval 0.18898f
C12 a_185_269# a_200_368# 0
C13 a_214_536# a_192_485# 0.02535f
C14 vdd a_279_549# 0.4455f
C15 a_89_368# a_112_368# 0.04268f
C16 a_169_593# a_192_593# 0.33767f
C17 a_507_502# a_606_485# 0
C18 a_401_593# vss 0.08368f
C19 a_46_292# a_46_224# 0.14545f
C20 a_264_10# vss 0.06202f
C21 CLK a_241_10# 0
C22 a_47_368# CLK 0.13424f
C23 clk_eval a_199_221# 0.01491f
C24 a_521_701# vdd 0.13526f
C25 c3 clk_eval 0
C26 s1 a_192_116# 0.01918f
C27 s1 a_233_10# 0.22518f
C28 vss a_281_593# 0.06446f
C29 a_199_701# a_217_701# 0.21354f
C30 a_129_701# a_120_701# 0
C31 a_311_221# a_297_269# 0.07368f
C32 a_527_593# a_561_593# 0.10119f
C33 CLK s2 0.01041f
C34 CLK a_417_593# 0
C35 a_487_10# a_529_10# 0.11161f
C36 a_534_166# vdd 0.21134f
C37 a_47_368# a_112_368# 0.0129f
C38 a_273_593# B1_in 0.22518f
C39 vdd a_296_10# 0.2529f
C40 a_28_150# a_46_292# 0.20979f
C41 a_192_116# a_193_287# 0
C42 a_199_701# a_233_701# 0.10119f
C43 vdd B1_in 0.14001f
C44 a_343_10# a_377_10# 0.10119f
C45 a_569_593# vss 0.06446f
C46 A1_in a_217_701# 0.1855f
C47 a_374_166# s2 0.10812f
C48 CLK a_120_701# 0
C49 a_97_701# vdd 0.24684f
C50 a_561_701# vss 0.02386f
C51 a_561_224# c4 0.22518f
C52 a_386_269# vss 0.25527f
C53 a_417_701# a_440_701# 0.33767f
C54 a_210_172# a_193_287# 0
C55 a_214_536# vss 0.0838f
C56 a_527_593# CLK 0.13427f
C57 a_385_701# a_343_701# 0.11161f
C58 a_264_701# a_241_701# 0.04268f
C59 a_169_593# vss 0.02386f
C60 a_436_432# a_386_269# 0.05814f
C61 a_273_701# a_296_701# 0.33767f
C62 vdd a_512_485# 0.23388f
C63 A1_in a_233_701# 0.22518f
C64 a_54_482# CLK 0
C65 CLK a_360_432# 0
C66 a_188_150# a_257_426# 0.0105f
C67 vss a_158_292# 0.30303f
C68 a_552_10# a_561_10# 0
C69 s1 a_193_287# 0
C70 vss a_32_116# 0.07518f
C71 CLK a_152_10# 0
C72 a_89_10# vss 0.06199f
C73 CLK a_377_10# 0
C74 s2 a_473_116# 0.13582f
C75 a_487_10# a_552_10# 0.0129f
C76 vdd a_187_502# 0.6518f
C77 a_601_593# a_592_593# 0
C78 a_374_482# a_274_269# 0.24921f
C79 vdd a_81_368# 0.13526f
C80 a_73_701# a_89_701# 0.09463f
C81 a_55_701# a_120_701# 0.0129f
C82 a_423_296# a_386_269# 0
C83 a_534_482# a_386_269# 0
C84 clk_eval a_270_292# 0.06234f
C85 a_361_701# A2_in 0.1855f
C86 a_425_593# a_347_502# 0
C87 a_119_549# a_54_536# 0.09794f
C88 a_121_368# a_47_368# 0.16426f
C89 vdd A3_in 0.14946f
C90 CLK A2_in 0.0166f
C91 vss s3 0.23839f
C92 a_79_172# a_28_150# 0
C93 a_73_269# a_81_287# 0.02312f
C94 c0 a_386_269# 0.00981f
C95 vdd a_313_116# 0.06453f
C96 a_95_593# vss 0.04879f
C97 a_377_701# A2_in 0.22518f
C98 a_487_701# vss 0.04879f
C99 a_73_269# CLK 0.02022f
C100 a_487_701# a_505_701# 0.21354f
C101 a_352_485# vss 0.06455f
C102 c0 a_158_292# 0.11619f
C103 a_113_593# a_95_593# 0.21354f
C104 a_210_545# a_187_502# 0
C105 vdd a_398_545# 0
C106 a_214_536# a_279_549# 0.09794f
C107 a_185_269# a_311_221# 0.1151f
C108 vdd a_529_10# 0.24684f
C109 vdd a_199_701# 0.39474f
C110 c0 a_32_116# 0.00333f
C111 c3 c4 0.11825f
C112 a_552_701# a_529_701# 0.04268f
C113 CLK a_200_432# 0
C114 clk_eval vss 0.34857f
C115 a_347_502# B2_in 0.09965f
C116 a_545_224# vss 0.08368f
C117 a_440_10# vdd 0.2529f
C118 a_89_10# a_97_10# 0
C119 a_120_10# a_73_10# 0.1807f
C120 a_521_10# a_505_10# 0.09463f
C121 a_81_287# a_192_116# 0.00333f
C122 a_32_485# clk_eval 0.00144f
C123 a_361_10# vss 0.08368f
C124 vdd a_417_701# 0.18816f
C125 a_360_368# a_360_432# 0
C126 a_201_224# vss 0
C127 a_383_593# CLK 0.13455f
C128 vdd a_273_701# 0.18816f
C129 a_592_593# vss 0.06202f
C130 a_311_221# vdd 0.21653f
C131 CLK a_233_10# 0
C132 vdd C0_in 0.14004f
C133 a_89_368# vdd 0.24684f
C134 CLK s2_reg 0
C135 CLK A0_in 0.0166f
C136 vdd A1_in 0.14077f
C137 CLK a_257_593# 0.01562f
C138 a_545_224# a_569_224# 0.10882f
C139 a_527_224# a_601_224# 0.16426f
C140 a_73_10# vss 0.08368f
C141 a_382_224# vss 0.13434f
C142 a_409_269# a_382_292# 0.04292f
C143 vss a_46_292# 0.30303f
C144 a_507_502# vss 0.10504f
C145 a_408_701# a_361_701# 0.1807f
C146 a_480_593# a_374_482# 0.08218f
C147 s1 a_81_287# 0.21764f
C148 vdd a_241_10# 0.24684f
C149 a_596_432# a_423_221# 0.05814f
C150 vdd a_552_10# 0.13546f
C151 a_47_368# vdd 0.39474f
C152 a_512_485# a_386_269# 0
C153 a_408_701# CLK 0
C154 c0 clk_eval 0.03932f
C155 a_199_221# a_274_269# 0.49477f
C156 a_199_10# a_241_10# 0.11161f
C157 vdd s2 0.32382f
C158 CLK s1 0.01041f
C159 CLK a_507_368# 0.00206f
C160 c3 a_274_269# 0.03988f
C161 a_65_368# a_28_150# 0.0104f
C162 vdd a_417_593# 0.13526f
C163 a_347_502# vss 0.11006f
C164 a_601_224# a_592_224# 0
C165 a_534_166# s3 0.10812f
C166 a_55_701# A0_in 0.05769f
C167 a_137_593# CLK 0
C168 a_81_287# a_193_287# 0.02043f
C169 a_521_701# a_487_701# 0.10119f
C170 vdd a_311_296# 0
C171 c0 a_201_224# 0
C172 a_73_269# a_121_368# 0.01963f
C173 a_347_502# a_439_549# 0.11139f
C174 a_432_396# a_507_368# 0.00744f
C175 a_214_536# a_187_502# 0.05262f
C176 a_352_116# vss 0.07518f
C177 a_54_482# a_27_502# 0.25786f
C178 a_50_116# a_32_116# 0
C179 a_527_593# a_545_593# 0.21354f
C180 a_385_10# a_377_10# 0
C181 vdd a_78_545# 0
C182 a_273_10# vss 0.02386f
C183 a_185_269# a_360_432# 0
C184 a_493_368# vss 0
C185 a_507_502# a_534_482# 0.21034f
C186 a_89_224# a_46_224# 0
C187 vdd a_120_701# 0.13546f
C188 a_238_545# vdd 0
C189 a_409_269# a_507_368# 0.05129f
C190 a_382_224# c0 0.02774f
C191 a_527_593# vdd 0.39474f
C192 a_28_150# a_46_224# 0.00336f
C193 a_73_701# vss 0.08368f
C194 c0 a_46_292# 0.11593f
C195 a_55_10# a_129_10# 0.16426f
C196 a_73_10# a_97_10# 0.10882f
C197 a_374_166# a_193_287# 0.24511f
C198 a_382_224# a_391_224# 0
C199 a_54_482# vdd 0.51547f
C200 a_558_545# a_534_482# 0.00678f
C201 vdd a_360_432# 0.18936f
C202 a_188_150# a_214_482# 0.24921f
C203 vss a_423_221# 0.0477f
C204 a_534_536# vss 0.0838f
C205 CLK a_129_10# 0
C206 a_584_10# vss 0.0646f
C207 a_370_172# a_193_287# 0
C208 c4 vss 0.07103f
C209 vdd a_377_10# 0.13526f
C210 a_152_10# s0_reg 0.08218f
C211 vdd a_152_10# 0.2529f
C212 a_44_593# CLK 0
C213 s0 a_54_166# 0.10812f
C214 vdd a_87_296# 0
C215 a_304_593# a_313_593# 0
C216 a_188_150# a_28_150# 0.09843f
C217 a_297_269# a_270_224# 0.00456f
C218 a_264_701# vss 0.06202f
C219 a_527_224# a_592_224# 0.0129f
C220 a_73_269# a_185_269# 0
C221 a_241_10# a_264_10# 0.04268f
C222 vss a_343_701# 0.04879f
C223 a_274_269# a_270_292# 0.10674f
C224 a_144_368# vss 0.0646f
C225 a_559_116# s3 0
C226 vdd A2_in 0.14077f
C227 a_383_593# a_448_593# 0.0129f
C228 a_401_593# a_417_593# 0.09463f
C229 a_527_224# CLK 0.13479f
C230 a_167_224# a_81_287# 0
C231 a_423_296# a_423_221# 0.00647f
C232 a_54_482# a_129_593# 0
C233 a_530_116# vss 0
C234 a_534_482# a_534_536# 0.36209f
C235 a_446_485# a_347_502# 0
C236 a_185_269# a_200_432# 0
C237 a_188_150# a_199_221# 0.20184f
C238 a_512_116# CLK 0.0104f
C239 a_487_701# A3_in 0.05735f
C240 a_313_593# a_214_482# 0.0017f
C241 a_432_396# a_527_224# 0.00418f
C242 a_73_269# vdd 0.29356f
C243 a_624_593# vdd 0.2529f
C244 CLK a_343_10# 0.13455f
C245 a_239_116# vss 0
C246 a_370_485# vss 0
C247 a_185_269# a_382_292# 0.11095f
C248 a_432_396# a_512_116# 0.1924f
C249 c0 a_423_221# 0.07252f
C250 a_398_485# a_352_485# 0
C251 a_79_172# c0 0.00635f
C252 CLK a_129_701# 0
C253 c0 c4 0.0512f
C254 vdd a_200_432# 0.18936f
C255 B3_in vss 0.03119f
C256 vss a_274_269# 0.06395f
C257 a_507_502# a_512_485# 0.20391f
C258 a_370_116# vss 0
C259 vss a_374_482# 0.11584f
C260 a_505_10# vss 0.08368f
C261 a_152_701# vss 0.0646f
C262 CLK a_55_10# 0.13424f
C263 vdd a_382_292# 0.37459f
C264 a_439_549# a_374_482# 0.0093f
C265 a_273_10# a_296_10# 0.33767f
C266 a_436_432# a_274_269# 0.06253f
C267 CLK a_361_701# 0.01595f
C268 a_417_10# vss 0.02386f
C269 a_383_593# vdd 0.39474f
C270 vdd a_192_116# 0.24882f
C271 vdd a_233_10# 0.13526f
C272 a_192_485# a_214_482# 0.00295f
C273 a_144_368# c0 0.08218f
C274 a_273_593# a_257_593# 0.09463f
C275 a_304_593# a_239_593# 0.0129f
C276 CLK s1_reg 0
C277 vdd s2_reg 0.13371f
C278 vdd A0_in 0.14077f
C279 a_78_485# vss 0
C280 a_377_701# a_361_701# 0.09463f
C281 a_385_701# vss 0.06446f
C282 vdd a_257_593# 0.30112f
C283 vss a_241_701# 0.06446f
C284 a_199_10# a_233_10# 0.10119f
C285 a_257_368# vss 0
C286 CLK a_377_701# 0
C287 a_432_396# CLK 0.27326f
C288 a_65_368# vss 0.08368f
C289 a_561_224# vss 0.06199f
C290 a_569_593# a_527_593# 0.11161f
C291 a_32_485# a_78_485# 0
C292 a_158_224# a_193_287# 0.002f
C293 vdd a_210_172# 0
C294 a_336_593# a_214_482# 0.08218f
C295 a_119_549# a_27_502# 0.11139f
C296 CLK a_112_368# 0
C297 a_55_701# a_129_701# 0.16426f
C298 a_73_701# a_97_701# 0.10882f
C299 a_188_150# a_192_485# 0.01852f
C300 s0 a_55_10# 0.05769f
C301 a_210_485# vss 0
C302 a_304_593# vss 0.06202f
C303 a_409_269# CLK 0.0104f
C304 a_79_116# s0 0
C305 a_311_221# clk_eval 0.01491f
C306 a_408_701# vdd 0.13546f
C307 a_185_269# a_193_287# 0.02312f
C308 a_529_701# vdd 0.24684f
C309 a_126_485# a_119_549# 0
C310 a_199_221# a_596_432# 0.07921f
C311 CLK s0 0.01041f
C312 vdd s1 0.32382f
C313 a_217_10# vss 0.08368f
C314 vdd a_507_368# 0.22829f
C315 c0 a_274_269# 0.10058f
C316 a_569_224# a_561_224# 0
C317 a_521_10# vss 0.06199f
C318 a_169_593# a_54_482# 0.00197f
C319 a_297_269# CLK 0.01946f
C320 a_606_485# vss 0
C321 a_279_224# a_270_292# 0
C322 a_409_269# a_432_396# 0.0104f
C323 vss B0_in 0.03994f
C324 a_188_150# a_214_166# 0.02727f
C325 a_119_549# vdd 0.4455f
C326 a_54_536# a_27_502# 0.05261f
C327 a_137_593# vdd 0.24684f
C328 a_55_701# CLK 0.13424f
C329 a_264_701# B1_in 0
C330 s1 a_199_10# 0.05769f
C331 a_185_269# a_270_224# 0.00123f
C332 vss a_46_224# 0.17946f
C333 a_457_593# a_383_593# 0.16426f
C334 a_558_485# a_386_269# 0
C335 a_524_390# a_507_368# 0.15356f
C336 a_534_536# a_512_485# 0.02535f
C337 a_432_396# a_297_269# 0.112f
C338 vss a_214_482# 0.1183f
C339 c3 a_270_292# 0.04416f
C340 a_601_224# vdd 0.18816f
C341 vdd a_193_287# 0.77534f
C342 a_113_593# B0_in 0.1855f
C343 a_89_224# vss 0
C344 CLK a_217_701# 0.01595f
C345 a_188_150# a_153_116# 0
C346 vdd a_54_166# 0.21134f
C347 vdd a_270_224# 0.00794f
C348 a_487_10# CLK 0.13455f
C349 a_28_150# vss 0.08425f
C350 a_54_536# vdd 0.21367f
C351 a_347_502# a_398_545# 0
C352 a_409_269# a_297_269# 0.02013f
C353 vss a_89_701# 0.06199f
C354 a_383_593# a_401_593# 0.21354f
C355 a_188_150# vss 0.05582f
C356 CLK a_233_701# 0
C357 CLK a_440_701# 0
C358 clk_eval a_311_296# 0
C359 a_279_224# vss 0
C360 CLK a_296_701# 0
C361 a_32_485# a_28_150# 0.01852f
C362 a_352_116# a_399_116# 0
C363 a_480_593# vss 0.0646f
C364 s2 a_361_10# 0.1855f
C365 a_336_593# a_313_593# 0.33767f
C366 a_121_368# CLK 0
C367 a_347_502# a_417_701# 0.0017f
C368 a_160_593# vss 0.06202f
C369 a_54_482# a_95_593# 0
C370 a_129_10# s0_reg 0.0017f
C371 a_137_593# a_129_593# 0
C372 vdd a_129_10# 0.18816f
C373 a_601_224# c4_reg 0.0017f
C374 a_199_221# vss 0.11928f
C375 c3 vss 0.06448f
C376 a_167_224# a_158_224# 0
C377 a_257_593# a_281_593# 0.10882f
C378 a_239_593# a_313_593# 0.16426f
C379 a_44_593# vdd 0.28878f
C380 a_385_10# a_343_10# 0.11161f
C381 a_288_390# CLK 0.06783f
C382 c0 a_46_224# 0.02774f
C383 vdd a_374_536# 0.21367f
C384 a_113_593# a_160_593# 0.1807f
C385 a_121_368# a_112_368# 0
C386 c0 a_89_224# 0
C387 a_425_593# vss 0.06446f
C388 a_386_269# a_382_292# 0.10241f
C389 vss a_624_224# 0.0646f
C390 a_552_701# vdd 0.13546f
C391 vss a_313_593# 0.02386f
C392 a_158_224# a_81_287# 0
C393 a_527_224# vdd 0.39474f
C394 a_527_593# a_592_593# 0.0129f
C395 a_545_593# a_561_593# 0.09463f
C396 c0 a_28_150# 0.33844f
C397 a_129_701# a_27_502# 0.0017f
C398 a_279_549# a_214_482# 0.0093f
C399 CLK a_448_593# 0
C400 a_487_10# a_561_10# 0.16426f
C401 a_512_116# vdd 0.24882f
C402 a_188_150# c0 0.11507f
C403 a_210_116# vss 0
C404 a_385_10# CLK 0
C405 vdd a_343_10# 0.39474f
C406 clk_eval a_87_296# 0
C407 a_561_593# vdd 0.13526f
C408 a_199_701# a_264_701# 0.0129f
C409 a_217_701# a_233_701# 0.09463f
C410 a_347_502# a_417_593# 0.0325f
C411 a_185_269# a_81_287# 0
C412 a_343_10# a_408_10# 0.0129f
C413 a_361_10# a_377_10# 0.09463f
C414 a_601_593# vss 0.02386f
C415 a_352_116# s2 0.01918f
C416 vdd a_129_701# 0.18816f
C417 CLK a_27_502# 0.18936f
C418 c0 a_199_221# 0.12009f
C419 c0 c3 0.05103f
C420 a_185_269# CLK 0
C421 B2_in vss 0.03119f
C422 a_507_502# a_527_593# 0.01541f
C423 a_596_432# vss 0.06451f
C424 a_436_368# a_274_269# 0
C425 CLK a_497_224# 0
C426 a_192_485# vss 0.06455f
C427 a_239_172# a_193_287# 0
C428 vdd a_55_10# 0.39474f
C429 a_545_593# CLK 0.0153f
C430 a_417_701# a_343_701# 0.16426f
C431 a_592_224# vdd 0.13546f
C432 a_264_701# a_273_701# 0
C433 a_192_593# vss 0.0646f
C434 vdd a_81_287# 0.44854f
C435 a_28_150# a_200_368# 0
C436 vdd a_361_701# 0.30112f
C437 vdd a_599_549# 0.4455f
C438 a_73_269# clk_eval 0.09489f
C439 a_273_593# CLK 0
C440 s3_reg a_561_10# 0.0017f
C441 CLK s0_reg 0
C442 vdd CLK 4.8757f
C443 a_65_368# a_81_368# 0.09463f
C444 vss a_270_292# 0.09001f
C445 vdd s1_reg 0.13371f
C446 a_524_390# a_599_549# 0.03048f
C447 a_336_593# vss 0.0646f
C448 vss a_214_166# 0.02194f
C449 a_409_269# a_185_269# 0.15456f
C450 a_120_10# vss 0.06202f
C451 a_524_390# CLK 0.07691f
C452 CLK a_408_10# 0
C453 CLK a_199_10# 0.13455f
C454 vdd a_377_701# 0.13526f
C455 a_432_396# vdd 0.70202f
C456 a_601_593# a_534_482# 0.0017f
C457 a_374_482# a_398_545# 0.00675f
C458 s2 c4 0
C459 a_505_10# a_529_10# 0.10882f
C460 vss a_239_593# 0.04879f
C461 a_185_269# a_297_269# 0.14282f
C462 vdd a_112_368# 0.13546f
C463 a_73_701# a_120_701# 0.1807f
C464 a_97_701# a_89_701# 0
C465 a_534_166# c3 0.2451f
C466 a_432_396# a_524_390# 0.14137f
C467 clk_eval a_382_292# 0.06169f
C468 a_374_166# vdd 0.21134f
C469 a_193_287# a_158_292# 0.04416f
C470 a_153_116# vss 0.02103f
C471 a_409_269# vdd 0.16549f
C472 a_417_10# a_440_10# 0.33767f
C473 a_633_116# vdd 0.06453f
C474 a_187_502# a_214_482# 0.26048f
C475 a_199_701# a_241_701# 0.11161f
C476 vdd s0 0.32382f
C477 a_73_269# a_46_292# 0.04292f
C478 a_311_221# a_274_269# 0.01886f
C479 vdd a_370_172# 0
C480 a_409_269# a_524_390# 0
C481 a_54_166# a_32_116# 0.01142f
C482 a_297_269# vdd 0.28155f
C483 a_505_701# vss 0.08368f
C484 a_55_701# vdd 0.39474f
C485 a_129_593# CLK 0
C486 a_439_549# vss 0.07477f
C487 a_487_701# a_529_701# 0.11161f
C488 a_436_432# vss 0.06451f
C489 c0 a_270_292# 0.11615f
C490 a_457_593# CLK 0
C491 a_32_485# vss 0.06455f
C492 a_199_221# a_596_368# 0
C493 a_113_593# vss 0.08368f
C494 a_137_593# a_95_593# 0.11161f
C495 a_188_150# a_187_502# 0.01784f
C496 vdd a_473_116# 0.06453f
C497 vdd a_217_701# 0.30112f
C498 a_185_269# a_360_368# 0
C499 a_50_172# vdd 0
C500 a_382_224# a_382_292# 0.14545f
C501 vdd a_561_10# 0.18816f
C502 vdd a_584_701# 0.2529f
C503 a_552_701# a_561_701# 0
C504 CLK a_271_368# 0
C505 a_73_269# a_257_426# 0.00339f
C506 a_569_224# vss 0.06446f
C507 a_65_368# C0_in 0.1855f
C508 a_530_485# a_386_269# 0
C509 a_487_10# vdd 0.39474f
C510 a_120_10# a_97_10# 0.04268f
C511 a_521_10# a_529_10# 0
C512 a_552_10# a_505_10# 0.1807f
C513 a_65_368# a_89_368# 0.10882f
C514 a_633_116# c4_reg 0
C515 s2 a_274_269# 0
C516 s2 a_370_116# 0
C517 a_288_390# a_185_269# 0
C518 vdd a_440_701# 0.2529f
C519 vdd a_233_701# 0.13526f
C520 a_569_593# a_561_593# 0
C521 a_401_593# CLK 0.01595f
C522 a_534_482# vss 0.10109f
C523 vdd a_296_701# 0.2529f
C524 CLK a_264_10# 0
C525 a_121_368# vdd 0.18816f
C526 clk_eval a_193_287# 0
C527 CLK a_281_593# 0
C528 a_239_172# a_81_287# 0.00635f
C529 a_383_593# a_347_502# 0.01029f
C530 c0 vss 0.24029f
C531 a_65_368# a_47_368# 0.21354f
C532 a_559_172# vdd 0
C533 a_288_390# vdd 0.18609f
C534 a_97_10# vss 0.06446f
C535 a_270_224# clk_eval 0.00336f
C536 a_54_536# clk_eval 0
C537 a_391_224# vss 0
C538 a_201_224# a_193_287# 0.00569f
C539 a_167_224# a_158_292# 0
C540 a_527_593# B3_in 0.05735f
C541 a_24_593# vss 0.05401f
C542 vdd s3_reg 0.13371f
C543 a_185_269# a_158_224# 0.00456f
C544 A2_in a_343_701# 0.05769f
C545 a_596_432# a_596_368# 0
C546 a_279_549# vss 0.07477f
C547 a_374_536# a_352_485# 0.02535f
C548 a_217_10# a_241_10# 0.10882f
C549 C0_in a_28_150# 0.02961f
C550 a_360_432# a_274_269# 0.00581f
C551 CLK a_386_269# 0.02011f
C552 a_89_368# a_28_150# 0.00892f
C553 B1_in a_239_593# 0.05743f
C554 vdd a_370_545# 0
C555 vdd a_448_593# 0.13546f
C556 a_521_701# vss 0.06199f
C557 a_446_485# vss 0
C558 a_73_701# A0_in 0.1855f
C559 a_512_116# s3 0.01947f
C560 a_552_701# a_487_701# 0.0129f
C561 a_169_593# CLK 0
C562 a_521_701# a_505_701# 0.09463f
C563 a_423_221# a_382_292# 0.19701f
C564 a_44_593# clk_eval 0.06299f
C565 a_81_287# a_158_292# 0
C566 vdd a_158_224# 0.00794f
C567 a_73_269# a_144_368# 0.00243f
C568 a_446_485# a_439_549# 0
C569 a_385_10# vdd 0.24684f
C570 a_200_368# vss 0
C571 a_432_396# a_386_269# 0.04235f
C572 a_89_10# a_55_10# 0.10119f
C573 a_192_485# a_187_502# 0.20392f
C574 c4 a_382_292# 0.04416f
C575 a_534_166# vss 0.02194f
C576 a_126_485# a_27_502# 0
C577 a_79_116# a_32_116# 0
C578 a_385_10# a_408_10# 0.04268f
C579 a_296_10# vss 0.0646f
C580 a_311_221# a_199_221# 0.01886f
C581 vdd a_27_502# 0.56069f
C582 a_311_221# c3 0.12932f
C583 a_185_269# vdd 0.36342f
C584 B1_in vss 0.03994f
C585 CLK a_89_10# 0
C586 a_409_269# a_386_269# 0.03087f
C587 a_493_368# a_507_368# 0
C588 a_47_368# a_28_150# 0.0104f
C589 vdd a_497_224# 0.06453f
C590 a_545_593# vdd 0.30112f
C591 a_527_224# a_545_224# 0.21354f
C592 B0_in a_120_701# 0
C593 a_97_701# vss 0.06446f
C594 a_297_269# a_386_269# 0.1745f
C595 a_288_390# a_271_368# 0.15323f
C596 a_382_224# a_425_224# 0
C597 a_352_116# a_193_287# 0.00364f
C598 a_273_593# vdd 0.13526f
C599 a_187_502# a_239_593# 0.02087f
C600 vdd s0_reg 0.13371f
C601 CLK s3 0.02088f
C602 a_238_545# a_214_482# 0.00675f
C603 vss a_596_368# 0
C604 a_512_485# vss 0.06455f
C605 a_54_482# B0_in 0
C606 a_50_116# vss 0
C607 a_457_593# a_448_593# 0
C608 vdd a_199_10# 0.39474f
C609 a_399_172# a_193_287# 0.00636f
C610 a_561_701# a_584_701# 0.33767f
C611 a_524_390# vdd 0.38735f
C612 vdd a_408_10# 0.13546f
C613 a_343_10# a_361_10# 0.21354f
C614 a_95_593# CLK 0.13352f
C615 a_432_396# s3 0
C616 a_487_701# CLK 0.14968f
C617 s0 a_32_116# 0.01918f
C618 a_239_116# a_192_116# 0
C619 s0 a_89_10# 0.22518f
C620 vdd a_199_296# 0
C621 a_545_224# a_592_224# 0.1807f
C622 a_187_502# vss 0.11285f
C623 clk_eval a_81_287# 0
C624 a_408_701# a_343_701# 0.0129f
C625 a_73_269# a_65_368# 0
C626 a_81_368# vss 0.06199f
C627 a_347_502# a_374_536# 0.05262f
C628 a_633_116# s3 0.13582f
C629 a_54_482# a_28_150# 0.24921f
C630 a_425_593# a_417_593# 0
C631 a_401_593# a_448_593# 0.1807f
C632 CLK clk_eval 0
C633 c4 a_193_287# 0
C634 a_545_224# CLK 0.01563f
C635 vdd c4_reg 0.14616f
C636 a_201_224# a_81_287# 0
C637 a_436_368# vss 0
C638 a_185_269# a_271_368# 0.05177f
C639 A3_in vss 0.03032f
C640 a_559_116# vss 0
C641 a_534_482# a_512_485# 0.00296f
C642 a_507_502# a_561_593# 0
C643 a_505_701# A3_in 0.18456f
C644 a_210_545# vdd 0
C645 CLK a_361_10# 0.01595f
C646 a_313_224# c3 0.00569f
C647 a_129_593# vdd 0.13526f
C648 a_436_368# a_436_432# 0
C649 a_417_10# s2_reg 0.0017f
C650 a_313_116# vss 0.02103f
C651 a_493_426# a_507_368# 0
C652 a_398_485# vss 0
C653 a_311_221# a_270_292# 0.19701f
C654 a_457_593# vdd 0.18816f
C655 a_238_485# a_192_485# 0
C656 a_160_593# a_54_482# 0
C657 a_28_150# a_87_296# 0.00647f
C658 s1 a_239_116# 0
C659 a_55_10# a_73_10# 0.21354f
C660 a_199_221# a_360_432# 0.07921f
C661 a_73_269# a_46_224# 0.00456f
C662 vdd a_271_368# 0.22829f
C663 a_81_287# a_46_292# 0.04441f
C664 a_487_10# s3 0.05769f
C665 a_507_502# a_599_549# 0.11139f
C666 a_425_224# c4 0.00569f
C667 a_399_116# vss 0
C668 CLK a_73_10# 0.01595f
C669 a_199_701# vss 0.04879f
C670 a_529_10# vss 0.06446f
C671 a_297_269# clk_eval 0.00973f
C672 B2_in a_417_593# 0.22426f
C673 a_507_502# CLK 0.14192f
C674 a_440_10# vss 0.0646f
C675 a_401_593# vdd 0.30112f
C676 vdd a_264_10# 0.13546f
C677 a_273_593# a_281_593# 0
C678 a_304_593# a_257_593# 0.1807f
C679 a_73_269# a_28_150# 0.20962f
C680 a_417_701# vss 0.02386f
C681 a_408_701# a_385_701# 0.04268f
C682 a_507_502# a_432_396# 0.01791f
C683 vdd a_281_593# 0.24684f
C684 a_199_10# a_264_10# 0.0129f
C685 a_217_10# a_233_10# 0.09463f
C686 vss a_273_701# 0.02386f
C687 a_73_269# a_188_150# 0.16295f
C688 a_311_221# vss 0.05064f
C689 C0_in vss 0.03119f
C690 a_187_502# a_279_549# 0.11139f
C691 a_274_269# a_193_287# 0.07102f
C692 A1_in vss 0.03032f
C693 a_347_502# CLK 0.05605f
C694 a_89_368# vss 0.06446f
C695 a_601_593# a_527_593# 0.16426f
C696 a_569_593# a_545_593# 0.10882f
C697 a_527_224# c4 0.05769f
C698 a_158_224# a_158_292# 0.14545f
C699 a_409_269# a_382_224# 0.00456f
C700 vdd a_239_172# 0
C701 a_185_269# a_386_269# 0.02485f
C702 a_28_150# a_200_432# 0.06253f
C703 CLK a_257_426# 0
C704 a_270_224# a_274_269# 0.04389f
C705 s0 a_73_10# 0.1855f
C706 a_73_269# a_199_221# 0.0373f
C707 a_188_150# a_200_432# 0.03091f
C708 a_238_485# vss 0
C709 a_569_593# vdd 0.24684f
C710 a_273_10# s1_reg 0.0017f
C711 CLK a_273_10# 0
C712 a_493_368# CLK 0.00255f
C713 a_561_701# vdd 0.18816f
C714 a_185_269# a_158_292# 0.04292f
C715 a_192_593# a_54_482# 0.08242f
C716 a_241_10# vss 0.06446f
C717 a_552_10# vss 0.06202f
C718 vdd a_386_269# 0.5513f
C719 a_47_368# vss 0.04879f
C720 a_521_701# A3_in 0.22518f
C721 a_200_432# a_199_221# 0.05814f
C722 a_214_536# vdd 0.21367f
C723 a_188_150# a_192_116# 0.19208f
C724 A0_in a_89_701# 0.22518f
C725 a_73_701# CLK 0.01595f
C726 s1 a_217_10# 0.1855f
C727 a_187_502# B1_in 0.09032f
C728 a_169_593# vdd 0.18816f
C729 a_524_390# a_386_269# 0.01041f
C730 a_374_166# a_352_116# 0.01142f
C731 s2 vss 0.21356f
C732 a_534_536# a_599_549# 0.09794f
C733 a_297_269# a_347_502# 0
C734 vss a_417_593# 0.06199f
C735 a_507_502# a_584_701# 0.08218f
C736 a_512_116# a_530_116# 0
C737 vdd a_158_292# 0.37459f
C738 CLK a_423_221# 0.05758f
C739 a_374_536# a_274_269# 0.10046f
C740 CLK a_530_172# 0.0084f
C741 a_374_536# a_374_482# 0.36178f
C742 a_311_221# c0 0.20301f
C743 vdd a_32_116# 0.24882f
C744 vdd a_89_10# 0.13526f
C745 CLK c4 0.01006f
C746 a_432_396# a_423_221# 0.00973f
C747 a_432_396# a_534_536# 0.10046f
C748 vss a_120_701# 0.06202f
C749 a_361_701# a_343_701# 0.21354f
C750 a_95_593# a_27_502# 0.03131f
C751 a_601_593# a_624_593# 0.33767f
C752 a_383_593# a_425_593# 0.11161f
C753 a_432_396# c4 0.01006f
C754 CLK a_264_701# 0
C755 clk_eval a_158_224# 0.00336f
C756 CLK a_343_701# 0.13455f
C757 a_313_224# vss 0
C758 a_527_593# vss 0.04879f
C759 a_561_593# B3_in 0.22518f
C760 a_144_368# CLK 0
C761 vdd s3 0.32382f
C762 a_55_701# a_73_701# 0.21354f
C763 a_409_269# a_423_221# 0.06421f
C764 a_347_502# a_440_701# 0.08218f
C765 a_374_166# c4 0
C766 a_377_701# a_343_701# 0.10119f
C767 a_54_482# vss 0.29655f
C768 a_409_269# c4 0.02312f
C769 a_360_432# vss 0.06451f
C770 clk_eval a_27_502# 0.13312f
C771 a_201_224# a_158_224# 0
C772 a_385_10# a_361_10# 0.10882f
C773 a_417_10# a_343_10# 0.16426f
C774 a_493_426# CLK 0.00789f
C775 a_95_593# vdd 0.39474f
C776 a_210_116# a_192_116# 0
C777 a_530_116# CLK 0.0042f
C778 a_185_269# clk_eval 0.01928f
C779 a_487_701# vdd 0.39474f
C780 a_28_150# a_54_166# 0.02728f
C781 a_188_150# a_193_287# 0
C782 a_129_701# a_152_701# 0.33767f
C783 a_54_482# a_32_485# 0.00295f
C784 vdd a_352_485# 0.23388f
C785 a_527_224# a_561_224# 0.10119f
C786 a_558_485# vss 0
C787 a_113_593# a_54_482# 0
C788 a_137_593# a_160_593# 0.04268f
C789 a_152_10# vss 0.0646f
C790 a_377_10# vss 0.06199f
C791 a_493_426# a_432_396# 0.02283f
C792 a_54_536# a_28_150# 0.10046f
C793 a_383_593# B2_in 0.05735f
C794 a_288_390# a_257_426# 0.00719f
C795 a_279_224# a_270_224# 0
C796 a_199_221# a_193_287# 0.12932f
C797 vdd clk_eval 1.47019f
C798 a_561_10# a_584_10# 0.33767f
C799 c3 a_193_287# 0.11943f
C800 a_545_224# vdd 0.30112f
C801 a_545_593# a_592_593# 0.1807f
C802 a_473_116# c4 0
C803 c4_reg s3 0
C804 CLK a_374_482# 0.00357f
C805 CLK a_274_269# 0.16134f
C806 A2_in vss 0.03032f
C807 CLK a_505_10# 0.01595f
C808 CLK a_152_701# 0
C809 c3 a_270_224# 0.002f
C810 a_313_224# c0 0
C811 vdd a_361_10# 0.30112f
C812 a_417_10# CLK 0
C813 clk_eval a_199_296# 0
C814 a_493_426# a_297_269# 0.00338f
C815 a_592_593# vdd 0.13546f
C816 a_185_269# a_382_224# 0.00123f
C817 a_361_701# a_385_701# 0.10882f
C818 a_347_502# a_370_545# 0
C819 a_432_396# a_274_269# 0.09841f
C820 a_601_224# a_624_224# 0.33767f
C821 a_217_701# a_264_701# 0.1807f
C822 a_361_10# a_408_10# 0.1807f
C823 a_73_269# vss 0.17396f
C824 a_624_593# vss 0.0646f
C825 a_214_166# a_192_116# 0.01142f
C826 a_95_593# a_129_593# 0.10119f
C827 CLK a_385_701# 0
C828 CLK a_241_701# 0
C829 a_507_502# a_545_593# 0.03169f
C830 a_374_166# a_274_269# 0.02727f
C831 a_65_368# CLK 0.01595f
C832 a_377_701# a_385_701# 0
C833 vdd a_73_10# 0.30112f
C834 a_382_224# vdd 0.00794f
C835 a_187_502# a_273_701# 0.0017f
C836 a_200_432# vss 0.06451f
C837 vdd a_46_292# 0.37459f
C838 a_239_593# a_257_593# 0.21354f
C839 vdd a_50_545# 0
C840 a_507_502# vdd 0.6821f
C841 a_304_593# CLK 0
C842 a_297_269# a_274_269# 0.03148f
C843 s3_reg a_584_10# 0.08218f
C844 C0_in a_81_368# 0.22518f
C845 vss a_382_292# 0.09001f
C846 a_89_368# a_81_368# 0
C847 a_121_368# a_144_368# 0.33767f
C848 a_606_485# a_599_549# 0
C849 a_65_368# a_112_368# 0.1807f
C850 a_383_593# vss 0.04879f
C851 a_81_287# a_46_224# 0.002f
C852 vss a_192_116# 0.07518f
C853 CLK a_521_10# 0
C854 CLK a_217_10# 0.01595f
C855 a_233_10# vss 0.06199f
C856 vss s2_reg 0.10125f
C857 A0_in vss 0.03032f
C858 a_624_593# a_534_482# 0.08218f
C859 CLK B0_in 0.01007f
C860 a_347_502# vdd 0.65438f
C861 a_558_545# vdd 0
C862 s1 a_214_166# 0.10812f
C863 vss a_257_593# 0.08368f
C864 a_89_224# a_81_287# 0.0057f
C865 a_55_224# a_46_292# 0
C866 vdd a_257_426# 0.18181f
C867 a_97_701# a_120_701# 0.04268f
C868 a_512_116# c3 0.00333f
C869 CLK a_214_482# 0
C870 a_487_10# a_505_10# 0.21354f
C871 a_352_116# vdd 0.24882f
C872 a_73_269# c0 0.0192f
C873 a_47_368# a_81_368# 0.10119f
C874 a_28_150# a_81_287# 0.14946f
C875 vdd a_273_10# 0.18816f
C876 a_214_166# a_193_287# 0
C877 a_199_701# a_273_701# 0.16426f
C878 a_188_150# a_81_287# 0.071f
C879 a_217_701# a_241_701# 0.10882f
C880 a_273_10# a_199_10# 0.16426f
C881 a_270_224# a_270_292# 0.14545f
C882 CLK a_28_150# 0.19501f
C883 vdd a_399_172# 0
C884 a_530_545# vdd 0
C885 A1_in a_199_701# 0.05769f
C886 a_408_701# vss 0.06202f
C887 CLK a_89_701# 0
C888 a_73_701# vdd 0.30112f
C889 a_529_701# vss 0.06446f
C890 a_188_150# CLK 0.07078f
C891 a_497_224# c4 0.13582f
C892 s1 vss 0.19193f
C893 a_487_701# a_561_701# 0.16426f
C894 a_505_701# a_529_701# 0.10882f
C895 a_507_368# vss 0.13583f
C896 a_119_549# vss 0.07477f
C897 c0 a_382_292# 0.11619f
C898 a_199_221# a_81_287# 0
C899 a_480_593# CLK 0
C900 a_233_701# a_241_701# 0
C901 a_137_593# vss 0.06446f
C902 a_169_593# a_95_593# 0.16426f
C903 a_28_150# a_112_368# 0.00244f
C904 a_238_545# a_187_502# 0
C905 vdd a_423_221# 0.25161f
C906 vdd a_530_172# 0
C907 vdd a_534_536# 0.21367f
C908 vdd a_584_10# 0.2529f
C909 a_160_593# CLK 0
C910 a_391_224# a_382_292# 0
C911 a_79_172# vdd 0
C912 CLK a_199_221# 0.02951f
C913 CLK c3 0.04463f
C914 a_601_224# vss 0.02386f
C915 vdd c4 0.57825f
C916 vss a_193_287# 0.02561f
C917 a_524_390# a_423_221# 0
C918 a_558_485# a_512_485# 0
C919 a_120_10# a_129_10# 0
C920 a_552_10# a_529_10# 0.04268f
C921 a_113_593# a_137_593# 0.10882f
C922 clk_eval a_386_269# 0.10884f
C923 vss a_54_166# 0.02194f
C924 a_487_10# a_521_10# 0.10119f
C925 a_432_396# c3 0.10199f
C926 a_432_396# a_199_221# 0.15526f
C927 s0 a_28_150# 0
C928 s2 a_399_116# 0
C929 vdd a_264_701# 0.13546f
C930 a_569_593# a_592_593# 0.04268f
C931 a_54_536# vss 0.0838f
C932 a_425_593# CLK 0
C933 a_270_224# vss 0.13434f
C934 vdd a_343_701# 0.39474f
C935 a_200_368# a_200_432# 0
C936 a_257_426# a_271_368# 0
C937 a_188_150# s0 0
C938 a_55_701# a_89_701# 0.10119f
C939 a_144_368# vdd 0.2529f
C940 clk_eval a_158_292# 0.06234f
C941 CLK a_313_593# 0
C942 a_401_593# a_347_502# 0.01027f
C943 a_32_485# a_54_536# 0.02535f
C944 a_47_368# C0_in 0.05769f
C945 a_89_368# a_47_368# 0.11161f
C946 a_493_426# vdd 0.18181f
C947 a_50_172# a_28_150# 0
C948 a_129_10# vss 0.02386f
C949 a_425_224# vss 0
C950 a_297_269# a_199_221# 0.15574f
C951 a_152_701# a_27_502# 0.08218f
C952 a_185_269# a_274_269# 0.04106f
C953 a_297_269# c3 0.02312f
C954 a_507_502# a_569_593# 0
C955 a_545_593# B3_in 0.18456f
C956 a_493_426# a_524_390# 0.00717f
C957 a_44_593# vss 0.08549f
C958 a_311_221# a_311_296# 0.00647f
C959 a_382_224# a_386_269# 0.04389f
C960 a_507_502# a_561_701# 0.0017f
C961 a_273_10# a_264_10# 0
C962 a_374_536# vss 0.0838f
C963 a_507_502# a_386_269# 0
C964 vdd B3_in 0.14076f
C965 CLK B2_in 0.01626f
C966 a_374_536# a_439_549# 0.09794f
C967 c0 a_193_287# 0.1313f
C968 B1_in a_257_593# 0.18487f
C969 vdd a_374_482# 0.53072f
C970 vdd a_274_269# 0.75269f
C971 a_552_701# vss 0.06202f
C972 a_185_269# a_257_368# 0
C973 a_530_485# vss 0
C974 c0 a_54_166# 0.2451f
C975 vdd a_505_10# 0.30112f
C976 vdd a_152_701# 0.2529f
C977 a_192_593# CLK 0
C978 a_552_701# a_505_701# 0.1807f
C979 a_521_701# a_529_701# 0
C980 c0 a_270_224# 0.02774f
C981 a_527_224# vss 0.04879f
C982 a_417_10# vdd 0.18816f
C983 a_120_10# a_55_10# 0.0129f
C984 a_89_10# a_73_10# 0.09463f
C985 a_512_116# vss 0.07518f
C986 a_81_287# a_214_166# 0.2451f
C987 a_417_10# a_408_10# 0
C988 a_288_390# a_188_150# 0.01087f
C989 a_343_10# vss 0.04879f
C990 vdd a_385_701# 0.24684f
C991 a_167_224# vss 0
C992 a_360_368# a_199_221# 0
C993 a_311_221# a_360_432# 0.05814f
C994 a_336_593# CLK 0
C995 a_561_593# vss 0.06199f
C996 vdd a_241_701# 0.24684f
C997 CLK a_120_10# 0
C998 a_65_368# vdd 0.30112f
C999 a_493_368# a_386_269# 0.00255f
C1000 vdd a_561_224# 0.13526f
C1001 a_527_224# a_569_224# 0.11161f
C1002 a_425_224# c0 0
C1003 B0_in a_27_502# 0.01625f
C1004 CLK a_239_593# 0.13419f
C1005 a_129_701# vss 0.02386f
C1006 a_559_172# c3 0.00635f
C1007 a_304_593# vdd 0.13546f
C1008 a_187_502# a_257_593# 0.02284f
C1009 a_55_10# vss 0.04879f
C1010 a_592_224# vss 0.06202f
C1011 vss a_81_287# 0.26472f
C1012 a_599_549# vss 0.07477f
C1013 a_24_593# a_44_593# 0.03214f
C1014 a_361_701# vss 0.08368f
C1015 a_79_116# vss 0
C1016 a_457_593# a_374_482# 0.0017f
C1017 a_297_269# a_270_292# 0.04292f
C1018 vdd a_521_10# 0.13526f
C1019 vdd a_217_10# 0.30112f
C1020 a_386_269# a_423_221# 0.12866f
C1021 a_534_536# a_386_269# 0
C1022 vdd B0_in 0.14004f
C1023 vss s1_reg 0.10125f
C1024 CLK vss 0.38778f
C1025 a_28_150# a_27_502# 0.01749f
C1026 a_505_701# CLK 0.04691f
C1027 vdd a_46_224# 0.00794f
C1028 c4 a_386_269# 0.0205f
C1029 a_185_269# a_28_150# 0
C1030 a_199_10# a_217_10# 0.21354f
C1031 CLK a_436_432# 0
C1032 a_382_224# clk_eval 0.00336f
C1033 vdd a_214_482# 0.53453f
C1034 a_377_701# vss 0.06199f
C1035 a_569_224# a_592_224# 0.04268f
C1036 a_199_221# a_158_224# 0.00336f
C1037 a_432_396# vss 0.04212f
C1038 a_188_150# a_185_269# 0.0198f
C1039 clk_eval a_46_292# 0.06234f
C1040 clk_eval a_50_545# 0
C1041 a_113_593# CLK 0.01595f
C1042 s2 a_377_10# 0.22518f
C1043 a_347_502# a_352_485# 0.20392f
C1044 a_112_368# vss 0.06202f
C1045 a_432_396# a_436_432# 0.0306f
C1046 a_54_482# a_78_545# 0.00675f
C1047 s0 a_153_116# 0.13582f
C1048 a_374_166# vss 0.02194f
C1049 a_425_593# a_448_593# 0.04268f
C1050 vdd a_28_150# 0.81029f
C1051 a_409_269# vss 0.06906f
C1052 a_534_482# a_599_549# 0.00993f
C1053 a_633_116# vss 0.02103f
C1054 a_257_368# a_271_368# 0
C1055 a_185_269# a_199_221# 0.09397f
C1056 a_507_502# a_592_593# 0
C1057 vdd a_89_701# 0.13526f
C1058 a_55_224# a_46_224# 0
C1059 a_188_150# vdd 0.72036f
C1060 s0 vss 0.19232f
C1061 a_493_426# a_386_269# 0.00493f
C1062 a_440_10# s2_reg 0.08218f
C1063 a_297_269# vss 0.09388f
C1064 a_480_593# vdd 0.2529f
C1065 a_55_701# vss 0.04879f
C1066 a_73_269# a_47_368# 0.00391f
C1067 c0 a_81_287# 0.27991f
C1068 a_297_269# a_439_549# 0.03072f
C1069 s1 a_313_116# 0.13582f
C1070 a_55_10# a_97_10# 0.11161f
C1071 a_129_593# B0_in 0.22518f
C1072 a_297_269# a_436_432# 0.00904f
C1073 a_432_396# a_534_482# 0.24921f
C1074 a_160_593# vdd 0.13546f
C1075 vdd a_199_221# 0.48798f
C1076 vdd c3 0.49086f
C1077 CLK c0 0
C1078 a_534_166# a_512_116# 0.01142f
C1079 a_473_116# vss 0.02103f
C1080 vss a_286_485# 0
C1081 a_217_701# vss 0.08368f
C1082 a_561_10# vss 0.02386f
C1083 CLK a_97_10# 0
C1084 vss a_584_701# 0.0646f
C1085 a_524_390# a_199_221# 0.01041f
C1086 a_313_116# a_193_287# 0
C1087 a_24_593# CLK 0.07128f
C1088 a_487_10# vss 0.04879f
C1089 a_425_593# vdd 0.24684f
C1090 a_199_221# a_199_296# 0.00647f
C1091 vdd a_624_224# 0.2529f
C1092 a_304_593# a_281_593# 0.04268f
C1093 a_408_701# a_417_701# 0
C1094 a_233_701# vss 0.06199f
C1095 a_440_701# vss 0.0646f
C1096 vdd a_313_593# 0.18816f
C1097 a_241_10# a_233_10# 0
C1098 vss a_296_701# 0.0646f
C1099 a_217_10# a_264_10# 0.1807f
C1100 a_360_368# vss 0
C1101 a_409_269# c0 0.04888f
C1102 a_121_368# vss 0.02386f
C1103 a_530_116# s3 0
C1104 a_545_224# c4 0.1855f
C1105 s0 c0 0.21764f
C1106 a_383_593# a_417_593# 0.10119f
C1107 a_297_269# c0 0.20501f
C1108 a_457_593# a_480_593# 0.33767f
C1109 a_288_390# vss 0.02805f
C1110 a_534_166# CLK 0.00354f
C1111 a_188_150# a_271_368# 0.00258f
C1112 a_601_593# vdd 0.18816f
C1113 a_296_10# s1_reg 0.08218f
C1114 CLK a_296_10# 0
C1115 a_507_502# a_530_545# 0
C1116 a_185_269# a_270_292# 0.11095f
C1117 vdd B2_in 0.14075f
C1118 CLK B1_in 0.00982f
C1119 s3_reg vss 0.10125f
C1120 a_432_396# a_534_166# 0.02727f
C1121 c4_reg a_624_224# 0.08218f
C1122 vdd a_596_432# 0.18936f
C1123 a_505_10# s3 0.1855f
C1124 a_192_485# vdd 0.23388f
C1125 a_382_224# a_423_221# 0.00336f
C1126 a_192_593# vdd 0.2529f
C1127 a_97_701# CLK 0
C1128 a_311_221# a_270_224# 0.00336f
C1129 a_524_390# a_596_432# 0
C1130 a_382_224# c4 0.002f
C1131 a_446_485# a_297_269# 0
C1132 vss a_448_593# 0.06202f
C1133 a_507_502# a_534_536# 0.05262f
C1134 vdd a_270_292# 0.37459f
C1135 a_512_116# a_559_116# 0
C1136 a_158_224# vss 0.17946f
C1137 a_352_485# a_374_482# 0.00295f
C1138 a_352_485# a_274_269# 0.01852f
C1139 a_279_549# a_286_485# 0
C1140 CLK a_512_485# 0
C1141 a_385_10# vss 0.06446f
C1142 a_336_593# vdd 0.2529f
C1143 a_214_536# a_214_482# 0.36178f
C1144 vdd a_214_166# 0.21134f
C1145 vdd a_120_10# 0.13546f
C1146 a_121_368# c0 0.0017f
C1147 a_273_593# a_239_593# 0.10119f
C1148 a_432_396# a_512_485# 0.01852f
C1149 a_50_485# vss 0
C1150 vdd a_239_593# 0.39474f
C1151 vss a_27_502# 0.12047f
C1152 s2 a_193_287# 0.21801f
C1153 clk_eval a_274_269# 0.20823f
C1154 a_401_593# a_425_593# 0.10882f
C1155 a_185_269# vss 0.52088f
C1156 CLK a_187_502# 0.16536f
C1157 a_497_224# vss 0.02103f
C1158 vdd a_153_116# 0.06453f
C1159 a_545_593# vss 0.08368f
C1160 a_32_485# a_27_502# 0.20359f
C1161 CLK a_81_368# 0
C1162 a_55_701# a_97_701# 0.11161f
C1163 a_188_150# a_214_536# 0.10046f
C1164 a_273_593# vss 0.06199f
C1165 a_126_485# vss 0
C1166 a_521_10# s3 0.22518f
C1167 a_288_390# a_279_549# 0.03048f
C1168 vdd vss 0.39536f
C1169 CLK A3_in 0.08877f
C1170 vss s0_reg 0.10125f
C1171 a_505_701# vdd 0.30112f
C1172 a_28_150# a_32_116# 0.19241f
C1173 a_199_221# a_386_269# 0.16516f
C1174 vdd a_439_549# 0.4455f
C1175 a_54_482# a_119_549# 0.0093f
C1176 a_545_224# a_561_224# 0.09463f
C1177 vdd a_436_432# 0.18936f
C1178 a_137_593# a_54_482# 0
C1179 a_408_10# vss 0.06202f
C1180 a_169_593# a_160_593# 0
C1181 a_199_10# vss 0.04879f
C1182 a_524_390# vss 0.02794f
C1183 a_95_593# B0_in 0.05769f
C1184 a_32_485# vdd 0.23388f
C1185 c0 a_158_224# 0.02774f
C1186 a_507_502# B3_in 0.0985f
C1187 a_113_593# vdd 0.30112f
C1188 a_401_593# B2_in 0.18516f
C1189 a_199_221# a_158_292# 0.19701f
C1190 a_313_224# a_270_224# 0
C1191 a_569_224# vdd 0.24684f
C1192 c4 a_423_221# 0.25482f
C1193 a_55_224# vss 0
C1194 CLK a_199_701# 0.13455f
C1195 CLK a_529_10# 0
C1196 a_185_269# c0 0.03053f
C1197 a_54_482# a_54_536# 0.36178f
C1198 c4_reg vss 0.0946f
C1199 a_440_10# CLK 0
C1200 a_187_502# a_286_485# 0
C1201 a_534_482# vdd 0.64447f
C1202 clk_eval a_46_224# 0.00336f
C1203 a_436_368# a_297_269# 0.00255f
C1204 vdd a_423_296# 0
C1205 a_347_502# a_274_269# 0.01784f
C1206 a_347_502# a_374_482# 0.26439f
C1207 a_129_593# vss 0.06199f
C1208 CLK a_417_701# 0
C1209 a_534_482# a_524_390# 0
C1210 CLK a_273_701# 0
C1211 a_352_116# a_370_116# 0
C1212 a_311_221# CLK 0
C1213 a_352_116# a_274_269# 0.19208f
C1214 a_457_593# vss 0.02386f
C1215 CLK C0_in 0.01007f
C1216 vdd c0 0.59186f
C1217 c3 s3 0.21765f
C1218 s2 a_343_10# 0.05769f
C1219 a_89_368# CLK 0
C1220 CLK A1_in 0.0166f
C1221 s3_reg 0 0.39939f
C1222 s2_reg 0 0.39939f
C1223 s1_reg 0 0.39939f
C1224 s0_reg 0 0.39939f
C1225 s3 0 2.45048f
C1226 s2 0 2.28429f
C1227 s1 0 2.13512f
C1228 s0 0 2.13879f
C1229 c4_reg 0 0.40876f
C1230 c4 0 2.97691f
C1231 c3 0 3.41549f
C1232 c0 0 5.20284f
C1233 C0_in 0 0.54343f
C1234 clk_eval 0 4.98196f
C1235 B3_in 0 0.5247f
C1236 B2_in 0 0.52149f
C1237 B1_in 0 0.52435f
C1238 B0_in 0 0.54194f
C1239 vss 0 23.1876f
C1240 A3_in 0 0.51538f
C1241 A2_in 0 0.54045f
C1242 A1_in 0 0.54045f
C1243 A0_in 0 0.54045f
C1244 CLK 0 25.136f
C1245 vdd 0 0.26881p
C1246 a_552_10# 0 0.11504f ; **FLOATING
C1247 a_521_10# 0 0.0944f ; **FLOATING
C1248 a_408_10# 0 0.11504f ; **FLOATING
C1249 a_377_10# 0 0.0944f ; **FLOATING
C1250 a_264_10# 0 0.11504f ; **FLOATING
C1251 a_233_10# 0 0.0944f ; **FLOATING
C1252 a_120_10# 0 0.11504f ; **FLOATING
C1253 a_89_10# 0 0.0944f ; **FLOATING
C1254 a_584_10# 0 0.64258f ; **FLOATING
C1255 a_561_10# 0 0.41364f ; **FLOATING
C1256 a_529_10# 0 0.39082f ; **FLOATING
C1257 a_505_10# 0 0.85808f ; **FLOATING
C1258 a_487_10# 0 1.5037f ; **FLOATING
C1259 a_440_10# 0 0.64258f ; **FLOATING
C1260 a_417_10# 0 0.41364f ; **FLOATING
C1261 a_385_10# 0 0.39082f ; **FLOATING
C1262 a_361_10# 0 0.85808f ; **FLOATING
C1263 a_343_10# 0 1.5037f ; **FLOATING
C1264 a_296_10# 0 0.64258f ; **FLOATING
C1265 a_273_10# 0 0.41364f ; **FLOATING
C1266 a_241_10# 0 0.39082f ; **FLOATING
C1267 a_217_10# 0 0.85808f ; **FLOATING
C1268 a_199_10# 0 1.5037f ; **FLOATING
C1269 a_152_10# 0 0.64258f ; **FLOATING
C1270 a_129_10# 0 0.41364f ; **FLOATING
C1271 a_97_10# 0 0.39082f ; **FLOATING
C1272 a_73_10# 0 0.85808f ; **FLOATING
C1273 a_55_10# 0 1.5037f ; **FLOATING
C1274 a_633_116# 0 0.14903f ; **FLOATING
C1275 a_473_116# 0 0.14903f ; **FLOATING
C1276 a_313_116# 0 0.14903f ; **FLOATING
C1277 a_153_116# 0 0.14903f ; **FLOATING
C1278 a_512_116# 0 1.11145f ; **FLOATING
C1279 a_534_166# 0 0.74135f ; **FLOATING
C1280 a_352_116# 0 1.11145f ; **FLOATING
C1281 a_374_166# 0 0.74135f ; **FLOATING
C1282 a_192_116# 0 1.11145f ; **FLOATING
C1283 a_214_166# 0 0.74135f ; **FLOATING
C1284 a_32_116# 0 1.11145f ; **FLOATING
C1285 a_54_166# 0 0.74135f ; **FLOATING
C1286 a_382_224# 0 0.42788f ; **FLOATING
C1287 a_592_224# 0 0.11504f ; **FLOATING
C1288 a_561_224# 0 0.0944f ; **FLOATING
C1289 a_497_224# 0 0.14903f ; **FLOATING
C1290 a_270_224# 0 0.42788f ; **FLOATING
C1291 a_158_224# 0 0.42788f ; **FLOATING
C1292 a_46_224# 0 0.42788f ; **FLOATING
C1293 a_624_224# 0 0.64258f ; **FLOATING
C1294 a_601_224# 0 0.41364f ; **FLOATING
C1295 a_569_224# 0 0.39082f ; **FLOATING
C1296 a_545_224# 0 0.85808f ; **FLOATING
C1297 a_527_224# 0 1.5037f ; **FLOATING
C1298 a_382_292# 0 0.57353f ; **FLOATING
C1299 a_270_292# 0 0.57353f ; **FLOATING
C1300 a_158_292# 0 0.57353f ; **FLOATING
C1301 a_193_287# 0 3.14043f ; **FLOATING
C1302 a_46_292# 0 0.57353f ; **FLOATING
C1303 a_81_287# 0 2.5906f ; **FLOATING
C1304 a_423_221# 0 1.97421f ; **FLOATING
C1305 a_409_269# 0 2.1028f ; **FLOATING
C1306 a_493_426# 0 0.11443f ; **FLOATING
C1307 a_311_221# 0 0.80213f ; **FLOATING
C1308 a_185_269# 0 3.33729f ; **FLOATING
C1309 a_257_426# 0 0.11443f ; **FLOATING
C1310 a_112_368# 0 0.11504f ; **FLOATING
C1311 a_81_368# 0 0.0944f ; **FLOATING
C1312 a_596_432# 0 0.45906f ; **FLOATING
C1313 a_386_269# 0 2.66182f ; **FLOATING
C1314 a_507_368# 0 0.48353f ; **FLOATING
C1315 a_436_432# 0 0.45906f ; **FLOATING
C1316 a_360_432# 0 0.45906f ; **FLOATING
C1317 a_199_221# 0 3.97366f ; **FLOATING
C1318 a_271_368# 0 0.48353f ; **FLOATING
C1319 a_200_432# 0 0.45906f ; **FLOATING
C1320 a_144_368# 0 0.64258f ; **FLOATING
C1321 a_121_368# 0 0.41364f ; **FLOATING
C1322 a_89_368# 0 0.39082f ; **FLOATING
C1323 a_65_368# 0 0.85808f ; **FLOATING
C1324 a_47_368# 0 1.5037f ; **FLOATING
C1325 a_524_390# 0 2.02073f ; **FLOATING
C1326 a_432_396# 0 3.15485f ; **FLOATING
C1327 a_297_269# 0 2.36352f ; **FLOATING
C1328 a_274_269# 0 3.23121f ; **FLOATING
C1329 a_288_390# 0 1.21257f ; **FLOATING
C1330 a_188_150# 0 3.72458f ; **FLOATING
C1331 a_73_269# 0 2.4613f ; **FLOATING
C1332 a_28_150# 0 3.53714f ; **FLOATING
C1333 a_599_549# 0 0.42507f ; **FLOATING
C1334 a_512_485# 0 0.82428f ; **FLOATING
C1335 a_534_536# 0 0.64895f ; **FLOATING
C1336 a_439_549# 0 0.42507f ; **FLOATING
C1337 a_352_485# 0 0.82428f ; **FLOATING
C1338 a_374_536# 0 0.64895f ; **FLOATING
C1339 a_279_549# 0 0.42507f ; **FLOATING
C1340 a_192_485# 0 0.82428f ; **FLOATING
C1341 a_214_536# 0 0.64895f ; **FLOATING
C1342 a_119_549# 0 0.42507f ; **FLOATING
C1343 a_32_485# 0 0.82428f ; **FLOATING
C1344 a_54_536# 0 0.64895f ; **FLOATING
C1345 a_534_482# 0 2.10137f ; **FLOATING
C1346 a_592_593# 0 0.11504f ; **FLOATING
C1347 a_561_593# 0 0.0944f ; **FLOATING
C1348 a_374_482# 0 2.23595f ; **FLOATING
C1349 a_448_593# 0 0.11504f ; **FLOATING
C1350 a_417_593# 0 0.0944f ; **FLOATING
C1351 a_214_482# 0 2.42871f ; **FLOATING
C1352 a_304_593# 0 0.11504f ; **FLOATING
C1353 a_273_593# 0 0.0944f ; **FLOATING
C1354 a_54_482# 0 2.51847f ; **FLOATING
C1355 a_160_593# 0 0.11504f ; **FLOATING
C1356 a_129_593# 0 0.0944f ; **FLOATING
C1357 a_624_593# 0 0.64258f ; **FLOATING
C1358 a_601_593# 0 0.41364f ; **FLOATING
C1359 a_569_593# 0 0.39082f ; **FLOATING
C1360 a_545_593# 0 0.85808f ; **FLOATING
C1361 a_527_593# 0 1.5037f ; **FLOATING
C1362 a_480_593# 0 0.64258f ; **FLOATING
C1363 a_457_593# 0 0.41364f ; **FLOATING
C1364 a_425_593# 0 0.39082f ; **FLOATING
C1365 a_401_593# 0 0.85808f ; **FLOATING
C1366 a_383_593# 0 1.5037f ; **FLOATING
C1367 a_336_593# 0 0.64258f ; **FLOATING
C1368 a_313_593# 0 0.41364f ; **FLOATING
C1369 a_281_593# 0 0.39082f ; **FLOATING
C1370 a_257_593# 0 0.85808f ; **FLOATING
C1371 a_239_593# 0 1.5037f ; **FLOATING
C1372 a_192_593# 0 0.64258f ; **FLOATING
C1373 a_169_593# 0 0.41364f ; **FLOATING
C1374 a_137_593# 0 0.39082f ; **FLOATING
C1375 a_113_593# 0 0.85808f ; **FLOATING
C1376 a_95_593# 0 1.5037f ; **FLOATING
C1377 a_44_593# 0 0.38947f ; **FLOATING
C1378 a_24_593# 0 0.48346f ; **FLOATING
C1379 a_507_502# 0 2.76261f ; **FLOATING
C1380 a_552_701# 0 0.11504f ; **FLOATING
C1381 a_521_701# 0 0.0944f ; **FLOATING
C1382 a_347_502# 0 2.76834f ; **FLOATING
C1383 a_408_701# 0 0.11504f ; **FLOATING
C1384 a_377_701# 0 0.0944f ; **FLOATING
C1385 a_187_502# 0 2.82518f ; **FLOATING
C1386 a_264_701# 0 0.11504f ; **FLOATING
C1387 a_233_701# 0 0.0944f ; **FLOATING
C1388 a_27_502# 0 2.86798f ; **FLOATING
C1389 a_120_701# 0 0.11504f ; **FLOATING
C1390 a_89_701# 0 0.0944f ; **FLOATING
C1391 a_584_701# 0 0.64258f ; **FLOATING
C1392 a_561_701# 0 0.41364f ; **FLOATING
C1393 a_529_701# 0 0.39082f ; **FLOATING
C1394 a_505_701# 0 0.85808f ; **FLOATING
C1395 a_487_701# 0 1.5037f ; **FLOATING
C1396 a_440_701# 0 0.64258f ; **FLOATING
C1397 a_417_701# 0 0.41364f ; **FLOATING
C1398 a_385_701# 0 0.39082f ; **FLOATING
C1399 a_361_701# 0 0.85808f ; **FLOATING
C1400 a_343_701# 0 1.5037f ; **FLOATING
C1401 a_296_701# 0 0.64258f ; **FLOATING
C1402 a_273_701# 0 0.41364f ; **FLOATING
C1403 a_241_701# 0 0.39082f ; **FLOATING
C1404 a_217_701# 0 0.85808f ; **FLOATING
C1405 a_199_701# 0 1.5037f ; **FLOATING
C1406 a_152_701# 0 0.64258f ; **FLOATING
C1407 a_129_701# 0 0.41364f ; **FLOATING
C1408 a_97_701# 0 0.39082f ; **FLOATING
C1409 a_73_701# 0 0.85808f ; **FLOATING
C1410 a_55_701# 0 1.5037f ; **FLOATING
.ends CLA_4BIT_TOP
