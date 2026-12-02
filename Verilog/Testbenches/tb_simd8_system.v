`timescale 1ns/1ps

module tb_simd8_system;
    reg        clk = 0;
    reg  [7:0] A = 0, B = 0;
    reg        C0 = 0, SIMD_MODE = 0;
    wire [7:0] S;
    wire       C4, COUT;

    reg  [7:0] h1a, h1b, h2a, h2b;
    reg        h1c, h2c, h1m, h2m;
    reg  [4:0] exp_lo, exp_hi;
    reg  [9:0] expected;
    integer    n, errs = 0;

    simd8_system dut (
        .clk       (clk),
        .A         (A),
        .B         (B),
        .C0        (C0),
        .SIMD_MODE (SIMD_MODE),
        .S         (S),
        .C4        (C4),
        .COUT      (COUT)
    );

    always #1 clk = ~clk; // 2 ns clock period

    task apply(input [7:0] a, input [7:0] b, input c, input m);
        begin
            @(negedge clk);
            if (n >= 2) begin
                exp_lo   = h2a[3:0] + h2b[3:0] + h2c;
                exp_hi   = h2a[7:4] + h2b[7:4] + (h2m ? 1'b0 : exp_lo[4]);
                expected = {exp_hi[4], exp_lo[4], exp_hi[3:0], exp_lo[3:0]};

                if ({COUT, C4, S} !== expected) begin
                    errs = errs + 1;
                    $display("ERROR mode=%b : %h + %h + %b -> got COUT=%b C4=%b S=%h, expected COUT=%b C4=%b S=%h",
                             h2m, h2a, h2b, h2c, COUT, C4, S,
                             expected[9], expected[8], expected[7:0]);
                end else begin
                    $display("OK    mode=%b : %h + %h + %b -> COUT=%b C4=%b S=%h",
                             h2m, h2a, h2b, h2c, COUT, C4, S);
                end
            end
            h2a = h1a; h2b = h1b; h2c = h1c; h2m = h1m;
            h1a = a;   h1b = b;   h1c = c;   h1m = m;
            A = a; B = b; C0 = c; SIMD_MODE = m;
            n = n + 1;
        end
    endtask

    initial begin
        $dumpfile("tb_simd8_system.vcd");
        $dumpvars(0, tb_simd8_system);
        n = 0;

        // 8-bit mode (SIMD_MODE = 0)
        apply(8'hFF, 8'h00, 1'b0, 1'b0); // 255 + 0 + 0 = 255 (full propagate, no carry)
        apply(8'hFF, 8'h00, 1'b1, 1'b0); // 255 + 0 + 1 = 256 (carry ripples across bit 3->4)
        apply(8'h0F, 8'h01, 1'b0, 1'b0); //  15 + 1 + 0 =  16 (C4=1 propagates into upper nibble)
        apply(8'hFF, 8'hFF, 1'b1, 1'b0); // 255 + 255 + 1 = 511 (all ones)
        apply(8'hAA, 8'h55, 1'b1, 1'b0); // 170 + 85 + 1 = 256
        apply(8'h01, 8'hFE, 1'b1, 1'b0); //   1 + 254 + 1 = 256

        // Dual 4-bit SIMD mode (SIMD_MODE = 1)
        apply(8'hFF, 8'h00, 1'b1, 1'b1); // lower: 15+0+1=16 (C4=1, S[3:0]=0), upper: 15+0+0=15 (COUT=0, S[7:4]=F)
        apply(8'h0F, 8'h01, 1'b0, 1'b1); // lower: 15+1=16 (C4=1, S[3:0]=0), upper: 0+0+0=0 (carry blocked!)
        apply(8'hFF, 8'hFF, 1'b1, 1'b1); // lower: 15+15+1=31 (C4=1, S[3:0]=F), upper: 15+15+0=30 (COUT=1, S[7:4]=E)
        apply(8'hAA, 8'h55, 1'b1, 1'b1); // lower: 10+5+1=16 (C4=1, S[3:0]=0), upper: 10+5+0=15 (COUT=0, S[7:4]=F)

        // 20 random vectors across both modes
        repeat (20) apply($random, $random, $random, $random);

        // 2 flush cycles to drain pipeline
        apply(8'h00, 8'h00, 1'b0, 1'b0);
        apply(8'h00, 8'h00, 1'b0, 1'b0);

        $display("simd8_system test: %0d vectors checked, errors = %0d", n - 2, errs);
        if (errs == 0) $display("FULL SIMD8 CIRCUIT PASSED");
        $finish;
    end
endmodule