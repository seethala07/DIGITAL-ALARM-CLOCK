
`timescale 1ns/1ps

module digital_alarm_clock #(
    parameter CLK_FREQ = 50000000
)
(
    input wire clk,
    input wire reset,

    input wire inc_hour,
    input wire inc_minute,

    output wire [6:0] seg1,
    output wire [6:0] seg2,
    output wire [6:0] seg3,
    output wire [6:0] seg4,

    output wire alarm_active,

    output wire [4:0] current_hour,
    output wire [5:0] current_minute,
    output wire [5:0] current_second,

    output wire [4:0] alarm_hour,
    output wire [5:0] alarm_minute
);

// One-second tick
wire tick_1s;

// Clock divider
clock_divider #(
    .CLK_FREQ(CLK_FREQ)
) clock_unit (
    .clk(clk),
    .reset(reset),
    .tick_1s(tick_1s)
);

// Time counter
time_counter time_unit (
    .clk(clk),
    .rst(reset),
    .tick_1s(tick_1s),
    .hours(current_hour),
    .minutes(current_minute),
    .seconds(current_second)
);

// Alarm setting
alarm_set alarm_unit (
    .clk(clk),
    .rst(reset),
    .inc_hour(inc_hour),
    .inc_minute(inc_minute),
    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute)
);

// Alarm comparator
alarm_comparator comparator_unit (
    .hours(current_hour),
    .minutes(current_minute),
    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute),
    .alarm_active(alarm_active)
);

// Four-digit display
display_driver display_unit (
    .hours(current_hour),
    .minutes(current_minute),
    .seg1(seg1),
    .seg2(seg2),
    .seg3(seg3),
    .seg4(seg4)
);

endmodule
