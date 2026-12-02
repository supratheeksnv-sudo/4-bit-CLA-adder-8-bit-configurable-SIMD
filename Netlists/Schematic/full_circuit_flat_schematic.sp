.subckt full_circuit_flat_schematic ina0 ina1 ina2 ina3 inb0 inb1 inb2 inb3 inc0 clk_in clk a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 cout Q_s0 Q_s1 Q_s2 Q_s3 Q_cout vdd gnd
* ---- ckb1 : inv wn=10 wp=20
Mckb1_p clk_b clk_in vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
Mckb1_n clk_b clk_in gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- ckb2_0 : inv wn=15 wp=30
Mckb2_0_p clk clk_b vdd vdd CMOSP W=30 L=2 AD=150 AS=150 PD=70 PS=70
Mckb2_0_n clk clk_b gnd gnd CMOSN W=15 L=2 AD=75 AS=75 PD=40 PS=40
* ---- ckb2_1 : inv wn=15 wp=30
Mckb2_1_p clk clk_b vdd vdd CMOSP W=30 L=2 AD=150 AS=150 PD=70 PS=70
Mckb2_1_n clk clk_b gnd gnd CMOSN W=15 L=2 AD=75 AS=75 PD=40 PS=40
* ---- ckb2_2 : inv wn=15 wp=30
Mckb2_2_p clk clk_b vdd vdd CMOSP W=30 L=2 AD=150 AS=150 PD=70 PS=70
Mckb2_2_n clk clk_b gnd gnd CMOSN W=15 L=2 AD=75 AS=75 PD=40 PS=40
* ---- ckb2_3 : inv wn=15 wp=30
Mckb2_3_p clk clk_b vdd vdd CMOSP W=30 L=2 AD=150 AS=150 PD=70 PS=70
Mckb2_3_n clk clk_b gnd gnd CMOSN W=15 L=2 AD=75 AS=75 PD=40 PS=40
* ---- ffa0 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffa0_1 ffa0.n1 ina0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffa0_2 ffa0.x clk ffa0.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffa0_3 ffa0.x ina0 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffa0_4 ffa0.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffa0_5 ffa0.y ffa0.x ffa0.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffa0_6 ffa0.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffa0_7 ffa0.qb ffa0.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffa0_8 ffa0.qb clk ffa0.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffa0_9 ffa0.n3 ffa0.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffa0_10 a0 ffa0.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffa0_11 a0 ffa0.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffb0 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffb0_1 ffb0.n1 inb0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffb0_2 ffb0.x clk ffb0.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffb0_3 ffb0.x inb0 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffb0_4 ffb0.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffb0_5 ffb0.y ffb0.x ffb0.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffb0_6 ffb0.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffb0_7 ffb0.qb ffb0.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffb0_8 ffb0.qb clk ffb0.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffb0_9 ffb0.n3 ffb0.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffb0_10 b0 ffb0.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffb0_11 b0 ffb0.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffa1 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffa1_1 ffa1.n1 ina1 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffa1_2 ffa1.x clk ffa1.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffa1_3 ffa1.x ina1 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffa1_4 ffa1.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffa1_5 ffa1.y ffa1.x ffa1.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffa1_6 ffa1.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffa1_7 ffa1.qb ffa1.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffa1_8 ffa1.qb clk ffa1.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffa1_9 ffa1.n3 ffa1.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffa1_10 a1 ffa1.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffa1_11 a1 ffa1.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffb1 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffb1_1 ffb1.n1 inb1 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffb1_2 ffb1.x clk ffb1.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffb1_3 ffb1.x inb1 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffb1_4 ffb1.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffb1_5 ffb1.y ffb1.x ffb1.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffb1_6 ffb1.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffb1_7 ffb1.qb ffb1.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffb1_8 ffb1.qb clk ffb1.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffb1_9 ffb1.n3 ffb1.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffb1_10 b1 ffb1.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffb1_11 b1 ffb1.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffa2 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffa2_1 ffa2.n1 ina2 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffa2_2 ffa2.x clk ffa2.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffa2_3 ffa2.x ina2 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffa2_4 ffa2.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffa2_5 ffa2.y ffa2.x ffa2.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffa2_6 ffa2.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffa2_7 ffa2.qb ffa2.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffa2_8 ffa2.qb clk ffa2.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffa2_9 ffa2.n3 ffa2.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffa2_10 a2 ffa2.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffa2_11 a2 ffa2.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffb2 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffb2_1 ffb2.n1 inb2 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffb2_2 ffb2.x clk ffb2.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffb2_3 ffb2.x inb2 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffb2_4 ffb2.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffb2_5 ffb2.y ffb2.x ffb2.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffb2_6 ffb2.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffb2_7 ffb2.qb ffb2.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffb2_8 ffb2.qb clk ffb2.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffb2_9 ffb2.n3 ffb2.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffb2_10 b2 ffb2.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffb2_11 b2 ffb2.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffa3 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffa3_1 ffa3.n1 ina3 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffa3_2 ffa3.x clk ffa3.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffa3_3 ffa3.x ina3 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffa3_4 ffa3.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffa3_5 ffa3.y ffa3.x ffa3.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffa3_6 ffa3.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffa3_7 ffa3.qb ffa3.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffa3_8 ffa3.qb clk ffa3.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffa3_9 ffa3.n3 ffa3.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffa3_10 a3 ffa3.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffa3_11 a3 ffa3.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffb3 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffb3_1 ffb3.n1 inb3 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffb3_2 ffb3.x clk ffb3.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffb3_3 ffb3.x inb3 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffb3_4 ffb3.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffb3_5 ffb3.y ffb3.x ffb3.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffb3_6 ffb3.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffb3_7 ffb3.qb ffb3.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffb3_8 ffb3.qb clk ffb3.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffb3_9 ffb3.n3 ffb3.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffb3_10 b3 ffb3.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffb3_11 b3 ffb3.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffc0 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffc0_1 ffc0.n1 inc0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffc0_2 ffc0.x clk ffc0.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffc0_3 ffc0.x inc0 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffc0_4 ffc0.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffc0_5 ffc0.y ffc0.x ffc0.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffc0_6 ffc0.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffc0_7 ffc0.qb ffc0.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffc0_8 ffc0.qb clk ffc0.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffc0_9 ffc0.n3 ffc0.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffc0_10 c0 ffc0.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffc0_11 c0 ffc0.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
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
* ---- L_s0 : inv wn=10 wp=20
ML_s0_p L_s0_o s0 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
ML_s0_n L_s0_o s0 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- L_s1 : inv wn=10 wp=20
ML_s1_p L_s1_o s1 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
ML_s1_n L_s1_o s1 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- L_s2 : inv wn=10 wp=20
ML_s2_p L_s2_o s2 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
ML_s2_n L_s2_o s2 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- L_s3 : inv wn=10 wp=20
ML_s3_p L_s3_o s3 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
ML_s3_n L_s3_o s3 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- L_cout : inv wn=10 wp=20
ML_cout_p L_cout_o cout vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
ML_cout_n L_cout_o cout gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- ffo_s0 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffo_s0_1 ffo_s0.n1 s0 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffo_s0_2 ffo_s0.x clk ffo_s0.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffo_s0_3 ffo_s0.x s0 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffo_s0_4 ffo_s0.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffo_s0_5 ffo_s0.y ffo_s0.x ffo_s0.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffo_s0_6 ffo_s0.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffo_s0_7 ffo_s0.qb ffo_s0.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffo_s0_8 ffo_s0.qb clk ffo_s0.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffo_s0_9 ffo_s0.n3 ffo_s0.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffo_s0_10 Q_s0 ffo_s0.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffo_s0_11 Q_s0 ffo_s0.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffo_s1 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffo_s1_1 ffo_s1.n1 s1 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffo_s1_2 ffo_s1.x clk ffo_s1.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffo_s1_3 ffo_s1.x s1 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffo_s1_4 ffo_s1.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffo_s1_5 ffo_s1.y ffo_s1.x ffo_s1.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffo_s1_6 ffo_s1.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffo_s1_7 ffo_s1.qb ffo_s1.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffo_s1_8 ffo_s1.qb clk ffo_s1.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffo_s1_9 ffo_s1.n3 ffo_s1.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffo_s1_10 Q_s1 ffo_s1.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffo_s1_11 Q_s1 ffo_s1.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffo_s2 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffo_s2_1 ffo_s2.n1 s2 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffo_s2_2 ffo_s2.x clk ffo_s2.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffo_s2_3 ffo_s2.x s2 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffo_s2_4 ffo_s2.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffo_s2_5 ffo_s2.y ffo_s2.x ffo_s2.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffo_s2_6 ffo_s2.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffo_s2_7 ffo_s2.qb ffo_s2.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffo_s2_8 ffo_s2.qb clk ffo_s2.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffo_s2_9 ffo_s2.n3 ffo_s2.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffo_s2_10 Q_s2 ffo_s2.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffo_s2_11 Q_s2 ffo_s2.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffo_s3 : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffo_s3_1 ffo_s3.n1 s3 vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffo_s3_2 ffo_s3.x clk ffo_s3.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffo_s3_3 ffo_s3.x s3 gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffo_s3_4 ffo_s3.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffo_s3_5 ffo_s3.y ffo_s3.x ffo_s3.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffo_s3_6 ffo_s3.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffo_s3_7 ffo_s3.qb ffo_s3.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffo_s3_8 ffo_s3.qb clk ffo_s3.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffo_s3_9 ffo_s3.n3 ffo_s3.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffo_s3_10 Q_s3 ffo_s3.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffo_s3_11 Q_s3 ffo_s3.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- ffo_cout : tspc w1p=32 w1n=4 w2p=8 w2n=20 w3p=23 w3n=14 wqn=20 wqp=27
Mffo_cout_1 ffo_cout.n1 cout vdd vdd CMOSP W=32 L=2 AD=64 AS=160 PD=32 PS=74
Mffo_cout_2 ffo_cout.x clk ffo_cout.n1 vdd CMOSP W=32 L=2 AD=160 AS=64 PD=74 PS=32
Mffo_cout_3 ffo_cout.x cout gnd gnd CMOSN W=4 L=2 AD=20 AS=20 PD=18 PS=18
Mffo_cout_4 ffo_cout.y clk vdd vdd CMOSP W=8 L=2 AD=40 AS=40 PD=26 PS=26
Mffo_cout_5 ffo_cout.y ffo_cout.x ffo_cout.n2 gnd CMOSN W=20 L=2 AD=100 AS=40 PD=50 PS=20
Mffo_cout_6 ffo_cout.n2 clk gnd gnd CMOSN W=20 L=2 AD=40 AS=100 PD=20 PS=50
Mffo_cout_7 ffo_cout.qb ffo_cout.y vdd vdd CMOSP W=23 L=2 AD=115 AS=115 PD=56 PS=56
Mffo_cout_8 ffo_cout.qb clk ffo_cout.n3 gnd CMOSN W=14 L=2 AD=70 AS=28 PD=38 PS=14
Mffo_cout_9 ffo_cout.n3 ffo_cout.y gnd gnd CMOSN W=14 L=2 AD=28 AS=70 PD=14 PS=38
Mffo_cout_10 Q_cout ffo_cout.qb vdd vdd CMOSP W=27 L=2 AD=135 AS=135 PD=64 PS=64
Mffo_cout_11 Q_cout ffo_cout.qb gnd gnd CMOSN W=20 L=2 AD=100 AS=100 PD=50 PS=50
* ---- LQ_Q_s0 : inv wn=10 wp=20
MLQ_Q_s0_p LQ_Q_s0_o Q_s0 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
MLQ_Q_s0_n LQ_Q_s0_o Q_s0 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- LQ_Q_s1 : inv wn=10 wp=20
MLQ_Q_s1_p LQ_Q_s1_o Q_s1 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
MLQ_Q_s1_n LQ_Q_s1_o Q_s1 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- LQ_Q_s2 : inv wn=10 wp=20
MLQ_Q_s2_p LQ_Q_s2_o Q_s2 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
MLQ_Q_s2_n LQ_Q_s2_o Q_s2 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- LQ_Q_s3 : inv wn=10 wp=20
MLQ_Q_s3_p LQ_Q_s3_o Q_s3 vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
MLQ_Q_s3_n LQ_Q_s3_o Q_s3 gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
* ---- LQ_Q_cout : inv wn=10 wp=20
MLQ_Q_cout_p LQ_Q_cout_o Q_cout vdd vdd CMOSP W=20 L=2 AD=100 AS=100 PD=50 PS=50
MLQ_Q_cout_n LQ_Q_cout_o Q_cout gnd gnd CMOSN W=10 L=2 AD=50 AS=50 PD=30 PS=30
.ends full_circuit_flat_schematic
