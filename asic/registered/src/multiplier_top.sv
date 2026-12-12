`timescale 1ns/1ps
module multiplier_top (
    input  logic       clk, rst_n,
    input  logic       valid_i,
    input  logic [3:0] a, b,
    output logic       ready_o, valid_o,
    output logic [7:0] p
);
    logic [7:0] p_comb;
    array_multiplier_4bit u_array (.a(a), .b(b), .p(p_comb));
    assign ready_o = 1'b1;

    // Input before edge k -> registered output after edge k.
    // Synchronous active-low reset; retain p during invalid cycles.
    always_ff @(posedge clk) begin
        if (!rst_n) begin
            p       <= '0;
            valid_o <= 1'b0;
        end else begin
            valid_o <= valid_i;
            if (valid_i) p <= p_comb;
        end
    end

`ifndef SYNTHESIS
`ifdef ENABLE_SVA
    // Concurrent assertions sample before NBA updates. |=> checks next
    // sampled edge, observing the register update from the triggering edge.
    property p_reset;
        @(posedge clk) !rst_n |=> (!valid_o && p == 8'h00);
    endproperty
    property p_product;
        @(posedge clk) (rst_n && valid_i) |=>
            (valid_o && p == ({4'b0, $past(a)} * {4'b0, $past(b)}));
    endproperty
    property p_bubble;
        @(posedge clk) (rst_n && !valid_i) |=> (!valid_o && $stable(p));
    endproperty
    property p_ready;
        @(posedge clk) ready_o == 1'b1;
    endproperty
    a_reset:   assert property (p_reset)   else $fatal(1, "SVA reset");
    a_product: assert property (p_product) else $fatal(1, "SVA product");
    a_bubble:  assert property (p_bubble)  else $fatal(1, "SVA bubble");
    a_ready:   assert property (p_ready)   else $fatal(1, "SVA ready");
    c_max: cover property (@(posedge clk) rst_n && valid_i && a == 15 && b == 15);
    c_stream: cover property (@(posedge clk) (rst_n && valid_i)[*4]);
    c_bubble: cover property (@(posedge clk) rst_n && !valid_i);
`endif
`endif
endmodule
