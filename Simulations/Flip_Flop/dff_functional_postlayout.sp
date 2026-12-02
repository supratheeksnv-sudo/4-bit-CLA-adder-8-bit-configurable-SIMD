* Supratheek-2025102064 : TSPC D flip-flop functional test (POST-LAYOUT)
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.include "../../Netlists/Extracted/dff_tspc_extracted.spice"
Vck ck_s 0 PULSE(0 1.8 0.5n 20p 20p 480p 1n)
Xck1 ck_s ck_m vdd gnd inv wn=10 wp=20
Xck2 ck_m clk vdd gnd inv wn=60 wp=120
VD D_s 0 PWL(0.0000e+00 0 1.2000e-09 0 1.2200e-09 1.8 3.2000e-09 1.8 3.2200e-09 0 4.2000e-09 0 4.2200e-09 1.8 5.2000e-09 1.8 5.2200e-09 0 7.2000e-09 0 7.2200e-09 1.8 9.2000e-09 1.8 9.2200e-09 0)
XD_d1 D_s D_m vdd gnd inv wn=10 wp=20
XD_d2 D_m d vdd gnd inv wn=20 wp=40
Xdut d clk q vdd gnd dff_tspc_extracted
XL q ql vdd gnd loadinv
XL2 q ql2 vdd gnd loadinv
XL3 q ql3 vdd gnd loadinv
XL4 q ql4 vdd gnd loadinv
.control
tran 1p 10.5n
meas tran tcq_lh TRIG v(clk) VAL=0.9 RISE=2 TARG v(q) VAL=0.9 RISE=1
meas tran tcq_hl TRIG v(clk) VAL=0.9 RISE=4 TARG v(q) VAL=0.9 FALL=2
set curplottitle = 'Supratheek-2025102064-Q5-dff-post'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/Flip_Flop/svg/Q5-dff-post.svg v(clk)+4 v(d)+2 v(q)
wrdata ../../Plots/Flip_Flop/data/Q5-dff-post.dat v(clk) v(d) v(q)
plot v(clk)+4 v(d)+2 v(q)
.endc
.end
