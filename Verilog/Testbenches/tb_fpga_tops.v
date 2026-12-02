`timescale 1ns/1ps
// Supratheek-2025102064 : simulation check of BOTH FPGA top modules before programming the board.
// The Xilinx primitives (MMCM, BUFG, OSERDES, OBUFDS) are replaced by xil_stubs.v (simulation only).
// The tops run with small clock dividers (DIV_FAST = 2, DEB = 4) so the test is quick.
//   1. manual mode   : A/B from the switches, Cin from BTN0 - prints the result
//   2. BTN3 -> mode 1: the 14 directed ROM vectors loop  -> ERR flag must stay 0
//   3. BTN3 -> mode 2: exhaustive sweep (CLA4: all 512 inputs, SIMD8: all 2^18 inputs incl. SIMD_MODE)
// Besides the tops' own ERR flag, this testbench checks every registered result independently
// against the displayed operands (a_d2, b_d2, cin_d2, simd_d2).

module tb_fpga_tops;
    reg clk = 0; always #5 clk = ~clk;          // 100 MHz board clock
    reg [3:0]  btn = 0;
    reg [15:0] sw  = 16'h0000;
    wire [15:0] led1, led2; wire [4:0] pm1, pm2;
    wire [3:0] a1, a2, a3, a4; wire [7:0] s1, s2, s3, s4;
    wire [2:0] tp1, tn1, tp2, tn2; wire cp1, cn1, cp2, cn2;

    fpga_cla4_hdmi_top  #(.DIV_FAST(2), .DIV_SLOW(64), .DEB(4)) u1 (.clk(clk), .sw(sw), .btn(btn), .led(led1),
        .d0_a(a1), .d0_seg(s1), .d1_a(a2), .d1_seg(s2), .pmod(pm1),
        .hdmi_tx_p(tp1), .hdmi_tx_n(tn1), .hdmi_clk_p(cp1), .hdmi_clk_n(cn1));
    fpga_simd8_hdmi_top #(.DIV_FAST(2), .DIV_SLOW(64), .DEB(4)) u2 (.clk(clk), .sw(sw), .btn(btn), .led(led2),
        .d0_a(a3), .d0_seg(s3), .d1_a(a4), .d1_seg(s4), .pmod(pm2),
        .hdmi_tx_p(tp2), .hdmi_tx_n(tn2), .hdmi_clk_p(cp2), .hdmi_clk_n(cn2));

    integer chk1 = 0, bad1 = 0, chk2 = 0, bad2 = 0;
    always @(posedge u1.clk_adder) if (u1.warm == 2'd3 && u1.mode_s == u1.mode_old) begin
        chk1 = chk1 + 1;
        if ({u1.cout, u1.sum} !== u1.a_d2 + u1.b_d2 + u1.cin_d2) bad1 = bad1 + 1;
    end
    reg [4:0] lo, hi;
    always @(posedge u2.clk_adder) if (u2.warm == 2'd3 && u2.mode_s == u2.mode_old) begin
        lo = u2.a_d2[3:0] + u2.b_d2[3:0] + u2.cin_d2;
        hi = u2.a_d2[7:4] + u2.b_d2[7:4] + (u2.simd_d2 ? 1'b0 : lo[4]);
        chk2 = chk2 + 1;
        if ({u2.cout, u2.c4, u2.sum} !== {hi[4], lo[4], hi[3:0], lo[3:0]}) bad2 = bad2 + 1;
    end

    task press3; begin btn[3] = 1; repeat (40) @(posedge clk); btn[3] = 0; repeat (40) @(posedge clk); end endtask

    initial begin
        sw = 16'h000F; btn[0] = 1; repeat (200) @(posedge clk);     // A = 0x0F (SIMD) / 0xF (CLA), B = 0, Cin = 1
        $display("MANUAL CLA4 : A=%h B=%h Cin=%b -> Cout=%b S=%h", u1.a_d2, u1.b_d2, u1.cin_d2, u1.cout, u1.sum);
        $display("MANUAL SIMD8: A=%h B=%h Cin=%b SIMD=%b -> Cout=%b C4=%b S=%h", u2.a_d2, u2.b_d2, u2.cin_d2, u2.simd_d2, u2.cout, u2.c4, u2.sum);
        btn[0] = 0;
        press3; chk1 = 0; bad1 = 0; chk2 = 0; bad2 = 0;
        repeat (2000) @(posedge clk);
        $display("MODE 1 (ROM)  : CLA4 ERR=%b (%0d independent checks, %0d bad) | SIMD8 ERR=%b (%0d checks, %0d bad)",
                 u1.err, chk1, bad1, u2.err, chk2, bad2);
        press3; chk1 = 0; bad1 = 0; chk2 = 0; bad2 = 0;
        repeat (4800) @(posedge clk);
        $display("MODE 2 (sweep): CLA4 ERR=%b (%0d checks >= 512 = all inputs, %0d bad)", u1.err, chk1, bad1);
        repeat (1080000) @(posedge clk);
        $display("MODE 2 (sweep): SIMD8 ERR=%b (%0d checks >= 262144 = all inputs, %0d bad)", u2.err, chk2, bad2);
        if (!u1.err && !u2.err && bad1 == 0 && bad2 == 0) $display("FPGA TOPS: ALL CHECKS PASSED");
        else                                              $display("FPGA TOPS: FAILED");
        $finish;
    end
endmodule
