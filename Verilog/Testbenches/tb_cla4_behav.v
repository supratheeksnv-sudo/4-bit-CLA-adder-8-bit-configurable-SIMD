`timescale 1ns/1ps
// Supratheek-2025102064 : testbench for the BEHAVIOURAL 4-bit CLA (cla4_behav)
//
// TEST 1  directed vectors (10 ns each, dumped to VCD for the waveform figure):
//         each one exercises a specific carry path - see the table printed in the log.
// TEST 2  exhaustive: all 2^9 = 512 combinations of (A, B, cin).  Every one is checked against
//           (a) the arithmetic reference  {cout, s} = A + B + cin
//           (b) the gate-level model cla4_gate (= the transistor design)     -> equivalence check
//           (c) the group signals: PG = (A ^ B == 1111), GG = carry out of A + B with cin = 0
// Lines starting with "VEC" are read by Verilog/Scripts/make_waveforms.py to annotate the waveform.

module tb_cla4_behav;
    reg  [3:0] A = 0, B = 0;
    reg        Cin = 0;
    wire [3:0] S, S_gate;
    wire       Cout, Cout_gate, PG, GG;

    cla4_behav dut (.a(A), .b(B), .cin(Cin), .s(S), .cout(Cout), .pg(PG), .gg(GG));
    cla4_gate  ref_gate (.a(A), .b(B), .c0(Cin), .s(S_gate), .cout(Cout_gate));

    integer k, errs_ref = 0, errs_gate = 0, errs_grp = 0, errs_dir = 0, n_dir = 0;
    reg [4:0] sum5, ab5;

    task vec(input [3:0] a, input [3:0] b, input c, input [8*40:1] label);
        begin
            A = a; B = b; Cin = c;
            #5;                                    // check in the middle of the 10 ns slot
            sum5 = a + b + c;
            n_dir = n_dir + 1;
            $display("VEC %0t %h+%h+%b=%h%h | %0s", $time - 5, a, b, c, sum5[4], sum5[3:0], label);
            if ({Cout, S} !== sum5) begin
                errs_dir = errs_dir + 1;
                $display("   ERROR: got cout=%b s=%b, expected %b", Cout, S, sum5);
            end else
                $display("   OK   : A=%b B=%b cin=%b -> cout=%b s=%b  (%0d + %0d + %0d = %0d)",
                         a, b, c, Cout, S, a, b, c, sum5);
            #5;
        end
    endtask

    initial begin
        $dumpfile("tb_cla4_behav.vcd");
        $dumpvars(0, tb_cla4_behav);

        $display("==== TEST 1 : directed vectors ====");
        vec(4'b0000, 4'b0000, 1'b0, "all zeros");
        vec(4'b1111, 4'b0000, 1'b0, "full propagate, cin=0: no carry");
        vec(4'b1111, 4'b0000, 1'b1, "handout worst case: cin ripples 4 bits");
        vec(4'b1111, 4'b1111, 1'b1, "all generate + cin: maximum sum");
        vec(4'b0001, 4'b0001, 1'b0, "generate in bit 0 only -> c1");
        vec(4'b0111, 4'b1001, 1'b0, "g0 propagated through bits 1-3 to cout");
        vec(4'b1000, 4'b1000, 1'b0, "generate in bit 3 only -> cout");
        vec(4'b1010, 4'b0101, 1'b1, "alternating bits, all propagate + cin");
        vec(4'b0001, 4'b1110, 1'b1, "worst case of the transistor design");
        vec(4'b0001, 4'b1110, 1'b0, "same, a0 toggled: carry chain killed");
        vec(4'b0110, 4'b0011, 1'b1, "mixed generate/propagate/kill");
        vec(4'b1100, 4'b0111, 1'b0, "mixed, carry out of bit 3");
        $display("TEST1 directed: %0d vectors, errors = %0d", n_dir, errs_dir);

        $dumpoff;                                  // keep the VCD small
        $display("==== TEST 2 : exhaustive 512 vectors ====");
        for (k = 0; k < 512; k = k + 1) begin
            {Cin, B, A} = k[8:0];
            #1;
            sum5 = A + B + Cin;
            if ({Cout, S} !== sum5)                  errs_ref  = errs_ref  + 1;
            if ({Cout, S} !== {Cout_gate, S_gate})   errs_gate = errs_gate + 1;
            ab5 = A + B;                                       // 5-bit: ab5[4] = carry out with cin = 0
            if (PG !== &(A ^ B) || GG !== ab5[4])    errs_grp  = errs_grp  + 1;
        end
        $display("TEST2 exhaustive 512 vectors: errors vs A+B+cin = %0d, vs gate-level cla4_gate = %0d, group PG/GG errors = %0d",
                 errs_ref, errs_gate, errs_grp);
        if (errs_dir == 0 && errs_ref == 0 && errs_gate == 0 && errs_grp == 0)
            $display("CLA4 BEHAVIOURAL: ALL TESTS PASSED");
        else
            $display("CLA4 BEHAVIOURAL: FAILED");
        $finish;
    end
endmodule
