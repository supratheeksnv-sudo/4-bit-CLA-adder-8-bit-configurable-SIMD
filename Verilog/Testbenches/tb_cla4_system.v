
`timescale 1ns/1ps
module tb_cla4_system;
    reg        clk = 0;
    reg  [3:0] A = 0, B = 0;
    reg        C0 = 0;
    wire [3:0] S;
    wire       COUT;
    // history of applied vectors: h1 = applied at the previous falling edge,
    //                             h2 = applied two falling edges ago
    reg  [3:0] h1a, h1b, h2a, h2b;  reg h1c, h2c;
    integer    n, errs = 0;

    cla4_system dut (.clk(clk), .A(A), .B(B), .C0(C0), .S(S), .COUT(COUT));

    always #1 clk = ~clk;                // 2 ns clock period

    task apply(input [3:0] a, input [3:0] b, input c);
        begin
            @(negedge clk);
            // A vector applied at a falling edge is captured by the input registers at the
            // next rising edge; its sum is captured by the output registers at the rising
            // edge after that.  So at this falling edge the outputs hold the sum of the
            // vector applied TWO falling edges ago (h2).
            if (n >= 2) begin
                if ({COUT, S} !== h2a + h2b + h2c) begin
                    errs = errs + 1;
                    $display("ERROR   %b + %b + %b : got %b %b, expected %b", h2a, h2b, h2c, COUT, S, h2a + h2b + h2c);
                end else
                    $display("OK      %b + %b + %b = %b %b  (%0d + %0d + %0d = %0d)",
                             h2a, h2b, h2c, COUT, S, h2a, h2b, h2c, {COUT, S});
            end
            h2a = h1a; h2b = h1b; h2c = h1c;   // shift the history
            h1a = a;   h1b = b;   h1c = c;
            A = a; B = b; C0 = c;              // apply the new vector
            n = n + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_cla4_system.vcd");
        $dumpvars(0, tb_cla4_system);
        n = 0;
        //        A        B        C0
        apply(4'b1111, 4'b0000, 1'b0);   // 15 + 0 + 0  = 15  (full propagate)
        apply(4'b1111, 4'b0000, 1'b1);   // 15 + 0 + 1  = 16  (carry through all bits)
        apply(4'b0111, 4'b1001, 1'b0);   //  7 + 9      = 16
        apply(4'b1111, 4'b1111, 1'b1);   // 15 + 15 + 1 = 31  (all ones)
        apply(4'b0000, 4'b0000, 1'b0);   //  0          = 0   (all zeros)
        apply(4'b0001, 4'b1110, 1'b1);   //  1 + 14 + 1 = 16  (worst-case state of the transistor design)
        apply(4'b1000, 4'b1000, 1'b0);   //  8 + 8      = 16  (generate at MSB only)
        apply(4'b1010, 4'b0101, 1'b1);   // 10 + 5 + 1  = 16
        apply(4'b0110, 4'b0011, 1'b1);   //  6 + 3 + 1  = 10
        apply(4'b1100, 4'b0111, 1'b0);   // 12 + 7      = 19
        repeat (20) apply($random, $random, $random);   // 20 random vectors
        apply(4'b0000, 4'b0000, 1'b0);   // two flush vectors: let the last real
        apply(4'b0000, 4'b0000, 1'b0);   // vectors' results come out and be checked
        $display("cla4_system test: %0d vectors checked, errors = %0d", n - 2, errs);
        if (errs == 0) $display("FULL CIRCUIT PASSED");
        $finish;
    end
endmodule
