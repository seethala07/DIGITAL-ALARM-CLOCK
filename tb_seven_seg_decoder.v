
`timescale 1ns/1ps

module tb_seven_seg_decoder;

reg [3:0] digit;
wire [6:0] seg;

// DUT instantiation
seven_seg_decoder uut (
    .digit(digit),
    .seg(seg)
);

integer i;

initial begin

    $dumpfile("sim/seven_seg_decoder.vcd");
    $dumpvars(0, tb_seven_seg_decoder);

    $display("Digit | Segments (abcdefg)");
    $display("-------------------------");

    for (i = 0; i <= 9; i = i + 1) begin

        digit = i;
        #10;

        $display("  %0d   | %07b", digit, seg);

    end

    $display("-------------------------");
    $display("Decoder simulation completed");

    $finish;

end

endmodule
