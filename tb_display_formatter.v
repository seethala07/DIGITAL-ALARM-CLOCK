`timescale 1ns/1ps


module tb_display_formatter;

reg [4:0] hours;
reg [5:0] minutes;

wire [3:0] digit1, digit2, digit3, digit4;

display_formatter uut (
.hours(hours),
.minutes(minutes),
.digit1(digit1),
.digit2(digit2),
.digit3(digit3),
.digit4(digit4)
);

initial begin
$dumpfile("sim/display_formatter.vcd");
$dumpvars(0, tb_display_formatter);

hours = 8;
minutes = 35;
#10;
$display("Time: %0d%0d:%0d%0d",
digit1, digit2, digit3, digit4);

hours = 12;
minutes = 9;
#10;
$display("Time: %0d%0d:%0d%0d",
digit1, digit2, digit3, digit4);

hours = 23;
minutes = 59;
#10;
$display("Time: %0d%0d:%0d%0d",
digit1, digit2, digit3, digit4);

$finish;
end

endmodule
