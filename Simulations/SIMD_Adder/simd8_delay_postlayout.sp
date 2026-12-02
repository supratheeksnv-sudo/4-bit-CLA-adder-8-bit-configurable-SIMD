* Supratheek-2025102064 : Part II delay: SIMD adder (mode 0 and mode 1) vs baseline 8-bit CLA, POST-LAYOUT
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.include "../../Netlists/Extracted/simd8_extracted.spice"
.include "../../Netlists/Extracted/base8_extracted.spice"
Va0 a0_s 0 1.8
Xa0_d1 a0_s a0_m vdd gnd inv wn=10 wp=20
Xa0_d2 a0_m a0 vdd gnd inv wn=20 wp=40
Va1 a1_s 0 1.8
Xa1_d1 a1_s a1_m vdd gnd inv wn=10 wp=20
Xa1_d2 a1_m a1 vdd gnd inv wn=20 wp=40
Va2 a2_s 0 1.8
Xa2_d1 a2_s a2_m vdd gnd inv wn=10 wp=20
Xa2_d2 a2_m a2 vdd gnd inv wn=20 wp=40
Va3 a3_s 0 1.8
Xa3_d1 a3_s a3_m vdd gnd inv wn=10 wp=20
Xa3_d2 a3_m a3 vdd gnd inv wn=20 wp=40
Va4 a4_s 0 1.8
Xa4_d1 a4_s a4_m vdd gnd inv wn=10 wp=20
Xa4_d2 a4_m a4 vdd gnd inv wn=20 wp=40
Va5 a5_s 0 1.8
Xa5_d1 a5_s a5_m vdd gnd inv wn=10 wp=20
Xa5_d2 a5_m a5 vdd gnd inv wn=20 wp=40
Va6 a6_s 0 1.8
Xa6_d1 a6_s a6_m vdd gnd inv wn=10 wp=20
Xa6_d2 a6_m a6 vdd gnd inv wn=20 wp=40
Va7 a7_s 0 1.8
Xa7_d1 a7_s a7_m vdd gnd inv wn=10 wp=20
Xa7_d2 a7_m a7 vdd gnd inv wn=20 wp=40
Vb0 b0_s 0 0
Xb0_d1 b0_s b0_m vdd gnd inv wn=10 wp=20
Xb0_d2 b0_m b0 vdd gnd inv wn=20 wp=40
Vb1 b1_s 0 0
Xb1_d1 b1_s b1_m vdd gnd inv wn=10 wp=20
Xb1_d2 b1_m b1 vdd gnd inv wn=20 wp=40
Vb2 b2_s 0 0
Xb2_d1 b2_s b2_m vdd gnd inv wn=10 wp=20
Xb2_d2 b2_m b2 vdd gnd inv wn=20 wp=40
Vb3 b3_s 0 0
Xb3_d1 b3_s b3_m vdd gnd inv wn=10 wp=20
Xb3_d2 b3_m b3 vdd gnd inv wn=20 wp=40
Vb4 b4_s 0 0
Xb4_d1 b4_s b4_m vdd gnd inv wn=10 wp=20
Xb4_d2 b4_m b4 vdd gnd inv wn=20 wp=40
Vb5 b5_s 0 0
Xb5_d1 b5_s b5_m vdd gnd inv wn=10 wp=20
Xb5_d2 b5_m b5 vdd gnd inv wn=20 wp=40
Vb6 b6_s 0 0
Xb6_d1 b6_s b6_m vdd gnd inv wn=10 wp=20
Xb6_d2 b6_m b6 vdd gnd inv wn=20 wp=40
Vb7 b7_s 0 0
Xb7_d1 b7_s b7_m vdd gnd inv wn=10 wp=20
Xb7_d2 b7_m b7 vdd gnd inv wn=20 wp=40
Vcin cin_s 0 PWL(0 0 1n 0 1.02n 1.8 4n 1.8 4.02n 0)
Xcin_d1 cin_s cin_m vdd gnd inv wn=10 wp=20
Xcin_d2 cin_m cin vdd gnd inv wn=20 wp=40
Vmode0 m0 0 0
Vmode1 m1 0 1.8
Xsimd_m0 a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0_m0 s1_m0 s2_m0 s3_m0 s4_m0 s5_m0 s6_m0 s7_m0 cout_m0 m0 vdd gnd simd8_extracted
Xbase_bl a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0_bl s1_bl s2_bl s3_bl s4_bl s5_bl s6_bl s7_bl cout_bl vdd gnd base8_extracted
Va0x a0x_s 0 1.8
Xa0x_d1 a0x_s a0x_m vdd gnd inv wn=10 wp=20
Xa0x_d2 a0x_m a0x vdd gnd inv wn=20 wp=40
Va1x a1x_s 0 1.8
Xa1x_d1 a1x_s a1x_m vdd gnd inv wn=10 wp=20
Xa1x_d2 a1x_m a1x vdd gnd inv wn=20 wp=40
Va2x a2x_s 0 1.8
Xa2x_d1 a2x_s a2x_m vdd gnd inv wn=10 wp=20
Xa2x_d2 a2x_m a2x vdd gnd inv wn=20 wp=40
Va3x a3x_s 0 1.8
Xa3x_d1 a3x_s a3x_m vdd gnd inv wn=10 wp=20
Xa3x_d2 a3x_m a3x vdd gnd inv wn=20 wp=40
Va4x a4x_s 0 1.8
Xa4x_d1 a4x_s a4x_m vdd gnd inv wn=10 wp=20
Xa4x_d2 a4x_m a4x vdd gnd inv wn=20 wp=40
Va5x a5x_s 0 1.8
Xa5x_d1 a5x_s a5x_m vdd gnd inv wn=10 wp=20
Xa5x_d2 a5x_m a5x vdd gnd inv wn=20 wp=40
Va6x a6x_s 0 1.8
Xa6x_d1 a6x_s a6x_m vdd gnd inv wn=10 wp=20
Xa6x_d2 a6x_m a6x vdd gnd inv wn=20 wp=40
Va7x a7x_s 0 1.8
Xa7x_d1 a7x_s a7x_m vdd gnd inv wn=10 wp=20
Xa7x_d2 a7x_m a7x vdd gnd inv wn=20 wp=40
Vb0x b0x_s 0 0
Xb0x_d1 b0x_s b0x_m vdd gnd inv wn=10 wp=20
Xb0x_d2 b0x_m b0x vdd gnd inv wn=20 wp=40
Vb1x b1x_s 0 0
Xb1x_d1 b1x_s b1x_m vdd gnd inv wn=10 wp=20
Xb1x_d2 b1x_m b1x vdd gnd inv wn=20 wp=40
Vb2x b2x_s 0 0
Xb2x_d1 b2x_s b2x_m vdd gnd inv wn=10 wp=20
Xb2x_d2 b2x_m b2x vdd gnd inv wn=20 wp=40
Vb3x b3x_s 0 0
Xb3x_d1 b3x_s b3x_m vdd gnd inv wn=10 wp=20
Xb3x_d2 b3x_m b3x vdd gnd inv wn=20 wp=40
Vb4x b4x_s 0 0
Xb4x_d1 b4x_s b4x_m vdd gnd inv wn=10 wp=20
Xb4x_d2 b4x_m b4x vdd gnd inv wn=20 wp=40
Vb5x b5x_s 0 PWL(0 0 1n 0 1.02n 1.8 4n 1.8 4.02n 0)
Xb5x_d1 b5x_s b5x_m vdd gnd inv wn=10 wp=20
Xb5x_d2 b5x_m b5x vdd gnd inv wn=20 wp=40
Vb6x b6x_s 0 0
Xb6x_d1 b6x_s b6x_m vdd gnd inv wn=10 wp=20
Xb6x_d2 b6x_m b6x vdd gnd inv wn=20 wp=40
Vb7x b7x_s 0 0
Xb7x_d1 b7x_s b7x_m vdd gnd inv wn=10 wp=20
Xb7x_d2 b7x_m b7x vdd gnd inv wn=20 wp=40
Vcinx cinx_s 0 PWL(0 0 1n 0 1.02n 1.8 4n 1.8 4.02n 0)
Xcinx_d1 cinx_s cinx_m vdd gnd inv wn=10 wp=20
Xcinx_d2 cinx_m cinx vdd gnd inv wn=20 wp=40
Xsimd_m1 a0x a1x a2x a3x a4x a5x a6x a7x b0x b1x b2x b3x b4x b5x b6x b7x cinx s0_m1 s1_m1 s2_m1 s3_m1 s4_m1 s5_m1 s6_m1 s7_m1 cout_m1 m1 vdd gnd simd8_extracted
.control
tran 1p 7n
meas tran simd_r_s0 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s0_m0) VAL=0.9 CROSS=1
meas tran simd_f_s0 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s0_m0) VAL=0.9 CROSS=2
meas tran simd_r_s1 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s1_m0) VAL=0.9 CROSS=1
meas tran simd_f_s1 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s1_m0) VAL=0.9 CROSS=2
meas tran simd_r_s2 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s2_m0) VAL=0.9 CROSS=1
meas tran simd_f_s2 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s2_m0) VAL=0.9 CROSS=2
meas tran simd_r_s3 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s3_m0) VAL=0.9 CROSS=1
meas tran simd_f_s3 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s3_m0) VAL=0.9 CROSS=2
meas tran simd_r_s4 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s4_m0) VAL=0.9 CROSS=1
meas tran simd_f_s4 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s4_m0) VAL=0.9 CROSS=2
meas tran simd_r_s5 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s5_m0) VAL=0.9 CROSS=1
meas tran simd_f_s5 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s5_m0) VAL=0.9 CROSS=2
meas tran simd_r_s6 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s6_m0) VAL=0.9 CROSS=1
meas tran simd_f_s6 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s6_m0) VAL=0.9 CROSS=2
meas tran simd_r_s7 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s7_m0) VAL=0.9 CROSS=1
meas tran simd_f_s7 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s7_m0) VAL=0.9 CROSS=2
meas tran simd_r_cout TRIG v(cin) VAL=0.9 RISE=1 TARG v(cout_m0) VAL=0.9 CROSS=1
meas tran simd_f_cout TRIG v(cin) VAL=0.9 FALL=1 TARG v(cout_m0) VAL=0.9 CROSS=2
compose simd_s7 values simd_r_s7 simd_f_s7
let simd_tpd_s7 = vecmax(simd_s7)
compose simd_all values simd_r_s0 simd_r_s1 simd_r_s2 simd_r_s3 simd_r_s4 simd_r_s5 simd_r_s6 simd_r_s7 simd_r_cout simd_f_s0 simd_f_s1 simd_f_s2 simd_f_s3 simd_f_s4 simd_f_s5 simd_f_s6 simd_f_s7 simd_f_cout
let simd_tpd_all = vecmax(simd_all)
meas tran base_r_s0 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s0_bl) VAL=0.9 CROSS=1
meas tran base_f_s0 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s0_bl) VAL=0.9 CROSS=2
meas tran base_r_s1 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s1_bl) VAL=0.9 CROSS=1
meas tran base_f_s1 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s1_bl) VAL=0.9 CROSS=2
meas tran base_r_s2 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s2_bl) VAL=0.9 CROSS=1
meas tran base_f_s2 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s2_bl) VAL=0.9 CROSS=2
meas tran base_r_s3 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s3_bl) VAL=0.9 CROSS=1
meas tran base_f_s3 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s3_bl) VAL=0.9 CROSS=2
meas tran base_r_s4 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s4_bl) VAL=0.9 CROSS=1
meas tran base_f_s4 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s4_bl) VAL=0.9 CROSS=2
meas tran base_r_s5 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s5_bl) VAL=0.9 CROSS=1
meas tran base_f_s5 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s5_bl) VAL=0.9 CROSS=2
meas tran base_r_s6 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s6_bl) VAL=0.9 CROSS=1
meas tran base_f_s6 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s6_bl) VAL=0.9 CROSS=2
meas tran base_r_s7 TRIG v(cin) VAL=0.9 RISE=1 TARG v(s7_bl) VAL=0.9 CROSS=1
meas tran base_f_s7 TRIG v(cin) VAL=0.9 FALL=1 TARG v(s7_bl) VAL=0.9 CROSS=2
meas tran base_r_cout TRIG v(cin) VAL=0.9 RISE=1 TARG v(cout_bl) VAL=0.9 CROSS=1
meas tran base_f_cout TRIG v(cin) VAL=0.9 FALL=1 TARG v(cout_bl) VAL=0.9 CROSS=2
compose base_s7 values base_r_s7 base_f_s7
let base_tpd_s7 = vecmax(base_s7)
compose base_all values base_r_s0 base_r_s1 base_r_s2 base_r_s3 base_r_s4 base_r_s5 base_r_s6 base_r_s7 base_r_cout base_f_s0 base_f_s1 base_f_s2 base_f_s3 base_f_s4 base_f_s5 base_f_s6 base_f_s7 base_f_cout
let base_tpd_all = vecmax(base_all)
meas tran m1lo_r_s0 TRIG v(cinx) VAL=0.9 RISE=1 TARG v(s0_m1) VAL=0.9 CROSS=1
meas tran m1lo_f_s0 TRIG v(cinx) VAL=0.9 FALL=1 TARG v(s0_m1) VAL=0.9 CROSS=2
meas tran m1lo_r_s1 TRIG v(cinx) VAL=0.9 RISE=1 TARG v(s1_m1) VAL=0.9 CROSS=1
meas tran m1lo_f_s1 TRIG v(cinx) VAL=0.9 FALL=1 TARG v(s1_m1) VAL=0.9 CROSS=2
meas tran m1lo_r_s2 TRIG v(cinx) VAL=0.9 RISE=1 TARG v(s2_m1) VAL=0.9 CROSS=1
meas tran m1lo_f_s2 TRIG v(cinx) VAL=0.9 FALL=1 TARG v(s2_m1) VAL=0.9 CROSS=2
meas tran m1lo_r_s3 TRIG v(cinx) VAL=0.9 RISE=1 TARG v(s3_m1) VAL=0.9 CROSS=1
meas tran m1lo_f_s3 TRIG v(cinx) VAL=0.9 FALL=1 TARG v(s3_m1) VAL=0.9 CROSS=2
meas tran m1hi_r_s5 TRIG v(b5x) VAL=0.9 RISE=1 TARG v(s5_m1) VAL=0.9 CROSS=1
meas tran m1hi_f_s5 TRIG v(b5x) VAL=0.9 FALL=1 TARG v(s5_m1) VAL=0.9 CROSS=2
meas tran m1hi_r_s6 TRIG v(b5x) VAL=0.9 RISE=1 TARG v(s6_m1) VAL=0.9 CROSS=1
meas tran m1hi_f_s6 TRIG v(b5x) VAL=0.9 FALL=1 TARG v(s6_m1) VAL=0.9 CROSS=2
meas tran m1hi_r_s7 TRIG v(b5x) VAL=0.9 RISE=1 TARG v(s7_m1) VAL=0.9 CROSS=1
meas tran m1hi_f_s7 TRIG v(b5x) VAL=0.9 FALL=1 TARG v(s7_m1) VAL=0.9 CROSS=2
meas tran m1hi_r_cout TRIG v(b5x) VAL=0.9 RISE=1 TARG v(cout_m1) VAL=0.9 CROSS=1
meas tran m1hi_f_cout TRIG v(b5x) VAL=0.9 FALL=1 TARG v(cout_m1) VAL=0.9 CROSS=2
compose m1lo values m1lo_r_s0 m1lo_r_s1 m1lo_r_s2 m1lo_r_s3 m1lo_f_s0 m1lo_f_s1 m1lo_f_s2 m1lo_f_s3
compose m1hi values m1hi_r_s5 m1hi_r_s6 m1hi_r_s7 m1hi_r_cout m1hi_f_s5 m1hi_f_s6 m1hi_f_s7 m1hi_f_cout
let m1_tpd_lo = vecmax(m1lo)
let m1_tpd_hi = vecmax(m1hi)
print simd_tpd_s7 base_tpd_s7 simd_tpd_all base_tpd_all m1_tpd_lo m1_tpd_hi
let dtpd = simd_tpd_s7 - base_tpd_s7
let dtpd_pct = 100*dtpd/base_tpd_s7
print dtpd dtpd_pct
set curplottitle = 'Supratheek-2025102064-P2-delay-post'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/SIMD_Adder/svg/P2-delay-post.svg v(cin)+8 v(cout_m0)+6 v(s7_m0)+4 v(s7_bl)+2 v(s7_m1)
plot v(cin)+8 v(cout_m0)+6 v(s7_m0)+4 v(s7_bl)+2 v(s7_m1)
.endc
.end
