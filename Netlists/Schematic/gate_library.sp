* =====================================================================
* Supratheek-2025102064  |  VLSI course project, Part I
* Transistor-level standard-cell library (schematic view)
* All W/L/AD/PD are in LAMBDA units: the top netlist must contain
*     .option scale=0.09u
* L = 2 lambda (0.18 um) for every device.  NMOS bulk = gnd, PMOS bulk = vdd.
* Drain/source area estimate: 5 lambda contacted extension per side.
* =====================================================================

* ---------------- inverter ----------------
.subckt inv a y vdd gnd wn=10 wp=20
Mp y a vdd vdd CMOSP W={wp} L=2 AD={5*wp} AS={5*wp} PD={2*wp+10} PS={2*wp+10}
Mn y a gnd gnd CMOSN W={wn} L=2 AD={5*wn} AS={5*wn} PD={2*wn+10} PS={2*wn+10}
.ends inv

* ---------------- 2-input NAND ----------------
.subckt nand2 a b y vdd gnd wn=20 wp=20
Mpa y a vdd vdd CMOSP W={wp} L=2 AD={5*wp} AS={5*wp} PD={2*wp+10} PS={2*wp+10}
Mpb y b vdd vdd CMOSP W={wp} L=2 AD={5*wp} AS={5*wp} PD={2*wp+10} PS={2*wp+10}
* b (later-arriving by convention) is next to the output
Mnb y b x1 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mna x1 a gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
.ends nand2

* ---------------- 2-input NOR ----------------
.subckt nor2 a b y vdd gnd wn=10 wp=40
Mpa x1 a vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mpb y b x1 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mna y a gnd gnd CMOSN W={wn} L=2 AD={5*wn} AS={5*wn} PD={2*wn+10} PS={2*wn+10}
Mnb y b gnd gnd CMOSN W={wn} L=2 AD={5*wn} AS={5*wn} PD={2*wn+10} PS={2*wn+10}
.ends nor2

* ---------------- AOI21 : y = ~(a1*a2 + b) ----------------
.subckt aoi21 a1 a2 b y vdd gnd wn=20 wp=40
Mn1 y a1 x1 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn2 x1 a2 gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mnb y b gnd gnd CMOSN W={wn/2} L=2 AD={2.5*wn} AS={2.5*wn} PD={wn+10} PS={wn+10}
Mpb x2 b vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp1 y a1 x2 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mp2 y a2 x2 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
.ends aoi21

* ---------------- OAI21 : y = ~((a1+a2)*b) ----------------
.subckt oai21 a1 a2 b y vdd gnd wn=20 wp=40
Mp1 y a1 x1 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mp2 x1 a2 vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mpb y b vdd vdd CMOSP W={wp/2} L=2 AD={2.5*wp} AS={2.5*wp} PD={wp+10} PS={wp+10}
Mnb x2 b gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mn1 y a1 x2 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn2 y a2 x2 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
.ends oai21

* ---------------- mirror inverting majority : y = ~MAJ(a,b,c) ----------------
* c (carry-in, late) sits next to the output in both networks
.subckt cmajb a b c y vdd gnd wn=20 wp=40
Mna1 y a xa gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mnb1 xa b gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mnc y c xb gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mna2 xb a gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mnb2 xb b gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mpa1 y a ya vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mpb1 ya b vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mpc y c yb vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mpa2 yb a vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mpb2 yb b vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
.ends cmajb

* ---------------- carry cell : y = ~( g + t*(G + T*c) ) ----------------
* Used for ~c3 (g2,t2,G10,T10,c0) and ~c4 (G32,T32,G10,T10,c0).
* NMOS : g || ( [G || (c-T)] - t ) ; c next to output
* PMOS : g - [ t || ( G - (T || c) ) ] ; (T||c) next to output
.subckt aoicc g t gg tt c y vdd gnd wn=20 wp=40
Mn_g y g gnd gnd CMOSN W={wn/3} L=2 AD={5*wn/3} AS={5*wn/3} PD={2*wn/3+10} PS={2*wn/3+10}
Mn_gg y gg x1 gnd CMOSN W={2*wn/3} L=2 AD={10*wn/3} AS={2*wn} PD={4*wn/3+10} PS={wn}
Mn_c y c x2 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn_tt x2 tt x1 gnd CMOSN W={wn} L=2 AD={2*wn} AS={2*wn} PD={wn} PS={wn}
Mn_t x1 t gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mp_g x3 g vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp_t y t x3 vdd CMOSP W={wp/2} L=2 AD={2.5*wp} AS={wp} PD={wp+10} PS={wp/2}
Mp_gg x4 gg x3 vdd CMOSP W={wp} L=2 AD={2*wp} AS={2*wp} PD={wp} PS={wp}
Mp_tt y tt x4 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mp_c y c x4 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
.ends aoicc

