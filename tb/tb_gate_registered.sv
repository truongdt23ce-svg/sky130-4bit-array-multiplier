`timescale 1ns/1ps
module tb_multiplier;
    logic clk = 0;
    logic rst_n = 0, valid_i = 0;
    logic [3:0] a = 0, b = 0;
    wire ready_o, valid_o;
    wire [7:0] p, p_comb;
    logic [15:0] vectors [0:255];
    bit seen [0:255];
    int checks = 0, arithmetic_cases = 0;
    int reset_cases = 0, bubble_cases = 0;
    logic [7:0] expected_p = 0;
    always #5 clk = ~clk;
    multiplier_top dut (.*);
    array_multiplier_4bit core (.a(a), .b(b), .p(p_comb));

    task automatic apply_case(input bit reset_n, valid,
                              input logic [3:0] av, bv,
                              input logic [7:0] golden);
        @(negedge clk);
        rst_n = reset_n;
        valid_i = valid;
        a = av;
        b = bv;
        #1;
        if (p_comb !== golden)
            $fatal(1, "CORE a=%0d b=%0d got=%0d expected=%0d", a,b,p_comb,golden);
        if (!reset_n) begin
            expected_p = 0;
            reset_cases++;
        end else if (valid) begin
            expected_p = golden;
            seen[{av,bv}] = 1;
        end else bubble_cases++;
        @(posedge clk);
        #1; // Observe NBA updates after the DUT sampling edge.
        if (ready_o !== 1'b1 || valid_o !== (reset_n && valid) || p !== expected_p)
            $fatal(1, "PROTOCOL reset=%b valid=%b a=%0d b=%0d p=%0d expected=%0d valid_o=%b",
                   reset_n,valid,av,bv,p,expected_p,valid_o);
        checks++;
    endtask

    initial begin
        $dumpfile("reports/gate_registered.vcd");
        $dumpvars(0,tb_multiplier);
        $readmemh("vectors/multiply.hex", vectors);
        apply_case(0,0,0,0,0);
        // Continuous valid traffic; one check for every possible operand pair.
        for (int i=0; i<256; i++) begin
            if ($isunknown(vectors[i]) || vectors[i][15:8] !== i[7:0])
                $fatal(1, "Missing/misordered golden vector %0d", i);
            apply_case(1,1,vectors[i][15:12],vectors[i][11:8],vectors[i][7:0]);
            arithmetic_cases++;
        end
        apply_case(1,0,0,15,0);       // Bubble retains preceding product 225.
        apply_case(1,0,15,0,0);       // Consecutive bubbles.
        apply_case(1,1,7,9,63);       // Resume immediately.
        apply_case(0,1,15,15,225);    // Reset wins over valid.
        apply_case(0,0,3,5,15);      // Hold synchronous reset.
        apply_case(1,0,10,10,100);   // Release reset into a bubble.
        apply_case(1,1,15,15,225);
        apply_case(1,1,1,15,15);
        apply_case(1,0,5,10,50);
        // Reset asserted away from sampling edge must not clear registers early.
        @(negedge clk);
        rst_n = 0;
        #1;
        if (p !== expected_p) $fatal(1,"Reset incorrectly behaves asynchronously");
        @(posedge clk);
        #1;
        if (p !== 0 || valid_o !== 0) $fatal(1,"Synchronous reset failed");
        // Leave extra sampled edges for outstanding SVA consequents.
        repeat(2) @(negedge clk);
        foreach(seen[i]) if (!seen[i]) $fatal(1,"Uncovered pair %0d",i);
        $display("PASS: arithmetic=%0d/256 pairs=%0d/256 checked_cycles=%0d resets=%0d bubbles=%0d",
                 arithmetic_cases, arithmetic_cases, checks, reset_cases,bubble_cases);
        $finish;
    end
    initial begin
        #10000;
        $fatal(1,"Timeout");
    end
endmodule
