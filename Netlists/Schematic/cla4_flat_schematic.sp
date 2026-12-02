* Supratheek-2025102064 : FINAL 4-bit CLA, FLAT transistor-level netlist (164 MOSFETs)
* (same circuit as cla4_schematic.sp, with every cell expanded). Widths/areas in lambda:
* use .option scale=0.09u.  L = 2 lambda = 0.18 um for every device.
.subckt cla4_flat_schematic a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout vdd gnd
* ---- gb0 : nand2 wn=10 wp=11
Mgb0_pa gb0 a0 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb0_pb gb0 b0 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb0_nb gb0 b0 gb0.x1 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mgb0_na gb0.x1 a0 gnd gnd CMOSN W=10 L=2 AD=20 AS=50 PD=10 PS=30
* ---- tb0 : nor2 wn=9 wp=27
Mtb0_pa tb0.x1 a0 vdd vdd CMOSP W=27 L=2 AD=54 AS=135 PD=27 PS=64
Mtb0_pb tb0 b0 tb0.x1 vdd CMOSP W=27 L=2 AD=135 AS=54 PD=64 PS=27
Mtb0_na tb0 a0 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
Mtb0_nb tb0 b0 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
* ---- p0 : aoi21 wn=8 wp=10
Mp0_n1 p0 a0 p0.x1 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mp0_n2 p0.x1 b0 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mp0_nb p0 tb0 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mp0_pb p0.x2 tb0 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mp0_p1 p0 a0 p0.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mp0_p2 p0 b0 p0.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
* ---- pb0 : oai21 wn=8 wp=10
Mpb0_p1 pb0 a0 pb0.x1 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mpb0_p2 pb0.x1 b0 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mpb0_pb pb0 gb0 vdd vdd CMOSP W=5 L=2 AD=25 AS=25 PD=20 PS=20
Mpb0_nb pb0.x2 gb0 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mpb0_n1 pb0 a0 pb0.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mpb0_n2 pb0 b0 pb0.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
* ---- gb1 : nand2 wn=10 wp=11
Mgb1_pa gb1 a1 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb1_pb gb1 b1 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb1_nb gb1 b1 gb1.x1 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mgb1_na gb1.x1 a1 gnd gnd CMOSN W=10 L=2 AD=20 AS=50 PD=10 PS=30
* ---- tb1 : nor2 wn=9 wp=27
Mtb1_pa tb1.x1 a1 vdd vdd CMOSP W=27 L=2 AD=54 AS=135 PD=27 PS=64
Mtb1_pb tb1 b1 tb1.x1 vdd CMOSP W=27 L=2 AD=135 AS=54 PD=64 PS=27
Mtb1_na tb1 a1 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
Mtb1_nb tb1 b1 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
* ---- p1 : aoi21 wn=8 wp=10
Mp1_n1 p1 a1 p1.x1 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mp1_n2 p1.x1 b1 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mp1_nb p1 tb1 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mp1_pb p1.x2 tb1 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mp1_p1 p1 a1 p1.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mp1_p2 p1 b1 p1.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
* ---- pb1 : oai21 wn=8 wp=10
Mpb1_p1 pb1 a1 pb1.x1 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mpb1_p2 pb1.x1 b1 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mpb1_pb pb1 gb1 vdd vdd CMOSP W=5 L=2 AD=25 AS=25 PD=20 PS=20
Mpb1_nb pb1.x2 gb1 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mpb1_n1 pb1 a1 pb1.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mpb1_n2 pb1 b1 pb1.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
* ---- gb2 : nand2 wn=10 wp=11
Mgb2_pa gb2 a2 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb2_pb gb2 b2 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb2_nb gb2 b2 gb2.x1 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mgb2_na gb2.x1 a2 gnd gnd CMOSN W=10 L=2 AD=20 AS=50 PD=10 PS=30
* ---- tb2 : nor2 wn=9 wp=27
Mtb2_pa tb2.x1 a2 vdd vdd CMOSP W=27 L=2 AD=54 AS=135 PD=27 PS=64
Mtb2_pb tb2 b2 tb2.x1 vdd CMOSP W=27 L=2 AD=135 AS=54 PD=64 PS=27
Mtb2_na tb2 a2 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
Mtb2_nb tb2 b2 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
* ---- p2 : aoi21 wn=8 wp=10
Mp2_n1 p2 a2 p2.x1 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mp2_n2 p2.x1 b2 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mp2_nb p2 tb2 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mp2_pb p2.x2 tb2 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mp2_p1 p2 a2 p2.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mp2_p2 p2 b2 p2.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
* ---- pb2 : oai21 wn=8 wp=10
Mpb2_p1 pb2 a2 pb2.x1 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mpb2_p2 pb2.x1 b2 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mpb2_pb pb2 gb2 vdd vdd CMOSP W=5 L=2 AD=25 AS=25 PD=20 PS=20
Mpb2_nb pb2.x2 gb2 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mpb2_n1 pb2 a2 pb2.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mpb2_n2 pb2 b2 pb2.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
* ---- gb3 : nand2 wn=10 wp=11
Mgb3_pa gb3 a3 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb3_pb gb3 b3 vdd vdd CMOSP W=11 L=2 AD=55 AS=55 PD=32 PS=32
Mgb3_nb gb3 b3 gb3.x1 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mgb3_na gb3.x1 a3 gnd gnd CMOSN W=10 L=2 AD=20 AS=50 PD=10 PS=30
* ---- tb3 : nor2 wn=9 wp=27
Mtb3_pa tb3.x1 a3 vdd vdd CMOSP W=27 L=2 AD=54 AS=135 PD=27 PS=64
Mtb3_pb tb3 b3 tb3.x1 vdd CMOSP W=27 L=2 AD=135 AS=54 PD=64 PS=27
Mtb3_na tb3 a3 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
Mtb3_nb tb3 b3 gnd gnd CMOSN W=9 L=2 AD=45 AS=45 PD=28 PS=28
* ---- p3 : aoi21 wn=8 wp=10
Mp3_n1 p3 a3 p3.x1 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mp3_n2 p3.x1 b3 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mp3_nb p3 tb3 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mp3_pb p3.x2 tb3 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mp3_p1 p3 a3 p3.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mp3_p2 p3 b3 p3.x2 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
* ---- pb3 : oai21 wn=8 wp=10
Mpb3_p1 pb3 a3 pb3.x1 vdd CMOSP W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mpb3_p2 pb3.x1 b3 vdd vdd CMOSP W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mpb3_pb pb3 gb3 vdd vdd CMOSP W=5 L=2 AD=25 AS=25 PD=20 PS=20
Mpb3_nb pb3.x2 gb3 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
Mpb3_n1 pb3 a3 pb3.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Mpb3_n2 pb3 b3 pb3.x2 gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
* ---- c1_0 : cmajb wn=20 wp=32
Mc1_0_na1 c1b a0 c1_0.xa gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mc1_0_nb1 c1_0.xa b0 gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mc1_0_nc c1b c0 c1_0.xb gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mc1_0_na2 c1_0.xb a0 gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mc1_0_nb2 c1_0.xb b0 gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mc1_0_pa1 c1b a0 c1_0.ya vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mc1_0_pb1 c1_0.ya b0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mc1_0_pc c1b c0 c1_0.yb vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mc1_0_pa2 c1_0.yb a0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mc1_0_pb2 c1_0.yb b0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
* ---- c1_1 : cmajb wn=20 wp=32
Mc1_1_na1 c1b a0 c1_1.xa gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mc1_1_nb1 c1_1.xa b0 gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mc1_1_nc c1b c0 c1_1.xb gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mc1_1_na2 c1_1.xb a0 gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mc1_1_nb2 c1_1.xb b0 gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mc1_1_pa1 c1b a0 c1_1.ya vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mc1_1_pb1 c1_1.ya b0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mc1_1_pc c1b c0 c1_1.yb vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mc1_1_pa2 c1_1.yb a0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mc1_1_pb2 c1_1.yb b0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
* ---- c2 : oai21 wn=11 wp=18
Mc2_p1 c2 c1b c2.x1 vdd CMOSP W=18 L=2 AD=90 AS=36 PD=46 PS=18
Mc2_p2 c2.x1 tb1 vdd vdd CMOSP W=18 L=2 AD=36 AS=90 PD=18 PS=46
Mc2_pb c2 gb1 vdd vdd CMOSP W=9 L=2 AD=45 AS=45 PD=28 PS=28
Mc2_nb c2.x2 gb1 gnd gnd CMOSN W=11 L=2 AD=22 AS=55 PD=11 PS=32
Mc2_n1 c2 c1b c2.x2 gnd CMOSN W=11 L=2 AD=55 AS=22 PD=32 PS=11
Mc2_n2 c2 tb1 c2.x2 gnd CMOSN W=11 L=2 AD=55 AS=22 PD=32 PS=11
* ---- c3_0 : oaicc wn=10 wp=20
Mc3_0_n_t c3 tb2 c3_0.x1 gnd CMOSN W=6.66667 L=2 AD=33.3333 AS=20 PD=23.3333 PS=10
Mc3_0_n_c c3 c1b c3_0.x2 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mc3_0_n_tt c3 tb1 c3_0.x2 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mc3_0_n_gg c3_0.x2 gb1 c3_0.x1 gnd CMOSN W=10 L=2 AD=20 AS=20 PD=10 PS=10
Mc3_0_n_g c3_0.x1 gb2 gnd gnd CMOSN W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mc3_0_p_g c3 gb2 vdd vdd CMOSP W=6.66667 L=2 AD=33.3333 AS=33.3333 PD=23.3333 PS=23.3333
Mc3_0_p_gg c3 gb1 c3_0.x4 vdd CMOSP W=13.3333 L=2 AD=66.6667 AS=40 PD=36.6667 PS=20
Mc3_0_p_c c3 c1b c3_0.x5 vdd CMOSP W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mc3_0_p_tt c3_0.x5 tb1 c3_0.x4 vdd CMOSP W=20 L=2 AD=40 AS=40 PD=20 PS=20
Mc3_0_p_t c3_0.x4 tb2 vdd vdd CMOSP W=20 L=2 AD=40 AS=100 PD=20 PS=50
* ---- c3_1 : oaicc wn=10 wp=20
Mc3_1_n_t c3 tb2 c3_1.x1 gnd CMOSN W=6.66667 L=2 AD=33.3333 AS=20 PD=23.3333 PS=10
Mc3_1_n_c c3 c1b c3_1.x2 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mc3_1_n_tt c3 tb1 c3_1.x2 gnd CMOSN W=10 L=2 AD=50 AS=20 PD=30 PS=10
Mc3_1_n_gg c3_1.x2 gb1 c3_1.x1 gnd CMOSN W=10 L=2 AD=20 AS=20 PD=10 PS=10
Mc3_1_n_g c3_1.x1 gb2 gnd gnd CMOSN W=10 L=2 AD=20 AS=50 PD=10 PS=30
Mc3_1_p_g c3 gb2 vdd vdd CMOSP W=6.66667 L=2 AD=33.3333 AS=33.3333 PD=23.3333 PS=23.3333
Mc3_1_p_gg c3 gb1 c3_1.x4 vdd CMOSP W=13.3333 L=2 AD=66.6667 AS=40 PD=36.6667 PS=20
Mc3_1_p_c c3 c1b c3_1.x5 vdd CMOSP W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mc3_1_p_tt c3_1.x5 tb1 c3_1.x4 vdd CMOSP W=20 L=2 AD=40 AS=40 PD=20 PS=20
Mc3_1_p_t c3_1.x4 tb2 vdd vdd CMOSP W=20 L=2 AD=40 AS=100 PD=20 PS=50
* ---- c4 : oaic4 wn=9 wp=22
Mc4_n_t3 cout tb3 c4.na gnd CMOSN W=4.5 L=2 AD=22.5 AS=18 PD=19 PS=9
Mc4_n_t2 cout tb2 c4.nb gnd CMOSN W=6.75 L=2 AD=33.75 AS=18 PD=23.5 PS=9
Mc4_n_t1 cout tb1 c4.nc gnd CMOSN W=9 L=2 AD=45 AS=18 PD=28 PS=9
Mc4_n_c cout c1b c4.nc gnd CMOSN W=9 L=2 AD=45 AS=18 PD=28 PS=9
Mc4_n_g1 c4.nc gb1 c4.nb gnd CMOSN W=9 L=2 AD=18 AS=18 PD=9 PS=9
Mc4_n_g2 c4.nb gb2 c4.na gnd CMOSN W=9 L=2 AD=18 AS=18 PD=9 PS=9
Mc4_n_g3 c4.na gb3 gnd gnd CMOSN W=9 L=2 AD=18 AS=45 PD=9 PS=28
Mc4_p_g3 cout gb3 vdd vdd CMOSP W=5.5 L=2 AD=27.5 AS=27.5 PD=21 PS=21
Mc4_p_t3 c4.pa tb3 vdd vdd CMOSP W=22 L=2 AD=44 AS=110 PD=22 PS=54
Mc4_p_g2 cout gb2 c4.pa vdd CMOSP W=11 L=2 AD=55 AS=22 PD=32 PS=11
Mc4_p_t2 c4.pb tb2 c4.pa vdd CMOSP W=22 L=2 AD=44 AS=44 PD=22 PS=22
Mc4_p_g1 cout gb1 c4.pb vdd CMOSP W=16.5 L=2 AD=82.5 AS=33 PD=43 PS=16.5
Mc4_p_t1 c4.pc tb1 c4.pb vdd CMOSP W=22 L=2 AD=44 AS=44 PD=22 PS=22
Mc4_p_c cout c1b c4.pc vdd CMOSP W=22 L=2 AD=110 AS=44 PD=54 PS=22
* ---- s0 : summux wn=8 wp=19 wtn=6 wtp=6
Ms0_tn s0 pb0 c0 gnd CMOSN W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms0_tp s0 p0 c0 vdd CMOSP W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms0_pe s0.xp pb0 vdd vdd CMOSP W=19 L=2 AD=38 AS=95 PD=19 PS=48
Ms0_pu s0 c0 s0.xp vdd CMOSP W=19 L=2 AD=95 AS=38 PD=48 PS=19
Ms0_nu s0 c0 s0.xn gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Ms0_ne s0.xn p0 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
* ---- s1 : summux wn=8 wp=19 wtn=6 wtp=6
Ms1_tn s1 p1 c1b gnd CMOSN W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms1_tp s1 pb1 c1b vdd CMOSP W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms1_pe s1.xp p1 vdd vdd CMOSP W=19 L=2 AD=38 AS=95 PD=19 PS=48
Ms1_pu s1 c1b s1.xp vdd CMOSP W=19 L=2 AD=95 AS=38 PD=48 PS=19
Ms1_nu s1 c1b s1.xn gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Ms1_ne s1.xn pb1 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
* ---- s2 : summux wn=8 wp=19 wtn=6 wtp=6
Ms2_tn s2 pb2 c2 gnd CMOSN W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms2_tp s2 p2 c2 vdd CMOSP W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms2_pe s2.xp pb2 vdd vdd CMOSP W=19 L=2 AD=38 AS=95 PD=19 PS=48
Ms2_pu s2 c2 s2.xp vdd CMOSP W=19 L=2 AD=95 AS=38 PD=48 PS=19
Ms2_nu s2 c2 s2.xn gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Ms2_ne s2.xn p2 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
* ---- s3 : summux wn=8 wp=19 wtn=6 wtp=6
Ms3_tn s3 pb3 c3 gnd CMOSN W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms3_tp s3 p3 c3 vdd CMOSP W=6 L=2 AD=30 AS=30 PD=22 PS=22
Ms3_pe s3.xp pb3 vdd vdd CMOSP W=19 L=2 AD=38 AS=95 PD=19 PS=48
Ms3_pu s3 c3 s3.xp vdd CMOSP W=19 L=2 AD=95 AS=38 PD=48 PS=19
Ms3_nu s3 c3 s3.xn gnd CMOSN W=8 L=2 AD=40 AS=16 PD=26 PS=8
Ms3_ne s3.xn p3 gnd gnd CMOSN W=8 L=2 AD=16 AS=40 PD=8 PS=26
.ends cla4_flat_schematic
