* Supratheek-2025102064 : TRUE worst case (exhaustive search): A=0001 B=1110 C0=1, a0 1->0 at 1 ns and 0->1 at 3 ns (schematic). Gives s3 rising = 373.3 ps (exhaustive sweep: 376.5 ps; small difference from the sweep's input drivers and previous-edge history)
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.include "../../Netlists/Schematic/cla4_schematic.sp"
VA0 a0_s 0 PWL(0 1.8 1n 1.8 1.02n 0 3n 0 3.02n 1.8)
XA0_d1 a0_s a0_m vdd gnd inv wn=10 wp=20
XA0_d2 a0_m a0 vdd gnd inv wn=20 wp=40
VB0 b0_s 0 0
XB0_d1 b0_s b0_m vdd gnd inv wn=10 wp=20
XB0_d2 b0_m b0 vdd gnd inv wn=20 wp=40
VA1 a1_s 0 0
XA1_d1 a1_s a1_m vdd gnd inv wn=10 wp=20
XA1_d2 a1_m a1 vdd gnd inv wn=20 wp=40
VB1 b1_s 0 1.8
XB1_d1 b1_s b1_m vdd gnd inv wn=10 wp=20
XB1_d2 b1_m b1 vdd gnd inv wn=20 wp=40
VA2 a2_s 0 0
XA2_d1 a2_s a2_m vdd gnd inv wn=10 wp=20
XA2_d2 a2_m a2 vdd gnd inv wn=20 wp=40
VB2 b2_s 0 1.8
XB2_d1 b2_s b2_m vdd gnd inv wn=10 wp=20
XB2_d2 b2_m b2 vdd gnd inv wn=20 wp=40
VA3 a3_s 0 0
XA3_d1 a3_s a3_m vdd gnd inv wn=10 wp=20
XA3_d2 a3_m a3 vdd gnd inv wn=20 wp=40
VB3 b3_s 0 1.8
XB3_d1 b3_s b3_m vdd gnd inv wn=10 wp=20
XB3_d2 b3_m b3 vdd gnd inv wn=20 wp=40
VCI CI_s 0 1.8
XCI_d1 CI_s CI_m vdd gnd inv wn=10 wp=20
XCI_d2 CI_m c0 vdd gnd inv wn=20 wp=40
Xcla a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout vdd gnd cla4_schematic
XL_s0 s0 s0_l vdd gnd loadinv
XL_s1 s1 s1_l vdd gnd loadinv
XL_s2 s2 s2_l vdd gnd loadinv
XL_s3 s3 s3_l vdd gnd loadinv
XL_cout cout cout_l vdd gnd loadinv
XFF_s0 s0 s0_ff vdd gnd loadinv
XFF_s1 s1 s1_ff vdd gnd loadinv
XFF_s2 s2 s2_ff vdd gnd loadinv
XFF_s3 s3 s3_ff vdd gnd loadinv
XFF_cout cout cout_ff vdd gnd loadinv
.control
tran 1p 5n
meas tran t_s0_lh TRIG v(a0) VAL=0.9 FALL=1 TARG v(s0) VAL=0.9 RISE=1
meas tran t_s0_hl TRIG v(a0) VAL=0.9 RISE=1 TARG v(s0) VAL=0.9 FALL=1
meas tran t_s1_lh TRIG v(a0) VAL=0.9 FALL=1 TARG v(s1) VAL=0.9 RISE=1
meas tran t_s1_hl TRIG v(a0) VAL=0.9 RISE=1 TARG v(s1) VAL=0.9 FALL=1
meas tran t_s2_lh TRIG v(a0) VAL=0.9 FALL=1 TARG v(s2) VAL=0.9 RISE=1
meas tran t_s2_hl TRIG v(a0) VAL=0.9 RISE=1 TARG v(s2) VAL=0.9 FALL=1
meas tran t_s3_lh TRIG v(a0) VAL=0.9 FALL=1 TARG v(s3) VAL=0.9 RISE=1
meas tran t_s3_hl TRIG v(a0) VAL=0.9 RISE=1 TARG v(s3) VAL=0.9 FALL=1
meas tran t_cout_hl TRIG v(a0) VAL=0.9 FALL=1 TARG v(cout) VAL=0.9 FALL=1
meas tran t_cout_lh TRIG v(a0) VAL=0.9 RISE=1 TARG v(cout) VAL=0.9 RISE=1
compose tall values t_s0_lh t_s0_hl t_s1_lh t_s1_hl t_s2_lh t_s2_hl t_s3_lh t_s3_hl t_cout_hl t_cout_lh
let tpd_worst = vecmax(tall)
print tpd_worst
set curplottitle = 'Supratheek-2025102064-Q9-worst-a0-sch'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/CLA_Adder/svg/Q9-worst-a0-sch.svg v(a0)+10 v(cout)+8 v(s3)+6 v(s2)+4 v(s1)+2 v(s0)
wrdata ../../Plots/CLA_Adder/data/Q9-worst-a0-sch.dat v(a0) v(cout) v(s3) v(s2) v(s1) v(s0)
plot v(a0)+10 v(cout)+8 v(s3)+6 v(s2)+4 v(s1)+2 v(s0)
.endc
.end
