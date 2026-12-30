
`timescale 1ns/1ps

module display_driver (
    input wire [4:0] hours,
    input wire [5:0] minutes,

    output wire [6:0] seg1,
    output wire [6:0] seg2,
    output wire [6:0] seg3,
    output wire [6:0] seg4
);

wire [3:0] digit1;
wire [3:0] digit2;
wire [3:0] digit3;
wire [3:0] digit4;

// Convert hours and minutes into decimal digits
display_formatter formatter (
    .hours(hours),
    .minutes(minutes),
    .digit1(digit1),
    .digit2(digit2),
    .digit3(digit3),
    .digit4(digit4)
);

// Decode each decimal digit into seven segments
seven_seg_decoder decoder1 (
    .digit(digit1),
    .seg(seg1)
);

seven_seg_decoder decoder2 (
    .digit(digit2),
    .seg(seg2)
);

seven_seg_decoder decoder3 (
    .digit(digit3),
    .seg(seg3)
);

seven_seg_decoder decoder4 (
    .digit(digit4),
    .seg(seg4)
);

endmodule
