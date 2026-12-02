* Supratheek-2025102064 gate nand2: pre-layout vs post-layout
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.include "../../Netlists/Extracted/nand2_extracted.spice"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Va a_s 0 PWL(0.00000e+00 0 3.00000e-09 0 3.02000e-09 1.8 5.00000e-09 1.8 5.02000e-09 0 6.00000e-09 0 6.02000e-09 1.8 8.00000e-09 1.8 8.02000e-09 0)
Xa_d1 a_s a_m vdd gnd inv wn=10 wp=20
Xa_d2 a_m a vdd gnd inv wn=20 wp=40
Vb b_s 0 PWL(0.00000e+00 0 1.00000e-09 0 1.02000e-09 1.8 2.00000e-09 1.8 2.02000e-09 0 4.00000e-09 0 4.02000e-09 1.8 7.00000e-09 1.8 7.02000e-09 0)
Xb_d1 b_s b_m vdd gnd inv wn=10 wp=20
Xb_d2 b_m b vdd gnd inv wn=20 wp=40
Xpre a b ypre vdd gnd nand2 wn=10 wp=11
Xpost a b ypost vdd gnd nand2_extracted
XLpre ypre lpre vdd gnd loadinv
XLpost ypost lpost vdd gnd loadinv
.control
tran 1p 9.2000e-09 0 2p
wrdata ../../Plots/Gates/data/nand2.dat v(a) v(b) v(ypre) v(ypost)
.endc
.end
