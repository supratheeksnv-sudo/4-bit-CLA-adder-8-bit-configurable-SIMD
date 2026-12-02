* Supratheek-2025102064 : Part II functional test of the SIMD adder in both modes and of the baseline adder (POST-LAYOUT), 20 vectors, 2 ns each
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.include "../../Netlists/Extracted/simd8_extracted.spice"
.include "../../Netlists/Extracted/base8_extracted.spice"
Va0 a0_s 0 PWL(0 1.8 8e-09 1.8 8.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.2e-08 1.8 2.202e-08 0 2.6e-08 0 2.602e-08 1.8 3.4e-08 1.8 3.402e-08 0)
Xa0_d1 a0_s a0_m vdd gnd inv wn=10 wp=20
Xa0_d2 a0_m a0 vdd gnd inv wn=20 wp=40
Va1 a1_s 0 PWL(0 1.8 8e-09 1.8 8.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.4e-08 1.8 2.402e-08 0 2.8e-08 0 2.802e-08 1.8 3e-08 1.8 3.002e-08 0 3.2e-08 0 3.202e-08 1.8)
Xa1_d1 a1_s a1_m vdd gnd inv wn=10 wp=20
Xa1_d2 a1_m a1 vdd gnd inv wn=20 wp=40
Va2 a2_s 0 PWL(0 1.8 8e-09 1.8 8.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 3e-08 1.8 3.002e-08 0 3.2e-08 0 3.202e-08 1.8 3.6e-08 1.8 3.602e-08 0)
Xa2_d1 a2_s a2_m vdd gnd inv wn=10 wp=20
Xa2_d2 a2_m a2 vdd gnd inv wn=20 wp=40
Va3 a3_s 0 PWL(0 1.8 1.6e-08 1.8 1.602e-08 0 2.2e-08 0 2.202e-08 1.8 2.4e-08 1.8 2.402e-08 0 3.6e-08 0 3.602e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xa3_d1 a3_s a3_m vdd gnd inv wn=10 wp=20
Xa3_d2 a3_m a3 vdd gnd inv wn=20 wp=40
Va4 a4_s 0 PWL(0 1.8 4e-09 1.8 4.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2.2e-08 0 2.202e-08 1.8 2.4e-08 1.8 2.402e-08 0 2.6e-08 0 2.602e-08 1.8 2.8e-08 1.8 2.802e-08 0 3.4e-08 0 3.402e-08 1.8 3.6e-08 1.8 3.602e-08 0)
Xa4_d1 a4_s a4_m vdd gnd inv wn=10 wp=20
Xa4_d2 a4_m a4 vdd gnd inv wn=20 wp=40
Va5 a5_s 0 PWL(0 1.8 4e-09 1.8 4.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.2e-08 1.8 2.202e-08 0 2.4e-08 0 2.402e-08 1.8 2.6e-08 1.8 2.602e-08 0 3e-08 0 3.002e-08 1.8 3.4e-08 1.8 3.402e-08 0 3.6e-08 0 3.602e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xa5_d1 a5_s a5_m vdd gnd inv wn=10 wp=20
Xa5_d2 a5_m a5 vdd gnd inv wn=20 wp=40
Va6 a6_s 0 PWL(0 1.8 4e-09 1.8 4.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.6e-08 1.8 2.602e-08 0 3e-08 0 3.002e-08 1.8 3.2e-08 1.8 3.202e-08 0 3.6e-08 0 3.602e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xa6_d1 a6_s a6_m vdd gnd inv wn=10 wp=20
Xa6_d2 a6_m a6 vdd gnd inv wn=20 wp=40
Va7 a7_s 0 PWL(0 1.8 4e-09 1.8 4.02e-09 0 8e-09 0 8.02e-09 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.2e-08 1.8 2.202e-08 0 2.4e-08 0 2.402e-08 1.8 2.6e-08 1.8 2.602e-08 0 3.2e-08 0 3.202e-08 1.8)
Xa7_d1 a7_s a7_m vdd gnd inv wn=10 wp=20
Xa7_d2 a7_m a7 vdd gnd inv wn=20 wp=40
Vb0 b0_s 0 PWL(0 0 4e-09 0 4.02e-09 1.8 8e-09 1.8 8.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2.2e-08 0 2.202e-08 1.8 2.6e-08 1.8 2.602e-08 0 3e-08 0 3.002e-08 1.8 3.6e-08 1.8 3.602e-08 0 3.8e-08 0 3.802e-08 1.8)
Xb0_d1 b0_s b0_m vdd gnd inv wn=10 wp=20
Xb0_d2 b0_m b0 vdd gnd inv wn=20 wp=40
Vb1 b1_s 0 PWL(0 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.8e-08 1.8 2.802e-08 0 3e-08 0 3.002e-08 1.8 3.2e-08 1.8 3.202e-08 0 3.4e-08 0 3.402e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xb1_d1 b1_s b1_m vdd gnd inv wn=10 wp=20
Xb1_d2 b1_m b1 vdd gnd inv wn=20 wp=40
Vb2 b2_s 0 PWL(0 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.2e-08 1.8 2.202e-08 0 3.4e-08 0 3.402e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xb2_d1 b2_s b2_m vdd gnd inv wn=10 wp=20
Xb2_d2 b2_m b2 vdd gnd inv wn=20 wp=40
Vb3 b3_s 0 PWL(0 0 8e-09 0 8.02e-09 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.2e-08 1.8 2.202e-08 0 2.4e-08 0 2.402e-08 1.8 2.8e-08 1.8 2.802e-08 0 3e-08 0 3.002e-08 1.8 3.2e-08 1.8 3.202e-08 0 3.4e-08 0 3.402e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xb3_d1 b3_s b3_m vdd gnd inv wn=10 wp=20
Xb3_d2 b3_m b3 vdd gnd inv wn=20 wp=40
Vb4 b4_s 0 PWL(0 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2.2e-08 0 2.202e-08 1.8 2.6e-08 1.8 2.602e-08 0 3e-08 0 3.002e-08 1.8 3.2e-08 1.8 3.202e-08 0 3.4e-08 0 3.402e-08 1.8 3.6e-08 1.8 3.602e-08 0)
Xb4_d1 b4_s b4_m vdd gnd inv wn=10 wp=20
Xb4_d2 b4_m b4 vdd gnd inv wn=20 wp=40
Vb5 b5_s 0 PWL(0 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.4e-08 1.8 2.402e-08 0 2.8e-08 0 2.802e-08 1.8 3.6e-08 1.8 3.602e-08 0 3.8e-08 0 3.802e-08 1.8)
Xb5_d1 b5_s b5_m vdd gnd inv wn=10 wp=20
Xb5_d2 b5_m b5 vdd gnd inv wn=20 wp=40
Vb6 b6_s 0 PWL(0 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.4e-08 1.8 2.402e-08 0 2.6e-08 0 2.602e-08 1.8 2.8e-08 1.8 2.802e-08 0 3e-08 0 3.002e-08 1.8 3.6e-08 1.8 3.602e-08 0)
Xb6_d1 b6_s b6_m vdd gnd inv wn=10 wp=20
Xb6_d2 b6_m b6 vdd gnd inv wn=20 wp=40
Vb7 b7_s 0 PWL(0 0 8e-09 0 8.02e-09 1.8 1.6e-08 1.8 1.602e-08 0 2e-08 0 2.002e-08 1.8 2.8e-08 1.8 2.802e-08 0 3.2e-08 0 3.202e-08 1.8)
Xb7_d1 b7_s b7_m vdd gnd inv wn=10 wp=20
Xb7_d2 b7_m b7 vdd gnd inv wn=20 wp=40
Vcin cin_s 0 PWL(0 1.8 4e-09 1.8 4.02e-09 0 1.2e-08 0 1.202e-08 1.8 1.6e-08 1.8 1.602e-08 0 1.8e-08 0 1.802e-08 1.8 2.2e-08 1.8 2.202e-08 0 2.6e-08 0 2.602e-08 1.8 2.8e-08 1.8 2.802e-08 0 3.6e-08 0 3.602e-08 1.8 3.8e-08 1.8 3.802e-08 0)
Xcin_d1 cin_s cin_m vdd gnd inv wn=10 wp=20
Xcin_d2 cin_m cin vdd gnd inv wn=20 wp=40
Vmode mode 0 PWL(0 0 2e-09 0 2.02e-09 1.8 4e-09 1.8 4.02e-09 0 6e-09 0 6.02e-09 1.8 8e-09 1.8 8.02e-09 0 1e-08 0 1.002e-08 1.8 1.2e-08 1.8 1.202e-08 0 1.4e-08 0 1.402e-08 1.8 1.6e-08 1.8 1.602e-08 0 1.8e-08 0 1.802e-08 1.8 2e-08 1.8 2.002e-08 0 3e-08 0 3.002e-08 1.8 3.2e-08 1.8 3.202e-08 0 3.8e-08 0 3.802e-08 1.8)
Xsimd a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 cout mode vdd gnd simd8_extracted
Xbase_b a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0_b s1_b s2_b s3_b s4_b s5_b s6_b s7_b cout_b vdd gnd base8_extracted
.control
tran 2p 4e-08
let nerr = 0
meas tran v0_s0 FIND v(s0) AT=1.9e-09
if v0_s0 > 0.9
let nerr = nerr + 1
end
meas tran v0_s1 FIND v(s1) AT=1.9e-09
if v0_s1 > 0.9
let nerr = nerr + 1
end
meas tran v0_s2 FIND v(s2) AT=1.9e-09
if v0_s2 > 0.9
let nerr = nerr + 1
end
meas tran v0_s3 FIND v(s3) AT=1.9e-09
if v0_s3 > 0.9
let nerr = nerr + 1
end
meas tran v0_s4 FIND v(s4) AT=1.9e-09
if v0_s4 > 0.9
let nerr = nerr + 1
end
meas tran v0_s5 FIND v(s5) AT=1.9e-09
if v0_s5 > 0.9
let nerr = nerr + 1
end
meas tran v0_s6 FIND v(s6) AT=1.9e-09
if v0_s6 > 0.9
let nerr = nerr + 1
end
meas tran v0_s7 FIND v(s7) AT=1.9e-09
if v0_s7 > 0.9
let nerr = nerr + 1
end
meas tran v0_cout FIND v(cout) AT=1.9e-09
if v0_cout < 0.9
let nerr = nerr + 1
end
meas tran w0_s0 FIND v(s0_b) AT=1.9e-09
if w0_s0 > 0.9
let nerr = nerr + 1
end
meas tran w0_s1 FIND v(s1_b) AT=1.9e-09
if w0_s1 > 0.9
let nerr = nerr + 1
end
meas tran w0_s2 FIND v(s2_b) AT=1.9e-09
if w0_s2 > 0.9
let nerr = nerr + 1
end
meas tran w0_s3 FIND v(s3_b) AT=1.9e-09
if w0_s3 > 0.9
let nerr = nerr + 1
end
meas tran w0_s4 FIND v(s4_b) AT=1.9e-09
if w0_s4 > 0.9
let nerr = nerr + 1
end
meas tran w0_s5 FIND v(s5_b) AT=1.9e-09
if w0_s5 > 0.9
let nerr = nerr + 1
end
meas tran w0_s6 FIND v(s6_b) AT=1.9e-09
if w0_s6 > 0.9
let nerr = nerr + 1
end
meas tran w0_s7 FIND v(s7_b) AT=1.9e-09
if w0_s7 > 0.9
let nerr = nerr + 1
end
meas tran w0_cout FIND v(cout_b) AT=1.9e-09
if w0_cout < 0.9
let nerr = nerr + 1
end
meas tran v1_s0 FIND v(s0) AT=3.9e-09
if v1_s0 > 0.9
let nerr = nerr + 1
end
meas tran v1_s1 FIND v(s1) AT=3.9e-09
if v1_s1 > 0.9
let nerr = nerr + 1
end
meas tran v1_s2 FIND v(s2) AT=3.9e-09
if v1_s2 > 0.9
let nerr = nerr + 1
end
meas tran v1_s3 FIND v(s3) AT=3.9e-09
if v1_s3 > 0.9
let nerr = nerr + 1
end
meas tran v1_s4 FIND v(s4) AT=3.9e-09
if v1_s4 < 0.9
let nerr = nerr + 1
end
meas tran v1_s5 FIND v(s5) AT=3.9e-09
if v1_s5 < 0.9
let nerr = nerr + 1
end
meas tran v1_s6 FIND v(s6) AT=3.9e-09
if v1_s6 < 0.9
let nerr = nerr + 1
end
meas tran v1_s7 FIND v(s7) AT=3.9e-09
if v1_s7 < 0.9
let nerr = nerr + 1
end
meas tran v1_cout FIND v(cout) AT=3.9e-09
if v1_cout > 0.9
let nerr = nerr + 1
end
meas tran v2_s0 FIND v(s0) AT=5.9e-09
if v2_s0 > 0.9
let nerr = nerr + 1
end
meas tran v2_s1 FIND v(s1) AT=5.9e-09
if v2_s1 > 0.9
let nerr = nerr + 1
end
meas tran v2_s2 FIND v(s2) AT=5.9e-09
if v2_s2 > 0.9
let nerr = nerr + 1
end
meas tran v2_s3 FIND v(s3) AT=5.9e-09
if v2_s3 > 0.9
let nerr = nerr + 1
end
meas tran v2_s4 FIND v(s4) AT=5.9e-09
if v2_s4 < 0.9
let nerr = nerr + 1
end
meas tran v2_s5 FIND v(s5) AT=5.9e-09
if v2_s5 > 0.9
let nerr = nerr + 1
end
meas tran v2_s6 FIND v(s6) AT=5.9e-09
if v2_s6 > 0.9
let nerr = nerr + 1
end
meas tran v2_s7 FIND v(s7) AT=5.9e-09
if v2_s7 > 0.9
let nerr = nerr + 1
end
meas tran v2_cout FIND v(cout) AT=5.9e-09
if v2_cout > 0.9
let nerr = nerr + 1
end
meas tran w2_s0 FIND v(s0_b) AT=5.9e-09
if w2_s0 > 0.9
let nerr = nerr + 1
end
meas tran w2_s1 FIND v(s1_b) AT=5.9e-09
if w2_s1 > 0.9
let nerr = nerr + 1
end
meas tran w2_s2 FIND v(s2_b) AT=5.9e-09
if w2_s2 > 0.9
let nerr = nerr + 1
end
meas tran w2_s3 FIND v(s3_b) AT=5.9e-09
if w2_s3 > 0.9
let nerr = nerr + 1
end
meas tran w2_s4 FIND v(s4_b) AT=5.9e-09
if w2_s4 < 0.9
let nerr = nerr + 1
end
meas tran w2_s5 FIND v(s5_b) AT=5.9e-09
if w2_s5 > 0.9
let nerr = nerr + 1
end
meas tran w2_s6 FIND v(s6_b) AT=5.9e-09
if w2_s6 > 0.9
let nerr = nerr + 1
end
meas tran w2_s7 FIND v(s7_b) AT=5.9e-09
if w2_s7 > 0.9
let nerr = nerr + 1
end
meas tran w2_cout FIND v(cout_b) AT=5.9e-09
if w2_cout > 0.9
let nerr = nerr + 1
end
meas tran v3_s0 FIND v(s0) AT=7.9e-09
if v3_s0 > 0.9
let nerr = nerr + 1
end
meas tran v3_s1 FIND v(s1) AT=7.9e-09
if v3_s1 > 0.9
let nerr = nerr + 1
end
meas tran v3_s2 FIND v(s2) AT=7.9e-09
if v3_s2 > 0.9
let nerr = nerr + 1
end
meas tran v3_s3 FIND v(s3) AT=7.9e-09
if v3_s3 > 0.9
let nerr = nerr + 1
end
meas tran v3_s4 FIND v(s4) AT=7.9e-09
if v3_s4 > 0.9
let nerr = nerr + 1
end
meas tran v3_s5 FIND v(s5) AT=7.9e-09
if v3_s5 > 0.9
let nerr = nerr + 1
end
meas tran v3_s6 FIND v(s6) AT=7.9e-09
if v3_s6 > 0.9
let nerr = nerr + 1
end
meas tran v3_s7 FIND v(s7) AT=7.9e-09
if v3_s7 > 0.9
let nerr = nerr + 1
end
meas tran v3_cout FIND v(cout) AT=7.9e-09
if v3_cout > 0.9
let nerr = nerr + 1
end
meas tran v4_s0 FIND v(s0) AT=9.9e-09
if v4_s0 > 0.9
let nerr = nerr + 1
end
meas tran v4_s1 FIND v(s1) AT=9.9e-09
if v4_s1 > 0.9
let nerr = nerr + 1
end
meas tran v4_s2 FIND v(s2) AT=9.9e-09
if v4_s2 > 0.9
let nerr = nerr + 1
end
meas tran v4_s3 FIND v(s3) AT=9.9e-09
if v4_s3 > 0.9
let nerr = nerr + 1
end
meas tran v4_s4 FIND v(s4) AT=9.9e-09
if v4_s4 < 0.9
let nerr = nerr + 1
end
meas tran v4_s5 FIND v(s5) AT=9.9e-09
if v4_s5 > 0.9
let nerr = nerr + 1
end
meas tran v4_s6 FIND v(s6) AT=9.9e-09
if v4_s6 > 0.9
let nerr = nerr + 1
end
meas tran v4_s7 FIND v(s7) AT=9.9e-09
if v4_s7 > 0.9
let nerr = nerr + 1
end
meas tran v4_cout FIND v(cout) AT=9.9e-09
if v4_cout < 0.9
let nerr = nerr + 1
end
meas tran w4_s0 FIND v(s0_b) AT=9.9e-09
if w4_s0 > 0.9
let nerr = nerr + 1
end
meas tran w4_s1 FIND v(s1_b) AT=9.9e-09
if w4_s1 > 0.9
let nerr = nerr + 1
end
meas tran w4_s2 FIND v(s2_b) AT=9.9e-09
if w4_s2 > 0.9
let nerr = nerr + 1
end
meas tran w4_s3 FIND v(s3_b) AT=9.9e-09
if w4_s3 > 0.9
let nerr = nerr + 1
end
meas tran w4_s4 FIND v(s4_b) AT=9.9e-09
if w4_s4 < 0.9
let nerr = nerr + 1
end
meas tran w4_s5 FIND v(s5_b) AT=9.9e-09
if w4_s5 > 0.9
let nerr = nerr + 1
end
meas tran w4_s6 FIND v(s6_b) AT=9.9e-09
if w4_s6 > 0.9
let nerr = nerr + 1
end
meas tran w4_s7 FIND v(s7_b) AT=9.9e-09
if w4_s7 > 0.9
let nerr = nerr + 1
end
meas tran w4_cout FIND v(cout_b) AT=9.9e-09
if w4_cout < 0.9
let nerr = nerr + 1
end
meas tran v5_s0 FIND v(s0) AT=1.19e-08
if v5_s0 > 0.9
let nerr = nerr + 1
end
meas tran v5_s1 FIND v(s1) AT=1.19e-08
if v5_s1 > 0.9
let nerr = nerr + 1
end
meas tran v5_s2 FIND v(s2) AT=1.19e-08
if v5_s2 > 0.9
let nerr = nerr + 1
end
meas tran v5_s3 FIND v(s3) AT=1.19e-08
if v5_s3 > 0.9
let nerr = nerr + 1
end
meas tran v5_s4 FIND v(s4) AT=1.19e-08
if v5_s4 > 0.9
let nerr = nerr + 1
end
meas tran v5_s5 FIND v(s5) AT=1.19e-08
if v5_s5 > 0.9
let nerr = nerr + 1
end
meas tran v5_s6 FIND v(s6) AT=1.19e-08
if v5_s6 > 0.9
let nerr = nerr + 1
end
meas tran v5_s7 FIND v(s7) AT=1.19e-08
if v5_s7 > 0.9
let nerr = nerr + 1
end
meas tran v5_cout FIND v(cout) AT=1.19e-08
if v5_cout < 0.9
let nerr = nerr + 1
end
meas tran v6_s0 FIND v(s0) AT=1.39e-08
if v6_s0 < 0.9
let nerr = nerr + 1
end
meas tran v6_s1 FIND v(s1) AT=1.39e-08
if v6_s1 < 0.9
let nerr = nerr + 1
end
meas tran v6_s2 FIND v(s2) AT=1.39e-08
if v6_s2 < 0.9
let nerr = nerr + 1
end
meas tran v6_s3 FIND v(s3) AT=1.39e-08
if v6_s3 < 0.9
let nerr = nerr + 1
end
meas tran v6_s4 FIND v(s4) AT=1.39e-08
if v6_s4 < 0.9
let nerr = nerr + 1
end
meas tran v6_s5 FIND v(s5) AT=1.39e-08
if v6_s5 < 0.9
let nerr = nerr + 1
end
meas tran v6_s6 FIND v(s6) AT=1.39e-08
if v6_s6 < 0.9
let nerr = nerr + 1
end
meas tran v6_s7 FIND v(s7) AT=1.39e-08
if v6_s7 < 0.9
let nerr = nerr + 1
end
meas tran v6_cout FIND v(cout) AT=1.39e-08
if v6_cout < 0.9
let nerr = nerr + 1
end
meas tran w6_s0 FIND v(s0_b) AT=1.39e-08
if w6_s0 < 0.9
let nerr = nerr + 1
end
meas tran w6_s1 FIND v(s1_b) AT=1.39e-08
if w6_s1 < 0.9
let nerr = nerr + 1
end
meas tran w6_s2 FIND v(s2_b) AT=1.39e-08
if w6_s2 < 0.9
let nerr = nerr + 1
end
meas tran w6_s3 FIND v(s3_b) AT=1.39e-08
if w6_s3 < 0.9
let nerr = nerr + 1
end
meas tran w6_s4 FIND v(s4_b) AT=1.39e-08
if w6_s4 < 0.9
let nerr = nerr + 1
end
meas tran w6_s5 FIND v(s5_b) AT=1.39e-08
if w6_s5 < 0.9
let nerr = nerr + 1
end
meas tran w6_s6 FIND v(s6_b) AT=1.39e-08
if w6_s6 < 0.9
let nerr = nerr + 1
end
meas tran w6_s7 FIND v(s7_b) AT=1.39e-08
if w6_s7 < 0.9
let nerr = nerr + 1
end
meas tran w6_cout FIND v(cout_b) AT=1.39e-08
if w6_cout < 0.9
let nerr = nerr + 1
end
meas tran v7_s0 FIND v(s0) AT=1.59e-08
if v7_s0 < 0.9
let nerr = nerr + 1
end
meas tran v7_s1 FIND v(s1) AT=1.59e-08
if v7_s1 < 0.9
let nerr = nerr + 1
end
meas tran v7_s2 FIND v(s2) AT=1.59e-08
if v7_s2 < 0.9
let nerr = nerr + 1
end
meas tran v7_s3 FIND v(s3) AT=1.59e-08
if v7_s3 < 0.9
let nerr = nerr + 1
end
meas tran v7_s4 FIND v(s4) AT=1.59e-08
if v7_s4 > 0.9
let nerr = nerr + 1
end
meas tran v7_s5 FIND v(s5) AT=1.59e-08
if v7_s5 < 0.9
let nerr = nerr + 1
end
meas tran v7_s6 FIND v(s6) AT=1.59e-08
if v7_s6 < 0.9
let nerr = nerr + 1
end
meas tran v7_s7 FIND v(s7) AT=1.59e-08
if v7_s7 < 0.9
let nerr = nerr + 1
end
meas tran v7_cout FIND v(cout) AT=1.59e-08
if v7_cout < 0.9
let nerr = nerr + 1
end
meas tran v8_s0 FIND v(s0) AT=1.79e-08
if v8_s0 > 0.9
let nerr = nerr + 1
end
meas tran v8_s1 FIND v(s1) AT=1.79e-08
if v8_s1 > 0.9
let nerr = nerr + 1
end
meas tran v8_s2 FIND v(s2) AT=1.79e-08
if v8_s2 > 0.9
let nerr = nerr + 1
end
meas tran v8_s3 FIND v(s3) AT=1.79e-08
if v8_s3 > 0.9
let nerr = nerr + 1
end
meas tran v8_s4 FIND v(s4) AT=1.79e-08
if v8_s4 > 0.9
let nerr = nerr + 1
end
meas tran v8_s5 FIND v(s5) AT=1.79e-08
if v8_s5 > 0.9
let nerr = nerr + 1
end
meas tran v8_s6 FIND v(s6) AT=1.79e-08
if v8_s6 > 0.9
let nerr = nerr + 1
end
meas tran v8_s7 FIND v(s7) AT=1.79e-08
if v8_s7 > 0.9
let nerr = nerr + 1
end
meas tran v8_cout FIND v(cout) AT=1.79e-08
if v8_cout > 0.9
let nerr = nerr + 1
end
meas tran w8_s0 FIND v(s0_b) AT=1.79e-08
if w8_s0 > 0.9
let nerr = nerr + 1
end
meas tran w8_s1 FIND v(s1_b) AT=1.79e-08
if w8_s1 > 0.9
let nerr = nerr + 1
end
meas tran w8_s2 FIND v(s2_b) AT=1.79e-08
if w8_s2 > 0.9
let nerr = nerr + 1
end
meas tran w8_s3 FIND v(s3_b) AT=1.79e-08
if w8_s3 > 0.9
let nerr = nerr + 1
end
meas tran w8_s4 FIND v(s4_b) AT=1.79e-08
if w8_s4 > 0.9
let nerr = nerr + 1
end
meas tran w8_s5 FIND v(s5_b) AT=1.79e-08
if w8_s5 > 0.9
let nerr = nerr + 1
end
meas tran w8_s6 FIND v(s6_b) AT=1.79e-08
if w8_s6 > 0.9
let nerr = nerr + 1
end
meas tran w8_s7 FIND v(s7_b) AT=1.79e-08
if w8_s7 > 0.9
let nerr = nerr + 1
end
meas tran w8_cout FIND v(cout_b) AT=1.79e-08
if w8_cout > 0.9
let nerr = nerr + 1
end
meas tran v9_s0 FIND v(s0) AT=1.99e-08
if v9_s0 < 0.9
let nerr = nerr + 1
end
meas tran v9_s1 FIND v(s1) AT=1.99e-08
if v9_s1 > 0.9
let nerr = nerr + 1
end
meas tran v9_s2 FIND v(s2) AT=1.99e-08
if v9_s2 > 0.9
let nerr = nerr + 1
end
meas tran v9_s3 FIND v(s3) AT=1.99e-08
if v9_s3 > 0.9
let nerr = nerr + 1
end
meas tran v9_s4 FIND v(s4) AT=1.99e-08
if v9_s4 > 0.9
let nerr = nerr + 1
end
meas tran v9_s5 FIND v(s5) AT=1.99e-08
if v9_s5 > 0.9
let nerr = nerr + 1
end
meas tran v9_s6 FIND v(s6) AT=1.99e-08
if v9_s6 > 0.9
let nerr = nerr + 1
end
meas tran v9_s7 FIND v(s7) AT=1.99e-08
if v9_s7 > 0.9
let nerr = nerr + 1
end
meas tran v9_cout FIND v(cout) AT=1.99e-08
if v9_cout > 0.9
let nerr = nerr + 1
end
meas tran v10_s0 FIND v(s0) AT=2.19e-08
if v10_s0 > 0.9
let nerr = nerr + 1
end
meas tran v10_s1 FIND v(s1) AT=2.19e-08
if v10_s1 < 0.9
let nerr = nerr + 1
end
meas tran v10_s2 FIND v(s2) AT=2.19e-08
if v10_s2 < 0.9
let nerr = nerr + 1
end
meas tran v10_s3 FIND v(s3) AT=2.19e-08
if v10_s3 > 0.9
let nerr = nerr + 1
end
meas tran v10_s4 FIND v(s4) AT=2.19e-08
if v10_s4 < 0.9
let nerr = nerr + 1
end
meas tran v10_s5 FIND v(s5) AT=2.19e-08
if v10_s5 > 0.9
let nerr = nerr + 1
end
meas tran v10_s6 FIND v(s6) AT=2.19e-08
if v10_s6 < 0.9
let nerr = nerr + 1
end
meas tran v10_s7 FIND v(s7) AT=2.19e-08
if v10_s7 < 0.9
let nerr = nerr + 1
end
meas tran v10_cout FIND v(cout) AT=2.19e-08
if v10_cout < 0.9
let nerr = nerr + 1
end
meas tran w10_s0 FIND v(s0_b) AT=2.19e-08
if w10_s0 > 0.9
let nerr = nerr + 1
end
meas tran w10_s1 FIND v(s1_b) AT=2.19e-08
if w10_s1 < 0.9
let nerr = nerr + 1
end
meas tran w10_s2 FIND v(s2_b) AT=2.19e-08
if w10_s2 < 0.9
let nerr = nerr + 1
end
meas tran w10_s3 FIND v(s3_b) AT=2.19e-08
if w10_s3 > 0.9
let nerr = nerr + 1
end
meas tran w10_s4 FIND v(s4_b) AT=2.19e-08
if w10_s4 < 0.9
let nerr = nerr + 1
end
meas tran w10_s5 FIND v(s5_b) AT=2.19e-08
if w10_s5 > 0.9
let nerr = nerr + 1
end
meas tran w10_s6 FIND v(s6_b) AT=2.19e-08
if w10_s6 < 0.9
let nerr = nerr + 1
end
meas tran w10_s7 FIND v(s7_b) AT=2.19e-08
if w10_s7 < 0.9
let nerr = nerr + 1
end
meas tran w10_cout FIND v(cout_b) AT=2.19e-08
if w10_cout < 0.9
let nerr = nerr + 1
end
meas tran v11_s0 FIND v(s0) AT=2.39e-08
if v11_s0 < 0.9
let nerr = nerr + 1
end
meas tran v11_s1 FIND v(s1) AT=2.39e-08
if v11_s1 > 0.9
let nerr = nerr + 1
end
meas tran v11_s2 FIND v(s2) AT=2.39e-08
if v11_s2 > 0.9
let nerr = nerr + 1
end
meas tran v11_s3 FIND v(s3) AT=2.39e-08
if v11_s3 > 0.9
let nerr = nerr + 1
end
meas tran v11_s4 FIND v(s4) AT=2.39e-08
if v11_s4 < 0.9
let nerr = nerr + 1
end
meas tran v11_s5 FIND v(s5) AT=2.39e-08
if v11_s5 > 0.9
let nerr = nerr + 1
end
meas tran v11_s6 FIND v(s6) AT=2.39e-08
if v11_s6 < 0.9
let nerr = nerr + 1
end
meas tran v11_s7 FIND v(s7) AT=2.39e-08
if v11_s7 > 0.9
let nerr = nerr + 1
end
meas tran v11_cout FIND v(cout) AT=2.39e-08
if v11_cout < 0.9
let nerr = nerr + 1
end
meas tran w11_s0 FIND v(s0_b) AT=2.39e-08
if w11_s0 < 0.9
let nerr = nerr + 1
end
meas tran w11_s1 FIND v(s1_b) AT=2.39e-08
if w11_s1 > 0.9
let nerr = nerr + 1
end
meas tran w11_s2 FIND v(s2_b) AT=2.39e-08
if w11_s2 > 0.9
let nerr = nerr + 1
end
meas tran w11_s3 FIND v(s3_b) AT=2.39e-08
if w11_s3 > 0.9
let nerr = nerr + 1
end
meas tran w11_s4 FIND v(s4_b) AT=2.39e-08
if w11_s4 < 0.9
let nerr = nerr + 1
end
meas tran w11_s5 FIND v(s5_b) AT=2.39e-08
if w11_s5 > 0.9
let nerr = nerr + 1
end
meas tran w11_s6 FIND v(s6_b) AT=2.39e-08
if w11_s6 < 0.9
let nerr = nerr + 1
end
meas tran w11_s7 FIND v(s7_b) AT=2.39e-08
if w11_s7 > 0.9
let nerr = nerr + 1
end
meas tran w11_cout FIND v(cout_b) AT=2.39e-08
if w11_cout < 0.9
let nerr = nerr + 1
end
meas tran v12_s0 FIND v(s0) AT=2.59e-08
if v12_s0 < 0.9
let nerr = nerr + 1
end
meas tran v12_s1 FIND v(s1) AT=2.59e-08
if v12_s1 < 0.9
let nerr = nerr + 1
end
meas tran v12_s2 FIND v(s2) AT=2.59e-08
if v12_s2 < 0.9
let nerr = nerr + 1
end
meas tran v12_s3 FIND v(s3) AT=2.59e-08
if v12_s3 < 0.9
let nerr = nerr + 1
end
meas tran v12_s4 FIND v(s4) AT=2.59e-08
if v12_s4 < 0.9
let nerr = nerr + 1
end
meas tran v12_s5 FIND v(s5) AT=2.59e-08
if v12_s5 < 0.9
let nerr = nerr + 1
end
meas tran v12_s6 FIND v(s6) AT=2.59e-08
if v12_s6 < 0.9
let nerr = nerr + 1
end
meas tran v12_s7 FIND v(s7) AT=2.59e-08
if v12_s7 > 0.9
let nerr = nerr + 1
end
meas tran v12_cout FIND v(cout) AT=2.59e-08
if v12_cout < 0.9
let nerr = nerr + 1
end
meas tran w12_s0 FIND v(s0_b) AT=2.59e-08
if w12_s0 < 0.9
let nerr = nerr + 1
end
meas tran w12_s1 FIND v(s1_b) AT=2.59e-08
if w12_s1 < 0.9
let nerr = nerr + 1
end
meas tran w12_s2 FIND v(s2_b) AT=2.59e-08
if w12_s2 < 0.9
let nerr = nerr + 1
end
meas tran w12_s3 FIND v(s3_b) AT=2.59e-08
if w12_s3 < 0.9
let nerr = nerr + 1
end
meas tran w12_s4 FIND v(s4_b) AT=2.59e-08
if w12_s4 < 0.9
let nerr = nerr + 1
end
meas tran w12_s5 FIND v(s5_b) AT=2.59e-08
if w12_s5 < 0.9
let nerr = nerr + 1
end
meas tran w12_s6 FIND v(s6_b) AT=2.59e-08
if w12_s6 < 0.9
let nerr = nerr + 1
end
meas tran w12_s7 FIND v(s7_b) AT=2.59e-08
if w12_s7 > 0.9
let nerr = nerr + 1
end
meas tran w12_cout FIND v(cout_b) AT=2.59e-08
if w12_cout < 0.9
let nerr = nerr + 1
end
meas tran v13_s0 FIND v(s0) AT=2.79e-08
if v13_s0 > 0.9
let nerr = nerr + 1
end
meas tran v13_s1 FIND v(s1) AT=2.79e-08
if v13_s1 > 0.9
let nerr = nerr + 1
end
meas tran v13_s2 FIND v(s2) AT=2.79e-08
if v13_s2 > 0.9
let nerr = nerr + 1
end
meas tran v13_s3 FIND v(s3) AT=2.79e-08
if v13_s3 > 0.9
let nerr = nerr + 1
end
meas tran v13_s4 FIND v(s4) AT=2.79e-08
if v13_s4 > 0.9
let nerr = nerr + 1
end
meas tran v13_s5 FIND v(s5) AT=2.79e-08
if v13_s5 < 0.9
let nerr = nerr + 1
end
meas tran v13_s6 FIND v(s6) AT=2.79e-08
if v13_s6 < 0.9
let nerr = nerr + 1
end
meas tran v13_s7 FIND v(s7) AT=2.79e-08
if v13_s7 < 0.9
let nerr = nerr + 1
end
meas tran v13_cout FIND v(cout) AT=2.79e-08
if v13_cout > 0.9
let nerr = nerr + 1
end
meas tran w13_s0 FIND v(s0_b) AT=2.79e-08
if w13_s0 > 0.9
let nerr = nerr + 1
end
meas tran w13_s1 FIND v(s1_b) AT=2.79e-08
if w13_s1 > 0.9
let nerr = nerr + 1
end
meas tran w13_s2 FIND v(s2_b) AT=2.79e-08
if w13_s2 > 0.9
let nerr = nerr + 1
end
meas tran w13_s3 FIND v(s3_b) AT=2.79e-08
if w13_s3 > 0.9
let nerr = nerr + 1
end
meas tran w13_s4 FIND v(s4_b) AT=2.79e-08
if w13_s4 > 0.9
let nerr = nerr + 1
end
meas tran w13_s5 FIND v(s5_b) AT=2.79e-08
if w13_s5 < 0.9
let nerr = nerr + 1
end
meas tran w13_s6 FIND v(s6_b) AT=2.79e-08
if w13_s6 < 0.9
let nerr = nerr + 1
end
meas tran w13_s7 FIND v(s7_b) AT=2.79e-08
if w13_s7 < 0.9
let nerr = nerr + 1
end
meas tran w13_cout FIND v(cout_b) AT=2.79e-08
if w13_cout > 0.9
let nerr = nerr + 1
end
meas tran v14_s0 FIND v(s0) AT=2.99e-08
if v14_s0 < 0.9
let nerr = nerr + 1
end
meas tran v14_s1 FIND v(s1) AT=2.99e-08
if v14_s1 < 0.9
let nerr = nerr + 1
end
meas tran v14_s2 FIND v(s2) AT=2.99e-08
if v14_s2 < 0.9
let nerr = nerr + 1
end
meas tran v14_s3 FIND v(s3) AT=2.99e-08
if v14_s3 > 0.9
let nerr = nerr + 1
end
meas tran v14_s4 FIND v(s4) AT=2.99e-08
if v14_s4 > 0.9
let nerr = nerr + 1
end
meas tran v14_s5 FIND v(s5) AT=2.99e-08
if v14_s5 < 0.9
let nerr = nerr + 1
end
meas tran v14_s6 FIND v(s6) AT=2.99e-08
if v14_s6 > 0.9
let nerr = nerr + 1
end
meas tran v14_s7 FIND v(s7) AT=2.99e-08
if v14_s7 > 0.9
let nerr = nerr + 1
end
meas tran v14_cout FIND v(cout) AT=2.99e-08
if v14_cout > 0.9
let nerr = nerr + 1
end
meas tran w14_s0 FIND v(s0_b) AT=2.99e-08
if w14_s0 < 0.9
let nerr = nerr + 1
end
meas tran w14_s1 FIND v(s1_b) AT=2.99e-08
if w14_s1 < 0.9
let nerr = nerr + 1
end
meas tran w14_s2 FIND v(s2_b) AT=2.99e-08
if w14_s2 < 0.9
let nerr = nerr + 1
end
meas tran w14_s3 FIND v(s3_b) AT=2.99e-08
if w14_s3 > 0.9
let nerr = nerr + 1
end
meas tran w14_s4 FIND v(s4_b) AT=2.99e-08
if w14_s4 > 0.9
let nerr = nerr + 1
end
meas tran w14_s5 FIND v(s5_b) AT=2.99e-08
if w14_s5 < 0.9
let nerr = nerr + 1
end
meas tran w14_s6 FIND v(s6_b) AT=2.99e-08
if w14_s6 > 0.9
let nerr = nerr + 1
end
meas tran w14_s7 FIND v(s7_b) AT=2.99e-08
if w14_s7 > 0.9
let nerr = nerr + 1
end
meas tran w14_cout FIND v(cout_b) AT=2.99e-08
if w14_cout > 0.9
let nerr = nerr + 1
end
meas tran v15_s0 FIND v(s0) AT=3.19e-08
if v15_s0 > 0.9
let nerr = nerr + 1
end
meas tran v15_s1 FIND v(s1) AT=3.19e-08
if v15_s1 > 0.9
let nerr = nerr + 1
end
meas tran v15_s2 FIND v(s2) AT=3.19e-08
if v15_s2 < 0.9
let nerr = nerr + 1
end
meas tran v15_s3 FIND v(s3) AT=3.19e-08
if v15_s3 < 0.9
let nerr = nerr + 1
end
meas tran v15_s4 FIND v(s4) AT=3.19e-08
if v15_s4 < 0.9
let nerr = nerr + 1
end
meas tran v15_s5 FIND v(s5) AT=3.19e-08
if v15_s5 > 0.9
let nerr = nerr + 1
end
meas tran v15_s6 FIND v(s6) AT=3.19e-08
if v15_s6 < 0.9
let nerr = nerr + 1
end
meas tran v15_s7 FIND v(s7) AT=3.19e-08
if v15_s7 < 0.9
let nerr = nerr + 1
end
meas tran v15_cout FIND v(cout) AT=3.19e-08
if v15_cout > 0.9
let nerr = nerr + 1
end
meas tran v16_s0 FIND v(s0) AT=3.39e-08
if v16_s0 > 0.9
let nerr = nerr + 1
end
meas tran v16_s1 FIND v(s1) AT=3.39e-08
if v16_s1 > 0.9
let nerr = nerr + 1
end
meas tran v16_s2 FIND v(s2) AT=3.39e-08
if v16_s2 > 0.9
let nerr = nerr + 1
end
meas tran v16_s3 FIND v(s3) AT=3.39e-08
if v16_s3 < 0.9
let nerr = nerr + 1
end
meas tran v16_s4 FIND v(s4) AT=3.39e-08
if v16_s4 > 0.9
let nerr = nerr + 1
end
meas tran v16_s5 FIND v(s5) AT=3.39e-08
if v16_s5 > 0.9
let nerr = nerr + 1
end
meas tran v16_s6 FIND v(s6) AT=3.39e-08
if v16_s6 > 0.9
let nerr = nerr + 1
end
meas tran v16_s7 FIND v(s7) AT=3.39e-08
if v16_s7 < 0.9
let nerr = nerr + 1
end
meas tran v16_cout FIND v(cout) AT=3.39e-08
if v16_cout < 0.9
let nerr = nerr + 1
end
meas tran w16_s0 FIND v(s0_b) AT=3.39e-08
if w16_s0 > 0.9
let nerr = nerr + 1
end
meas tran w16_s1 FIND v(s1_b) AT=3.39e-08
if w16_s1 > 0.9
let nerr = nerr + 1
end
meas tran w16_s2 FIND v(s2_b) AT=3.39e-08
if w16_s2 > 0.9
let nerr = nerr + 1
end
meas tran w16_s3 FIND v(s3_b) AT=3.39e-08
if w16_s3 < 0.9
let nerr = nerr + 1
end
meas tran w16_s4 FIND v(s4_b) AT=3.39e-08
if w16_s4 > 0.9
let nerr = nerr + 1
end
meas tran w16_s5 FIND v(s5_b) AT=3.39e-08
if w16_s5 > 0.9
let nerr = nerr + 1
end
meas tran w16_s6 FIND v(s6_b) AT=3.39e-08
if w16_s6 > 0.9
let nerr = nerr + 1
end
meas tran w16_s7 FIND v(s7_b) AT=3.39e-08
if w16_s7 < 0.9
let nerr = nerr + 1
end
meas tran w16_cout FIND v(cout_b) AT=3.39e-08
if w16_cout < 0.9
let nerr = nerr + 1
end
meas tran v17_s0 FIND v(s0) AT=3.59e-08
if v17_s0 < 0.9
let nerr = nerr + 1
end
meas tran v17_s1 FIND v(s1) AT=3.59e-08
if v17_s1 > 0.9
let nerr = nerr + 1
end
meas tran v17_s2 FIND v(s2) AT=3.59e-08
if v17_s2 < 0.9
let nerr = nerr + 1
end
meas tran v17_s3 FIND v(s3) AT=3.59e-08
if v17_s3 > 0.9
let nerr = nerr + 1
end
meas tran v17_s4 FIND v(s4) AT=3.59e-08
if v17_s4 < 0.9
let nerr = nerr + 1
end
meas tran v17_s5 FIND v(s5) AT=3.59e-08
if v17_s5 > 0.9
let nerr = nerr + 1
end
meas tran v17_s6 FIND v(s6) AT=3.59e-08
if v17_s6 > 0.9
let nerr = nerr + 1
end
meas tran v17_s7 FIND v(s7) AT=3.59e-08
if v17_s7 < 0.9
let nerr = nerr + 1
end
meas tran v17_cout FIND v(cout) AT=3.59e-08
if v17_cout < 0.9
let nerr = nerr + 1
end
meas tran w17_s0 FIND v(s0_b) AT=3.59e-08
if w17_s0 < 0.9
let nerr = nerr + 1
end
meas tran w17_s1 FIND v(s1_b) AT=3.59e-08
if w17_s1 > 0.9
let nerr = nerr + 1
end
meas tran w17_s2 FIND v(s2_b) AT=3.59e-08
if w17_s2 < 0.9
let nerr = nerr + 1
end
meas tran w17_s3 FIND v(s3_b) AT=3.59e-08
if w17_s3 > 0.9
let nerr = nerr + 1
end
meas tran w17_s4 FIND v(s4_b) AT=3.59e-08
if w17_s4 < 0.9
let nerr = nerr + 1
end
meas tran w17_s5 FIND v(s5_b) AT=3.59e-08
if w17_s5 > 0.9
let nerr = nerr + 1
end
meas tran w17_s6 FIND v(s6_b) AT=3.59e-08
if w17_s6 > 0.9
let nerr = nerr + 1
end
meas tran w17_s7 FIND v(s7_b) AT=3.59e-08
if w17_s7 < 0.9
let nerr = nerr + 1
end
meas tran w17_cout FIND v(cout_b) AT=3.59e-08
if w17_cout < 0.9
let nerr = nerr + 1
end
meas tran v18_s0 FIND v(s0) AT=3.79e-08
if v18_s0 < 0.9
let nerr = nerr + 1
end
meas tran v18_s1 FIND v(s1) AT=3.79e-08
if v18_s1 > 0.9
let nerr = nerr + 1
end
meas tran v18_s2 FIND v(s2) AT=3.79e-08
if v18_s2 > 0.9
let nerr = nerr + 1
end
meas tran v18_s3 FIND v(s3) AT=3.79e-08
if v18_s3 < 0.9
let nerr = nerr + 1
end
meas tran v18_s4 FIND v(s4) AT=3.79e-08
if v18_s4 < 0.9
let nerr = nerr + 1
end
meas tran v18_s5 FIND v(s5) AT=3.79e-08
if v18_s5 < 0.9
let nerr = nerr + 1
end
meas tran v18_s6 FIND v(s6) AT=3.79e-08
if v18_s6 < 0.9
let nerr = nerr + 1
end
meas tran v18_s7 FIND v(s7) AT=3.79e-08
if v18_s7 > 0.9
let nerr = nerr + 1
end
meas tran v18_cout FIND v(cout) AT=3.79e-08
if v18_cout < 0.9
let nerr = nerr + 1
end
meas tran w18_s0 FIND v(s0_b) AT=3.79e-08
if w18_s0 < 0.9
let nerr = nerr + 1
end
meas tran w18_s1 FIND v(s1_b) AT=3.79e-08
if w18_s1 > 0.9
let nerr = nerr + 1
end
meas tran w18_s2 FIND v(s2_b) AT=3.79e-08
if w18_s2 > 0.9
let nerr = nerr + 1
end
meas tran w18_s3 FIND v(s3_b) AT=3.79e-08
if w18_s3 < 0.9
let nerr = nerr + 1
end
meas tran w18_s4 FIND v(s4_b) AT=3.79e-08
if w18_s4 < 0.9
let nerr = nerr + 1
end
meas tran w18_s5 FIND v(s5_b) AT=3.79e-08
if w18_s5 < 0.9
let nerr = nerr + 1
end
meas tran w18_s6 FIND v(s6_b) AT=3.79e-08
if w18_s6 < 0.9
let nerr = nerr + 1
end
meas tran w18_s7 FIND v(s7_b) AT=3.79e-08
if w18_s7 > 0.9
let nerr = nerr + 1
end
meas tran w18_cout FIND v(cout_b) AT=3.79e-08
if w18_cout < 0.9
let nerr = nerr + 1
end
meas tran v19_s0 FIND v(s0) AT=3.99e-08
if v19_s0 < 0.9
let nerr = nerr + 1
end
meas tran v19_s1 FIND v(s1) AT=3.99e-08
if v19_s1 < 0.9
let nerr = nerr + 1
end
meas tran v19_s2 FIND v(s2) AT=3.99e-08
if v19_s2 > 0.9
let nerr = nerr + 1
end
meas tran v19_s3 FIND v(s3) AT=3.99e-08
if v19_s3 > 0.9
let nerr = nerr + 1
end
meas tran v19_s4 FIND v(s4) AT=3.99e-08
if v19_s4 > 0.9
let nerr = nerr + 1
end
meas tran v19_s5 FIND v(s5) AT=3.99e-08
if v19_s5 < 0.9
let nerr = nerr + 1
end
meas tran v19_s6 FIND v(s6) AT=3.99e-08
if v19_s6 > 0.9
let nerr = nerr + 1
end
meas tran v19_s7 FIND v(s7) AT=3.99e-08
if v19_s7 > 0.9
let nerr = nerr + 1
end
meas tran v19_cout FIND v(cout) AT=3.99e-08
if v19_cout < 0.9
let nerr = nerr + 1
end
echo "20 vectors (SIMD adder: both modes; baseline: mode-0 vectors), wrong output bits:"
print nerr
set curplottitle = 'Supratheek-2025102064-P2-functional-post'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/SIMD_Adder/svg/P2-functional-post.svg v(mode)+20 v(cin)+18 v(cout)+16 v(s7)+14 v(s6)+12 v(s5)+10 v(s4)+8 v(s3)+6 v(s2)+4 v(s1)+2 v(s0)+0
plot v(mode)+20 v(cin)+18 v(cout)+16 v(s7)+14 v(s6)+12 v(s5)+10 v(s4)+8 v(s3)+6 v(s2)+4 v(s1)+2 v(s0)+0
.endc
.end