* ---------------- carry cell (inverted inputs) : y = ~( g*( t + gg*(tt + c) ) ) ----------------
* With g=gb2, t=tb2, gg=gb1, tt=tb1, c=c1b  this gives  y = c3 = g2 + t2*g1 + t2*t1*c1  (TRUE polarity)
* NMOS : out -[ t || ((c||tt)-gg) ]- g - gnd        (c next to output)
* PMOS : out -[ g ] ; out -[ gg || (c-tt) ]- t - vdd  (c next to output)
.subckt oaicc g t gg tt c y vdd gnd wn=30 wp=60
Mn_t y t x1 gnd CMOSN W={2*wn/3} L=2 AD={10*wn/3} AS={2*wn} PD={4*wn/3+10} PS={wn}
Mn_c y c x2 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn_tt y tt x2 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn_gg x2 gg x1 gnd CMOSN W={wn} L=2 AD={2*wn} AS={2*wn} PD={wn} PS={wn}
Mn_g x1 g gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mp_g y g vdd vdd CMOSP W={wp/3} L=2 AD={5*wp/3} AS={5*wp/3} PD={2*wp/3+10} PS={2*wp/3+10}
Mp_gg y gg x4 vdd CMOSP W={2*wp/3} L=2 AD={10*wp/3} AS={2*wp} PD={4*wp/3+10} PS={wp}
Mp_c y c x5 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mp_tt x5 tt x4 vdd CMOSP W={wp} L=2 AD={2*wp} AS={2*wp} PD={wp} PS={wp}
Mp_t x4 t vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
.ends oaicc

* ---------------- carry cell, 4 levels : y = ~( g3*( t3 + g2*( t2 + g1*(t1 + c) ) ) ) ----------------
* With inverted level-1 signals this is c4 = g3 + t3 g2 + t3 t2 g1 + t3 t2 t1 c1 in ONE gate.
.subckt oaic4 g3 t3 g2 t2 g1 t1 c y vdd gnd wn=40 wp=80
Mn_t3 y t3 na gnd CMOSN W={wn/2} L=2 AD={2.5*wn} AS={2*wn} PD={wn+10} PS={wn}
Mn_t2 y t2 nb gnd CMOSN W={0.75*wn} L=2 AD={3.75*wn} AS={2*wn} PD={1.5*wn+10} PS={wn}
Mn_t1 y t1 nc gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn_c y c nc gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn_g1 nc g1 nb gnd CMOSN W={wn} L=2 AD={2*wn} AS={2*wn} PD={wn} PS={wn}
Mn_g2 nb g2 na gnd CMOSN W={wn} L=2 AD={2*wn} AS={2*wn} PD={wn} PS={wn}
Mn_g3 na g3 gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mp_g3 y g3 vdd vdd CMOSP W={wp/4} L=2 AD={1.25*wp} AS={1.25*wp} PD={wp/2+10} PS={wp/2+10}
Mp_t3 pa t3 vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp_g2 y g2 pa vdd CMOSP W={wp/2} L=2 AD={2.5*wp} AS={wp} PD={wp+10} PS={wp/2}
Mp_t2 pb t2 pa vdd CMOSP W={wp} L=2 AD={2*wp} AS={2*wp} PD={wp} PS={wp}
Mp_g1 y g1 pb vdd CMOSP W={0.75*wp} L=2 AD={3.75*wp} AS={1.5*wp} PD={1.5*wp+10} PS={0.75*wp}
Mp_t1 pc t1 pb vdd CMOSP W={wp} L=2 AD={2*wp} AS={2*wp} PD={wp} PS={wp}
Mp_c y c pc vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
.ends oaic4

