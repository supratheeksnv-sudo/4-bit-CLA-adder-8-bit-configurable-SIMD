* Supratheek-2025102064 gate majority_mirror: pre-layout vs post-layout
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.include "../../Netlists/Extracted/majority_mirror_extracted.spice"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Va a_s 0 PWL(0.00000e+00 0 7.00000e-09 0 7.02000e-09 1.8 1.40000e-08 1.8 1.40200e-08 0 1.60000e-08 0 1.60200e-08 1.8 1.70000e-08 1.8 1.70200e-08 0 1.90000e-08 0 1.90200e-08 1.8 2.10000e-08 1.8 2.10200e-08 0 2.20000e-08 0 2.20200e-08 1.8 2.40000e-08 1.8 2.40200e-08 0)
Xa_d1 a_s a_m vdd gnd inv wn=10 wp=20
Xa_d2 a_m a vdd gnd inv wn=20 wp=40
Vb b_s 0 PWL(0.00000e+00 0 3.00000e-09 0 3.02000e-09 1.8 6.00000e-09 1.8 6.02000e-09 0 1.00000e-08 0 1.00200e-08 1.8 1.20000e-08 1.8 1.20200e-08 0 1.30000e-08 0 1.30200e-08 1.8 1.50000e-08 1.8 1.50200e-08 0 1.80000e-08 0 1.80200e-08 1.8 2.30000e-08 1.8 2.30200e-08 0)
Xb_d1 b_s b_m vdd gnd inv wn=10 wp=20
Xb_d2 b_m b vdd gnd inv wn=20 wp=40
Vc c_s 0 PWL(0.00000e+00 0 1.00000e-09 0 1.02000e-09 1.8 2.00000e-09 1.8 2.02000e-09 0 4.00000e-09 0 4.02000e-09 1.8 5.00000e-09 1.8 5.02000e-09 0 8.00000e-09 0 8.02000e-09 1.8 9.00000e-09 1.8 9.02000e-09 0 1.10000e-08 0 1.10200e-08 1.8 2.00000e-08 1.8 2.00200e-08 0)
Xc_d1 c_s c_m vdd gnd inv wn=10 wp=20
Xc_d2 c_m c vdd gnd inv wn=20 wp=40
Xpre a b c ypre vdd gnd cmajb wn=20 wp=32
Xpost a b c ypost vdd gnd majority_mirror_extracted
XLpre ypre lpre vdd gnd loadinv
XLpost ypost lpost vdd gnd loadinv
.control
tran 1p 2.5200e-08 0 2p
wrdata ../../Plots/Gates/data/majority_mirror.dat v(a) v(b) v(c) v(ypre) v(ypost)
.endc
.end
