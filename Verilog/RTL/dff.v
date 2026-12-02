// simulate: Verilog/Scripts/run_sim.sh (Icarus Verilog, WSL)
`timescale 1ns/1ps

module dff #(parameter W = 1) (
    input              clk,
    input      [W-1:0] d,
    output reg [W-1:0] q
);
    always @(posedge clk) q <= d;
endmodule
