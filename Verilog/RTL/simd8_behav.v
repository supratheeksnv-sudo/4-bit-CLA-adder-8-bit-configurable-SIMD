`timescale 1ns/1ps
// Supratheek-2025102064 : Part III.1  SIMD-reconfigurable 8-bit adder, BEHAVIOURAL description
//
// Two instances of the behavioural 4-bit CLA (CLA0, CLA1) and a carry-gating multiplexer:
//     SIMD_MODE = 0 : 8-bit mode      - carry out of CLA0 goes into CLA1   ({cout, s} = A + B + cin)
//     SIMD_MODE = 1 : dual 4-bit mode - carry into CLA1 is forced to 0     (two independent nibble adds)
//
//   s[3:0]  , c4   = A[3:0] + B[3:0] + cin
//   s[7:4]  , cout = A[7:4] + B[7:4] + (SIMD_MODE ? 0 : c4)

module simd8_behav (
    input  [7:0] a, b,
    input        cin,
    input        simd_mode,
    output [7:0] s,
    output       c4,        // carry out of CLA0 (low nibble)
    output       cout       // carry out of CLA1 (high nibble / whole 8-bit add)
);
    reg cin1;               // carry into CLA1 after the gating cell

    // CLA0 : low nibble
    cla4_behav cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin),  .s(s[3:0]), .cout(c4),   .pg(), .gg());

    // carry-gating cell: a 2:1 multiplexer controlled by SIMD_MODE
    always @(*) begin
        if (simd_mode) cin1 = 1'b0;     // dual 4-bit mode: break the inter-block carry
        else           cin1 = c4;       // 8-bit mode: pass the carry
    end

    // CLA1 : high nibble
    cla4_behav cla1 (.a(a[7:4]), .b(b[7:4]), .cin(cin1), .s(s[7:4]), .cout(cout), .pg(), .gg());
endmodule
