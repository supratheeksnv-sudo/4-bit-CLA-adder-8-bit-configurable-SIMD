* Supratheek-2025102064 : Q4 TSPC D flip-flop setup and hold time (schematic)
* Method: D is moved towards the clock edge by bisection inside ngspice.
*  setup = smallest D-before-CLK time with correct capture and t_cq <= 1.1 x nominal t_cq
*  hold  = smallest CLK-to-D(change back) time with the captured value kept and t_cq <= 1.1 x nominal
*  (negative hold = D may change before the edge). Done for capture 1 and capture 0.
* Test bench: CLK through inv 10/20 -> inv 60/120 with 12 dummy flip-flops on clk,
* D through two inverters, Q loaded with the real fan-out of the a0 register
* (NAND2, NOR2, AOI21, OAI21 and both majority copies).  Times are 50 % to 50 %.
.include "../../Technology Files/TSMC_180nm.txt"
.include "../../Netlists/Schematic/gate_library.sp"
.option scale=0.09u
.global vdd gnd
Vdd vdd 0 1.8
.param td1=1.0e-9 td2=10e-9 v0=0 v1=1.8
Vck ck_src 0 PULSE(0 1.8 0.5n 20p 20p 480p 1n)
Xck1 ck_src ck_m vdd gnd inv wn=10 wp=20
Xck2 ck_m clk vdd gnd inv wn=60 wp=120
Vd d_src 0 PWL(0 {v0} {td1} {v0} {td1+20e-12} {v1} {td2} {v1} {td2+20e-12} {v0})
Xd1 d_src d_m vdd gnd inv wn=10 wp=20
Xd2 d_m d vdd gnd inv wn=10 wp=20
Xdut d clk q vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum0 gnd clk dq0 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum1 gnd clk dq1 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum2 gnd clk dq2 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum3 gnd clk dq3 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum4 gnd clk dq4 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum5 gnd clk dq5 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum6 gnd clk dq6 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum7 gnd clk dq7 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum8 gnd clk dq8 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum9 gnd clk dq9 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum10 gnd clk dq10 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xdum11 gnd clk dq11 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
* real fan-out of the a0 input register
XQ_nand q gnd lo1 vdd gnd nand2 wn=10 wp=11
XQ_nor q gnd lo2 vdd gnd nor2 wn=9 wp=27
XQ_aoi q gnd gnd lo3 vdd gnd aoi21 wn=8 wp=10
XQ_oai q gnd gnd lo4 vdd gnd oai21 wn=8 wp=10
XQ_maj0 q gnd gnd lo5 vdd gnd cmajb wn=20 wp=32
XQ_maj1 q gnd gnd lo6 vdd gnd cmajb wn=20 wp=32
.control
set noaskquit
echo "---- setup time, capture 1 ----"
alterparam v0=0
alterparam v1=1.8
alterparam td1=1.0e-9
alterparam td2=10e-9
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tq when v(q)=0.9 td=1.48n cross=1
let tcq0 = tq - tclk
let tlim = tclk + 1.1*tcq0
set tlimv = "$&tlim"
set tcq0v = "$&tcq0"
set tclkv = "$&tclk"
echo "nominal t_cq (capture 1) = $tcq0v s"
destroy all
let lo = $tclkv - 0.45e-9
let hi = $tclkv + 0.05e-9
set lov = "$&lo"
set hiv = "$&hi"
repeat 14
  let mid = ($lov + $hiv)/2
  set midv = "$&mid"
  alterparam td1 = $midv
  reset
  tran 1p 2.6n 0 2p
  meas tran qmid find v(q) at=1.45n
  meas tran qend find v(q) at=2.45n
  meas tran qlim find v(q) at=$tlimv
  if (qend > 0.9) & (qlim > 0.9) & (qmid < 0.9)
    set lov = $midv
  else
    set hiv = $midv
  end
  destroy all
