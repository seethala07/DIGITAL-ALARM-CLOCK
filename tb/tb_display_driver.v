`timescale 1ns/1ps


module tb_display_driver;

reg [4:0] hours;
reg [5:0] minutes;

wire [6:0] seg1, seg2, seg3, seg4;

display_driver uut (
.hours(hours),
.minutes(minutes),
.seg1(seg1),
.seg2(seg2),
.seg3(seg3),
.seg4(seg4)
);

initial begin
$dumpfile("sim/display_driver.vcd");
$dumpvars(0, tb_display_driver);

hours = 8;
minutes = 35;
#10;
$display("08:35 | %07b %07b : %07b %07b",
seg1, seg2, seg3, seg4);

hours = 12;
minutes = 9;
#10;
$display("12:09 | %07b %07b : %07b %07b",
seg1, seg2, seg3, seg4);

hours = 23;
minutes = 59;
#10;
$display("23:59 | %07b %07b : %07b %07b",
seg1, seg2, seg3, seg4);

$finish;
end

endmodule
