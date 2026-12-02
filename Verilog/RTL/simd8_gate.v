`timescale 1ns/1ps
// Supratheek-2025102064 : Part II SIMD-reconfigurable 8-bit adder, GATE-LEVEL (mirrors the transistor design)
//   two instances of cla4_gate (CLA0 = bits 3:0, CLA1 = bits 7:4) + the carry-gating cell between them.
//   The carry-gating cell is written exactly like the SPICE/Magic cell `carry_gate` in Netlists/Schematic/gate_library.sp:
//       mode inverter (6/12)  ->  NAND2(mode_b, c4) (10/10)  ->  output inverter (20/32)
//       c4_gated = c4 AND (NOT simd_mode)
//   SIMD_MODE = 0 : one 8-bit adder (c4 from CLA0 goes into CLA1)
//   SIMD_MODE = 1 : two independent 4-bit adders (carry into CLA1 forced to 0)

module simd8_gate (
    input  [7:0] a, b,
    input        c0,
    input        simd_mode,
    output [7:0] s,
    output       c4,        // carry out of CLA0 (= carry out of the low nibble in mode 1)
    output       cout       // carry out of CLA1
);
    wire mode_b, x, c4_gated;

    // ---- carry-gating cell (same three gates as `carry_gate`) ----
    assign mode_b   = ~simd_mode;        // INV   6/12
    assign x        = ~(mode_b & c4);    // NAND2 10/10 (c4 is the late input, next to the output)
    assign c4_gated = ~x;                // INV   20/32 (re-drives CLA1's carry-in load)

    // ---- CLA0 : bits 3:0 ----
    cla4_gate u_cla0 (
        .a    (a[3:0]),
        .b    (b[3:0]),
        .c0   (c0),
        .s    (s[3:0]),
        .cout (c4)
    );

    // ---- CLA1 : bits 7:4 ----
    cla4_gate u_cla1 (
        .a    (a[7:4]),
        .b    (b[7:4]),
        .c0   (c4_gated),
        .s    (s[7:4]),
        .cout (cout)
    );
endmodule
