`timescale 1ns/1ps
module full_adder (
    input  logic a, b, cin,
    output logic sum, cout
);
    logic propagate, generate_ab, carry_from_cin;
    half_adder ha_ab  (.a(a), .b(b),   .sum(propagate), .cout(generate_ab));
    half_adder ha_cin (.a(propagate), .b(cin), .sum(sum), .cout(carry_from_cin));
    assign cout = generate_ab | carry_from_cin;
endmodule