* ---------------- sum cell : s = p ? u : ~u ----------------
* Transmission gate passes u when p=1; tristate inverter drives ~u when p=0.
* The late input u is placed next to the output in the tristate stack;
* the early select (p,pb) only gates the TG and the stack-foot devices.
.subckt summux u p pb s vdd gnd wn=10 wp=20 wtn=10 wtp=20
* transmission gate
Mtn s p u gnd CMOSN W={wtn} L=2 AD={5*wtn} AS={5*wtn} PD={2*wtn+10} PS={2*wtn+10}
Mtp s pb u vdd CMOSP W={wtp} L=2 AD={5*wtp} AS={5*wtp} PD={2*wtp+10} PS={2*wtp+10}
* tristate inverter, enabled when p=0 (pb=1)
Mpe xp p vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mpu s u xp vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mnu s u xn gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mne xn pb gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
.ends summux

* ---------------- static CMOS XOR (12T incl. 2 inverters) : y = a ^ b ----------------
* reference cell for the architecture comparison (needs both polarities internally)
.subckt xor2 a b y vdd gnd wn=20 wp=40
Xia a ab vdd gnd inv wn=10 wp=20
Xib b bb vdd gnd inv wn=10 wp=20
Mp1 x1 a vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp2 y bb x1 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mp3 x2 ab vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp4 y b x2 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mn1 y a x3 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn2 x3 b gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mn3 y ab x4 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn4 x4 bb gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
.ends xor2

* ---------------- mirror full adder (28T) for the ripple-carry reference ----------------
.subckt mirrorfa a b c s co vdd gnd wn=20 wp=40
Xcy a b c cob vdd gnd cmajb wn={wn} wp={wp}
* sum_b = ~( (a+b+c)*cob + abc )
Mn1 sb cob y1 gnd CMOSN W={wn} L=2 AD={5*wn} AS={2*wn} PD={2*wn+10} PS={wn}
Mn2 y1 a gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mn3 y1 b gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mn4 y1 c gnd gnd CMOSN W={wn} L=2 AD={2*wn} AS={5*wn} PD={wn} PS={2*wn+10}
Mn5 sb c y2 gnd CMOSN W={1.5*wn} L=2 AD={7.5*wn} AS={3*wn} PD={3*wn+10} PS={1.5*wn}
Mn6 y2 b y3 gnd CMOSN W={1.5*wn} L=2 AD={3*wn} AS={3*wn} PD={1.5*wn} PS={1.5*wn}
Mn7 y3 a gnd gnd CMOSN W={1.5*wn} L=2 AD={3*wn} AS={7.5*wn} PD={1.5*wn} PS={3*wn+10}
Mp1 sb cob z1 vdd CMOSP W={wp} L=2 AD={5*wp} AS={2*wp} PD={2*wp+10} PS={wp}
Mp2 z1 a vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp3 z1 b vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp4 z1 c vdd vdd CMOSP W={wp} L=2 AD={2*wp} AS={5*wp} PD={wp} PS={2*wp+10}
Mp5 sb c z2 vdd CMOSP W={1.5*wp} L=2 AD={7.5*wp} AS={3*wp} PD={3*wp+10} PS={1.5*wp}
Mp6 z2 b z3 vdd CMOSP W={1.5*wp} L=2 AD={3*wp} AS={3*wp} PD={1.5*wp} PS={1.5*wp}
Mp7 z3 a vdd vdd CMOSP W={1.5*wp} L=2 AD={3*wp} AS={7.5*wp} PD={1.5*wp} PS={3*wp+10}
Xis sb s vdd gnd inv wn={wn/2} wp={wp/2}
Xic cob co vdd gnd inv wn={wn/2} wp={wp/2}
.ends mirrorfa

