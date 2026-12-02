* Supratheek-2025102064 gate sum_cell: pre-layout vs post-layout
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.include "../../Netlists/Extracted/sum_cell_extracted.spice"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Vu u_s 0 PWL(0.00000e+00 0 3.00000e-09 0 3.02000e-09 1.8 5.00000e-09 1.8 5.02000e-09 0 6.00000e-09 0 6.02000e-09 1.8 8.00000e-09 1.8 8.02000e-09 0)
Xu_d1 u_s u_m vdd gnd inv wn=10 wp=20
Xu_d2 u_m u vdd gnd inv wn=20 wp=40
Vp p_s 0 PWL(0.00000e+00 0 1.00000e-09 0 1.02000e-09 1.8 2.00000e-09 1.8 2.02000e-09 0 4.00000e-09 0 4.02000e-09 1.8 7.00000e-09 1.8 7.02000e-09 0)
Xp_d1 p_s p_m vdd gnd inv wn=10 wp=20
Xp_d2 p_m p vdd gnd inv wn=20 wp=40
Xpb p pb vdd gnd inv wn=10 wp=20
Xpre u p pb ypre vdd gnd summux wn=8 wp=19 wtn=6 wtp=6
Xpost u p pb ypost vdd gnd sum_cell_extracted
XLpre ypre lpre vdd gnd loadinv
XLpost ypost lpost vdd gnd loadinv
.control
tran 1p 9.2000e-09 0 2p
wrdata ../../Plots/Gates/data/sum_cell.dat v(u) v(p) v(ypre) v(ypost)
.endc
.end
