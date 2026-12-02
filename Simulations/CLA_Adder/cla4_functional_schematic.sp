* Supratheek-2025102064 : 4-bit CLA functional test (schematic), each vector held 1 ns
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.include "../../Netlists/Schematic/cla4_schematic.sp"
VA0 A0_s 0 PWL(0.0000e+00 1.8 3.0000e-09 1.8 3.0200e-09 0 4.0000e-09 0 4.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 7.0000e-09 0 7.0200e-09 1.8 8.0000e-09 1.8 8.0200e-09 0)
XA0_d1 A0_s A0_m vdd gnd inv wn=10 wp=20
XA0_d2 A0_m a0 vdd gnd inv wn=20 wp=40
VB0 B0_s 0 PWL(0.0000e+00 0 2.0000e-09 0 2.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 7.0000e-09 0 7.0200e-09 1.8)
XB0_d1 B0_s B0_m vdd gnd inv wn=10 wp=20
XB0_d2 B0_m b0 vdd gnd inv wn=20 wp=40
VA1 A1_s 0 PWL(0.0000e+00 1.8 5.0000e-09 1.8 5.0200e-09 0 8.0000e-09 0 8.0200e-09 1.8 9.0000e-09 1.8 9.0200e-09 0)
XA1_d1 A1_s A1_m vdd gnd inv wn=10 wp=20
XA1_d2 A1_m a1 vdd gnd inv wn=20 wp=40
VB1 B1_s 0 PWL(0.0000e+00 0 4.0000e-09 0 4.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 7.0000e-09 0 7.0200e-09 1.8)
XB1_d1 B1_s B1_m vdd gnd inv wn=10 wp=20
XB1_d2 B1_m b1 vdd gnd inv wn=20 wp=40
VA2 A2_s 0 PWL(0.0000e+00 1.8 3.0000e-09 1.8 3.0200e-09 0 4.0000e-09 0 4.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 8.0000e-09 0 8.0200e-09 1.8)
XA2_d1 A2_s A2_m vdd gnd inv wn=10 wp=20
XA2_d2 A2_m a2 vdd gnd inv wn=20 wp=40
VB2 B2_s 0 PWL(0.0000e+00 0 3.0000e-09 0 3.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 7.0000e-09 0 7.0200e-09 1.8 8.0000e-09 1.8 8.0200e-09 0 9.0000e-09 0 9.0200e-09 1.8)
XB2_d1 B2_s B2_m vdd gnd inv wn=10 wp=20
XB2_d2 B2_m b2 vdd gnd inv wn=20 wp=40
VA3 A3_s 0 PWL(0.0000e+00 1.8 2.0000e-09 1.8 2.0200e-09 0 3.0000e-09 0 3.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 6.0000e-09 0 6.0200e-09 1.8 7.0000e-09 1.8 7.0200e-09 0 9.0000e-09 0 9.0200e-09 1.8)
XA3_d1 A3_s A3_m vdd gnd inv wn=10 wp=20
XA3_d2 A3_m a3 vdd gnd inv wn=20 wp=40
VB3 B3_s 0 PWL(0.0000e+00 0 2.0000e-09 0 2.0200e-09 1.8 3.0000e-09 1.8 3.0200e-09 0 4.0000e-09 0 4.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 6.0000e-09 0 6.0200e-09 1.8 8.0000e-09 1.8 8.0200e-09 0)
XB3_d1 B3_s B3_m vdd gnd inv wn=10 wp=20
XB3_d2 B3_m b3 vdd gnd inv wn=20 wp=40
VCI CI_s 0 PWL(0.0000e+00 0 1.0000e-09 0 1.0200e-09 1.8 2.0000e-09 1.8 2.0200e-09 0 3.0000e-09 0 3.0200e-09 1.8 5.0000e-09 1.8 5.0200e-09 0 8.0000e-09 0 8.0200e-09 1.8 9.0000e-09 1.8 9.0200e-09 0)
XCI_d1 CI_s CI_m vdd gnd inv wn=10 wp=20
XCI_d2 CI_m c0 vdd gnd inv wn=20 wp=40
Xcla a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout vdd gnd cla4_schematic
XL_s0 s0 s0_l vdd gnd loadinv
XL_s1 s1 s1_l vdd gnd loadinv
XL_s2 s2 s2_l vdd gnd loadinv
XL_s3 s3 s3_l vdd gnd loadinv
XL_cout cout cout_l vdd gnd loadinv
* vector k (k=0..9) applied at k ns:  1111+0000+0, 1111+0000+1, 0111+1001+0, 1010+0101+1, 1111+1111+1, 0000+0000+0, 1000+1000+0, 0001+1111+0, 0110+0011+1, 1100+0111+0
.control
tran 1p 10n
meas tran cout_0 find v(cout) at=0.9n
meas tran s3_0 find v(s3) at=0.9n
meas tran s2_0 find v(s2) at=0.9n
meas tran s1_0 find v(s1) at=0.9n
meas tran s0_0 find v(s0) at=0.9n
meas tran cout_1 find v(cout) at=1.9n
meas tran s3_1 find v(s3) at=1.9n
meas tran s2_1 find v(s2) at=1.9n
meas tran s1_1 find v(s1) at=1.9n
meas tran s0_1 find v(s0) at=1.9n
meas tran cout_2 find v(cout) at=2.9n
meas tran s3_2 find v(s3) at=2.9n
meas tran s2_2 find v(s2) at=2.9n
meas tran s1_2 find v(s1) at=2.9n
meas tran s0_2 find v(s0) at=2.9n
meas tran cout_3 find v(cout) at=3.9n
meas tran s3_3 find v(s3) at=3.9n
meas tran s2_3 find v(s2) at=3.9n
meas tran s1_3 find v(s1) at=3.9n
meas tran s0_3 find v(s0) at=3.9n
meas tran cout_4 find v(cout) at=4.9n
meas tran s3_4 find v(s3) at=4.9n
meas tran s2_4 find v(s2) at=4.9n
meas tran s1_4 find v(s1) at=4.9n
meas tran s0_4 find v(s0) at=4.9n
meas tran cout_5 find v(cout) at=5.9n
meas tran s3_5 find v(s3) at=5.9n
meas tran s2_5 find v(s2) at=5.9n
meas tran s1_5 find v(s1) at=5.9n
meas tran s0_5 find v(s0) at=5.9n
meas tran cout_6 find v(cout) at=6.9n
meas tran s3_6 find v(s3) at=6.9n
meas tran s2_6 find v(s2) at=6.9n
meas tran s1_6 find v(s1) at=6.9n
meas tran s0_6 find v(s0) at=6.9n
meas tran cout_7 find v(cout) at=7.9n
meas tran s3_7 find v(s3) at=7.9n
meas tran s2_7 find v(s2) at=7.9n
meas tran s1_7 find v(s1) at=7.9n
meas tran s0_7 find v(s0) at=7.9n
meas tran cout_8 find v(cout) at=8.9n
meas tran s3_8 find v(s3) at=8.9n
meas tran s2_8 find v(s2) at=8.9n
meas tran s1_8 find v(s1) at=8.9n
meas tran s0_8 find v(s0) at=8.9n
meas tran cout_9 find v(cout) at=9.9n
meas tran s3_9 find v(s3) at=9.9n
meas tran s2_9 find v(s2) at=9.9n
meas tran s1_9 find v(s1) at=9.9n
meas tran s0_9 find v(s0) at=9.9n
let nerr = 0
if s0_0 < 0.9
let nerr = nerr + 1
end
if s1_0 < 0.9
let nerr = nerr + 1
end
if s2_0 < 0.9
let nerr = nerr + 1
end
if s3_0 < 0.9
let nerr = nerr + 1
end
if cout_0 > 0.9
let nerr = nerr + 1
end
if s0_1 > 0.9
let nerr = nerr + 1
end
if s1_1 > 0.9
let nerr = nerr + 1
end
if s2_1 > 0.9
let nerr = nerr + 1
end
if s3_1 > 0.9
let nerr = nerr + 1
end
if cout_1 < 0.9
let nerr = nerr + 1
end
if s0_2 > 0.9
let nerr = nerr + 1
end
if s1_2 > 0.9
let nerr = nerr + 1
end
if s2_2 > 0.9
let nerr = nerr + 1
end
if s3_2 > 0.9
let nerr = nerr + 1
end
if cout_2 < 0.9
let nerr = nerr + 1
end
if s0_3 > 0.9
let nerr = nerr + 1
end
if s1_3 > 0.9
let nerr = nerr + 1
end
if s2_3 > 0.9
let nerr = nerr + 1
end
if s3_3 > 0.9
let nerr = nerr + 1
end
if cout_3 < 0.9
let nerr = nerr + 1
end
if s0_4 < 0.9
let nerr = nerr + 1
end
if s1_4 < 0.9
let nerr = nerr + 1
end
if s2_4 < 0.9
let nerr = nerr + 1
end
if s3_4 < 0.9
let nerr = nerr + 1
end
if cout_4 < 0.9
let nerr = nerr + 1
end
if s0_5 > 0.9
let nerr = nerr + 1
end
if s1_5 > 0.9
let nerr = nerr + 1
end
if s2_5 > 0.9
let nerr = nerr + 1
end
if s3_5 > 0.9
let nerr = nerr + 1
end
if cout_5 > 0.9
let nerr = nerr + 1
end
if s0_6 > 0.9
let nerr = nerr + 1
end
if s1_6 > 0.9
let nerr = nerr + 1
end
if s2_6 > 0.9
let nerr = nerr + 1
end
if s3_6 > 0.9
let nerr = nerr + 1
end
if cout_6 < 0.9
let nerr = nerr + 1
end
if s0_7 > 0.9
let nerr = nerr + 1
end
if s1_7 > 0.9
let nerr = nerr + 1
end
if s2_7 > 0.9
let nerr = nerr + 1
end
if s3_7 > 0.9
let nerr = nerr + 1
end
if cout_7 < 0.9
let nerr = nerr + 1
end
if s0_8 > 0.9
let nerr = nerr + 1
end
if s1_8 < 0.9
let nerr = nerr + 1
end
if s2_8 > 0.9
let nerr = nerr + 1
end
if s3_8 < 0.9
let nerr = nerr + 1
end
if cout_8 > 0.9
let nerr = nerr + 1
end
if s0_9 < 0.9
let nerr = nerr + 1
end
if s1_9 < 0.9
let nerr = nerr + 1
end
if s2_9 > 0.9
let nerr = nerr + 1
end
if s3_9 > 0.9
let nerr = nerr + 1
end
if cout_9 < 0.9
let nerr = nerr + 1
end
echo "10 vectors checked (expected sums computed from A+B+C0), wrong output bits = $&nerr"
print nerr
set curplottitle = 'Supratheek-2025102064-Q3-cla4-inputs'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/CLA_Adder/svg/Q3-cla4-inputs.svg v(c0)+16 v(b3)+14 v(b2)+12 v(b1)+10 v(b0)+8 v(a3)+6 v(a2)+4 v(a1)+2 v(a0)
wrdata ../../Plots/CLA_Adder/data/Q3-cla4-inputs.dat v(c0) v(b3) v(b2) v(b1) v(b0) v(a3) v(a2) v(a1) v(a0)
plot v(c0)+16 v(b3)+14 v(b2)+12 v(b1)+10 v(b0)+8 v(a3)+6 v(a2)+4 v(a1)+2 v(a0)
set curplottitle = 'Supratheek-2025102064-Q3-cla4-outputs'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/CLA_Adder/svg/Q3-cla4-outputs.svg v(cout)+8 v(s3)+6 v(s2)+4 v(s1)+2 v(s0)
wrdata ../../Plots/CLA_Adder/data/Q3-cla4-outputs.dat v(cout) v(s3) v(s2) v(s1) v(s0)
plot v(cout)+8 v(s3)+6 v(s2)+4 v(s1)+2 v(s0)
.endc
.end