end
alterparam td1 = $lov
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tdat when v(d)=0.9 cross=last
let setup1 = tclk - tdat
set setup1v = "$&setup1"
echo "RESULT setup time (capture 1) = $setup1v s"
destroy all
echo "---- setup time, capture 0 ----"
alterparam v0=1.8
alterparam v1=0
alterparam td1=1.0e-9
alterparam td2=10e-9
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tq when v(q)=0.9 td=1.48n cross=1
let tcq0 = tq - tclk
let tlim = tclk + 1.1*tcq0
set tlimv = "$&tlim"
set tcq0v = "$&tcq0"
set tclkv = "$&tclk"
echo "nominal t_cq (capture 0) = $tcq0v s"
destroy all
let lo = $tclkv - 0.45e-9
let hi = $tclkv + 0.05e-9
set lov = "$&lo"
set hiv = "$&hi"
repeat 14
  let mid = ($lov + $hiv)/2
  set midv = "$&mid"
  alterparam td1 = $midv
  reset
  tran 1p 2.6n 0 2p
  meas tran qmid find v(q) at=1.45n
  meas tran qend find v(q) at=2.45n
  meas tran qlim find v(q) at=$tlimv
  if (qend < 0.9) & (qlim < 0.9) & (qmid > 0.9)
    set lov = $midv
  else
    set hiv = $midv
  end
  destroy all
end
alterparam td1 = $lov
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tdat when v(d)=0.9 cross=last
let setup0 = tclk - tdat
set setup0v = "$&setup0"
echo "RESULT setup time (capture 0) = $setup0v s"
destroy all
echo "---- hold time, capture 1 ----"
alterparam v0=0
alterparam v1=1.8
alterparam td1=1.0e-9
alterparam td2=10e-9
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tq when v(q)=0.9 td=1.48n cross=1
let tcq0 = tq - tclk
let tlim = tclk + 1.1*tcq0
set tlimv = "$&tlim"
set tcq0v = "$&tcq0"
set tclkv = "$&tclk"
echo "nominal t_cq (capture 1) = $tcq0v s"
destroy all
let lo = $tclkv + 0.4e-9
let hi = $tclkv - 0.3e-9
set lov = "$&lo"
set hiv = "$&hi"
alterparam td1=1.0e-9
repeat 14
  let mid = ($lov + $hiv)/2
  set midv = "$&mid"
  alterparam td2 = $midv
  reset
  tran 1p 2.6n 0 2p
  meas tran qmid find v(q) at=1.45n
  meas tran qend find v(q) at=2.45n
  meas tran qlim find v(q) at=$tlimv
  if (qend > 0.9) & (qlim > 0.9)
    set lov = $midv
  else
    set hiv = $midv
  end
  destroy all
end
alterparam td2 = $lov
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tdat when v(d)=0.9 cross=last
let hold1 = tdat - tclk
set hold1v = "$&hold1"
echo "RESULT hold time (capture 1) = $hold1v s"
destroy all
echo "---- hold time, capture 0 ----"
alterparam v0=1.8
alterparam v1=0
alterparam td1=1.0e-9
alterparam td2=10e-9
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tq when v(q)=0.9 td=1.48n cross=1
let tcq0 = tq - tclk
let tlim = tclk + 1.1*tcq0
set tlimv = "$&tlim"
set tcq0v = "$&tcq0"
set tclkv = "$&tclk"
echo "nominal t_cq (capture 0) = $tcq0v s"
destroy all
let lo = $tclkv + 0.4e-9
let hi = $tclkv - 0.3e-9
set lov = "$&lo"
set hiv = "$&hi"
alterparam td1=1.0e-9
repeat 14
  let mid = ($lov + $hiv)/2
  set midv = "$&mid"
  alterparam td2 = $midv
  reset
  tran 1p 2.6n 0 2p
  meas tran qmid find v(q) at=1.45n
  meas tran qend find v(q) at=2.45n
  meas tran qlim find v(q) at=$tlimv
  if (qend < 0.9) & (qlim < 0.9)
    set lov = $midv
  else
    set hiv = $midv
  end
  destroy all
end
alterparam td2 = $lov
reset
tran 1p 2.6n 0 2p
meas tran tclk when v(clk)=0.9 rise=2
meas tran tdat when v(d)=0.9 cross=last
let hold0 = tdat - tclk
set hold0v = "$&hold0"
echo "RESULT hold time (capture 0) = $hold0v s"
destroy all
echo "==== SUMMARY (seconds) ===="
echo "setup capture1 = $setup1v   setup capture0 = $setup0v"
echo "hold  capture1 = $hold1v   hold  capture0 = $hold0v"
* waveform of a normal capture for the plot
alterparam v0=0
alterparam v1=1.8
alterparam td1=1.0e-9
alterparam td2=10e-9
reset
tran 1p 2.6n 0 2p
set curplottitle = 'Supratheek-2025102064-Q4-dff-setup-hold-sch'
set color0=black
set color1=white
plot v(clk)+4 v(d)+2 v(q)
.endc
.end
