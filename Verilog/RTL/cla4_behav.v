`timescale 1ns/1ps
// Supratheek-2025102064 : Part III.1  4-bit Carry Look-Ahead adder, BEHAVIOURAL description
//
// Written directly from the handout equations (no gate structure):
//     p_i = a_i XOR b_i          (propagate)
//     g_i = a_i AND b_i          (generate)
//     c_(i+1) = g_i + p_i . c_i  -> expanded so that every carry depends only on g, p and c0
//                                   (this is the "look-ahead": no carry waits for the previous one)
//     s_i = p_i XOR c_i
// Also gives the group propagate / generate (PG, GG) of the 4-bit block, the signals a
// second-level look-ahead unit would use.

module cla4_behav (
    input      [3:0] a, b,
    input            cin,
    output reg [3:0] s,
    output reg       cout,
    output reg       pg,        // group propagate : p3.p2.p1.p0
    output reg       gg         // group generate  : g3 + p3.g2 + p3.p2.g1 + p3.p2.p1.g0
);
    reg [3:0] p, g;
    reg [4:0] c;

    always @(*) begin
        // propagate / generate block
        p = a ^ b;
        g = a & b;

        // carry look-ahead block (every carry in two levels of AND-OR)
        c[0] = cin;
        c[1] = g[0] | (p[0] & c[0]);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0])
                    | (p[3] & p[2] & p[1] & p[0] & c[0]);

        // sum block
        s    = p ^ c[3:0];
        cout = c[4];

        // group signals
        pg = &p;
        gg = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]);
    end
endmodule
