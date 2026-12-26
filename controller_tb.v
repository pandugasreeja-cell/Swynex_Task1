`timescale 1ns/1ns
module controller_tb;
    reg clk = 0, reset, enable, input_a, input_b;
    wire out;
    reg expected;
    integer i, passed = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .out(out));

    always #5 clk = ~clk;

    initial begin
        // All 16 input combinations, same order as T01-T16
        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            {reset, enable, input_a, input_b} = i;
            expected = (i == 7);   // only T08 gives 1
            @(posedge clk); #1;
            if (out === expected) passed = passed + 1;
            $display("T%02d in=%b%b%b%b expected=%b observed=%b %s", i+1,
                     reset, enable, input_a, input_b, expected, out,
                     (out === expected) ? "PASS" : "FAIL");
        end
        $display("%0d/16 passed", passed);
        $finish;
    end
endmodule
