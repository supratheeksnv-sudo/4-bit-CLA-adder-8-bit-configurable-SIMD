
`timescale 1ns/1ps
module tb_dff;
    reg  clk = 0;
    reg  d   = 0;
    wire q;
    reg  d_at_edge;
    integer errs = 0, edges = 0;

    dff #(1) dut (.clk(clk), .d(d), .q(q));

    always #0.5 clk = ~clk;                 // 1 GHz clock: rising edges at 0.5, 1.5, 2.5 ... ns

    // D pattern (same as the SPICE deck): 1 at 1.2 ns, 0 at 3.2, 1 at 4.2, 0 at 5.2, 1 at 7.2, 0 at 9.2
    initial begin
        #1.2 d = 1;
        #2.0 d = 0;
        #1.0 d = 1;
        #1.0 d = 0;
        #2.0 d = 1;
        #2.0 d = 0;
    end

    // check Q shortly after every rising edge
    always @(posedge clk) begin
        d_at_edge = d;                       // the value the flip-flop must capture
        #0.1;                                // let the non-blocking update happen
        edges = edges + 1;
        if (q !== d_at_edge) begin
            errs = errs + 1;
            $display("ERROR at t=%0.1f ns: D was %b at the edge but Q = %b", $realtime - 0.1, d_at_edge, q);
        end else
            $display("edge %0d at t=%0.1f ns: D = %b  ->  Q = %b", edges, $realtime - 0.1, d_at_edge, q);
    end

    // edge-triggered, not a latch: when D changes between edges, Q must not change
    always @(d) begin
        #0.05;
        if ($realtime > 0.6 && q !== d_at_edge) begin
            errs = errs + 1;
            $display("ERROR: Q followed D between edges at t=%0.2f ns", $realtime);
        end
    end

    initial begin
        $dumpfile("tb_dff.vcd");
        $dumpvars(0, tb_dff);
        #10.5;
        $display("DFF test: %0d rising edges checked, errors = %0d", edges, errs);
        if (errs == 0) $display("DFF PASSED");
        $finish;
    end
endmodule