* ---------------- TSPC positive-edge D flip-flop (Yuan-Svensson) ----------------
* stage1 (clk=0 transparent):  x = ~d          [vdd-P(d)-n1-P(clk)-x , x-N(d)-gnd]
* stage2 (precharge y on clk=0, evaluate on clk=1): y = ~x when clk=1
*                                              [vdd-P(clk)-y , y-N(x)-n2-N(clk)-gnd]
*        x-device next to y so a low x isolates y from n2 (no charge sharing)
* stage3 (evaluate on clk=1, hold on clk=0):   qb = ~y
*                                              [vdd-P(y)-qb , qb-N(clk)-n3-N(y)-gnd]
*        clk-device next to qb so qb is isolated while clk=0 (no charge sharing)
* output inverter: q = ~qb (static, drives the logic)
.subckt tspc d clk q vdd gnd w1p=20 w1n=10 w2p=20 w2n=20 w3p=20 w3n=20 wqn=10 wqp=20
M1 n1 d vdd vdd CMOSP W={w1p} L=2 AD={2*w1p} AS={5*w1p} PD={w1p} PS={2*w1p+10}
M2 x clk n1 vdd CMOSP W={w1p} L=2 AD={5*w1p} AS={2*w1p} PD={2*w1p+10} PS={w1p}
M3 x d gnd gnd CMOSN W={w1n} L=2 AD={5*w1n} AS={5*w1n} PD={2*w1n+10} PS={2*w1n+10}
M4 y clk vdd vdd CMOSP W={w2p} L=2 AD={5*w2p} AS={5*w2p} PD={2*w2p+10} PS={2*w2p+10}
M5 y x n2 gnd CMOSN W={w2n} L=2 AD={5*w2n} AS={2*w2n} PD={2*w2n+10} PS={w2n}
M6 n2 clk gnd gnd CMOSN W={w2n} L=2 AD={2*w2n} AS={5*w2n} PD={w2n} PS={2*w2n+10}
M7 qb y vdd vdd CMOSP W={w3p} L=2 AD={5*w3p} AS={5*w3p} PD={2*w3p+10} PS={2*w3p+10}
M8 qb clk n3 gnd CMOSN W={w3n} L=2 AD={5*w3n} AS={2*w3n} PD={2*w3n+10} PS={w3n}
M9 n3 y gnd gnd CMOSN W={w3n} L=2 AD={2*w3n} AS={5*w3n} PD={w3n} PS={2*w3n+10}
M10 q qb vdd vdd CMOSP W={wqp} L=2 AD={5*wqp} AS={5*wqp} PD={2*wqp+10} PS={2*wqp+10}
M11 q qb gnd gnd CMOSN W={wqn} L=2 AD={5*wqn} AS={5*wqn} PD={2*wqn+10} PS={2*wqn+10}
.ends tspc

* ---------------- output load required by the handout: Wp/Wn = 20/10 lambda, L = 2 lambda ----------------
.subckt loadinv a y vdd gnd
Mp y a vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
Mn y a gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
.ends loadinv

* ---------------- SIMD carry-gating cell (Part II) : cout = cin AND (NOT mode) ----------------
* mode inverter (6/12) -> NAND2(mode_b, cin) (10/10) -> output inverter (20/32).
* The output inverter re-drives the carry into CLA1, so the gate costs no delay (see P2 results);
* cin is the NAND input next to the output (it is the late signal).
.subckt carry_gate cin mode cout vdd gnd
Xi mode mode_b vdd gnd inv wn=6 wp=12
Xn mode_b cin x vdd gnd nand2 wn=10 wp=10
Xo x cout vdd gnd inv wn=20 wp=32
.ends carry_gate

* transmission-gate version that was compared and rejected (17 % slower than the direct baseline)
.subckt carry_gate_tg cin mode cout vdd gnd wi=6 wip=12 wtn=16 wtp=32 wpd=6
Mpi mode_b mode vdd vdd CMOSP W={wip} L=2 AD={5*wip} AS={5*wip} PD={2*wip+10} PS={2*wip+10}
Mni mode_b mode gnd gnd CMOSN W={wi} L=2 AD={5*wi} AS={5*wi} PD={2*wi+10} PS={2*wi+10}
Mtn cout mode_b cin gnd CMOSN W={wtn} L=2 AD={5*wtn} AS={5*wtn} PD={2*wtn+10} PS={2*wtn+10}
Mtp cout mode cin vdd CMOSP W={wtp} L=2 AD={5*wtp} AS={5*wtp} PD={2*wtp+10} PS={2*wtp+10}
Mpd cout mode gnd gnd CMOSN W={wpd} L=2 AD={5*wpd} AS={5*wpd} PD={2*wpd+10} PS={2*wpd+10}
.ends carry_gate_tg