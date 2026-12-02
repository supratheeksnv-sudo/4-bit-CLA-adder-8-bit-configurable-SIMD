* Supratheek-2025102064 gate inv: pre-layout vs post-layout
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.include "../../Netlists/Extracted/inv_extracted.spice"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Va a_s 0 PWL(0.00000e+00 0 1.00000e-09 0 1.02000e-09 1.8 2.00000e-09 1.8 2.02000e-09 0)
Xa_d1 a_s a_m vdd gnd inv wn=10 wp=20
Xa_d2 a_m a vdd gnd inv wn=20 wp=40
Xpre a ypre vdd gnd inv wn=10 wp=20
Xpost a ypost vdd gnd inv_extracted
XLpre ypre lpre vdd gnd loadinv
XLpost ypost lpost vdd gnd loadinv
.control
tran 1p 3.2000e-09 0 2p
wrdata ../../Plots/Gates/data/inv.dat v(a) v(ypre) v(ypost)
.endc
.end
