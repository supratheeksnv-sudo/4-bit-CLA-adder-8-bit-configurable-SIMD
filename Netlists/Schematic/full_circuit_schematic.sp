
.subckt full_circuit_schematic ina0 ina1 ina2 ina3 inb0 inb1 inb2 inb3 inc0 clk_in clk a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout Q_s0 Q_s1 Q_s2 Q_s3 Q_cout vdd gnd
Xckb1 clk_in clk_b vdd gnd inv wn=10 wp=20
Xckb2_0 clk_b clk vdd gnd inv wn=15 wp=30
Xckb2_1 clk_b clk vdd gnd inv wn=15 wp=30
Xckb2_2 clk_b clk vdd gnd inv wn=15 wp=30
Xckb2_3 clk_b clk vdd gnd inv wn=15 wp=30
Xffa0 ina0 clk a0 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffb0 inb0 clk b0 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffa1 ina1 clk a1 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffb1 inb1 clk b1 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffa2 ina2 clk a2 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffb2 inb2 clk b2 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffa3 ina3 clk a3 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffb3 inb3 clk b3 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffc0 inc0 clk c0 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xgb0 a0 b0 gb0 vdd gnd nand2 wn=10 wp=11
Xtb0 a0 b0 tb0 vdd gnd nor2 wn=9 wp=27
Xp0 a0 b0 tb0 p0 vdd gnd aoi21 wn=8 wp=10
Xpb0 a0 b0 gb0 pb0 vdd gnd oai21 wn=8 wp=10
Xgb1 a1 b1 gb1 vdd gnd nand2 wn=10 wp=11
Xtb1 a1 b1 tb1 vdd gnd nor2 wn=9 wp=27
Xp1 a1 b1 tb1 p1 vdd gnd aoi21 wn=8 wp=10
Xpb1 a1 b1 gb1 pb1 vdd gnd oai21 wn=8 wp=10
Xgb2 a2 b2 gb2 vdd gnd nand2 wn=10 wp=11
Xtb2 a2 b2 tb2 vdd gnd nor2 wn=9 wp=27
Xp2 a2 b2 tb2 p2 vdd gnd aoi21 wn=8 wp=10
Xpb2 a2 b2 gb2 pb2 vdd gnd oai21 wn=8 wp=10
Xgb3 a3 b3 gb3 vdd gnd nand2 wn=10 wp=11
Xtb3 a3 b3 tb3 vdd gnd nor2 wn=9 wp=27
Xp3 a3 b3 tb3 p3 vdd gnd aoi21 wn=8 wp=10
Xpb3 a3 b3 gb3 pb3 vdd gnd oai21 wn=8 wp=10
Xc1_0 a0 b0 c0 c1b vdd gnd cmajb wn=20 wp=32
Xc1_1 a0 b0 c0 c1b vdd gnd cmajb wn=20 wp=32
Xc2 c1b tb1 gb1 c2 vdd gnd oai21 wn=11 wp=18
Xc3_0 gb2 tb2 gb1 tb1 c1b c3 vdd gnd oaicc wn=10 wp=20
Xc3_1 gb2 tb2 gb1 tb1 c1b c3 vdd gnd oaicc wn=10 wp=20
Xc4 gb3 tb3 gb2 tb2 gb1 tb1 c1b cout vdd gnd oaic4 wn=9 wp=22
Xs0 c0 pb0 p0 s0 vdd gnd summux wn=8 wp=19 wtn=6 wtp=6
Xs1 c1b p1 pb1 s1 vdd gnd summux wn=8 wp=19 wtn=6 wtp=6
Xs2 c2 pb2 p2 s2 vdd gnd summux wn=8 wp=19 wtn=6 wtp=6
Xs3 c3 pb3 p3 s3 vdd gnd summux wn=8 wp=19 wtn=6 wtp=6
XL_s0 s0 L_s0_o vdd gnd inv wn=10 wp=20
XL_s1 s1 L_s1_o vdd gnd inv wn=10 wp=20
XL_s2 s2 L_s2_o vdd gnd inv wn=10 wp=20
XL_s3 s3 L_s3_o vdd gnd inv wn=10 wp=20
XL_cout cout L_cout_o vdd gnd inv wn=10 wp=20
Xffo_s0 s0 clk Q_s0 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffo_s1 s1 clk Q_s1 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffo_s2 s2 clk Q_s2 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffo_s3 s3 clk Q_s3 vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Xffo_cout cout clk Q_cout vdd gnd tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
XLQ_Q_s0 Q_s0 LQ_Q_s0_o vdd gnd inv wn=10 wp=20
XLQ_Q_s1 Q_s1 LQ_Q_s1_o vdd gnd inv wn=10 wp=20
XLQ_Q_s2 Q_s2 LQ_Q_s2_o vdd gnd inv wn=10 wp=20
XLQ_Q_s3 Q_s3 LQ_Q_s3_o vdd gnd inv wn=10 wp=20
XLQ_Q_cout Q_cout LQ_Q_cout_o vdd gnd inv wn=10 wp=20
.ends full_circuit_schematic
