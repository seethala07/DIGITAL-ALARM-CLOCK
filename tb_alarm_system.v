
`timescale 1ns/1ps

module tb_alarm_system;

reg clk, rst;
reg inc_hour, inc_minute;

reg [4:0] current_hour;
reg [5:0] current_minute;

wire [4:0] alarm_hour;
wire [5:0] alarm_minute;
wire alarm_active;

alarm_set alarm_unit (
    .clk(clk),
    .rst(rst),
    .inc_hour(inc_hour),
    .inc_minute(inc_minute),
    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute)
);

alarm_comparator comparator_unit (
    .hours(current_hour),
    .minutes(current_minute),
    .alarm_hour(alarm_hour),
    .alarm_minute(alarm_minute),
    .alarm_active(alarm_active)
);

always #5 clk = ~clk;

task press_hour;
begin
    @(negedge clk);
    inc_hour = 1;
    @(negedge clk);
    inc_hour = 0;
end
endtask

task press_minute;
begin
    @(negedge clk);
    inc_minute = 1;
    @(negedge clk);
    inc_minute = 0;
end
endtask

integer i;

initial begin
    clk = 0;
    rst = 1;
    inc_hour = 0;
    inc_minute = 0;
    current_hour = 0;
    current_minute = 0;

    repeat (2) @(negedge clk);
    rst = 0;

    if (alarm_hour == 0 && alarm_minute == 0)
        $display("PASS: Alarm reset");
    else
        $error("FAIL: Alarm reset");

    // Test hour increment
    press_hour();

    if (alarm_hour == 1)
        $display("PASS: Hour increment");
    else
        $error("FAIL: Hour increment");

    // Test minute increment
    press_minute();

    if (alarm_minute == 1)
        $display("PASS: Minute increment");
    else
        $error("FAIL: Minute increment");

    // Test alarm matching
    current_hour = 1;
    current_minute = 1;
    #1;

    if (alarm_active)
        $display("PASS: Alarm activation");
    else
        $error("FAIL: Alarm activation");

    // Test alarm mismatch
    current_minute = 2;
    #1;

    if (!alarm_active)
        $display("PASS: Alarm deactivation");
    else
        $error("FAIL: Alarm deactivation");

    // Test hour rollover
    for (i = 0; i < 22; i = i + 1)
        press_hour();

    if (alarm_hour == 23)
        $display("PASS: Hour reaches 23");
    else
        $error("FAIL: Hour reaches 23");

    press_hour();

    if (alarm_hour == 0)
        $display("PASS: Hour rollover");
    else
        $error("FAIL: Hour rollover");

    // Test minute rollover
    for (i = 0; i < 58; i = i + 1)
        press_minute();

    if (alarm_minute == 59)
        $display("PASS: Minute reaches 59");
    else
        $error("FAIL: Minute reaches 59");

    press_minute();

    if (alarm_minute == 0)
        $display("PASS: Minute rollover");
    else
        $error("FAIL: Minute rollover");

    $display("Alarm System Verification Completed");
    $finish;
end

endmodule
