* Supratheek-2025102064 : Part II carry-gate choice (schematic): cin -> S7 delay, A=0xFF B=0x00, SIMD_MODE=0
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.include "../../Netlists/Schematic/cla4_schematic.sp"
.param wnn=10 wpn=10 wni=20 wpi=40
* gate options driven by the same cout0
* G0: baseline (direct)   G1: TG gate (carry_gate)   G2: NAND2(cout0, mode_b) + INV
.subckt andg cin mode cout vdd gnd wnn=10 wpn=10 wni=20 wpi=40
Xi mode mode_b vdd gnd inv wn=6 wp=12
Xn cin mode_b x vdd gnd nand2 wn={wnn} wp={wpn}
Xo x cout vdd gnd inv wn={wni} wp={wpi}
.ends
VCI CI_s 0 PWL(0 0 1n 0 1.02n 1.8 4n 1.8 4.02n 0)
XCI_d1 CI_s CI_m vdd gnd inv wn=10 wp=20
XCI_d2 CI_m cin vdd gnd inv wn=20 wp=40
Vh hi 0 1.8
Vl lo 0 0
Vm m 0 0
* baseline
Xa0 hi hi hi hi lo lo lo lo cin s0a s1a s2a s3a co_a vdd gnd cla4_schematic
XLa co_a la vdd gnd loadinv
Xa1 hi hi hi hi lo lo lo lo co_a s4a s5a s6a s7a c8a vdd gnd cla4_schematic
XLa7 s7a l7a vdd gnd loadinv
* TG
Xb0 hi hi hi hi lo lo lo lo cin s0b s1b s2b s3b co_b vdd gnd cla4_schematic
XLb co_b lb vdd gnd loadinv
Xgb co_b m ci_b vdd gnd carry_gate_tg
Xb1 hi hi hi hi lo lo lo lo ci_b s4b s5b s6b s7b c8b vdd gnd cla4_schematic
XLb7 s7b l7b vdd gnd loadinv
* NAND+INV
Xc0 hi hi hi hi lo lo lo lo cin s0c s1c s2c s3c co_c vdd gnd cla4_schematic
XLc co_c lc vdd gnd loadinv
Xgc co_c m ci_c vdd gnd andg wnn={wnn} wpn={wpn} wni={wni} wpi={wpi}
Xc1 hi hi hi hi lo lo lo lo ci_c s4c s5c s6c s7c c8c vdd gnd cla4_schematic
XLc7 s7c l7c vdd gnd loadinv
.control
foreach cfg 1 2 3 4
  if $cfg = 1
    alterparam wnn=8
    alterparam wpn=8
    alterparam wni=15
    alterparam wpi=30
  end
  if $cfg = 2
    alterparam wnn=10
    alterparam wpn=10
    alterparam wni=20
    alterparam wpi=32
  end
  if $cfg = 3
    alterparam wnn=6
    alterparam wpn=6
    alterparam wni=20
    alterparam wpi=32
  end
  if $cfg = 4
    alterparam wnn=12
    alterparam wpn=12
    alterparam wni=28
    alterparam wpi=32
  end
  reset
  tran 1p 7n
  meas tran ar TRIG v(cin) VAL=0.9 RISE=1 TARG v(s7a) VAL=0.9 CROSS=1
  meas tran af TRIG v(cin) VAL=0.9 FALL=1 TARG v(s7a) VAL=0.9 CROSS=2
  meas tran br TRIG v(cin) VAL=0.9 RISE=1 TARG v(s7b) VAL=0.9 CROSS=1
  meas tran bf TRIG v(cin) VAL=0.9 FALL=1 TARG v(s7b) VAL=0.9 CROSS=2
  meas tran cr TRIG v(cin) VAL=0.9 RISE=1 TARG v(s7c) VAL=0.9 CROSS=1
  meas tran cf TRIG v(cin) VAL=0.9 FALL=1 TARG v(s7c) VAL=0.9 CROSS=2
  echo "RES cfg=$cfg base $&ar $&af  tg $&br $&bf  and $&cr $&cf"
end
.endc
.end

