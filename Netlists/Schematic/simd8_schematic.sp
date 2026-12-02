* Supratheek-2025102064 : Part II SIMD-reconfigurable 8-bit adder (schematic)
* two copies of the Part-I 4-bit CLA (cla4_schematic); every sum bit and both carries drive the
* handout load inverter Wp/Wn = 20/10 (same as the layout, where each cla4 contains its loads)
.include "cla4_schematic.sp"
.subckt simd8_schematic a0 a1 a2 a3 a4 a5 a6 a7 b0 b1 b2 b3 b4 b5 b6 b7 cin s0 s1 s2 s3 s4 s5 s6 s7 cout mode vdd gnd
Xcla0 a0 a1 a2 a3 b0 b1 b2 b3 cin s0 s1 s2 s3 cout0 vdd gnd cla4_schematic
Xcla1 a4 a5 a6 a7 b4 b5 b6 b7 cin1 s4 s5 s6 s7 cout vdd gnd cla4_schematic
Xcg cout0 mode cin1 vdd gnd carry_gate
XL_s0 s0 L_s0_o vdd gnd loadinv
XL_s1 s1 L_s1_o vdd gnd loadinv
XL_s2 s2 L_s2_o vdd gnd loadinv
XL_s3 s3 L_s3_o vdd gnd loadinv
XL_s4 s4 L_s4_o vdd gnd loadinv
XL_s5 s5 L_s5_o vdd gnd loadinv
XL_s6 s6 L_s6_o vdd gnd loadinv
XL_s7 s7 L_s7_o vdd gnd loadinv
XL_cout0 cout0 L_cout0_o vdd gnd loadinv
XL_cout cout L_cout_o vdd gnd loadinv
.ends simd8_schematic
