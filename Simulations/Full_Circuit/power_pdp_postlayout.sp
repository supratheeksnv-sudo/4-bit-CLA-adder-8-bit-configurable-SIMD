* Supratheek-2025102064 : Q11 average power over 10 cycles of random inputs at the handout f_max = 1/(tpd,max+tsetup+thold) = 1.655 GHz, postlayout
* Complete circuit of Fig. 1(i): input TSPC registers (A, B, C0) -> 4-bit CLA ->
* output TSPC registers (S0..S3, Cout); handout 20/10 load on every adder output and
* registered output; 2-stage clock buffer.  Inputs are launched 400 ps after each
* rising edge of clk_in (like an upstream register).  Vector k is captured by the
* input registers at edge k+1 and its sum by the output registers at edge k+2.
* clock period T = 604.22 ps
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
Vdrv vdrv 0 1.8   $ testbench input drivers on their own supply
.include "../../Netlists/Extracted/full_circuit_extracted.spice"
Xchip ina0 ina1 ina2 ina3 inb0 inb1 inb2 inb3 inc0 clk_in clk a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout Q_s0 Q_s1 Q_s2 Q_s3 Q_cout vdd gnd full_circuit_extracted
Vclk clk_in 0 PULSE(0 1.8 6.04220e-10 20p 20p 2.82110e-10 6.04220e-10)
* ---- input vectors (A, B, C0): 1010+0100+1, 0001+0010+0, 1011+0001+0, 0001+0010+1, 1101+0010+0, 0010+1101+0, 0011+0111+0, 1100+0001+0, 0001+0100+1, 1101+0100+0, 1001+0101+0, 0110+1011+0, 0010+0001+0
Vina0 ina0_s 0 PWL(0.00000e+00 0 1.60844e-09 0 1.62844e-09 1.8 4.02532e-09 1.8 4.04532e-09 0 4.62954e-09 0 4.64954e-09 1.8 5.23376e-09 1.8 5.25376e-09 0 5.83798e-09 0 5.85798e-09 1.8 7.65064e-09 1.8 7.67064e-09 0)
Xina0_d1 ina0_s ina0_m vdrv gnd inv wn=10 wp=20
Xina0_d2 ina0_m ina0 vdrv gnd inv wn=20 wp=40
Vinb0 inb0_s 0 PWL(0.00000e+00 0 2.21266e-09 0 2.23266e-09 1.8 2.81688e-09 1.8 2.83688e-09 0 4.02532e-09 0 4.04532e-09 1.8 5.83798e-09 1.8 5.85798e-09 0 7.04642e-09 0 7.06642e-09 1.8)
Xinb0_d1 inb0_s inb0_m vdrv gnd inv wn=10 wp=20
Xinb0_d2 inb0_m inb0 vdrv gnd inv wn=20 wp=40
Vina1 ina1_s 0 PWL(0.00000e+00 1.8 1.60844e-09 1.8 1.62844e-09 0 2.21266e-09 0 2.23266e-09 1.8 2.81688e-09 1.8 2.83688e-09 0 4.02532e-09 0 4.04532e-09 1.8 5.23376e-09 1.8 5.25376e-09 0 7.65064e-09 0 7.67064e-09 1.8)
Xina1_d1 ina1_s ina1_m vdrv gnd inv wn=10 wp=20
Xina1_d2 ina1_m ina1 vdrv gnd inv wn=20 wp=40
Vinb1 inb1_s 0 PWL(0.00000e+00 0 1.60844e-09 0 1.62844e-09 1.8 2.21266e-09 1.8 2.23266e-09 0 2.81688e-09 0 2.83688e-09 1.8 4.02532e-09 1.8 4.04532e-09 0 4.62954e-09 0 4.64954e-09 1.8 5.23376e-09 1.8 5.25376e-09 0 7.65064e-09 0 7.67064e-09 1.8 8.25486e-09 1.8 8.27486e-09 0)
Xinb1_d1 inb1_s inb1_m vdrv gnd inv wn=10 wp=20
Xinb1_d2 inb1_m inb1 vdrv gnd inv wn=20 wp=40
Vina2 ina2_s 0 PWL(0.00000e+00 0 3.42110e-09 0 3.44110e-09 1.8 4.02532e-09 1.8 4.04532e-09 0 5.23376e-09 0 5.25376e-09 1.8 5.83798e-09 1.8 5.85798e-09 0 6.44220e-09 0 6.46220e-09 1.8 7.04642e-09 1.8 7.06642e-09 0 7.65064e-09 0 7.67064e-09 1.8 8.25486e-09 1.8 8.27486e-09 0)
Xina2_d1 ina2_s ina2_m vdrv gnd inv wn=10 wp=20
Xina2_d2 ina2_m ina2 vdrv gnd inv wn=20 wp=40
Vinb2 inb2_s 0 PWL(0.00000e+00 1.8 1.60844e-09 1.8 1.62844e-09 0 4.02532e-09 0 4.04532e-09 1.8 5.23376e-09 1.8 5.25376e-09 0 5.83798e-09 0 5.85798e-09 1.8 7.65064e-09 1.8 7.67064e-09 0)
Xinb2_d1 inb2_s inb2_m vdrv gnd inv wn=10 wp=20
Xinb2_d2 inb2_m inb2 vdrv gnd inv wn=20 wp=40
Vina3 ina3_s 0 PWL(0.00000e+00 1.8 1.60844e-09 1.8 1.62844e-09 0 2.21266e-09 0 2.23266e-09 1.8 2.81688e-09 1.8 2.83688e-09 0 3.42110e-09 0 3.44110e-09 1.8 4.02532e-09 1.8 4.04532e-09 0 5.23376e-09 0 5.25376e-09 1.8 5.83798e-09 1.8 5.85798e-09 0 6.44220e-09 0 6.46220e-09 1.8 7.65064e-09 1.8 7.67064e-09 0)
Xina3_d1 ina3_s ina3_m vdrv gnd inv wn=10 wp=20
Xina3_d2 ina3_m ina3 vdrv gnd inv wn=20 wp=40
Vinb3 inb3_s 0 PWL(0.00000e+00 0 4.02532e-09 0 4.04532e-09 1.8 4.62954e-09 1.8 4.64954e-09 0 7.65064e-09 0 7.67064e-09 1.8 8.25486e-09 1.8 8.27486e-09 0)
Xinb3_d1 inb3_s inb3_m vdrv gnd inv wn=10 wp=20
Xinb3_d2 inb3_m inb3 vdrv gnd inv wn=20 wp=40
Vinc0 inc0_s 0 PWL(0.00000e+00 1.8 1.60844e-09 1.8 1.62844e-09 0 2.81688e-09 0 2.83688e-09 1.8 3.42110e-09 1.8 3.44110e-09 0 5.83798e-09 0 5.85798e-09 1.8 6.44220e-09 1.8 6.46220e-09 0)
Xinc0_d1 inc0_s inc0_m vdrv gnd inv wn=10 wp=20
Xinc0_d2 inc0_m inc0 vdrv gnd inv wn=20 wp=40
.control
tran 1p 8.05486e-09 0 4p
meas tran iavg AVG i(vdd) from=1.81266e-09 to=7.85486e-09
let pavg_mW = -iavg*1.8*1000
let energy_per_cycle_pJ = pavg_mW*604.2200*1e-3
let pdp_fJ = pavg_mW*500.0     $ PDP = Pavg x tpd,max (tpd,max = 500.0 ps, exhaustive)
print pavg_mW energy_per_cycle_pJ pdp_fJ
set curplottitle = 'Supratheek-2025102064-Q11-power-post'
set color0=black
set color1=white
set hcopydevtype=svg
hardcopy ../../Plots/Full_Circuit/svg/Q11-power-post.svg -i(vdd)*1000 v(clk)
wrdata ../../Plots/Full_Circuit/data/Q11-power-post.dat i(vdd) v(clk)
plot -i(vdd)*1000 v(clk)
.endc
.end
