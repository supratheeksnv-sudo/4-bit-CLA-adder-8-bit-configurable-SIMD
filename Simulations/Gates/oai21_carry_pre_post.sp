* Supratheek-2025102064 gate oai21_carry: pre-layout vs post-layout
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.include "../../Netlists/Extracted/oai21_carry_extracted.spice"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Va1 a1_s 0 PWL(0.00000e+00 0 7.00000e-09 0 7.02000e-09 1.8 1.40000e-08 1.8 1.40200e-08 0 1.60000e-08 0 1.60200e-08 1.8 1.70000e-08 1.8 1.70200e-08 0 1.90000e-08 0 1.90200e-08 1.8 2.10000e-08 1.8 2.10200e-08 0 2.20000e-08 0 2.20200e-08 1.8 2.40000e-08 1.8 2.40200e-08 0)
Xa1_d1 a1_s a1_m vdd gnd inv wn=10 wp=20
Xa1_d2 a1_m a1 vdd gnd inv wn=20 wp=40
Va2 a2_s 0 PWL(0.00000e+00 0 3.00000e-09 0 3.02000e-09 1.8 6.00000e-09 1.8 6.02000e-09 0 1.00000e-08 0 1.00200e-08 1.8 1.20000e-08 1.8 1.20200e-08 0 1.30000e-08 0 1.30200e-08 1.8 1.50000e-08 1.8 1.50200e-08 0 1.80000e-08 0 1.80200e-08 1.8 2.30000e-08 1.8 2.30200e-08 0)
Xa2_d1 a2_s a2_m vdd gnd inv wn=10 wp=20
Xa2_d2 a2_m a2 vdd gnd inv wn=20 wp=40
Vb b_s 0 PWL(0.00000e+00 0 1.00000e-09 0 1.02000e-09 1.8 2.00000e-09 1.8 2.02000e-09 0 4.00000e-09 0 4.02000e-09 1.8 5.00000e-09 1.8 5.02000e-09 0 8.00000e-09 0 8.02000e-09 1.8 9.00000e-09 1.8 9.02000e-09 0 1.10000e-08 0 1.10200e-08 1.8 2.00000e-08 1.8 2.00200e-08 0)
Xb_d1 b_s b_m vdd gnd inv wn=10 wp=20
Xb_d2 b_m b vdd gnd inv wn=20 wp=40
Xpre a1 a2 b ypre vdd gnd oai21 wn=11 wp=18
Xpost a1 a2 b ypost vdd gnd oai21_carry_extracted
XLpre ypre lpre vdd gnd loadinv
XLpost ypost lpost vdd gnd loadinv
.control
tran 1p 2.5200e-08 0 2p
wrdata ../../Plots/Gates/data/oai21_carry.dat v(a1) v(a2) v(b) v(ypre) v(ypost)
.endc
.end
