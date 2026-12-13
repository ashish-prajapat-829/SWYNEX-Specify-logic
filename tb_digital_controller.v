`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer i;
    reg expected;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        $display("reset enable input_a input_b | expected observed result");
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #5;
            expected = (~reset) & enable & input_a & input_b;
            $display("  %b      %b      %b      %b   |    %b        %b     %s",
                     reset, enable, input_a, input_b, expected, output_y,
                     (expected === output_y) ? "PASS" : "FAIL");
            if (expected !== output_y) $fatal(1, "Mismatch at vector %0d", i);
        end
        $display("All 16 RTL vectors passed.");
        $finish;
    end
endmodule
