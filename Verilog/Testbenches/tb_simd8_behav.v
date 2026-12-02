`timescale 1ns/1ps
// Supratheek-2025102064 : testbench for the BEHAVIOURAL SIMD-reconfigurable 8-bit adder (simd8_behav)
//
// TEST 1  directed vectors, SIMD_MODE = 0 (8-bit mode)        } 10 ns each, dumped to VCD
// TEST 2  directed vectors, SIMD_MODE = 1 (dual 4-bit mode)   } for the waveform figures
// TEST 3  mode switching with the inputs held: shows the carry gate cutting / passing c4
// TEST 4  exhaustive: all 2^8 x 2^8 x 2 (cin) x 2 (mode) = 262144 combinations, each checked against
//           (a) the reference model   mode 0: {cout, s} = A + B + cin
//                                     mode 1: {c4, s[3:0]} = A[3:0]+B[3:0]+cin, {cout, s[7:4]} = A[7:4]+B[7:4]
//           (b) the gate-level model simd8_gate (= the transistor design)   -> equivalence check
// Lines starting with "VEC" are read by Verilog/Scripts/make_waveforms.py to annotate the waveforms.

module tb_simd8_behav;
    reg  [7:0] A = 0, B = 0;
    reg        Cin = 0, SIMD_MODE = 0;
    wire [7:0] S, S_gate;
    wire       C4, Cout, C4_gate, Cout_gate;

    simd8_behav dut      (.a(A), .b(B), .cin(Cin), .simd_mode(SIMD_MODE), .s(S), .c4(C4), .cout(Cout));
    simd8_gate  ref_gate (.a(A), .b(B), .c0(Cin), .simd_mode(SIMD_MODE), .s(S_gate), .c4(C4_gate), .cout(Cout_gate));

    integer k, n_dir = 0, errs_dir = 0;
    integer errs_ref0 = 0, errs_ref1 = 0, errs_gate0 = 0, errs_gate1 = 0;
    reg [9:0] expv;                                // {cout, c4, s}

    function [9:0] model(input [7:0] a, input [7:0] b, input c, input m);
        reg [4:0] l, h;
        begin
            l = a[3:0] + b[3:0] + c;
            h = a[7:4] + b[7:4] + (m ? 1'b0 : l[4]);
            model = {h[4], l[4], h[3:0], l[3:0]};
        end
    endfunction

    task vec(input [7:0] a, input [7:0] b, input c, input m, input [8*44:1] label);
        begin
            A = a; B = b; Cin = c; SIMD_MODE = m;
            #5;
            expv  = model(a, b, c, m);
            n_dir = n_dir + 1;
            if (!m) $display("VEC %0t m0 %h+%h+%b=%b%h | %0s", $time - 5, a, b, c, expv[9], expv[7:0], label);
            else    $display("VEC %0t m1 %h+%h+%b=%b%h,%h+%h=%b%h | %0s", $time - 5,
                             a[3:0], b[3:0], c, expv[8], expv[3:0], a[7:4], b[7:4], expv[9], expv[7:4], label);
            if ({Cout, C4, S} !== expv) begin
                errs_dir = errs_dir + 1;
                $display("   ERROR: got cout=%b c4=%b s=%h, expected cout=%b c4=%b s=%h", Cout, C4, S, expv[9], expv[8], expv[7:0]);
            end else
                $display("   OK   : mode=%b A=%h B=%h cin=%b -> cout=%b c4=%b s=%h", m, a, b, c, Cout, C4, S);
            #5;
        end
    endtask

    initial begin
        $dumpfile("tb_simd8_behav.vcd");
        $dumpvars(0, tb_simd8_behav);

        $display("==== TEST 1 : SIMD_MODE = 0 (one 8-bit adder) ====");
        vec(8'hFF, 8'h00, 1'b0, 1'b0, "full propagate, cin=0");
        vec(8'hFF, 8'h00, 1'b1, 1'b0, "handout worst case: cin ripples to S7");
        vec(8'h0F, 8'h01, 1'b0, 1'b0, "c4=1 crosses into the upper nibble");
        vec(8'hFF, 8'hFF, 1'b1, 1'b0, "maximum: 255+255+1 = 511");
        vec(8'hAA, 8'h55, 1'b1, 1'b0, "alternating bits + cin");
        vec(8'h80, 8'h80, 1'b0, 1'b0, "generate in bit 7 only");
        vec(8'h01, 8'hFE, 1'b1, 1'b0, "carry chain through all 8 bits");

        $display("==== TEST 2 : SIMD_MODE = 1 (two 4-bit adders) ====");
        vec(8'hFF, 8'h00, 1'b1, 1'b1, "lo: F+0+1 = 10 ; hi: F+0 = F (blocked)");
        vec(8'h0F, 8'h01, 1'b0, 1'b1, "lo: F+1 = 10 ; hi: 0+0 = 0 (blocked)");
        vec(8'hFF, 8'hFF, 1'b1, 1'b1, "lo: F+F+1 = 1F ; hi: F+F = 1E");
        vec(8'hAA, 8'h55, 1'b1, 1'b1, "lo: A+5+1 = 10 ; hi: A+5 = F");
        vec(8'h37, 8'h59, 1'b0, 1'b1, "lo: 7+9 = 10 ; hi: 3+5 = 8");

        $display("==== TEST 3 : same inputs, SIMD_MODE switched ====");
        vec(8'h0F, 8'h01, 1'b0, 1'b0, "mode 0: 0F+01 = 010");
        vec(8'h0F, 8'h01, 1'b0, 1'b1, "mode 1: carry gated, hi = 0");
        vec(8'h0F, 8'h01, 1'b0, 1'b0, "mode 0 again: carry passes");
        $display("TEST1-3 directed: %0d vectors, errors = %0d", n_dir, errs_dir);

        $dumpoff;
        $display("==== TEST 4 : exhaustive 262144 vectors (both modes) ====");
        for (k = 0; k < 262144; k = k + 1) begin
            {SIMD_MODE, Cin, B, A} = k[17:0];
            #1;
            expv = model(A, B, Cin, SIMD_MODE);
            if ({Cout, C4, S} !== expv) begin
                if (SIMD_MODE) errs_ref1 = errs_ref1 + 1; else errs_ref0 = errs_ref0 + 1;
            end
            if ({Cout, C4, S} !== {Cout_gate, C4_gate, S_gate}) begin
                if (SIMD_MODE) errs_gate1 = errs_gate1 + 1; else errs_gate0 = errs_gate0 + 1;
            end
        end
        $display("TEST4 exhaustive mode 0 (131072 vectors): errors vs model = %0d, vs gate-level simd8_gate = %0d", errs_ref0, errs_gate0);
        $display("TEST4 exhaustive mode 1 (131072 vectors): errors vs model = %0d, vs gate-level simd8_gate = %0d", errs_ref1, errs_gate1);
        if (errs_dir == 0 && errs_ref0 == 0 && errs_ref1 == 0 && errs_gate0 == 0 && errs_gate1 == 0)
            $display("SIMD8 BEHAVIOURAL: ALL TESTS PASSED");
        else
            $display("SIMD8 BEHAVIOURAL: FAILED");
        $finish;
    end
endmodule
