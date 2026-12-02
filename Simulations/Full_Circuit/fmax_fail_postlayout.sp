* Supratheek-2025102064 : Q10 POST-LAYOUT complete circuit 5 % faster than f_max: T = 783.4 ps -> expect wrong bits (shows T_min is the real limit)
* Complete circuit of Fig. 1(i): input TSPC registers (A, B, C0) -> 4-bit CLA ->
* output TSPC registers (S0..S3, Cout); handout 20/10 load on every adder output and
* registered output; 2-stage clock buffer.  Inputs are launched 400 ps after each
* rising edge of clk_in (like an upstream register).  Vector k is captured by the
* input registers at edge k+1 and its sum by the output registers at edge k+2.
* clock period T = 783.38 ps
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Vdrv vdrv 0 1.8   $ testbench input drivers on their own supply
.include "../../Netlists/Extracted/full_circuit_extracted.spice"
Xchip ina0 ina1 ina2 ina3 inb0 inb1 inb2 inb3 inc0 clk_in clk a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout Q_s0 Q_s1 Q_s2 Q_s3 Q_cout vdd gnd full_circuit_extracted
Vclk clk_in 0 PULSE(0 1.8 7.83379e-10 20p 20p 3.71689e-10 7.83379e-10)
* ---- input vectors (A, B, C0): 1111+0000+0, 1111+0000+1, 1110+0001+1, 1111+0001+1, 0001+1110+1, 0000+1110+1, 0001+1111+0, 0000+1111+0, 0111+1000+1, 0110+1001+1, 1111+1111+1, 0000+0000+0, 1010+0101+0, 1010+0101+1, 0101+1010+1, 1111+0000+0, 0001+0010+0, 1011+0101+1, 1000+0110+0, 0101+1101+1, 1011+1110+1, 0001+0000+1, 1110+1010+1, 1101+0101+0, 0111+0111+0, 0101+1010+0, 0100+1011+0, 1110+1101+1, 1011+1011+1, 0101+1100+1, 0111+1111+1, 1111+1011+1, 1110+1011+1, 1111+0111+1, 0101+1000+1, 1001+1001+1, 1001+0110+1, 1011+0010+1, 0000+0110+0, 0001+0001+1
Vina0 ina0_s 0 PWL(0.00000e+00 1.8 2.75014e-09 1.8 2.77014e-09 0 3.53352e-09 0 3.55352e-09 1.8 5.10027e-09 1.8 5.12027e-09 0 5.88365e-09 0 5.90365e-09 1.8 6.66703e-09 1.8 6.68703e-09 0 7.45041e-09 0 7.47041e-09 1.8 8.23379e-09 1.8 8.25379e-09 0 9.01717e-09 0 9.03717e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.21507e-08 0 1.21707e-08 1.8 1.52842e-08 1.8 1.53042e-08 0 1.60676e-08 0 1.60876e-08 1.8 1.84177e-08 1.8 1.84377e-08 0 1.92011e-08 0 1.92211e-08 1.8 2.15512e-08 1.8 2.15712e-08 0 2.31180e-08 0 2.31380e-08 1.8 2.62515e-08 1.8 2.62715e-08 0 2.70349e-08 0 2.70549e-08 1.8 3.09518e-08 1.8 3.09718e-08 0 3.17352e-08 0 3.17552e-08 1.8)
Xina0_d1 ina0_s ina0_m vdrv gnd inv wn=10 wp=20
Xina0_d2 ina0_m ina0 vdrv gnd inv wn=20 wp=40
Vinb0 inb0_s 0 PWL(0.00000e+00 0 2.75014e-09 0 2.77014e-09 1.8 4.31689e-09 1.8 4.33689e-09 0 5.88365e-09 0 5.90365e-09 1.8 7.45041e-09 1.8 7.47041e-09 0 8.23379e-09 0 8.25379e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.05839e-08 0 1.06039e-08 1.8 1.21507e-08 1.8 1.21707e-08 0 1.45008e-08 0 1.45208e-08 1.8 1.52842e-08 1.8 1.53042e-08 0 1.60676e-08 0 1.60876e-08 1.8 1.68510e-08 1.8 1.68710e-08 0 1.92011e-08 0 1.92211e-08 1.8 2.07679e-08 1.8 2.07879e-08 0 2.15512e-08 0 2.15712e-08 1.8 2.39014e-08 1.8 2.39214e-08 0 2.46847e-08 0 2.47047e-08 1.8 2.78183e-08 1.8 2.78383e-08 0 2.86016e-08 0 2.86216e-08 1.8 2.93850e-08 1.8 2.94050e-08 0 3.17352e-08 0 3.17552e-08 1.8)
Xinb0_d1 inb0_s inb0_m vdrv gnd inv wn=10 wp=20
Xinb0_d2 inb0_m inb0 vdrv gnd inv wn=20 wp=40
Vina1 ina1_s 0 PWL(0.00000e+00 1.8 4.31689e-09 1.8 4.33689e-09 0 7.45041e-09 0 7.47041e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.05839e-08 0 1.06039e-08 1.8 1.21507e-08 1.8 1.21707e-08 0 1.29341e-08 0 1.29541e-08 1.8 1.37174e-08 1.8 1.37374e-08 0 1.45008e-08 0 1.45208e-08 1.8 1.52842e-08 1.8 1.53042e-08 0 1.68510e-08 0 1.68710e-08 1.8 1.76343e-08 1.8 1.76543e-08 0 1.84177e-08 0 1.84377e-08 1.8 1.92011e-08 1.8 1.92211e-08 0 1.99845e-08 0 2.00045e-08 1.8 2.07679e-08 1.8 2.07879e-08 0 2.23346e-08 0 2.23546e-08 1.8 2.39014e-08 1.8 2.39214e-08 0 2.46847e-08 0 2.47047e-08 1.8 2.78183e-08 1.8 2.78383e-08 0 3.01684e-08 0 3.01884e-08 1.8 3.09518e-08 1.8 3.09718e-08 0)
Xina1_d1 ina1_s ina1_m vdrv gnd inv wn=10 wp=20
Xina1_d2 ina1_m ina1 vdrv gnd inv wn=20 wp=40
Vinb1 inb1_s 0 PWL(0.00000e+00 0 4.31689e-09 0 4.33689e-09 1.8 7.45041e-09 1.8 7.47041e-09 0 9.01717e-09 0 9.03717e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.21507e-08 0 1.21707e-08 1.8 1.29341e-08 1.8 1.29541e-08 0 1.37174e-08 0 1.37374e-08 1.8 1.45008e-08 1.8 1.45208e-08 0 1.52842e-08 0 1.53042e-08 1.8 1.60676e-08 1.8 1.60876e-08 0 1.68510e-08 0 1.68710e-08 1.8 1.76343e-08 1.8 1.76543e-08 0 1.84177e-08 0 1.84377e-08 1.8 1.92011e-08 1.8 1.92211e-08 0 1.99845e-08 0 2.00045e-08 1.8 2.23346e-08 1.8 2.23546e-08 0 2.31180e-08 0 2.31380e-08 1.8 2.39014e-08 1.8 2.39214e-08 0 2.46847e-08 0 2.47047e-08 1.8 2.78183e-08 1.8 2.78383e-08 0 2.93850e-08 0 2.94050e-08 1.8 3.17352e-08 1.8 3.17552e-08 0)
Xinb1_d1 inb1_s inb1_m vdrv gnd inv wn=10 wp=20
Xinb1_d2 inb1_m inb1 vdrv gnd inv wn=20 wp=40
Vina2 ina2_s 0 PWL(0.00000e+00 1.8 4.31689e-09 1.8 4.33689e-09 0 7.45041e-09 0 7.47041e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.21507e-08 0 1.21707e-08 1.8 1.37174e-08 1.8 1.37374e-08 0 1.60676e-08 0 1.60876e-08 1.8 1.68510e-08 1.8 1.68710e-08 0 1.84177e-08 0 1.84377e-08 1.8 2.31180e-08 1.8 2.31380e-08 0 2.39014e-08 0 2.39214e-08 1.8 2.86016e-08 1.8 2.86216e-08 0)
Xina2_d1 ina2_s ina2_m vdrv gnd inv wn=10 wp=20
Xina2_d2 ina2_m ina2 vdrv gnd inv wn=20 wp=40
Vinb2 inb2_s 0 PWL(0.00000e+00 0 4.31689e-09 0 4.33689e-09 1.8 7.45041e-09 1.8 7.47041e-09 0 9.01717e-09 0 9.03717e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.05839e-08 0 1.06039e-08 1.8 1.21507e-08 1.8 1.21707e-08 0 1.45008e-08 0 1.45208e-08 1.8 1.76343e-08 1.8 1.76543e-08 0 1.92011e-08 0 1.92211e-08 1.8 2.07679e-08 1.8 2.07879e-08 0 2.23346e-08 0 2.23546e-08 1.8 2.31180e-08 1.8 2.31380e-08 0 2.39014e-08 0 2.39214e-08 1.8 2.54681e-08 1.8 2.54881e-08 0 2.70349e-08 0 2.70549e-08 1.8 2.78183e-08 1.8 2.78383e-08 0 2.93850e-08 0 2.94050e-08 1.8 3.01684e-08 1.8 3.01884e-08 0 3.09518e-08 0 3.09718e-08 1.8 3.17352e-08 1.8 3.17552e-08 0)
Xinb2_d1 inb2_s inb2_m vdrv gnd inv wn=10 wp=20
Xinb2_d2 inb2_m inb2 vdrv gnd inv wn=20 wp=40
Vina3 ina3_s 0 PWL(0.00000e+00 1.8 4.31689e-09 1.8 4.33689e-09 0 9.01717e-09 0 9.03717e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.05839e-08 0 1.06039e-08 1.8 1.21507e-08 1.8 1.21707e-08 0 1.29341e-08 0 1.29541e-08 1.8 1.37174e-08 1.8 1.37374e-08 0 1.45008e-08 0 1.45208e-08 1.8 1.60676e-08 1.8 1.60876e-08 0 1.68510e-08 0 1.68710e-08 1.8 1.76343e-08 1.8 1.76543e-08 0 1.84177e-08 0 1.84377e-08 1.8 1.99845e-08 1.8 2.00045e-08 0 2.23346e-08 0 2.23546e-08 1.8 2.39014e-08 1.8 2.39214e-08 0 2.54681e-08 0 2.54881e-08 1.8 2.78183e-08 1.8 2.78383e-08 0 2.86016e-08 0 2.86216e-08 1.8 3.09518e-08 1.8 3.09718e-08 0)
Xina3_d1 ina3_s ina3_m vdrv gnd inv wn=10 wp=20
Xina3_d2 ina3_m ina3 vdrv gnd inv wn=20 wp=40
Vinb3 inb3_s 0 PWL(0.00000e+00 0 4.31689e-09 0 4.33689e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.21507e-08 0 1.21707e-08 1.8 1.29341e-08 1.8 1.29541e-08 0 1.60676e-08 0 1.60876e-08 1.8 1.76343e-08 1.8 1.76543e-08 0 1.84177e-08 0 1.84377e-08 1.8 1.92011e-08 1.8 1.92211e-08 0 2.07679e-08 0 2.07879e-08 1.8 2.70349e-08 1.8 2.70549e-08 0 2.78183e-08 0 2.78383e-08 1.8 2.93850e-08 1.8 2.94050e-08 0)
Xinb3_d1 inb3_s inb3_m vdrv gnd inv wn=10 wp=20
Xinb3_d2 inb3_m inb3 vdrv gnd inv wn=20 wp=40
Vinc0 inc0_s 0 PWL(0.00000e+00 0 1.96676e-09 0 1.98676e-09 1.8 5.88365e-09 1.8 5.90365e-09 0 7.45041e-09 0 7.47041e-09 1.8 9.80055e-09 1.8 9.82055e-09 0 1.13673e-08 0 1.13873e-08 1.8 1.29341e-08 1.8 1.29541e-08 0 1.45008e-08 0 1.45208e-08 1.8 1.52842e-08 1.8 1.53042e-08 0 1.60676e-08 0 1.60876e-08 1.8 1.92011e-08 1.8 1.92211e-08 0 2.23346e-08 0 2.23546e-08 1.8 3.09518e-08 1.8 3.09718e-08 0 3.17352e-08 0 3.17552e-08 1.8)
Xinc0_d1 inc0_s inc0_m vdrv gnd inv wn=10 wp=20
Xinc0_d2 inc0_m inc0 vdrv gnd inv wn=20 wp=40
.control
tran 1p 3.44687e-08 0 4p
let nerr = 0
meas tran q_s0_0 find v(Q_s0) at=2.97684e-09
if q_s0_0 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_0 find v(Q_s1) at=2.97684e-09
if q_s1_0 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_0 find v(Q_s2) at=2.97684e-09
if q_s2_0 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_0 find v(Q_s3) at=2.97684e-09
if q_s3_0 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_0 find v(Q_cout) at=2.97684e-09
if q_cout_0 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_1 find v(Q_s0) at=3.76022e-09
if q_s0_1 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_1 find v(Q_s1) at=3.76022e-09
if q_s1_1 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_1 find v(Q_s2) at=3.76022e-09
if q_s2_1 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_1 find v(Q_s3) at=3.76022e-09
if q_s3_1 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_1 find v(Q_cout) at=3.76022e-09
if q_cout_1 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_2 find v(Q_s0) at=4.54360e-09
if q_s0_2 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_2 find v(Q_s1) at=4.54360e-09
if q_s1_2 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_2 find v(Q_s2) at=4.54360e-09
if q_s2_2 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_2 find v(Q_s3) at=4.54360e-09
if q_s3_2 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_2 find v(Q_cout) at=4.54360e-09
if q_cout_2 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_3 find v(Q_s0) at=5.32698e-09
if q_s0_3 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_3 find v(Q_s1) at=5.32698e-09
if q_s1_3 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_3 find v(Q_s2) at=5.32698e-09
if q_s2_3 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_3 find v(Q_s3) at=5.32698e-09
if q_s3_3 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_3 find v(Q_cout) at=5.32698e-09
if q_cout_3 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_4 find v(Q_s0) at=6.11036e-09
if q_s0_4 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_4 find v(Q_s1) at=6.11036e-09
if q_s1_4 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_4 find v(Q_s2) at=6.11036e-09
if q_s2_4 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_4 find v(Q_s3) at=6.11036e-09
if q_s3_4 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_4 find v(Q_cout) at=6.11036e-09
if q_cout_4 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_5 find v(Q_s0) at=6.89373e-09
if q_s0_5 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_5 find v(Q_s1) at=6.89373e-09
if q_s1_5 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_5 find v(Q_s2) at=6.89373e-09
if q_s2_5 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_5 find v(Q_s3) at=6.89373e-09
if q_s3_5 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_5 find v(Q_cout) at=6.89373e-09
if q_cout_5 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_6 find v(Q_s0) at=7.67711e-09
if q_s0_6 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_6 find v(Q_s1) at=7.67711e-09
if q_s1_6 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_6 find v(Q_s2) at=7.67711e-09
if q_s2_6 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_6 find v(Q_s3) at=7.67711e-09
if q_s3_6 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_6 find v(Q_cout) at=7.67711e-09
if q_cout_6 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_7 find v(Q_s0) at=8.46049e-09
if q_s0_7 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_7 find v(Q_s1) at=8.46049e-09
if q_s1_7 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_7 find v(Q_s2) at=8.46049e-09
if q_s2_7 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_7 find v(Q_s3) at=8.46049e-09
if q_s3_7 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_7 find v(Q_cout) at=8.46049e-09
if q_cout_7 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_8 find v(Q_s0) at=9.24387e-09
if q_s0_8 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_8 find v(Q_s1) at=9.24387e-09
if q_s1_8 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_8 find v(Q_s2) at=9.24387e-09
if q_s2_8 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_8 find v(Q_s3) at=9.24387e-09
if q_s3_8 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_8 find v(Q_cout) at=9.24387e-09
if q_cout_8 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_9 find v(Q_s0) at=1.00272e-08
if q_s0_9 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_9 find v(Q_s1) at=1.00272e-08
if q_s1_9 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_9 find v(Q_s2) at=1.00272e-08
if q_s2_9 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_9 find v(Q_s3) at=1.00272e-08
if q_s3_9 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_9 find v(Q_cout) at=1.00272e-08
if q_cout_9 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_10 find v(Q_s0) at=1.08106e-08
if q_s0_10 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_10 find v(Q_s1) at=1.08106e-08
if q_s1_10 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_10 find v(Q_s2) at=1.08106e-08
if q_s2_10 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_10 find v(Q_s3) at=1.08106e-08
if q_s3_10 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_10 find v(Q_cout) at=1.08106e-08
if q_cout_10 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_11 find v(Q_s0) at=1.15940e-08
if q_s0_11 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_11 find v(Q_s1) at=1.15940e-08
if q_s1_11 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_11 find v(Q_s2) at=1.15940e-08
if q_s2_11 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_11 find v(Q_s3) at=1.15940e-08
if q_s3_11 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_11 find v(Q_cout) at=1.15940e-08
if q_cout_11 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_12 find v(Q_s0) at=1.23774e-08
if q_s0_12 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_12 find v(Q_s1) at=1.23774e-08
if q_s1_12 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_12 find v(Q_s2) at=1.23774e-08
if q_s2_12 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_12 find v(Q_s3) at=1.23774e-08
if q_s3_12 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_12 find v(Q_cout) at=1.23774e-08
if q_cout_12 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_13 find v(Q_s0) at=1.31608e-08
if q_s0_13 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_13 find v(Q_s1) at=1.31608e-08
if q_s1_13 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_13 find v(Q_s2) at=1.31608e-08
if q_s2_13 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_13 find v(Q_s3) at=1.31608e-08
if q_s3_13 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_13 find v(Q_cout) at=1.31608e-08
if q_cout_13 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_14 find v(Q_s0) at=1.39441e-08
if q_s0_14 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_14 find v(Q_s1) at=1.39441e-08
if q_s1_14 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_14 find v(Q_s2) at=1.39441e-08
if q_s2_14 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_14 find v(Q_s3) at=1.39441e-08
if q_s3_14 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_14 find v(Q_cout) at=1.39441e-08
if q_cout_14 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_15 find v(Q_s0) at=1.47275e-08
if q_s0_15 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_15 find v(Q_s1) at=1.47275e-08
if q_s1_15 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_15 find v(Q_s2) at=1.47275e-08
if q_s2_15 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_15 find v(Q_s3) at=1.47275e-08
if q_s3_15 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_15 find v(Q_cout) at=1.47275e-08
if q_cout_15 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_16 find v(Q_s0) at=1.55109e-08
if q_s0_16 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_16 find v(Q_s1) at=1.55109e-08
if q_s1_16 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_16 find v(Q_s2) at=1.55109e-08
if q_s2_16 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_16 find v(Q_s3) at=1.55109e-08
if q_s3_16 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_16 find v(Q_cout) at=1.55109e-08
if q_cout_16 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_17 find v(Q_s0) at=1.62943e-08
if q_s0_17 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_17 find v(Q_s1) at=1.62943e-08
if q_s1_17 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_17 find v(Q_s2) at=1.62943e-08
if q_s2_17 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_17 find v(Q_s3) at=1.62943e-08
if q_s3_17 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_17 find v(Q_cout) at=1.62943e-08
if q_cout_17 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_18 find v(Q_s0) at=1.70777e-08
if q_s0_18 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_18 find v(Q_s1) at=1.70777e-08
if q_s1_18 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_18 find v(Q_s2) at=1.70777e-08
if q_s2_18 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_18 find v(Q_s3) at=1.70777e-08
if q_s3_18 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_18 find v(Q_cout) at=1.70777e-08
if q_cout_18 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_19 find v(Q_s0) at=1.78610e-08
if q_s0_19 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_19 find v(Q_s1) at=1.78610e-08
if q_s1_19 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_19 find v(Q_s2) at=1.78610e-08
if q_s2_19 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_19 find v(Q_s3) at=1.78610e-08
if q_s3_19 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_19 find v(Q_cout) at=1.78610e-08
if q_cout_19 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_20 find v(Q_s0) at=1.86444e-08
if q_s0_20 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_20 find v(Q_s1) at=1.86444e-08
if q_s1_20 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_20 find v(Q_s2) at=1.86444e-08
if q_s2_20 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_20 find v(Q_s3) at=1.86444e-08
if q_s3_20 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_20 find v(Q_cout) at=1.86444e-08
if q_cout_20 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_21 find v(Q_s0) at=1.94278e-08
if q_s0_21 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_21 find v(Q_s1) at=1.94278e-08
if q_s1_21 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_21 find v(Q_s2) at=1.94278e-08
if q_s2_21 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_21 find v(Q_s3) at=1.94278e-08
if q_s3_21 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_21 find v(Q_cout) at=1.94278e-08
if q_cout_21 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_22 find v(Q_s0) at=2.02112e-08
if q_s0_22 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_22 find v(Q_s1) at=2.02112e-08
if q_s1_22 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_22 find v(Q_s2) at=2.02112e-08
if q_s2_22 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_22 find v(Q_s3) at=2.02112e-08
if q_s3_22 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_22 find v(Q_cout) at=2.02112e-08
if q_cout_22 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_23 find v(Q_s0) at=2.09946e-08
if q_s0_23 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_23 find v(Q_s1) at=2.09946e-08
if q_s1_23 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_23 find v(Q_s2) at=2.09946e-08
if q_s2_23 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_23 find v(Q_s3) at=2.09946e-08
if q_s3_23 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_23 find v(Q_cout) at=2.09946e-08
if q_cout_23 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_24 find v(Q_s0) at=2.17779e-08
if q_s0_24 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_24 find v(Q_s1) at=2.17779e-08
if q_s1_24 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_24 find v(Q_s2) at=2.17779e-08
if q_s2_24 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_24 find v(Q_s3) at=2.17779e-08
if q_s3_24 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_24 find v(Q_cout) at=2.17779e-08
if q_cout_24 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_25 find v(Q_s0) at=2.25613e-08
if q_s0_25 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_25 find v(Q_s1) at=2.25613e-08
if q_s1_25 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_25 find v(Q_s2) at=2.25613e-08
if q_s2_25 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_25 find v(Q_s3) at=2.25613e-08
if q_s3_25 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_25 find v(Q_cout) at=2.25613e-08
if q_cout_25 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_26 find v(Q_s0) at=2.33447e-08
if q_s0_26 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_26 find v(Q_s1) at=2.33447e-08
if q_s1_26 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_26 find v(Q_s2) at=2.33447e-08
if q_s2_26 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_26 find v(Q_s3) at=2.33447e-08
if q_s3_26 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_26 find v(Q_cout) at=2.33447e-08
if q_cout_26 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_27 find v(Q_s0) at=2.41281e-08
if q_s0_27 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_27 find v(Q_s1) at=2.41281e-08
if q_s1_27 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_27 find v(Q_s2) at=2.41281e-08
if q_s2_27 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_27 find v(Q_s3) at=2.41281e-08
if q_s3_27 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_27 find v(Q_cout) at=2.41281e-08
if q_cout_27 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_28 find v(Q_s0) at=2.49114e-08
if q_s0_28 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_28 find v(Q_s1) at=2.49114e-08
if q_s1_28 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_28 find v(Q_s2) at=2.49114e-08
if q_s2_28 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_28 find v(Q_s3) at=2.49114e-08
if q_s3_28 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_28 find v(Q_cout) at=2.49114e-08
if q_cout_28 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_29 find v(Q_s0) at=2.56948e-08
if q_s0_29 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_29 find v(Q_s1) at=2.56948e-08
if q_s1_29 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_29 find v(Q_s2) at=2.56948e-08
if q_s2_29 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_29 find v(Q_s3) at=2.56948e-08
if q_s3_29 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_29 find v(Q_cout) at=2.56948e-08
if q_cout_29 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_30 find v(Q_s0) at=2.64782e-08
if q_s0_30 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_30 find v(Q_s1) at=2.64782e-08
if q_s1_30 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_30 find v(Q_s2) at=2.64782e-08
if q_s2_30 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_30 find v(Q_s3) at=2.64782e-08
if q_s3_30 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_30 find v(Q_cout) at=2.64782e-08
if q_cout_30 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_31 find v(Q_s0) at=2.72616e-08
if q_s0_31 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_31 find v(Q_s1) at=2.72616e-08
if q_s1_31 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_31 find v(Q_s2) at=2.72616e-08
if q_s2_31 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_31 find v(Q_s3) at=2.72616e-08
if q_s3_31 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_31 find v(Q_cout) at=2.72616e-08
if q_cout_31 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_32 find v(Q_s0) at=2.80450e-08
if q_s0_32 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_32 find v(Q_s1) at=2.80450e-08
if q_s1_32 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_32 find v(Q_s2) at=2.80450e-08
if q_s2_32 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_32 find v(Q_s3) at=2.80450e-08
if q_s3_32 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_32 find v(Q_cout) at=2.80450e-08
if q_cout_32 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_33 find v(Q_s0) at=2.88283e-08
if q_s0_33 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_33 find v(Q_s1) at=2.88283e-08
if q_s1_33 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_33 find v(Q_s2) at=2.88283e-08
if q_s2_33 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_33 find v(Q_s3) at=2.88283e-08
if q_s3_33 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_33 find v(Q_cout) at=2.88283e-08
if q_cout_33 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_34 find v(Q_s0) at=2.96117e-08
if q_s0_34 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_34 find v(Q_s1) at=2.96117e-08
if q_s1_34 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_34 find v(Q_s2) at=2.96117e-08
if q_s2_34 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_34 find v(Q_s3) at=2.96117e-08
if q_s3_34 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_34 find v(Q_cout) at=2.96117e-08
if q_cout_34 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_35 find v(Q_s0) at=3.03951e-08
if q_s0_35 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_35 find v(Q_s1) at=3.03951e-08
if q_s1_35 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_35 find v(Q_s2) at=3.03951e-08
if q_s2_35 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_35 find v(Q_s3) at=3.03951e-08
if q_s3_35 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_35 find v(Q_cout) at=3.03951e-08
if q_cout_35 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_36 find v(Q_s0) at=3.11785e-08
if q_s0_36 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_36 find v(Q_s1) at=3.11785e-08
if q_s1_36 > 0.9
let nerr = nerr + 1
end
meas tran q_s2_36 find v(Q_s2) at=3.11785e-08
if q_s2_36 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_36 find v(Q_s3) at=3.11785e-08
if q_s3_36 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_36 find v(Q_cout) at=3.11785e-08
if q_cout_36 < 0.9
let nerr = nerr + 1
end
meas tran q_s0_37 find v(Q_s0) at=3.19619e-08
if q_s0_37 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_37 find v(Q_s1) at=3.19619e-08
if q_s1_37 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_37 find v(Q_s2) at=3.19619e-08
if q_s2_37 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_37 find v(Q_s3) at=3.19619e-08
if q_s3_37 < 0.9
let nerr = nerr + 1
end
meas tran q_cout_37 find v(Q_cout) at=3.19619e-08
if q_cout_37 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_38 find v(Q_s0) at=3.27452e-08
if q_s0_38 > 0.9
let nerr = nerr + 1
end
meas tran q_s1_38 find v(Q_s1) at=3.27452e-08
if q_s1_38 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_38 find v(Q_s2) at=3.27452e-08
if q_s2_38 < 0.9
let nerr = nerr + 1
end
meas tran q_s3_38 find v(Q_s3) at=3.27452e-08
if q_s3_38 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_38 find v(Q_cout) at=3.27452e-08
if q_cout_38 > 0.9
let nerr = nerr + 1
end
meas tran q_s0_39 find v(Q_s0) at=3.35286e-08
if q_s0_39 < 0.9
let nerr = nerr + 1
end
meas tran q_s1_39 find v(Q_s1) at=3.35286e-08
if q_s1_39 < 0.9
let nerr = nerr + 1
end
meas tran q_s2_39 find v(Q_s2) at=3.35286e-08
if q_s2_39 > 0.9
let nerr = nerr + 1
end
meas tran q_s3_39 find v(Q_s3) at=3.35286e-08
if q_s3_39 > 0.9
let nerr = nerr + 1
end
meas tran q_cout_39 find v(Q_cout) at=3.35286e-08
if q_cout_39 > 0.9
let nerr = nerr + 1
end
echo "40 vectors checked, wrong output bits = $&nerr"
print nerr
set curplottitle = 'Supratheek-2025102064-Q10-fmax-fail-post'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/Full_Circuit/svg/Q10-fmax-fail-post-inputs.svg v(clk)+18 v(a3)+16 v(a2)+14 v(a1)+12 v(a0)+10 v(b3)+8 v(b2)+6 v(b1)+4 v(b0)+2 v(c0)
hardcopy ../../Plots/Full_Circuit/svg/Q10-fmax-fail-post-outputs.svg v(clk)+12 v(q_cout)+10 v(q_s3)+8 v(q_s2)+6 v(q_s1)+4 v(q_s0)+2 v(s3)
wrdata ../../Plots/Full_Circuit/data/Q10-fmax-fail-post.dat v(clk) v(a0) v(a1) v(a2) v(a3) v(b0) v(b1) v(b2) v(b3) v(c0) v(q_s0) v(q_s1) v(q_s2) v(q_s3) v(q_cout) v(s0) v(s1) v(s2) v(s3) v(cout)
plot v(clk)+18 v(a3)+16 v(a2)+14 v(a1)+12 v(a0)+10 v(b3)+8 v(b2)+6 v(b1)+4 v(b0)+2 v(c0)
plot v(clk)+12 v(q_cout)+10 v(q_s3)+8 v(q_s2)+6 v(q_s1)+4 v(q_s0)+2 v(s3)
.endc
.end
