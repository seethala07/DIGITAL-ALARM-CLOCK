
`timescale 1ns/1ps

module alarm_comparator (

    input wire [4:0] hours,
    input wire [5:0] minutes,

    input wire [4:0] alarm_hour,
    input wire [5:0] alarm_minute,

    output wire alarm_active

);

// Compare current time with alarm time
assign alarm_active =
    (hours == alarm_hour) &&
    (minutes == alarm_minute);

endmodule
