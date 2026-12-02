
`timescale 1ns/1ps
module tb_cla4;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] S_g;
    wire       Co_g;
    integer    k, errs_g, errs_sys;

    cla4_gate  ug (.a(A), .b(B), .c0(Cin),  .s(S_g),   .cout(Co_g));

    // -------- registered system --------
    reg        clk = 0;
    reg  [3:0] RA, RB;
    reg        RC;
    wire [3:0] RS;
    wire       RCO;
    cla4_system us (.clk(clk), .A(RA), .B(RB), .C0(RC), .S(RS), .COUT(RCO));
    always #1 clk = ~clk;                         // 500 MHz behavioural clock

    reg [4:0] exp_q [0:3];                        // 2-stage pipeline of expected values
    integer   n;

    initial begin
        $dumpfile("tb_cla4.vcd");
        $dumpvars(0, tb_cla4);
        errs_g = 0; errs_sys = 0;
        // ---------------- Test 1: exhaustive ----------------
        for (k = 0; k < 512; k = k + 1) begin
            {Cin, B, A} = k[8:0];
            #1;
            if ({Co_g, S_g} !== A + B + Cin) begin
                errs_g = errs_g + 1;
                $display("GATE MISMATCH A=%b B=%b Cin=%b -> %b%b", A, B, Cin, Co_g, S_g);
            end
        end
        $display("TEST1 exhaustive 512 vectors: CLA errors = %0d", errs_g);
        // ---------------- Test 2: registered system ----------------
        RA = 0; RB = 0; RC = 0;
        @(negedge clk);
        for (n = 0; n < 220; n = n + 1) begin
            case (n)                                   // directed corner vectors
                0: begin RA = 4'b1111; RB = 4'b0000; RC = 0; end   // full propagate, Cin=0
                1: begin RA = 4'b1111; RB = 4'b0000; RC = 1; end   // Cin 0->1 : S 1111->0000, C4=1
                2: begin RA = 4'b1111; RB = 4'b1111; RC = 1; end   // all ones
                3: begin RA = 4'b0000; RB = 4'b0000; RC = 0; end   // all zeros
                4: begin RA = 4'b0111; RB = 4'b1001; RC = 0; end   // generate at bit0 propagated
                5: begin RA = 4'b1010; RB = 4'b0101; RC = 1; end   // alternating propagate
                6: begin RA = 4'b1000; RB = 4'b1000; RC = 0; end   // generate at MSB only
                7: begin RA = 4'b0001; RB = 4'b1111; RC = 0; end   // carry through all bits
                default: begin RA = $random; RB = $random; RC = $random; end
            endcase
            exp_q[n % 4] = RA + RB + RC;
            @(negedge clk);
            // the rising edge in between loaded vector n into the input registers
            // and loaded SUM(vector n-1) into the output registers
            if (n >= 1) begin
                if ({RCO, RS} !== exp_q[(n - 1) % 4]) begin
                    errs_sys = errs_sys + 1;
                    $display("SYSTEM MISMATCH vector %0d", n - 1);
                end
            end
        end
        $display("TEST2 registered system, 219 checked vectors: errors = %0d", errs_sys);
        if (errs_g == 0 && errs_sys == 0) $display("ALL TESTS PASSED");
        $finish;
    end
endmodule
