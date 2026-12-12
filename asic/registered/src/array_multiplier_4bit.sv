`timescale 1ns/1ps
// Unsigned 4x4 carry-save array: 16 ANDs, 4 HAs, 8 FAs.
// Two reduction levels followed by the final carry-propagation row.
module array_multiplier_4bit (
    input  logic [3:0] a, b,
    output logic [7:0] p
);
    wire [3:0] pp [0:3];
    wire [2:0] s1, s2, c3;
    wire [3:0] c1, c2;
    genvar row;
for (row = 0; row < 4; row++) begin : gen_pp
        assign pp[row] = a & {4{b[row]}};
    end
    assign p[0] = pp[0][0];
    half_adder ha_10 (.a(pp[0][1]), .b(pp[1][0]), .sum(p[1]), .cout(c1[0]));
    full_adder fa_11 (.a(pp[0][2]), .b(pp[1][1]), .cin(pp[2][0]), .sum(s1[0]), .cout(c1[1]));
    full_adder fa_12 (.a(pp[0][3]), .b(pp[1][2]), .cin(pp[2][1]), .sum(s1[1]), .cout(c1[2]));
    half_adder ha_13 (.a(pp[1][3]), .b(pp[2][2]), .sum(s1[2]), .cout(c1[3]));
    half_adder ha_20 (.a(s1[0]), .b(c1[0]), .sum(p[2]), .cout(c2[0]));
    full_adder fa_21 (.a(s1[1]), .b(c1[1]), .cin(pp[3][0]), .sum(s2[0]), .cout(c2[1]));
    full_adder fa_22 (.a(s1[2]), .b(c1[2]), .cin(pp[3][1]), .sum(s2[1]), .cout(c2[2]));
    full_adder fa_23 (.a(pp[2][3]), .b(c1[3]), .cin(pp[3][2]), .sum(s2[2]), .cout(c2[3]));
    half_adder ha_30 (.a(s2[0]), .b(c2[0]), .sum(p[3]), .cout(c3[0]));
    full_adder fa_31 (.a(s2[1]), .b(c2[1]), .cin(c3[0]), .sum(p[4]), .cout(c3[1]));
    full_adder fa_32 (.a(s2[2]), .b(c2[2]), .cin(c3[1]), .sum(p[5]), .cout(c3[2]));
    full_adder fa_33 (.a(pp[3][3]), .b(c2[3]), .cin(c3[2]), .sum(p[6]), .cout(p[7]));
endmodule
