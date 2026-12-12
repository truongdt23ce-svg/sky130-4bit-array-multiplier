`timescale 1ns/1ps

module tb_gate_comb;

    reg [3:0] a, b;
    wire [7:0] p;
    reg [7:0] expected;
    integer i, j;
    integer passed = 0;
    integer failed = 0;

    array_multiplier_4bit dut (
        .a(a),
        .b(b),
        .p(p)
    );

    initial begin
        $dumpfile("reports/gate_comb.vcd");
        $dumpvars(0, tb_gate_comb);

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i;
                b = j;
                expected = i * j;

                #100;

                if (p === expected)
                    passed = passed + 1;
                else begin
                    failed = failed + 1;
                    $display("FAIL: %d x %d = %d, expected %d",
                             a, b, p, expected);
                end
            end
        end

        $display("TOTAL: 256");
        $display("PASS: %0d", passed);
        $display("FAIL: %0d", failed);

        if (failed == 0)
            $display("GATE LEVEL SIMULATION PASS");
        else
            $fatal(1, "GATE LEVEL SIMULATION FAIL");

        $finish;
    end
endmodule
